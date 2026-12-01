# Case Study 01: Wildfire, Post-Fire Watershed Runoff, Genetic Viability,
# Reserve Design and Landowner Auctions

"""
    wildfire_watershed_spec() -> CaseStudySpec

Return the complete literature-verified [`CaseStudySpec`](@ref) for Case Study 01
(`01_wildfire_watershed_reserves`), modelling a temperate montane conifer catchment
supporting a threatened coldwater headwater salmonid (*Oncorhynchus clarkii*) across
wildfire physics, post-fire hydrology, habitat suitability, circuit-theoretic connectivity,
genetic bottlenecks, exact MILP reserve selection, reverse conservation auctions, and
value-of-information decision analysis.
"""
function wildfire_watershed_spec()
    params = LiteratureParameter[LiteratureParameter(:fuel_load_1h,
                                                     "Dead 1-h surface fine-fuel load",
                                                     0.674, 0.337,
                                                     1.300, "kg/m^2", :empirical,
                                                     ["Anderson1982", "ScottBurgan2005"],
                                                     "Western US conifer timber litter and understory",
                                                     "Baseline matches Anderson Model 10 (:timber_litter_understory, 0.674 kg/m^2); lower bound is Anderson Model 8 (0.337 kg/m^2); upper bound is Scott & Burgan TL8 long-needle pine (1.300 kg/m^2)."),
                                 LiteratureParameter(:moisture_extinction,
                                                     "Dead fuel moisture of extinction",
                                                     0.25,
                                                     0.20, 0.35, "fraction", :empirical,
                                                     ["Rothermel1972", "Anderson1982",
                                                      "ScottBurgan2005"],
                                                     "Western US conifer and shrubland fuel models",
                                                     "Baseline 0.25 matches Anderson Model 10 and Scott & Burgan TU5; lower bound 0.20 matches brush/chaparral; upper bound 0.35 matches TL8."),
                                 LiteratureParameter(:postfire_cn_shift,
                                                     "Post-fire SCS Curve Number shift after high-severity burn",
                                                     25.0, 15.0, 35.0, "CN units",
                                                     :empirical,
                                                     ["SpringerHawkins2005", "Soulis2018"],
                                                     "Burned conifer watersheds (Cerro Grande NM; Lykorrema Greece)",
                                                     "Soulis (2018) measured a mean post-fire increase of ~25 CN units; Springer & Hawkins (2005) and BAER practice shift forested CN upward by 15-35 units under high burn severity."),
                                 LiteratureParameter(:postfire_rainfall_threshold,
                                                     "Post-fire 30-min rainfall intensity threshold for peak-flow amplification",
                                                     10.0, 8.0, 15.0, "mm/h", :empirical,
                                                     ["MoodyMartin2001a",
                                                      "MoodyMartin2001b"],
                                                     "Colorado Front Range and western US burned montane catchments",
                                                     "Moody & Martin (2001b) identified a critical ~10 mm/h I_30 rainfall intensity threshold above which post-fire peak discharge amplifies nonlinearly."),
                                 LiteratureParameter(:postfire_sediment_yield,
                                                     "Post-fire channel sediment yield within two years of wildfire",
                                                     240.0, 82.0, 415.0, "t/ha",
                                                     :meta_analysis,
                                                     ["MoodyMartin2009"],
                                                     "Western US burned catchments (1927-2007 synthesis)",
                                                     "Moody & Martin (2009) 80-year synthesis: mean channel sediment yield 240 t/ha, mean hillslope yield 82 t/ha, hillslope maxima <415 t/ha."),
                                 LiteratureParameter(:ne_short_term_threshold,
                                                     "Minimum effective population size to avoid short-term inbreeding depression",
                                                     100.0, 50.0, 150.0, "individuals",
                                                     :meta_analysis,
                                                     ["Frankham2014"],
                                                     "Wild diploid vertebrate populations (global synthesis)",
                                                     "Frankham et al. (2014) revised the legacy N_e >= 50 rule upward to N_e >= 100 to limit inbreeding depression in wild populations."),
                                 LiteratureParameter(:ne_long_term_threshold,
                                                     "Minimum effective population size to retain long-term evolutionary potential",
                                                     1000.0, 500.0, 1500.0, "individuals",
                                                     :meta_analysis,
                                                     ["Frankham2014"],
                                                     "Wild diploid vertebrate populations (global synthesis)",
                                                     "Frankham et al. (2014) revised the legacy N_e >= 500 rule upward to N_e >= 1000 for retaining quantitative-genetic adaptive potential."),
                                 LiteratureParameter(:ne_nc_ratio,
                                                     "Effective-to-adult-census population size ratio (N_e / N_c)",
                                                     0.23, 0.10, 0.35, "dimensionless",
                                                     :meta_analysis,
                                                     ["PalstraFraser2012", "Frankham2014"],
                                                     "Paired wild population estimates across taxa",
                                                     "Palstra & Fraser (2012) reported a median paired N_e/N_c of 0.23; Frankham et al. (2014) recommend 0.10-0.20 as a conservative planning ratio."),
                                 LiteratureParameter(:diploid_lethal_equivalents,
                                                     "Genome-wide diploid lethal equivalents (2B) in wild populations",
                                                     12.3, 6.3, 18.0, "lethal equivalents",
                                                     :meta_analysis,
                                                     ["OGrady2006"],
                                                     "Wild birds and mammals (meta-analysis; transferred prior for salmonids)",
                                                     "O'Grady et al. (2006) estimated 12.3 total diploid lethal equivalents (~6.3 acting on survival to age 1)."),
                                 LiteratureParameter(:auction_cost_saving_fraction,
                                                     "Proportional budget saving of reverse conservation auction vs fixed-price scheme",
                                                     0.22, 0.16, 0.29, "fraction",
                                                     :proxy_taxon,
                                                     ["LataczLohmann1997", "Ferraro2008",
                                                      "Stoneham2003"],
                                                     "Agri-environmental and BushTender native-vegetation procurement contracts",
                                                     "Latacz-Lohmann & Van der Hamsvoort (1997) simulated 16-29% savings over fixed-rate schemes; Stoneham et al. (2003) documented strong cost efficiency in BushTender. Transferred from agricultural/woodland contracts to montane fuel-reduction easements."),
                                 LiteratureParameter(:postfire_dispersal_resistance_multiplier,
                                                     "Multiplicative increase in circuit-theoretic dispersal resistance across severely burned corridors",
                                                     4.0, 1.5, 15.0, "dimensionless",
                                                     :knowledge_gap,
                                                     ["McRae2008", "SauraPascualHortal2007",
                                                      "Dunham2003"],
                                                     "Post-fire montane stream and riparian corridors (unmeasured)",
                                                     "Genuine empirical gap: Dunham et al. (2003) establish that connectivity governs post-fire fish recolonisation, but resistance-surface multipliers across burn-severity gradients are not empirically calibrated."),
                                 LiteratureParameter(:landowner_bid_shading_factor,
                                                     "Fractional landowner bid markup above private opportunity cost under repeated auctions",
                                                     0.25, 0.0, 0.60, "fraction",
                                                     :knowledge_gap,
                                                     ["LataczLohmann1997", "Ferraro2008"],
                                                     "Private forest landowners in multi-round watershed tenders (unmeasured)",
                                                     "Genuine governance gap: theoretical models show information rents and bid shading increase in repeated discriminatory tenders, but empirical shading distributions in wildfire-mitigation auctions are largely unmeasured."),
                                 LiteratureParameter(:fuel_moisture_climate_trend,
                                                     "Multi-decadal climate-driven drift in fire-season dead fine-fuel moisture",
                                                     -0.015, -0.040, 0.0, "fraction/decade",
                                                     :knowledge_gap,
                                                     ["Rothermel1972", "ScottBurgan2005"],
                                                     "Western US montane conifer catchments under non-stationary warming (unmeasured)",
                                                     "Genuine climate-fuel non-stationarity gap: Rothermel spread rates respond nonlinearly near moisture of extinction, yet catchment-scale dead fine-fuel moisture trends are poorly constrained.")]

    gaps = KnowledgeGap[KnowledgeGap(:gap_postfire_dispersal_resistance,
                                     :postfire_dispersal_resistance_multiplier,
                                     "Empirical circuit-theoretic dispersal resistance across severely burned, sediment-choked stream reaches and riparian corridors is unmeasured across burn-severity gradients.",
                                     "Underestimating post-fire resistance overstates PC/IIC connectivity and gene flow, inflating effective population size (N_e) and masking post-fire genetic bottlenecks and extirpation risk.",
                                     "Sensitivity sweep and EVPI/EVPPI across [1.5, 15.0] multiplying high-severity cell resistance in LandscapeConnectivity.jl, propagated into bottleneck N_e and PVA extinction risk.",
                                     "Post-fire telemetry, PIT-tag movement, and landscape-genetic F_ST / isolation-by-resistance sampling across paired burned and unburned tributary junctions over 1-5 years post-fire.",
                                     :high),
                        KnowledgeGap(:gap_landowner_bid_shading,
                                     :landowner_bid_shading_factor,
                                     "Landowner strategic bid-shading and information-rent extraction in multi-round watershed fuel-treatment procurement auctions are empirically unquantified.",
                                     "Heavy bid shading erodes the cost advantage of discriminatory auctions over VCG mechanisms or fixed-price contracts, reducing hectares of fuel break and reserve connectivity procured under a fixed budget.",
                                     "Credal-set and auction-mechanism comparison (reverse_auction_vcg vs reverse_auction_discriminatory in SocioEcologicalGames.jl) across bid-shading factor [0.0, 0.60].",
                                     "Controlled field-auction pilot comparing discriminatory pay-as-bid versus truthful VCG/uniform-price rounds coupled with post-auction private-cost audits and landowner choice experiments.",
                                     :high),
                        KnowledgeGap(:gap_fuel_moisture_nonstationarity,
                                     :fuel_moisture_climate_trend,
                                     "Catchment-scale decadal trends in summer dead fine-fuel moisture under compounding heatwaves and drought are non-stationary and poorly constrained.",
                                     "Lower dead fine-fuel moisture nonlinearly increases Rothermel reaction intensity and rate of spread, shifting optimal reserve placement and boundary-length penalty (BLM) away from static historical fire-hazard maps.",
                                     "Multi-scenario climate-drift ensemble over [-0.040, 0.0] fraction/decade in LandscapeDisturbance.jl, evaluated with minimax-regret and Gamma-maximin decision rules in DecisionAnalysis.jl.",
                                     "Long-term automated fuel-moisture-stick and microclimate sensor network stratified by elevation, aspect, and canopy thinning treatments across the catchment.",
                                     :high),
                        KnowledgeGap(:gap_coupled_fire_hydrology_structure, :structural,
                                     "Spatially explicit interactions between burn-severity patchiness, hydrophobic soil decay timescales, and threshold debris-flow extirpation of headwater fish reaches are simplified by static SCS-CN shifts.",
                                     "Lumped Curve Number runoff shifts may misestimate debris-flow probability in steep first- and second-order channels where channel incision drives the majority of sediment yield.",
                                     "Competing structural comparison of lumped SCS-CN runoff amplification against threshold channel-scour mortality in headwater planning units and CVaR reserve selection.",
                                     "Paired gauged-catchment monitoring of storm I_30, soil water repellency recovery, suspended-sediment yield, and reach-scale salmonid survival for 5 years post-fire.",
                                     :medium)]

    return CaseStudySpec(:wildfire_watershed,
                         "01_wildfire_watershed_reserves",
                         "Wildfire, Post-Fire Watershed Runoff, Genetic Viability, Reserve Design and Landowner Auctions",
                         "Temperate montane conifer watershed with a threatened coldwater headwater salmonid (native cutthroat trout, Oncorhynchus clarkii)",
                         "Western United States montane conifer catchments (Colorado Front Range / Northern Rockies / Sierra Nevada)",
                         String[],
                         [:LandscapeDisturbance, :EcologicalDistributionModels,
                          :LandscapeConnectivity, :EffectivePopulationSize,
                          :PopulationViability, :ConservationPlanning,
                          :SocioEcologicalGames,
                          :DecisionAnalysis],
                         [:ResilienceCore],
                         params,
                         gaps,
                         ["Rothermel1972", "Anderson1982", "ScottBurgan2005",
                          "MoodyMartin2001a", "MoodyMartin2001b", "MoodyMartin2009",
                          "SpringerHawkins2005", "Soulis2018", "McRae2008",
                          "SauraPascualHortal2007", "Frankham2014", "PalstraFraser2012",
                          "OGrady2006", "Dunham2003", "Beyer2016", "MargulesPressey2000",
                          "LataczLohmann1997", "Ferraro2008", "Stoneham2003"],
                         "End-to-end montane watershed conservation benchmark linking Rothermel wildfire propagation, SCS-CN post-fire hydrology, coldwater salmonid SDM suitability, circuit-theoretic connectivity (McRae/Saura), exact bottleneck and metapopulation N_e, coupled inbreeding-vortex PVA, HiGHS MILP reserve design, VCG vs discriminatory landowner auctions, and EVPI/EVSI decision analysis.")
end

"""
    wildfire_watershed_scenario(; grid_size=16, cell_size=90.0, wind_speed=8.5,
                                base_moisture_dead=0.095, storm_precip_mm=52.0,
                                reserve_budget=260.0, auction_budget=220.0,
                                blm=0.012, pva_horizon=30, pva_reps=160,
                                climate_decades=2.0, seed=2026) -> NamedTuple

Construct the typed spatial catchment, fuel-bed, hydrological, demographic, and governance
scenario inputs for Case Study 01 (`01_wildfire_watershed_reserves`) grounded in
[`wildfire_watershed_spec`](@ref).
"""
function wildfire_watershed_scenario(; grid_size::Int=16, cell_size::Real=90.0,
                                     wind_speed::Real=8.5, base_moisture_dead::Real=0.095,
                                     storm_precip_mm::Real=52.0,
                                     reserve_budget::Real=260.0,
                                     auction_budget::Real=220.0, blm::Real=0.012,
                                     pva_horizon::Int=30, pva_reps::Int=160,
                                     climate_decades::Real=2.0, seed::Integer=2026)
    (grid_size >= 8 && iseven(grid_size)) ||
        throw(ArgumentError("grid_size must be an even integer >= 8, got $grid_size"))
    spec = wildfire_watershed_spec()
    ny = grid_size
    nx = grid_size
    cs = Float64(cell_size)

    # Montane watershed DEM: row 1 = North (high ridge), row ny = South (basin outlet)
    # Two headwater tributary valleys converging into a central southern mainstem.
    Z = Matrix{Float64}(undef, ny, nx)
    mid_x = 0.5 * (nx + 1)
    for c in 1:nx, r in 1:ny
        north_frac = (ny - r) / (ny - 1)
        x_norm = (c - mid_x) / (0.5 * nx)
        # Main valley trough plus two upper-catchment tributary forks
        valley_main = 160.0 * abs(x_norm)^1.35
        fork_sep = 0.45 * north_frac
        valley_fork = 95.0 * min(abs(x_norm + fork_sep), abs(x_norm - fork_sep))
        trough = (1.0 - north_frac) * valley_main + north_frac * valley_fork
        Z[r, c] = 1750.0 + 460.0 * north_frac + trough +
                  12.0 * sin(0.5 * r) * cos(0.4 * c)
    end
    dem_raw = LandscapeDisturbance.ElevationGrid(Z; cell_size=cs, crs="EPSG:32613")
    dem = LandscapeDisturbance.fill_depressions(dem_raw; epsilon=1e-3)

    # Custom literature-grounded conifer fuel catalog (Anderson 10 & 8 overrides)
    base_cat = LandscapeDisturbance.anderson_fuel_models()
    f10_ref = base_cat[10]
    f10 = LandscapeDisturbance.FuelModel(; name=:montane_conifer_tu, code=10,
                                         load_1h=parameter_value(spec, :fuel_load_1h),
                                         load_10h=f10_ref.load_10h,
                                         load_100h=f10_ref.load_100h,
                                         load_live_herb=f10_ref.load_live_herb,
                                         load_live_woody=f10_ref.load_live_woody,
                                         sav_1h=f10_ref.sav_1h, sav_10h=f10_ref.sav_10h,
                                         sav_100h=f10_ref.sav_100h,
                                         sav_live_herb=f10_ref.sav_live_herb,
                                         sav_live_woody=f10_ref.sav_live_woody,
                                         depth=f10_ref.depth,
                                         moisture_extinction=parameter_value(spec,
                                                                             :moisture_extinction))
    fuel_catalog = copy(base_cat)
    fuel_catalog[10] = f10

    # Fuel IDs: conifer understory (10) on hillslopes, closed timber litter (8) in moist troughs
    fuel_ids = fill(10, ny, nx)
    base_cn = fill(58.0, ny, nx)
    for c in 1:nx, r in 1:ny
        x_norm = abs((c - mid_x) / (0.5 * nx))
        if x_norm < 0.22
            fuel_ids[r, c] = 8
            base_cn[r, c] = 54.0
        end
    end

    # Strategic mid-catchment fuel break protecting upper tributary refugia (rows 8-9, leaving ridge flanks)
    mid_r = div(ny, 2)
    fuel_break_mask = falses(ny, nx)
    fuel_break_mask[mid_r:(mid_r + 1), 3:(nx - 2)] .= true

    # Landscape prescribed thinning zone in lower southern approach (rows mid_r+2 .. ny-1)
    prescribed_mask = falses(ny, nx)
    prescribed_mask[(mid_r + 2):(ny - 1), 1:nx] .= true

    # Six headwater/tributary salmonid habitat patches (row, col) on the North-down raster
    patch_cells = Tuple{Int,Int}[(3, 4), (3, nx - 3), (5, 5), (5, nx - 4),
                                 (mid_r + 2, div(nx, 2)), (ny - 3, div(nx, 2) + 1)]
    patch_areas = Float64[18.0, 16.0, 14.0, 15.0, 12.0, 10.0] # ha equivalent
    patch_names = Symbol[:nw_headwater, :ne_headwater, :west_fork, :east_fork,
                         :mid_confluence, :lower_mainstem]

    # Ignitions in dry southern foothills under southerly upslope wind (π/2 = North)
    ignitions = Tuple{Int,Int}[(ny - 1, max(2, div(nx, 4))),
                               (ny - 1, min(nx - 1, nx - div(nx, 4) + 1))]

    return (; spec, grid_size, cell_size=cs, dem, fuel_catalog, fuel_ids, base_cn,
            fuel_break_mask, prescribed_mask, patch_cells, patch_areas, patch_names,
            ignitions, wind_speed=Float64(wind_speed),
            base_moisture_dead=Float64(base_moisture_dead),
            storm_precip_mm=Float64(storm_precip_mm),
            reserve_budget=Float64(reserve_budget),
            auction_budget=Float64(auction_budget), blm=Float64(blm),
            pva_horizon, pva_reps, climate_decades=Float64(climate_decades),
            seed=Int(seed))
end

# Helper to build 6-deme backward migration matrix from pairwise resistance matrix
function _resistance_to_migration(R_mat::Matrix{Float64}, alpha::Real, stay_min::Real=0.72)
    d = size(R_mat, 1)
    M = zeros(Float64, d, d)
    for i in 1:d
        raw = zeros(Float64, d)
        for j in 1:d
            i == j && continue
            rij = R_mat[i, j]
            raw[j] = isfinite(rij) ? exp(-Float64(alpha) * rij) : 0.0
        end
        s = sum(raw)
        if s <= 0.0
            M[i, i] = 1.0
        else
            m_tot = (1.0 - Float64(stay_min)) * (s / (s + 1.0))
            M[i, i] = 1.0 - m_tot
            for j in 1:d
                i == j && continue
                M[i, j] = m_tot * (raw[j] / s)
            end
        end
    end
    return M
end

"""
    run_wildfire_watershed(; seed=2026, kwargs...) -> CaseStudyResult

Execute the full Case Study 01 (`01_wildfire_watershed_reserves`) multi-package pipeline:

1. `LandscapeDisturbance`: DEM depression filling, D8 stream delineation, exact Rothermel
   surface spread, Finney MTT wildfire propagation under no-action / fuel-break /
   prescribed-burn / combined treatments, and post-fire SCS-CN storm runoff & Green–Ampt
   infiltration.
2. `EcologicalDistributionModels`: Presence–absence logistic SDM fitted to coldwater
   salmonid catchment surveys and projected onto an `EnvironmentalGrid`.
3. `LandscapeConnectivity`: SDM-derived pre-fire resistance surface, `post_fire_resistance`,
   exact circuit-theoretic pairwise effective resistances, dendritic river connectivity
   (`DCI`), and Saura & Pascual-Hortal `IIC` / `PC` / `dPC` patch importance before and
   after fire.
4. `EffectivePopulationSize` & `PopulationViability`: Exact Hössjer–Laikre–Ryman
   metapopulation eigenvalue ``N_e``, exact multi-generation bottleneck ``N_e`` vs harmonic
   mean, coupled inbreeding extinction-vortex PVA for cutthroat trout, and pluggable
   `EcologicalInterfaces.evaluate_resilience` (`PersistenceResilience`,
   `RecoveryDebtResilience`).
5. `ConservationPlanning`: Exact `HiGHS` MILP reserve selection comparing `BLM = 0` vs
   `BLM > 0` and risk-averse `CVaRPortfolioObjective` across fire-climate scenarios.
6. `SocioEcologicalGames`: VCG dominant-strategy truthful reverse conservation auction
   versus pay-as-bid discriminatory auctions and uniform fixed-price procurement across
   the `:landowner_bid_shading_factor` knowledge gap.
7. `DecisionAnalysis`: Multi-strategy `DecisionProblem` across an 8-state grid of the three
   explicit `:knowledge_gap` parameters, reporting `MaxExpectedUtility`, `GammaMaximin`,
   `MinimaxRegret`, `evpi`, per-gap `evppi`, `evsi` / `enbs` of a post-fire telemetry +
   fuel-sensor study, and `robust_evpi`.

All stochastic stages use deterministic seeded `Xoshiro` streams derived from `seed`.
"""
function run_wildfire_watershed(; seed::Integer=2026, kwargs...)
    sc = wildfire_watershed_scenario(; seed, kwargs...)
    spec = sc.spec
    rng = Xoshiro(UInt64(seed))

    ny, nx = size(sc.dem.elevation)
    cell_area_ha = (sc.cell_size * sc.cell_size) / 1.0e4
    total_area_ha = ny * nx * cell_area_ha

    # Literature parameters
    cn_shift = parameter_value(spec, :postfire_cn_shift)
    sed_yield_ref = parameter_value(spec, :postfire_sediment_yield)
    ne_short_thr = parameter_value(spec, :ne_short_term_threshold)
    ne_long_thr = parameter_value(spec, :ne_long_term_threshold)
    ne_nc = parameter_value(spec, :ne_nc_ratio)
    lethal_2B = parameter_value(spec, :diploid_lethal_equivalents)
    res_mult_base = parameter_value(spec, :postfire_dispersal_resistance_multiplier)
    shade_base = parameter_value(spec, :landowner_bid_shading_factor)
    moist_trend_base = parameter_value(spec, :fuel_moisture_climate_trend)

    # ==========================================================================
    # Stage 1: LandscapeDisturbance — Hydrology, Rothermel Spread, MTT & Runoff
    # ==========================================================================
    terrain = LandscapeDisturbance.terrain_slope_aspect(sc.dem; units=:radians)
    fdir = LandscapeDisturbance.flow_direction_d8(sc.dem)
    acc = LandscapeDisturbance.flow_accumulation(fdir)
    twi = LandscapeDisturbance.topographic_wetness_index(acc, terrain.slope;
                                                         dx=sc.cell_size)
    stream_thr = max(4.0, 0.04 * ny * nx)
    streams = LandscapeDisturbance.delineate_streams(fdir, acc; threshold=stream_thr)
    river_net = LandscapeDisturbance.hydrology_to_river_network(streams)
    dci_prefire = LandscapeConnectivity.dendritic_connectivity_index(river_net)

    # Baseline vs climate-dried Rothermel surface spread (Anderson 10 conifer understory)
    conifer_fuel = sc.fuel_catalog[10]
    m_dead_base = sc.base_moisture_dead
    m_dead_dry = max(0.025, m_dead_base + sc.climate_decades * (-0.040))
    m_dead_mid = max(0.030, m_dead_base + sc.climate_decades * moist_trend_base)

    roth_base = LandscapeDisturbance.rothermel_spread(conifer_fuel, m_dead_base, 0.90,
                                                      sc.wind_speed, 14.0)
    roth_dry = LandscapeDisturbance.rothermel_spread(conifer_fuel, m_dead_dry, 0.80,
                                                     sc.wind_speed, 14.0)

    # Stationary vs climate-dried landscapes
    fl_base = LandscapeDisturbance.FireLandscape(sc.fuel_ids; elevation=sc.dem.elevation,
                                                 moisture_dead=m_dead_base,
                                                 moisture_live=0.90,
                                                 fuel_catalog=sc.fuel_catalog,
                                                 cell_size=sc.cell_size, crs=sc.dem.crs)
    fl_break = LandscapeDisturbance.apply_fuel_break(fl_base, sc.fuel_break_mask)
    fl_rx = LandscapeDisturbance.apply_prescribed_burn(fl_base, sc.prescribed_mask;
                                                       load_multiplier=0.45)
    fl_combo = LandscapeDisturbance.apply_fuel_break(fl_rx, sc.fuel_break_mask)

    fire_horizon_min = 240.0
    fire_base = LandscapeDisturbance.simulate_fire_arrival(fl_base, sc.ignitions;
                                                           wind_speed=sc.wind_speed,
                                                           wind_dir=pi / 2,
                                                           max_time=fire_horizon_min,
                                                           directions=16)
    fire_break = LandscapeDisturbance.simulate_fire_arrival(fl_break, sc.ignitions;
                                                            wind_speed=sc.wind_speed,
                                                            wind_dir=pi / 2,
                                                            max_time=fire_horizon_min,
                                                            directions=16)
    fire_rx = LandscapeDisturbance.simulate_fire_arrival(fl_rx, sc.ignitions;
                                                         wind_speed=sc.wind_speed,
                                                         wind_dir=pi / 2,
                                                         max_time=fire_horizon_min,
                                                         directions=16)
    fire_combo = LandscapeDisturbance.simulate_fire_arrival(fl_combo, sc.ignitions;
                                                            wind_speed=sc.wind_speed,
                                                            wind_dir=pi / 2,
                                                            max_time=fire_horizon_min,
                                                            directions=16)

    # Drying-climate wildfire scenarios (stronger winds & drier fuels under heatwave trend)
    fire_base_dry = LandscapeDisturbance.simulate_fire_arrival(fl_base, sc.ignitions;
                                                               wind_speed=sc.wind_speed *
                                                                          1.30,
                                                               wind_dir=pi / 2,
                                                               moisture_dead=m_dead_dry,
                                                               moisture_live=0.72,
                                                               max_time=fire_horizon_min,
                                                               directions=16)
    fire_break_dry = LandscapeDisturbance.simulate_fire_arrival(fl_break, sc.ignitions;
                                                                wind_speed=sc.wind_speed *
                                                                           1.30,
                                                                wind_dir=pi / 2,
                                                                moisture_dead=m_dead_dry,
                                                                moisture_live=0.72,
                                                                max_time=fire_horizon_min,
                                                                directions=16)
    fire_combo_dry = LandscapeDisturbance.simulate_fire_arrival(fl_combo, sc.ignitions;
                                                                wind_speed=sc.wind_speed *
                                                                           1.30,
                                                                wind_dir=pi / 2,
                                                                moisture_dead=m_dead_dry,
                                                                moisture_live=0.72,
                                                                max_time=fire_horizon_min,
                                                                directions=16)

    # Post-fire SCS-CN runoff shift (Soulis 2018 / Springer & Hawkins 2005)
    runoff_pre_mm = LandscapeDisturbance.scs_cn_runoff(sc.storm_precip_mm, sc.base_cn)
    cn_post_base = LandscapeDisturbance.post_fire_curve_number(sc.base_cn,
                                                               fire_base.burn_severity;
                                                               delta_cn_max=cn_shift)
    cn_post_break = LandscapeDisturbance.post_fire_curve_number(sc.base_cn,
                                                                fire_break.burn_severity;
                                                                delta_cn_max=cn_shift)
    cn_post_combo = LandscapeDisturbance.post_fire_curve_number(sc.base_cn,
                                                                fire_combo.burn_severity;
                                                                delta_cn_max=cn_shift)
    runoff_post_base_mm = LandscapeDisturbance.scs_cn_runoff(sc.storm_precip_mm,
                                                             cn_post_base)
    runoff_post_break_mm = LandscapeDisturbance.scs_cn_runoff(sc.storm_precip_mm,
                                                              cn_post_break)
    runoff_post_combo_mm = LandscapeDisturbance.scs_cn_runoff(sc.storm_precip_mm,
                                                              cn_post_combo)

    # Green-Ampt infiltration contrast (unburned K=18 mm/h vs severely burned hydrophobic K=4 mm/h)
    ga_unburned = LandscapeDisturbance.green_ampt_infiltration(1.0, 18.0, 110.0, 0.30, 24.0)
    ga_burned = LandscapeDisturbance.green_ampt_infiltration(1.0, 4.0, 110.0, 0.30, 24.0)

    sed_load_base_t = sum(fire_base.burn_severity) * cell_area_ha * sed_yield_ref
    sed_load_break_t = sum(fire_break.burn_severity) * cell_area_ha * sed_yield_ref
    sed_load_combo_t = sum(fire_combo.burn_severity) * cell_area_ha * sed_yield_ref

    # ==========================================================================
    # Stage 2: EcologicalDistributionModels — Coldwater Salmonid Habitat SDM
    # ==========================================================================
    # Note: EnvironmentalGrid has row 1 = ymin (South) and row ny = ymax (North), opposite
    # to ElevationGrid (row 1 = North). Flip rows explicitly to keep physical alignment.
    xs = collect(((1:nx) .- 0.5) .* sc.cell_size)
    ys = collect(((1:ny) .- 0.5) .* sc.cell_size)
    elev_std = (sc.dem.elevation .- mean(sc.dem.elevation)) ./ std(sc.dem.elevation)
    twi_std = (twi .- mean(twi)) ./ max(std(twi), 1e-6)
    slope_std = (terrain.slope .- mean(terrain.slope)) ./ max(std(terrain.slope), 1e-6)

    env_grid = EcologicalDistributionModels.EnvironmentalGrid(xs, ys,
                                                              (;
                                                               elevation=reverse(elev_std;
                                                                                 dims=1),
                                                               wetness=reverse(twi_std;
                                                                               dims=1),
                                                               slope=reverse(slope_std;
                                                                             dims=1));
                                                              crs=sc.dem.crs)
    quad = EcologicalDistributionModels.background_quadrature(env_grid)
    n_quad = size(quad.coords, 1)
    n_survey = min(84, n_quad)
    survey_idx = sort!(randperm(rng, n_quad)[1:n_survey])
    X_surv = quad.covariates[survey_idx, :]
    coords_surv = quad.coords[survey_idx, :]
    # Coldwater cutthroat trout prefers cooler higher elevations, higher stream wetness, moderate slope
    eta_true = -0.35 .+ 1.15 .* X_surv[:, 1] .+ 1.05 .* X_surv[:, 2] .-
               0.55 .* X_surv[:, 3]
    p_true = 1.0 ./ (1.0 .+ exp.(-eta_true))
    y_surv = Float64[rand(rng) < p_true[i] ? 1.0 : 0.0 for i in 1:n_survey]
    occ_data = EcologicalDistributionModels.OccurrenceDataset(:presence_absence,
                                                              coords_surv, X_surv;
                                                              response=y_surv,
                                                              covariate_names=quad.layer_names)
    sdm_fit = EcologicalDistributionModels.fit_pa_sdm(occ_data; link=:logit, lambda=0.15)
    sdm_pred = EcologicalDistributionModels.spatial_predict(sdm_fit, env_grid;
                                                            type=:response)
    sdm_fitted_p = EcologicalDistributionModels.predict_suitability(sdm_fit, X_surv;
                                                                    type=:response)
    sdm_auc = EcologicalDistributionModels.roc_auc(y_surv, sdm_fitted_p)

    # Re-orient suitability back to North-at-row-1 to align with FireLandscape & DEM rasters
    suit_north = reverse(sdm_pred.values; dims=1)

    # ==========================================================================
    # Stage 3: LandscapeConnectivity — Circuit Resistance, IIC, PC & dPC
    # ==========================================================================
    # Also exercise the direct resistance_from_sdm bridge (on South-up grid) and align to North-up
    res_from_sdm_south = LandscapeConnectivity.resistance_from_sdm(sdm_pred;
                                                                   method=:neg_exp, c=2.5,
                                                                   min_res=1.0,
                                                                   max_res=35.0)
    res_prefire = LandscapeConnectivity.ResistanceSurface(reverse(res_from_sdm_south.resistance;
                                                                  dims=1);
                                                          cell_size=sc.cell_size,
                                                          crs=sc.dem.crs)
    res_post_base = LandscapeDisturbance.post_fire_resistance(res_prefire, fire_base;
                                                              penalty_factor=res_mult_base -
                                                                             1.0,
                                                              mode=:multiplicative)
    res_post_break = LandscapeDisturbance.post_fire_resistance(res_prefire, fire_break;
                                                               penalty_factor=res_mult_base -
                                                                              1.0,
                                                               mode=:multiplicative)
    res_post_combo = LandscapeDisturbance.post_fire_resistance(res_prefire, fire_combo;
                                                               penalty_factor=res_mult_base -
                                                                              1.0,
                                                               mode=:multiplicative)

    R_pre = LandscapeConnectivity.pairwise_resistance_matrix(res_prefire, sc.patch_cells)
    R_post_base = LandscapeConnectivity.pairwise_resistance_matrix(res_post_base,
                                                                   sc.patch_cells)
    R_post_break = LandscapeConnectivity.pairwise_resistance_matrix(res_post_break,
                                                                    sc.patch_cells)
    R_post_combo = LandscapeConnectivity.pairwise_resistance_matrix(res_post_combo,
                                                                    sc.patch_cells)

    mean_R_pre = sum(R_pre) / (length(sc.patch_cells) * (length(sc.patch_cells) - 1))
    mean_R_post_base = sum(R_post_base) /
                       (length(sc.patch_cells) * (length(sc.patch_cells) - 1))
    mean_R_post_break = sum(R_post_break) /
                        (length(sc.patch_cells) * (length(sc.patch_cells) - 1))
    alpha_disp = 0.65 / max(mean_R_pre, 1e-6)

    # Effective surviving habitat area per patch after burn & runoff scour
    function _patch_surv_areas(fire_res)
        out = Vector{Float64}(undef, length(sc.patch_cells))
        for (k, (r, c)) in enumerate(sc.patch_cells)
            sev_loc = fire_res.burn_severity[r, c]
            out[k] = max(0.5, sc.patch_areas[k] * (1.0 - 0.65 * sev_loc))
        end
        return out
    end

    hnet_pre = LandscapeConnectivity.habitat_network_from_distances(sc.patch_areas, R_pre;
                                                                    alpha=alpha_disp,
                                                                    total_landscape_area=total_area_ha,
                                                                    patch_names=sc.patch_names,
                                                                    binary_threshold=0.45)
    hnet_post_base = LandscapeConnectivity.habitat_network_from_distances(_patch_surv_areas(fire_base),
                                                                          R_post_base;
                                                                          alpha=alpha_disp,
                                                                          total_landscape_area=total_area_ha,
                                                                          patch_names=sc.patch_names,
                                                                          binary_threshold=0.45)
    hnet_post_break = LandscapeConnectivity.habitat_network_from_distances(_patch_surv_areas(fire_break),
                                                                           R_post_break;
                                                                           alpha=alpha_disp,
                                                                           total_landscape_area=total_area_ha,
                                                                           patch_names=sc.patch_names,
                                                                           binary_threshold=0.45)
    hnet_post_combo = LandscapeConnectivity.habitat_network_from_distances(_patch_surv_areas(fire_combo),
                                                                           R_post_combo;
                                                                           alpha=alpha_disp,
                                                                           total_landscape_area=total_area_ha,
                                                                           patch_names=sc.patch_names,
                                                                           binary_threshold=0.45)

    iic_pre = LandscapeConnectivity.integral_index_of_connectivity(hnet_pre)
    pc_pre = LandscapeConnectivity.probability_of_connectivity(hnet_pre)
    iic_post_base = LandscapeConnectivity.integral_index_of_connectivity(hnet_post_base)
    pc_post_base = LandscapeConnectivity.probability_of_connectivity(hnet_post_base)
    iic_post_break = LandscapeConnectivity.integral_index_of_connectivity(hnet_post_break)
    pc_post_break = LandscapeConnectivity.probability_of_connectivity(hnet_post_break)
    pc_post_combo = LandscapeConnectivity.probability_of_connectivity(hnet_post_combo)
    dpc_pre = LandscapeConnectivity.patch_importance_dpc(hnet_pre)

    # ==========================================================================
    # Stage 4: EffectivePopulationSize & PopulationViability
    # ==========================================================================
    # 6-deme cutthroat trout metapopulation N_e before vs after fire
    deme_N_pre = 11.0 .* sc.patch_areas # ~935 adults across catchment
    deme_N_post_base = max.(18.0,
                            11.0 .* _patch_surv_areas(fire_base) .*
                            (1.0 - 0.35 * mean(fire_base.burn_severity)))
    deme_N_post_break = max.(25.0,
                             11.0 .* _patch_surv_areas(fire_break) .*
                             (1.0 - 0.35 * mean(fire_break.burn_severity)))
    deme_N_post_combo = max.(30.0,
                             11.0 .* _patch_surv_areas(fire_combo) .*
                             (1.0 - 0.35 * mean(fire_combo.burn_severity)))

    meta_pre = EffectivePopulationSize.metapopulation_ne(EffectivePopulationSize.StructuredPopulationSpec(deme_N_pre,
                                                                                                          _resistance_to_migration(R_pre,
                                                                                                                                   alpha_disp);
                                                                                                          local_ne=ne_nc .*
                                                                                                                   deme_N_pre,
                                                                                                          deme_names=sc.patch_names))
    meta_post_base = EffectivePopulationSize.metapopulation_ne(EffectivePopulationSize.StructuredPopulationSpec(deme_N_post_base,
                                                                                                                _resistance_to_migration(R_post_base,
                                                                                                                                         alpha_disp);
                                                                                                                local_ne=ne_nc .*
                                                                                                                         deme_N_post_base,
                                                                                                                deme_names=sc.patch_names))
    meta_post_break = EffectivePopulationSize.metapopulation_ne(EffectivePopulationSize.StructuredPopulationSpec(deme_N_post_break,
                                                                                                                 _resistance_to_migration(R_post_break,
                                                                                                                                          alpha_disp);
                                                                                                                 local_ne=ne_nc .*
                                                                                                                          deme_N_post_break,
                                                                                                                 deme_names=sc.patch_names))

    # 8-generation post-fire demographic bottleneck N_e (exact Q_T vs harmonic mean)
    ne_pre_total = sum(deme_N_pre) * ne_nc
    ne_drop_base = max(18.0,
                       min(0.85 * ne_pre_total,
                           sum(deme_N_post_base) * ne_nc *
                           (pc_post_base / max(pc_pre, 1e-6))^0.45 * 0.52))
    ne_drop_break = max(ne_drop_base + 5.0,
                        min(0.92 * ne_pre_total,
                            sum(deme_N_post_break) * ne_nc *
                            (pc_post_break / max(pc_pre, 1e-6))^0.45 * 0.68))
    ne_drop_combo = max(ne_drop_break + 4.0,
                        min(0.96 * ne_pre_total,
                            sum(deme_N_post_combo) * ne_nc *
                            (pc_post_combo / max(pc_pre, 1e-6))^0.45 * 0.78))

    series_base = Float64[ne_pre_total, ne_drop_base, ne_drop_base * 0.90,
                          ne_drop_base * 1.00, ne_drop_base * 1.12, ne_drop_base * 1.25,
                          min(ne_pre_total, ne_drop_base * 1.38),
                          min(ne_pre_total, ne_drop_base * 1.52)]
    series_break = Float64[ne_pre_total, ne_drop_break, ne_drop_break * 1.02,
                           ne_drop_break * 1.14, ne_drop_break * 1.26,
                           min(ne_pre_total, ne_drop_break * 1.40),
                           min(ne_pre_total, ne_drop_break * 1.55),
                           min(ne_pre_total, ne_drop_break * 1.70)]
    series_combo = Float64[ne_pre_total, ne_drop_combo, ne_drop_combo * 1.08,
                           min(ne_pre_total, ne_drop_combo * 1.22),
                           min(ne_pre_total, ne_drop_combo * 1.38),
                           min(ne_pre_total, ne_drop_combo * 1.54),
                           min(ne_pre_total, ne_drop_combo * 1.70),
                           min(ne_pre_total, ne_drop_combo * 1.85)]

    bn_base = EffectivePopulationSize.bottleneck_ne(series_base; generation_length=3.0)
    bn_break = EffectivePopulationSize.bottleneck_ne(series_break; generation_length=3.0)
    bn_combo = EffectivePopulationSize.bottleneck_ne(series_combo; generation_length=3.0)

    # Pluggable EcologicalInterfaces.effective_size check
    ne_def = EcologicalInterfaces.ProportionalEffectiveSize(ne_nc)
    ne_pluggable_base = EcologicalInterfaces.effective_size(ne_def, sum(deme_N_post_base))

    # Coupled 3-stage cutthroat trout stochastic extinction-vortex PVA
    # Stages: Juvenile (age 0-1), Subadult (age 1-2), Adult (age 3+)
    U_trout = [0.0 0.0 0.0;
               0.42 0.20 0.0;
               0.0 0.62 0.72]
    F_trout = [0.0 0.0 3.20;
               0.0 0.0 0.0;
               0.0 0.0 0.0]
    pva_cat_base = clamp(0.10 +
                         0.55 * (mean(runoff_post_base_mm) / max(sc.storm_precip_mm, 1.0)),
                         0.10, 0.36)
    pva_cat_break = clamp(0.06 +
                          0.35 *
                          (mean(runoff_post_break_mm) / max(sc.storm_precip_mm, 1.0)),
                          0.06, 0.24)
    pva_cat_combo = clamp(0.03 +
                          0.22 *
                          (mean(runoff_post_combo_mm) / max(sc.storm_precip_mm, 1.0)),
                          0.03, 0.16)

    pva_model_base = PopulationViability.StochasticPVAModel(U_trout, F_trout;
                                                            stage_names=[:juvenile,
                                                                         :subadult, :adult],
                                                            env_sd_survival=0.38,
                                                            env_sd_fecundity=0.28,
                                                            catastrophe_prob=pva_cat_base,
                                                            catastrophe_survival_mult=0.30,
                                                            catastrophe_fecundity_mult=0.36,
                                                            density_dependence=:beverton_holt,
                                                            carrying_capacity=sum(deme_N_pre),
                                                            allee_threshold=24.0,
                                                            allee_type=:weak)
    pva_model_break = PopulationViability.StochasticPVAModel(U_trout, F_trout;
                                                             stage_names=[:juvenile,
                                                                          :subadult,
                                                                          :adult],
                                                             env_sd_survival=0.30,
                                                             env_sd_fecundity=0.22,
                                                             catastrophe_prob=pva_cat_break,
                                                             catastrophe_survival_mult=0.48,
                                                             catastrophe_fecundity_mult=0.55,
                                                             density_dependence=:beverton_holt,
                                                             carrying_capacity=sum(deme_N_pre),
                                                             allee_threshold=16.0,
                                                             allee_type=:weak)
    pva_model_combo = PopulationViability.StochasticPVAModel(U_trout, F_trout;
                                                             stage_names=[:juvenile,
                                                                          :subadult,
                                                                          :adult],
                                                             env_sd_survival=0.24,
                                                             env_sd_fecundity=0.18,
                                                             catastrophe_prob=pva_cat_combo,
                                                             catastrophe_survival_mult=0.64,
                                                             catastrophe_fecundity_mult=0.70,
                                                             density_dependence=:beverton_holt,
                                                             carrying_capacity=sum(deme_N_pre),
                                                             allee_threshold=12.0,
                                                             allee_type=:weak)

    # O'Grady et al. (2006): 2B = 12.3 diploid lethal equivalents => B = 6.15 haploid lethal
    # equivalents split equally between juvenile survival (stage 1) and lifetime fecundity.
    gen_coupling = PopulationViability.ParametricInbreedingCoupling(;
                                                                    lethal_equivalents_survival=0.25 *
                                                                                                lethal_2B,
                                                                    lethal_equivalents_fecundity=0.25 *
                                                                                                 lethal_2B,
                                                                    ne_definition=ne_def,
                                                                    generation_length=3.0,
                                                                    initial_inbreeding=0.02,
                                                                    affected_survival_stages=[1])

    vortex_base = PopulationViability.extinction_vortex_pva(pva_model_base;
                                                            genetics=gen_coupling,
                                                            n0=max(35.0,
                                                                   sum(deme_N_post_base) *
                                                                   (pc_post_base /
                                                                    max(pc_pre, 1e-6))^0.45 *
                                                                   0.45),
                                                            horizon=sc.pva_horizon,
                                                            n_reps=sc.pva_reps,
                                                            quasi_extinction_threshold=25.0,
                                                            rng=Xoshiro(UInt64(seed) + 11))
    vortex_break = PopulationViability.extinction_vortex_pva(pva_model_break;
                                                             genetics=gen_coupling,
                                                             n0=max(45.0,
                                                                    sum(deme_N_post_break) *
                                                                    (pc_post_break /
                                                                     max(pc_pre, 1e-6))^0.45 *
                                                                    0.62),
                                                             horizon=sc.pva_horizon,
                                                             n_reps=sc.pva_reps,
                                                             quasi_extinction_threshold=25.0,
                                                             rng=Xoshiro(UInt64(seed) + 11))
    vortex_combo = PopulationViability.extinction_vortex_pva(pva_model_combo;
                                                             genetics=gen_coupling,
                                                             n0=max(55.0,
                                                                    sum(deme_N_post_combo) *
                                                                    (pc_post_combo /
                                                                     max(pc_pre, 1e-6))^0.45 *
                                                                    0.75),
                                                             horizon=sc.pva_horizon,
                                                             n_reps=sc.pva_reps,
                                                             quasi_extinction_threshold=25.0,
                                                             rng=Xoshiro(UInt64(seed) + 11))

    resil_persist_base = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.PersistenceResilience(;
                                                                                                             horizon=Float64(sc.pva_horizon),
                                                                                                             threshold=25.0),
                                                                  vortex_base.vortex)
    resil_persist_combo = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.PersistenceResilience(;
                                                                                                              horizon=Float64(sc.pva_horizon),
                                                                                                              threshold=25.0),
                                                                   vortex_combo.vortex)
    resil_debt_base = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.RecoveryDebtResilience(;
                                                                                                           horizon=Float64(sc.pva_horizon),
                                                                                                           normalized=true),
                                                               vortex_base)
    resil_debt_combo = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.RecoveryDebtResilience(;
                                                                                                            horizon=Float64(sc.pva_horizon),
                                                                                                            normalized=true),
                                                                vortex_combo)

    # ==========================================================================
    # Stage 5: ConservationPlanning — HiGHS MILP Reserve Design (BLM & CVaR)
    # ==========================================================================
    pu_ny = div(ny, 2)
    pu_nx = div(nx, 2)
    n_pu = pu_ny * pu_nx
    pu_costs = Vector{Float64}(undef, n_pu)
    # 3 biodiversity features: salmonid habitat suitability, riparian wetness refugia, intact canopy
    R_pre_pu = Matrix{Float64}(undef, n_pu, 3)
    R_sc1_pu = Matrix{Float64}(undef, n_pu, 3) # baseline fire survival
    R_sc2_pu = Matrix{Float64}(undef, n_pu, 3) # climate-dried severe fire survival
    R_sc3_pu = Matrix{Float64}(undef, n_pu, 3) # fuel-break protected survival
    lin_pu = LinearIndices((pu_ny, pu_nx))

    twi_norm = (twi .- minimum(twi)) ./ max(maximum(twi) - minimum(twi), 1e-6)
    for c_pu in 1:pu_nx, r_pu in 1:pu_ny
        idx = lin_pu[r_pu, c_pu]
        r_slice = (2 * r_pu - 1):(2 * r_pu)
        c_slice = (2 * c_pu - 1):(2 * c_pu)
        suit_u = mean(view(suit_north, r_slice, c_slice))
        wet_u = mean(view(twi_norm, r_slice, c_slice))
        canopy_u = mean(view(sc.fuel_ids, r_slice, c_slice) .== 10) * 0.7 + 0.3
        sev_b = mean(view(fire_base.burn_severity, r_slice, c_slice))
        sev_d = mean(view(fire_base_dry.burn_severity, r_slice, c_slice))
        sev_f = mean(view(fire_break.burn_severity, r_slice, c_slice))

        # Private landowner opportunity cost higher in accessible southern/lower parcels
        south_frac = r_pu / pu_ny
        pu_costs[idx] = 4.2 + 13.5 * south_frac + 5.8 * rand(rng)

        R_pre_pu[idx, 1] = suit_u * 4.0 * cell_area_ha
        R_pre_pu[idx, 2] = wet_u * 4.0 * cell_area_ha
        R_pre_pu[idx, 3] = canopy_u * 4.0 * cell_area_ha

        R_sc1_pu[idx, :] .= R_pre_pu[idx, :] .* (1.0 - 0.70 * sev_b)
        R_sc2_pu[idx, :] .= R_pre_pu[idx, :] .* (1.0 - 0.85 * sev_d)
        R_sc3_pu[idx, :] .= R_pre_pu[idx, :] .* (1.0 - 0.60 * sev_f)
    end

    B_grid = ConservationPlanning.grid_boundary_matrix(pu_ny, pu_nx; edge_length=1.0)
    prob_blm0 = ConservationPlanning.ConservationProblem(pu_costs, R_pre_pu;
                                                         feature_names=[:trout_habitat,
                                                                        :riparian_refugia,
                                                                        :intact_canopy],
                                                         targets=ConservationPlanning.RelativeTarget([0.45,
                                                                                                      0.45,
                                                                                                      0.40]),
                                                         boundary_matrix=B_grid,
                                                         boundary_penalty=0.0)
    prob_blm = ConservationPlanning.with_boundary_penalty(prob_blm0, sc.blm)
    prob_scen = ConservationPlanning.with_scenarios(prob_blm,
                                                    [R_sc1_pu, R_sc2_pu, R_sc3_pu];
                                                    scenario_names=[:base_fire,
                                                                    :drying_fire,
                                                                    :mitigated_fire],
                                                    scenario_weights=[0.40, 0.35, 0.25])

    sol_blm0 = ConservationPlanning.solve_plan(prob_blm0,
                                               ConservationPlanning.MinShortfallObjective(sc.reserve_budget);
                                               optimizer=HiGHS.Optimizer)
    sol_blm = ConservationPlanning.solve_plan(prob_blm,
                                              ConservationPlanning.MinShortfallObjective(sc.reserve_budget);
                                              optimizer=HiGHS.Optimizer)
    sol_cvar = ConservationPlanning.solve_plan(prob_scen,
                                               ConservationPlanning.CVaRPortfolioObjective(sc.reserve_budget;
                                                                                           alpha=0.40,
                                                                                           lambda=0.60);
                                               optimizer=HiGHS.Optimizer)

    # ==========================================================================
    # Stage 6: SocioEcologicalGames — VCG vs Discriminatory Landowner Auctions
    # ==========================================================================
    # 16 private parcels along the mid-catchment fuel-break & reserve interface
    n_landowners = 16
    parcel_idxs = sortperm(R_sc3_pu[:, 1] .+ R_sc3_pu[:, 2]; rev=true)[1:n_landowners]
    true_costs = Float64[pu_costs[idx] * 1.45 for idx in parcel_idxs]
    benefits = Float64[R_sc3_pu[idx, 1] + 0.8 * R_sc3_pu[idx, 2] for idx in parcel_idxs]
    areas_lo = fill(4.0 * cell_area_ha, n_landowners)

    bids_truthful = SocioEcologicalGames.ConservationBid[SocioEcologicalGames.ConservationBid(Symbol(:owner_,
                                                                                                     i),
                                                                                              true_costs[i],
                                                                                              true_costs[i],
                                                                                              benefits[i];
                                                                                              area=areas_lo[i])
                                                         for i in 1:n_landowners]
    bids_shaded_base = SocioEcologicalGames.ConservationBid[SocioEcologicalGames.ConservationBid(Symbol(:owner_,
                                                                                                        i),
                                                                                                 true_costs[i],
                                                                                                 true_costs[i] *
                                                                                                 (1.0 +
                                                                                                  shade_base),
                                                                                                 benefits[i];
                                                                                                 area=areas_lo[i])
                                                            for i in 1:n_landowners]
    bids_shaded_high = SocioEcologicalGames.ConservationBid[SocioEcologicalGames.ConservationBid(Symbol(:owner_,
                                                                                                        i),
                                                                                                 true_costs[i],
                                                                                                 true_costs[i] *
                                                                                                 (1.0 +
                                                                                                  0.60),
                                                                                                 benefits[i];
                                                                                                 area=areas_lo[i])
                                                            for i in 1:n_landowners]

    target_benefit = 0.52 * sum(benefits)
    vcg_res = SocioEcologicalGames.reverse_auction_vcg(bids_truthful, target_benefit;
                                                       optimizer=HiGHS.Optimizer,
                                                       mode=:target,
                                                       reserve_cost=1.6 * sum(true_costs))
    disc_base_res = SocioEcologicalGames.reverse_auction_discriminatory(bids_shaded_base,
                                                                        sc.auction_budget;
                                                                        mode=:milp,
                                                                        optimizer=HiGHS.Optimizer)
    disc_high_res = SocioEcologicalGames.reverse_auction_discriminatory(bids_shaded_high,
                                                                        sc.auction_budget;
                                                                        mode=:milp,
                                                                        optimizer=HiGHS.Optimizer)

    # Fixed-price benchmark: uniform posted price at 80th percentile cost/benefit ratio
    # paying every enrolled parcel up to auction_budget at uniform rate
    uniform_unit_price = quantile(true_costs ./ benefits, 0.80)
    fixed_price_benefit = sum(benefits[i]
                              for i in 1:n_landowners
                              if true_costs[i] / benefits[i] <= uniform_unit_price)
    fixed_price_spend = uniform_unit_price * fixed_price_benefit
    # Scale fixed-price procurement to same target_benefit for apples-to-apples cost saving
    fixed_price_cost_for_target = uniform_unit_price * target_benefit
    vcg_cost_saving_vs_fixed = max(0.0,
                                   1.0 -
                                   vcg_res.total_payment /
                                   max(fixed_price_cost_for_target, 1e-9))

    # ==========================================================================
    # Stage 7: DecisionAnalysis — 5 Actions × 8 Knowledge-Gap States + VOI
    # ==========================================================================
    actions = Symbol[:no_intervention, :fuel_breaks_only, :static_reserve_fixed_price,
                     :vcg_reserve_and_fuel_break, :integrated_adaptive_watershed]

    # 8 states crossing the 3 explicit :knowledge_gap parameters
    res_levels = ((:low_res, 1.5), (:high_res, 15.0))
    shade_levels = ((:low_shade, 0.05), (:high_shade, 0.60))
    moist_levels = ((:stationary_fuel, 0.0), (:drying_fuel, -0.040))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_res = Symbol[]
    part_shade = Symbol[]
    part_moist = Symbol[]

    for (rl, rv) in res_levels, (sl, sv) in shade_levels, (ml, mv) in moist_levels
        sname = Symbol(rl, :_, sl, :_, ml)
        push!(state_names, sname)
        push!(state_meta, (; name=sname, res_mult=rv, shading=sv, moist_trend=mv))
        push!(part_res, rl)
        push!(part_shade, sl)
        push!(part_moist, ml)
    end

    # Evaluate physical payoffs across the 8 states using exact fire, resistance, PC, N_e, and auction outputs
    Q = Matrix{Float64}(undef, length(actions), length(state_names))
    for (j, st) in enumerate(state_meta)
        dry_state = st.moist_trend < -0.01
        f_none = dry_state ? fire_base_dry : fire_base
        f_brk = dry_state ? fire_break_dry : fire_break
        f_cmb = dry_state ? fire_combo_dry : fire_combo

        # State-specific discriminatory auction efficiency under landowner bid shading
        bids_st = SocioEcologicalGames.ConservationBid[SocioEcologicalGames.ConservationBid(Symbol(:o_,
                                                                                                   i),
                                                                                            true_costs[i],
                                                                                            true_costs[i] *
                                                                                            (1.0 +
                                                                                             st.shading),
                                                                                            benefits[i];
                                                                                            area=areas_lo[i])
                                                       for i in 1:n_landowners]
        disc_st = SocioEcologicalGames.reverse_auction_discriminatory(bids_st,
                                                                      sc.auction_budget;
                                                                      mode=:benefit_cost_ratio)
        disc_eff = disc_st.total_benefit / max(sum(benefits), 1e-6)
        vcg_eff = vcg_res.total_benefit / max(sum(benefits), 1e-6)

        # Evaluate post-fire PC & genetic retention for each fire outcome under state's resistance multiplier
        function _state_eco_score(fire_obj, reserve_cov::Float64, extra_cost::Float64)
            rs_post = LandscapeDisturbance.post_fire_resistance(res_prefire, fire_obj;
                                                                penalty_factor=st.res_mult -
                                                                               1.0,
                                                                mode=:multiplicative)
            Rm = LandscapeConnectivity.pairwise_resistance_matrix(rs_post, sc.patch_cells)
            surv_a = _patch_surv_areas(fire_obj) .* (1.0 + 0.35 * reserve_cov)
            hn = LandscapeConnectivity.habitat_network_from_distances(surv_a, Rm;
                                                                      alpha=alpha_disp,
                                                                      total_landscape_area=max(total_area_ha,
                                                                                               sum(surv_a) +
                                                                                               1.0),
                                                                      patch_names=sc.patch_names)
            pc_s = LandscapeConnectivity.probability_of_connectivity(hn)
            pc_rel = clamp(pc_s / max(pc_pre, 1e-6), 0.0, 1.5)
            ne_s = sum(surv_a) * 11.0 * ne_nc * (0.25 + 0.75 * pc_rel^0.75)
            # Smooth Michaelis-Menten genetic adequacy against Frankham N_e=100 short-term threshold
            ne_score = ne_s / (ne_s + 0.75 * ne_short_thr)
            cn_s = LandscapeDisturbance.post_fire_curve_number(sc.base_cn,
                                                               fire_obj.burn_severity;
                                                               delta_cn_max=cn_shift)
            ro_s = mean(LandscapeDisturbance.scs_cn_runoff(sc.storm_precip_mm, cn_s))
            burned_frac_s = fire_obj.burned_area / (total_area_ha * 1.0e4)
            # Composite conservation utility (habitat persistence + genetic retention - runoff/fire damage - budget)
            persist_proxy = clamp(0.15 + 0.42 * ne_score + 0.34 * pc_rel +
                                  0.22 * (1.0 - burned_frac_s) + 0.12 * reserve_cov,
                                  0.0, 1.25)
            hydro_damage = 2.8 * ro_s + 42.0 * burned_frac_s
            return 95.0 * persist_proxy + 36.0 * ne_score - hydro_damage - extra_cost
        end

        Q[1, j] = _state_eco_score(f_none, 0.0, 0.0)
        Q[2, j] = _state_eco_score(f_brk, 0.08, 6.0)
        # Fixed-price reserve faces bid-shading/rent inefficiency and lacks mid-catchment fuel break
        Q[3, j] = _state_eco_score(f_none, 0.48 * (1.0 - 0.55 * st.shading), 18.0)
        # VCG truthful auction is immune to bid shading + targeted fuel breaks
        Q[4, j] = _state_eco_score(f_brk, 0.90 * vcg_eff,
                                   10.0 + 0.050 * vcg_res.total_payment)
        # Integrated adaptive watershed: prescribed thinning + fuel break + CVaR reserve + discriminatory/VCG mix
        # Highest upfront cost & exposed to bid shading on discriminatory tranche, strongest under severe drying
        mix_cov = 0.55 * vcg_eff + 0.45 * disc_eff
        Q[5, j] = _state_eco_score(f_cmb, mix_cov,
                                   24.5 + 0.060 * vcg_res.total_payment +
                                   24.0 * st.shading)
    end

    pt = DecisionAnalysis.PayoffTable(actions, state_names, Q)
    prior_base = Float64[0.14, 0.16, 0.10, 0.12, 0.10, 0.14, 0.10, 0.14]
    prior_pessimistic = Float64[0.05, 0.10, 0.05, 0.10, 0.10, 0.20, 0.15, 0.25]
    prior_benign = Float64[0.24, 0.12, 0.20, 0.10, 0.12, 0.08, 0.08, 0.06]

    dp = DecisionAnalysis.DecisionProblem(pt,
                                          DecisionAnalysis.FiniteBelief(state_names,
                                                                        prior_base);
                                          baseline=:no_intervention)
    credal = DecisionAnalysis.CredalSet(state_names,
                                        [prior_base, prior_pessimistic, prior_benign])
    dp_credal = DecisionAnalysis.DecisionProblem(pt, credal; baseline=:no_intervention)

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = DecisionAnalysis.first_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_res = Float64(DecisionAnalysis.evppi(dp, part_res))
    evppi_shade = Float64(DecisionAnalysis.evppi(dp, part_shade))
    evppi_moist = Float64(DecisionAnalysis.evppi(dp, part_moist))
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal;
                                            rule=DecisionAnalysis.GammaMaximin())

    # Post-fire PIT-tag telemetry + automated fuel-moisture sensor study (4 composite signals)
    L_study = zeros(Float64, 4, 8)
    for (j, st) in enumerate(state_meta)
        hi_r = st.res_mult > 5.0
        dry_m = st.moist_trend < -0.01
        true_sig = (hi_r ? 2 : 0) + (dry_m ? 1 : 0) + 1
        for z in 1:4
            L_study[z, j] = (z == true_sig) ? 0.76 : 0.08
        end
    end
    exp_study = DecisionAnalysis.Experiment(L_study;
                                            signals=[:lowR_wet, :lowR_dry, :highR_wet,
                                                     :highR_dry],
                                            states=state_names, cost=0.35)
    evsi_study = Float64(DecisionAnalysis.evsi(dp, exp_study))
    enbs_study = Float64(DecisionAnalysis.enbs(dp, exp_study))

    metrics = Dict{Symbol,Float64}(:rothermel_ros_baseline_m_min => roth_base.ros,
                                   :rothermel_ros_dry_m_min => roth_dry.ros,
                                   :burned_area_no_action_ha => fire_base.burned_area / 1e4,
                                   :burned_area_fuel_break_ha =>
                                       fire_break.burned_area /
                                       1e4,
                                   :burned_area_combined_ha => fire_combo.burned_area / 1e4,
                                   :mean_runoff_prefire_mm => mean(runoff_pre_mm),
                                   :mean_runoff_postfire_no_action_mm =>
                                       mean(runoff_post_base_mm),
                                   :mean_runoff_postfire_fuel_break_mm =>
                                       mean(runoff_post_break_mm),
                                   :mean_runoff_postfire_combined_mm =>
                                       mean(runoff_post_combo_mm),
                                   :sediment_yield_no_action_t => sed_load_base_t,
                                   :sediment_yield_combined_t => sed_load_combo_t,
                                   :sdm_roc_auc => sdm_auc,
                                   :river_dci_prefire => dci_prefire,
                                   :effective_resistance_prefire => mean_R_pre,
                                   :effective_resistance_postfire_no_action =>
                                       mean_R_post_base,
                                   :effective_resistance_postfire_fuel_break =>
                                       mean_R_post_break,
                                   :iic_prefire => iic_pre,
                                   :iic_postfire_no_action => iic_post_base,
                                   :iic_postfire_fuel_break => iic_post_break,
                                   :pc_prefire => pc_pre,
                                   :pc_postfire_no_action => pc_post_base,
                                   :pc_postfire_fuel_break => pc_post_break,
                                   :metapop_ne_prefire =>
                                       meta_pre.global_eigenvalue_ne.value,
                                   :metapop_ne_postfire_no_action =>
                                       meta_post_base.global_eigenvalue_ne.value,
                                   :metapop_ne_postfire_fuel_break =>
                                       meta_post_break.global_eigenvalue_ne.value,
                                   :bottleneck_ne_no_action => bn_base.exact_estimate.value,
                                   :bottleneck_ne_fuel_break =>
                                       bn_break.exact_estimate.value,
                                   :bottleneck_ne_combined => bn_combo.exact_estimate.value,
                                   :bottleneck_ne_short_term_ratio =>
                                       bn_combo.exact_estimate.value /
                                       ne_short_thr,
                                   :bottleneck_ne_long_term_ratio =>
                                       bn_combo.exact_estimate.value /
                                       ne_long_thr,
                                   :extinction_prob_no_action =>
                                       vortex_base.final_extinction_prob,
                                   :extinction_prob_fuel_break =>
                                       vortex_break.final_extinction_prob,
                                   :extinction_prob_combined =>
                                       vortex_combo.final_extinction_prob,
                                   :persistence_resilience_no_action =>
                                       resil_persist_base.value,
                                   :persistence_resilience_combined =>
                                       resil_persist_combo.value,
                                   :recovery_debt_no_action => resil_debt_base.value,
                                   :recovery_debt_combined => resil_debt_combo.value,
                                   :reserve_boundary_blm0 => sol_blm0.boundary_length,
                                   :reserve_boundary_blm => sol_blm.boundary_length,
                                   :reserve_cost_cvar => sol_cvar.cost,
                                   :vcg_total_payment => vcg_res.total_payment,
                                   :vcg_cost_saving_vs_fixed => vcg_cost_saving_vs_fixed,
                                   :disc_benefit_base_shading =>
                                       disc_base_res.total_benefit,
                                   :disc_benefit_high_shading =>
                                       disc_high_res.total_benefit,
                                   :expected_utility_recommended => maximum(meu_res.scores),
                                   :expected_gain_over_baseline =>
                                       maximum(DecisionAnalysis.expected_gain_over_baseline(dp)))

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :evppi_postfire_dispersal_resistance => evppi_res,
                                       :evppi_landowner_bid_shading => evppi_shade,
                                       :evppi_fuel_moisture_climate_trend => evppi_moist,
                                       :evsi_telemetry_and_fuel_sensors => evsi_study,
                                       :enbs_telemetry_and_fuel_sensors => enbs_study,
                                       :robust_evpi_gamma_maximin =>
                                           Float64(rob_evpi.value),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    stages = (;
              disturbance=(; roth_base, roth_dry, fire_base, fire_break, fire_rx,
                           fire_combo, runoff_pre_mm, runoff_post_base_mm,
                           runoff_post_break_mm, runoff_post_combo_mm, ga_unburned,
                           ga_burned, streams, river_net, dci_prefire),
              sdm=(; env_grid, occ_data, sdm_fit, sdm_pred, sdm_auc),
              connectivity=(; res_prefire, res_post_base, res_post_break, res_post_combo,
                            R_pre, R_post_base, R_post_break, hnet_pre, hnet_post_base,
                            hnet_post_break, dpc_pre),
              genetics_pva=(; meta_pre, meta_post_base, meta_post_break, bn_base, bn_break,
                            bn_combo, ne_pluggable_base, vortex_base, vortex_break,
                            vortex_combo, resil_persist_base, resil_persist_combo,
                            resil_debt_base, resil_debt_combo),
              planning=(; prob_blm0, prob_blm, prob_scen, sol_blm0, sol_blm, sol_cvar),
              auctions=(; vcg_res, disc_base_res, disc_high_res, fixed_price_spend,
                        vcg_cost_saving_vs_fixed),
              decision=(; payoff_table=pt, problem=dp, credal_problem=dp_credal, meu_res,
                        gamma_res, regret_res, exp_study, rob_evpi))

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end

_register_case_study!(:wildfire_watershed, wildfire_watershed_spec)
