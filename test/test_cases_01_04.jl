using Test
using EcologicalCaseStudies
using BipartiteEcologicalNetworks: BipartiteEcologicalNetworks
using DecisionAnalysis: DecisionAnalysis
using EcologicalInterfaces: EcologicalInterfaces

const _BIB_PATH = normpath(joinpath(@__DIR__, "..", "vignettes", "references.bib"))

function _load_bib_keys(path::AbstractString)
    keys = Set{String}()
    for line in eachline(path)
        m = match(r"^\s*@[A-Za-z]+\{([^,\s]+)\s*,", line)
        m === nothing || push!(keys, String(m.captures[1]))
    end
    return keys
end

const _BIB_KEYS = _load_bib_keys(_BIB_PATH)

function _check_spec_common(
        spec::CaseStudySpec, expected_id::Symbol,
        expected_slug::AbstractString, n_params::Int, n_gaps::Int
    )
    @test spec.id === expected_id
    @test spec.slug == expected_slug
    @test case_study_spec(expected_id).slug == expected_slug
    @test expected_id in list_case_studies()

    prov = verify_provenance(spec)
    @test prov.id === expected_id
    @test prov.n_parameters == n_params
    @test prov.n_gaps == n_gaps

    # Every key_citation and parameter citation key must exist in vignettes/references.bib
    @test !isempty(spec.key_citations)
    for k in spec.key_citations
        @test k in _BIB_KEYS
    end
    for p in spec.parameters
        for k in p.citation_keys
            @test k in _BIB_KEYS
        end
    end

    # Markdown provenance tables must render non-empty
    etab = evidence_table(spec)
    gtab = knowledge_gap_table(spec)
    @test occursin("| Parameter |", etab)
    @test occursin("| Gap ID |", gtab)
    return nothing
end

function _check_result_common(res::CaseStudyResult, expected_id::Symbol)
    @test res.spec.id === expected_id
    @test res.recommended_action isa Symbol
    @test !isempty(res.metrics)
    @test all(isfinite, values(res.metrics))
    @test !isempty(res.voi_summary)
    @test all(isfinite, values(res.voi_summary))
    @test haskey(res.voi_summary, :evpi)
    @test res.voi_summary[:evpi] >= -1.0e-9
    # Every case study exposes a feasible ResilienceSideEffectAudit
    aud = res.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.guardrailed_feasible
    @test aud.guardrailed_pure_action !== nothing
    @test 0.0 <= aud.shadow_cost_mixed <= aud.shadow_cost_pure + 1.0e-8
    @test !isempty(aud.proxy_channels)
    @test haskey(res.metrics, :audit_coerced_resilience)
    @test haskey(res.metrics, :audit_guardrailed_feasible)
    @test res.metrics[:audit_guardrailed_feasible] == 1.0
    @test haskey(res.metrics, :audit_shadow_cost_mixed)
    @test haskey(res.metrics, :audit_shadow_cost_pure)
    @test haskey(res.metrics, :audit_proxy_deficiency)
    return nothing
end

@testset "Cases 01–04: End-to-End Provenance, Ecology & Decision Tests" begin
    @testset "Case 01: Wildfire, Post-Fire Watershed Runoff, Genetic Viability & Auctions" begin
        spec = wildfire_watershed_spec()
        _check_spec_common(
            spec, :wildfire_watershed, "01_wildfire_watershed_reserves", 13,
            4
        )

        sc = wildfire_watershed_scenario(; seed = 2026)
        @test size(sc.dem.elevation) == (16, 16)
        @test length(sc.patch_cells) == 6
        @test any(sc.fuel_break_mask)

        res = run_wildfire_watershed(; seed = 2026)
        _check_result_common(res, :wildfire_watershed)
        m = res.metrics
        v = res.voi_summary

        # Ecological & physical invariants
        @test m[:rothermel_ros_dry_m_min] > m[:rothermel_ros_baseline_m_min] > 0.0
        @test m[:burned_area_combined_ha] < m[:burned_area_fuel_break_ha] <
            m[:burned_area_no_action_ha]
        @test m[:mean_runoff_prefire_mm] < m[:mean_runoff_postfire_combined_mm] <
            m[:mean_runoff_postfire_fuel_break_mm] < m[:mean_runoff_postfire_no_action_mm]
        @test m[:sediment_yield_combined_t] < m[:sediment_yield_no_action_t]
        @test 0.5 < m[:sdm_roc_auc] <= 1.0
        @test m[:river_dci_prefire] > 0.0

        # Connectivity & genetic viability invariants
        @test EcologicalInterfaces.spatial_orientation(res.stages.connectivity.res_prefire) ===
            :north_up
        @test m[:effective_resistance_prefire] < m[:effective_resistance_postfire_no_action]
        @test m[:effective_resistance_postfire_fuel_break] <
            m[:effective_resistance_postfire_no_action]
        @test m[:pc_postfire_fuel_break] > m[:pc_postfire_no_action] > 0.0
        @test m[:iic_postfire_fuel_break] > m[:iic_postfire_no_action] > 0.0
        @test m[:metapop_ne_postfire_fuel_break] > m[:metapop_ne_postfire_no_action] > 0.0
        @test m[:bottleneck_ne_no_action] < m[:bottleneck_ne_fuel_break] <
            m[:bottleneck_ne_combined]
        @test m[:extinction_prob_combined] <= m[:extinction_prob_fuel_break] <
            m[:extinction_prob_no_action]
        @test m[:persistence_resilience_combined] > m[:persistence_resilience_no_action]
        @test m[:recovery_debt_combined] < m[:recovery_debt_no_action]

        # Reserve design & auction invariants
        @test 0.0 < m[:reserve_boundary_blm] < m[:reserve_boundary_blm0]
        @test m[:reserve_cost_cvar] > 0.0
        @test m[:vcg_total_payment] > 0.0
        @test m[:vcg_cost_saving_vs_fixed] > 0.05
        @test m[:disc_benefit_base_shading] > m[:disc_benefit_high_shading]

        # Decision & VOI invariants
        @test res.recommended_action in res.stages.decision.payoff_table.actions
        @test res.recommended_action !== :no_intervention
        @test m[:expected_gain_over_baseline] > 0.0
        @test v[:evpi] > 0.0
        @test 0.0 < v[:evsi_telemetry_and_fuel_sensors] <= v[:evpi] + 1.0e-9
        @test v[:enbs_telemetry_and_fuel_sensors] > 0.0
        @test v[:robust_evpi_upper] >= v[:robust_evpi_lower] >= 0.0

        # Deterministic reproducibility
        res2 = run_wildfire_watershed(; seed = 2026)
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
    end

    @testset "Case 02: Wildlife Disease Surveillance, Expert Elicitation & ARIA SHIELD" begin
        spec = wildlife_disease_shield_spec()
        _check_spec_common(
            spec, :wildlife_disease_shield, "02_wildlife_disease_shield", 13,
            5
        )

        sc = wildlife_disease_shield_scenario(; seed = 2026)
        @test length(sc.seeds) == 8
        @test length(sc.targets) == 3
        @test length(sc.experts) == 5

        res = run_wildlife_disease_shield(; seed = 2026)
        _check_result_common(res, :wildlife_disease_shield)
        m = res.metrics
        v = res.voi_summary

        # Expert elicitation & BN surveillance invariants
        @test m[:cooke_pw_combined_score] > m[:cooke_ew_combined_score]
        @test m[:cooke_pw_efficacy_median] != m[:cooke_ew_efficacy_median]
        @test m[:expert_variance_within] > 0.0
        @test m[:expert_variance_between] >= 0.0
        @test 0.0 < m[:bn_posterior_bsal_neg_swab] < m[:bn_posterior_bsal_pos_swab] < 1.0

        # Multi-host epidemiology & thermal mismatch invariants
        # EcologicalCaseStudies-002: in-season NGM R0 evaluated at initial susceptible state N0
        @test 10.0 <= m[:bsal_thermal_topt_c] <= 15.0
        @test m[:bsal_r0_no_action] > m[:bsal_r0_native_probiotic] > m[:bsal_r0_cold_consortium] > 1.0
        @test isapprox(m[:bsal_r0_no_action], 5.7; atol = 0.25)
        @test isapprox(m[:bsal_r0_biosecurity], 2.9; atol = 0.25)
        @test isapprox(m[:bsal_r0_native_probiotic], 3.8; atol = 0.25)
        @test isapprox(m[:bsal_r0_shield], 2.9; atol = 0.3)
        @test isapprox(m[:bsal_r0_cold_consortium], 1.9; atol = 0.25)
        # Long-run vaccinated-equilibrium threshold R0 remains subcritical under probiotic strategies
        @test m[:bsal_r0_longrun_shield] < 1.0 < m[:bsal_r0_longrun_no_action]
        @test m[:bsal_r0_longrun_cold_consortium] < 1.0
        @test m[:triturus_survival_180d_cold_consortium] > m[:triturus_survival_180d_native]
        @test m[:pva_extinction_prob_cold_consortium] < m[:pva_extinction_prob_biosecurity]
        # With in-season R0 > 1 properly penalized for probiotic strategies, ex-situ assurance
        # colony is the guardrailed pure optimum (still respecting all resilience guardrails).
        @test res.stages.resilience_audit.guardrailed_pure_action ===
            :ex_situ_assurance_colony
        @test m[:triturus_survival_180d_no_action] <
            m[:triturus_survival_180d_biosecurity] <
            m[:triturus_survival_180d_shield]
        @test 0.0 < m[:probiotic_thermal_perf_at_pond] < 1.0
        @test res.stages.epidemiology.thermal_mismatch_pond.pathogen_refuge === true
        @test res.stages.epidemiology.thermal_mismatch_profile.topt_shift > 0.0
        @test m[:bsal_cold_refuge_fraction] > 0.0

        # Monitoring, PVA & POMDP invariants
        @test 0.0 < m[:swab_corrected_occupancy] < 1.0
        @test m[:edna_mutual_info_bits] > m[:swab_mutual_info_bits] > 0.0
        @test m[:pva_extinction_prob_shield] < m[:pva_extinction_prob_biosecurity] <
            m[:pva_extinction_prob_no_action]
        @test m[:persistence_resilience_shield] > m[:persistence_resilience_no_action]
        @test m[:pomdp_qmdp_value] >= m[:pomdp_pbvi_value] - 1.0e-6
        @test res.stages.adaptive.pbvi_action_b0 in res.stages.adaptive.pomdp.mdp.actions

        # Decision & VOI invariants
        @test res.recommended_action in res.stages.decision.payoff_table.actions
        @test res.recommended_action !== :no_intervention
        @test m[:expected_gain_over_baseline] > 0.0
        @test v[:evpi] > 0.0
        @test v[:evppi_insitu_persistence] > 0.0
        @test v[:evppi_cross_genotype_efficacy] > 0.0
        @test 0.0 < v[:evsi_contained_explant_mesocosm] <= v[:evpi] + 1.0e-9
        @test v[:enbs_contained_explant_mesocosm] > 0.0
        @test v[:robust_evpi_upper] >= v[:robust_evpi_lower] >= 0.0

        # Deterministic reproducibility
        res2 = run_wildlife_disease_shield(; seed = 2026)
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
    end

    @testset "Case 03: Ecosystem-Based Transboundary Fisheries & Food-Web Tipping" begin
        spec = transboundary_fisheries_spec()
        _check_spec_common(
            spec, :transboundary_fisheries, "03_transboundary_fisheries", 12,
            4
        )

        sc = transboundary_fisheries_scenario(; seed = 2026)
        @test length(sc.ecopath_model.groups) == 6
        @test sc.n_nations == 3

        res = run_transboundary_fisheries(; seed = 2026)
        _check_result_common(res, :transboundary_fisheries)
        m = res.metrics
        v = res.voi_summary

        # Ecopath, ENA & Ecosim invariants
        @test 2.5 < m[:ecopath_forage_tl] < m[:ecopath_seabird_tl] < 5.0
        @test 0.1 < m[:ena_relative_ascendency] < 0.9
        @test m[:ena_finn_cycling_index] > 0.0
        @test m[:mti_forage_on_seabirds] > 0.0
        @test m[:ecosim_forage_rel_cury] > m[:ecosim_forage_rel_fishwar] > 0.0
        @test m[:ecosim_seabird_rel_cury] > m[:ecosim_seabird_rel_fishwar] > 0.0

        # Stability, feasibility, diversity & tipping invariants
        @test m[:jacobian_stable_base] == 1.0
        @test m[:jacobian_resilience_base] > m[:jacobian_resilience_topdown] > 0.0
        @test 0.0 < m[:feasibility_omega_genz] <= 1.0
        @test m[:hill_q1_cooperative] > m[:hill_q1_fishwar] > 1.0
        @test m[:pielou_evenness_cooperative] > m[:pielou_evenness_fishwar]
        @test m[:potential_barrier_precautionary] > m[:potential_barrier_heavy]
        @test m[:kramers_escape_time_precautionary] > 1.0
        @test m[:ews_tau_variance] > 0.0
        @test m[:ews_tau_ac1] > 0.0

        # Transboundary game & closed-loop MSE invariants
        @test m[:fishwar_coop_biomass] > m[:fishwar_nash_biomass] > 0.0
        @test 0.0 < m[:fishwar_biomass_ratio] < 1.0
        @test 0.0 < m[:fishwar_welfare_dissipation] < 1.0
        @test m[:shapley_in_core] == 1.0
        @test m[:nash_bargaining_coastal_gain] > 0.0
        @test m[:mse_collapse_cury] < m[:mse_collapse_fmsy] <= m[:mse_collapse_fishwar]
        @test m[:mse_yield_cury] > m[:mse_yield_fishwar]
        @test m[:mse_p_below_blim_cury] < m[:mse_p_below_blim_fishwar]

        # Decision & VOI invariants
        @test res.recommended_action in res.stages.decision.payoff_table.actions
        @test res.recommended_action !== :no_intervention_fish_war
        @test m[:expected_gain_over_baseline] > 0.0
        @test v[:evpi] > 0.0
        @test v[:evppi_warming_regime_threshold] > 0.0
        @test 0.0 < v[:evsi_acoustic_vms_audit] <= v[:evpi] + 1.0e-9
        @test v[:enbs_acoustic_vms_audit] > 0.0
        @test v[:robust_evpi_upper] >= v[:robust_evpi_lower] >= 0.0

        # Deterministic reproducibility
        res2 = run_transboundary_fisheries(; seed = 2026)
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
    end

    @testset "Case 04: Pollinator-Network Tipping, DWV DIPs & HLA Evolutionary Rescue" begin
        spec = pollinator_tipping_spec()
        _check_spec_common(spec, :pollinator_tipping, "04_pollinator_tipping_rescue", 13, 5)

        sc = pollinator_tipping_scenario(; seed = 2026)
        @test sc.n_queens == 26.0
        @test sc.csd_alleles == 12.0

        res = run_pollinator_tipping(; seed = 2026)
        _check_result_common(res, :pollinator_tipping)
        m = res.metrics
        v = res.voi_summary

        # Bipartite network topology & tipping hysteresis invariants
        @test 0.0 < m[:network_nodf] <= 100.0
        @test 0.0 < m[:network_wnodf] <= 100.0
        @test 0.0 <= m[:network_h2_prime] <= 1.0
        @test m[:network_modularity_qb] >= 0.0
        @test m[:tipping_has_hysteresis_base] == 1.0
        @test m[:tipping_collapse_habitat] > m[:tipping_collapse_base] > 0.0
        @test m[:tipping_collapse_pesticide] > m[:tipping_collapse_base]
        @test m[:tipping_hysteresis_area_habitat] < m[:tipping_hysteresis_area_base]
        @test m[:asymptotic_resilience_base] > 0.0
        @test 0.0 < m[:structural_stability_omega_base] <= 1.0

        # DWV spillover & Archetti DIP viral suppression invariants
        @test m[:dwv_r0_floral] > 1.0
        @test m[:dwv_r0_direct] > 1.0
        @test m[:dip_invasion_r0] > 1.0
        @test m[:dip_suppressed_dwv_prev] < m[:dwv_only_prev_end]

        # Haplodiploid N_e, CSD load & HLA moving-optimum rescue invariants
        @test res.stages.network.rewire_action isa
            BipartiteEcologicalNetworks.BehaviouralRewiring
        @test res.stages.genetics_pva.ne_haplodiploid.value ≈ m[:ne_haplodiploid]
        @test m[:ne_haplodiploid] ≈
            (9.0 * sc.n_queens * sc.n_males) / (4.0 * sc.n_males + 2.0 * sc.n_queens) atol = 1.0e-12
        @test res.stages.genetics_pva.csd_load.diploid_male_fraction ≈
            m[:csd_diploid_male_fraction]
        @test m[:ne_haplodiploid] < m[:ne_diploid_wright]
        @test m[:ne_bottleneck_exact] < m[:ne_haplodiploid]
        @test 0.0 < m[:csd_diploid_male_fraction] < 1.0
        @test m[:critical_speed_hla] > m[:critical_speed_wild] > 0.0

        # Case 04 resilience audit: wildflower habitat restoration improves both axes over
        # baseline (guardrail_shortfall under shared-flower spillover, NOT active_erosion)
        aud04 = res.stages.resilience_audit
        @test aud04.divergence_class === :guardrail_shortfall
        @test !aud04.baseline_erosion_detected
        @test aud04.naive_side_effects_vs_baseline[:network_structural_margin] > 0.0
        @test m[:mo_persistence_hla_low_cost] > m[:mo_persistence_hla_high_cost]
        @test m[:mo_persistence_hla_base] > m[:mo_persistence_wild]
        @test m[:mo_persistence_hab_pest] > m[:mo_persistence_wild]
        @test m[:evo_rescue_benefit_hla] > 0.0

        # Dual-objective Pareto front & VOI invariants
        @test res.recommended_action in res.stages.decision.payoff_bombus.actions
        @test res.recommended_action !== :no_intervention
        @test m[:pareto_front_size] >= 2.0
        @test m[:service_objective_differs] == 1.0
        @test DecisionAnalysis.first_choice(res.stages.decision.meu_service) !==
            res.recommended_action
        @test m[:expected_gain_over_baseline] > 0.0
        @test v[:evpi] > 0.0
        @test 0.0 < v[:evsi_flight_arena_and_cage_trials] <= v[:evpi] + 1.0e-9
        @test v[:enbs_flight_arena_and_cage_trials] > 0.0
        @test v[:robust_evpi_upper] >= v[:robust_evpi_lower] >= 0.0

        # Deterministic reproducibility
        res2 = run_pollinator_tipping(; seed = 2026)
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
    end
end
