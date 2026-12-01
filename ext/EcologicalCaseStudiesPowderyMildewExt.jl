module EcologicalCaseStudiesPowderyMildewExt

using EcologicalCaseStudies
using EcologicalCaseStudies: CaseStudyResult
using PowderyMildew
using EcologicalInterfaces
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
    couple_powdery_mildew_simulator(scenario=nothing; kwargs...) -> NamedTuple

Couple the live seasonal leaf-level *Erysiphe alphitoides* ODE epidemic simulator from
`PowderyMildew.jl` into Case Study 10 (`:oak_woodlands`).

Builds a two-flush UK *Quercus robur* foliage model with temperature-dependent conidial
transmission ([`PowderyMildew.beta_response`](@ref)), degree-day latent progression
([`PowderyMildew.degree_day_rate`](@ref)), primary chasmothecial ascospore release
([`PowderyMildew.ReleaseHazard`](@ref)), and multi-season overwintering carryover.
Compares:
1. Unmanaged oak seedling cohort ([`PowderyMildew.MildewProblem`](@ref)).
2. Targeted flush fungicide protection ([`PowderyMildew.SprayAction`](@ref) lifted via
   `EcologicalInterfaces.apply_action` to [`PowderyMildew.ManagedMildewProblem`](@ref)).
3. Early-flushing phenological escape provenance (shifting spring budburst earlier).
"""
function EcologicalCaseStudies.couple_powdery_mildew_simulator(scenario=nothing;
                                                               n_seasons::Integer=3,
                                                               mean_summer_temp::Union{Nothing,
                                                                                       Real}=nothing,
                                                               initial_inoculum::Real=0.06,
                                                               spray_efficacy::Real=0.78,
                                                               spray_decay_days::Real=16.0,
                                                               early_flush_shift_days::Real=22.0)
    t_mean = mean_summer_temp === nothing ?
             Float64(_extract_opt(scenario, :summer_temp_c, 18.5)) :
             Float64(mean_summer_temp)
    t_mean = clamp(t_mean, 12.0, 26.0)

    params = PowderyMildew.MildewParameters(;
                                            b_c=0.34,
                                            b_a=2.20,
                                            b_ext=0.001,
                                            tau_s=14.0,
                                            K=3,
                                            epsilon=0.05,
                                            latent=6.0,
                                            L=2,
                                            gamma_I=0.045,
                                            c_w=1.10,
                                            shed=0.003,
                                            shed_severity=0.015,
                                            shed_power=1.5,
                                            cohorts=2,
                                            cohort_shedding=[0.25, 1.0],
                                            cover0=0.22,
                                            cover_rate=0.055)

    # Smooth seasonal UK growing-season temperature profile (days 90..270)
    temp_fn(t) = t_mean - 4.2 * cos(2.0 * pi * (t - 200.0) / 365.0)
    weather_fn(t) = PowderyMildew.beta_response(temp_fn(t); Tmin=5.0, Topt=21.5, Tmax=30.0)
    dev_fn(t) = PowderyMildew.degree_day_rate(temp_fn(t); base=5.0, reference=20.0)
    # Peak ascospore release in late spring (day 145) per Marcais et al. / Dantec et al.
    release = PowderyMildew.ReleaseHazard(; rate=0.16, optimum=145.0, curvature=-0.0025)
    gate_fn(t) = (210.0 <= t <= 265.0) ? 1.0 / 55.0 : 0.0

    # Standard provenance: spring flush overlaps ascospore peak (day 132) + Lammas flush (190)
    prod_std = (PowderyMildew.FlushProduction([132.0], [6.0], [0.65]),
                PowderyMildew.FlushProduction([190.0], [9.0], [0.35]))
    # Early-flushing provenance: leaves mature into ontogenic resistance before ascospore peak
    shift = clamp(Float64(early_flush_shift_days), 8.0, 28.0)
    prod_early = (PowderyMildew.FlushProduction([132.0 - shift], [6.0], [0.65]),
                  PowderyMildew.FlushProduction([190.0 - 0.5 * shift], [9.0], [0.35]))

    ns = max(1, Int(n_seasons))
    forcings_std = [PowderyMildew.SeasonForcing(;
                                                tspan=(90.0, 270.0),
                                                leaves0=0.02,
                                                production=prod_std,
                                                release=release,
                                                weather=weather_fn,
                                                development=dev_fn,
                                                gate=gate_fn) for _ in 1:ns]
    forcings_early = [PowderyMildew.SeasonForcing(;
                                                  tspan=(90.0, 270.0),
                                                  leaves0=0.02,
                                                  production=prod_early,
                                                  release=release,
                                                  weather=weather_fn,
                                                  development=dev_fn,
                                                  gate=gate_fn) for _ in 1:ns]

    c0 = max(1e-4, Float64(initial_inoculum))
    prob_base = PowderyMildew.MildewProblem(params, forcings_std, c0)
    prob_early = PowderyMildew.MildewProblem(params, forcings_early, c0)

    spray = PowderyMildew.SprayAction([135.0, 192.0];
                                      efficacy=clamp(Float64(spray_efficacy), 0.0, 0.99),
                                      decay=max(1.0, Float64(spray_decay_days)),
                                      name=:targeted_flush_spray,
                                      cost_per_spray=12.0,
                                      fixed_cost=4.0)
    managed_prob = EcologicalInterfaces.apply_action(prob_base, spray)

    sol_base = PowderyMildew.solve(prob_base)
    sol_managed = PowderyMildew.solve(managed_prob.prob)
    sol_early = PowderyMildew.solve(prob_early)

    sample_days = collect(100.0:5.0:265.0)
    peak_inc_base = maximum(PowderyMildew.visible_incidence(sol_base, ns, d)
                            for d in sample_days)
    peak_inc_managed = maximum(PowderyMildew.visible_incidence(sol_managed, ns, d)
                               for d in sample_days)
    peak_inc_early = maximum(PowderyMildew.visible_incidence(sol_early, ns, d)
                             for d in sample_days)

    peak_area_base = maximum(PowderyMildew.infected_area(sol_base, ns, d)
                             for d in sample_days)
    peak_area_managed = maximum(PowderyMildew.infected_area(sol_managed, ns, d)
                                for d in sample_days)
    peak_area_early = maximum(PowderyMildew.infected_area(sol_early, ns, d)
                              for d in sample_days)

    end_leaf_base = PowderyMildew.leaf_area(sol_base, ns, 265.0)
    end_leaf_managed = PowderyMildew.leaf_area(sol_managed, ns, 265.0)

    return (;
            n_seasons=ns,
            peak_incidence_baseline=peak_inc_base,
            peak_incidence_managed=peak_inc_managed,
            peak_incidence_early_flush=peak_inc_early,
            peak_infected_area_baseline=peak_area_base,
            peak_infected_area_managed=peak_area_managed,
            peak_infected_area_early_flush=peak_area_early,
            severity_reduction_spray=peak_area_base > 0 ?
                                     (peak_area_base - peak_area_managed) / peak_area_base :
                                     0.0,
            end_leaf_area_baseline=end_leaf_base,
            end_leaf_area_managed=end_leaf_managed,
            winter_inoculum_baseline=PowderyMildew.winter_inoculum(sol_base),
            winter_inoculum_managed=PowderyMildew.winter_inoculum(sol_managed),
            spray_cost=managed_prob.spray_cost,
            n_sprays=managed_prob.n_sprays,
            managed_problem=managed_prob,
            baseline_solution=sol_base,
            managed_solution=sol_managed,
            early_flush_solution=sol_early)
end

end # module EcologicalCaseStudiesPowderyMildewExt
