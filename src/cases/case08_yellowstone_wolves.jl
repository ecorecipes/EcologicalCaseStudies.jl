# Case Study 08: Yellowstone Grey Wolf (Canis lupus) Reintroduction
#
# Integrates EffectivePopulationSize, PopulationViability, FoodWebDynamics,
# CommunityMatrices, ResilienceCore, DynamicalResilience, SocioEcologicalGames,
# and DecisionAnalysis across founder-bottleneck genetics, NRM metapopulation
# gene flow, pack-structured viability, wolf-elk-bison-willow trophic structure,
# competing linear-cascade (Ripple-Beschta) vs hydrological-hysteresis (Hobbs 2024 /
# Marshall 2013) structural hypotheses, livestock conflict games, and VOI.

const _CASE08_KEY_CITATIONS = String["BangsFritts1996", "Smith2003", "Smith2020",
                                     "vonHoldt2008", "vonHoldt2010", "vonHoldt2024",
                                     "RippleBeschta2004", "RippleBeschta2012",
                                     "Kauffman2010", "Marshall2013", "Hobbs2024",
                                     "MacNulty2014", "MacNulty2020", "MuhlyMusiani2009",
                                     "Nyhus2005"]

const _CASE08_ACTIONS = Symbol[:wolf_protection_only, :boundary_harvest_compensation,
                               :nonlethal_corridor_protection,
                               :wolf_plus_bda_hydrological_restoration]

"""
    yellowstone_wolves_spec() -> CaseStudySpec

Return the complete literature-backed specification for Case Study 08
(`08_yellowstone_wolf_reintroduction`): the 30-year Yellowstone National Park and Northern
Rocky Mountains grey wolf (*Canis lupus*) reintroduction, spanning founder genetics and
metapopulation gene flow, pack-structured viability, multi-prey elk–bison–willow food-web
dynamics, competing linear trophic cascade versus incised-stream hydrological hysteresis
hypotheses, and livestock-conflict governance.

All 14 [`LiteratureParameter`](@ref) entries (10 `:empirical` and 4 `:knowledge_gap`) and
5 [`KnowledgeGap`](@ref) entries trace to verified primary sources in
`vignettes/references.bib`.
"""
function yellowstone_wolves_spec()
    params = LiteratureParameter[LiteratureParameter(:canadian_founders_total,
                                                     "Reintroduced grey wolf founders (1995-1996)",
                                                     31.0, 31.0, 41.0, "wolves", :empirical,
                                                     ["BangsFritts1996", "Smith2003",
                                                      "vonHoldt2008"],
                                                     "Yellowstone National Park (1995-1996 translocations)",
                                                     "14 Canadian wolves in 1995 + 17 in 1996 = 31 Canadian founders; upper bound 41 includes 10 orphaned Sawtooth Pack pups from Montana."),
                                 LiteratureParameter(:ynp_peak_wolf_count,
                                                     "Peak post-reintroduction YNP wolf census size",
                                                     174.0, 95.0, 174.0, "wolves",
                                                     :empirical, ["Smith2003", "Smith2020"],
                                                     "Yellowstone National Park wolf census",
                                                     "Peaked at 174 wolves in 2003 during expansion before equilibrating near 95-110 wolves as Northern Range elk declined."),
                                 LiteratureParameter(:northern_elk_pre_wolf,
                                                     "Pre-reintroduction Northern Range winter elk count",
                                                     19000.0, 15000.0, 19000.0, "elk",
                                                     :empirical,
                                                     ["Smith2003", "MacNulty2020",
                                                      "RippleBeschta2012"],
                                                     "Northern Yellowstone winter range (1994 baseline)",
                                                     "Historical pre-wolf peak ~19,000 elk prior to combined wolf, grizzly, cougar, and human-harvest declines."),
                                 LiteratureParameter(:pedigree_ne_nc_ratio,
                                                     "Pedigree effective-to-census population size ratio (Ne/Ng)",
                                                     0.29, 0.26, 0.33, "dimensionless",
                                                     :empirical, ["vonHoldt2008"],
                                                     "Yellowstone wolf pedigree (1995-2004; 200 wolves)",
                                                     "Ne/Ng = 0.29 (1995), 0.26 (2000), 0.33 (2004), sustained by inbreeding avoidance, male-biased dispersal, and subordinate breeding."),
                                 LiteratureParameter(:nrm_effective_migrants_gen,
                                                     "Minimum genetically effective migrants per generation (NRM)",
                                                     5.4, 2.0, 8.0, "migrants gen^-1",
                                                     :empirical, ["vonHoldt2010"],
                                                     "Northern Rocky Mountains (Greater Yellowstone, Central Idaho, NW Montana; 1995-2004)",
                                                     "Minimum 5.4 genetically effective migrants per generation documented across the three recovery areas during ESA protection."),
                                 LiteratureParameter(:founder_genome_retention_25yr,
                                                     "Pedigree founder-genome persistence after 25 years",
                                                     0.87, 0.85, 0.90, "proportion",
                                                     :empirical, ["vonHoldt2024"],
                                                     "Yellowstone National Park (25 yr, 7 generations, 152 nuclear families, 329 litters)",
                                                     ">87% of founder genomes persisted, aided by two Montana immigrants; breeders exhibit lower F_ROH and longer lifespan."),
                                 LiteratureParameter(:bison_opt_hunting_pack,
                                                     "Optimal cooperative wolf pack size hunting bison",
                                                     11.0, 9.0, 13.0, "wolves", :empirical,
                                                     ["MacNulty2014"],
                                                     "Yellowstone National Park predatory observations",
                                                     "Bison capture success plateaus near 9-13 wolves; elk are on average 3x easier to capture than bison."),
                                 LiteratureParameter(:elk_opt_hunting_pack,
                                                     "Optimal cooperative wolf pack size hunting elk",
                                                     4.0, 2.0, 6.0, "wolves", :empirical,
                                                     ["MacNulty2014"],
                                                     "Yellowstone National Park predatory observations",
                                                     "Elk capture success plateaus at 2-6 wolves, beyond which individual hunting effort declines (free-riding)."),
                                 LiteratureParameter(:willow_escape_height_m,
                                                     "Critical riparian willow height escaping winter elk browsing",
                                                     2.0, 1.8, 2.5, "m", :empirical,
                                                     ["Marshall2013", "Hobbs2024"],
                                                     "Northern Yellowstone riparian exclosure and dam-analogue experiments (10-20 yr)",
                                                     "Browsing reduction alone failed to lift willows past ~2 m on incised streams without restoring water tables via beaver-dam analogues."),
                                 LiteratureParameter(:nwu_annual_depredation_usd,
                                                     "Mean regional direct livestock depredation cost (1987-2003)",
                                                     11076.0, 5000.0, 25000.0, "USD yr^-1",
                                                     :empirical,
                                                     ["MuhlyMusiani2009", "Nyhus2005"],
                                                     "Northwestern USA (Idaho, Montana, Wyoming; 1987-2003)",
                                                     "Direct livestock losses averaged USD 11,076.49/yr and scaled linearly with wolf recovery; surplus sheep killing amplifies conflict."),
                                 LiteratureParameter(:behavioral_cascade_weight,
                                                     "Relative strength of behaviourally mediated landscape of fear vs density predation",
                                                     0.25, 0.00, 0.70, "dimensionless",
                                                     :knowledge_gap,
                                                     ["RippleBeschta2004",
                                                      "RippleBeschta2012", "Kauffman2010",
                                                      "Hobbs2024"],
                                                     "Unresolved trophic-cascade debate across Northern Yellowstone",
                                                     "RippleBeschta2004/2012 invoke behavioural fear cascades, whereas Kauffman2010 and Hobbs2024 find weak/absent behavioural cascades relative to density and hydrology."),
                                 LiteratureParameter(:riparian_hysteresis_barrier,
                                                     "Hydrological hysteresis barrier locking incised streams in grassland state",
                                                     0.65, 0.20, 0.95, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Marshall2013", "Hobbs2024"],
                                                     "Unresolved multi-decadal reversibility on Northern Range streams",
                                                     "Marshall2013 and Hobbs2024 establish alternative elk-grassland vs willow-beaver stable states; probability of spontaneous beaver recolonisation remains uncertain."),
                                 LiteratureParameter(:matrix_harvest_gene_flow,
                                                     "Future effective migration rate into YNP under adjacent state wolf hunting",
                                                     1.5, 0.2, 5.4, "migrants gen^-1",
                                                     :knowledge_gap,
                                                     ["vonHoldt2010", "vonHoldt2024",
                                                      "Smith2020"],
                                                     "Unmeasured post-2020 equilibrium across Montana, Wyoming, and Idaho boundaries",
                                                     "Post-delisting liberalised state hunting/trapping quotas may sharply depress the 5.4 migrants/gen documented during 1995-2004."),
                                 LiteratureParameter(:bison_switching_grazing_feedback,
                                                     "Strength of wolf prey-switching to bison and bison maintenance of grassland state",
                                                     0.35, 0.10, 0.75, "dimensionless",
                                                     :knowledge_gap,
                                                     ["MacNulty2014", "MacNulty2020",
                                                      "Hobbs2024"],
                                                     "Active multi-prey shift as Northern Range elk declined and bison expanded",
                                                     "Larger packs increasingly hunt bison, while expanding bison grazing/trampling may sustain the alternative grassland state.")]

    gaps = KnowledgeGap[KnowledgeGap(:wolf_fear_vs_density_cascade,
                                     :behavioral_cascade_weight,
                                     "Relative causal contribution of behaviourally mediated landscape of fear versus density-mediated elk reduction and multi-predator/climate drivers to woody plant recovery.",
                                     "Determines whether maintaining wolf presence alone suffices to trigger rapid riparian recovery or whether deep ungulate density drops plus hydrological action are required.",
                                     "Competing structural hypotheses (linear Ripple-Beschta vs bistable Hobbs-Marshall) evaluated via DecisionAnalysis evmi and EVPPI.",
                                     "Paired GPS-collar predation-risk maps, elk fine-scale foraging telemetry, and replicated aspen and willow demography across wolf-density and snow-depth gradients.",
                                     :high),
                        KnowledgeGap(:wolf_riparian_hysteresis,
                                     :riparian_hysteresis_barrier,
                                     "Degree of irreversibility (hysteresis) of incised-stream elk-grassland states and minimum beaver-dam analogue effort needed to flip Northern Range watersheds back to willow-beaver wetlands.",
                                     "If hysteresis locks incised channels below willow rooting water tables, wolf reintroduction alone cannot lift willows past 2 m — shifting optimal investment to concurrent hydrological restoration.",
                                     "DynamicalResilience 1D potential landscape (potential_1d), fold-bifurcation continuation (resilience_along), and Kramers escape times across barrier strengths.",
                                     "Watershed-scale BACI deployment of beaver-dam analogues and translocated beavers tracking piezometric water tables, willow height past 2 m, and channel aggradation over 10-20 years.",
                                     :high),
                        KnowledgeGap(:wolf_boundary_harvest_connectivity,
                                     :matrix_harvest_gene_flow,
                                     "Long-term genetically effective gene flow (Ne*m) into Yellowstone National Park across hunted and trapped state management zones in Montana, Wyoming, and Idaho.",
                                     "Sharp drops in effective migrants (Ne*m < 1 gen^-1) raise F_ST and accelerate autozygosity (F_ROH), eroding 25-year founder-genome retention and increasing extinction-vortex risk.",
                                     "EffectivePopulationSize 3-deme StructuredPopulationSpec (metapopulation_ne) and PopulationViability extinction_vortex_pva + genetic_rescue comparison.",
                                     "Continuous whole-genome pedigree monitoring of YNP packs paired with cross-boundary dispersal telemetry and genetic assignment of harvested wolves in adjacent management units.",
                                     :high),
                        KnowledgeGap(:wolf_bison_prey_switching,
                                     :bison_switching_grazing_feedback,
                                     "Long-term coupling between cooperative wolf pack size, bison hunting efficiency, and bison grazing/trampling maintenance of the alternative grassland state.",
                                     "Expanding bison herds buffer wolf packs against elk declines while substituting for elk browsing/trampling to keep riparian sites below willow escape height.",
                                     "4-species FoodWebDynamics ATN and CommunityMatrices wolf-elk-bison-willow press-sensitivity matrix plus bison-feedback scenario axis.",
                                     "Longitudinal pack-size-stratified winter kill-rate monitoring combined with bison-vs-elk selective exclosure trials along Northern Range streams.",
                                     :medium),
                        KnowledgeGap(:wolf_compensation_tolerance_gap, :structural,
                                     "Whether ex-post livestock depredation compensation improves rancher tolerance and reduces retaliatory harvest pressure relative to proactive non-lethal coexistence deterrence.",
                                     "Pure ex-post compensation fails to address surplus sheep-killing trauma and verification disputes, creating socio-ecological conflict that feeds back into state boundary harvest quotas.",
                                     "SocioEcologicalGames StackelbergGame (HiGHS Strong Stackelberg Equilibrium) and BimatrixGame pure Nash analysis comparing compensation vs non-lethal coexistence subsidies.",
                                     "Quasi-experimental evaluation of ranch-level non-lethal coexistence programmes versus compensation payouts measuring verified depredations and tolerance across Greater Yellowstone counties.",
                                     :high)]

    return CaseStudySpec(:yellowstone_wolves, "08_yellowstone_wolf_reintroduction",
                         "Yellowstone Grey Wolf (Canis lupus) Reintroduction",
                         "Reintroduced grey wolves (Canis lupus) interacting with elk (Cervus canadensis), American bison (Bison bison), riparian willows (Salix spp.), North American beavers (Castor canadensis), incised stream hydrology, and Greater Yellowstone ranching and state-harvest socio-ecological systems.",
                         "Yellowstone National Park, Northern Range (Wyoming/Montana), and the wider Northern Rocky Mountains metapopulation (Wyoming, Montana, Idaho, USA).",
                         String["ARIA Benchmark — 30-year empirical testbed for founder-bottleneck Ne, trophic rewilding, hydrological hysteresis / alternative stable states, and multi-stakeholder coexistence governance"],
                         Symbol[:EffectivePopulationSize, :PopulationViability,
                                :FoodWebDynamics, :CommunityMatrices, :DynamicalResilience,
                                :ResilienceCore, :SocioEcologicalGames, :DecisionAnalysis,
                                :EcologicalInterfaces],
                         Symbol[:CategoricalEcology, :QTLSim], params, gaps,
                         copy(_CASE08_KEY_CITATIONS),
                         "Evaluates the 30-year Yellowstone wolf reintroduction across EffectivePopulationSize founder-bottleneck and NRM metapopulation gene flow, pack-structured extinction-vortex and genetic-rescue PVA, 4-species wolf-elk-bison-willow community press sensitivity, DynamicalResilience bistable hydrological hysteresis (Hobbs 2024 / Marshall 2013 vs Ripple-Beschta), Stackelberg livestock-coexistence games, and VOI contrasting hydrological pilot monitoring against wolf density counts.")
end

"""
    yellowstone_wolves_scenario(; horizon=40, pva_reps=120,
                                  behavioral_cascade_weight=nothing,
                                  riparian_hysteresis_barrier=nothing,
                                  matrix_harvest_gene_flow=nothing,
                                  bison_switching_feedback=nothing) -> NamedTuple

Build a validated parameter configuration for Case Study 08 (`yellowstone_wolves`),
defaulting all 14 parameters to [`yellowstone_wolves_spec`](@ref) and allowing direct
overrides of the 4 unresolved `:knowledge_gap` parameters.
"""
function yellowstone_wolves_scenario(; horizon::Integer=40, pva_reps::Integer=120,
                                     behavioral_cascade_weight::Union{Nothing,Real}=nothing,
                                     riparian_hysteresis_barrier::Union{Nothing,Real}=nothing,
                                     matrix_harvest_gene_flow::Union{Nothing,Real}=nothing,
                                     bison_switching_feedback::Union{Nothing,Real}=nothing)
    spec = yellowstone_wolves_spec()
    H = Int(horizon)
    H >= 10 || throw(ArgumentError("horizon must be >= 10 years, got $horizon"))
    reps = Int(pva_reps)
    reps >= 20 || throw(ArgumentError("pva_reps must be >= 20, got $pva_reps"))

    fear_w = behavioral_cascade_weight === nothing ?
             parameter_value(spec, :behavioral_cascade_weight) :
             Float64(behavioral_cascade_weight)
    hyst = riparian_hysteresis_barrier === nothing ?
           parameter_value(spec, :riparian_hysteresis_barrier) :
           Float64(riparian_hysteresis_barrier)
    nem = matrix_harvest_gene_flow === nothing ?
          parameter_value(spec, :matrix_harvest_gene_flow) :
          Float64(matrix_harvest_gene_flow)
    bison_fb = bison_switching_feedback === nothing ?
               parameter_value(spec, :bison_switching_grazing_feedback) :
               Float64(bison_switching_feedback)

    (0.0 <= fear_w <= 1.0) ||
        throw(ArgumentError("behavioral_cascade_weight must lie in [0, 1]"))
    (0.0 <= hyst <= 1.0) ||
        throw(ArgumentError("riparian_hysteresis_barrier must lie in [0, 1]"))
    (0.05 <= nem <= 10.0) ||
        throw(ArgumentError("matrix_harvest_gene_flow must lie in [0.05, 10.0]"))
    (0.0 <= bison_fb <= 1.0) ||
        throw(ArgumentError("bison_switching_feedback must lie in [0, 1]"))

    return (; spec, horizon=H, pva_reps=reps,
            canadian_founders_total=parameter_value(spec, :canadian_founders_total),
            ynp_peak_wolf_count=parameter_value(spec, :ynp_peak_wolf_count),
            northern_elk_pre_wolf=parameter_value(spec, :northern_elk_pre_wolf),
            pedigree_ne_nc_ratio=parameter_value(spec, :pedigree_ne_nc_ratio),
            nrm_effective_migrants_gen=parameter_value(spec, :nrm_effective_migrants_gen),
            founder_genome_retention_25yr=parameter_value(spec,
                                                          :founder_genome_retention_25yr),
            bison_opt_hunting_pack=parameter_value(spec, :bison_opt_hunting_pack),
            elk_opt_hunting_pack=parameter_value(spec, :elk_opt_hunting_pack),
            willow_escape_height_m=parameter_value(spec, :willow_escape_height_m),
            nwu_annual_depredation_usd=parameter_value(spec, :nwu_annual_depredation_usd),
            behavioral_cascade_weight=fear_w, riparian_hysteresis_barrier=hyst,
            matrix_harvest_gene_flow=nem, bison_switching_grazing_feedback=bison_fb)
end

# Bistable Hobbs (2024) / Marshall (2013) incised-stream willow height ODE (W in metres):
#   dW/dt = s0 + r_w * W * (1 - W / K_w) - c_lock * W^2 / (h^2 + W^2)
# where c_lock = 0.22 * b_rel + 0.72 * hyst * (1 - bda_lift) + 0.22.
# For c_lock in (0.74, 1.00), two stable attractors exist (browsed grassland < 0.7 m and
# beaver-willow wetland > 2.1 m) separated by an unstable saddle!
function _case08_willow_hysteresis_rhs(u, p, t)
    W = u[1]
    c_lock = 0.22 * p.b_rel + 0.72 * p.hyst * (1.0 - p.bda_lift) + 0.22
    return [0.08 + 1.05 * W * (1.0 - W / 3.4) - c_lock * (W * W) / (0.1024 + W * W)]
end

# Competing linear Ripple-Beschta (2004, 2012) trophic cascade ODE (monostable):
# Willow height recovers directly past 2.0 m whenever wolf density + fear reduces browsing
# (no hydrological water-table lock-in, so BDA engineering adds no growth lift here).
function _case08_willow_linear_rhs(u, p, t)
    W = u[1]
    browse_mort = 0.88 * p.b_rel * (1.0 - 0.55 * p.fear_w)
    return [0.06 + 1.05 * W * (1.0 - W / 3.3) - browse_mort * W]
end

# Integrate 1D willow height via RK4 over 25 years from incised grassland W0 = 0.35 m.
function _case08_integrate_willow(rhs_fn, p; W0::Float64=0.35, years::Float64=25.0,
                                  dt::Float64=0.1)
    n_steps = round(Int, years / dt)
    w = W0
    for k in 1:n_steps
        t = (k - 1) * dt
        k1 = rhs_fn([w], p, t)[1]
        k2 = rhs_fn([max(0.0, w + 0.5 * dt * k1)], p, t + 0.5 * dt)[1]
        k3 = rhs_fn([max(0.0, w + 0.5 * dt * k2)], p, t + 0.5 * dt)[1]
        k4 = rhs_fn([max(0.0, w + dt * k3)], p, t + dt)[1]
        w = max(0.0, w + (dt / 6.0) * (k1 + 2.0 * k2 + 2.0 * k3 + k4))
    end
    return w
end

# Build 3-deme NRM metapopulation StructuredPopulationSpec given effective migrants into YNP.
function _case08_nrm_metapop(ne_m_ynp::Float64, ne_nc::Float64)
    # Demes: [:GYA_Yellowstone, :Central_Idaho, :NW_Montana]
    sizes = Float64[105.0, 260.0, 180.0]
    local_ne = ne_nc .* sizes
    # Backward migration fraction into YNP: m_ynp = min(0.40, ne_m_ynp / local_ne[1])
    m_ynp = clamp(ne_m_ynp / local_ne[1], 0.002, 0.40)
    m_other = clamp(0.65 * m_ynp, 0.002, 0.30)
    M = [1.0-m_ynp 0.55*m_ynp 0.45*m_ynp;
         0.35*m_other 1.0-m_other 0.65*m_other;
         0.35*m_other 0.65*m_other 1.0-m_other]
    return EffectivePopulationSize.StructuredPopulationSpec(sizes, M; local_ne=local_ne,
                                                            ploidy=2,
                                                            deme_names=[:GYA_Yellowstone,
                                                                        :Central_Idaho,
                                                                        :NW_Montana])
end

# Evaluate one (action, state) cell for DecisionAnalysis across structural & genetic uncertainty.
function _case08_evaluate_cell(action::Symbol, cascade_model::Symbol,
                               gene_flow_regime::Symbol, bison_feedback::Symbol, scen)
    # Action levers:
    # - wolf_density_index, corridor_nem_mult, bda_lift, ranch_conflict_cost, program_cost
    b_rel = 0.56
    bda_lift = 0.0
    nem_base = gene_flow_regime === :high_connectivity ? 5.0 : 0.45
    nem_eff = nem_base
    conflict_penalty = 0.0
    program_cost = 0.0

    if action === :wolf_protection_only
        b_rel = 0.55
        bda_lift = 0.0
        nem_eff = 1.05 * nem_base
        conflict_penalty = 14.0  # uncompensated depredation -> political backlash
        program_cost = 4.0
    elseif action === :boundary_harvest_compensation
        b_rel = 0.72  # higher boundary mortality shrinks packs & elk suppression
        bda_lift = 0.0
        nem_eff = 0.55 * nem_base
        conflict_penalty = 10.0  # ex-post compensation still leaves residual friction (Nyhus2005)
        program_cost = 10.0
    elseif action === :nonlethal_corridor_protection
        b_rel = 0.52
        bda_lift = 0.0
        nem_eff = max(2.2, 2.4 * nem_base)  # coexistence reduces retaliatory harvest -> corridor open
        conflict_penalty = 4.0
        program_cost = 15.0
    else # :wolf_plus_bda_hydrological_restoration
        b_rel = 0.52
        bda_lift = 0.80  # active beaver-dam analogues + beaver translocation raising water tables
        nem_eff = max(2.2, 2.2 * nem_base)
        conflict_penalty = 4.5
        program_cost = 32.0
    end

    # Expanding bison grazing/trampling substitutes for elk browsing (Hobbs2024; MacNulty2014)
    bison_add = bison_feedback === :strong_bison_grazing ? 0.16 : 0.03
    b_rel_eff = clamp(b_rel + bison_add, 0.25, 1.0)

    willow_final = if cascade_model === :linear_cascade
        p_lin = (; b_rel=b_rel_eff, fear_w=max(0.45, scen.behavioral_cascade_weight),
                 bda_lift)
        _case08_integrate_willow(_case08_willow_linear_rhs, p_lin; W0=0.35, years=25.0)
    else
        p_hys = (; b_rel=b_rel_eff, hyst=scen.riparian_hysteresis_barrier, bda_lift)
        _case08_integrate_willow(_case08_willow_hysteresis_rhs, p_hys; W0=0.35, years=25.0)
    end

    # Metapopulation genetic retention score via NRM F_ST
    mp = EffectivePopulationSize.metapopulation_ne(_case08_nrm_metapop(nem_eff,
                                                                       scen.pedigree_ne_nc_ratio))
    genetic_score = 24.0 * (1.0 - mp.fst)

    # Riparian wetland restoration reward (strong bonus for crossing 2.0 m escape threshold!)
    escape_bonus = willow_final >= scen.willow_escape_height_m ? 26.0 : 0.0
    riparian_score = 18.0 * willow_final + escape_bonus

    payoff = riparian_score + genetic_score - conflict_penalty - program_cost
    return (; action, willow_final, escaped_2m=willow_final >= scen.willow_escape_height_m,
            fst=mp.fst, global_ne=mp.global_eigenvalue_ne.value, payoff)
end

"""
    run_yellowstone_wolves(; seed=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 08 analysis for Yellowstone grey wolf reintroduction
across 4 management strategies (`:wolf_protection_only`, `:boundary_harvest_compensation`,
`:nonlethal_corridor_protection`, `:wolf_plus_bda_hydrological_restoration`), integrating:

1. `EffectivePopulationSize`: 7-generation founder bottleneck (`BangsFritts1996`,
   `vonHoldt2008`, `vonHoldt2024`) with pluggable `ProportionalEffectiveSize(0.29)` and
   `DemographicEffectiveSize`, plus 3-deme Northern Rocky Mountains metapopulation
   `StructuredPopulationSpec` contrasting ESA-era gene flow (`vonHoldt2010`, 5.4 migrants/gen)
   against post-delisting boundary harvest.
2. `PopulationViability`: 3-stage pack-structured wolf `StochasticPVAModel`,
   `extinction_vortex_pva` (with `ParametricInbreedingCoupling` and distemper/mange
   catastrophes), and `simulate_genetic_rescue`.
3. `FoodWebDynamics` & `CommunityMatrices`: 4-species Yellowstone wolf–elk–bison–willow
   food web (`ATNModel` + `GLVCommunity` + `sensitivity_matrix` / `press_sensitivity`).
4. `DynamicalResilience`: competing linear (`RippleBeschta2004`, `RippleBeschta2012`) vs
   bistable incised-stream hydrological-hysteresis (`Marshall2013`, `Hobbs2024`) models via
   `potential_1d`, `kramers_escape_time`, `steady_state`, `resilience_along` fold-bifurcation
   continuation, and discrete-map `fixed_point` / `map_jacobian`.
5. `SocioEcologicalGames` & `DecisionAnalysis`: agency–rancher `StackelbergGame`
   (`solve_stackelberg` with `HiGHS.Optimizer`) and `BimatrixGame`, plus 8-state multi-model
   `evmi`, `evpi`, `evppi`, and `evsi` contrasting BACI piezometer/BDA hydrological trials
   against winter wolf-density surveys.
"""
function run_yellowstone_wolves(; seed::Integer=2026, kwargs...)
    scen = yellowstone_wolves_scenario(; kwargs...)
    spec = scen.spec

    # Stage 1: EffectivePopulationSize — Founder bottleneck & NRM Metapopulation Ne
    # Empirical 7-generation YNP census sizes (~1995-2020, 3.6 yr/gen -> 25.2 yr; vonHoldt2024)
    ynp_census_7gen = Float64[scen.canadian_founders_total, 98.0, scen.ynp_peak_wolf_count,
                              136.0, 108.0, 99.0, 105.0]
    prop_def = EffectivePopulationSize.ProportionalEffectiveSize(scen.pedigree_ne_nc_ratio)
    demo_def = EffectivePopulationSize.DemographicEffectiveSize(; sex_ratio=0.5,
                                                                offspring_variance_ratio=2.4)
    ynp_ne_series = Float64[EcologicalInterfaces.effective_size(prop_def, N).value
                            for N in ynp_census_7gen]
    founder_bn = EffectivePopulationSize.bottleneck_ne(ynp_ne_series; generation_length=3.6)
    demo_est_105 = EcologicalInterfaces.effective_size(demo_def, 105.0)

    # 3-deme NRM metapopulation: ESA era (5.4 migrants/gen) vs liberalised boundary harvest (0.4/gen)
    meta_spec_esa = _case08_nrm_metapop(scen.nrm_effective_migrants_gen,
                                        scen.pedigree_ne_nc_ratio)
    meta_spec_harv = _case08_nrm_metapop(0.40, scen.pedigree_ne_nc_ratio)
    meta_esa = EffectivePopulationSize.metapopulation_ne(meta_spec_esa)
    meta_harv = EffectivePopulationSize.metapopulation_ne(meta_spec_harv)

    # Stage 2: PopulationViability — Pack-structured wolf PVA, extinction vortex, & genetic rescue
    # 3 stages: [:pup, :yearling, :breeding_adult]
    # Vital rates reproduce Yellowstone's rapid post-1995 expansion (31 -> 174 in 8 yr) under
    # protection vs chronic boundary-harvest vulnerability.
    U_prot = [0.0 0.0 0.0;
              0.72 0.0 0.0;
              0.0 0.80 0.84]
    F_prot = [0.0 0.0 2.30;
              0.0 0.0 0.0;
              0.0 0.0 0.0]
    pva_prot = PopulationViability.StochasticPVAModel(U_prot, F_prot;
                                                      stage_names=[:pup, :yearling,
                                                                   :breeding_adult],
                                                      demographic_stochasticity=true,
                                                      env_sd_survival=0.15,
                                                      env_sd_fecundity=0.18,
                                                      catastrophe_prob=0.06,
                                                      catastrophe_survival_mult=0.68,
                                                      density_dependence=:beverton_holt,
                                                      carrying_capacity=140.0)

    # Heavy boundary harvest reduces yearling & adult survival outside park borders
    U_harv = [0.0 0.0 0.0;
              0.60 0.0 0.0;
              0.0 0.64 0.70]
    pva_harv = PopulationViability.StochasticPVAModel(U_harv, F_prot;
                                                      stage_names=[:pup, :yearling,
                                                                   :breeding_adult],
                                                      demographic_stochasticity=true,
                                                      env_sd_survival=0.15,
                                                      env_sd_fecundity=0.18,
                                                      catastrophe_prob=0.06,
                                                      catastrophe_survival_mult=0.68,
                                                      density_dependence=:beverton_holt,
                                                      carrying_capacity=85.0)

    gen_coupling = PopulationViability.ParametricInbreedingCoupling(;
                                                                    lethal_equivalents_survival=3.14,
                                                                    affected_survival_stages=[1],
                                                                    ne_definition=prop_def,
                                                                    generation_length=3.6,
                                                                    initial_inbreeding=0.02)
    n0_wolves = Float64[12.0, 7.0, 12.0]  # 31 Canadian founders

    vortex_prot = PopulationViability.extinction_vortex_pva(pva_prot; genetics=gen_coupling,
                                                            n0=n0_wolves,
                                                            horizon=scen.horizon,
                                                            n_reps=scen.pva_reps,
                                                            quasi_extinction_threshold=10.0,
                                                            rng=Xoshiro(Int(seed) + 11))
    vortex_harv = PopulationViability.extinction_vortex_pva(pva_harv; genetics=gen_coupling,
                                                            n0=n0_wolves,
                                                            horizon=scen.horizon,
                                                            n_reps=scen.pva_reps,
                                                            quasi_extinction_threshold=10.0,
                                                            rng=Xoshiro(Int(seed) + 22))
    rescue_spec = PopulationViability.GeneticRescueSpec(pva_harv; genetics=gen_coupling,
                                                        n0=n0_wolves, horizon=scen.horizon,
                                                        n_reps=scen.pva_reps,
                                                        quasi_extinction_threshold=10.0,
                                                        pulse_size=4.0, frequency=4,
                                                        start_time=4, migrant_stage=3)
    rescue_res = PopulationViability.simulate_genetic_rescue(rescue_spec;
                                                             rng=Xoshiro(Int(seed) + 33))

    # Stage 3: FoodWebDynamics & CommunityMatrices — Wolf-Elk-Bison-Willow Food Web
    # Species order: [1: willow, 2: elk, 3: bison, 4: wolf]
    adj_ys = Bool[false false false false;
                  true false false false;
                  true false false false;
                  false true true false]
    fw_ys = FoodWebDynamics.FoodWeb(adj_ys)
    tls_ys = FoodWebDynamics.trophic_levels(fw_ys)
    atn_ys = FoodWebDynamics.scaled_atn(fw_ys; mass=[1.0, 220.0, 650.0, 45.0], K=18.0,
                                        hill=1.2)
    atn_comm, atn_conv = FoodWebDynamics.steady_community(atn_ys, [8.0, 3.0, 1.8, 0.6];
                                                          tmax=2000.0, window=50.0)
    atn_op = ResilienceCore.linearise(atn_comm)
    atn_res = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.AsymptoticResilience(),
                                                       atn_op)

    # CommunityMatrices explicit 4-guild interaction matrix (elk 3x easier to capture than bison; MacNulty2014)
    ys_taxa = ["Salix_willows", "Cervus_elk", "Bison_bison", "Canis_lupus"]
    A_ys = [-0.35 -0.18 -0.11 0.0;
            0.14 -0.18 -0.04 -0.42;
            0.09 -0.03 -0.16 -0.14;
            0.0 0.24 0.08 -0.32]
    r_ys = [1.20, 0.35, 0.22, -0.10]
    meta_ys = CommunityMatrices.MatrixMetadata(; taxa=ys_taxa,
                                               state_variables="scaled guild biomass",
                                               units="yr^-1",
                                               derivation="Yellowstone Northern Range 4-guild wolf-elk-bison-willow model")
    alpha_ys = CommunityMatrices.AlphaMatrix(A_ys, r_ys; meta=meta_ys)
    glv_ys = CommunityMatrices.GLVCommunity(alpha_ys, [0.10, 0.12, 0.08, 0.15];
                                            N0=[2.0, 2.0, 1.5, 0.8])
    glv_J_op = ResilienceCore.ContinuousJacobian(ResilienceCore.jacobian(glv_ys),
                                                 ResilienceCore.state(glv_ys))
    sens_mat = ResilienceCore.sensitivity_matrix(glv_J_op)
    press_sens = ResilienceCore.press_sensitivity(glv_J_op)
    wolf_to_willow_press = sens_mat[1, 4]  # positive indirect cascade from wolf press to willow

    # Stage 4: DynamicalResilience — Competing Linear Cascade vs Hydrological Hysteresis (Hobbs 2024)
    # 4A. Bistable Hobbs (2024) / Marshall (2013) incised-stream willow potential under wolf reintroduction alone
    p_wolf_incised = (; b_rel=0.55, hyst=scen.riparian_hysteresis_barrier, bda_lift=0.0)
    pot_wolf_incised = DynamicalResilience.potential_1d(_case08_willow_hysteresis_rhs,
                                                        [0.35], (0.0, 50.0), p_wolf_incised,
                                                        (0.02, 3.25); n=400, sigma=0.14)

    # 4B. Same bistable model with concurrent BDA hydrological restoration (water-table lift = 0.80)
    p_wolf_bda = (; b_rel=0.55, hyst=scen.riparian_hysteresis_barrier, bda_lift=0.80)
    pot_wolf_bda = DynamicalResilience.potential_1d(_case08_willow_hysteresis_rhs, [0.35],
                                                    (0.0, 50.0), p_wolf_bda, (0.02, 3.25);
                                                    n=400, sigma=0.14)

    # 4C. Natural-parameter continuation along BDA hydrological restoration (0.0 -> 1.0)
    # tracking the incised-grassland lower branch until the fold bifurcation destroys it!
    bda_grid = collect(range(0.0, 1.0; length=41))
    cont_bda = DynamicalResilience.resilience_along(_case08_willow_hysteresis_rhs, [0.30],
                                                    (0.0, 50.0), p_wolf_incised,
                                                    (p, v) -> (; p.b_rel, p.hyst,
                                                               bda_lift=v), bda_grid)
    fold_bda_est = cont_bda.transition === nothing ? NaN : cont_bda.transition.estimate

    # 4D. 25-year willow recovery comparison from incised grassland W0 = 0.35 m:
    # Linear Ripple-Beschta (wolf only) vs Hobbs-Marshall hysteresis (wolf only) vs Wolf + BDA
    w_linear_wolf = _case08_integrate_willow(_case08_willow_linear_rhs,
                                             (; b_rel=0.55, fear_w=0.55, bda_lift=0.0);
                                             W0=0.35, years=25.0)
    w_hyst_wolf = _case08_integrate_willow(_case08_willow_hysteresis_rhs, p_wolf_incised;
                                           W0=0.35, years=25.0)
    w_hyst_bda = _case08_integrate_willow(_case08_willow_hysteresis_rhs, p_wolf_bda;
                                          W0=0.35, years=25.0)

    # Discrete annual willow map fixed_point & map_jacobian verification (SciML-free DynamicalResilience API)
    annual_map_wolf = u -> [clamp(u[1] +
                                  0.25 * _case08_willow_hysteresis_rhs(u, p_wolf_incised,
                                                                       0.0)[1], 0.01, 3.4)]
    fp_low = DynamicalResilience.fixed_point(annual_map_wolf, [0.30])
    fp_low_stable = DynamicalResilience.isstable(fp_low.jacobian)

    # Stage 5A: SocioEcologicalGames — Agency (Leader) vs Rancher Constituency (Follower) Conflict Game
    # Leader actions: [:ex_post_compensation, :nonlethal_coexistence_subsidy, :boundary_harvest_buffer]
    # Follower actions: [:cooperate_tolerance, :political_harvest_lobby, :retaliatory_removal]
    U_agency = [62.0 38.0 24.0;   # ex-post compensation (Nyhus2005: low cooperation incentive)
                84.0 54.0 34.0;   # proactive non-lethal coexistence subsidy (range riders, fladry)
                58.0 46.0 32.0]   # boundary harvest buffer
    U_rancher = [52.0 64.0 58.0;  # under compensation alone, lobbying/harvest beats tolerance
                 76.0 62.0 44.0;  # under non-lethal coexistence subsidy, cooperation is strictly best!
                 60.0 66.0 48.0]  # under boundary harvest buffer, lobbying still beats tolerance
    leader_acts = [:ex_post_compensation, :nonlethal_coexistence_subsidy,
                   :boundary_harvest_buffer]
    follower_acts = [:cooperate_tolerance, :political_harvest_lobby, :retaliatory_removal]
    stack_game = SocioEcologicalGames.StackelbergGame(U_agency, U_rancher;
                                                      leader_actions=leader_acts,
                                                      follower_actions=follower_acts)
    sse_sol = SocioEcologicalGames.solve_stackelberg(stack_game; optimizer=HiGHS.Optimizer)
    sse_pure = SocioEcologicalGames.solve_stackelberg_pure(stack_game)
    bimat = SocioEcologicalGames.BimatrixGame(U_agency, U_rancher; row_actions=leader_acts,
                                              col_actions=follower_acts,
                                              players=(:wildlife_agency, :ranchers))
    pure_nash = SocioEcologicalGames.pure_nash_equilibria(bimat)

    # Stage 5B: DecisionAnalysis across 8 joint structural/genetic/bison states
    casc_levels = [:linear_cascade, :hysteresis_locked]
    gene_levels = [:high_connectivity, :harvest_isolated]
    bis_levels = [:weak_bison_grazing, :strong_bison_grazing]

    state_labels = Symbol[]
    part_casc = Symbol[]
    part_gene = Symbol[]
    part_bis = Symbol[]
    state_tuples = Tuple{Symbol,Symbol,Symbol}[]
    for c in casc_levels, g in gene_levels, b in bis_levels
        push!(state_labels, Symbol(c, :_, g, :_, b))
        push!(part_casc, c)
        push!(part_gene, g)
        push!(part_bis, b)
        push!(state_tuples, (c, g, b))
    end

    n_act = length(_CASE08_ACTIONS)
    n_st = length(state_labels)
    Q = Matrix{Float64}(undef, n_act, n_st)
    for (j, (cm, gf, bf)) in enumerate(state_tuples)
        for (i, a) in enumerate(_CASE08_ACTIONS)
            Q[i, j] = _case08_evaluate_cell(a, cm, gf, bf, scen).payoff
        end
    end

    # Prior reflecting post-Hobbs (2024) weight (0.60 hysteresis, 0.40 linear cascade)
    prior_probs = Float64[(part_casc[j] === :hysteresis_locked ? 0.60 : 0.40) *
                          (part_gene[j] === :harvest_isolated ? 0.55 : 0.45) *
                          (part_bis[j] === :strong_bison_grazing ? 0.50 : 0.50)
                          for j in 1:n_st]
    prior_probs ./= sum(prior_probs)

    pt = DecisionAnalysis.PayoffTable(_CASE08_ACTIONS, state_labels, Q)
    dp = DecisionAnalysis.DecisionProblem(pt,
                                          DecisionAnalysis.FiniteBelief(state_labels,
                                                                        prior_probs);
                                          baseline=:wolf_protection_only)
    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    mmr_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    # Structural EVMI contrasting Linear Ripple-Beschta vs Hysteresis Hobbs-Marshall models
    lin_cols = findall(==(:linear_cascade), part_casc)
    hys_cols = findall(==(:hysteresis_locked), part_casc)
    dp_linear = DecisionAnalysis.restrict_scenarios(dp, state_labels[lin_cols])
    dp_hyst = DecisionAnalysis.restrict_scenarios(dp, state_labels[hys_cols])
    evmi_cascade = DecisionAnalysis.evmi([dp_linear, dp_hyst], [0.40, 0.60])

    evpi_val = DecisionAnalysis.evpi(dp)
    evppi_casc = DecisionAnalysis.evppi(dp, part_casc)
    evppi_gene = DecisionAnalysis.evppi(dp, part_gene)
    evppi_bis = DecisionAnalysis.evppi(dp, part_bis)

    # Experiment 1: Winter wolf-density & scat count survey — observes wolf abundance / bison kills
    # rather than incised-stream hydrological barrier (low EVSI for the BDA investment choice!)
    L_wolf_census = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_high = part_bis[j] === :strong_bison_grazing ? 0.72 : 0.28
        L_wolf_census[1, j] = 1.0 - p_high
        L_wolf_census[2, j] = p_high
    end
    exp_wolf_census = DecisionAnalysis.Experiment(L_wolf_census;
                                                  signals=[:elk_dominated_kills,
                                                           :bison_switching_kills],
                                                  states=state_labels, cost=0.8)

    # Experiment 2: BACI piezometer + beaver-dam analogue willow pilot (Marshall2013; Hobbs2024)
    # directly tests whether incised-stream hydrology blocks willow escape past 2 m!
    L_hydro_pilot = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_locked = part_casc[j] === :hysteresis_locked ? 0.90 : 0.10
        L_hydro_pilot[1, j] = 1.0 - p_locked
        L_hydro_pilot[2, j] = p_locked
    end
    exp_hydro_pilot = DecisionAnalysis.Experiment(L_hydro_pilot;
                                                  signals=[:willow_escapes_without_bda,
                                                           :water_table_limited_lockin],
                                                  states=state_labels, cost=1.5)

    evsi_wolf_census = DecisionAnalysis.evsi(dp, exp_wolf_census)
    evsi_hydro_pilot = DecisionAnalysis.evsi(dp, exp_hydro_pilot)

    rec_action = DecisionAnalysis.first_choice(meu_res)
    barrier_incised = isfinite(pot_wolf_incised.barrier) ? pot_wolf_incised.barrier : 0.0
    kramers_incised = isempty(pot_wolf_incised.barriers) ? NaN :
                      pot_wolf_incised.barriers[1].kramers_time

    metrics = Dict{Symbol,Float64}(:founder_7gen_exact_ne =>
                                       founder_bn.exact_estimate.value,
                                   :founder_7gen_retention =>
                                       founder_bn.cumulative_retention,
                                   :demographic_ne_at_105 => demo_est_105.value,
                                   :nrm_esa_fst => meta_esa.fst,
                                   :nrm_harvest_fst => meta_harv.fst,
                                   :nrm_esa_global_ne =>
                                       meta_esa.global_eigenvalue_ne.value,
                                   :nrm_harvest_global_ne =>
                                       meta_harv.global_eigenvalue_ne.value,
                                   :pva_protected_ext_prob =>
                                       vortex_prot.final_extinction_prob,
                                   :pva_harvest_ext_prob =>
                                       vortex_harv.final_extinction_prob,
                                   :pva_harvest_inbreeding_final =>
                                       vortex_harv.mean_inbreeding[end],
                                   :pva_rescue_inbreeding_reduction =>
                                       rescue_res.inbreeding_reduction,
                                   :foodweb_wolf_trophic_level => tls_ys[4],
                                   :atn_asymptotic_resilience => atn_res.value,
                                   :glv_press_sensitivity => press_sens,
                                   :glv_wolf_to_willow_press => wolf_to_willow_press,
                                   :willow_25yr_linear_wolf_only => w_linear_wolf,
                                   :willow_25yr_hysteresis_wolf_only => w_hyst_wolf,
                                   :willow_25yr_hysteresis_wolf_plus_bda => w_hyst_bda,
                                   :hysteresis_n_attractors_wolf_only =>
                                       Float64(length(pot_wolf_incised.attractors)),
                                   :hysteresis_n_attractors_wolf_bda =>
                                       Float64(length(pot_wolf_bda.attractors)),
                                   :hysteresis_potential_barrier => barrier_incised,
                                   :hysteresis_kramers_escape_time => kramers_incised,
                                   :hysteresis_fold_bda_threshold => fold_bda_est,
                                   :stackelberg_agency_payoff => sse_sol.leader_payoff,
                                   :stackelberg_rancher_payoff => sse_sol.follower_payoff,
                                   :evpi => evpi_val,
                                   :evmi_cascade_vs_hysteresis => evmi_cascade.value,
                                   :evsi_wolf_census => evsi_wolf_census,
                                   :evsi_hydro_pilot => evsi_hydro_pilot)

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :evmi_cascade_vs_hysteresis => evmi_cascade.value,
                                       :evppi_cascade_vs_hysteresis => evppi_casc,
                                       :evppi_gene_flow => evppi_gene,
                                       :evppi_bison_feedback => evppi_bis,
                                       :evsi_wolf_census => evsi_wolf_census,
                                       :evsi_hydro_pilot => evsi_hydro_pilot)

    stages = (; scenario=scen,
              genetics=(; ynp_census_7gen, ynp_ne_series, founder_bottleneck=founder_bn,
                        demographic_ne=demo_est_105, meta_esa, meta_harv),
              viability=(; vortex_protected=vortex_prot, vortex_harvest=vortex_harv,
                         genetic_rescue=rescue_res),
              foodweb=(; web=fw_ys, trophic_levels=tls_ys, atn=atn_ys,
                       atn_community=atn_comm, atn_converged=atn_conv,
                       atn_resilience=atn_res, alpha_matrix=alpha_ys, glv_community=glv_ys,
                       sensitivity_matrix=sens_mat, press_sensitivity=press_sens),
              hysteresis=(; potential_wolf_incised=pot_wolf_incised,
                          potential_wolf_bda=pot_wolf_bda, bda_continuation=cont_bda,
                          fold_bda_threshold=fold_bda_est, discrete_low_fp=fp_low,
                          discrete_low_stable=fp_low_stable, w_linear_wolf, w_hyst_wolf,
                          w_hyst_bda),
              governance=(; stackelberg_game=stack_game, sse=sse_sol, sse_pure=sse_pure,
                          leader_action_name=sse_pure.leader_action_name,
                          follower_action_name=sse_pure.follower_action_name,
                          bimatrix=bimat, pure_nash=pure_nash),
              decision=(; problem=dp, meu=meu_res, minimax_regret=mmr_res,
                        evmi_cascade=evmi_cascade,
                        experiments=(; wolf_census=exp_wolf_census,
                                     hydro_pilot=exp_hydro_pilot)))

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:yellowstone_wolves, yellowstone_wolves_spec)
