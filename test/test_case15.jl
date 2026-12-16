using Test
using EcologicalCaseStudies

@testset "Case Study 15: Observable Outcomes vs. Latent Resilience Side-Effects" begin
    spec = resilience_side_effects_spec()
    @test spec.id === :resilience_side_effects
    @test spec.slug == "15_resilience_side_effects"
    prov = verify_provenance(spec)
    @test prov.n_parameters == 14
    @test prov.n_gaps == 5
    @test prov.grade_counts[:knowledge_gap] == 4

    res = run_resilience_side_effects(; seed = 2026)
    @test res isa CaseStudyResult
    @test res.spec.id === :resilience_side_effects

    # Stage 1A: Coerced resilience in bistable potential landscape
    # Narrow trait engineering raises observable standing stock x* while shrinking potential barrier!
    @test res.metrics[:observable_eq_narrow_engineering] >
        res.metrics[:observable_eq_no_intervention]
    @test res.metrics[:potential_barrier_narrow_engineering] <
        res.metrics[:potential_barrier_no_intervention]
    @test res.metrics[:potential_barrier_guardrailed] >
        res.metrics[:potential_barrier_narrow_engineering]

    # Stage 1B: Engineering asymptotic resilience vs. transient reactivity trade-off
    # Narrow trait engineering increases asymptotic return rate (-Re lambda_1) while
    # inflating positive transient reactivity (nu_0 > 0) and peak amplification!
    @test res.metrics[:asymptotic_resilience_narrow_engineering] >
        res.metrics[:asymptotic_resilience_no_intervention]
    @test res.metrics[:reactivity_narrow_engineering] >
        res.metrics[:reactivity_guardrailed]
    @test res.metrics[:reactivity_narrow_engineering] > 0.0
    @test res.metrics[:max_amplification_narrow_engineering] >
        res.metrics[:max_amplification_guardrailed]

    # Stage 1C: Ryman-Laikre genetic dilution vs. guardrailed diverse broodstock
    @test res.metrics[:ne_ryman_laikre_narrow] < res.metrics[:ne_diverse_guardrailed]
    @test res.metrics[:critical_speed_narrow] < res.metrics[:critical_speed_guardrailed]

    # Stage 3: ResilienceSideEffectAudit detects strict coerced resilience and finds guardrailed optimum
    aud = res.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.naive_action === :narrow_trait_engineering
    @test aud.coerced_resilience_detected
    @test aud.guardrail_breach_detected
    @test aud.baseline_erosion_detected
    @test aud.divergence_class === :active_erosion
    @test length(aud.naive_violates_guardrails) >= 2
    @test length(aud.naive_degrades_baseline) >= 2
    @test aud.guardrailed_feasible
    @test aud.guardrailed_pure_action in (:guardrailed_adaptation, :portfolio_adaptive_probing)
    @test res.recommended_action === aud.guardrailed_pure_action
    @test aud.shadow_cost_mixed > 0.0
    @test aud.shadow_cost_pure >= aud.shadow_cost_mixed - 1.0e-9
    @test :guardrailed_adaptation in aud.pareto_actions
    @test !isempty(resilience_audit_table(aud))

    # Shadow-cost curve monotonicity across tightening confidence levels
    curve = res.stages.guardrails.shadow_cost_curve
    @test length(curve) == 6
    @test all(pt -> pt.feasible, curve)
    for k in 2:length(curve)
        @test curve[k].shadow_cost_mixed >= curve[k - 1].shadow_cost_mixed - 1.0e-8
    end

    # Stage 2: Proxy observability & Blackwell deficiency hierarchy
    @test length(aud.proxy_channels) == 4
    rep_yield, rep_ews, rep_gen, rep_stress = aud.proxy_channels
    @test rep_yield.is_garbling_of_reference
    @test rep_ews.is_garbling_of_reference
    @test rep_gen.is_garbling_of_reference
    @test rep_stress.blackwell_deficiency <= 1.0e-9
    @test rep_yield.blackwell_deficiency > rep_ews.blackwell_deficiency
    @test rep_ews.blackwell_deficiency > rep_stress.blackwell_deficiency
    @test res.voi_summary[:evsi_pulse_stress_and_genomics] >=
        res.voi_summary[:evsi_passive_ews] - 1.0e-9
    @test res.voi_summary[:evsi_passive_ews] >=
        res.voi_summary[:evsi_observable_yield_only] - 1.0e-9

    # Stage 4: PRIM Scenario Discovery isolates the coerced-resilience trap
    sd = res.stages.scenario_discovery
    @test 0.0 < sd.trap_rate < 1.0
    @test res.metrics[:prim_top_box_density] > sd.trap_rate
    @test res.metrics[:prim_top_box_coverage] > 0.0

    # Box 4 CommitmentLedger (Latent x Partially Contested locus of the 2x2 taxonomy)
    @test hasproperty(res.stages, :commitment_ledger)
    cl15 = res.stages.commitment_ledger
    @test cl15 isa CommitmentLedger
    c15_sum = verify_commitments(cl15; require_alternatives = true, require_citations = true)
    @test c15_sum.n_commitments == 5
    @test c15_sum.n_consequential >= 3
    @test !isempty(render_commitments_markdown(cl15))

    # Determinism across repeated runs with identical seed
    res2 = run_resilience_side_effects(; seed = 2026)
    @test res2.recommended_action === res.recommended_action
    @test isapprox(
        res2.metrics[:audit_shadow_cost_mixed],
        res.metrics[:audit_shadow_cost_mixed];
        atol = 1.0e-10
    )
end

@testset "ARIA Cases 04, 11, 12, 13, 14 Resilience Side-Effect Audits" begin
    r04 = run_pollinator_tipping(; seed = 2026)
    r11 = run_futuremoss_peatlands(; seed = 2026)
    r12 = run_marram_dunes(; seed = 2026)
    r13 = run_aquaadapt_charr(; seed = 2026)
    r14 = run_portfolio_governance(; seed = 2026)

    for (tag, r) in [
            (:case04, r04),
            (:case11, r11),
            (:case12, r12),
            (:case13, r13),
            (:case14, r14),
        ]
        @test haskey(r.stages, :resilience_audit)
        aud = r.stages.resilience_audit
        @test aud isa ResilienceSideEffectAudit
        @test aud.guardrailed_feasible
        @test aud.guardrailed_pure_action !== nothing
        @test isfinite(r.metrics[:audit_shadow_cost_mixed])
        @test isfinite(r.metrics[:audit_shadow_cost_pure])
        @test r.metrics[:audit_shadow_cost_mixed] >= 0.0
        @test r.metrics[:audit_shadow_cost_pure] >= r.metrics[:audit_shadow_cost_mixed] - 1.0e-9
        @test length(aud.proxy_channels) == 2
        @test aud.proxy_channels[1].is_garbling_of_reference
        @test aud.proxy_channels[1].blackwell_deficiency > 0.0
        @test aud.proxy_channels[2].blackwell_deficiency <= 1.0e-9
        @test !isempty(resilience_audit_table(aud))
    end

    # Sharp divergence classification across key ARIA systems:
    # FutureMoss narrow wild plugs are a guardrail shortfall (improves over baseline);
    # Marram hybrids, single-loch charr stocking, and instrumental governance actively erode baseline.
    @test r11.stages.resilience_audit.divergence_class === :guardrail_shortfall
    @test !r11.stages.resilience_audit.baseline_erosion_detected
    @test r12.stages.resilience_audit.coerced_resilience_detected
    @test r12.stages.resilience_audit.divergence_class === :active_erosion
    @test r12.stages.resilience_audit.naive_action !==
        r12.stages.resilience_audit.guardrailed_pure_action
    @test r13.stages.resilience_audit.coerced_resilience_detected
    @test r13.stages.resilience_audit.divergence_class === :active_erosion
    @test r14.stages.resilience_audit.coerced_resilience_detected
    @test r14.stages.resilience_audit.divergence_class === :active_erosion
    @test r14.stages.resilience_audit.naive_action === :instrumental_high_leverage
    @test r14.stages.resilience_audit.guardrailed_pure_action ===
        :plural_adaptive_gated_portfolio
end
