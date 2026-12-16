using Test
using EcologicalCaseStudies
using CausalLoopDiagrams: CausalLoopDiagrams
using CommunityMatrices: CommunityMatrices
using DecisionAnalysis: DecisionAnalysis
using LogicalEcologicalNetworks: LogicalEcologicalNetworks
using ModelProvenance: ModelProvenance

function _read_bib_keys_28_30()
    bib_path = joinpath(@__DIR__, "..", "vignettes", "references.bib")
    keys_set = Set{String}()
    for line in eachline(bib_path)
        m = match(r"^@[A-Za-z]+\{([^,]+),", line)
        m !== nothing && push!(keys_set, strip(m.captures[1]))
    end
    return keys_set
end

@testset "Case Study 28: Midcontinent Mallard Adaptive Harvest Learning (Johnson et al. 2015)" begin
    bib_keys = _read_bib_keys_28_30()
    spec = mallard_adaptive_harvest_learning_spec()
    @test spec.id === :mallard_adaptive_harvest_learning
    @test spec.slug == "28_mallard_adaptive_harvest_learning"
    @test spec.category === :published
    @test "Johnson2015" in spec.key_citations

    # Provenance and BibTeX verification
    ledger = EvidenceLedger(spec)
    rep = verify_provenance(ledger)
    @test rep.n_parameters >= 12
    @test rep.n_gaps >= 4
    for ck in spec.key_citations
        @test ck in bib_keys
    end
    for p in spec.parameters
        for ck in p.citation_keys
            @test ck in bib_keys
        end
    end

    # Execution & determinism
    res = run_mallard_adaptive_harvest_learning(; seed = 2026)
    @test res isa CaseStudyResult
    @test res.spec.id === :mallard_adaptive_harvest_learning
    @test res.spec.category === :published
    @test res.recommended_action === :adaptive_ahm_with_adequacy_audit
    @test all(isfinite, values(res.metrics))
    @test all(isfinite, values(res.voi_summary))

    res2 = run_mallard_adaptive_harvest_learning(; seed = 2026)
    @test res2.recommended_action === res.recommended_action
    @test res2.metrics[:ahm_weak_dd_weight_final] == res.metrics[:ahm_weak_dd_weight_final]
    @test res2.metrics[:ahm_mean_prediction_residual] == res.metrics[:ahm_mean_prediction_residual]
    @test res2.voi_summary[:evpi] == res.voi_summary[:evpi]

    # Stage 1: MatrixProjectionModels 4-model demographic ensemble
    s1 = res.stages.demography_mpm
    @test length(s1.model_names) == 4
    @test s1.liberal[:ScRw].lambda > s1.liberal[:SaRw].lambda
    @test s1.restrictive[:SaRw].lambda > s1.liberal[:SaRw].lambda
    @test s1.liberal[:SaRw].gen_time > 1.0

    # Stage 2: EcologicalMonitoring channels, trend power & SPRT adequacy alarm
    s2 = res.stages.monitoring
    @test s2.mi_bpop > 0.0
    @test s2.mi_joint > s2.mi_bpop
    @test 0.0 < s2.trend_power.power <= 1.0
    @test s2.sprt_adequacy.decision === :reject_h0

    # Stage 3: AdaptiveManagement 18-season Bayesian learning & structural underprediction
    s3 = res.stages.adaptive_learning
    @test size(s3.weights_hist) == (19, 4)
    @test isapprox(sum(s3.final_weights), 1.0; atol = 1.0e-12)
    # Decisive learning on weak vs strong reproductive density dependence
    @test s3.weak_dd_weight_final > 0.85
    @test s3.strong_dd_weight_final < 0.15
    # Mortality mechanism remains less resolved than density dependence
    @test abs(s3.additive_weight_final - 0.5) < abs(s3.weak_dd_weight_final - 0.5)
    # Systematic underprediction across the model ensemble despite weights summing to 1
    @test s3.mean_residual > 0.4
    @test s3.underprediction_fraction >= 0.75
    @test s3.max_model_mean_resid > 0.2
    @test s3.evpi_structural.evpi >= 0.0

    # Stage 4: Sensitivity vs VOI
    s4 = res.stages.sensitivity_voi
    @test s4.comparison.evpi >= 0.0
    @test length(s4.comparison.rows) == 4

    # Stage 5 & 6: DecisionAnalysis VOI & ResilienceSideEffectAudit
    @test res.voi_summary[:evpi] >= 0.0
    @test res.voi_summary[:evsi_banding_adequacy_audit] >= 0.0
    aud = res.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.naive_action === :liberal_regulation
    @test aud.guardrail_breach_detected
    @test aud.guardrailed_feasible
    @test aud.proxy_channels[1].is_garbling_of_reference
    @test aud.proxy_channels[1].blackwell_deficiency > 0.2
end

@testset "Case Study 29: Global Restoration Mean vs. Variability (Atkinson et al. 2022)" begin
    bib_keys = _read_bib_keys_28_30()
    spec = restoration_mean_variability_spec()
    @test spec.id === :restoration_mean_variability
    @test spec.slug == "29_restoration_mean_variability"
    @test spec.category === :published
    @test "Atkinson2022" in spec.key_citations

    # Provenance and BibTeX verification
    ledger = EvidenceLedger(spec)
    rep = verify_provenance(ledger)
    @test rep.n_parameters >= 12
    @test rep.n_gaps >= 4
    for ck in spec.key_citations
        @test ck in bib_keys
    end
    for p in spec.parameters
        for ck in p.citation_keys
            @test ck in bib_keys
        end
    end

    # Execution & determinism
    res = run_restoration_mean_variability(; seed = 2026)
    @test res isa CaseStudyResult
    @test res.spec.id === :restoration_mean_variability
    @test res.spec.category === :published
    @test res.recommended_action === :protect_intact_and_buffered_restoration
    @test all(isfinite, values(res.metrics))
    @test all(isfinite, values(res.voi_summary))

    res2 = run_restoration_mean_variability(; seed = 2026)
    @test res2.recommended_action === res.recommended_action
    @test res2.metrics[:meta_mean_vs_degraded_lnrr] == res.metrics[:meta_mean_vs_degraded_lnrr]
    @test res2.metrics[:meta_var_vs_reference_lncvr] == res.metrics[:meta_var_vs_reference_lncvr]
    @test res2.voi_summary[:evpi] == res.voi_summary[:evpi]

    # Stage 1: EcologicalMetaAnalysis 4 empirical contrasts (Atkinson et al. 2022)
    s1 = res.stages.meta_analysis
    # vs. degraded: +20% mean (lnRR ~ +0.18), -14% CV (lnCVR ~ -0.15)
    @test 0.12 < s1.mean_vs_degraded.meta.mu < 0.25
    @test -0.24 < s1.var_vs_degraded.meta.mu < -0.07
    # vs. intact reference: -13% mean (lnRR ~ -0.14), +20% CV (lnCVR ~ +0.18)
    @test -0.22 < s1.mean_vs_reference.meta.mu < -0.06
    @test 0.10 < s1.var_vs_reference.meta.mu < 0.26
    # Wide site-level prediction intervals due to high heterogeneity
    @test s1.mean_vs_degraded.prediction_interval.lower < 0.0
    @test s1.mean_vs_degraded.prediction_interval.upper > s1.mean_vs_degraded.meta.ci_upper
    # Reference gap persists across restoration age (small slope)
    @test abs(s1.age_reg_mean_ref.beta[2]) < 0.015
    @test abs(s1.age_reg_var_ref.beta[2]) < 0.015

    # Stage 2: BiodiversityMetrics mean vs variability/evenness contrast
    s2 = res.stages.biodiversity_endpoints
    @test s2.restored_mean_focused.mean_q0 > s2.degraded.mean_q0
    @test s2.restored_mean_focused.cv_q0 > s2.restored_stabilizing.cv_q0
    @test s2.restored_mean_focused.cv_q0 > s2.intact_reference.cv_q0
    @test s2.intact_reference.mean_evenness > s2.restored_mean_focused.mean_evenness

    # Stage 3: Sensitivity vs VOI
    s3 = res.stages.sensitivity_voi
    @test s3.comparison.evpi >= 0.0
    @test length(s3.comparison.rows) == 5

    # Stage 4: Multi-endpoint ConceptionSet proves distinct portfolios favored!
    s4 = res.stages.decision_and_conceptions
    opt_by_c = s4.conception_audit.optimal_by_conception
    @test :fast_canopy_mean_focused in opt_by_c[1]
    @test :heterogeneity_buffered_restoration in opt_by_c[2]
    @test :protect_intact_and_buffered_restoration in opt_by_c[3]
    @test isempty(s4.conception_audit.unanimous_actions)
    @test s4.decision_flip_attribution.normative_flip_share > 0.5
    @test res.voi_summary[:evpi] >= 0.0
    @test res.voi_summary[:evsi_dual_moment_monitoring] >= 0.0

    # Stage 5: ResilienceSideEffectAudit
    aud = res.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.naive_action === :fast_canopy_mean_focused
    @test aud.guardrail_breach_detected
    @test aud.guardrailed_feasible
    @test aud.proxy_channels[1].is_garbling_of_reference
    @test aud.proxy_channels[1].blackwell_deficiency > 0.2
end

@testset "Case Study 30: Puget Sound Qualitative Watershed (Magel & Francis 2022)" begin
    bib_keys = _read_bib_keys_28_30()
    spec = puget_sound_qualitative_watershed_spec()
    @test spec.id === :puget_sound_qualitative_watershed
    @test spec.slug == "30_puget_sound_qualitative_watershed"
    @test spec.category === :published
    @test "MagelFrancis2022" in spec.key_citations

    # Provenance and BibTeX verification
    ledger = EvidenceLedger(spec)
    rep = verify_provenance(ledger)
    @test rep.n_parameters >= 12
    @test rep.n_gaps >= 4
    for ck in spec.key_citations
        @test ck in bib_keys
    end
    for p in spec.parameters
        for ck in p.citation_keys
            @test ck in bib_keys
        end
    end

    # Execution & determinism
    res = run_puget_sound_qualitative_watershed(; seed = 2026)
    @test res isa CaseStudyResult
    @test res.spec.id === :puget_sound_qualitative_watershed
    @test res.spec.category === :published
    @test res.recommended_action === :coordinated_urban_rural
    @test all(isfinite, values(res.metrics))
    @test all(isfinite, values(res.voi_summary))

    res2 = run_puget_sound_qualitative_watershed(; seed = 2026)
    @test res2.recommended_action === res.recommended_action
    @test res2.metrics[:qpress_favorable_objectives_coordinated] ==
        res.metrics[:qpress_favorable_objectives_coordinated]
    @test res2.metrics[:vuc_shapley_c] == res.metrics[:vuc_shapley_c]
    @test res2.voi_summary[:evpi] == res.voi_summary[:evpi]

    # Stage 1: CausalLoopDiagrams Polarity rig & feedback loops
    s1 = res.stages.watershed_cld
    @test s1.cld isa CausalLoopDiagrams.CausalLoopDiagram
    @test CausalLoopDiagrams.nfactors(s1.cld) == 12
    @test length(s1.loops) >= 3
    @test CausalLoopDiagrams.link_polarity(s1.cld, :ShorelineArmoring, :HumanWellbeing) ==
        CausalLoopDiagrams.INDETERMINATE
    @test 0.0 < s1.quasi_sign_stability.fraction <= 1.0

    # Stage 2: CommunityMatrices QPress stable ensemble
    s2 = res.stages.qpress_community_matrices
    @test s2.signed_digraph isa CommunityMatrices.SignedDigraph
    @test s2.n_stable > 20
    @test 0.0 < s2.stability_acceptance_fraction <= 1.0
    @test s2.mean_asymptotic_resilience > 0.0
    # Coordinated urban + rural press outperforms urban-only, rural-only, and status quo!
    @test s2.mean_favorable_objectives[:coordinated_urban_rural] >
        s2.mean_favorable_objectives[:moderate_urban_only]
    @test s2.mean_favorable_objectives[:coordinated_urban_rural] >
        s2.mean_favorable_objectives[:moderate_rural_only]
    @test s2.mean_favorable_objectives[:coordinated_urban_rural] >
        s2.mean_favorable_objectives[:status_quo]

    # Stage 3: LogicalEcologicalNetworks thresholded Boolean/HillCube contrast
    s3 = res.stages.threshold_realization_contrast
    @test s3.boolean_network isa LogicalEcologicalNetworks.BooleanNetwork
    @test !s3.bool_action_summary[:status_quo].salmon_reachable
    @test !s3.bool_action_summary[:moderate_urban_only].salmon_reachable
    @test !s3.bool_action_summary[:moderate_rural_only].salmon_reachable
    @test s3.bool_action_summary[:coordinated_urban_rural].full_recovery_reachable
    @test s3.ode_hill_terminal[:coordinated_urban_rural][5] > 0.9
    @test s3.ode_hill_terminal[:moderate_urban_only][5] < 0.2
    # Sharp realization divergence between linear QPress and thresholded ODE
    @test s3.realization_salmon_gap > 0.25
    @test s3.local_recovery_coordinated.is_stable
    @test s3.basin_stability_coordinated.basin_stability >
        s3.basin_stability_urban.basin_stability

    # Stage 4: 3-axis (V, U, C) Shapley decomposition
    s4 = res.stages.sensitivity_vuc
    vuc = s4.vuc_result
    @test vuc.total_variance > 0.0
    @test isapprox(
        vuc.aleatory_share + vuc.data_reducible_share + vuc.normative_share,
        1.0; atol = 1.0e-10
    )
    @test vuc.normative_share > 0.2

    # Stage 5 & 6: DecisionAnalysis VOI & ResilienceSideEffectAudit
    @test res.voi_summary[:evpi] >= 0.0
    @test res.voi_summary[:evsi_integrated_monitoring] >= 0.0
    aud = res.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.naive_action === :moderate_urban_only
    @test aud.guardrail_breach_detected
    @test aud.guardrailed_feasible
    @test aud.proxy_channels[1].is_garbling_of_reference
    @test aud.proxy_channels[1].blackwell_deficiency > 0.2
end
