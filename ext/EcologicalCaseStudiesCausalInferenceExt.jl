module EcologicalCaseStudiesCausalInferenceExt

using DecisionAnalysis: DecisionAnalysis, DecisionProblem, Experiment, FiniteBelief,
    PayoffTable
using EcologicalCaseStudies: EcologicalCaseStudies, CaseStudyResult, case_study_spec,
    run_portfolio_governance
using EcologicalCausalInference: EcologicalCausalInference
using HiGHS: HiGHS

function _case14_trial_problem()
    trial_actions = Symbol[:deploy_full_scale, :deploy_with_mitigation, :reject_intervention]
    trial_states = Symbol[:effective, :marginal, :harmful]
    Q_trial = Float64[
        80.0 15.0 -95.0;
        62.0 34.0 -22.0;
        0.0 5.0 10.0
    ]
    trial_prior = Float64[0.42, 0.33, 0.25]
    dp = DecisionProblem(
        PayoffTable(trial_actions, trial_states, Q_trial),
        FiniteBelief(trial_states, trial_prior);
        baseline = :reject_intervention
    )
    state_effects = Float64[0.7, 0.15, -0.6]
    costs = Dict{Symbol, Float64}(
        :ci => 1.8,
        :baci => 3.5,
        :synthetic_control => 3.2,
        :rct => 4.2,
        :mbaci => 4.5,
    )
    return dp, state_effects, costs
end

function EcologicalCaseStudies.case_causal_trial_audit(
        case_id::Symbol = :portfolio_governance;
        designs::AbstractVector{Symbol} = Symbol[:ci, :baci, :synthetic_control, :rct],
        reference::Symbol = :rct,
        sigma_noise::Real = 0.55,
        n_sites::Int = 10,
        n_pre::Int = 4,
        n_post::Int = 4,
        confounding_bias::Real = 0.4,
        confounding_sd::Real = 0.85,
        bins::Int = 25,
        optimizer = HiGHS.Optimizer
    )
    case_study_spec(case_id) # validates case_id
    dp, state_effects, costs = _case14_trial_problem()
    states = DecisionAnalysis.state_labels(dp)

    experiments = Dict{Symbol, Experiment}()
    for d in designs
        experiments[d] = EcologicalCausalInference.causal_design_experiment(
            d, state_effects;
            states = states,
            sigma_noise = sigma_noise,
            n_sites = n_sites,
            n_pre = n_pre,
            n_post = n_post,
            confounding_bias = confounding_bias,
            confounding_sd = confounding_sd,
            bins = bins,
            cost = get(costs, d, 0.0)
        )
    end

    voi_table = EcologicalCausalInference.compare_causal_designs_voi(
        dp, designs, state_effects;
        costs = costs,
        reference = reference,
        sigma_noise = sigma_noise,
        n_sites = n_sites,
        n_pre = n_pre,
        n_post = n_post,
        confounding_bias = confounding_bias,
        confounding_sd = confounding_sd,
        bins = bins,
        optimizer = optimizer
    )

    by_design = Dict(r.design => r for r in voi_table.rows)
    best_enbs_row = voi_table.rows[argmax([r.enbs for r in voi_table.rows])]

    return (;
        case_id,
        decision_problem = dp,
        state_effects,
        reference,
        experiments,
        voi_table,
        by_design,
        evpi = voi_table.evpi,
        best_enbs_design = best_enbs_row.design,
        best_enbs = best_enbs_row.enbs,
    )
end

function EcologicalCaseStudies.case_causal_trial_audit(result::CaseStudyResult; kwargs...)
    return EcologicalCaseStudies.case_causal_trial_audit(result.spec.id; kwargs...)
end

end # module EcologicalCaseStudiesCausalInferenceExt
