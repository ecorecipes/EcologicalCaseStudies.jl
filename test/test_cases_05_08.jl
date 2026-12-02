using Test
using EcologicalCaseStudies
using DecisionAnalysis: DecisionAnalysis

function _load_bib_keys_05_08()
    bib_path = joinpath(@__DIR__, "..", "vignettes", "references.bib")
    @assert isfile(bib_path) "references.bib not found at $bib_path"
    keys_set = Set{String}()
    for line in eachline(bib_path)
        m = match(r"^\s*@[A-Za-z]+\s*\{\s*([^,\s]+)\s*,", line)
        m !== nothing && push!(keys_set, String(m.captures[1]))
    end
    return keys_set
end

function _assert_all_citations_verified(spec::CaseStudySpec, bib_keys::Set{String})
    for k in spec.key_citations
        @test k in bib_keys
    end
    for p in spec.parameters
        for k in p.citation_keys
            @test k in bib_keys
        end
    end
    return nothing
end

@testset "Cases 05-08: Ash Dieback, Bumblebee Microbiome, Octopus-Blue Crab, Yellowstone Wolves" begin
    bib_keys = _load_bib_keys_05_08()

    # =========================================================================
    # Case 05: Ash Dieback Multi-Intervention Conservation
    # =========================================================================
    @testset "Case 05: ash_dieback provenance, citations & scenario" begin
        spec = ash_dieback_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :ash_dieback
        @test spec.slug == "05_ash_dieback_interventions"
        @test :ash_dieback in list_case_studies()
        @test case_study_spec(:ash_dieback).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :ash_dieback
        @test audit.n_parameters == 17
        @test audit.n_gaps == 7
        @test audit.grade_counts[:empirical] == 7
        @test audit.grade_counts[:meta_analysis] == 4
        @test audit.grade_counts[:proxy_taxon] == 1
        @test audit.grade_counts[:knowledge_gap] == 5
        @test length(spec.key_citations) == 28
        _assert_all_citations_verified(spec, bib_keys)

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("european_max_mortality", etab)
        @test occursin("dsrna_in_planta_duration_yr", etab)
        @test occursin("ash_dsrna_in_planta_decay", gtab)
        @test occursin("ash_rna_graft_mature_trees", gtab)

        scen_def = ash_dieback_scenario()
        @test scen_def.annual_symptomatic_mortality ≈ 0.04
        @test scen_def.ash_obligate_species ≈ 44.0
        @test scen_def.dsrna_soil_dt50_days ≈ 0.8
        @test scen_def.horizon == 50

        scen_custom = ash_dieback_scenario(;
            horizon = 25, pva_reps = 40,
            in_planta_duration_yr = 0.6,
            saprotroph_suppression = 0.3,
            rna_graft_efficacy = 0.75
        )
        @test scen_custom.horizon == 25
        @test scen_custom.pva_reps == 40
        @test scen_custom.dsrna_in_planta_duration_yr ≈ 0.6
        @test scen_custom.nontarget_saprotroph_suppression ≈ 0.3
        @test scen_custom.rna_graft_field_efficacy ≈ 0.75

        @test_throws ArgumentError ash_dieback_scenario(; horizon = 2)
        @test_throws ArgumentError ash_dieback_scenario(; pva_reps = 5)
        @test_throws ArgumentError ash_dieback_scenario(; in_planta_duration_yr = 0.0)
        @test_throws ArgumentError ash_dieback_scenario(; saprotroph_suppression = 1.2)
    end

    @testset "Case 05: run_ash_dieback live pipeline & ecological invariants" begin
        res = run_ash_dieback(; seed = 2026)
        res2 = run_ash_dieback(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :ash_dieback
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Woodland MPM demography & litter-inoculum epidemiology
        @test res.metrics[:baseline_lambda] < 1.0
        @test res.metrics[:baseline_canopy_retention] <
            res.metrics[:recommended_canopy_retention]
        @test res.metrics[:baseline_r0] > 1.0
        # Non-target saprotroph suppression slows rachis decay and raises fungal R_0
        @test res.metrics[:spray_saprotroph_harm_r0] > res.metrics[:baseline_r0]
        @test res.metrics[:spray_saprotroph_harm_r0] > res.metrics[:spray_clean_r0]

        # Genetics, polygenic selection & PVA
        @test res.metrics[:fast_flowering_breeding_ne] <
            res.metrics[:conventional_breeding_ne]
        @test 0.5 < res.metrics[:fast_flowering_15yr_retention] < 1.0
        @test res.metrics[:polygenic_evolvability] > 0.0
        @test res.metrics[:polygenic_lande_response] > 0.0
        @test res.metrics[:ecoevo_assisted_final_N] > res.metrics[:ecoevo_wild_final_N]
        @test res.metrics[:pva_fast_flowering_ext_prob] <
            res.metrics[:pva_no_intervention_ext_prob]
        @test res.metrics[:pva_graft_ext_prob] < res.metrics[:pva_no_intervention_ext_prob]

        # Biodiversity intactness (44 obligate & 955 associated ash species)
        @test 0.0 < res.metrics[:recommended_bii] <= 1.0
        @test 0.0 < res.metrics[:recommended_obligate_intactness] <= 1.0

        # Plural value frames reverse PROMETHEE top rankings
        gov = res.stages.governance
        top_forestry = gov.promethee_forestry.ranking[1]
        top_biodiv = gov.promethee_biodiversity.ranking[1]
        top_precaut = gov.promethee_precautionary.ranking[1]
        @test length(unique([top_forestry, top_biodiv, top_precaut])) == 3
        @test gov.schulze.winner isa Symbol

        # DecisionAnalysis VOI: in-planta/litter persistence & graft trials dominate soil DT50
        @test res.metrics[:evpi] > 0.0
        @test res.voi_summary[:robust_evpi_upper] >=
            res.voi_summary[:robust_evpi_lower] > 0.0
        @test res.metrics[:evsi_graft_trial] > 0.0
        @test res.metrics[:evsi_inplanta_litter] > res.metrics[:evsi_soil_dt50]
        @test res.metrics[:evsi_soil_dt50] < 1.0e-6

        # Scenario override sensitivity
        res_high_graft = run_ash_dieback(; seed = 2026, pva_reps = 40, rna_graft_efficacy = 0.85)
        @test isfinite(res_high_graft.metrics[:expected_utility_recommended])

        # Resilience side-effect audit (fast_flowering_breeding breaches veteran obligate floor)
        aud05 = res.stages.resilience_audit
        @test aud05 isa ResilienceSideEffectAudit
        @test aud05.coerced_resilience_detected
        @test aud05.guardrailed_feasible
        @test aud05.guardrailed_pure_action === :mature_tree_ribozyme_graft
        @test 0.0 < aud05.shadow_cost_mixed <= aud05.shadow_cost_pure + 1.0e-8
        @test res.metrics[:audit_proxy_deficiency] > 0.2
    end

    # =========================================================================
    # Case 06: Bumblebee Microbiome Engineering vs Neonicotinoids
    # =========================================================================
    @testset "Case 06: bumblebee_microbiome provenance, citations & scenario" begin
        spec = bumblebee_microbiome_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :bumblebee_microbiome
        @test spec.slug == "06_bumblebee_microbiome_neonics"
        @test :bumblebee_microbiome in list_case_studies()
        @test case_study_spec(:bumblebee_microbiome).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :bumblebee_microbiome
        @test audit.n_parameters == 15
        @test audit.n_gaps == 7
        @test audit.grade_counts[:empirical] == 5
        @test audit.grade_counts[:proxy_taxon] == 4
        @test audit.grade_counts[:knowledge_gap] == 6
        @test length(spec.key_citations) == 26
        _assert_all_citations_verified(spec, bib_keys)

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("imidacloprid_queen_reduction", etab)
        @test occursin("in_vivo_neonic_clearance_frac", etab)
        @test occursin("bee_in_vivo_detox_kinetics", gtab)
        @test occursin("bee_metabolite_toxicity", gtab)

        scen_def = bumblebee_microbiome_scenario()
        @test scen_def.imidacloprid_queen_reduction ≈ 0.85
        @test scen_def.thiamethoxam_colony_init_reduction ≈ 0.26
        @test scen_def.proxy_highcopy_plasmid_ret_7d ≈ 0.28
        @test scen_def.horizon == 20

        scen_custom = bumblebee_microbiome_scenario(;
            horizon = 15, pva_reps = 40,
            in_vivo_clearance = 0.7,
            colony_retention_12wk = 0.8
        )
        @test scen_custom.horizon == 15
        @test scen_custom.pva_reps == 40
        @test scen_custom.in_vivo_neonic_clearance_frac ≈ 0.7
        @test scen_custom.colony_construct_retention_12wk ≈ 0.8

        @test_throws ArgumentError bumblebee_microbiome_scenario(; horizon = 2)
        @test_throws ArgumentError bumblebee_microbiome_scenario(; pva_reps = 5)
        @test_throws ArgumentError bumblebee_microbiome_scenario(; in_vivo_clearance = 1.5)
        @test_throws ArgumentError bumblebee_microbiome_scenario(; metabolite_toxicity = -0.1)
    end

    @testset "Case 06: run_bumblebee_microbiome live pipeline & knowledge-gap invariants" begin
        res = run_bumblebee_microbiome(; seed = 2026)
        res2 = run_bumblebee_microbiome(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :bumblebee_microbiome
        @test res.recommended_action === :neonic_phaseout_floral_buffer
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # WildlifeEpidemiology: rapid pBBR1 plasmid decay (Chhun2024) vs chromosomal retention (Lariviere2024)
        @test res.metrics[:pbbr1_day14_retention] < res.metrics[:pbbr1_day7_retention]
        @test res.metrics[:chromosomal_12wk_retention] >
            res.metrics[:pbbr1_day14_retention]
        @test res.metrics[:coinfection_wildtype_r0] >
            res.metrics[:coinfection_engineered_r0] > 0.0
        @test res.metrics[:sympatric_spillover_peak] > 0.0

        # Colony MPM & PVA: neonicotinoids collapse baseline; phase-out rescues colony viability
        @test res.metrics[:baseline_annual_lambda] < 1.0
        @test res.metrics[:phaseout_annual_lambda] > 1.0
        @test res.metrics[:pva_phaseout_ext_prob] <
            res.metrics[:pva_no_intervention_ext_prob]

        # Bipartite pollination network: realistic nestedness & whole-guild benefit of phase-out
        @test 0.0 < res.metrics[:network_connectance] < 1.0
        @test res.metrics[:network_nodf] > 50.0
        @test res.metrics[:network_wnodf] > 0.0
        @test 0.0 <= res.metrics[:network_h2_prime] <= 1.0
        @test res.metrics[:phaseout_nontarget_pollinator_eq] >
            res.metrics[:paratransgenesis_nontarget_pollinator_eq]

        # ExpertElicitation & Credal ambiguity: genuine expert disagreement & credal overlap
        @test res.stages.decision.credal_problem.belief isa DecisionAnalysis.CredalSet
        @test length(res.stages.decision.credal_problem.belief.states) == 16
        @test res.metrics[:expert_disagreement_fraction] > 0.3
        @test res.metrics[:expert_mean_js_divergence] > 0.1
        @test res.metrics[:n_eadmissible_actions] >= 2.0
        @test DecisionAnalysis.first_choice(res.stages.decision.gamma_maximin) ===
            :neonic_phaseout_floral_buffer

        # Info-gap robustness: phase-out strictly more robust than unverified paratransgenesis
        @test res.metrics[:infogap_robustness_phaseout] >
            res.metrics[:infogap_robustness_paratransgenesis]

        # Value of information: high EVPI across the 6 knowledge gaps & positive PK assay EVSI
        @test res.metrics[:evpi] > 1.0
        @test res.voi_summary[:robust_evpi_upper] >
            res.voi_summary[:robust_evpi_lower] > 0.0
        @test res.voi_summary[:evppi_in_vivo_clearance] > 0.0
        @test res.metrics[:evsi_caged_pk_assay] > 0.0

        # Resilience side-effect audit (neonic phase-out aligns observable KPI & latent guardrails)
        aud06 = res.stages.resilience_audit
        @test aud06 isa ResilienceSideEffectAudit
        @test !aud06.coerced_resilience_detected
        @test aud06.guardrailed_feasible
        @test aud06.guardrailed_pure_action === :neonic_phaseout_floral_buffer
        @test aud06.shadow_cost_mixed == 0.0
        @test res.metrics[:audit_proxy_deficiency] > 0.2
    end

    # =========================================================================
    # Case 07: Adriatic Octopus vulgaris - Callinectes sapidus Biocontrol
    # =========================================================================
    @testset "Case 07: octopus_blue_crab provenance, citations & scenario" begin
        spec = octopus_blue_crab_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :octopus_blue_crab
        @test spec.slug == "07_octopus_blue_crab_biocontrol"
        @test :octopus_blue_crab in list_case_studies()
        @test case_study_spec(:octopus_blue_crab).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :octopus_blue_crab
        @test audit.n_parameters == 17
        @test audit.n_gaps == 6
        @test audit.grade_counts[:empirical] == 9
        @test audit.grade_counts[:proxy_taxon] == 2
        @test audit.grade_counts[:knowledge_gap] == 6
        @test length(spec.key_citations) == 27
        _assert_all_citations_verified(spec, bib_keys)

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("octo_activity_radius_m", etab)
        @test occursin("crab_cannibalism_kappa", etab)
        @test occursin("crab_hydra_cannibalism", gtab)
        @test occursin("octo_salinity_spatial_overlap", gtab)

        scen_def = octopus_blue_crab_scenario()
        @test scen_def.octo_activity_radius_m ≈ 121.8
        @test scen_def.shepherd_overcomp_beta ≈ 1.8
        @test scen_def.horizon_days == 360
        @test scen_def.ca_steps == 40

        scen_custom = octopus_blue_crab_scenario(;
            horizon_days = 240, ca_steps = 20,
            crab_cannibalism_kappa = 0.04,
            salinity_overlap = 0.6
        )
        @test scen_custom.horizon_days == 240
        @test scen_custom.ca_steps == 20
        @test scen_custom.crab_cannibalism_kappa ≈ 0.04
        @test scen_custom.salinity_habitat_overlap ≈ 0.6

        @test_throws ArgumentError octopus_blue_crab_scenario(; horizon_days = 60)
        @test_throws ArgumentError octopus_blue_crab_scenario(; ca_steps = 2)
        @test_throws ArgumentError octopus_blue_crab_scenario(; crab_cannibalism_kappa = -0.1)
        @test_throws ArgumentError octopus_blue_crab_scenario(; salinity_overlap = 1.2)
    end

    @testset "Case 07: run_octopus_blue_crab live pipeline, Hydra rebound & MI-vs-EVSI reversal" begin
        res = run_octopus_blue_crab(; seed = 2026)
        res2 = run_octopus_blue_crab(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :octopus_blue_crab
        @test res.recommended_action === :inlet_targeted_combined
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # FoodWebDynamics, CommunityMatrices & ResilienceCore
        @test 0.0 < res.metrics[:foodweb_connectance] <= 1.0
        @test res.metrics[:foodweb_octopus_trophic_level] > 2.5
        @test res.metrics[:combined_final_clams] > res.metrics[:baseline_final_clams]
        @test res.metrics[:combined_recovery_debt] < res.metrics[:baseline_recovery_debt]

        # Seadrift-style Hydra cannibalism rebound & CVaR(10%) tail risk
        @test res.metrics[:hydra_peak_juv_trapping_strong] >
            res.metrics[:hydra_peak_juv_none_strong]
        @test res.metrics[:hydra_peak_juv_trapping_strong] >
            res.metrics[:hydra_peak_juv_trapping_weak]
        @test res.metrics[:cvar10_inlet_combined] > res.metrics[:cvar10_adult_trapping]

        # CellularAutomataCore: brackish lagoonal refuge shields crabs; inlet reefs beat offshore reefs
        @test res.stages.spatial_ca.inlet_reefs.zone_summary[:lagoon].cell_count == 18 * 12
        @test res.metrics[:ca_lagoon_crab_frac_inlet] >
            res.metrics[:ca_coast_crab_frac_inlet]
        @test res.metrics[:ca_lagoon_crab_frac_inlet] > 0.7
        @test res.metrics[:ca_coast_crab_frac_inlet] <
            res.metrics[:ca_coast_crab_frac_baseline]
        @test res.metrics[:ca_total_crab_frac_inlet] <
            res.metrics[:ca_total_crab_frac_offshore]

        # EcologicalMonitoring + DecisionAnalysis: MI-vs-EVSI rank reversal!
        @test any(r -> r.rank_reversal, res.stages.monitoring.mi_evsi_comparison)
        @test res.metrics[:mi_plankton_tow_bits] > res.metrics[:mi_trap_ratio_bits]
        @test res.metrics[:evsi_trap_ratio] > res.metrics[:evsi_plankton_tow]
        @test res.metrics[:evsi_trap_ratio] > 1.0
        @test res.metrics[:evsi_uncorrected_d15n] < res.metrics[:evsi_trap_ratio]
        @test res.metrics[:evpi] > 0.0
        @test res.metrics[:evmi_hydra] > 0.0

        # AdaptiveManagement 4-season MDP outperforms static management
        @test res.metrics[:mdp_adaptive_gain] > 0.0
        @test res.metrics[:mdp_optimal_mean_value] > 0.0
        @test length(res.stages.adaptive.optimal_policy.policy) == 4

        # Resilience side-effect audit (adult trapping breaches Hydra juvenile-rebound guardrail)
        aud07 = res.stages.resilience_audit
        @test aud07 isa ResilienceSideEffectAudit
        @test aud07.coerced_resilience_detected
        @test aud07.guardrailed_feasible
        @test aud07.naive_action === :adult_biased_crab_trapping
        @test aud07.guardrailed_pure_action === :inlet_targeted_combined
        @test 0.0 < aud07.shadow_cost_mixed <= aud07.shadow_cost_pure + 1.0e-8
        @test res.metrics[:audit_proxy_deficiency] > 0.2
    end

    # =========================================================================
    # Case 08: Yellowstone Grey Wolf Reintroduction
    # =========================================================================
    @testset "Case 08: yellowstone_wolves provenance, citations & scenario" begin
        spec = yellowstone_wolves_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :yellowstone_wolves
        @test spec.slug == "08_yellowstone_wolf_reintroduction"
        @test :yellowstone_wolves in list_case_studies()
        @test case_study_spec(:yellowstone_wolves).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :yellowstone_wolves
        @test audit.n_parameters == 14
        @test audit.n_gaps == 5
        @test audit.grade_counts[:empirical] == 10
        @test audit.grade_counts[:knowledge_gap] == 4
        @test length(spec.key_citations) == 15
        _assert_all_citations_verified(spec, bib_keys)

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("canadian_founders_total", etab)
        @test occursin("willow_escape_height_m", etab)
        @test occursin("riparian_hysteresis_barrier", etab)
        @test occursin("wolf_riparian_hysteresis", gtab)
        @test occursin("wolf_boundary_harvest_connectivity", gtab)

        scen_def = yellowstone_wolves_scenario()
        @test scen_def.canadian_founders_total ≈ 31.0
        @test scen_def.pedigree_ne_nc_ratio ≈ 0.29
        @test scen_def.nrm_effective_migrants_gen ≈ 5.4
        @test scen_def.willow_escape_height_m ≈ 2.0
        @test scen_def.horizon == 40

        scen_custom = yellowstone_wolves_scenario(;
            horizon = 25, pva_reps = 40,
            riparian_hysteresis_barrier = 0.7,
            behavioral_cascade_weight = 0.35
        )
        @test scen_custom.horizon == 25
        @test scen_custom.pva_reps == 40
        @test scen_custom.riparian_hysteresis_barrier ≈ 0.7
        @test scen_custom.behavioral_cascade_weight ≈ 0.35

        @test_throws ArgumentError yellowstone_wolves_scenario(; horizon = 5)
        @test_throws ArgumentError yellowstone_wolves_scenario(; pva_reps = 5)
        @test_throws ArgumentError yellowstone_wolves_scenario(;
            riparian_hysteresis_barrier = 1.5
        )
        @test_throws ArgumentError yellowstone_wolves_scenario(;
            behavioral_cascade_weight = -0.1
        )
    end

    @testset "Case 08: run_yellowstone_wolves live pipeline, genetics & Hobbs 2024 hysteresis" begin
        res = run_yellowstone_wolves(; seed = 2026)
        res2 = run_yellowstone_wolves(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :yellowstone_wolves
        @test res.recommended_action === :wolf_plus_bda_hydrological_restoration
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # EffectivePopulationSize: founder 7-gen retention ~0.87 (vonHoldt2024) & NRM gene flow
        @test 0.8 <= res.metrics[:founder_7gen_retention] <= 0.92
        @test res.metrics[:founder_7gen_exact_ne] > 15.0
        @test res.metrics[:demographic_ne_at_105] > 30.0
        @test res.metrics[:nrm_harvest_fst] > res.metrics[:nrm_esa_fst]

        # PopulationViability: boundary harvest raises extinction risk; genetic rescue lowers inbreeding
        @test res.metrics[:pva_harvest_ext_prob] > res.metrics[:pva_protected_ext_prob]
        @test res.metrics[:pva_protected_ext_prob] < 0.25
        @test res.metrics[:pva_harvest_inbreeding_final] > 0.0
        @test res.metrics[:pva_rescue_inbreeding_reduction] > 0.0

        # FoodWebDynamics & CommunityMatrices
        @test res.metrics[:foodweb_wolf_trophic_level] ≈ 3.0
        @test res.metrics[:glv_wolf_to_willow_press] > 0.0
        @test res.metrics[:glv_press_sensitivity] > 0.0

        # DynamicalResilience: Hobbs (2024) / Marshall (2013) hydrological hysteresis
        # resists willow recovery from wolf reintroduction alone, while BDA unlocks recovery!
        @test res.metrics[:willow_25yr_linear_wolf_only] > 2.0
        @test res.metrics[:willow_25yr_hysteresis_wolf_only] < 2.0
        @test res.metrics[:willow_25yr_hysteresis_wolf_plus_bda] > 2.0
        @test res.metrics[:hysteresis_n_attractors_wolf_only] == 2.0
        @test res.metrics[:hysteresis_n_attractors_wolf_bda] == 1.0
        @test res.metrics[:hysteresis_potential_barrier] > 0.0
        @test res.metrics[:hysteresis_kramers_escape_time] > 1.0
        @test 0.0 < res.metrics[:hysteresis_fold_bda_threshold] < 1.0
        @test res.stages.hysteresis.discrete_low_stable === true

        # SocioEcologicalGames: proactive non-lethal deterrence induces rancher tolerance
        @test res.metrics[:stackelberg_agency_payoff] ≈ 84.0
        @test res.metrics[:stackelberg_rancher_payoff] ≈ 76.0
        sse_p = res.stages.governance.sse_pure
        @test sse_p.is_pure
        @test sse_p.leader_action == 2
        @test sse_p.leader_action_name === :nonlethal_coexistence_subsidy
        @test res.stages.governance.leader_action_name === :nonlethal_coexistence_subsidy
        @test sse_p.follower_action_name === :cooperate_tolerance

        # DecisionAnalysis: EVMI & EVSI favour hydrological BDA pilot over winter wolf census
        @test res.metrics[:evmi_cascade_vs_hysteresis] > 0.0
        @test res.metrics[:evpi] > 0.0
        @test res.metrics[:evsi_hydro_pilot] > res.metrics[:evsi_wolf_census]
        @test res.metrics[:evsi_hydro_pilot] > 1.0

        # Resilience side-effect audit (wolf protection alone breaches willow hysteresis & NRM F_ST)
        aud08 = res.stages.resilience_audit
        @test aud08 isa ResilienceSideEffectAudit
        @test aud08.coerced_resilience_detected
        @test aud08.guardrailed_feasible
        @test aud08.naive_action === :wolf_protection_only
        @test aud08.guardrailed_pure_action === :wolf_plus_bda_hydrological_restoration
        @test 0.0 < aud08.shadow_cost_mixed <= aud08.shadow_cost_pure + 1.0e-8
        @test res.metrics[:audit_proxy_deficiency] > 0.2
    end
end
