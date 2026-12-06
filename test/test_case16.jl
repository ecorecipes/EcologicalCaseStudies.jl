using Test
using EcologicalCaseStudies
using DecisionAnalysis: DecisionAnalysis
using ModelProvenance: ModelProvenance

@testset "Case Study 16: Flagship Wave 7 Causal–Meta–Genetics–VOI Synthesis" begin
    spec = causal_meta_voi_synthesis_spec()
    @test spec.id === :causal_meta_voi_synthesis
    @test spec.slug == "16_causal_meta_voi_synthesis"

    # Stage 1: Complete 8-class EvidenceLedger verification
    ledger = EvidenceLedger(spec)
    rep = verify_provenance(ledger)
    @test rep.n_parameters >= 16
    @test rep.n_gaps >= 6
    for grade in VALID_EVIDENCE_GRADES
        @test rep.grade_counts[grade] >= 1
    end
    for gc in VALID_GAP_CLASSES
        @test rep.gap_class_counts[gc] >= 1
    end
    for ax in VALID_UNCERTAINTY_AXES
        @test rep.uncertainty_axis_counts[ax] >= 1
    end

    res = run_causal_meta_voi_synthesis(; seed = 2026)
    @test res isa CaseStudyResult
    @test res.recommended_action === :guardrailed_causal_portfolio
    @test all(isfinite, values(res.metrics))
    @test all(isfinite, values(res.voi_summary))

    # Determinism check
    res2 = run_causal_meta_voi_synthesis(; seed = 2026)
    @test res.recommended_action === res2.recommended_action
    @test res.metrics[:meta_grand_mean_lnrr] == res2.metrics[:meta_grand_mean_lnrr]
    @test res.metrics[:causal_long_ice_dr_ate] == res2.metrics[:causal_long_ice_dr_ate]
    @test res.metrics[:cmdp_shadow_cost] == res2.metrics[:cmdp_shadow_cost]

    # Stage 2: EcologicalMetaAnalysis
    m = res.stages.meta_analysis
    @test m.meta_reml_hksj.ci_lower > 0.0
    @test m.prediction_interval.lower < 0.0 < m.prediction_interval.upper
    @test m.prob_site_negative > 0.05
    @test 0.0 < m.multilevel_meta.I2_total <= 1.0
    @test m.cr2_robust.se[1] > 0.0
    @test m.proxy_transfer.predictive_mean_upper < m.meta_reml_hksj.mu
    @test (m.proxy_transfer.interval_upper - m.proxy_transfer.interval_lower) >
        (m.prediction_interval.upper - m.prediction_interval.lower)
    @test m.transferred_parameter isa LiteratureParameter
    @test isfinite(m.selection_model.mu)
    @test m.ioannidis_ppv_underpowered < 0.5 < m.ioannidis_ppv_preregistered

    # Stage 3: EcologicalCausalInference
    c = res.stages.causal_inference
    # Naive OLS misses mediated path (severely biased), whereas IPW & DR ICE recover true ATE
    @test abs(c.naive_ols_ate - c.true_longitudinal_ate) > 0.8
    @test abs(c.longitudinal_ipw.ate_always_vs_never - c.true_longitudinal_ate) < 0.45
    @test abs(c.longitudinal_ice_dr.contrast - c.true_longitudinal_ate) < 0.45
    @test c.longitudinal_ice_dynamic.contrast > 1.0
    # ADMG identification & non-identifiability hedge witness
    @test c.id_frontdoor.identifiable
    @test !c.id_bow_nonid.identifiable
    @test c.id_bow_nonid.hedge !== nothing
    # Exact-rational Balke-Pearl bounds & Tian-Pearl probabilities of causation
    @test c.balke_pearl_bounds.ate_lower isa Rational
    @test c.balke_pearl_bounds.iv_inequalities.satisfied
    @test c.balke_pearl_bounds.ate_lower > 0 // 1
    @test c.balke_pearl_bounds.ate_lower >= c.balke_pearl_bounds.natural_lower
    @test c.balke_pearl_bounds.ate_upper < c.balke_pearl_bounds.natural_upper
    @test (c.balke_pearl_bounds.ate_upper - c.balke_pearl_bounds.ate_lower) <
        (c.balke_pearl_bounds.natural_upper - c.balke_pearl_bounds.natural_lower)
    @test c.probabilities_of_causation_bounds.pn[1] isa Rational
    @test c.probabilities_of_causation_monotonic.point_identified
    @test c.probabilities_of_causation_monotonic.pn[1] ==
        c.probabilities_of_causation_monotonic.pn[2]
    # Conservation econometrics + confounding sensitivity + causal design VOI
    @test abs(c.mbaci.estimate - c.true_mbaci_att) < 0.25
    @test abs(c.staggered_did.overall_att - c.true_staggered_att) < 0.25
    @test abs(c.synthetic_control.post_att - c.true_synthetic_control_att) < 0.25
    @test c.synthetic_control_placebo.p_value <= 0.2
    @test 0.0 < c.ovb_sensitivity.rv_q < 1.0
    @test c.e_value.point > 1.5
    @test c.causal_design_voi.evpi > 0.0
    by_des = Dict(r.design => r for r in c.causal_design_voi.rows)
    @test by_des[:rct].blackwell_deficiency == 0.0
    @test by_des[:ci].blackwell_deficiency > 0.0
    @test by_des[:rct].evsi > by_des[:ci].evsi

    # Stage 4: AssistedAdaptationDesign
    b = res.stages.assisted_adaptation
    @test b.index_unrestricted.expected_unit_response[2] < 0.0
    @test abs(b.index_restricted.expected_unit_response[2]) < 1.0e-10
    @test res.metrics[:breeding_captive_gain] > res.metrics[:breeding_wild_gain] > 0.0
    @test res.metrics[:breeding_bulmer_erosion] > 0.0
    @test 0.0 < res.metrics[:breeding_gxe_retention] < 1.0
    @test b.f1_heterosis > 0.0
    @test b.f2_breakdown > 0.0
    @test b.lynch_means[:F1] > b.lynch_midparent > b.lynch_means[:F2]
    @test b.broodstock_split.feasible
    @test b.broodstock_split.ne_ratio >= 0.6 - 1.0e-9
    @test 0.0 < b.reml_heritability.h2 < 1.0
    @test isfinite(b.reml_heritability.se) && b.reml_heritability.se > 0.0
    @test b.phenotyping_enbs.optimal.n > 0
    @test Float64(b.phenotyping_enbs.evpi) > 0.0

    # Stage 5: EcologicalSensitivity + ExpertElicitation
    s = res.stages.sensitivity
    # Climate baseline shift is #1 variance driver in Sobol & Morris yet sensitivity vs VOI inverts!
    @test argmax(s.sobol.first_order) == 1
    @test argmax(s.morris.mu_star) == 1
    @test length(s.prcc.prcc) == 5
    @test isapprox(sum(s.shapley_correlated.shapley), 1.0; atol = 0.05)
    @test isapprox(sum(s.shapley_sample.shapley), 1.0; atol = 0.05)
    @test s.sensitivity_vs_voi.has_priority_inversion
    @test length(s.sensitivity_vs_voi.priority_inversions) >= 1
    @test isapprox(
        s.mc2d_sensitivity.v_variance_share + s.mc2d_sensitivity.u_variance_share,
        1.0; atol = 1.0e-10
    )

    # Stage 6: Agency, GuardrailedCMDP, Portfolio Audit & Exact Lean 4.30 Certificates
    g = res.stages.governance
    @test g.goodhart_audit.is_garbling
    @test g.goodhart_audit.deficiency > 0.3
    @test g.goodhart_audit.resilience_effort_loss > 0.0
    @test g.goodhart_audit.welfare_loss_from_proxy > 0.0
    @test g.goodhart_audit.coerced_resilience_induced

    @test g.guardrailed_cmdp_result.feasible
    @test g.guardrailed_cmdp_result.coerced_detected
    @test g.guardrailed_cmdp_result.guardrail_breach_detected
    @test g.guardrailed_cmdp_result.shadow_cost > 0.0
    @test all(>=(0.0), g.guardrailed_cmdp_result.shadow_prices)

    aud = res.stages.resilience_audit
    @test aud.naive_action === :kpi_single_trait_scaleup
    @test aud.guardrailed_pure_action === :guardrailed_causal_portfolio
    @test aud.divergence_class === :active_erosion
    @test aud.baseline_erosion_detected
    @test aud.guardrail_breach_detected
    @test aud.guardrailed_feasible
    @test 0.0 < aud.shadow_cost_mixed <= aud.shadow_cost_pure
    @test aud.proxy_channels[1].is_garbling_of_reference
    @test aud.proxy_channels[1].blackwell_deficiency > 0.3
    @test g.guardrailed_evpi >= 0.0
    @test g.conjunctive_voi.hidden_conjunctive_value
    @test g.conjunctive_voi.max_synergy > 0
    @test Float64(g.robust_evpi.lower) <= Float64(g.robust_evpi.upper)
    @test !g.value_frame_voi.all_frames_agree
    @test g.provenance_voi_audit isa ModelProvenance.ProvenanceVOIAudit

    # Box 4 CommitmentLedger (Coupled Latent-Epistemic + Plural Value-Frame locus of the 2x2 taxonomy)
    @test hasproperty(res.stages, :commitment_ledger)
    cl16 = res.stages.commitment_ledger
    @test cl16 isa CommitmentLedger
    c16_sum = verify_commitments(cl16; require_alternatives = true, require_citations = true)
    @test c16_sum.n_commitments == 5
    @test c16_sum.n_consequential >= 3
    @test !isempty(render_commitments_markdown(cl16))

    # Exact-rational export of ALL THREE Lean 4.30 schemas
    certs = res.stages.certificates
    mktempdir() do tmp
        p_grd = joinpath(tmp, "case16_guardrail.json")
        p_voi = joinpath(tmp, "case16_voi.json")
        p_rvoi = joinpath(tmp, "case16_robust_voi.json")

        export_resilience_guardrail_certificate(p_grd, certs.guardrail_audit)
        export_case_voi_certificate(
            p_voi, certs.voi_problem_exact;
            partition = certs.voi_partition,
            experiment = certs.voi_experiment_exact,
            joint_experiments = certs.voi_joint_experiments_exact
        )
        export_case_robust_voi_certificate(p_rvoi, certs.robust_voi_problem_exact)

        @test occursin("\"guardrail-certificate/1\"", read(p_grd, String))
        @test occursin("\"voi-certificate/1\"", read(p_voi, String))
        @test occursin("\"superadditive\": true", read(p_voi, String))
        @test occursin("\"robust-voi-certificate/1\"", read(p_rvoi, String))
    end
end
