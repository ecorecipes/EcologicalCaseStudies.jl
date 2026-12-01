module EcologicalCaseStudiesChytridiomycosisExt

using EcologicalCaseStudies
using EcologicalCaseStudies: CaseStudyResult
using Chytridiomycosis
using Statistics

function _extract_opt(src, key::Symbol, default)
    src === nothing && return default
    if src isa CaseStudyResult
        if hasproperty(src.stages, :scenario)
            v = _extract_opt(src.stages.scenario, key, nothing)
            v !== nothing && return v
        end
        return get(src.metrics, key, default)
    elseif src isa AbstractDict
        return get(src, key, default)
    elseif hasproperty(src, key)
        return getproperty(src, key)
    end
    return default
end

"""
    couple_chytrid_simulator(scenario=nothing; kwargs...) -> NamedTuple

Couple live amphibian chytridiomycosis (*Batrachochytrium salamandrivorans*, *Bsal*) and
skin-probiotic microbiome bioaugmentation dynamics from `Chytridiomycosis.jl` into Case
Study 02 (`:wildlife_disease_shield`).

Uses verified [`Chytridiomycosis.SchmidtParameters`](@ref)`(:schmidt2017)` and
[`Chytridiomycosis.BsalLarvalStage`](@ref)`(:wang2021)` coupled with
[`Chytridiomycosis.MicrobiomeTreatment`](@ref) to compute exact pathogen and microbiome
reproduction numbers (`basic_reproduction_number`, `larval_reproduction_number`,
`microbiome_reproduction_number`, `effective_reproduction_number`, `critical_coverage`)
and solve live [`Chytridiomycosis.BsalLarvalProblem`](@ref) and
[`Chytridiomycosis.ProbioticLarvalProblem`](@ref) ODE trajectories.
"""
function EcologicalCaseStudies.couple_chytrid_simulator(scenario=nothing;
                                                        efficacy::Union{Nothing,Real}=nothing,
                                                        tolerance::Real=0.60,
                                                        shedding_reduction::Real=0.65,
                                                        coverage::Real=0.75,
                                                        half_life_yr::Real=1.2,
                                                        direct_transmission::Real=1.35,
                                                        environmental_transmission::Real=0.55,
                                                        retention::Real=0.50,
                                                        maternal::Real=0.25,
                                                        horizon_years::Real=10.0)
    eff = efficacy === nothing ?
          Float64(_extract_opt(scenario, :probiotic_efficacy,
                               _extract_opt(scenario, :efficacy, 0.72))) : Float64(efficacy)
    eff = clamp(eff, 0.05, 0.98)
    cov = clamp(Float64(coverage), 0.05, 1.0)
    tol = clamp(Float64(tolerance), 0.0, 0.98)
    shed = clamp(Float64(shedding_reduction), 0.0, 0.98)

    p = Chytridiomycosis.SchmidtParameters(:schmidt2017)
    larval = Chytridiomycosis.BsalLarvalStage(:wang2021;
                                              adult_to_larva=0.05,
                                              larva_to_larva=0.02,
                                              larva_to_adult=0.01)
    tr = Chytridiomycosis.MicrobiomeTreatment(;
                                              efficacy=eff,
                                              tolerance=tol,
                                              shedding_reduction=shed,
                                              half_life=max(0.05, Float64(half_life_yr)),
                                              direct=max(0.0, Float64(direct_transmission)),
                                              environmental=max(0.0,
                                                                Float64(environmental_transmission)),
                                              reservoir_half_life=0.40)

    r0_adult = Float64(Chytridiomycosis.basic_reproduction_number(p))
    r0_stage = Float64(Chytridiomycosis.basic_reproduction_number(p, larval))
    r0_larval = Float64(Chytridiomycosis.larval_reproduction_number(p, larval))
    r0_microbiome = Float64(Chytridiomycosis.microbiome_reproduction_number(tr;
                                                                            turnover=p.d))
    eq_cov = Float64(Chytridiomycosis.equilibrium_coverage(tr; turnover=p.d))
    r_eff_treated = Float64(Chytridiomycosis.effective_reproduction_number(p, tr, cov))
    crit_cov = Float64(Chytridiomycosis.critical_coverage(p, tr))

    tspan = (0.0, max(2.0, Float64(horizon_years)))
    prob_untreated = Chytridiomycosis.BsalLarvalProblem(p, larval; I0=0.02, tspan=tspan)
    sol_untreated = Chytridiomycosis.solve(prob_untreated)

    treat_times = collect(0.0:1.0:min(3.0, tspan[2] - 0.5))
    prob_adults = Chytridiomycosis.ProbioticLarvalProblem(p, larval, tr;
                                                          treat=:adults,
                                                          coverage=cov,
                                                          treat_times=treat_times,
                                                          retention=clamp(Float64(retention),
                                                                          0.0, 1.0),
                                                          maternal=clamp(Float64(maternal),
                                                                         0.0, 1.0),
                                                          I0=0.02,
                                                          tspan=tspan)
    sol_adults = Chytridiomycosis.solve(prob_adults)

    prob_both = Chytridiomycosis.ProbioticLarvalProblem(p, larval, tr;
                                                        treat=:both,
                                                        coverage=cov,
                                                        treat_times=treat_times,
                                                        retention=clamp(Float64(retention),
                                                                        0.0, 1.0),
                                                        maternal=clamp(Float64(maternal),
                                                                       0.0, 1.0),
                                                        I0=0.02,
                                                        tspan=tspan)
    sol_both = Chytridiomycosis.solve(prob_both)

    eff_adults = Float64(Chytridiomycosis.treatment_efficacy(sol_adults.min_adults,
                                                             sol_untreated.min_adults, 1.0))
    eff_both = Float64(Chytridiomycosis.treatment_efficacy(sol_both.min_adults,
                                                           sol_untreated.min_adults, 1.0))

    return (;
            schmidt_parameters=p,
            larval_stage=larval,
            treatment=tr,
            bsal_r0_adult=r0_adult,
            bsal_r0_staged=r0_stage,
            bsal_r0_larval=r0_larval,
            microbiome_r0=r0_microbiome,
            microbiome_equilibrium_coverage=eq_cov,
            effective_r0_treated=r_eff_treated,
            critical_probiotic_coverage=crit_cov,
            untreated_min_adults=sol_untreated.min_adults,
            untreated_final_adults=sol_untreated.final_adults,
            adults_treated_min_adults=sol_adults.min_adults,
            adults_treated_final_adults=sol_adults.final_adults,
            both_treated_min_adults=sol_both.min_adults,
            both_treated_final_adults=sol_both.final_adults,
            both_treated_final_coverage=sol_both.final_treated,
            averted_decline_adults=eff_adults,
            averted_decline_both=eff_both,
            untreated_solution=sol_untreated,
            adults_treated_solution=sol_adults,
            both_treated_solution=sol_both)
end

end # module EcologicalCaseStudiesChytridiomycosisExt
