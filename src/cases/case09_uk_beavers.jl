# ==============================================================================
# Case Study 09: UK Eurasian Beaver (Castor fiber) Reintroduction
# Catchment Hydrology, Dendritic Salmonid Connectivity, Founder Genetics,
# Wetland Biodiversity, Spatial Reach Prioritisation & PES Governance
# ==============================================================================

"""
    uk_beavers_spec() -> CaseStudySpec

Return the complete literature provenance ledger, package chain, and explicit knowledge-gap
register for **Case Study 09** (`09_uk_beaver_reintroduction`): UK Eurasian beaver
(*Castor fiber*) reintroduction across British river catchments (Knapdale Scottish Beaver
Trial, Tayside, River Otter Beaver Trial, and Natural England's 2025 A69 wild-release
licensing framework).
"""
function uk_beavers_spec()
    params = LiteratureParameter[LiteratureParameter(:peak_flow_attenuation_small_med,
                                                     "Peak storm discharge reduction (small-medium storms)",
                                                     0.30, 0.11, 0.49, "fraction",
                                                     :empirical,
                                                     ["Puttock2017", "Puttock2021",
                                                      "Brazier2020"],
                                                     "Devon enclosed site (13 dams) and Budleigh Brook, River Otter",
                                                     "Mean peak discharge reduced by 30 +/- 19% at Devon 13-dam site (Puttock2017); Budleigh Brook BACI showed 47% overall and 57% for >Q5 events, up to ~60% across 4 UK sites (Puttock2021)."),
                                 LiteratureParameter(:total_stormflow_reduction,
                                                     "Total storm discharge reduction across dam cascade",
                                                     0.34, 0.25, 0.43, "fraction",
                                                     :empirical,
                                                     ["Puttock2017"],
                                                     "Devon 13-dam enclosed headwater site",
                                                     "Mean 34 +/- 9% reduction in total stormflow volume across monitored storm events."),
                                 LiteratureParameter(:hydrograph_lag_increase,
                                                     "Peak rainfall-to-peak discharge lag time increase",
                                                     0.29, 0.08, 0.50, "fraction",
                                                     :empirical,
                                                     ["Puttock2017", "Puttock2021"],
                                                     "Devon 13-dam site and 4 English monitored catchments",
                                                     "Mean 29 +/- 21% increase in rainfall-to-peak lag time (Puttock2017); consistent lengthening across >1,000 storm events (Puttock2021)."),
                                 LiteratureParameter(:pond_sediment_storage_areal,
                                                     "Areal sediment trapped in beaver pond cascade",
                                                     71.40, 31.75, 111.05, "kg m^-2",
                                                     :empirical,
                                                     ["Puttock2018", "Puttock2017"],
                                                     "Devon 13-pond wetland (agricultural grassland catchment)",
                                                     "Total 101.53 +/- 16.24 t sediment stored across 13 ponds (normalised mean 71.40 +/- 39.65 kg m^-2); >70% originated from upstream intensively managed grassland."),
                                 LiteratureParameter(:pond_carbon_storage_total,
                                                     "Cumulative organic carbon stored in 13-pond cascade",
                                                     15.90, 13.40, 18.40, "t C", :empirical,
                                                     ["Puttock2018"],
                                                     "Devon 13-pond beaver wetland",
                                                     "15.90 +/- 2.50 t C (mean 14.74% total C concentration in pond sediments)."),
                                 LiteratureParameter(:pond_nitrogen_storage_total,
                                                     "Cumulative nitrogen stored in 13-pond cascade",
                                                     0.91, 0.76, 1.06, "t N", :empirical,
                                                     ["Puttock2018"],
                                                     "Devon 13-pond beaver wetland",
                                                     "0.91 +/- 0.15 t N (~910 kg N; mean 0.87% total N in pond sediments)."),
                                 LiteratureParameter(:wetland_plant_richness_gain,
                                                     "Plot-level wetland plant species richness increase (12 yr)",
                                                     0.46, 0.20, 1.48, "fraction",
                                                     :empirical,
                                                     ["Law2017", "Law2016",
                                                      "StringerGaywood2016"],
                                                     "Bamff Estate, Perthshire, Scotland (12 yr beaver engineering)",
                                                     "Mean plot plant species richness increased by 46% after 12 years; upper bound reflects cumulative site-scale species richness gain of 148% (Law2017); macroinvertebrate gamma diversity also increased (Law2016)."),
                                 LiteratureParameter(:fish_abundance_pool_gain,
                                                     "Local fish abundance increase in beaver dam pools",
                                                     0.37, 0.00, 0.50, "fraction",
                                                     :empirical,
                                                     ["Brazier2020", "Kemp2012"],
                                                     "River Otter Beaver Trial, Devon (brown trout / stream fish)",
                                                     "Beaver pools held 37% more fish than comparable un-dammed control reaches (Brazier2020); range spans neutral or negative local effects in meta-synthesis (Kemp2012)."),
                                 LiteratureParameter(:robt_dam_network_fraction,
                                                     "Fraction of catchment watercourse length impounded by dams",
                                                     0.003, 0.001, 0.010, "fraction",
                                                     :empirical,
                                                     ["Brazier2020", "Brazier2021"],
                                                     "River Otter catchment, Devon (594 km total watercourses)",
                                                     "28 dams impounded 1.9 km (0.3%) of the 594 km network in Oct 2019, confined to headwaters and minor tributaries rather than the main stem."),
                                 LiteratureParameter(:territory_length_mean,
                                                     "Mean linear watercourse length per active beaver territory",
                                                     3.0, 1.1, 6.8, "km", :empirical,
                                                     ["CampbellPalmer2021",
                                                      "CampbellPalmer2016"],
                                                     "Tayside and Forth catchments, Scotland",
                                                     "Mean ~3 km of water's edge (published range 1.1-6.8 km depending on density and riparian habitat quality; CampbellPalmer2021)."),
                                 LiteratureParameter(:mean_family_group_size,
                                                     "Mean individuals per active territory",
                                                     3.8, 3.0, 6.6,
                                                     "individuals territory^-1", :empirical,
                                                     ["CampbellPalmer2021",
                                                      "CampbellPalmer2016"],
                                                     "Tayside, Scotland (2020-2021 survey)",
                                                     "Standard survey multiplier 3.8 (251 territories x 3.8 = 954 beavers); observational Tayside studies recorded 5.0 +/- 1.6 (up to 6.6)."),
                                 LiteratureParameter(:knapdale_founder_count,
                                                     "Initial Knapdale Scottish Beaver Trial founder release size",
                                                     16.0, 12.0, 20.0, "individuals",
                                                     :empirical,
                                                     ["Gaywood2018", "Senn2014",
                                                      "Jones2009"],
                                                     "Knapdale Forest, Argyll (2009-2010 releases from Telemark, Norway)",
                                                     "16 Norwegian beavers (4 family groups) released in 2009-2010; narrow founder base later genetically reinforced with Tayside stock (CampbellPalmer2020); willow and aspen showed vigorous coppice regrowth (Jones2009)."),
                                 LiteratureParameter(:tayside_relatedness_fraction,
                                                     "Fraction of Tayside sample related at >= first-cousin level",
                                                     0.82, 0.65, 0.95, "fraction",
                                                     :empirical,
                                                     ["CampbellPalmer2020", "Senn2014"],
                                                     "Tayside population (n = 34 genotyped)",
                                                     "82% of sampled Tayside beavers were at least as closely related as first cousins, evidencing narrow Bavarian founder stock."),
                                 LiteratureParameter(:ne_wild_release_min_families,
                                                     "Statutory minimum unrelated founder families for English A69 licence",
                                                     3.0, 3.0, 6.0, "families",
                                                     :expert_elicitation,
                                                     ["NaturalEngland2025"],
                                                     "England A69 wild-release licensing framework (Feb 2025)",
                                                     "Regulatory floor of >= 3 unrelated GB-born families and >= 10-year management plan (NaturalEngland2025)."),
                                 LiteratureParameter(:extreme_flood_attenuation_100yr,
                                                     "Catchment-scale peak flow attenuation during extreme 1-in-100-year floods",
                                                     0.05, 0.00, 0.25, "fraction",
                                                     :knowledge_gap,
                                                     ["Puttock2021", "Brazier2021"],
                                                     "UK river catchments (unmeasured at extreme return period and main-stem scale)",
                                                     "Empirical UK monitoring covers headwater/tributary cascades over 1-5 yr windows (Puttock2021), not full-catchment 1-in-100-year events where storage saturates and dams may overtop or breach. Scoping prior interval only."),
                                 LiteratureParameter(:migratory_salmonid_cascade_passage,
                                                     "Net upstream/downstream passage probability of migratory salmonids across dense multi-dam cascades",
                                                     0.75, 0.30, 0.98, "probability",
                                                     :knowledge_gap,
                                                     ["Kemp2012", "Brazier2020",
                                                      "Brazier2021"],
                                                     "UK salmonid rivers (Salmo salar, Salmo trutta)",
                                                     "Individual sea trout were filmed leaping single ROBT dams at high flow (Brazier2020), but cumulative passage across multi-dam cascades under low autumn flows remains unquantified in UK rivers (Kemp2012). Scoping prior interval only."),
                                 LiteratureParameter(:ag_drainage_conflict_cost_per_terr,
                                                     "Annual agricultural drainage/flooding conflict and mitigation cost per lowland territory vs PES rate",
                                                     1200.0, 200.0, 5000.0,
                                                     "GBP territory^-1 yr^-1",
                                                     :knowledge_gap,
                                                     ["Auster2021", "Brazier2020",
                                                      "NaturalEngland2025"],
                                                     "Lowland UK arable and improved grassland catchments (Tay, Otter, prospective English releases)",
                                                     "Qualitative conflict drivers and mitigation tools (flow devices, buffer strips, licensed removal) are documented (Auster2021; CampbellPalmer2016), but standardised per-territory damage costs and break-even PES tariffs are absent. Scoping prior interval only."),
                                 LiteratureParameter(:uk_admixed_ne_trajectory_ratio,
                                                     "Effective-to-census size ratio (Ne/Nc) under multi-catchment Norwegian x Bavarian admixture",
                                                     0.25, 0.08, 0.50, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Senn2014", "CampbellPalmer2020",
                                                      "NaturalEngland2025"],
                                                     "Admixed GB beaver metapopulation",
                                                     "SNP surveys document historic European bottlenecks (Senn2014) and high Tayside relatedness (CampbellPalmer2020), but multi-generation Ne trajectories and outbreeding vs heterosis effects across GB catchments remain unmeasured. Scoping prior interval only.")]

    gaps = KnowledgeGap[KnowledgeGap(:beaver_extreme_flood_scale,
                                     :extreme_flood_attenuation_100yr,
                                     "Catchment-scale flood peak attenuation by beaver dam networks during extreme (1-in-100-year) storm events is empirically unmeasured in the UK (Puttock2021; Brazier2021).",
                                     "Over-crediting beaver natural flood management for extreme floods risks under-investing in complementary flood defences and eroding public trust after extreme flood damage.",
                                     "Credal interval [0.0, 0.25] with storm-return-period decay function and EVPI/EVPPI on extreme-event NFM valuation.",
                                     "Instrumented catchment-scale hydrological observatories across contrasting soils coupled with hydrodynamic flood-routing validation during >1-in-20-yr storm events.",
                                     :high),
                        KnowledgeGap(:beaver_salmonid_cascade,
                                     :migratory_salmonid_cascade_passage,
                                     "Long-term cumulative passage success of Atlantic salmon (Salmo salar) and sea trout (Salmo trutta) across dense multi-dam cascades under low-flow autumn migration windows is unquantified (Kemp2012; Brazier2020).",
                                     "If dense dam cascades impede spawner access to headwater redds during dry autumns, fisheries stakeholders may oppose A69 wild-release licences or demand widespread dam removal.",
                                     "Dendritic Connectivity Index (DCI_d / DCI_p) across multi-dam passability scenarios [0.30, 0.98] and EVSI for PIT-tag telemetry.",
                                     "Multi-year PIT-tag and acoustic telemetry tracking of migrating adult and smolt salmonids across dammed vs paired control UK tributaries across wet and dry autumns.",
                                     :high),
                        KnowledgeGap(:beaver_pes_conflict_economics,
                                     :ag_drainage_conflict_cost_per_terr,
                                     "Verified per-territory costs of lowland agricultural drainage disruption and the PES compensation rates needed to secure farmer acceptance are not established (Auster2021; NaturalEngland2025).",
                                     "Underfunded mitigation triggers unauthorised lethal control or breakdown of catchment governance; over-subsidy exhausts conservation budgets.",
                                     "Two-type adverse-selection PES contract screening menu, conflict bimatrix game, and VOI over conflict-cost interval [200, 5000] GBP/territory/yr.",
                                     "Longitudinal farm-scale economic audit of beaver mitigation costs (beaver deceivers, riparian buffer strips, crop-loss payouts) paired with discrete choice experiments across Defra ELMS / Countryside Stewardship pilots.",
                                     :high),
                        KnowledgeGap(:beaver_genetic_ne_admixture,
                                     :uk_admixed_ne_trajectory_ratio,
                                     "Long-term Ne trajectories, kinship drift, and fitness consequences of admixing Norwegian (Knapdale) and Bavarian (Tayside/Otter) lineages under the GB-born A69 sourcing rule are unknown (Senn2014; CampbellPalmer2020; NaturalEngland2025).",
                                     "Serial founder bottlenecks (82% first-cousin relatedness in Tayside) could depress juvenile survival or adaptive potential unless studbook-guided translocations maintain Ne.",
                                     "Pedigree kinship, bottleneck Ne, metapopulation Ne, and coupled EcoEvoPVAModel with assisted gene flow across founder-family counts (2-6 families).",
                                     "Multi-generation SNP-panel genomic monitoring (Beaver Trust studbook) tracking Ne, F_ROH, and reproductive success across reinforced vs isolated English and Scottish catchments.",
                                     :medium)]

    return CaseStudySpec(:uk_beavers,
                         "09_uk_beaver_reintroduction",
                         "UK Eurasian Beaver Reintroduction: Catchment Hydrology, Salmonid Connectivity, Founder Genetics & PES Governance",
                         "UK river catchments with Eurasian beaver (Castor fiber) reintroduction (Knapdale, Tayside, River Otter, English A69 wild releases)",
                         "Great Britain (Scotland and England: Argyll, Tay/Forth, Devon, Dorset)",
                         String["Natural England A69 wild-release framework (2025); UK Nature-Based Solutions & Catchment NFM"],
                         Symbol[:LandscapeDisturbance, :LandscapeConnectivity,
                                :EffectivePopulationSize,
                                :PopulationViability, :BiodiversityMetrics,
                                :ConservationPlanning,
                                :SocioEcologicalGames, :DecisionAnalysis],
                         Symbol[:QTLSim, :CategoricalEcology],
                         params,
                         gaps,
                         String["Auster2021", "Brazier2020", "Brazier2021",
                                "CampbellPalmer2016",
                                "CampbellPalmer2020", "CampbellPalmer2021", "Gaywood2018",
                                "Jones2009",
                                "Kemp2012", "Law2016", "Law2017", "NaturalEngland2025",
                                "Puttock2017",
                                "Puttock2018", "Puttock2021", "Senn2014",
                                "StringerGaywood2016"],
                         "End-to-end socio-ecological analysis of UK Eurasian beaver reintroduction integrating catchment SCS-CN/Green-Ampt storm runoff and dam attenuation, dendritic salmonid river connectivity (DCI_d/DCI_p), founder pedigree kinship and coupled eco-evolutionary PVA, wetland plant/macroinvertebrate diversity partitioning, HiGHS spatial reach prioritisation, landowner PES mechanism design, and decision analysis with EVPI/EVSI on extreme-flood, fish-passage, and agricultural-conflict knowledge gaps.")
end

function _case09_build_catchment_dem(ny::Int=18, nx::Int=18; cell_size::Float64=150.0)
    Z = Matrix{Float64}(undef, ny, nx)
    c_mid = (nx + 1) / 2.0
    for c in 1:nx, r in 1:ny
        # Upland north (r=1) draining to lowland south outlet (r=ny, c≈nx/2)
        north_elev = 140.0 * (ny - r) / (ny - 1)
        # Main central valley + two converging upper tributary valleys
        dist_main = abs(c - c_mid)
        trib_w = abs(c - (c_mid - 4.0 * max(0.0, (ny - r) / ny)))
        trib_e = abs(c - (c_mid + 4.0 * max(0.0, (ny - r) / ny)))
        valley = 8.0 * min(dist_main, 0.85 * trib_w + 1.5, 0.85 * trib_e + 1.5)
        Z[r, c] = 18.0 + north_elev + valley + 0.12 * dist_main^2
    end
    return LandscapeDisturbance.ElevationGrid(Z; cell_size=cell_size, crs="EPSG:27700")
end

function _case09_build_beaver_river(dam_pass_up::Float64, dam_pass_down::Float64;
                                    mitigated::Bool=false)
    # 9-reach dendritic Devon/Otter-like catchment (lengths in km; total = 45.0 km).
    # Reaches 1..4: upland headwaters (beaver dam cascades, high NFM & wetland value)
    # Reaches 5..6: mid tributaries (salmonid spawning corridors; partial damming)
    # Reaches 7..8: lowland agricultural tributaries (drainage conflict zone)
    # Reach 9: main-stem outlet (un-dammed per Brazier2020 0.3% headwater confinement)
    reach_names = Symbol[:headwater_nw, :headwater_ne, :headwater_sw, :headwater_se,
                         :mid_west, :mid_east, :lowland_arable_w, :lowland_arable_e,
                         :main_stem_outlet]
    lengths = Float64[4.2, 4.0, 3.8, 3.6, 6.0, 5.8, 5.2, 5.0, 7.4]
    edges = Tuple{Int,Int}[(1, 5), (2, 5), (3, 6), (4, 6),
                           (5, 7), (6, 8), (7, 9), (8, 9)]
    barrier_names = Symbol[:dam_nw, :dam_ne, :dam_sw, :dam_se,
                           :dam_mid_w, :dam_mid_e, :weir_low_w, :weir_low_e]
    # Beaver dams primarily sit on headwater & mid tributary junctions (edges 1..6);
    # edges 7..8 are lowland main-stem confluences (open or minor flow-device managed).
    pup = Float64[dam_pass_up, dam_pass_up, dam_pass_up, dam_pass_up,
                  mitigated ? min(0.98, dam_pass_up + 0.18) : sqrt(dam_pass_up),
                  mitigated ? min(0.98, dam_pass_up + 0.18) : sqrt(dam_pass_up),
                  0.98, 0.98]
    pdown = Float64[dam_pass_down, dam_pass_down, dam_pass_down, dam_pass_down,
                    mitigated ? min(0.99, dam_pass_down + 0.10) : sqrt(dam_pass_down),
                    mitigated ? min(0.99, dam_pass_down + 0.10) : sqrt(dam_pass_down),
                    0.99, 0.99]
    # Cost (GBP thousands) for flow devices / bypass channels / selective dam notching
    costs = Float64[3.5, 3.5, 3.2, 3.2, 4.8, 4.6, 6.0, 6.0]
    return LandscapeConnectivity.RiverNetwork(lengths, edges;
                                              reach_names=reach_names,
                                              outlet=:main_stem_outlet,
                                              passability_up=pup,
                                              passability_down=pdown,
                                              barrier_names=barrier_names,
                                              barrier_costs=costs)
end

function _case09_founder_pedigree(n_families::Int, admixed::Bool)
    # Build a 3-generation pedigree comparing narrow single-source bottleneck (2 families)
    # against Natural England A69 >= 3 unrelated families + genetic reinforcement.
    ids = Int[]
    sires = Int[]
    dams = Int[]
    gens = Int[]
    next_id = 1
    # Generation 0 founders: 2*n_families parents (mated pairs)
    pairs_g0 = Tuple{Int,Int}[]
    for _ in 1:n_families
        s = next_id
        next_id += 1
        d = next_id
        next_id += 1
        push!(ids, s, d)
        push!(sires, 0, 0)
        push!(dams, 0, 0)
        push!(gens, 0, 0)
        push!(pairs_g0, (s, d))
    end
    # Generation 1: 4 offspring per founder pair
    g1 = Int[]
    for (s, d) in pairs_g0
        for _ in 1:4
            push!(ids, next_id)
            push!(sires, s)
            push!(dams, d)
            push!(gens, 1)
            push!(g1, next_id)
            next_id += 1
        end
    end
    # Optional unrelated migrant founders entering at generation 1 under admixture
    if admixed
        for _ in 1:4
            push!(ids, next_id)
            push!(sires, 0)
            push!(dams, 0)
            push!(gens, 1)
            push!(g1, next_id)
            next_id += 1
        end
    end
    # Generation 2: pair individuals across G1 (close mating when narrow bottleneck,
    # distant/admixed cross-family mating when unrelated founders present)
    n1 = length(g1)
    g2 = Int[]
    for k in 1:2:(n1 - 1)
        s = g1[k]
        d = admixed ? g1[mod1(k + 5, n1)] : g1[mod1(k + 1, n1)]
        for _ in 1:2
            push!(ids, next_id)
            push!(sires, s)
            push!(dams, d)
            push!(gens, 2)
            push!(g2, next_id)
            next_id += 1
        end
    end
    # Generation 3: next cohort showing inbreeding accumulation under small founder count
    n2 = length(g2)
    for k in 1:2:(n2 - 1)
        s = g2[k]
        d = admixed ? g2[mod1(k + 7, n2)] : g2[mod1(k + 1, n2)]
        push!(ids, next_id)
        push!(sires, s)
        push!(dams, d)
        push!(gens, 3)
        next_id += 1
    end
    return EffectivePopulationSize.PedigreeData(ids, sires, dams; generation=gens)
end

"""
    uk_beavers_scenario(; storm_rain_small_mm=42.0, storm_rain_extreme_mm=120.0,
                        n_founder_families=4, pes_budget_k=14.0,
                        salmonid_passage_override=nothing,
                        extreme_attenuation_override=nothing,
                        conflict_cost_override=nothing) -> NamedTuple

Construct a typed scenario parameter bundle for **Case Study 09** (`uk_beavers`) anchored in
[`uk_beavers_spec`](@ref), with optional overrides for sensitivity and counterfactual sweeps
over storm magnitude, founder family count, salmonid dam passability, extreme-flood
attenuation, and lowland agricultural conflict cost.
"""
function uk_beavers_scenario(; storm_rain_small_mm::Real=42.0,
                             storm_rain_extreme_mm::Real=120.0,
                             n_founder_families::Integer=4,
                             pes_budget_k::Real=14.0,
                             salmonid_passage_override::Union{Nothing,Real}=nothing,
                             extreme_attenuation_override::Union{Nothing,Real}=nothing,
                             conflict_cost_override::Union{Nothing,Real}=nothing)
    spec = uk_beavers_spec()
    storm_rain_small_mm > 0 || throw(ArgumentError("storm_rain_small_mm must be positive"))
    storm_rain_extreme_mm >= storm_rain_small_mm ||
        throw(ArgumentError("storm_rain_extreme_mm must be >= storm_rain_small_mm"))
    n_founder_families >= 2 || throw(ArgumentError("n_founder_families must be >= 2"))
    pes_budget_k > 0 || throw(ArgumentError("pes_budget_k must be positive"))

    p_pass = salmonid_passage_override === nothing ?
             parameter_value(spec, :migratory_salmonid_cascade_passage) :
             Float64(salmonid_passage_override)
    p_ext = extreme_attenuation_override === nothing ?
            parameter_value(spec, :extreme_flood_attenuation_100yr) :
            Float64(extreme_attenuation_override)
    c_conf = conflict_cost_override === nothing ?
             parameter_value(spec, :ag_drainage_conflict_cost_per_terr) :
             Float64(conflict_cost_override)

    return (;
            spec=spec,
            storm_rain_small_mm=Float64(storm_rain_small_mm),
            storm_rain_extreme_mm=Float64(storm_rain_extreme_mm),
            n_founder_families=Int(n_founder_families),
            pes_budget_k=Float64(pes_budget_k),
            peak_attenuation_small=parameter_value(spec, :peak_flow_attenuation_small_med),
            stormflow_reduction=parameter_value(spec, :total_stormflow_reduction),
            lag_increase=parameter_value(spec, :hydrograph_lag_increase),
            sediment_storage_areal=parameter_value(spec, :pond_sediment_storage_areal),
            carbon_storage_total=parameter_value(spec, :pond_carbon_storage_total),
            nitrogen_storage_total=parameter_value(spec, :pond_nitrogen_storage_total),
            plant_richness_gain=parameter_value(spec, :wetland_plant_richness_gain),
            fish_pool_gain=parameter_value(spec, :fish_abundance_pool_gain),
            dam_network_fraction=parameter_value(spec, :robt_dam_network_fraction),
            territory_length_km=parameter_value(spec, :territory_length_mean),
            family_group_size=parameter_value(spec, :mean_family_group_size),
            knapdale_founders=parameter_value(spec, :knapdale_founder_count),
            tayside_relatedness=parameter_value(spec, :tayside_relatedness_fraction),
            min_a69_families=parameter_value(spec, :ne_wild_release_min_families),
            extreme_attenuation_100yr=p_ext,
            salmonid_passage=p_pass,
            conflict_cost_gbp=c_conf,
            ne_nc_ratio=parameter_value(spec, :uk_admixed_ne_trajectory_ratio),)
end

"""
    run_uk_beavers(; seed::Integer=2026, n_pva_reps::Integer=250,
                   kwargs...) -> CaseStudyResult

Execute the full 7-stage multi-package analysis for **Case Study 09** (UK Eurasian beaver
reintroduction):

1. Catchment DEM conditioning, stream delineation, SCS-CN storm runoff, Green–Ampt
   infiltration, and dam-cascade attenuation (`LandscapeDisturbance`).
2. Dendritic river connectivity (`DCI_d` and `DCI_p`) and optimal barrier/flow-device
   mitigation under the migratory salmonid passage trade-off (`LandscapeConnectivity`).
3. Founder pedigree kinship, bottleneck/metapopulation ``N_e``, and coupled eco-evolutionary
   PVA with genetic reinforcement (`EffectivePopulationSize`, `PopulationViability`).
4. Wetland plant and macroinvertebrate Hill-number alpha/beta/gamma diversity gains
   (`BiodiversityMetrics`).
5. Spatial reach prioritisation with directed river connectivity penalties via HiGHS MILP
   (`ConservationPlanning`, `HiGHS`).
6. Lowland agricultural drainage conflict game, asymmetric-information PES contract menu,
   and Nash bargaining (`SocioEcologicalGames`).
7. Multi-action decision analysis (`MaxExpectedUtility`, `MinimaxRegret`, `GammaMaximin`,
   `EAdmissible`) with exact EVPI, EVPPI, credal `robust_evpi`, and telemetry/gauge EVSI
   targeting the explicit UK beaver knowledge gaps (`DecisionAnalysis`).
"""
function run_uk_beavers(; seed::Integer=2026, n_pva_reps::Integer=250, kwargs...)
    sc = uk_beavers_scenario(; kwargs...)
    spec = sc.spec
    rng = Random.Xoshiro(seed)

    # ------------------------------------------------------------------
    # Stage 1: Catchment Hydrology & Beaver Dam Attenuation
    # ------------------------------------------------------------------
    dem = _case09_build_catchment_dem(18, 18; cell_size=150.0)
    dem_cond = LandscapeDisturbance.fill_depressions(dem; epsilon=1e-4)
    fdir = LandscapeDisturbance.flow_direction_d8(dem_cond)
    acc = LandscapeDisturbance.flow_accumulation(fdir)
    twi = LandscapeDisturbance.topographic_wetness_index(dem_cond, acc)
    stream_net = LandscapeDisturbance.delineate_streams(fdir, acc; threshold=12.0)

    # Spatially distributed SCS Curve Numbers: upland pasture (CN=74), lowland arable (CN=82)
    ny, nx = size(dem_cond)
    base_cn = Matrix{Float64}(undef, ny, nx)
    riparian_mask = falses(ny, nx)
    for c in 1:nx, r in 1:ny
        base_cn[r, c] = r <= div(ny, 2) ? 74.0 : 82.0
        # Riparian buffer + headwater beaver wetland cells along delineated upper streams
        if stream_net.stream_mask[r, c] && r <= round(Int, 0.72 * ny)
            riparian_mask[r, c] = true
        end
    end
    # Ensure non-empty riparian headwater cells
    if !any(riparian_mask)
        riparian_mask .= stream_net.stream_mask
    end

    ws_small = LandscapeDisturbance.WatershedRunoffProblem(dem_cond, base_cn;
                                                           rainfall_mm=sc.storm_rain_small_mm,
                                                           Ia_ratio=0.2)
    ws_extreme = LandscapeDisturbance.WatershedRunoffProblem(dem_cond, base_cn;
                                                             rainfall_mm=sc.storm_rain_extreme_mm,
                                                             Ia_ratio=0.2)
    buffer_act = LandscapeDisturbance.RiparianBufferAction(:beaver_riparian_buffers,
                                                           riparian_mask; cn_reduction=14.0,
                                                           min_cn=45.0, cost=18.0)

    prob_small_base = LandscapeDisturbance.DisturbanceManagementProblem(ws_small)
    prob_small_buf = EcologicalInterfaces.apply_action(prob_small_base, buffer_act)
    sim_small_base = EcologicalInterfaces.simulate(prob_small_base; rng=rng)
    sim_small_buf = EcologicalInterfaces.simulate(prob_small_buf; rng=rng)

    prob_ext_base = LandscapeDisturbance.DisturbanceManagementProblem(ws_extreme)
    prob_ext_buf = EcologicalInterfaces.apply_action(prob_ext_base, buffer_act)
    sim_ext_base = EcologicalInterfaces.simulate(prob_ext_base; rng=rng)
    sim_ext_buf = EcologicalInterfaces.simulate(prob_ext_buf; rng=rng)

    # Mechanistic Nash IUH + leaky-dam cascade storm hydrograph routing (Puttock 2017, 2021):
    # strong peak attenuation on small/moderate storms and nonlinear saturation on 1-in-100yr extremes.
    catchment_area_km2 = (ny * nx * dem_cond.dx * dem_cond.dy) / 1.0e6
    mean_cn_base = mean(base_cn)
    mean_cn_buf = mean(prob_small_buf.target.curve_number)
    hyet_weights = [0.02, 0.04, 0.07, 0.11, 0.16, 0.20, 0.16, 0.11, 0.06, 0.04, 0.02, 0.01]
    storm_hyet_small = sc.storm_rain_small_mm .* hyet_weights
    storm_hyet_extreme = sc.storm_rain_extreme_mm .* hyet_weights
    nash_uh = LandscapeDisturbance.NashUnitHydrograph(3.0, 1.5, 0.5)
    dam_cascade = LandscapeDisturbance.DamCascadeSpec(13, 3600.0, 0.85;
                                                      initial_fill_fraction=0.20,
                                                      sediment_trap_efficiency=0.55,
                                                      phosphorus_retention=0.45,
                                                      nitrogen_retention=0.35)
    storm_small_base = LandscapeDisturbance.simulate_storm_hydrograph(storm_hyet_small,
                                                                      mean_cn_base,
                                                                      catchment_area_km2,
                                                                      nash_uh)
    storm_small_beaver = LandscapeDisturbance.simulate_storm_hydrograph(storm_hyet_small,
                                                                        mean_cn_buf,
                                                                        catchment_area_km2,
                                                                        nash_uh;
                                                                        dams=dam_cascade)
    storm_extreme_base = LandscapeDisturbance.simulate_storm_hydrograph(storm_hyet_extreme,
                                                                        mean_cn_base,
                                                                        catchment_area_km2,
                                                                        nash_uh)
    storm_extreme_beaver = LandscapeDisturbance.simulate_storm_hydrograph(storm_hyet_extreme,
                                                                          mean_cn_buf,
                                                                          catchment_area_km2,
                                                                          nash_uh;
                                                                          dams=dam_cascade)

    peak_flow_base_small = storm_small_base.peak_natural_m3s
    peak_flow_beaver_small = storm_small_beaver.peak_attenuated_m3s
    peak_attenuation_realized_small = 1.0 -
                                      peak_flow_beaver_small /
                                      max(peak_flow_base_small, 1e-9)

    peak_flow_base_extreme = storm_extreme_base.peak_natural_m3s
    peak_flow_beaver_extreme = storm_extreme_beaver.peak_attenuated_m3s
    peak_attenuation_realized_extreme = 1.0 -
                                        peak_flow_beaver_extreme /
                                        max(peak_flow_base_extreme, 1e-9)

    # Green-Ampt soil infiltration: compacted grassland (K=4.5 mm/h) vs beaver wetland soil (K=18.0 mm/h)
    ga_grassland = LandscapeDisturbance.green_ampt_infiltration(3.0, 4.5, 110.0, 0.25, 16.0)
    ga_beaver_wetland = LandscapeDisturbance.green_ampt_infiltration(3.0, 18.0, 140.0, 0.35,
                                                                     16.0)

    # Live LandscapeDisturbance -> LandscapeConnectivity bridge on delineated stream network
    delineated_river = LandscapeDisturbance.hydrology_to_river_network(stream_net)
    delineated_dci_open = LandscapeConnectivity.dendritic_connectivity_index(delineated_river;
                                                                             mode=:diadromous)

    hydrology_stage = (;
                       dem=dem_cond,
                       stream_network=stream_net,
                       mean_twi=mean(twi),
                       sim_small_base=sim_small_base,
                       sim_small_buffered=sim_small_buf,
                       sim_extreme_base=sim_ext_base,
                       sim_extreme_buffered=sim_ext_buf,
                       nash_uh=nash_uh,
                       dam_cascade=dam_cascade,
                       storm_small_base=storm_small_base,
                       storm_small_beaver=storm_small_beaver,
                       storm_extreme_base=storm_extreme_base,
                       storm_extreme_beaver=storm_extreme_beaver,
                       peak_flow_base_small=peak_flow_base_small,
                       peak_flow_beaver_small=peak_flow_beaver_small,
                       peak_attenuation_small=peak_attenuation_realized_small,
                       peak_flow_base_extreme=peak_flow_base_extreme,
                       peak_flow_beaver_extreme=peak_flow_beaver_extreme,
                       peak_attenuation_extreme=peak_attenuation_realized_extreme,
                       ga_grassland_runoff_mm=ga_grassland.cumulative_runoff,
                       ga_wetland_runoff_mm=ga_beaver_wetland.cumulative_runoff,
                       sediment_trapped_kg_m2=sc.sediment_storage_areal,
                       carbon_stored_t=sc.carbon_storage_total,
                       nitrogen_stored_t=sc.nitrogen_storage_total,
                       delineated_dci_open=delineated_dci_open,)

    # ------------------------------------------------------------------
    # Stage 2: Dendritic River Connectivity & Migratory Salmonid Trade-off
    # ------------------------------------------------------------------
    river_open = _case09_build_beaver_river(1.0, 1.0; mitigated=true)
    # Per-dam upstream passability derived from cascade passage across 2 sequential dams
    per_dam_up = clamp(sqrt(sc.salmonid_passage), 0.25, 0.99)
    per_dam_down = clamp(0.5 + 0.5 * per_dam_up, 0.50, 0.995)
    river_dammed = _case09_build_beaver_river(per_dam_up, per_dam_down; mitigated=false)
    river_dry_autumn = _case09_build_beaver_river(sqrt(0.30), 0.72; mitigated=false)

    dci_d_open = LandscapeConnectivity.dendritic_connectivity_index(river_open;
                                                                    mode=:diadromous)
    dci_d_dammed = LandscapeConnectivity.dendritic_connectivity_index(river_dammed;
                                                                      mode=:diadromous)
    dci_p_dammed = LandscapeConnectivity.dendritic_connectivity_index(river_dammed;
                                                                      mode=:potamodromous)
    dci_d_dry_autumn = LandscapeConnectivity.dendritic_connectivity_index(river_dry_autumn;
                                                                          mode=:diadromous)

    # Optimal targeted bypass/notching on key mid-tributary dams within £10k budget
    barrier_prio = LandscapeConnectivity.barrier_removal_priority(river_dammed;
                                                                  mode=:diadromous,
                                                                  budget=10.0,
                                                                  method=:exact)
    river_mitigated = LandscapeConnectivity.remove_barriers(river_dammed,
                                                            barrier_prio.selected_barriers;
                                                            passability_up=0.96,
                                                            passability_down=0.99)
    dci_d_mitigated = LandscapeConnectivity.dendritic_connectivity_index(river_mitigated;
                                                                         mode=:diadromous)
    dci_p_mitigated = LandscapeConnectivity.dendritic_connectivity_index(river_mitigated;
                                                                         mode=:potamodromous)

    connectivity_stage = (;
                          river_open=river_open,
                          river_dammed=river_dammed,
                          river_mitigated=river_mitigated,
                          dci_d_open=dci_d_open,
                          dci_d_dammed=dci_d_dammed,
                          dci_p_dammed=dci_p_dammed,
                          dci_d_dry_autumn=dci_d_dry_autumn,
                          dci_d_mitigated=dci_d_mitigated,
                          dci_p_mitigated=dci_p_mitigated,
                          barrier_priority=barrier_prio,)

    # ------------------------------------------------------------------
    # Stage 3: Founder Genetics, Relatedness & Coupled Eco-Evo PVA
    # ------------------------------------------------------------------
    ped_narrow = _case09_founder_pedigree(2, false)
    ped_a69 = _case09_founder_pedigree(max(3, sc.n_founder_families), true)
    F_narrow = EffectivePopulationSize.pedigree_inbreeding(ped_narrow)
    F_a69 = EffectivePopulationSize.pedigree_inbreeding(ped_a69)
    K_narrow = EffectivePopulationSize.pedigree_kinship(ped_narrow)
    K_a69 = EffectivePopulationSize.pedigree_kinship(ped_a69)
    mean_F_gen3_narrow = mean(F_narrow[i]
                              for i in eachindex(F_narrow) if ped_narrow.generation[i] == 3)
    mean_F_gen3_a69 = mean(F_a69[i] for i in eachindex(F_a69) if ped_a69.generation[i] == 3)

    # Bottleneck Ne over 6 generations (generation time ~4 yr, ~24 yr establishment window)
    ne_traj_narrow = Float64[6.0, 9.0, 14.0, 20.0, 26.0, 32.0]
    ne_traj_a69 = Float64[14.0, 22.0, 34.0, 48.0, 62.0, 78.0]
    bn_narrow = EffectivePopulationSize.bottleneck_ne(ne_traj_narrow; generation_length=4.0)
    bn_a69 = EffectivePopulationSize.bottleneck_ne(ne_traj_a69; generation_length=4.0)

    # 3-catchment GB beaver metapopulation (Knapdale, Tayside, English A69 catchment)
    mig_isolated = [0.99 0.005 0.005; 0.005 0.99 0.005; 0.005 0.005 0.99]
    mig_studbook = [0.92 0.04 0.04; 0.03 0.94 0.03; 0.04 0.04 0.92]
    meta_iso = EffectivePopulationSize.metapopulation_ne(EffectivePopulationSize.StructuredPopulationSpec([40.0,
                                                                                                           954.0,
                                                                                                           50.0],
                                                                                                          mig_isolated;
                                                                                                          local_ne=[40.0,
                                                                                                                    954.0,
                                                                                                                    50.0] .*
                                                                                                                   sc.ne_nc_ratio,
                                                                                                          deme_names=[:knapdale,
                                                                                                                      :tayside,
                                                                                                                      :english_a69]))
    meta_stud = EffectivePopulationSize.metapopulation_ne(EffectivePopulationSize.StructuredPopulationSpec([40.0,
                                                                                                            954.0,
                                                                                                            50.0],
                                                                                                           mig_studbook;
                                                                                                           local_ne=[40.0,
                                                                                                                     954.0,
                                                                                                                     50.0] .*
                                                                                                                    sc.ne_nc_ratio,
                                                                                                           deme_names=[:knapdale,
                                                                                                                       :tayside,
                                                                                                                       :english_a69]))

    # 3-stage beaver demography (kit, subadult, breeding adult) calibrated to 3.8 ind/territory
    # (CampbellPalmer2020; ~2.9 kits/breeding pair -> ~1.45 kits per adult; adult survival ~0.88)
    U_beaver = [0.0 0.0 0.0;
                0.65 0.15 0.0;
                0.0 0.74 0.88]
    F_beaver = [0.0 0.0 1.45;
                0.0 0.0 0.0;
                0.0 0.0 0.0]
    pva_demo = PopulationViability.StochasticPVAModel(U_beaver, F_beaver;
                                                      stage_names=[:kit, :subadult, :adult],
                                                      demographic_stochasticity=true,
                                                      env_sd_survival=0.14,
                                                      env_sd_fecundity=0.18,
                                                      density_dependence=:beverton_holt,
                                                      carrying_capacity=140.0,
                                                      allee_threshold=4.0,
                                                      allee_type=:weak)
    # Initial narrow bottleneck with elevated inbreeding vs A69 assisted gene flow
    # (juvenile inbreeding depression on kit survival per O'Grady et al. 2006)
    eco_pva_narrow = PopulationViability.EcoEvoPVAModel(pva_demo;
                                                        lethal_equivalents_survival=3.2,
                                                        lethal_equivalents_fecundity=1.2,
                                                        ne_nc_ratio=sc.ne_nc_ratio,
                                                        generation_length=4.0,
                                                        initial_inbreeding=0.14,
                                                        affected_survival_stages=[1])
    agf_res = PopulationViability.assisted_gene_flow(eco_pva_narrow;
                                                     n0=[6, 5, 10],
                                                     horizon=40,
                                                     migrant_times=[4, 12, 22],
                                                     n_migrants=6,
                                                     migrant_stage=3,
                                                     outbreeding_penalty=0.03,
                                                     n_reps=Int(n_pva_reps),
                                                     quasi_extinction_threshold=6.0,
                                                     rng=Random.Xoshiro(hash((seed,
                                                                              :beaver_pva))))

    genetics_stage = (;
                      mean_F_gen3_narrow=mean_F_gen3_narrow,
                      mean_F_gen3_a69=mean_F_gen3_a69,
                      mean_kinship_narrow=mean(K_narrow),
                      mean_kinship_a69=mean(K_a69),
                      bottleneck_narrow=bn_narrow,
                      bottleneck_a69=bn_a69,
                      metapop_isolated=meta_iso,
                      metapop_studbook=meta_stud,
                      assisted_gene_flow=agf_res,)

    # ------------------------------------------------------------------
    # Stage 4: Wetland Plant & Macroinvertebrate Biodiversity Gains
    # ------------------------------------------------------------------
    # 6 stream reaches x 16 wetland plant & aquatic macroinvertebrate taxa:
    # Control channelised agricultural streams vs 12-yr beaver pond mosaics (Law2016, Law2017)
    comm_control = Float64[18 14 12 9 6 4 2 0 0 0 0 0 0 0 0 0;
                           20 12 10 8 5 3 0 1 0 0 0 0 0 0 0 0;
                           16 15 11 7 4 2 1 0 0 0 0 0 0 0 0 0;
                           22 11 9 6 5 0 2 1 0 0 0 0 0 0 0 0;
                           17 13 10 8 4 3 1 0 0 0 0 0 0 0 0 0;
                           19 12 11 7 6 2 0 0 1 0 0 0 0 0 0 0]
    # Beaver engineering boosts plot richness by ~46% and regional gamma via lentic-lotic mosaic
    comm_beaver = Float64[14 12 11 9 8 7 6 5 4 3 2 0 0 0 0 0;
                          12 11 10 8 7 6 5 4 3 0 5 4 3 0 0 0;
                          15 10 9 8 7 5 4 6 0 4 0 5 2 3 0 0;
                          11 10 8 9 6 7 5 0 5 3 4 0 3 4 2 0;
                          13 9 10 7 8 6 4 5 4 2 0 3 0 2 3 2;
                          12 10 9 8 6 5 5 4 3 4 3 2 2 0 2 3]
    div_control_q0 = BiodiversityMetrics.alpha_beta_gamma(comm_control, 0.0)
    div_beaver_q0 = BiodiversityMetrics.alpha_beta_gamma(comm_beaver, 0.0)
    div_control_q1 = BiodiversityMetrics.alpha_beta_gamma(comm_control, 1.0)
    div_beaver_q1 = BiodiversityMetrics.alpha_beta_gamma(comm_beaver, 1.0)
    beta_control = BiodiversityMetrics.baselga_multisite(comm_control; family=:sorensen)
    beta_beaver = BiodiversityMetrics.baselga_multisite(comm_beaver; family=:sorensen)
    richness_gain_realized = (div_beaver_q0.alpha - div_control_q0.alpha) /
                             div_control_q0.alpha

    biodiversity_stage = (;
                          control_q0=div_control_q0,
                          beaver_q0=div_beaver_q0,
                          control_q1=div_control_q1,
                          beaver_q1=div_beaver_q1,
                          beta_control=beta_control,
                          beta_beaver=beta_beaver,
                          richness_gain_realized=richness_gain_realized,)

    # ------------------------------------------------------------------
    # Stage 5: Spatial Reach Prioritisation (ConservationPlanning + HiGHS)
    # ------------------------------------------------------------------
    # Prioritise which of the 9 reaches to enrol into paid riparian buffer + beaver NFM zones
    # Costs in GBP thousands (lowland arable reaches 7..8 carry high drainage-conflict cost)
    conflict_k = sc.conflict_cost_gbp / 1000.0
    reach_costs = Float64[1.4, 1.5, 1.3, 1.6,
                          2.4, 2.5,
                          2.5 * conflict_k, 2.6 * conflict_k,
                          3.2 * conflict_k]
    # Features: [nfm_attenuation, sediment_carbon_trap, wetland_biodiversity, salmonid_refuge]
    reach_rep = Float64[0.24 0.22 0.20 0.14;
                        0.22 0.21 0.19 0.14;
                        0.21 0.19 0.18 0.13;
                        0.19 0.18 0.17 0.13;
                        0.08 0.10 0.11 0.18;
                        0.07 0.09 0.11 0.18;
                        0.02 0.04 0.06 0.05;
                        0.02 0.04 0.06 0.05;
                        0.01 0.02 0.04 0.12]
    W_river = LandscapeConnectivity.river_connectivity_weights(river_mitigated; decay=0.2,
                                                               transitive=true,
                                                               use_passability=true)
    cp_prob = ConservationPlanning.ConservationProblem(reach_costs, reach_rep;
                                                       unit_names=river_mitigated.reach_names,
                                                       feature_names=[:nfm_attenuation,
                                                                      :sediment_carbon_trap,
                                                                      :wetland_biodiversity,
                                                                      :salmonid_refuge],
                                                       targets=ConservationPlanning.RelativeTarget([0.60,
                                                                                                    0.55,
                                                                                                    0.55,
                                                                                                    0.50]),
                                                       connectivity_matrix=W_river,
                                                       connectivity_penalty=0.12)
    cp_sol = ConservationPlanning.solve_plan(cp_prob,
                                             ConservationPlanning.MinShortfallObjective(sc.pes_budget_k);
                                             optimizer=HiGHS.Optimizer)
    cp_irrep = ConservationPlanning.ferrier_irreplaceability(cp_prob)

    planning_stage = (;
                      problem=cp_prob,
                      solution=cp_sol,
                      irreplaceability=cp_irrep,
                      selected_reaches=cp_prob.unit_names[cp_sol.selected .> 0.5],
                      n_selected=count(>(0.5), cp_sol.selected),)

    # ------------------------------------------------------------------
    # Stage 6: Landowner Conflict Game & Asymmetric-Info PES Screening
    # ------------------------------------------------------------------
    # Ferraro (2008) adverse-selection PES menu separating upland grazing (low cost) vs
    # lowland arable (high cost) farmers around ag_drainage_conflict_cost_per_terr
    low_cost_unit = max(0.20, 0.45 * conflict_k)
    high_cost_unit = max(low_cost_unit + 0.50, 1.65 * conflict_k)
    pes_menu = SocioEcologicalGames.pes_contract_design(;
                                                        benefit_value=3.20,
                                                        low_cost=low_cost_unit,
                                                        high_cost=high_cost_unit,
                                                        prob_low=0.55,
                                                        cost_convexity=2.0)

    # Bimatrix game: Farmer (:coexist_buffer, :drain_remove) vs Agency (:pes_mitigation, :enforce_only)
    # Without PES, lowland farmers suffer drainage cost and rationally prefer :drain_remove.
    # With PES + buffer compensation, (:coexist_buffer, :pes_mitigation) becomes a Nash equilibrium.
    pes_transfer = 1.15 * conflict_k
    A_farmer = Float64[(pes_transfer-0.70 * conflict_k) (-conflict_k);
                       (0.10*conflict_k) (-0.35*conflict_k)]
    B_agency = Float64[(5.5-pes_transfer) 2.2;
                       (1.0-0.4 * pes_transfer) 1.4]
    conflict_game = SocioEcologicalGames.BimatrixGame(A_farmer, B_agency;
                                                      row_actions=[:coexist_buffer,
                                                                   :drain_remove],
                                                      col_actions=[:pes_mitigation,
                                                                   :enforce_only],
                                                      players=(:landowner,
                                                               :catchment_agency))
    nash_eqs = SocioEcologicalGames.pure_nash_equilibria(conflict_game)
    # Nash bargaining over catchment flood-avoidance & wetland surplus (GBP thousands/yr)
    bargaining = SocioEcologicalGames.nash_bargaining([0.0, 1.4],
                                                      Float64[0.0 1.4;
                                                              1.8 4.4;
                                                              2.6 3.9;
                                                              3.2 2.6];
                                                      weights=[0.45, 0.55],
                                                      player_names=[:landowner,
                                                                    :catchment_agency])

    governance_stage = (;
                        pes_menu=pes_menu,
                        conflict_game=conflict_game,
                        pure_nash=nash_eqs,
                        nash_bargaining=bargaining,)

    # ------------------------------------------------------------------
    # Stage 7: Multi-Action Decision Analysis & Knowledge-Gap VOI
    # ------------------------------------------------------------------
    actions = Symbol[:no_intervention,
                     :unmanaged_dispersal,
                     :licensed_wild_release,
                     :licensed_release_buffer_pes,
                     :licensed_release_pes_genetics]
    # 8 states = 2 (extreme flood attenuation) x 2 (salmonid passage) x 2 (conflict cost)
    ext_levels = ((:ext_low, 0.01), (:ext_high, 0.22))
    fish_levels = ((:fish_impeded, 0.35), (:fish_passable, 0.92))
    cost_levels = ((:cost_low, 0.45), (:cost_high, 3.80)) # GBP thousands / terr / yr

    states = Symbol[]
    part_ext = Symbol[]
    part_fish = Symbol[]
    part_cost = Symbol[]
    state_params = NamedTuple[]
    for (es, ev) in ext_levels, (fs, fv) in fish_levels, (cs, cv) in cost_levels
        push!(states, Symbol(es, "_", fs, "_", cs))
        push!(part_ext, es)
        push!(part_fish, fs)
        push!(part_cost, cs)
        push!(state_params, (; ext_att=ev, fish_pass=fv, cost_k=cv))
    end

    # Compute net catchment social value (GBP thousands/yr equivalent over 10-yr A69 horizon)
    # directly from the ecological stages above (Brazier2020 River Otter CBA scale):
    n_terr = 12.0
    small_nfm_val = 26.0 * peak_attenuation_realized_small
    biodiv_val = 14.0 * richness_gain_realized
    sed_nutr_val = 0.06 * sc.sediment_storage_areal + 0.20 * sc.carbon_storage_total
    pool_fish_bonus = 5.5 * sc.fish_pool_gain
    viability_narrow = 1.0 - agf_res.baseline.final_extinction_prob
    viability_rescued = 1.0 - agf_res.rescued.final_extinction_prob
    # A69 >=3 unrelated founder families achieves high baseline viability (~92% of rescued)
    # before ongoing studbook pulses push viability near 99% (NaturalEngland2025)
    viability_a69_base = 0.08 * viability_narrow + 0.92 * viability_rescued

    Q = Matrix{Float64}(undef, length(actions), length(states))
    for (j, st) in enumerate(state_params)
        ext_nfm = 105.0 * st.ext_att
        # Salmonid migration penalty when cascade passage is low (mitigated by flow devices/notching)
        salmon_pen_unmit = 42.0 * (1.0 - st.fish_pass)
        salmon_pen_mit = 10.0 * (1.0 - st.fish_pass)
        # Lowland agricultural conflict damage (mitigated by riparian buffers & PES)
        ag_dmg_unmit = n_terr * st.cost_k
        ag_dmg_pes = 0.34 * n_terr * st.cost_k

        # Action 1: No intervention (status quo, zero beaver engineering)
        Q[1, j] = 0.0
        # Action 2: Unmanaged dispersal (narrow relatedness, high conflict, unmitigated barriers)
        Q[2, j] = viability_narrow *
                  (0.85 * small_nfm_val + 0.70 * ext_nfm + 0.85 * biodiv_val +
                   0.80 * sed_nutr_val + pool_fish_bonus) -
                  salmon_pen_unmit - 0.85 * ag_dmg_unmit - 2.0
        # Action 3: Licensed wild release only (A69 >=3 families, no PES/buffers — cheap when conflict/barrier low)
        Q[3, j] = viability_a69_base *
                  (small_nfm_val + ext_nfm + biodiv_val + sed_nutr_val +
                   pool_fish_bonus) -
                  0.78 * salmon_pen_unmit - 0.75 * ag_dmg_unmit - 4.0
        # Action 4: Licensed wild release + riparian buffer strips + PES + fish-passage notching
        Q[4, j] = viability_a69_base *
                  (1.06 * small_nfm_val + 1.06 * ext_nfm + 1.10 * biodiv_val +
                   1.05 * sed_nutr_val + pool_fish_bonus) -
                  salmon_pen_mit - ag_dmg_pes - 14.5
        # Action 5: Licensed release + buffers + PES + ongoing studbook genetic supplementation
        Q[5, j] = viability_rescued *
                  (1.10 * small_nfm_val + 1.28 * ext_nfm + 1.15 * biodiv_val +
                   1.08 * sed_nutr_val + pool_fish_bonus) -
                  salmon_pen_mit - ag_dmg_pes - 19.6
    end

    # Baseline prior reflecting literature weights (p_ext_high=0.30, p_fish_pass=0.65, p_cost_high=0.45)
    prior_base = Float64[]
    prior_pessimistic = Float64[]
    prior_optimistic = Float64[]
    for (ei, _) in enumerate(ext_levels), (fi, _) in enumerate(fish_levels),
        (ci, _) in enumerate(cost_levels)
        pe_b = ei == 1 ? 0.70 : 0.30
        pf_b = fi == 1 ? 0.35 : 0.65
        pc_b = ci == 1 ? 0.55 : 0.45
        push!(prior_base, pe_b * pf_b * pc_b)

        pe_p = ei == 1 ? 0.90 : 0.10
        pf_p = fi == 1 ? 0.65 : 0.35
        pc_p = ci == 1 ? 0.25 : 0.75
        push!(prior_pessimistic, pe_p * pf_p * pc_p)

        pe_o = ei == 1 ? 0.45 : 0.55
        pf_o = fi == 1 ? 0.15 : 0.85
        pc_o = ci == 1 ? 0.80 : 0.20
        push!(prior_optimistic, pe_o * pf_o * pc_o)
    end

    payoff = DecisionAnalysis.PayoffTable(actions, states, Q)
    belief = DecisionAnalysis.FiniteBelief(states, prior_base)
    credal = DecisionAnalysis.CredalSet(states,
                                        [prior_base, prior_pessimistic, prior_optimistic])
    dp = DecisionAnalysis.DecisionProblem(payoff, belief; baseline=:no_intervention)
    dp_credal = DecisionAnalysis.DecisionProblem(payoff, credal; baseline=:no_intervention)

    res_meu = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    res_mmr = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())
    res_gmm = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    res_eadm = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.EAdmissible())

    evpi_total = DecisionAnalysis.evpi(dp)
    evppi_ext = DecisionAnalysis.evppi(dp, part_ext)
    evppi_fish = DecisionAnalysis.evppi(dp, part_fish)
    evppi_cost = DecisionAnalysis.evppi(dp, part_cost)
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal; rule=DecisionAnalysis.GammaMaximin())

    # Imperfect monitoring experiment: PIT-tag salmonid telemetry + farm economic audit (4 signals)
    L_mon = zeros(Float64, 4, length(states))
    for (j, (pf_lbl, pc_lbl)) in enumerate(zip(part_fish, part_cost))
        p_f_pos = pf_lbl === :fish_passable ? 0.92 : 0.08
        p_c_low = pc_lbl === :cost_low ? 0.90 : 0.10
        L_mon[1, j] = p_f_pos * p_c_low
        L_mon[2, j] = p_f_pos * (1.0 - p_c_low)
        L_mon[3, j] = (1.0 - p_f_pos) * p_c_low
        L_mon[4, j] = (1.0 - p_f_pos) * (1.0 - p_c_low)
    end
    exp_monitor = DecisionAnalysis.Experiment(L_mon;
                                              signals=[:pass_lowcost, :pass_highcost,
                                                       :impeded_lowcost, :impeded_highcost],
                                              states=states,
                                              cost=1.2)
    evsi_monitor = DecisionAnalysis.evsi(dp, exp_monitor)
    enbs_monitor = DecisionAnalysis.enbs(dp, exp_monitor)

    decision_stage = (;
                      payoff=payoff,
                      problem=dp,
                      credal_problem=dp_credal,
                      meu=res_meu,
                      minimax_regret=res_mmr,
                      gamma_maximin=res_gmm,
                      e_admissible=res_eadm,
                      experiment=exp_monitor,
                      robust_evpi=rob_evpi,)

    recommended = DecisionAnalysis.first_choice(res_meu)

    metrics = Dict{Symbol,Float64}(:peak_flow_attenuation_small =>
                                       peak_attenuation_realized_small,
                                   :peak_flow_attenuation_extreme =>
                                       peak_attenuation_realized_extreme,
                                   :peak_flow_base_small_m3s => peak_flow_base_small,
                                   :peak_flow_beaver_small_m3s => peak_flow_beaver_small,
                                   :dci_d_open => dci_d_open,
                                   :dci_d_dammed => dci_d_dammed,
                                   :dci_p_dammed => dci_p_dammed,
                                   :dci_d_dry_autumn => dci_d_dry_autumn,
                                   :dci_d_mitigated => dci_d_mitigated,
                                   :founder_ne_narrow => bn_narrow.exact_estimate.value,
                                   :founder_ne_a69 => bn_a69.exact_estimate.value,
                                   :metapop_ne_isolated =>
                                       meta_iso.global_eigenvalue_ne.value,
                                   :metapop_ne_studbook =>
                                       meta_stud.global_eigenvalue_ne.value,
                                   :extinction_prob_narrow =>
                                       agf_res.baseline.final_extinction_prob,
                                   :extinction_prob_rescued =>
                                       agf_res.rescued.final_extinction_prob,
                                   :plant_richness_control => div_control_q0.alpha,
                                   :plant_richness_beaver => div_beaver_q0.alpha,
                                   :gamma_diversity_control => div_control_q1.gamma,
                                   :gamma_diversity_beaver => div_beaver_q1.gamma,
                                   :planned_reaches_selected =>
                                       Float64(planning_stage.n_selected),
                                   :pes_regulator_welfare => pes_menu.regulator_welfare,
                                   :best_expected_utility => maximum(res_meu.scores))

    voi_summary = Dict{Symbol,Float64}(:evpi => Float64(evpi_total),
                                       :evppi_extreme_flood => Float64(evppi_ext),
                                       :evppi_salmonid_passage => Float64(evppi_fish),
                                       :evppi_conflict_cost => Float64(evppi_cost),
                                       :evsi_telemetry_audit => Float64(evsi_monitor),
                                       :enbs_telemetry_audit => Float64(enbs_monitor),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    return CaseStudyResult(spec,
                           recommended,
                           metrics,
                           (;
                            scenario=sc,
                            hydrology=hydrology_stage,
                            connectivity=connectivity_stage,
                            genetics=genetics_stage,
                            biodiversity=biodiversity_stage,
                            planning=planning_stage,
                            governance=governance_stage,
                            decision=decision_stage,),
                           voi_summary)
end

_register_case_study!(:uk_beavers, uk_beavers_spec)
