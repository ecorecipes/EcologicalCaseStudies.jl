using Test
using EcologicalCaseStudies
using DecisionAnalysis: DecisionAnalysis
using ModelProvenance: ModelProvenance

@testset "Case Study 17: Flagship Wave 8 Contested Biodiversity Trolley" begin
    spec = contested_biodiversity_trolley_spec()
    @test spec.id === :contested_biodiversity_trolley
    @test spec.slug == "17_contested_biodiversity_trolley"

    # EvidenceLedger 8-class verification
    ledger = EvidenceLedger(spec)
    rep = verify_provenance(ledger)
    @test rep.n_parameters == 15
    @test rep.n_gaps == 5
    for grade in VALID_EVIDENCE_GRADES
        @test rep.grade_counts[grade] >= 1
    end
    for gc in VALID_GAP_CLASSES
        @test rep.gap_class_counts[gc] >= 1
    end
    for ax in VALID_UNCERTAINTY_AXES
        @test rep.uncertainty_axis_counts[ax] >= 1
    end

    res = run_contested_biodiversity_trolley(; seed = 2026)
    @test res isa CaseStudyResult
    @test res.spec.id === :contested_biodiversity_trolley
    @test res.recommended_action === :balanced_multi_facet_corridor
    @test all(isfinite, values(res.metrics))
    @test all(isfinite, values(res.voi_summary))

    # Determinism check
    res2 = run_contested_biodiversity_trolley(; seed = 2026)
    @test res2.recommended_action === res.recommended_action
    @test res2.metrics[:hill_crossing_q_star] == res.metrics[:hill_crossing_q_star]
    @test res2.metrics[:vuc_shapley_c] == res.metrics[:vuc_shapley_c]
    @test res2.metrics[:audit_shadow_cost_mixed] == res.metrics[:audit_shadow_cost_mixed]

    # Stage 1: Pluralistic biodiversity, Hill crossings, beta flip, dark diversity vs. epistemic shortfall
    s1 = res.stages.pluralistic_biodiversity
    @test !isempty(s1.crossings.q_crossings)
    @test 0.0 < first(s1.crossings.q_crossings) < 2.5
    @test s1.crossings.dominant_low_q === :a
    @test s1.crossings.dominant_high_q === :b
    @test s1.crossings.strictly_dominates === :neither
    @test !s1.lorenz_rich_dom_even
    @test !s1.lorenz_even_dom_rich
    @test !s1.profile_rich_dom_even
    @test !s1.profile_even_dom_rich
    @test s1.lorenz_core_dom_buf
    @test s1.profile_core_dom_buf
    @test s1.contrib_rich.richness.rarity_half_share ≈ 0.5
    @test s1.contrib_rich.simpson.rarity_half_share < s1.contrib_rich.shannon.rarity_half_share <
        s1.contrib_rich.richness.rarity_half_share
    # Additive vs. multiplicative beta-diversity rank reversal
    @test s1.beta_rank_flip_q0
    @test s1.beta_rank_flip_q1
    @test s1.add_q0_gamma.beta > s1.add_q0_turn.beta
    @test s1.mult_q0_turn.beta > s1.mult_q0_gamma.beta
    # Dark diversity vs. epistemic sampling shortfall
    @test s1.shortfall_beals.chao1_undetected_site[7] == 0.0
    @test s1.shortfall_beals.dark_richness_site[7] > 1.0
    @test s1.shortfall_hyper.dark_richness_site[7] > 1.0
    @test s1.occupancy_fit.converged
    @test s1.occupancy_fit.mean_psi >= s1.occupancy_fit.naive_occupancy - 1.0e-6
    @test s1.dashboard.functional !== nothing
    @test s1.dashboard.phylogenetic_pd !== nothing
    @test s1.dashboard.dark_diversity !== nothing

    # Stage 2: ConceptionSet, 4-regime audit, representational curvature flip & SMS guardrails
    s2 = res.stages.conception_decision_audit
    ca = s2.audit
    @test length(s2.conceptions) == 6
    @test isempty(ca.unanimous_actions)
    @test !isempty(ca.admissible_actions)
    @test !isempty(ca.minimax_regret_actions)
    @test 0.0 <= Float64(ca.post_info_consensus_prob) < 1.0
    @test Float64(ca.residual_normative_conflict) > 0.0
    @test ca.contestation_regime in (:coupled_epistemic_normative, :normatively_locked)
    # All four diagnostic regimes demonstrated on the UK heathland system
    @test s2.regime_benchmarks.consensus_now.contestation_regime === :consensus_now
    @test s2.regime_benchmarks.empirically_resolvable.contestation_regime === :empirically_resolvable
    @test s2.regime_benchmarks.normatively_locked.contestation_regime === :normatively_locked
    # Strictly monotone representational curvature flips under uncertainty!
    @test s2.curvature_shannon.action_flipped
    @test s2.curvature_shannon.evpi_changed
    @test s2.curvature_shannon.enbs_sign_flipped
    @test s2.curvature_simpson.action_flipped
    @test s2.curvature_simpson.evpi_changed
    @test s2.curvature_simpson.enbs_sign_flipped
    # Inter-conception SMS guardrail audit
    @test s2.conception_guardrail_richness.feasible
    @test s2.conception_guardrail_richness.divergence_class !== :aligned
    @test Float64(s2.conception_guardrail_richness.shadow_cost_mixed) > 0.0
    @test s2.conception_guardrail_simpson.feasible
    @test s2.conception_guardrail_simpson.divergence_class !== :aligned

    # Stage 3: Exact 3-axis (V, U, C) Shapley decomposition & decision-flip attribution
    s3 = res.stages.vuc_decomposition
    vuc = s3.vuc_result
    @test vuc.total_variance > 0.0
    @test isapprox(vuc.aleatory_share + vuc.data_reducible_share + vuc.normative_share, 1.0; atol = 1.0e-10)
    @test vuc.aleatory_share > 0.0
    @test vuc.data_reducible_share > 0.0
    @test vuc.normative_share > 0.0
    @test length(s3.vuc_table) == 3
    flp = s3.decision_flip_attribution
    @test flp.total_disagreement > 0.0
    @test isapprox(flp.epistemic_flip_share + flp.normative_flip_share, 1.0; atol = 1.0e-10)
    @test flp.normative_flip_share > 0.0

    # Stage 4: Spatial reserve design consensus vs. contested vs. never-selected units
    s4 = res.stages.spatial_reserve_audit
    ra = s4.reserve_audit
    @test length(ra.conception_names) == 6
    @test length(ra.unit_names) == 10
    @test !isempty(ra.consensus_units)
    @test !isempty(ra.contested_units)
    @test !isempty(ra.never_selected_units)
    @test length(ra.consensus_units) + length(ra.contested_units) +
        length(ra.never_selected_units) == 10
    @test minimum(ra.pairwise_jaccard) < 1.0
    @test maximum(ra.cross_conception_shortfall) > 0.0
    @test length(s4.unit_table) == 10

    # Stage 5: Participatory deliberation + standardised ResilienceSideEffectAudit
    s5 = res.stages.deliberation_and_guardrails
    @test isapprox(sum(s5.swing_weights.weights), 1.0; atol = 1.0e-10)
    @test s5.ahp_weights.is_consistent
    @test s5.ahp_weights.cr < 0.1
    @test s5.promethee.ranked_alternatives[1] === :balanced_multi_facet_corridor
    @test s5.schulze.winner === :balanced_multi_facet_corridor
    @test all(>(0.0), s5.nash_bargaining.gains)

    aud = res.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.naive_action === :species_rich_mosaic
    @test aud.guardrailed_pure_action === :balanced_multi_facet_corridor
    @test aud.divergence_class === :active_erosion
    @test aud.baseline_erosion_detected
    @test aud.guardrail_breach_detected
    @test aud.guardrailed_feasible
    @test 0.0 < aud.shadow_cost_mixed <= aud.shadow_cost_pure
    @test aud.proxy_channels[1].is_garbling_of_reference
    @test aud.proxy_channels[1].blackwell_deficiency > 0.3

    # Stage 6: Dual EvidenceLedger + Box 4 CommitmentLedger covering all 9 dimensions
    s6 = res.stages.provenance_and_commitments
    cl = s6.commitment_ledger
    @test cl isa CommitmentLedger
    @test cl === res.stages.commitment_ledger
    csum = verify_commitments(cl; require_alternatives = true, require_citations = true)
    @test csum.n_commitments == 11
    @test csum.n_consequential >= 5
    for dim in VALID_CONTESTATION_DIMENSIONS
        @test csum.dimension_counts[dim] >= 1
    end
    for lay in VALID_COMMITMENT_LAYERS
        @test csum.layer_counts[lay] >= 2
    end
    @test !isempty(s6.box4_markdown)
    @test occursin("Substantive Commitments", s6.box4_markdown)
    @test occursin("Representational Commitments", s6.box4_markdown)
    @test occursin("Technical Commitments", s6.box4_markdown)

    # Exact-rational certificate exports ("guardrail-certificate/1" + "conception-robustness/1")
    certs = res.stages.certificates
    mktempdir() do tmp
        p_grd = joinpath(tmp, "case17_guardrail.json")
        p_cont = joinpath(tmp, "case17_conception_contested.json")
        p_unan = joinpath(tmp, "case17_conception_unanimous.json")

        export_resilience_guardrail_certificate(p_grd, certs.guardrail_audit)
        export_case_conception_certificate(
            p_cont, certs.conception_set_exact, certs.conception_belief_exact;
            mode = :contested_post_info
        )
        export_case_conception_certificate(
            p_unan, certs.conception_set_unanimous_exact, certs.conception_belief_exact;
            mode = :unanimous
        )

        @test occursin("\"guardrail-certificate/1\"", read(p_grd, String))
        @test occursin("\"conception-robustness/1\"", read(p_cont, String))
        @test occursin("\"contested_post_info\"", read(p_cont, String))
        @test occursin("\"conception-robustness/1\"", read(p_unan, String))
        @test occursin("\"unanimous\"", read(p_unan, String))
    end
end
