# Observable-Outcome vs. Latent-Resilience Side-Effect Audit Layer
#
# Quantifies the practical limitation that ecological resilience is a latent, plural
# dynamical property rather than a directly observable field variable:
#   1. Naive optimisation (`MaxExpectedUtility` / `MinimaxRegret`) on observable outcomes
#      can select an intervention with negative side-effects on latent resilience axes
#      ("coerced resilience" / Goodhart divergence).
#   2. Rather than forcing latent resilience into an arbitrary scalar utility function,
#      `DecisionAnalysis.constrained_policy_model` enforces probabilistic safe-minimum-
#      standard guardrails P(R_k(a, θ) >= τ_k) >= 1 - α_k (and optional expectation floors),
#      exposing the exact shadow cost in observable outcome.
#   3. Observable monitoring proxies (`DecisionAnalysis.Experiment`) are audited via
#      resilience EVSI, ENBS, Blackwell deficiency (`deficiency`), and `is_garbling`
#      against a high-information reference stress test or oracle.

"""
    ResilienceGuardrail(name, label, payoff; threshold, min_prob=0.75,
                        min_expected=nothing, definition=nothing)

Specification of a single **latent resilience axis** and its probabilistic safe-minimum-
standard guardrail used by [`audit_resilience_side_effects`](@ref).

Higher entries in `payoff` (`R[a, θ]`) always indicate **greater resilience / safety**
(for hazard metrics such as transient reactivity or extinction probability, supply a safety
margin such as `-reactivity` or `1 - P_ext`).

# Fields
- `name::Symbol`: short machine-readable identifier (e.g. `:basin_stability_margin`).
- `label::String`: human-readable ecological description.
- `definition::Union{Nothing, EcologicalInterfaces.AbstractResilienceDefinition}`: optional
  operational resilience definition from `EcologicalInterfaces.jl`.
- `payoff::DecisionAnalysis.PayoffTable`: latent resilience matrix `R[a, θ]` sharing the
  exact action and state labels of the observable payoff table.
- `threshold::Float64`: safe-minimum-standard threshold `τ` required in each state.
- `min_prob::Float64`: chance-constraint confidence level `1 - α ∈ [0, 1]` requiring
  `P_p(R(a, θ) >= τ) >= min_prob`.
- `min_expected::Union{Nothing, Float64}`: optional lower bound on expected latent
  resilience `E_p[R(a, θ)] >= min_expected`.
"""
struct ResilienceGuardrail
    name::Symbol
    label::String
    definition::Union{Nothing, EcologicalInterfaces.AbstractResilienceDefinition}
    payoff::DecisionAnalysis.PayoffTable
    threshold::Float64
    min_prob::Float64
    min_expected::Union{Nothing, Float64}

    function ResilienceGuardrail(
            name::Symbol,
            label::AbstractString,
            definition::Union{Nothing, EcologicalInterfaces.AbstractResilienceDefinition},
            payoff::DecisionAnalysis.PayoffTable,
            threshold::Real,
            min_prob::Real,
            min_expected::Union{Nothing, Real}
        )
        tf = Float64(threshold)
        pf = Float64(min_prob)
        isfinite(tf) || throw(ArgumentError("guardrail :$name threshold must be finite"))
        (isfinite(pf) && 0.0 <= pf <= 1.0) ||
            throw(ArgumentError("guardrail :$name min_prob must lie in [0, 1], got $pf"))
        ef = min_expected === nothing ? nothing : Float64(min_expected)
        if ef !== nothing && !isfinite(ef)
            throw(ArgumentError("guardrail :$name min_expected must be finite"))
        end
        return new(name, String(label), definition, payoff, tf, pf, ef)
    end
end

function ResilienceGuardrail(
        name::Symbol,
        label::AbstractString,
        payoff::DecisionAnalysis.PayoffTable;
        threshold::Real,
        min_prob::Real = 0.75,
        min_expected::Union{Nothing, Real} = nothing,
        definition::Union{Nothing, EcologicalInterfaces.AbstractResilienceDefinition} = nothing
    )
    return ResilienceGuardrail(
        name, label, definition, payoff, threshold, min_prob, min_expected
    )
end

"""
    ProxyChannelSpec(name::Symbol, label::AbstractString, experiment::DecisionAnalysis.Experiment)

Named observable monitoring or experimental proxy channel audited by
[`audit_resilience_side_effects`](@ref) for its ability to detect latent resilience erosion.
"""
struct ProxyChannelSpec
    name::Symbol
    label::String
    experiment::DecisionAnalysis.Experiment
    function ProxyChannelSpec(
            name::Symbol,
            label::AbstractString,
            experiment::DecisionAnalysis.Experiment
        )
        return new(name, String(label), experiment)
    end
end

"""
    ProxyChannelReport

Quantitative audit of a single observable monitoring proxy channel (`ProxyChannelSpec`)
comparing its value for observable outcomes versus latent resilience protection.

# Fields
- `name::Symbol`, `label::String`, `cost::Float64`
- `evsi_observable::Float64`: EVSI of the proxy on the observable-outcome decision problem.
- `evsi_resilience::Float64`: EVSI of the proxy on the primary latent-resilience problem.
- `evpi_resilience::Float64`: EVPI of the primary latent-resilience problem (upper bound).
- `enbs_resilience::Float64`: `evsi_resilience - cost`.
- `evsi_capture_fraction::Float64`: fraction of latent-resilience EVPI captured (`0.0` when
  `evpi_resilience <= 0`).
- `blackwell_deficiency::Float64`: Le Cam / Blackwell deficiency `δ(proxy, reference)`
  relative to the reference stress-test or oracle channel (`NaN` if no reference supplied).
- `deficiency_loss_bound::Float64`: `DecisionAnalysis.deficiency_value_bound` on the
  primary latent-resilience problem (`NaN` if no reference supplied).
- `is_garbling_of_reference::Bool`: whether the proxy is a strict Blackwell garbling of the
  reference channel (`false` when no reference supplied).
"""
struct ProxyChannelReport
    name::Symbol
    label::String
    cost::Float64
    evsi_observable::Float64
    evsi_resilience::Float64
    evpi_resilience::Float64
    enbs_resilience::Float64
    evsi_capture_fraction::Float64
    blackwell_deficiency::Float64
    deficiency_loss_bound::Float64
    is_garbling_of_reference::Bool
end

"""
    ResilienceSideEffectAudit

Structured audit contrasting naive optimisation of an observable management outcome against
latent, multi-definition resilience side-effects, chance-constrained safe-minimum-standard
guardrails, observable-vs-latent Pareto efficiency, and proxy observability.

Returned by [`audit_resilience_side_effects`](@ref) and formatted as Markdown by
[`resilience_audit_table`](@ref).
"""
struct ResilienceSideEffectAudit
    observable_name::Symbol
    baseline_action::Symbol
    actions::Vector{Symbol}
    states::Vector{Symbol}
    naive_action::Symbol
    naive_regret_action::Symbol
    naive_expected_observable::Float64
    expected_observable_by_action::Dict{Symbol, Float64}
    expected_resilience_by_axis::Dict{Symbol, Dict{Symbol, Float64}}
    guardrail_prob_by_axis::Dict{Symbol, Dict{Symbol, Float64}}
    cvar_resilience_by_axis::Dict{Symbol, Dict{Symbol, Float64}}
    naive_side_effects_vs_baseline::Dict{Symbol, Float64}
    naive_violates_guardrails::Vector{Symbol}
    coerced_resilience_detected::Bool
    guardrailed_feasible::Bool
    guardrailed_policy::Dict{Symbol, Float64}
    guardrailed_pure_action::Union{Nothing, Symbol}
    guardrailed_expected_observable::Float64
    shadow_cost_mixed::Float64
    shadow_cost_pure::Float64
    pareto_actions::Vector{Symbol}
    naive_is_pareto::Bool
    proxy_channels::Vector{ProxyChannelReport}
    guardrails::Vector{ResilienceGuardrail}
end

function _guardrail_satisfaction_probs(
        payoff::DecisionAnalysis.PayoffTable,
        probs::AbstractVector{Float64},
        threshold::Float64
    )::Vector{Float64}
    Q = payoff.Q
    na = size(Q, 1)
    out = Vector{Float64}(undef, na)
    for a in 1:na
        s = 0.0
        for j in axes(Q, 2)
            if Float64(Q[a, j]) >= threshold - 1.0e-12
                s += probs[j]
            end
        end
        out[a] = s
    end
    return out
end

"""
    audit_resilience_side_effects(observable_payoff, belief, guardrails;
        observable_name=:observable_outcome, baseline=first(action_labels(observable_payoff)),
        cvar_alpha=0.25, proxy_experiments=ProxyChannelSpec[],
        reference_experiment=nothing, primary_resilience_axis=nothing,
        optimizer=HiGHS.Optimizer) -> ResilienceSideEffectAudit

Audit the gap between optimising a directly measurable outcome (`observable_payoff`) and
protecting latent dynamical resilience (`guardrails`) under `belief`:

1. Solves naive `MaxExpectedUtility` and `MinimaxRegret` on `observable_payoff` alone.
2. Evaluates expected latent resilience, lower-tail `CVaR(cvar_alpha)`, and probabilistic
   safe-minimum-standard compliance `P_p(R_k >= τ_k)` for every action and every guardrail.
3. Detects **coerced resilience** whenever the naive observable-optimal action breaches at
   least one guardrail or reduces expected latent resilience below `baseline`.
4. Solves `DecisionAnalysis.constrained_policy_model` for the optimal observable-maximising
   policy subject to all chance (and optional expectation) guardrails, yielding exact mixed
   and pure **shadow costs of resilience** without assigning a scalar utility weight to
   resilience.
5. Computes the multi-objective `DecisionAnalysis.ParetoFront` across `observable_payoff`
   and all latent resilience axes.
6. Audits each observable monitoring proxy in `proxy_experiments` for observable EVSI,
   resilience EVSI/ENBS, and Blackwell `deficiency` / `is_garbling` relative to
   `reference_experiment`.
"""
function audit_resilience_side_effects(
        observable_payoff::DecisionAnalysis.PayoffTable,
        belief::DecisionAnalysis.FiniteBelief,
        guardrails::AbstractVector{ResilienceGuardrail};
        observable_name::Symbol = :observable_outcome,
        baseline::Symbol = first(DecisionAnalysis.action_labels(observable_payoff)),
        cvar_alpha::Real = 0.25,
        proxy_experiments::AbstractVector{ProxyChannelSpec} = ProxyChannelSpec[],
        reference_experiment::Union{Nothing, DecisionAnalysis.Experiment} = nothing,
        primary_resilience_axis::Union{Nothing, Symbol} = nothing,
        optimizer = HiGHS.Optimizer
    )::ResilienceSideEffectAudit
    isempty(guardrails) &&
        throw(ArgumentError("audit_resilience_side_effects requires at least one ResilienceGuardrail"))

    actions = Symbol[Symbol(a) for a in DecisionAnalysis.action_labels(observable_payoff)]
    states = Symbol[Symbol(s) for s in DecisionAnalysis.state_labels(observable_payoff)]
    probs = Float64[Float64(p) for p in DecisionAnalysis.probabilities(belief)]
    baseline in actions ||
        throw(ArgumentError("baseline :$baseline not found in actions $actions"))

    gvec = collect(ResilienceGuardrail, guardrails)
    seen_axes = Set{Symbol}()
    for g in gvec
        g.name in seen_axes &&
            throw(ArgumentError("duplicate guardrail axis :$(g.name)"))
        push!(seen_axes, g.name)
        g_actions = Symbol[Symbol(a) for a in DecisionAnalysis.action_labels(g.payoff)]
        g_states = Symbol[Symbol(s) for s in DecisionAnalysis.state_labels(g.payoff)]
        g_actions == actions ||
            throw(ArgumentError("guardrail :$(g.name) action labels do not match observable_payoff"))
        g_states == states ||
            throw(ArgumentError("guardrail :$(g.name) state labels do not match observable_payoff"))
    end

    dp_obs = DecisionAnalysis.DecisionProblem(
        observable_payoff, belief; baseline = baseline
    )
    res_meu = DecisionAnalysis.decide(dp_obs, DecisionAnalysis.MaxExpectedUtility())
    res_mmr = DecisionAnalysis.decide(dp_obs, DecisionAnalysis.MinimaxRegret())
    naive_action = _require_choice(res_meu)
    naive_regret_action = _require_choice(res_mmr)

    eu_obs_vec = Float64[Float64(x) for x in (observable_payoff.Q * probs)]
    expected_obs = Dict{Symbol, Float64}(
        actions[i] => eu_obs_vec[i] for i in eachindex(actions)
    )
    naive_expected_obs = expected_obs[naive_action]

    cvar_agg = DecisionAnalysis.CVaR(Float64(cvar_alpha))
    expected_res_by_axis = Dict{Symbol, Dict{Symbol, Float64}}()
    guardrail_prob_by_axis = Dict{Symbol, Dict{Symbol, Float64}}()
    cvar_res_by_axis = Dict{Symbol, Dict{Symbol, Float64}}()
    naive_side_effects = Dict{Symbol, Float64}()
    naive_violations = Symbol[]

    dp_all = DecisionAnalysis.DecisionProblem[dp_obs]
    obj_names = Symbol[observable_name]
    exp_constraints = Tuple{DecisionAnalysis.PayoffTable, Symbol, Float64}[]
    chance_constraints = Tuple{DecisionAnalysis.PayoffTable, Float64, Float64}[]

    # Track per-action pure feasibility across every guardrail
    pure_ok = trues(length(actions))

    for g in gvec
        dp_g = DecisionAnalysis.DecisionProblem(g.payoff, belief; baseline = baseline)
        push!(dp_all, dp_g)
        push!(obj_names, g.name)

        er_vec = Float64[Float64(x) for x in (g.payoff.Q * probs)]
        sat_vec = _guardrail_satisfaction_probs(g.payoff, probs, g.threshold)
        cvar_raw = DecisionAnalysis.aggregate(cvar_agg, dp_g)
        cvar_vec = Float64[Float64(x) for x in cvar_raw]

        expected_res_by_axis[g.name] = Dict{Symbol, Float64}(
            actions[i] => er_vec[i] for i in eachindex(actions)
        )
        guardrail_prob_by_axis[g.name] = Dict{Symbol, Float64}(
            actions[i] => sat_vec[i] for i in eachindex(actions)
        )
        cvar_res_by_axis[g.name] = Dict{Symbol, Float64}(
            actions[i] => cvar_vec[i] for i in eachindex(actions)
        )

        delta_naive = expected_res_by_axis[g.name][naive_action] -
            expected_res_by_axis[g.name][baseline]
        naive_side_effects[g.name] = delta_naive

        push!(chance_constraints, (g.payoff, g.threshold, g.min_prob))
        if g.min_expected !== nothing
            push!(exp_constraints, (g.payoff, :>=, g.min_expected))
        end

        naive_breach = guardrail_prob_by_axis[g.name][naive_action] < g.min_prob - 1.0e-9
        if g.min_expected !== nothing &&
                expected_res_by_axis[g.name][naive_action] < g.min_expected - 1.0e-9
            naive_breach = true
        end
        naive_breach && push!(naive_violations, g.name)

        for i in eachindex(actions)
            if sat_vec[i] < g.min_prob - 1.0e-9
                pure_ok[i] = false
            end
            if g.min_expected !== nothing && er_vec[i] < g.min_expected - 1.0e-9
                pure_ok[i] = false
            end
        end
    end

    coerced = !isempty(naive_violations) ||
        any(v -> v < -1.0e-9, values(naive_side_effects))

    # Solve exact chance-constrained LP via DecisionAnalysis.constrained_policy_model
    prog = DecisionAnalysis.constrained_policy_model(
        dp_obs;
        constraints = exp_constraints,
        chance = chance_constraints
    )
    sol = DecisionAnalysis.solve_program(prog; optimizer = optimizer)
    guardrailed_feasible = sol.status === :optimal
    guardrailed_policy = Dict{Symbol, Float64}()
    guardrailed_expected_obs = NaN
    shadow_cost_mixed = NaN
    if guardrailed_feasible
        mu_vals = sol.values.μ
        for i in eachindex(actions)
            w = max(0.0, Float64(mu_vals[i]))
            guardrailed_policy[actions[i]] = w
        end
        wsum = sum(values(guardrailed_policy))
        if wsum > 0.0
            for a in actions
                guardrailed_policy[a] /= wsum
            end
        end
        guardrailed_expected_obs = sum(
            guardrailed_policy[a] * expected_obs[a] for a in actions
        )
        shadow_cost_mixed = max(0.0, naive_expected_obs - guardrailed_expected_obs)
    else
        for a in actions
            guardrailed_policy[a] = 0.0
        end
    end

    # Best pure action satisfying all guardrails
    guardrailed_pure_action = nothing
    best_pure_val = -Inf
    for i in eachindex(actions)
        if pure_ok[i] && eu_obs_vec[i] > best_pure_val
            best_pure_val = eu_obs_vec[i]
            guardrailed_pure_action = actions[i]
        end
    end
    shadow_cost_pure = guardrailed_pure_action === nothing ? NaN :
        max(0.0, naive_expected_obs - best_pure_val)

    # Observable-vs-latent Pareto frontier
    pareto_res = DecisionAnalysis.decide(
        dp_all, DecisionAnalysis.ParetoFront(); objectives = obj_names
    )
    pareto_actions = Symbol[Symbol(a) for a in pareto_res.chosen]
    naive_is_pareto = naive_action in pareto_actions

    # Proxy channel observability audit (EVSI, ENBS, Blackwell deficiency & garbling)
    primary_g = if primary_resilience_axis === nothing
        first(gvec)
    else
        idx = findfirst(g -> g.name === primary_resilience_axis, gvec)
        idx === nothing &&
            throw(ArgumentError("primary_resilience_axis :$primary_resilience_axis not found in guardrails"))
        gvec[idx]
    end
    dp_primary_res = DecisionAnalysis.DecisionProblem(
        primary_g.payoff, belief; baseline = baseline
    )
    evpi_res = Float64(DecisionAnalysis.evpi(dp_primary_res))

    proxy_reports = ProxyChannelReport[]
    for pc in proxy_experiments
        evsi_o = Float64(DecisionAnalysis.evsi(dp_obs, pc.experiment))
        evsi_r = Float64(DecisionAnalysis.evsi(dp_primary_res, pc.experiment))
        cost_val = Float64(pc.experiment.cost)
        enbs_r = evsi_r - cost_val
        cap_frac = evpi_res > 1.0e-12 ? clamp(evsi_r / evpi_res, 0.0, 1.0) : 0.0
        if reference_experiment === nothing
            bd = NaN
            dlb = NaN
            garb = false
        else
            bd = Float64(
                DecisionAnalysis.deficiency(
                    pc.experiment, reference_experiment; optimizer = optimizer
                )
            )
            dlb = Float64(DecisionAnalysis.deficiency_value_bound(dp_primary_res, bd))
            garb = DecisionAnalysis.is_garbling(
                pc.experiment, reference_experiment;
                atol = 1.0e-6, optimizer = optimizer
            )
        end
        push!(
            proxy_reports,
            ProxyChannelReport(
                pc.name, pc.label, cost_val, evsi_o, evsi_r, evpi_res,
                enbs_r, cap_frac, bd, dlb, garb
            )
        )
    end

    return ResilienceSideEffectAudit(
        observable_name,
        baseline,
        actions,
        states,
        naive_action,
        naive_regret_action,
        naive_expected_obs,
        expected_obs,
        expected_res_by_axis,
        guardrail_prob_by_axis,
        cvar_res_by_axis,
        naive_side_effects,
        naive_violations,
        coerced,
        guardrailed_feasible,
        guardrailed_policy,
        guardrailed_pure_action,
        guardrailed_expected_obs,
        shadow_cost_mixed,
        shadow_cost_pure,
        pareto_actions,
        naive_is_pareto,
        proxy_reports,
        gvec
    )
end

const ShadowCostPoint = NamedTuple{
    (:min_prob, :feasible, :expected_observable, :shadow_cost_mixed, :shadow_cost_pure, :pure_action),
    Tuple{Float64, Bool, Float64, Float64, Float64, Union{Nothing, Symbol}},
}

"""
    shadow_cost_curve(observable_payoff, belief, guardrails, min_probs;
        observable_name=:observable_outcome, baseline=first(action_labels(observable_payoff)),
        optimizer=HiGHS.Optimizer) -> Vector{ShadowCostPoint}

Sweep a common chance-constraint confidence level `1 - α ∈ min_probs` across `guardrails`
and trace the resulting mixed and pure **shadow costs in observable outcome** required to
protect latent resilience without assigning resilience a scalar utility exchange rate.
"""
function shadow_cost_curve(
        observable_payoff::DecisionAnalysis.PayoffTable,
        belief::DecisionAnalysis.FiniteBelief,
        guardrails::AbstractVector{ResilienceGuardrail},
        min_probs::AbstractVector{<:Real};
        observable_name::Symbol = :observable_outcome,
        baseline::Symbol = first(DecisionAnalysis.action_labels(observable_payoff)),
        optimizer = HiGHS.Optimizer
    )::Vector{ShadowCostPoint}
    pts = ShadowCostPoint[]
    for mp in min_probs
        mpf = Float64(mp)
        scaled = ResilienceGuardrail[
            ResilienceGuardrail(
                g.name, g.label, g.definition, g.payoff,
                g.threshold, mpf, g.min_expected
            ) for g in guardrails
        ]
        aud = audit_resilience_side_effects(
            observable_payoff, belief, scaled;
            observable_name = observable_name,
            baseline = baseline,
            optimizer = optimizer
        )
        push!(
            pts,
            (
                min_prob = mpf,
                feasible = aud.guardrailed_feasible,
                expected_observable = aud.guardrailed_expected_observable,
                shadow_cost_mixed = aud.shadow_cost_mixed,
                shadow_cost_pure = aud.shadow_cost_pure,
                pure_action = aud.guardrailed_pure_action,
            )
        )
    end
    return pts
end

"""
    resilience_audit_table(audit::ResilienceSideEffectAudit; digits=3) -> String

Format `audit` as a GitHub-flavoured Markdown table contrasting every action's expected
observable outcome against its expected latent resilience and probabilistic guardrail
compliance across all audited axes.
"""
function resilience_audit_table(audit::ResilienceSideEffectAudit; digits::Int = 3)::String
    io = IOBuffer()
    headers = String[
        "Action",
        "E[$(audit.observable_name)]",
    ]
    for g in audit.guardrails
        push!(headers, "E[$(g.name)]")
        push!(headers, "P($(g.name) >= $(round(g.threshold; digits = digits)))")
    end
    push!(headers, "Guardrail policy weight")
    println(io, "| ", join(headers, " | "), " |")
    println(io, "|:--", repeat("|--:", length(headers) - 1), "|")

    for a in audit.actions
        tags = String[]
        a === audit.naive_action && push!(tags, "naive")
        a === audit.guardrailed_pure_action && push!(tags, "guardrailed-pure")
        a in audit.pareto_actions && push!(tags, "Pareto")
        alabel = isempty(tags) ? "`$a`" : "`$a` (" * join(tags, ", ") * ")"
        row = String[
            alabel,
            string(round(audit.expected_observable_by_action[a]; digits = digits)),
        ]
        for g in audit.guardrails
            er = round(audit.expected_resilience_by_axis[g.name][a]; digits = digits)
            pr = audit.guardrail_prob_by_axis[g.name][a]
            flag = pr < g.min_prob - 1.0e-9 ? " (breach)" : ""
            push!(row, string(er))
            push!(row, string(round(pr; digits = digits)) * flag)
        end
        push!(row, string(round(audit.guardrailed_policy[a]; digits = digits)))
        println(io, "| ", join(row, " | "), " |")
    end
    return String(take!(io))
end
