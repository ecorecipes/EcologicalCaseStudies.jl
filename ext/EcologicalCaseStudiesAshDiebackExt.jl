module EcologicalCaseStudiesAshDiebackExt

using EcologicalCaseStudies
using EcologicalCaseStudies: CaseStudyResult
using AshDieback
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

function _build_stand_peoc_data(; nx_main::Int=6, ny_main::Int=6,
                                start_year::Int=2016, end_year::Int=2025,
                                mean_ash_density::Float64=12.0,
                                june_rainfall_mm::Float64=65.0,
                                summer_hot_days::Float64=6.0)
    grid = AshDieback.QuadratGrid(; quadrat_length=16.0, nx_mainland=nx_main,
                                  ny_mainland=ny_main, border=(1, 1, 1, 1))
    nx, ny = size(grid)
    clim_years = start_year:end_year
    nyr = length(clim_years)

    rainfall = fill(june_rainfall_mm, nx, ny, nyr)
    temperature = fill(summer_hot_days, nx, ny, nyr)
    ash_density = zeros(Float64, nx, ny)
    psi1 = zeros(Float64, nx, ny)
    psi2 = zeros(Float64, nx, ny)

    for j in 2:(ny - 1), i in 2:(nx - 1)
        ash_density[i, j] = mean_ash_density *
                            (0.85 + 0.30 * ((i - 1) / max(1, nx_main)))
        # Inoculum wavefront entering from east/south-east corner
        if i >= nx - 2 && j >= ny - 2
            psi1[i, j] = 0.08
            psi2[i, j] = 0.22
        elseif i >= nx - 3 && j >= ny - 3
            psi1[i, j] = 0.02
            psi2[i, j] = 0.08
        end
    end

    obs = AshDieback.YearObservations[]
    for yr in (start_year + 1):end_year
        push!(obs,
              AshDieback.YearObservations(yr, [nx - 2], [ny - 2], [0.25], [1], [nx - 2],
                                          [ny - 2], [0.25]))
    end
    return AshDieback.PEOCData(grid, clim_years, rainfall, temperature, :T28, ash_density,
                               (psi1, psi2), obs)
end

"""
    couple_ash_dieback_simulator(scenario=nothing; kwargs...) -> NamedTuple

Couple the live stand-scale *Hymenoscyphus fraxineus* epidemic and host-dynamics simulator
from `AshDieback.jl` (CeCILL v2.1) into Case Study 05 (`:ash_dieback`).

Constructs an [`AshDieback.AshDiebackParameters`](@ref), [`AshDieback.AshDiebackProblem`](@ref),
two-class plus vaccinated [`AshDieback.HostDynamics`](@ref), unmanaged
[`AshDieback.HostProblem`](@ref), and costed [`AshDieback.ManagedHostProblem`](@ref)
(combining foliar priming/vaccination, tolerant stock planting, and litter reduction via
`EcologicalInterfaces.apply_action`), returning live host-survival trajectories, symptom
shares, canopy preserved, and `AshDieback.HostSolution` objects.
"""
function EcologicalCaseStudies.couple_ash_dieback_simulator(scenario=nothing;
                                                            tolerant_share::Union{Nothing,
                                                                                  Real}=nothing,
                                                            susceptible_mortality::Union{Nothing,
                                                                                         Real}=nothing,
                                                            tolerant_mortality::Union{Nothing,
                                                                                      Real}=nothing,
                                                            vaccine_efficacy::Real=0.65,
                                                            plant_rate::Real=0.06,
                                                            litter_reduction::Real=0.35,
                                                            horizon_years::Integer=10,
                                                            use_peoc_data::Bool=false)
    tol_sh = tolerant_share === nothing ?
             Float64(_extract_opt(scenario, :tolerant_fraction, 0.05)) :
             Float64(tolerant_share)
    tol_sh = clamp(tol_sh, 0.01, 0.50)
    mort_s = susceptible_mortality === nothing ?
             Float64(_extract_opt(scenario, :annual_mortality_rate, 0.14)) :
             Float64(susceptible_mortality)
    mort_s = clamp(mort_s, 0.02, 0.60)
    mort_t = tolerant_mortality === nothing ? 0.20 * mort_s : Float64(tolerant_mortality)
    mort_t = clamp(mort_t, 0.005, mort_s)

    start_yr = 2016
    end_yr = start_yr + max(4, Int(horizon_years)) - 1

    data = if use_peoc_data
        AshDieback.load_peoc_data()
    else
        _build_stand_peoc_data(; start_year=start_yr, end_year=end_yr)
    end
    init_yr = use_peoc_data ? 2007 : start_yr
    fin_yr = use_peoc_data ? 2019 : end_yr

    # Mechanistic PEOC-scale parameters calibrated for rapid stand-scale epidemic progression
    params = AshDieback.AshDiebackParameters(;
                                             r_symp=1000.0,
                                             r_allee=5.0,
                                             beta_0=1.25,
                                             beta_1=0.004,
                                             D=1.8,
                                             S_sat=1400.0,
                                             gamma=35.0,
                                             C_pers=0.72,
                                             C_init=0.95,
                                             kappa=1.0)
    settings = AshDieback.ModelSettings(; initialization_year=init_yr, final_year=fin_yr,
                                        cap_symptom_probability=true)
    base_prob = AshDieback.AshDiebackProblem(data, params; settings)

    c_susc = AshDieback.HostClass(:susceptible; share=1.0 - tol_sh, susceptibility=1.0,
                                  mortality=mort_s, inoculum=1.0)
    c_tol = AshDieback.HostClass(:tolerant; share=tol_sh, susceptibility=0.35,
                                 mortality=mort_t, inoculum=0.30)
    c_primed = AshDieback.vaccinated_class(c_susc;
                                           efficacy=clamp(Float64(vaccine_efficacy), 0.0,
                                                          0.99),
                                           mortality=0.45 * mort_s,
                                           inoculum=0.50,
                                           name=:primed_susceptible)
    host = AshDieback.HostDynamics([c_susc, c_tol, c_primed];
                                   background_mortality=0.015,
                                   juvenile_years=6.0,
                                   juvenile_mortality_factor=1.4,
                                   regeneration_rate=0.04,
                                   heritability=0.42)

    hp_unmanaged = AshDieback.HostProblem(base_prob, host)
    sol_base = AshDieback.solve(hp_unmanaged)

    # Managed stand problem combining foliar priming/vaccination, tolerant planting & litter sanitation
    iv_years = (init_yr + 1):fin_yr
    cells = AshDieback.target_cells(hp_unmanaged; min_density=0.0)
    action = AshDieback.AshManagementAction(:integrated_ash_shield,
                                            AshDieback.AbstractIntervention[AshDieback.Vaccinate(;
                                                                                                 from=:susceptible,
                                                                                                 to=:primed_susceptible,
                                                                                                 years=iv_years,
                                                                                                 rate=0.25,
                                                                                                 max_coverage=0.70,
                                                                                                 waning=0.15,
                                                                                                 cells=cells),
                                                                            AshDieback.PlantStock(;
                                                                                                  class=:tolerant,
                                                                                                  years=iv_years,
                                                                                                  rate=clamp(Float64(plant_rate),
                                                                                                             0.0,
                                                                                                             0.5),
                                                                                                  cells=cells),
                                                                            AshDieback.ReduceLitter(;
                                                                                                    years=iv_years,
                                                                                                    effect=clamp(Float64(litter_reduction),
                                                                                                                 0.0,
                                                                                                                 0.95),
                                                                                                    cells=cells)];
                                            unit_costs=[2.5, 4.0, 1.2],
                                            fixed_cost=15.0)
    managed_prob = EcologicalInterfaces.apply_action(hp_unmanaged, action)
    sol_managed = AshDieback.solve(managed_prob.problem)

    yrs = collect(AshDieback.host_years(sol_base))
    lh_base = AshDieback.live_host(sol_base)
    lh_man = AshDieback.live_host(sol_managed)
    sym_base = AshDieback.symptom_share(sol_base)
    sym_man = AshDieback.symptom_share(sol_managed)

    total_live_base = Float64[sum(view(lh_base, :, :, t)) for t in eachindex(yrs)]
    total_live_man = Float64[sum(view(lh_man, :, :, t)) for t in eachindex(yrs)]
    interior = data.ash_density .> 0
    mean_sym_base = Float64[mean(view(sym_base, :, :, t)[interior]) for t in eachindex(yrs)]
    mean_sym_man = Float64[mean(view(sym_man, :, :, t)[interior]) for t in eachindex(yrs)]

    init_host = total_live_base[1]
    canopy_retained_base = init_host > 0 ? total_live_base[end] / init_host : 0.0
    canopy_retained_man = init_host > 0 ? total_live_man[end] / init_host : 0.0
    canopy_saved_fraction = canopy_retained_man - canopy_retained_base
    mgmt_cost = managed_prob.fixed_cost +
                sum(managed_prob.unit_costs[i] * sum(view(sol_managed.applied, i, :))
                    for i in eachindex(managed_prob.unit_costs))

    return (;
            years=yrs,
            baseline_live_host=total_live_base,
            managed_live_host=total_live_man,
            baseline_symptom_share=mean_sym_base,
            managed_symptom_share=mean_sym_man,
            canopy_retained_baseline=canopy_retained_base,
            canopy_retained_managed=canopy_retained_man,
            canopy_saved_fraction,
            cumulative_deaths_baseline=sum(view(sol_base.disease_deaths, :, :,
                                                lastindex(yrs))),
            cumulative_deaths_managed=sum(view(sol_managed.applied, :, :)) >= 0 ?
                                      sum(view(sol_managed.disease_deaths, :, :,
                                               lastindex(yrs))) : 0.0,
            management_cost=mgmt_cost,
            parameters=params,
            managed_problem=managed_prob,
            baseline_solution=sol_base,
            managed_solution=sol_managed)
end

end # module EcologicalCaseStudiesAshDiebackExt
