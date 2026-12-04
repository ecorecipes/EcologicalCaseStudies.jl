module EcologicalCaseStudiesSensitivityExt

using DecisionAnalysis: DecisionAnalysis
using EcologicalCaseStudies: EcologicalCaseStudies, CaseStudyResult,
    run_aquaadapt_charr, run_futuremoss_peatlands
using EcologicalSensitivity: EcologicalSensitivity
using Random: Xoshiro

function _audit_from_mc2d(
        case_id::Symbol,
        em;
        rank_by::Symbol = :abs_spearman,
        shapley_method::Symbol = :knn,
        seed::Integer = 2026
    )
    sb = em.sample_belief
    if case_id === :futuremoss_peatlands
        u_samples = (;
            h2_drought = sb.draws.h2_drought,
            plug_survival = sb.draws.plug_survival,
            crossing_feas = sb.draws.crossing_feas,
        )
        y_focal = sb.draws.u_wild_plugs
        focal_output = :u_wild_plugs
        v_inputs = Symbol[:summer_drought, :wtd_drawdown]
        u_inputs = Symbol[:h2_drought, :plug_survival, :crossing_feas]
    elseif case_id === :aquaadapt_charr
        u_samples = (;
            h2_wild = sb.draws.h2_wild,
            f2_outbreeding = sb.draws.f2_outbreeding,
            surrogate_fry_survival = sb.draws.surrogate_fry_survival,
        )
        y_focal = sb.draws.u_single_loch
        focal_output = :u_single_loch
        v_inputs = Symbol[:summer_warm, :hypoxia]
        u_inputs = Symbol[:h2_wild, :f2_outbreeding, :surrogate_fry_survival]
    else
        throw(
            ArgumentError(
                "case_sensitivity_vs_voi_audit supports :futuremoss_peatlands and :aquaadapt_charr (cases with mc2d stages); got :$case_id"
            )
        )
    end

    comparison = EcologicalSensitivity.compare_sensitivity_vs_voi(
        em.dp_sub,
        u_samples,
        y_focal;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = rank_by,
        shapley_method = shapley_method,
        rng = Xoshiro(UInt64(seed))
    )
    mc2d_sens = EcologicalSensitivity.mc2d_sensitivity(
        em.mc_model,
        focal_output;
        v_inputs = v_inputs,
        u_inputs = u_inputs,
        method = :prcc,
        rng = Xoshiro(UInt64(seed) + 1)
    )

    return (;
        case_id,
        focal_output,
        comparison,
        mc2d_sensitivity = mc2d_sens,
        evpi = comparison.evpi,
        has_priority_inversion = comparison.has_priority_inversion,
        n_inversions = length(comparison.priority_inversions),
        kendall_tau = comparison.kendall_tau,
        v_variance_share = mc2d_sens.v_variance_share,
        u_variance_share = mc2d_sens.u_variance_share,
    )
end

function EcologicalCaseStudies.case_sensitivity_vs_voi_audit(
        result::CaseStudyResult;
        rank_by::Symbol = :abs_spearman,
        shapley_method::Symbol = :knn,
        seed::Integer = 2026
    )
    hasproperty(result.stages, :elicitation_mc2d) ||
        throw(
        ArgumentError(
            "case study :$(result.spec.id) does not expose stages.elicitation_mc2d; pass :futuremoss_peatlands or :aquaadapt_charr"
        )
    )
    return _audit_from_mc2d(
        result.spec.id,
        result.stages.elicitation_mc2d;
        rank_by = rank_by,
        shapley_method = shapley_method,
        seed = seed
    )
end

function EcologicalCaseStudies.case_sensitivity_vs_voi_audit(
        case_id::Symbol = :futuremoss_peatlands;
        seed::Integer = 2026,
        rank_by::Symbol = :abs_spearman,
        shapley_method::Symbol = :knn
    )
    res = if case_id === :futuremoss_peatlands
        run_futuremoss_peatlands(; seed = seed)
    elseif case_id === :aquaadapt_charr
        run_aquaadapt_charr(; seed = seed, n_pva_reps = 40, n_rescue_reps = 40)
    else
        throw(
            ArgumentError(
                "case_sensitivity_vs_voi_audit supports :futuremoss_peatlands and :aquaadapt_charr; got :$case_id"
            )
        )
    end
    return EcologicalCaseStudies.case_sensitivity_vs_voi_audit(
        res;
        rank_by = rank_by,
        shapley_method = shapley_method,
        seed = seed
    )
end

end # module EcologicalCaseStudiesSensitivityExt
