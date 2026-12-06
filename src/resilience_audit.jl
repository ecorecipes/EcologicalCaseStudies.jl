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

Separates three distinct regimes of the unconstrained KPI-optimal action (`divergence_class`):
- `:active_erosion` (`baseline_erosion_detected == true`): strict coerced resilience, where
  maximising the observable KPI actively degrades at least one latent resilience axis below
  `baseline`.
- `:guardrail_shortfall` (`guardrail_breach_detected && !baseline_erosion_detected`): the
  naive choice preserves or improves all latent axes relative to `baseline`, yet still fails
  to meet a Safe Minimum Standard threshold (e.g. due to temporal lags or an unaddressed
  co-stressor).
- `:aligned`: the naive observable-optimal choice clears all guardrails without eroding
  baseline.

The legacy boolean `coerced_resilience_detected` is retained as the umbrella divergence flag
(`divergence_class !== :aligned`). Returned by [`audit_resilience_side_effects`](@ref) and
formatted as Markdown by [`resilience_audit_table`](@ref).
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
    naive_degrades_baseline::Vector{Symbol}
    guardrail_breach_detected::Bool
    baseline_erosion_detected::Bool
    divergence_class::Symbol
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
    observable_payoff::DecisionAnalysis.PayoffTable
    belief::DecisionAnalysis.FiniteBelief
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
3. Classifies any divergence of the naive observable-optimal action (`divergence_class`) into
   `:active_erosion` (strict coerced resilience, eroding at least one latent axis below
   `baseline`), `:guardrail_shortfall` (breaching an SMS floor without eroding `baseline`),
   or `:aligned`, while retaining `coerced_resilience_detected` as the umbrella divergence
   indicator (`divergence_class !== :aligned`).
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
    da_guardrails = DecisionAnalysis.ChanceGuardrail[
        DecisionAnalysis.ChanceGuardrail(
            g.name, g.payoff, g.threshold, g.min_prob; min_expected = g.min_expected
        ) for g in gvec
    ]
    da_aud = DecisionAnalysis.guardrail_audit(
        dp_obs, da_guardrails; baseline = baseline, optimizer = optimizer
    )
    res_mmr = DecisionAnalysis.decide(dp_obs, DecisionAnalysis.MinimaxRegret())
    naive_action = da_aud.naive_action
    naive_regret_action = _require_choice(res_mmr)

    eu_obs_vec = Float64[Float64(x) for x in da_aud.expected_primary]
    expected_obs = Dict{Symbol, Float64}(
        actions[i] => eu_obs_vec[i] for i in eachindex(actions)
    )
    naive_expected_obs = Float64(da_aud.naive_value)

    cvar_agg = DecisionAnalysis.CVaR(Float64(cvar_alpha))
    expected_res_by_axis = Dict{Symbol, Dict{Symbol, Float64}}()
    guardrail_prob_by_axis = Dict{Symbol, Dict{Symbol, Float64}}()
    cvar_res_by_axis = Dict{Symbol, Dict{Symbol, Float64}}()
    naive_side_effects = Dict{Symbol, Float64}()

    dp_all = DecisionAnalysis.DecisionProblem[dp_obs]
    obj_names = Symbol[observable_name]

    for (k, g) in enumerate(gvec)
        dp_g = DecisionAnalysis.DecisionProblem(g.payoff, belief; baseline = baseline)
        push!(dp_all, dp_g)
        push!(obj_names, g.name)

        cvar_raw = DecisionAnalysis.aggregate(cvar_agg, dp_g)
        cvar_vec = Float64[Float64(x) for x in cvar_raw]

        expected_res_by_axis[g.name] = Dict{Symbol, Float64}(
            actions[i] => Float64(da_aud.expected_guardrails[k, i]) for i in eachindex(actions)
        )
        guardrail_prob_by_axis[g.name] = Dict{Symbol, Float64}(
            actions[i] => Float64(da_aud.satisfaction[k, i]) for i in eachindex(actions)
        )
        cvar_res_by_axis[g.name] = Dict{Symbol, Float64}(
            actions[i] => cvar_vec[i] for i in eachindex(actions)
        )
        naive_side_effects[g.name] = expected_res_by_axis[g.name][naive_action] -
            expected_res_by_axis[g.name][baseline]
    end

    naive_violations = copy(da_aud.naive_violates)
    naive_degrades = if hasproperty(da_aud, :naive_degrades_baseline)
        Symbol[Symbol(x) for x in da_aud.naive_degrades_baseline]
    else
        Symbol[g.name for g in gvec if naive_side_effects[g.name] < -1.0e-9]
    end
    guardrail_breach = !isempty(naive_violations)
    baseline_erosion = !isempty(naive_degrades)
    divergence_class = if baseline_erosion
        :active_erosion
    elseif guardrail_breach
        :guardrail_shortfall
    else
        :aligned
    end
    coerced = guardrail_breach || baseline_erosion
    guardrailed_feasible = da_aud.feasible
    guardrailed_policy = Dict{Symbol, Float64}()
    guardrailed_expected_obs = NaN
    shadow_cost_mixed = NaN
    if guardrailed_feasible
        for i in eachindex(actions)
            guardrailed_policy[actions[i]] = max(0.0, Float64(da_aud.mixed_policy[i]))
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

    guardrailed_pure_action = da_aud.pure_action
    shadow_cost_pure = da_aud.shadow_cost_pure === nothing ? NaN :
        max(0.0, Float64(da_aud.shadow_cost_pure))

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
            pm = DecisionAnalysis.proxy_monitor_bound(
                pc.experiment, reference_experiment, dp_primary_res; optimizer = optimizer
            )
            bd = Float64(pm.deficiency)
            dlb = Float64(pm.value_gap_bound)
            garb = Bool(pm.is_garbling)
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
        naive_degrades,
        guardrail_breach,
        baseline_erosion,
        divergence_class,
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
        gvec,
        observable_payoff,
        belief
    )
end

function _rationalize_big(x::Real, tol::Float64)::Rational{BigInt}
    xf = Float64(x)
    isfinite(xf) || throw(ArgumentError("cannot rationalise non-finite value $x"))
    return rationalize(BigInt, xf; tol = tol)
end

function _rationalize_prob_vector(
        probs::AbstractVector{<:Real}, tol::Float64
    )::Vector{Rational{BigInt}}
    n = length(probs)
    n >= 1 || throw(ArgumentError("probability vector cannot be empty"))
    # Scale to exact common denominator D = round(Int, 1 / tol) so all entries stay nonnegative
    # and sum identically to 1 // 1 without rounding drift on the final entry.
    D = BigInt(max(10, round(Int64, inv(tol))))
    raw = Float64[Float64(p) for p in probs]
    total = sum(raw)
    total > 0.0 || throw(ArgumentError("probability vector must have positive sum"))
    normed = raw ./ total
    ints = BigInt[floor(BigInt, normed[i] * Float64(D)) for i in 1:n]
    rem_mass = D - sum(ints)
    if rem_mass > 0
        fracs = Float64[normed[i] * Float64(D) - Float64(ints[i]) for i in 1:n]
        order = sortperm(fracs; rev = true)
        for k in 1:Int(rem_mass)
            ints[order[k]] += 1
        end
    end
    return Rational{BigInt}[ints[i] // D for i in 1:n]
end

"""
    export_resilience_guardrail_certificate(io::IO, observable_payoff, belief, guardrails;
                                            digits=4, optimizer=nothing)
    export_resilience_guardrail_certificate(path::AbstractString, observable_payoff, belief,
                                            guardrails; digits=4, optimizer=nothing)
    export_resilience_guardrail_certificate(io_or_path, audit::ResilienceSideEffectAudit;
                                            digits=4, optimizer=nothing)

Export a self-contained, independently checkable Lean 4.30 `"guardrail-certificate/1"`
JSON certificate for a latent-resilience Safe Minimum Standard guardrail problem.

Rationalises `observable_payoff`, `belief` (preserving exact `sum(p) == 1//1`), and every
chance-only [`ResilienceGuardrail`](@ref) payoff table, threshold, and confidence level to
exact `Rational{BigInt}` arithmetic (`tol = 10.0^(-digits)`), then delegates to
`DecisionAnalysis.export_guardrail_certificate` (defaulting to exact rational simplex via
`optimizer = nothing`) which certifies primal feasibility, dual feasibility, zero LP duality
gap, and exact mixed shadow cost before writing JSON.
"""
function export_resilience_guardrail_certificate(
        io::IO,
        observable_payoff::DecisionAnalysis.PayoffTable,
        belief::DecisionAnalysis.FiniteBelief,
        guardrails::AbstractVector{ResilienceGuardrail};
        digits::Integer = 4,
        optimizer = nothing
    )
    digits >= 1 || throw(ArgumentError("digits must be >= 1, got $digits"))
    isempty(guardrails) &&
        throw(ArgumentError("export_resilience_guardrail_certificate requires at least one guardrail"))
    tol = 10.0^(-Int(digits))
    actions = Symbol[Symbol(a) for a in DecisionAnalysis.action_labels(observable_payoff)]
    states = Symbol[Symbol(s) for s in DecisionAnalysis.state_labels(observable_payoff)]

    Q_rat = Matrix{Rational{BigInt}}(undef, size(observable_payoff.Q))
    for idx in eachindex(observable_payoff.Q)
        Q_rat[idx] = _rationalize_big(observable_payoff.Q[idx], tol)
    end
    pt_obs_rat = DecisionAnalysis.PayoffTable(actions, states, Q_rat)
    p_rat = _rationalize_prob_vector(belief.probabilities, tol)
    belief_rat = DecisionAnalysis.FiniteBelief(states, p_rat)
    dp_rat = DecisionAnalysis.DecisionProblem(pt_obs_rat, belief_rat)

    da_gs = DecisionAnalysis.ChanceGuardrail{Rational{BigInt}}[]
    for g in guardrails
        g.min_expected === nothing ||
            throw(
            ArgumentError(
                "export_resilience_guardrail_certificate supports chance-only guardrails " *
                    "(got min_expected = $(g.min_expected) on :$(g.name))"
            )
        )
        M_rat = Matrix{Rational{BigInt}}(undef, size(g.payoff.Q))
        for idx in eachindex(g.payoff.Q)
            M_rat[idx] = _rationalize_big(g.payoff.Q[idx], tol)
        end
        pt_g_rat = DecisionAnalysis.PayoffTable(actions, states, M_rat)
        thr_rat = _rationalize_big(g.threshold, tol)
        mp_rat = _rationalize_big(g.min_prob, tol)
        push!(da_gs, DecisionAnalysis.ChanceGuardrail(g.name, pt_g_rat, thr_rat, mp_rat))
    end
    return DecisionAnalysis.export_guardrail_certificate(
        io, dp_rat, da_gs; optimizer = optimizer
    )
end

function export_resilience_guardrail_certificate(
        path::AbstractString,
        observable_payoff::DecisionAnalysis.PayoffTable,
        belief::DecisionAnalysis.FiniteBelief,
        guardrails::AbstractVector{ResilienceGuardrail};
        digits::Integer = 4,
        optimizer = nothing
    )
    open(path, "w") do io
        return export_resilience_guardrail_certificate(
            io, observable_payoff, belief, guardrails;
            digits = digits, optimizer = optimizer
        )
    end
    return String(path)
end

function export_resilience_guardrail_certificate(
        io::IO,
        audit::ResilienceSideEffectAudit;
        digits::Integer = 4,
        optimizer = nothing
    )
    return export_resilience_guardrail_certificate(
        io, audit.observable_payoff, audit.belief, audit.guardrails;
        digits = digits, optimizer = optimizer
    )
end

function export_resilience_guardrail_certificate(
        path::AbstractString,
        audit::ResilienceSideEffectAudit;
        digits::Integer = 4,
        optimizer = nothing
    )
    return export_resilience_guardrail_certificate(
        path, audit.observable_payoff, audit.belief, audit.guardrails;
        digits = digits, optimizer = optimizer
    )
end

function _rationalize_payoff_table(
        pt::DecisionAnalysis.PayoffTable, tol::Float64
    )::DecisionAnalysis.PayoffTable
    actions = Symbol[Symbol(a) for a in DecisionAnalysis.action_labels(pt)]
    states = Symbol[Symbol(s) for s in DecisionAnalysis.state_labels(pt)]
    Q_rat = Matrix{Rational{BigInt}}(undef, size(pt.Q))
    for idx in eachindex(pt.Q)
        Q_rat[idx] = _rationalize_big(pt.Q[idx], tol)
    end
    return DecisionAnalysis.PayoffTable(actions, states, Q_rat)
end

function _rationalize_experiment(
        exp::DecisionAnalysis.Experiment, tol::Float64
    )::DecisionAnalysis.Experiment
    nz, ns = size(exp.likelihood)
    L_rat = Matrix{Rational{BigInt}}(undef, nz, ns)
    for s in 1:ns
        col_raw = Float64[Float64(exp.likelihood[z, s]) for z in 1:nz]
        col = _rationalize_prob_vector(col_raw, tol)
        for z in 1:nz
            L_rat[z, s] = col[z]
        end
    end
    st = exp.states
    states_arg = st === nothing ? nothing : Symbol[Symbol(s) for s in st]
    return DecisionAnalysis.Experiment(
        L_rat;
        signals = Symbol[Symbol(z) for z in exp.signals],
        states = states_arg,
        cost = _rationalize_big(exp.cost, tol)
    )
end

"""
    export_case_voi_certificate(io_or_path, problem::DecisionAnalysis.DecisionProblem;
                                partition=nothing, experiment=nothing,
                                joint_experiments=nothing, digits=4)

Export a self-contained, independently checkable Lean 4.30 `"voi-certificate/1"` JSON
certificate for a finite decision problem, optionally certifying partial information
(`partition` / `evppi`), single-study `evsi`/`enbs` (`experiment`), and conjunctive
two-study superadditivity (`joint_experiments`).

Rationalises floating-point payoffs, prior probabilities (preserving exact `sum == 1//1`),
and experiment likelihood columns (preserving exact column-stochasticity `== 1//1`) to
`Rational{BigInt}` before delegating to `DecisionAnalysis.export_voi_certificate`.
"""
function export_case_voi_certificate(
        io::IO,
        problem::DecisionAnalysis.DecisionProblem;
        partition::Union{Nothing, AbstractVector} = nothing,
        experiment::Union{Nothing, DecisionAnalysis.Experiment} = nothing,
        joint_experiments::Union{
            Nothing,
            Tuple{DecisionAnalysis.Experiment, DecisionAnalysis.Experiment},
            AbstractVector{<:DecisionAnalysis.Experiment},
        } = nothing,
        digits::Integer = 4
    )
    digits >= 1 || throw(ArgumentError("digits must be >= 1, got $digits"))
    tol = 10.0^(-Int(digits))
    pt_rat = _rationalize_payoff_table(problem.payoff, tol)
    states = DecisionAnalysis.state_labels(pt_rat)
    p_rat = _rationalize_prob_vector(DecisionAnalysis.probabilities(problem.belief), tol)
    dp_rat = DecisionAnalysis.DecisionProblem(
        pt_rat, DecisionAnalysis.FiniteBelief(states, p_rat);
        baseline = problem.baseline
    )
    exp_rat = experiment === nothing ? nothing : _rationalize_experiment(experiment, tol)
    joint_rat = if joint_experiments === nothing
        nothing
    else
        e1, e2 = joint_experiments isa Tuple ? joint_experiments :
            (joint_experiments[1], joint_experiments[2])
        (_rationalize_experiment(e1, tol), _rationalize_experiment(e2, tol))
    end
    return DecisionAnalysis.export_voi_certificate(
        io, dp_rat;
        partition = partition,
        experiment = exp_rat,
        joint_experiments = joint_rat
    )
end

function export_case_voi_certificate(
        path::AbstractString,
        problem::DecisionAnalysis.DecisionProblem;
        kwargs...
    )
    open(path, "w") do io
        return export_case_voi_certificate(io, problem; kwargs...)
    end
    return String(path)
end

"""
    export_case_robust_voi_certificate(io_or_path, problem::DecisionAnalysis.DecisionProblem;
                                       digits=4, optimizer=nothing)

Export a self-contained, independently checkable Lean 4.30 `"robust-voi-certificate/1"` JSON
certificate for a credal `DecisionProblem`, certifying both the exact lower and primal-dual
upper endpoints of the EVPI envelope across `conv(P)`.

Rationalises floating-point payoffs and every generating prior in `problem.belief` (preserving
exact `sum == 1//1` per generator) to `Rational{BigInt}` before delegating to
`DecisionAnalysis.export_robust_voi_certificate`.
"""
function export_case_robust_voi_certificate(
        io::IO,
        problem::DecisionAnalysis.DecisionProblem;
        digits::Integer = 4,
        optimizer = nothing
    )
    digits >= 1 || throw(ArgumentError("digits must be >= 1, got $digits"))
    tol = 10.0^(-Int(digits))
    pt_rat = _rationalize_payoff_table(problem.payoff, tol)
    states = DecisionAnalysis.state_labels(pt_rat)
    bel_rat = if problem.belief isa DecisionAnalysis.CredalSet
        pts = Vector{Rational{BigInt}}[
            _rationalize_prob_vector(q, tol) for q in problem.belief.points
        ]
        DecisionAnalysis.CredalSet(states, pts)
    else
        p_rat = _rationalize_prob_vector(DecisionAnalysis.probabilities(problem.belief), tol)
        DecisionAnalysis.FiniteBelief(states, p_rat)
    end
    dp_rat = DecisionAnalysis.DecisionProblem(pt_rat, bel_rat; baseline = problem.baseline)
    return DecisionAnalysis.export_robust_voi_certificate(io, dp_rat; optimizer = optimizer)
end

function export_case_robust_voi_certificate(
        path::AbstractString,
        problem::DecisionAnalysis.DecisionProblem;
        kwargs...
    )
    open(path, "w") do io
        return export_case_robust_voi_certificate(io, problem; kwargs...)
    end
    return String(path)
end

function _exact_or_rationalize_payoff(
        pt::DecisionAnalysis.PayoffTable, tol::Float64
    )::DecisionAnalysis.PayoffTable{Rational{BigInt}}
    actions = Symbol[Symbol(a) for a in DecisionAnalysis.action_labels(pt)]
    states = Symbol[Symbol(s) for s in DecisionAnalysis.state_labels(pt)]
    Q_rat = Matrix{Rational{BigInt}}(undef, size(pt.Q))
    if eltype(pt.Q) <: Union{Integer, Rational}
        for idx in eachindex(pt.Q)
            Q_rat[idx] = Rational{BigInt}(pt.Q[idx])
        end
    else
        for idx in eachindex(pt.Q)
            Q_rat[idx] = _rationalize_big(pt.Q[idx], tol)
        end
    end
    return DecisionAnalysis.PayoffTable(actions, states, Q_rat)
end

function _exact_or_rationalize_probs(
        probs::AbstractVector{<:Real}, tol::Float64
    )::Vector{Rational{BigInt}}
    if eltype(probs) <: Union{Integer, Rational}
        return Rational{BigInt}[Rational{BigInt}(p) for p in probs]
    end
    return _rationalize_prob_vector(probs, tol)
end

"""
    export_case_conception_certificate(io_or_path, cs::DecisionAnalysis.ConceptionSet,
                                       belief; mode=:auto, digits=4)

Export a self-contained, independently checkable Lean 4.30 `"conception-robustness/1"` JSON
certificate for a `DecisionAnalysis.ConceptionSet` under single-prior `belief`,
certifying either convex-hull optimality of a unanimous action (`mode = :unanimous`) or
exact pairwise separating contested-state witnesses bounding `post_info_consensus_prob < 1`
and `residual_normative_conflict > 0` (`mode = :contested_post_info`).

Preserves exact `Integer`/`Rational` entries verbatim and rationalises floating-point
payoffs and prior probabilities (preserving exact `sum == 1//1`) to `Rational{BigInt}`
before delegating to `DecisionAnalysis.export_conception_robustness_certificate`.
"""
function export_case_conception_certificate(
        io::IO,
        cs::DecisionAnalysis.ConceptionSet,
        belief::Union{DecisionAnalysis.AbstractBelief, AbstractVector{<:Real}};
        mode::Symbol = :auto,
        digits::Integer = 4
    )
    digits >= 1 || throw(ArgumentError("digits must be >= 1, got $digits"))
    tol = 10.0^(-Int(digits))
    pts_rat = DecisionAnalysis.PayoffTable{Rational{BigInt}}[
        _exact_or_rationalize_payoff(pt, tol) for pt in cs.payoffs
    ]
    cs_rat = DecisionAnalysis.ConceptionSet(
        cs.names, pts_rat; layers = cs.layers, metadata = cs.metadata
    )
    raw_probs = belief isa AbstractVector ? belief : DecisionAnalysis.probabilities(belief)
    p_rat = _exact_or_rationalize_probs(raw_probs, tol)
    bel_rat = DecisionAnalysis.FiniteBelief(cs.states, p_rat)
    return DecisionAnalysis.export_conception_robustness_certificate(
        io, cs_rat, bel_rat; mode = mode
    )
end

function export_case_conception_certificate(
        path::AbstractString,
        cs::DecisionAnalysis.ConceptionSet,
        belief::Union{DecisionAnalysis.AbstractBelief, AbstractVector{<:Real}};
        kwargs...
    )
    open(path, "w") do io
        return export_case_conception_certificate(io, cs, belief; kwargs...)
    end
    return String(path)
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
function DecisionAnalysis.shadow_cost_curve(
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

function _audit_guardrailed_evpi(
        audit::ResilienceSideEffectAudit;
        optimizer = HiGHS.Optimizer
    )::Float64
    dp_obs = DecisionAnalysis.DecisionProblem(
        audit.observable_payoff, audit.belief; baseline = audit.baseline_action
    )
    da_guardrails = DecisionAnalysis.ChanceGuardrail[
        DecisionAnalysis.ChanceGuardrail(
            g.name, g.payoff, g.threshold, g.min_prob;
            min_expected = g.min_expected
        ) for g in audit.guardrails
    ]
    return Float64(DecisionAnalysis.guardrailed_evpi(dp_obs, da_guardrails; optimizer))
end
