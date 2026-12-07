using Test
using EcologicalCaseStudies
using CausalLoopDiagrams: CausalLoopDiagrams
using DecisionAnalysis: DecisionAnalysis
using LogicalEcologicalNetworks: LogicalEcologicalNetworks
using ModelProvenance: ModelProvenance

@testset "Case Study 18: Flagship Wave 9 Logical Dryland & Ranked Marsh Resilience" begin
    spec = logical_dryland_and_marsh_resilience_spec()
    @test spec.id === :logical_dryland_and_marsh_resilience
    @test spec.slug == "18_logical_dryland_and_marsh_resilience"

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

    res = run_logical_dryland_and_marsh_resilience(; seed = 2026)
    @test res isa CaseStudyResult
    @test res.spec.id === :logical_dryland_and_marsh_resilience
    @test res.recommended_action === :phased_soil_and_propagule_restoration
    @test all(isfinite, values(res.metrics))
    @test all(isfinite, values(res.voi_summary))

    # Determinism check
    res2 = run_logical_dryland_and_marsh_resilience(; seed = 2026)
    @test res2.recommended_action === res.recommended_action
    @test res2.metrics[:vuc_shapley_c] == res.metrics[:vuc_shapley_c]
    @test res2.metrics[:audit_shadow_cost_mixed] == res.metrics[:audit_shadow_cost_mixed]
    @test res2.metrics[:basin_compound_phased] == res.metrics[:basin_compound_phased]

    # Stage 1: Discrete logic, MP & threshold reachability, CLD forgetful functor & ranked marsh CLD
    s1 = res.stages.discrete_logic_and_mp
    @test s1.bn_dryland isa LogicalEcologicalNetworks.BooleanNetwork
    @test length(s1.per_action[:no_intervention].fixed_points) == 2
    @test length(s1.per_action[:propagule_seeding_only].fixed_points) == 2
    @test length(s1.per_action[:soil_repair_only].fixed_points) == 2
    @test length(s1.per_action[:phased_soil_and_propagule_restoration].fixed_points) == 1
    @test !s1.per_action[:no_intervention].can_reach_vegetated
    @test !s1.per_action[:propagule_seeding_only].can_reach_vegetated
    @test !s1.per_action[:soil_repair_only].can_reach_vegetated
    @test s1.per_action[:phased_soil_and_propagule_restoration].can_reach_vegetated
    @test s1.dague_benchmark.async_reachable_count == 3
    @test s1.dague_benchmark.threshold_consistent_count == 5
    @test s1.dague_benchmark.mp_reachable_count == 8
    @test s1.dague_benchmark.strict_hierarchy
    @test !isempty(s1.camargue_benchmark.wet_fixed_points)
    @test !isempty(s1.assembly_benchmarks.pollinator_active_motifs)
    @test s1.assembly_benchmarks.protist_boundary_mode === :closed_survival
    @test s1.cld_dryland isa CausalLoopDiagrams.CausalLoopDiagram
    @test length(s1.dryland_reinforcing) >= 1
    @test s1.rcld_marsh isa CausalLoopDiagrams.RankedCausalLoopDiagram
    @test length(s1.marsh_constraints) >= 4
    @test CausalLoopDiagrams.link_polarity(s1.rcld_marsh, :Grazing, :Birds) ==
        CausalLoopDiagrams.INDETERMINATE

    # Stage 2: 5 continuous ODE realizations, correspondence checks & ranked marsh ensembles
    s2 = res.stages.multi_realization_odes
    @test length(s2.five_names) == 5
    @test s2.vertex_checks.boole_cube.is_perfect_homologue
    @test s2.vertex_checks.boole_cube.fixed_points_preserved
    @test s2.vertex_checks.normalized_hill_cube.is_perfect_homologue
    @test s2.vertex_checks.normalized_hill_cube.fixed_points_preserved
    @test !s2.vertex_checks.ordinary_hill_cube.is_perfect_homologue
    @test s2.vertex_checks.netflux_hill.is_perfect_homologue
    @test isfinite(s2.glass_diagnostics.next_crossing_phased.time)
    @test s2.belgacem_bound.valid
    @test any(r -> r.certified, s2.veliz_cuba_sweep)
    @test any(r -> !r.certified, s2.veliz_cuba_sweep)
    # Syntax sensitivity on V+ = W & (V | P) vs (W & V) | (W & P)
    @test s2.syntax_audit.boolean_equivalent
    syn_map = Dict(
        s2.syntax_audit.families[i] => (
            s2.syntax_audit.syntax_invariant[i], s2.syntax_audit.max_abs_diff[i],
        )
            for i in eachindex(s2.syntax_audit.families)
    )
    @test syn_map[:boole_cube][1]
    @test syn_map[:normalized_hill_cube][1]
    @test !syn_map[:netflux_hill][1] && syn_map[:netflux_hill][2] > 0.0
    @test !syn_map[:recursive_logistic][1] && syn_map[:recursive_logistic][2] > 0.0
    # Trap-space face invariance
    @test s2.trap_space_invariance.boole_cube.all_faces_invariant
    @test s2.trap_space_invariance.normalized_hill_cube.all_faces_invariant
    @test !s2.trap_space_invariance.ordinary_hill_cube.all_faces_invariant
    # Ranked marsh ensembles: order-polytope compliance, absorbing-zero gLV, FCM stability shift
    me = s2.marsh_ensembles
    @test me.all_rank_order_valid
    @test me.glv_zero_boundary_absorbing
    @test me.sigmoid_regenerates_from_zero
    @test 0.0 <= me.generalized_model_ensemble.stable_fraction <= 1.0
    @test !me.fcm_focal.discrete_stable
    @test me.fcm_focal.continuous_stable
    @test me.fcm_focal.stability_disagrees

    # Stage 3: Section 16.2 continuous ecological resilience quartet
    s3 = res.stages.continuous_resilience_quartet
    lr_ph = s3.local_recovery[(:normalized_hill_cube, :phased_soil_and_propagule_restoration)]
    @test lr_ph.is_stable
    @test lr_ph.recovery_rate > 0.0
    @test s3.resilience_profiles[:phased_soil_and_propagule_restoration].converged
    @test s3.basin_drought[:no_intervention].basin_stability >
        s3.basin_compound[:no_intervention].basin_stability
    @test s3.basin_compound[:phased_soil_and_propagule_restoration].basin_stability >
        s3.basin_compound[:propagule_seeding_only].basin_stability
    @test s3.deficits_by_action[:phased_soil_and_propagule_restoration].cumulative_loss <
        s3.deficits_by_action[:no_intervention].cumulative_loss
    @test isfinite(s3.deficits_by_action[:phased_soil_and_propagule_restoration].recovery_time)
    @test s3.hysteresis.hysteresis_gap_none > 0.4
    @test s3.hysteresis.hysteresis_gap_phased < s3.hysteresis.hysteresis_gap_none

    # Stage 4: Realization ConceptionSet VOI + Standardized ResilienceSideEffectAudit
    s4 = res.stages.realization_robust_voi
    @test s4.conception_audit_degraded.contestation_regime === :consensus_now
    @test :phased_soil_and_propagule_restoration in
        s4.conception_audit_degraded.unanimous_actions
    @test length(s4.conception_set_triage) == 7
    @test res.metrics[:triage_enbs_soil_pilot_mean] > 0.0
    @test res.metrics[:triage_enbs_propagule_assay_mean] < 0.0

    aud = res.stages.resilience_audit
    @test aud isa ResilienceSideEffectAudit
    @test aud.naive_action === :propagule_seeding_only
    @test aud.guardrailed_pure_action === :phased_soil_and_propagule_restoration
    @test aud.guardrail_breach_detected
    @test aud.guardrailed_feasible
    @test 0.0 < aud.shadow_cost_mixed < aud.shadow_cost_pure
    @test aud.proxy_channels[1].is_garbling_of_reference
    @test aud.proxy_channels[1].blackwell_deficiency > 0.3

    # Stage 5: Exact 3-axis (V, U, C) Shapley decomposition
    s5 = res.stages.vuc_attribution
    vuc = s5.vuc_result
    @test vuc.total_variance > 0.0
    @test isapprox(
        vuc.aleatory_share + vuc.data_reducible_share + vuc.normative_share,
        1.0;
        atol = 1.0e-10
    )
    @test vuc.aleatory_share > 0.0
    @test vuc.data_reducible_share > 0.0
    @test vuc.normative_share > 0.0

    # Stage 6: Dual EvidenceLedger + Box 4 CommitmentLedger
    s6 = res.stages.provenance_and_commitments
    cl = s6.commitment_ledger
    @test cl isa CommitmentLedger
    @test cl === res.stages.commitment_ledger
    csum = verify_commitments(cl; require_alternatives = true, require_citations = true)
    @test csum.n_commitments == 9
    @test csum.n_consequential >= 4
    @test !isempty(s6.box4_markdown)

    # Exact-rational guardrail certificate export
    mktempdir() do tmp
        p_grd = joinpath(tmp, "case18_guardrail.json")
        export_resilience_guardrail_certificate(p_grd, res.stages.certificates.guardrail_audit)
        @test occursin("\"guardrail-certificate/1\"", read(p_grd, String))
    end
end
