using Test
using EcologicalCaseStudies
using BipartiteEcologicalNetworks: BipartiteEcologicalNetworks
using DecisionAnalysis: DecisionAnalysis
using EcologicalInterfaces: EcologicalInterfaces

function _load_bib_keys_25_27(path::AbstractString)
    keys = Set{String}()
    for line in eachline(path)
        m = match(r"^\s*@[A-Za-z]+\{([^,\s]+)\s*,", line)
        m === nothing || push!(keys, String(m.captures[1]))
    end
    return keys
end

const _BIB_KEYS_25_27 = _load_bib_keys_25_27(
    normpath(joinpath(@__DIR__, "..", "vignettes", "references.bib"))
)

function _check_spec_25_27(
        spec::CaseStudySpec,
        expected_id::Symbol,
        expected_slug::AbstractString,
        n_params::Int,
        n_gaps::Int,
        anchor_key::AbstractString
    )
    @test spec.id === expected_id
    @test spec.slug == expected_slug
    @test spec.category === :published
    @test case_study_spec(expected_id).slug == expected_slug
    @test expected_id in list_case_studies()
    @test expected_id in list_case_studies(; category = :published)
    @test !(expected_id in list_case_studies(; category = :exploratory))

    prov = verify_provenance(spec)
    @test prov.id === expected_id
    @test prov.n_parameters == n_params
    @test prov.n_parameters >= 12
    @test prov.n_gaps == n_gaps
    @test prov.n_gaps >= 4

    # Anchor key and all parameter/spec citation keys must exist in vignettes/references.bib
    @test anchor_key in spec.key_citations
    @test anchor_key in _BIB_KEYS_25_27
    for k in spec.key_citations
        @test k in _BIB_KEYS_25_27
    end
    for p in spec.parameters
        for k in p.citation_keys
            @test k in _BIB_KEYS_25_27
        end
    end

    etab = evidence_table(spec)
    gtab = knowledge_gap_table(spec)
    @test occursin("| Parameter |", etab)
    @test occursin("| Gap ID |", gtab)
    return nothing
end

function _check_result_25_27(res::CaseStudyResult, expected_id::Symbol)
    @test res.spec.id === expected_id
    @test res.spec.category === :published
    @test res.recommended_action isa Symbol
    @test !isempty(res.metrics)
    @test all(isfinite, values(res.metrics))
    @test !isempty(res.voi_summary)
    @test all(isfinite, values(res.voi_summary))
    @test haskey(res.voi_summary, :evpi)
    @test res.voi_summary[:evpi] >= -1.0e-9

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

@testset "Cases 25–27: Published Empirical Case Studies" begin
    @testset "Case 25: BEF-China Host–Parasitoid Networks (Wang et al. 2025)" begin
        spec = bef_china_host_parasitoid_spec()
        _check_spec_25_27(
            spec, :bef_china_host_parasitoid, "25_bef_china_host_parasitoid",
            13, 4, "Wang2025"
        )
        @test parameter_value(spec, :bef_sampling_years) == 5.0
        @test parameter_value(spec, :cavity_host_species_richness) == 56.0
        @test parameter_value(spec, :parasitoid_species_richness) == 50.0

        sc = bef_china_host_parasitoid_scenario(; seed = 2026)
        @test length(sc.host_16spp) == 56
        @test length(sc.para_16spp) == 50
        @test size(sc.W_16spp) == (12, 10)

        res = run_bef_china_host_parasitoid(; seed = 2026)
        _check_result_25_27(res, :bef_china_host_parasitoid)
        m = res.metrics
        v = res.voi_summary

        # BiodiversityMetrics Hill numbers (q = 0, 1, 2) & phylogenetic diversity invariants
        @test m[:host_hill_q0_16spp] == 56.0
        @test m[:para_hill_q0_16spp] == 50.0
        @test m[:host_hill_q0_16spp] > m[:host_hill_q0_4spp] > m[:host_hill_q0_mono] > 0.0
        @test m[:host_hill_q1_16spp] > m[:host_hill_q1_4spp] > m[:host_hill_q1_mono] > 1.0
        @test m[:host_hill_q2_16spp] > m[:host_hill_q2_4spp] > m[:host_hill_q2_mono] > 1.0
        @test m[:para_hill_q1_16spp] > m[:para_hill_q1_mono] > 1.0
        @test 0.7 < m[:sample_coverage_host_16spp] <= 1.0
        @test m[:faith_pd_16spp] > m[:faith_pd_4spp] > m[:faith_pd_mono] > 0.0
        @test m[:phylo_hill_16spp] > m[:phylo_hill_mono] > 0.0

        # BipartiteEcologicalNetworks topology & sampling-effort distortion invariants
        @test 0.0 <= m[:network_h2_16spp] < m[:network_h2_mono] <= 1.0
        @test m[:network_wnodf_16spp] > m[:network_wnodf_4spp] > m[:network_wnodf_mono] >= 0.0
        @test m[:network_connectance_16spp] > m[:network_connectance_mono] > 0.0
        @test m[:network_modularity_mono] > m[:network_modularity_16spp] >= 0.0
        @test m[:network_wnodf_16spp_subsampled] < m[:network_wnodf_16spp]

        # Causal diversity contrast & canopy-cover mediation invariants
        @test m[:causal_aipw_diversity_ate] > 0.5
        @test m[:causal_mediation_total] > 0.5
        @test m[:causal_mediation_direct] > 0.0
        @test m[:causal_mediation_indirect_canopy] > 0.0
        @test 0.0 < m[:causal_mediation_prop_canopy] < 1.0
        @test m[:causal_ovb_rv_q] > 0.2

        # Sensitivity vs VOI invariants
        @test m[:sensitivity_sobol_s1_climate] > 0.0
        @test m[:sensitivity_has_priority_inversion] == 1.0

        # DecisionAnalysis & resilience audit invariants
        @test res.recommended_action in res.stages.decision.payoff_trophic.actions
        @test res.recommended_action !== :monoculture_reforestation
        @test m[:expected_gain_over_baseline] > 0.0
        @test v[:evpi] > 0.0
        @test 0.0 < v[:evsi_trapnest_barcoding] <= v[:evpi] + 1.0e-9
        @test v[:robust_evpi_upper] >= v[:robust_evpi_lower] >= 0.0
        @test res.stages.resilience_audit.proxy_channels[1].is_garbling_of_reference
        @test res.stages.resilience_audit.proxy_channels[1].blackwell_deficiency > 0.0

        # Deterministic reproducibility
        res2 = run_bef_china_host_parasitoid(; seed = 2026)
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
    end

    @testset "Case 26: Virginia Eelgrass Service Recovery (Orth et al. 2020)" begin
        spec = virginia_eelgrass_service_recovery_spec()
        _check_spec_25_27(
            spec, :virginia_eelgrass_service_recovery,
            "26_virginia_eelgrass_service_recovery", 13, 4, "Orth2020"
        )
        @test parameter_value(spec, :restoration_start_year) == 1999.0
        @test parameter_value(spec, :restored_meadow_area_ha) == 3612.0

        sc = virginia_eelgrass_service_recovery_scenario(; seed = 2026)
        @test sc.n_bays_panel == 12
        @test sc.pomdp_horizon == 12

        res = run_virginia_eelgrass_service_recovery(; seed = 2026)
        _check_result_25_27(res, :virginia_eelgrass_service_recovery)
        m = res.metrics
        v = res.voi_summary

        # DynamicalResilience 1D bistable seagrass-turbidity & fold continuation invariants
        @test m[:restored_meadow_area_ha] == 3612.0
        @test m[:seeded_to_restored_expansion_ratio] > 15.0
        @test m[:potential_n_attractors_baseline] >= 2.0
        @test m[:potential_barrier_baseline] > m[:potential_barrier_heatwave] >= 0.0
        @test m[:kramers_escape_time_baseline] >= m[:kramers_escape_time_heatwave]
        @test 0.15 < m[:fold_heatwave_stress_threshold] < 0.65

        # Longitudinal causal inference & confounding sensitivity invariants
        @test m[:causal_naive_prepost_diff] > m[:causal_mbaci_att] > 0.2
        @test m[:causal_ovb_rv_q] > 0.15
        @test m[:causal_e_value_point] > 1.5

        # Meta-analysis cross-bay synthesis invariants
        @test m[:meta_grand_mean_lnrr] > 0.2
        @test m[:meta_pi_upper] > m[:meta_grand_mean_lnrr] > m[:meta_pi_lower]

        # AdaptiveManagement MDP/POMDP invariants
        @test m[:pomdp_qmdp_value] >= m[:pomdp_pbvi_value] - 1.0e-6
        @test res.stages.adaptive_seeding.pbvi_action in
            res.stages.adaptive_seeding.pomdp_vcr.mdp.actions

        # Sensitivity vs VOI invariants
        @test m[:sensitivity_sobol_s1_storm] > 0.0
        @test m[:sensitivity_has_priority_inversion] == 1.0

        # DecisionAnalysis & resilience audit invariants
        @test res.recommended_action in res.stages.decision.payoff_service.actions
        @test res.recommended_action !== :stop_seeding_passive_expansion
        @test m[:expected_gain_over_baseline] > 0.0
        @test v[:evpi] > 0.0
        @test 0.0 < v[:evsi_clarity_thermal_sediment] <= v[:evpi] + 1.0e-9
        @test v[:robust_evpi_upper] >= v[:robust_evpi_lower] >= 0.0
        @test res.stages.resilience_audit.proxy_channels[1].is_garbling_of_reference
        @test res.stages.resilience_audit.proxy_channels[1].blackwell_deficiency > 0.0

        # Deterministic reproducibility
        res2 = run_virginia_eelgrass_service_recovery(; seed = 2026)
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
    end

    @testset "Case 27: WNS Probiotic Field Trial (Hoyt et al. 2019)" begin
        spec = wns_probiotic_field_trial_spec()
        _check_spec_25_27(
            spec, :wns_probiotic_field_trial, "27_wns_probiotic_field_trial",
            13, 4, "Hoyt2019"
        )
        @test isapprox(parameter_value(spec, :free_flying_treated_survival), 6 / 13; atol = 1.0e-12)
        @test isapprox(parameter_value(spec, :free_flying_control_survival), 1 / 12; atol = 1.0e-12)
        @test isapprox(parameter_value(spec, :caged_treated_survival), 4 / 15; atol = 1.0e-12)
        @test isapprox(parameter_value(spec, :caged_control_survival), 4 / 15; atol = 1.0e-12)

        sc = wns_probiotic_field_trial_scenario(; seed = 2026)
        @test sc.trial_counts.free_treated_surv == 6
        @test sc.trial_counts.free_treated_n == 13
        @test sc.trial_counts.free_control_surv == 1
        @test sc.trial_counts.free_control_n == 12
        @test sc.trial_counts.caged_treated_surv == 4
        @test sc.trial_counts.caged_treated_n == 15
        @test sc.trial_counts.caged_control_surv == 4
        @test sc.trial_counts.caged_control_n == 15

        res = run_wns_probiotic_field_trial(; seed = 2026)
        _check_result_25_27(res, :wns_probiotic_field_trial)
        m = res.metrics
        v = res.voi_summary

        # Exact Hoyt (2019) survival proportions & free-flying vs caged reversal
        @test isapprox(m[:hoyt_free_treated_surv], 6 / 13; atol = 1.0e-12)
        @test isapprox(m[:hoyt_free_control_surv], 1 / 12; atol = 1.0e-12)
        @test isapprox(m[:hoyt_caged_treated_surv], 4 / 15; atol = 1.0e-12)
        @test isapprox(m[:hoyt_caged_control_surv], 4 / 15; atol = 1.0e-12)
        @test isapprox(m[:hoyt_free_rd], 6 / 13 - 1 / 12; atol = 1.0e-12)
        @test isapprox(m[:hoyt_caged_rd], 0.0; atol = 1.0e-12)
        @test m[:hoyt_context_interaction] > 0.35

        # EcologicalMonitoring CJS & detection-adjusted bounds invariants
        @test 0.0 < m[:cjs_control_phi_hat] < m[:cjs_treated_phi_hat] < 1.0
        @test 0.3 < m[:cjs_treated_p_hat] < 1.0
        @test m[:detection_adj_free_tr_hi] > m[:detection_adj_free_tr_lo] >= m[:hoyt_free_treated_surv]
        @test m[:mi_dual_pit_bits] > m[:mi_single_pit_bits] > 0.0

        # EcologicalCausalInference stratified, Manski & Balke-Pearl bounds invariants
        @test m[:causal_aipw_pooled_ate] > 0.0
        @test m[:causal_manski_free_ate_lo] < 0.0 < m[:causal_manski_free_ate_hi]
        @test m[:causal_bp_ate_lo] <= m[:causal_bp_ate_hi]
        @test v[:causal_trial_design_evpi] > 0.0

        # WildlifeEpidemiology two-microclimate Pd invariants
        @test m[:epi_r0_control] > m[:epi_r0_free_probiotic] > 0.0
        @test m[:epi_surv_free_probiotic] > m[:epi_surv_caged_probiotic]
        @test m[:epi_surv_free_probiotic] > m[:epi_surv_control]
        @test m[:epi_surv_free_mod_roost] > m[:epi_surv_free_cool_roost]

        # Sensitivity vs VOI invariants
        @test m[:sensitivity_sobol_s1_winter] > 0.0
        @test m[:sensitivity_has_priority_inversion] == 1.0

        # DecisionAnalysis & resilience audit invariants
        @test res.recommended_action in res.stages.decision.payoff_viability.actions
        @test res.recommended_action !== :no_probiotic_intervention
        @test m[:expected_gain_over_baseline] > 0.0
        @test v[:evpi] > 0.0
        @test 0.0 < v[:evsi_multi_mine_rct] <= v[:evpi] + 1.0e-9
        @test v[:robust_evpi_upper] >= v[:robust_evpi_lower] >= 0.0
        @test res.stages.resilience_audit.proxy_channels[1].is_garbling_of_reference
        @test res.stages.resilience_audit.proxy_channels[1].blackwell_deficiency > 0.0

        # Deterministic reproducibility
        res2 = run_wns_probiotic_field_trial(; seed = 2026)
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
    end
end
