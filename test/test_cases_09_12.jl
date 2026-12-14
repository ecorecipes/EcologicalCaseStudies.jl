using Test
using EcologicalCaseStudies
using EcosystemEnergetics: EcosystemEnergetics
using EffectivePopulationSize: EffectivePopulationSize
using LandscapeDisturbance: LandscapeDisturbance

function _load_bib_keys()
    bib_path = normpath(joinpath(@__DIR__, "..", "vignettes", "references.bib"))
    @assert isfile(bib_path) "references.bib not found at $bib_path"
    text = read(bib_path, String)
    keys_set = Set{String}()
    for m in eachmatch(r"@[A-Za-z]+\s*\{\s*([^,\s]+)\s*,", text)
        push!(keys_set, String(m.captures[1]))
    end
    return keys_set
end

function _check_spec_provenance_and_bib(
        spec::CaseStudySpec,
        bib_keys::Set{String};
        expected_id::Symbol,
        expected_slug::String,
        expected_n_params::Int,
        expected_n_gaps::Int,
        expected_n_cites::Int
    )
    @test spec.id === expected_id
    @test spec.slug == expected_slug
    prov = verify_provenance(spec)
    @test prov.id === expected_id
    @test prov.n_parameters == expected_n_params
    @test prov.n_gaps == expected_n_gaps
    @test expected_id in list_case_studies()
    @test case_study_spec(expected_id).slug == expected_slug
    @test length(spec.parameters) == expected_n_params
    @test length(spec.knowledge_gaps) == expected_n_gaps
    @test length(spec.key_citations) == expected_n_cites
    ev_md = evidence_table(spec)
    gap_md = knowledge_gap_table(spec)
    @test ev_md isa String && occursin(string(spec.parameters[1].name), ev_md)
    @test gap_md isa String && occursin(string(spec.knowledge_gaps[1].id), gap_md)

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

function _check_finite_and_deterministic(run_fn; seed::Int = 2026)
    t0 = time()
    r1 = run_fn(; seed = seed)
    elapsed = time() - t0
    r2 = run_fn(; seed = seed)

    @test r1 isa CaseStudyResult
    @test r1.recommended_action === r2.recommended_action
    @test keys(r1.metrics) == keys(r2.metrics)
    for (k, v) in r1.metrics
        @test isfinite(v)
        @test isapprox(v, r2.metrics[k]; atol = 1.0e-12, rtol = 1.0e-12)
    end
    @test keys(r1.voi_summary) == keys(r2.voi_summary)
    for (k, v) in r1.voi_summary
        @test isfinite(v)
        @test isapprox(v, r2.voi_summary[k]; atol = 1.0e-12, rtol = 1.0e-12)
    end
    @test r1.voi_summary[:evpi] >= -1.0e-12
    @test elapsed < 20.0
    aud = r1.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.guardrailed_feasible
    @test aud.guardrailed_pure_action !== nothing
    @test 0.0 <= aud.shadow_cost_mixed <= aud.shadow_cost_pure + 1.0e-8
    @test haskey(r1.metrics, :audit_coerced_resilience)
    @test r1.metrics[:audit_guardrailed_feasible] == 1.0
    @test haskey(r1.metrics, :audit_proxy_deficiency)
    return r1, elapsed
end

@testset "EcologicalCaseStudies Cases 09-12" begin
    bib_keys = _load_bib_keys()
    @test !isempty(bib_keys)

    # ========================================================================
    # Case 09 — UK Eurasian Beaver Reintroduction
    # ========================================================================
    @testset "Case 09: uk_beavers" begin
        spec = uk_beavers_spec()
        _check_spec_provenance_and_bib(
            spec,
            bib_keys;
            expected_id = :uk_beavers,
            expected_slug = "09_uk_beaver_reintroduction",
            expected_n_params = 18,
            expected_n_gaps = 4,
            expected_n_cites = 17
        )

        sc = uk_beavers_scenario()
        @test sc.spec.id === :uk_beavers
        @test_throws ArgumentError uk_beavers_scenario(; storm_rain_small_mm = -5.0)
        @test_throws ArgumentError uk_beavers_scenario(;
            storm_rain_small_mm = 80.0,
            storm_rain_extreme_mm = 40.0
        )
        @test_throws ArgumentError uk_beavers_scenario(; n_founder_families = 1)
        @test_throws ArgumentError uk_beavers_scenario(; pes_budget_k = 0.0)

        res, dt09 = _check_finite_and_deterministic(run_uk_beavers)
        @info "Case 09 (uk_beavers) runtime" seconds = round(dt09; digits = 3) action = res.recommended_action

        # Hydrological invariants (Puttock2017/2021; Brazier2020/2021)
        hyd = res.stages.hydrology
        @test hyd.nash_uh isa LandscapeDisturbance.NashUnitHydrograph
        @test hyd.dam_cascade isa LandscapeDisturbance.DamCascadeSpec
        @test hyd.storm_small_beaver.peak_attenuated_m3s <
            hyd.storm_small_base.peak_natural_m3s
        @test hyd.storm_extreme_beaver.overtopped === true
        @test hyd.peak_flow_beaver_small < hyd.peak_flow_base_small
        @test hyd.peak_attenuation_small > 0.25
        @test hyd.peak_attenuation_small > hyd.peak_attenuation_extreme
        @test hyd.ga_wetland_runoff_mm <= hyd.ga_grassland_runoff_mm
        @test hyd.sediment_trapped_kg_m2 > 0.0
        @test hyd.carbon_stored_t > 0.0

        # River dendritic connectivity & migratory salmonid trade-off
        conn = res.stages.connectivity
        @test conn.dci_d_dammed < conn.dci_d_open
        @test conn.dci_d_dry_autumn < conn.dci_d_dammed
        @test conn.dci_d_mitigated > conn.dci_d_dammed
        @test conn.dci_p_mitigated >= conn.dci_p_dammed
        @test conn.dci_d_mitigated <= conn.dci_d_open + 1.0e-9

        # Wetland plant & macroinvertebrate biodiversity lift (Law2016/2017)
        bio = res.stages.biodiversity
        @test bio.beaver_q0.alpha > bio.control_q0.alpha
        @test bio.beaver_q1.gamma > bio.control_q1.gamma
        @test bio.richness_gain_realized > 0.3

        # Founder genetics & PVA (Senn2014; CampbellPalmer2020; NaturalEngland2025)
        gen = res.stages.genetics
        @test gen.mean_F_gen3_a69 <= gen.mean_F_gen3_narrow
        @test gen.bottleneck_narrow.exact_estimate.value <
            gen.bottleneck_a69.exact_estimate.value
        @test gen.assisted_gene_flow.rescued.final_extinction_prob <=
            gen.assisted_gene_flow.baseline.final_extinction_prob + 0.05

        # Spatial reach planning & PES contract design
        plan = res.stages.planning
        @test !isempty(plan.selected_reaches)
        @test plan.solution.cost <= sc.pes_budget_k + 1.0e-6
        @test res.stages.governance.pes_menu.regulator_welfare > 0.0
        @test !isempty(res.stages.governance.pure_nash)

        # VOI invariants
        voi = res.voi_summary
        @test voi[:evpi] > 0.0
        @test voi[:evsi_telemetry_audit] > 0.0
        @test -1.0e-12 <= voi[:evppi_extreme_flood] <= voi[:evpi] + 1.0e-9
        @test -1.0e-12 <= voi[:evppi_salmonid_passage] <= voi[:evpi] + 1.0e-9
        @test -1.0e-12 <= voi[:evppi_conflict_cost] <= voi[:evpi] + 1.0e-9
        @test -1.0e-12 <= voi[:evsi_telemetry_audit] <= voi[:evpi] + 1.0e-9
        @test voi[:robust_evpi_lower] <= voi[:robust_evpi_upper] + 1.0e-9
    end

    # ========================================================================
    # Case 10 — UK Oak Woodlands (IMPULSA & SPEED)
    # ========================================================================
    @testset "Case 10: oak_woodlands" begin
        spec = oak_woodlands_spec()
        _check_spec_provenance_and_bib(
            spec,
            bib_keys;
            expected_id = :oak_woodlands,
            expected_slug = "10_oak_impulsa_speed_woodlands",
            expected_n_params = 14,
            expected_n_gaps = 4,
            expected_n_cites = 23
        )

        sc = oak_woodlands_scenario()
        @test sc.spec.id === :oak_woodlands
        @test_throws ArgumentError oak_woodlands_scenario(; site_aridity = 1.5)
        @test_throws ArgumentError oak_woodlands_scenario(; priming_durability_yr = 0.0)
        @test_throws ArgumentError oak_woodlands_scenario(; constitutive_rgr_cost = 1.0)
        @test_throws ArgumentError oak_woodlands_scenario(; fast_flowering_broodstock = 1)

        res, dt10 = _check_finite_and_deterministic(run_oak_woodlands)
        @info "Case 10 (oak_woodlands) runtime" seconds = round(dt10; digits = 3) action = res.recommended_action

        # Demography & constitutive vs primed_max growth-defence trade-off (VanHulten2006)
        dem = res.stages.demography
        @test dem.env_mast.state_names == [:mast_year, :moderate_year, :lean_year]
        @test dem.net_repro_rate > 1.0
        @test dem.lambda_primed_max > dem.lambda_untreated
        @test dem.lambda_primed_max > dem.lambda_constitutive
        @test dem.stochastic_lambda_primed_max > dem.stochastic_lambda_untreated
        @test dem.generation_time_yr > 5.0

        # Seasonal mildew epidemiology (Hamelin2016; Marcais2009/2014)
        epi = res.stages.epidemiology
        @test isapprox(epi.tpc_optimum_degC, 21.5; atol = 1.0e-6)
        @test epi.germination_at_tmax == 0.0
        @test epi.floquet_r0_primed < epi.floquet_r0_untreated
        @test epi.floquet_r0_fungicide < epi.floquet_r0_untreated
        @test epi.mean_mildew_burden_primed < epi.mean_mildew_burden_untreated

        # Genetics & pulse recovery debt (Flachowsky2011; SanchezLucas2025; Barres2024)
        gr = res.stages.genetics_resilience
        @test gr.fast_flowering_ne_broad > gr.fast_flowering_ne_narrow
        @test gr.fast_flowering_het_retention_broad > gr.fast_flowering_het_retention_narrow
        @test gr.recovery_debt_impulsa < gr.recovery_debt_untreated
        @test gr.recovery_debt_impulsa < gr.recovery_debt_constitutive
        @test gr.resistance_impulsa > gr.resistance_untreated

        # Nursery QC ObservationChannel -> Experiment bridge & adaptive management
        mon = res.stages.monitoring
        @test mon.qc_mutual_information_bits > 0.25
        @test mon.qc_posterior_primed_given_inducible > mon.qc_prior[2]
        @test mon.qc_posterior_stunted_given_stunted_readout > mon.qc_prior[3]
        @test 0.0 < mon.field_baci_power <= 1.0
        @test res.stages.adaptive.structural_evpi >= 0.0

        # Portfolio VOI bounds
        dec = res.stages.decision
        @test dec.evsi_nursery_qc > 0.0
        @test 0.0 <= dec.evppi_durability <= dec.evpi + 1.0e-9
        @test 0.0 <= dec.evppi_recalcitrant_storage <= dec.evpi + 1.0e-9
        @test 0.0 <= dec.evppi_crosstalk <= dec.evpi + 1.0e-9
        @test 0.0 <= dec.evsi_factorial_trial <= dec.evpi + 1.0e-9
        @test 0.0 <= dec.evsi_durability_monitoring <= dec.evpi + 1.0e-9
    end

    # ========================================================================
    # Case 11 — ARIA FutureMoss Peatland Restoration
    # ========================================================================
    @testset "Case 11: futuremoss_peatlands" begin
        spec = futuremoss_peatlands_spec()
        _check_spec_provenance_and_bib(
            spec,
            bib_keys;
            expected_id = :futuremoss_peatlands,
            expected_slug = "11_futuremoss_peatland_restoration",
            expected_n_params = 13,
            expected_n_gaps = 4,
            expected_n_cites = 24
        )

        sc = futuremoss_peatlands_scenario()
        @test sc.spec.id === :futuremoss_peatlands
        @test_throws ArgumentError futuremoss_peatlands_scenario(; warming_degC = -1.0)
        @test_throws ArgumentError futuremoss_peatlands_scenario(;
            within_species_h2_spread = 1.5
        )
        @test_throws ArgumentError futuremoss_peatlands_scenario(;
            carbon_price_gbp_tco2 = 0.0
        )

        res, dt11 = _check_finite_and_deterministic(run_futuremoss_peatlands)
        @info "Case 11 (futuremoss_peatlands) runtime" seconds = round(dt11; digits = 3) action = res.recommended_action

        # Blanket-bog bioclimatic contraction under warming (GallegoSala2010/2013)
        bio = res.stages.bioclimate
        @test bio.aoo_warming < bio.aoo_baseline
        @test bio.aoo_ratio < 0.65
        @test bio.mess_fraction_novel > 0.0

        # Clymo (1984) & Evans (2021) peatland GHG + Weitzman declining discounting
        en = res.stages.energetics
        @test en.peatland_model_native isa EcosystemEnergetics.PeatlandWaterTableModel
        @test en.peatland_balance_rewetted.net_ghg_tCO2e_ha_yr <
            en.peatland_balance_degraded.net_ghg_tCO2e_ha_yr
        @test isapprox(en.clymo_asymptotic_mass_kg_m2, 500.0; atol = 1.0e-6)
        @test en.ghg_rewetted_tco2e_ha_yr < en.ghg_degraded_tco2e_ha_yr
        @test en.ghg_futuremoss_tco2e_ha_yr < en.ghg_rewetted_tco2e_ha_yr
        @test en.npv_rewetted_const_gbp_ha > en.npv_degraded_const_gbp_ha
        @test en.npv_futuremoss_const_gbp_ha > en.npv_rewetted_const_gbp_ha
        @test en.npv_futuremoss_weitzman_gbp_ha > en.npv_futuremoss_const_gbp_ha

        # Bistable drying tipping point & resilience barrier (Keane2025b; HajekBeckett2008)
        # EcologicalCaseStudies-004: high carpet attractors recovered from ODE steady states (J < 0)
        tip = res.stages.tipping
        @test isapprox(tip.high_attractor_native, 0.736; atol = 0.01)
        @test isapprox(tip.high_attractor_tolerant, 0.759; atol = 0.01)
        @test tip.high_attractor_tolerant > tip.high_attractor_native
        @test tip.jacobian_slope_native < 0.0
        @test tip.n_attractors_native == 2
        @test tip.n_saddles_native == 1
        @test tip.potential_barrier_native > 0.0
        @test tip.potential_barrier_tolerant > tip.potential_barrier_native
        @test tip.kramers_escape_tolerant > tip.kramers_escape_native

        # Eco-evolutionary climate tracking & HiGHS spatial triage
        gen = res.stages.genetics
        @test gen.critical_speed_high_h2 > gen.critical_speed_low_h2
        @test gen.donor_ne_diverse > gen.donor_ne_narrow
        @test !isempty(res.stages.planning.selected_robust)
        @test res.stages.planning.cost_robust <= sc.conservation_budget + 1.0e-6

        # Core Turetsky (2025) VOI invariant: unmeasured within-species h^2 spread bounds phenotyping VOI
        dec = res.stages.decision
        @test dec.evppi_within_species_h2 > 0.0
        @test dec.evsi_uk_phenotyping > 0.0
        @test dec.evsi_uk_phenotyping <= dec.evppi_within_species_h2 + 1.0e-9
        @test dec.evppi_within_species_h2 <= dec.evpi + 1.0e-9
        @test dec.conjunctive_voi isa EcologicalCaseStudies.DecisionAnalysis.ConjunctiveVOIScreen
        @test length(dec.conjunctive_voi.pairs) == 1
        @test dec.conjunctive_voi.pairs[1].evsi >= maximum(dec.conjunctive_voi.single_evsi) - 1.0e-9
        @test dec.guardrailed_evpi >= 0.0
        @test isfinite(dec.guardrailed_evpi)

        res_collapsed = run_futuremoss_peatlands(;
            seed = 2026,
            within_species_h2_spread = 0.0
        )
        @test isapprox(
            res_collapsed.voi_summary[:evppi_within_species_h2],
            0.0;
            atol = 1.0e-10
        )
        @test isapprox(
            res_collapsed.voi_summary[:evsi_uk_phenotyping],
            0.0;
            atol = 1.0e-10
        )
        @test res.voi_summary[:evsi_uk_phenotyping] >
            res_collapsed.voi_summary[:evsi_uk_phenotyping]

        # Stage 7: ExpertElicitation IDEA workshop + PERT/Metalog + 2D-MC (mc2d) epistemic VOI
        em = res.stages.elicitation_mc2d
        @test em.workshop isa EcologicalCaseStudies.ExpertElicitation.ElicitationWorkshop
        @test em.metalog_h2_feasible
        @test em.metalog_plug_feasible
        @test 0.05 < em.h2_cooke_median < 0.5
        @test 0.2 < em.plug_cooke_median < 0.85
        @test 0.05 < em.cross_cooke_median < 0.6
        @test em.prob_low_cross.median < em.prob_low_rewet.median
        @test em.tornado_variability.median[1] < 0.0
        @test em.tornado_uncertainty.correlations[1, 1] > 0.0
        @test em.evpi_sub > 0.0
        @test em.evppi_h2 > em.evppi_plug
        @test em.evppi_h2 <= em.evpi_sub + 0.01
        @test res.metrics[:mc2d_evpi_sub] == em.evpi_sub
        @test res.voi_summary[:mc2d_epistemic_evppi_h2] == em.evppi_h2
        @test em.mc_problem isa EcologicalCaseStudies.DecisionAnalysis.DecisionProblem
        @test em.sensitivity_vs_voi isa EcologicalCaseStudies.ExpertElicitation.MCSensitivityVOI
        @test em.sensitivity_vs_voi.has_priority_inversion
    end

    # ========================================================================
    # Case 12 — ARIA Marram Grass Coastal Dunes & TA5 Governance
    # ========================================================================
    @testset "Case 12: marram_dunes" begin
        spec = marram_dunes_spec()
        _check_spec_provenance_and_bib(
            spec,
            bib_keys;
            expected_id = :marram_dunes,
            expected_slug = "12_marram_coastal_dunes",
            expected_n_params = 15,
            expected_n_gaps = 5,
            expected_n_cites = 30
        )
        # Verify explicit :structural knowledge gap is recorded (root tensile strength)
        @test any(
            g -> g.id === :marram_root_tensile_strength && g.parameter === :structural,
            spec.knowledge_gaps
        )

        sc = marram_dunes_scenario()
        @test sc.spec.id === :marram_dunes
        @test_throws ArgumentError marram_dunes_scenario(; burial_rate_m_yr = -0.1)
        @test_throws ArgumentError marram_dunes_scenario(;
            value_frame_weight_defence = 1.2
        )
        @test_throws ArgumentError marram_dunes_scenario(; target_migration_rate = 0.0)

        res, dt12 = _check_finite_and_deterministic(run_marram_dunes)
        @info "Case 12 (marram_dunes) runtime" seconds = round(dt12; digits = 3) action = res.recommended_action

        # Burial-stimulation vs lethal smothering (>1.0 m/yr) vs zero-burial pathogen degeneration
        # EcologicalCaseStudies-004: high marram attractor at b=0.31 recovered (~0.829, J < 0)
        dyn = res.stages.dynamics
        @test isapprox(dyn.high_attractor_optimal, 0.829; atol = 0.01)
        @test dyn.jacobian_slope_optimal < 0.0
        @test dyn.vigour_optimal_burial > 0.65
        @test dyn.vigour_smothering < 0.15
        @test dyn.vigour_zero_burial < 0.25
        @test dyn.vigour_optimal_burial > dyn.vigour_zero_burial
        @test dyn.vigour_optimal_burial > dyn.vigour_smothering
        @test dyn.potential_barrier_local > 0.0
        @test dyn.potential_barrier_hybrid > dyn.potential_barrier_local

        # Three-guild dune biodiversity trade-off (Provoost2011; DelgadoFernandez2019)
        bio = res.stages.biodiversity
        @test bio.open_sand_guild_hybrid < bio.open_sand_guild_local
        @test bio.hill_q1_hybrid < bio.hill_q1_local
        @test bio.evenness_hybrid < bio.evenness_local

        # Cross-population GP accuracy decay with F_ST (Aase2025) & outbreeding trade-off
        gp = res.stages.genetics_pva
        @test gp.fst_distant > gp.fst_regional
        @test gp.gp_accuracy_distant < gp.gp_accuracy_regional
        @test gp.gp_accuracy_distant ≈
            EffectivePopulationSize.gp_transfer_accuracy(
            0.65, gp.fst_distant;
            decay_rate = 5.5
        )
        @test 0.0 <= gp.pva_persistence_local <= 1.0
        @test 0.0 <= gp.pva_persistence_selected <= 1.0

        # TA5 Plural Value Frames invert action rankings! (Temmerman2013 vs DelgadoFernandez2019)
        gov = res.stages.governance
        @test gov.promethee_defence_top != gov.promethee_nature_top
        @test !isempty(gov.electre_kernel)
        @test gov.nash_bargaining_product > 0.0

        dec = res.stages.decision
        @test dec.defence_frame_choice != dec.nature_frame_choice
        @test !isempty(dec.rank_reversals_frames)
        @test !isempty(dec.rank_reversals_sweep)
        @test !isempty(dec.one_way_thresholds)
        @test length(dec.policy_regions) >= 2
        @test length(dec.pareto_actions) >= 2

        # VOI invariants on GP accuracy decay & root-pathogen feedback
        @test dec.evpi_defence_frame > 0.0
        @test 0.0 <= dec.evppi_gp_accuracy_defence <= dec.evpi_defence_frame + 1.0e-9
        @test 0.0 <= dec.evppi_pathogen_defence <= dec.evpi_defence_frame + 1.0e-9
        @test 0.0 <= dec.evsi_gp_validation <= dec.evpi_defence_frame + 1.0e-9
        @test 0.0 <= dec.evsi_psf_bioassay <= dec.evpi_defence_frame + 1.0e-9
        vf = dec.value_frame_voi
        @test vf isa EcologicalCaseStudies.DecisionAnalysis.ValueFrameVOIReport
        @test vf.frames == [:balanced, :coastal_defence, :nature_conservation]
        @test !vf.all_frames_agree
        @test vf.evpi[1] ≈ 0.0 atol = 1.0e-12
        @test vf.evpi[2] ≈ dec.evpi_defence_frame atol = 1.0e-12
        @test :gp_validation in vf.any_positive_enbs
    end
end
