using Test
using EcologicalCaseStudies
using DecisionAnalysis
using EcologicalInterfaces

@testset "ResilienceSideEffectAudit Helper Layer" begin
    # Zero export clash with DecisionAnalysis.jl v0.1.3 upstream guardrail engine
    @test EcologicalCaseStudies.shadow_cost_curve === DecisionAnalysis.shadow_cost_curve

    actions = [:baseline, :coerced_yield, :guardrailed_mix, :precautionary]
    states = [:calm_deep, :calm_shallow, :shock_deep, :shock_shallow]
    belief = DecisionAnalysis.FiniteBelief(states, [0.35, 0.25, 0.2, 0.2])

    # Observable outcome: :coerced_yield maximises expected observable yield (81.5)
    Q_obs = Float64[
        50.0 48.0 42.0 38.0;   # baseline (E = 45.5)
        95.0 90.0 75.0 54.0;   # coerced_yield (E = 81.55 -> naive winner!)
        78.0 74.0 72.0 66.0;   # guardrailed_mix (E = 73.4)
        60.0 58.0 58.0 56.0    # precautionary (E = 58.3)
    ]
    pt_obs = DecisionAnalysis.PayoffTable(actions, states, Q_obs)

    # Latent resilience axis 1: basin stability margin (coerced_yield erodes shallow & shock states!)
    Q_basin = Float64[
        0.75 0.55 0.65 0.45;
        0.55 0.2 0.25 0.08;    # breaches >= 0.50 in 3/4 states (P = 0.35 < 0.80)
        0.78 0.58 0.68 0.52;   # satisfies >= 0.50 in all 4 states (P = 1.00)
        0.85 0.72 0.78 0.68    # satisfies >= 0.50 in all 4 states (P = 1.00)
    ]
    pt_basin = DecisionAnalysis.PayoffTable(actions, states, Q_basin)

    # Latent resilience axis 2: evolutionary genetic buffer
    Q_gen = Float64[
        0.9 0.9 0.85 0.85;
        0.45 0.4 0.35 0.3;     # collapses genetic buffer below baseline!
        0.82 0.8 0.78 0.76;
        0.92 0.9 0.88 0.86
    ]
    pt_gen = DecisionAnalysis.PayoffTable(actions, states, Q_gen)

    g_basin = ResilienceGuardrail(
        :basin_stability,
        "Freidlin-Wentzell basin stability margin",
        pt_basin;
        threshold = 0.5,
        min_prob = 0.8,
        definition = EcologicalInterfaces.AsymptoticResilience()
    )
    g_gen = ResilienceGuardrail(
        :genetic_buffer,
        "Effective-size genetic retention buffer",
        pt_gen;
        threshold = 0.75,
        min_prob = 0.8,
        min_expected = 0.75,
        definition = EcologicalInterfaces.EvolutionaryRescueResilience()
    )

    # Reference high-information stress-test vs noisy observable-only proxy
    L_ref = Float64[
        0.91 0.03 0.03 0.03;
        0.03 0.91 0.03 0.03;
        0.03 0.03 0.91 0.03;
        0.03 0.03 0.03 0.91
    ]
    exp_ref = DecisionAnalysis.Experiment(
        L_ref;
        signals = [:s1, :s2, :s3, :s4],
        states = states,
        cost = 2.0
    )
    # Noisy yield-only proxy is a strict garbling of the reference
    G = Float64[
        0.7 0.65 0.35 0.3;
        0.3 0.35 0.65 0.7
    ]
    exp_noisy = DecisionAnalysis.garble(
        exp_ref, G;
        signals = [:high_yield_obs, :low_yield_obs]
    )

    audit = audit_resilience_side_effects(
        pt_obs, belief, [g_basin, g_gen];
        observable_name = :annual_yield,
        baseline = :baseline,
        proxy_experiments = [
            ProxyChannelSpec(:yield_proxy, "Yield-only proxy", exp_noisy),
            ProxyChannelSpec(:stress_test, "Pulse stress test", exp_ref),
        ],
        reference_experiment = exp_ref,
        primary_resilience_axis = :basin_stability
    )

    @test audit.naive_action === :coerced_yield
    @test audit.coerced_resilience_detected
    @test audit.guardrail_breach_detected
    @test audit.baseline_erosion_detected
    @test audit.divergence_class === :active_erosion
    @test :basin_stability in audit.naive_violates_guardrails
    @test :genetic_buffer in audit.naive_violates_guardrails
    @test :basin_stability in audit.naive_degrades_baseline
    @test :genetic_buffer in audit.naive_degrades_baseline
    @test audit.naive_side_effects_vs_baseline[:basin_stability] < 0.0
    @test audit.naive_side_effects_vs_baseline[:genetic_buffer] < 0.0
    @test audit.guardrailed_feasible
    @test audit.guardrailed_pure_action === :guardrailed_mix
    # Mixed LP can blend :coerced_yield and :guardrailed_mix (or :precautionary) -> shadow_cost_mixed <= shadow_cost_pure
    @test audit.shadow_cost_mixed >= 0.0
    @test audit.shadow_cost_pure >= audit.shadow_cost_mixed - 1.0e-9
    @test audit.shadow_cost_pure > 0.0
    @test isapprox(sum(values(audit.guardrailed_policy)), 1.0; atol = 1.0e-8)
    @test :guardrailed_mix in audit.pareto_actions
    @test :precautionary in audit.pareto_actions
    @test length(audit.proxy_channels) == 2

    rep_noisy = audit.proxy_channels[1]
    rep_ref = audit.proxy_channels[2]
    @test rep_noisy.is_garbling_of_reference
    @test rep_noisy.blackwell_deficiency > 0.0
    @test rep_ref.blackwell_deficiency <= 1.0e-9
    @test rep_ref.evsi_resilience >= rep_noisy.evsi_resilience - 1.0e-9
    @test rep_ref.evsi_resilience - rep_noisy.evsi_resilience <=
        rep_noisy.deficiency_loss_bound + 1.0e-8

    # Shadow-cost curve monotonicity across tightening confidence levels
    curve = shadow_cost_curve(
        pt_obs, belief, [g_basin, g_gen], [0.2, 0.5, 0.8, 0.95];
        observable_name = :annual_yield,
        baseline = :baseline
    )
    @test length(curve) == 4
    @test all(pt -> pt.feasible, curve)
    for k in 2:length(curve)
        @test curve[k].shadow_cost_mixed >= curve[k - 1].shadow_cost_mixed - 1.0e-8
    end

    # Guardrail shortfall (improves over baseline without clearing threshold) vs. aligned
    Q_sf = Float64[
        0.2 0.2 0.2 0.2;
        0.55 0.4 0.4 0.35;    # improves over baseline (E > 0.2) yet breaches >= 0.50 (P = 0.35)
        0.75 0.65 0.65 0.6;
        0.8 0.75 0.75 0.7
    ]
    g_sf = ResilienceGuardrail(
        :persistence_floor, "Persistence floor",
        DecisionAnalysis.PayoffTable(actions, states, Q_sf);
        threshold = 0.5, min_prob = 0.8
    )
    aud_sf = audit_resilience_side_effects(pt_obs, belief, [g_sf]; baseline = :baseline)
    @test aud_sf.guardrail_breach_detected
    @test !aud_sf.baseline_erosion_detected
    @test isempty(aud_sf.naive_degrades_baseline)
    @test aud_sf.divergence_class === :guardrail_shortfall
    @test aud_sf.coerced_resilience_detected

    Q_al = Float64[
        0.4 0.4 0.4 0.4;
        0.7 0.65 0.6 0.55;
        0.65 0.6 0.6 0.55;
        0.6 0.55 0.55 0.5
    ]
    g_al = ResilienceGuardrail(
        :aligned_floor, "Aligned floor",
        DecisionAnalysis.PayoffTable(actions, states, Q_al);
        threshold = 0.5, min_prob = 0.8
    )
    aud_al = audit_resilience_side_effects(pt_obs, belief, [g_al]; baseline = :baseline)
    @test !aud_al.guardrail_breach_detected
    @test !aud_al.baseline_erosion_detected
    @test aud_al.divergence_class === :aligned
    @test !aud_al.coerced_resilience_detected

    # Infeasible guardrail threshold handled cleanly
    g_impossible = ResilienceGuardrail(
        :impossible, "Unreachable floor", pt_basin;
        threshold = 0.99, min_prob = 0.9
    )
    audit_inf = audit_resilience_side_effects(
        pt_obs, belief, [g_impossible];
        baseline = :baseline
    )
    @test !audit_inf.guardrailed_feasible
    @test audit_inf.guardrailed_pure_action === nothing
    @test isnan(audit_inf.shadow_cost_mixed)

    # Markdown formatter
    tbl_md = resilience_audit_table(audit)
    @test occursin("`coerced_yield`", tbl_md)
    @test occursin("(breach)", tbl_md)
    @test occursin("`guardrailed_mix`", tbl_md)

    # Exact rational Lean 4.30 guardrail certificate export (chance-only guardrails)
    audit_chance = audit_resilience_side_effects(
        pt_obs, belief, [g_basin];
        observable_name = :annual_yield,
        baseline = :baseline
    )
    cert_txt = sprint(io -> export_resilience_guardrail_certificate(io, audit_chance; digits = 4))
    @test occursin("\"guardrail-certificate/1\"", cert_txt)
    @test occursin("\"basin_stability\"", cert_txt)
    mktempdir() do dir
        cpath = export_resilience_guardrail_certificate(
            joinpath(dir, "resil_cert.json"), audit_chance; digits = 4
        )
        @test isfile(cpath)
        @test occursin("\"guardrail-certificate/1\"", read(cpath, String))
    end
    # Rejects expectation-floor guardrails cleanly
    @test_throws ArgumentError sprint(io -> export_resilience_guardrail_certificate(io, audit))

    # Input validation
    @test_throws ArgumentError ResilienceGuardrail(:bad, "Bad", pt_basin; threshold = 0.5, min_prob = 1.5)
    @test_throws ArgumentError audit_resilience_side_effects(pt_obs, belief, ResilienceGuardrail[])
    @test_throws ArgumentError audit_resilience_side_effects(
        pt_obs, belief, [g_basin]; primary_resilience_axis = :missing_axis
    )
end
