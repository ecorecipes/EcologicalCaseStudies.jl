module EcologicalCaseStudiesAeolisExt

using EcologicalCaseStudies
using EcologicalCaseStudies: CaseStudyResult
using Aeolis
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

function _final_marram_cell(sol)
    return Aeolis.MarramCell(;
                             (k => getproperty(sol, k)[end]
                              for k in fieldnames(Aeolis.MarramCell))...)
end

"""
    couple_aeolis_dune_simulator(scenario=nothing; kwargs...) -> NamedTuple

Couple live marram grass (*Calamagrostis arenaria* / *Ammophila arenaria*) burial,
soil-biota degeneration, submergence, and aeolian sediment-transport dynamics from
`Aeolis.jl` (GPLv3+) into Case Study 12 (`:marram_dunes`).

Runs both:
1. Two-year single-cell [`Aeolis.MarramCell`](@ref) simulations via
   [`Aeolis.simulate_marram`](@ref) and [`Aeolis.marram_step`](@ref) contrasting static
   (no-burial degeneration), optimal accretion, and storm-surge burial/submergence regimes.
2. A live 1D cross-shore [`Aeolis.AeolisProblem`](@ref) wind-blown sediment-transport
   transect coupled with [`Aeolis.MarramTraits`](@ref).
"""
function EcologicalCaseStudies.couple_aeolis_dune_simulator(scenario=nothing;
                                                            burial_opt::Union{Nothing,Real}=nothing,
                                                            n_max::Union{Nothing,Real}=nothing,
                                                            initial_shoots::Real=45.0,
                                                            days::Integer=730,
                                                            dt_days::Real=2.0,
                                                            wind_speed::Real=12.0)
    b_opt = burial_opt === nothing ?
            Float64(_extract_opt(scenario, :optimal_burial_rate,
                                 _extract_opt(scenario, :burial_opt, 0.31))) :
            Float64(burial_opt)
    b_opt = clamp(b_opt, 0.15, 0.60)
    nmax = n_max === nothing ?
           Float64(_extract_opt(scenario, :max_shoot_density,
                                _extract_opt(scenario, :N_max, 470.0))) : Float64(n_max)
    nmax = clamp(nmax, 150.0, 1200.0)

    tr = Aeolis.MarramTraits(; burial_opt=b_opt, N_max=nmax)
    cell0 = Aeolis.MarramCell(; N=Float64(initial_shoots), h=0.42, Br=0.18, zr=0.35, s=0.15,
                              P=0.05)

    # Single-step diagnostic via marram_step + marram_rates
    dzb_opt = b_opt / 183.0
    step_forcing = (; doy=165.0, dzb=dzb_opt, rain=2.2, pet=2.5, u=Float64(wind_speed))
    rates_opt = Aeolis.marram_rates(cell0, step_forcing, tr)
    cell_after_step = Aeolis.marram_step(cell0, step_forcing, tr, Float64(dt_days))

    # 1. Static stabilised dune (zero burial -> soil-biota pressure P builds up, vigour drops)
    sol_static = Aeolis.simulate_marram(cell0,
                                        (t, d) -> (; dzb=0.0, rain=2.2, pet=2.5,
                                                   u=Float64(wind_speed)),
                                        tr; days=Int(days), dt=Float64(dt_days))

    # 2. Active foredune with optimal seasonal accretion (relieves soil biota, maximises reinforcement)
    sol_optimal = Aeolis.simulate_marram(cell0,
                                         (t, d) -> (; dzb=dzb_opt, rain=2.2, pet=2.5,
                                                    u=Float64(wind_speed)),
                                         tr; days=Int(days), dt=Float64(dt_days))

    # 3. Storm-surge regime: winter seawater submergence + extreme pulse burial
    sol_storm = Aeolis.simulate_marram(cell0,
                                       (t, d) -> begin
                                           in_storm = (310.0 <= mod(t, 365.0) <= 322.0)
                                           (; dzb=in_storm ? 0.015 : 0.35 * dzb_opt,
                                            rain=2.4, pet=2.3,
                                            submerged=in_storm ? 0.85 : 0.0,
                                            u=in_storm ? 18.0 : Float64(wind_speed))
                                       end,
                                       tr; days=Int(days), dt=Float64(dt_days))

    # 4. Live 1D AeolisProblem sediment-transport transect with marram traits
    x = collect(0.0:2.0:40.0)
    zb0 = @. -0.5 + 0.06 * x
    p_aeo = Aeolis.AeolisParameters(; xgrid_file=x, bed_file=zb0,
                                    wind_file=[0.0 Float64(wind_speed) 270.0;
                                               86400.0 Float64(wind_speed) 270.0],
                                    tide_file=[0.0 0.0; 86400.0 0.0],
                                    process_tide=true,
                                    dt=600.0,
                                    tstop=3600.0,
                                    output_times=1200.0,
                                    output_vars=[:zb, :Ct, :pickup])
    prob_aeo = Aeolis.AeolisProblem(p_aeo; traits=tr)
    sol_aeo = Aeolis.solve(prob_aeo)

    zb_tr = Aeolis.transect(sol_aeo, :zb)
    max_bed_change = maximum(abs.(zb_tr[:, end] .- zb_tr[:, 1]))

    static_final_cell = _final_marram_cell(sol_static)
    optimal_final_cell = _final_marram_cell(sol_optimal)
    storm_final_cell = _final_marram_cell(sol_storm)

    return (;
            traits=tr,
            initial_rates=rates_opt,
            stepped_cell=cell_after_step,
            static_final_cell=static_final_cell,
            optimal_final_cell=optimal_final_cell,
            storm_final_cell=storm_final_cell,
            static_final_shoots=sol_static.N[end],
            optimal_final_shoots=sol_optimal.N[end],
            storm_final_shoots=sol_storm.N[end],
            static_final_pressure=sol_static.P[end],
            optimal_final_pressure=sol_optimal.P[end],
            static_final_rooted_depth_m=sol_static.zr[end],
            optimal_final_rooted_depth_m=sol_optimal.zr[end],
            static_final_reinforcement_kpa=sol_static.cr[end],
            optimal_final_reinforcement_kpa=sol_optimal.cr[end],
            storm_final_reinforcement_kpa=sol_storm.cr[end],
            static_integrated_resistance_kn_m=Aeolis.integrated_shear_resistance(static_final_cell,
                                                                                 tr),
            optimal_integrated_resistance_kn_m=Aeolis.integrated_shear_resistance(optimal_final_cell,
                                                                                  tr),
            storm_integrated_resistance_kn_m=Aeolis.integrated_shear_resistance(storm_final_cell,
                                                                                tr),
            aeolis_retcode=sol_aeo.retcode,
            aeolis_total_pickup=sum(sol_aeo[:pickup]),
            aeolis_max_bed_change_m=max_bed_change,
            static_solution=sol_static,
            optimal_solution=sol_optimal,
            storm_solution=sol_storm,
            aeolis_solution=sol_aeo)
end

end # module EcologicalCaseStudiesAeolisExt
