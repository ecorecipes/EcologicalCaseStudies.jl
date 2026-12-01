# ==============================================================================
# Case Study 03: Ecosystem-Based Transboundary Fisheries under Climate Warming,
# Food-Web Tipping and Strategic Harvesting
# ==============================================================================

"""
    transboundary_fisheries_spec() -> CaseStudySpec

Return the audited provenance specification for Case Study 03
(`03_transboundary_fisheries`), modelling an eastern-boundary upwelling / shelf
wasp-waist food web (phytoplankton–zooplankton–forage fish–predatory fish–seabirds)
harvested by competing nations under ocean warming, nonlinear predator collapse, and
IUU quota leakage.

All 12 literature parameters, evidence grades, verified BibTeX keys, and 4 explicit
knowledge gaps are validated via [`verify_provenance`](@ref).
"""
function transboundary_fisheries_spec()
    params = LiteratureParameter[LiteratureParameter(:forage_pb_ratio,
                                                     "Small pelagic forage-fish production-to-biomass ratio (P/B)",
                                                     1.28, 1.16, 1.90, "yr^-1", :empirical,
                                                     ["Shannon2003", "Cury2000"],
                                                     "Southern Benguela upwelling anchovy (Engraulis) and sardine (Sardinops)",
                                                     "Shannon et al. (2003) parameterised southern Benguela small pelagic P/B at 1.16-1.40 yr^-1 for adult pools and up to ~1.9 yr^-1 in multi-stanza configurations; baseline 1.28 is the adult midpoint."),
                                 LiteratureParameter(:forage_qb_ratio,
                                                     "Small pelagic forage-fish consumption-to-biomass ratio (Q/B)",
                                                     13.3, 12.0, 14.4, "yr^-1", :empirical,
                                                     ["Shannon2003"],
                                                     "Southern Benguela upwelling anchovy and sardine",
                                                     "Shannon et al. (2003) parameterised southern Benguela small pelagic Q/B in 12.0-14.4 yr^-1 across 1980s and 1990s mass-balanced Ecopath models."),
                                 LiteratureParameter(:ecosim_vulnerability,
                                                     "Ecosim foraging-arena prey vulnerability multiplier (v)",
                                                     2.0, 1.2, 10.0, "dimensionless",
                                                     :meta_analysis,
                                                     ["ChristensenWalters2004"],
                                                     "Ecopath with Ecosim marine food webs",
                                                     "Christensen & Walters (2004) default v = 2.0 (mixed control); values near 1.2 represent strong bottom-up donor control, whereas v >= 10 represents strong top-down predator control."),
                                 LiteratureParameter(:forage_seabird_threshold,
                                                     "Critical forage-fish biomass fraction preserving seabird breeding success (B / B_max)",
                                                     0.346, 0.30, 0.40, "B / B_max",
                                                     :meta_analysis, ["Cury2011"],
                                                     "Global synthesis of 14 seabird species across 7 marine ecosystems",
                                                     "Cury et al. (2011) identified a consistent global inflection at 34.6% (one-third) of maximum observed prey biomass, below which seabird breeding success declines sharply and becomes volatile."),
                                 LiteratureParameter(:ena_relative_ascendency_target,
                                                     "Ecosystem network relative ascendency (A / C) centre of the Window of Vitality",
                                                     0.40, 0.36, 0.44, "dimensionless",
                                                     :meta_analysis,
                                                     ["Ulanowicz1986", "Ulanowicz2004",
                                                      "Ulanowicz2009"],
                                                     "Empirical ecological flow networks (meta-synthesis)",
                                                     "Ulanowicz et al. (2009) showed sustainable trophic networks cluster within a Window of Vitality centred near A/C = 0.40 (associated with 1/e = 0.368, optimal band 0.36-0.44), balancing efficiency against overhead."),
                                 LiteratureParameter(:warming_msy_decline_fraction,
                                                     "Climate-warming fractional reduction in stock Maximum Sustainable Yield",
                                                     0.041, 0.010, 0.150, "fraction",
                                                     :meta_analysis, ["Free2019"],
                                                     "Global temperature-dependent assessment of 235 marine fish stocks",
                                                     "Free et al. (2019) estimated a 4.1% global average MSY decline from historical ocean warming (1930-2010), with regional losses exceeding 15% in strongly warming shelf ecosystems."),
                                 LiteratureParameter(:transboundary_stock_share,
                                                     "Share of commercially exploited marine species straddling multiple EEZs",
                                                     0.67, 0.50, 0.85, "fraction",
                                                     :meta_analysis,
                                                     ["PalaciosAbrantes2020", "Munro1979"],
                                                     "Global EEZ overlap of 913 exploited marine species (n = 633 transboundary)",
                                                     "Palacios-Abrantes et al. (2020) found 67% of global exploited marine species (633 stocks) are transboundary across two or more Exclusive Economic Zones, motivating strategic multi-nation harvesting models (Munro 1979; Levhari & Mirman 1980)."),
                                 LiteratureParameter(:global_rebuilding_stock_fraction,
                                                     "Fraction of assessed marine fish stocks below B_MSY requiring rebuilding",
                                                     0.63, 0.45, 0.75, "fraction",
                                                     :meta_analysis,
                                                     ["Worm2009", "Worm2006"],
                                                     "Global stock assessments and large marine ecosystems",
                                                     "Worm et al. (2009) found 63% of assessed stocks worldwide sat below B_MSY and required lower exploitation rates to rebuild biomass and ecosystem services (Worm et al. 2006)."),
                                 LiteratureParameter(:fleet_discount_factor,
                                                     "Annual economic discount factor of competing national fleets (delta)",
                                                     0.95, 0.85, 0.99, "yr^-1",
                                                     :expert_elicitation,
                                                     ["Munro1979", "LevhariMirman1980",
                                                      "Punt2016"],
                                                     "Transboundary fisheries bioeconomic management models",
                                                     "Standard annual discount-factor range (r = 1%-17.6% yr^-1) controlling the divergence between cooperative sole-owner yield (Munro 1979) and non-cooperative Cournot-Nash depletion (Levhari & Mirman 1980 Great Fish War)."),
                                 LiteratureParameter(:compound_warming_regime_threshold,
                                                     "Critical forage-biomass threshold (B / K) for irreversible regime shift under compound warming and fishing",
                                                     0.25, 0.15, 0.45, "B / K",
                                                     :knowledge_gap,
                                                     ["Scheffer2001", "Dakos2012",
                                                      "Cury2000", "Free2019"],
                                                     "Upwelling wasp-waist ecosystems under future warming (unmeasured)",
                                                     "Genuine empirical gap: historical upwelling flips (e.g., anchovy-sardine alternations, Cury et al. 2000) occurred under lower mean temperatures; the fold-bifurcation threshold under compound warming and multi-fleet fishing is unknown. Scoping interval."),
                                 LiteratureParameter(:transboundary_iuu_leakage_fraction,
                                                     "Fraction of agreed Total Allowable Catch leaked via IUU fishing or quota non-compliance",
                                                     0.15, 0.05, 0.35, "fraction of TAC",
                                                     :knowledge_gap,
                                                     ["Sumaila2020", "LevhariMirman1980"],
                                                     "Transboundary pelagic RFMO fleets (unmeasured)",
                                                     "Genuine governance gap: Sumaila et al. (2020) estimated 8-14 million t/yr (USD 26-50 billion/yr) in global illicit marine trade, but fleet-specific IUU leakage response when cooperative quotas tighten in a shared stock is unmeasured. Scoping interval."),
                                 LiteratureParameter(:predator_low_forage_saturation_exponent,
                                                     "Nonlinear functional-response shape exponent of upper-trophic predators at low forage biomass",
                                                     1.5, 1.0, 3.0, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Cury2011",
                                                      "ChristensenWalters2004"],
                                                     "Piscivorous fish and seabirds below 0.34 B_max (unmeasured)",
                                                     "Genuine mechanistic gap: whether predator mortality and recruitment respond linearly (1.0), as Type-II hyperbolae, or via steep sigmoidal prey-switching/Allee collapse (3.0) below the Cury et al. (2011) threshold is poorly constrained in Ecosim. Scoping interval.")]

    gaps = KnowledgeGap[KnowledgeGap(:gap_compound_regime_threshold,
                                     :compound_warming_regime_threshold,
                                     "The critical forage-biomass threshold triggering an irreversible wasp-waist regime shift under simultaneous ocean warming and multi-nation harvesting is empirically unknown.",
                                     "If the tipping threshold shifts upward from 0.15 to 0.45 B/K under warming, conventional B_MSY-targeted quotas cross the fold bifurcation before stock assessments detect recruitment failure.",
                                     "Operating-model ensemble over [0.15, 0.45] B/K inside closed-loop MSE (AdaptiveManagement.jl + EcosystemEnergetics.jl), evaluating hockey-stick harvest control rules (Punt 2016) and EVPI.",
                                     "Long-term coupled acoustic-trawl biomass surveys, larval survival telemetry, and multi-stanza climate-forced ecosystem hindcasts across contrasting upwelling El Nino and warming anomalies.",
                                     :high),
                        KnowledgeGap(:gap_iuu_compliance_leakage,
                                     :transboundary_iuu_leakage_fraction,
                                     "Fleet-level illegal, unreported, and unregulated (IUU) catch leakage and quota-cheating elasticity in response to stricter transboundary catch limits are unmeasured.",
                                     "Unobserved IUU leakage causes actual fishing mortality to exceed target F, destabilising cooperative Nash bargaining (Munro 1979) into a Great Fish War depletion race (Levhari & Mirman 1980).",
                                     "Implementation-error sweep over [0.05, 0.35] in AdaptiveManagement.jl MSE and coalition-stability analysis (SocioEcologicalGames.jl Great Fish War & cooperative Shapley/core sharing with enforcement penalties).",
                                     "Mandatory AIS/VMS satellite vessel-tracking cross-validated against independent electronic observer cameras, port-state landing audits, and catch-documentation forensics.",
                                     :high),
                        KnowledgeGap(:gap_predator_functional_response,
                                     :predator_low_forage_saturation_exponent,
                                     "Functional-response curvature and prey-switching breakdown of predatory fish and seabirds when forage biomass falls below 0.34 B_max are poorly resolved.",
                                     "Steep nonlinear saturation (exponent > 2) produces abrupt trophic cascades and predator collapse with severe hysteresis even if forage fisheries are temporarily closed.",
                                     "Parametric sweep of predator vulnerability and nonlinear mortality across [1.0, 3.0] in EcosystemEnergetics.jl Ecosim simulations coupled to DynamicalResilience.jl bifurcation diagnostics.",
                                     "Multi-year predator diet-composition metabarcoding, biologging foraging-effort energetics, and fledging-success time series across experimentally or naturally low forage-fish years.",
                                     :high),
                        KnowledgeGap(:gap_ews_false_alarm_structure, :structural,
                                     "Statistical early-warning signals (lag-1 autocorrelation, rising variance; Dakos et al. 2012) suffer unknown false-positive and false-negative rates under stochastic pelagic recruitment, survey observation error, and non-stationary warming.",
                                     "Relying on noisy EWS triggers to enact emergency fishery closures risks either costly false-alarm moratoria or delayed intervention past a critical transition.",
                                     "Structural comparison in DynamicalResilience.jl + AdaptiveManagement.jl MSE pitting EWS-triggered precautionary closures against biomass-escapement harvest control rules (Cury 2011 one-third floor) under observation noise.",
                                     "Retrospective receiver-operating-characteristic (ROC) benchmarking of EWS indicators across historical collapsed and non-collapsed RAM Legacy and upwelling pelagic time series.",
                                     :medium)]

    summary = "Ecosystem-based transboundary fisheries benchmark coupling mass-balanced Southern Benguela wasp-waist Ecopath/Ecosim food webs and Ulanowicz ENA metrics, equilibrium Jacobian stability and Genz feasibility volume, Hill functional-group diversity, 1D fold-bifurcation potential barriers and Dakos early-warning indicators, Levhari-Mirman Great Fish War and Shapley/Nash cooperative sharing, Punt closed-loop MSE harvest control rules, and EVPI/EVSI decision analysis."

    return CaseStudySpec(:transboundary_fisheries, "03_transboundary_fisheries",
                         "Ecosystem-Based Transboundary Fisheries under Climate Warming, Food-Web Tipping and Strategic Harvesting",
                         "Coastal upwelling / continental shelf wasp-waist forage-fish-predator food web (anchovy/sardine-predatory fish-seabirds) harvested by multiple nations",
                         "Eastern boundary upwelling and coastal shelf systems (e.g., Southern Benguela / Northeast Atlantic pelagic shelf)",
                         String[],
                         [:EcosystemEnergetics, :CommunityMatrices, :BiodiversityMetrics,
                          :DynamicalResilience, :SocioEcologicalGames, :AdaptiveManagement,
                          :DecisionAnalysis], [:ResilienceCore], params, gaps,
                         ["ChristensenWalters2004", "Ulanowicz1986", "Ulanowicz2004",
                          "Ulanowicz2009", "Cury2000", "Cury2011", "Shannon2003",
                          "LevhariMirman1980", "Munro1979", "Sumaila2020",
                          "PalaciosAbrantes2020", "Punt2016", "Scheffer2001", "Dakos2012",
                          "Worm2006", "Worm2009", "Free2019"], summary)
end

"""
    transboundary_fisheries_scenario(; n_nations=3, ecosim_horizon=35.0,
                                     warming_forcing=0.90, mse_horizon=25,
                                     mse_replicates=80, obs_cv=0.22,
                                     seed=2026) -> NamedTuple

Construct the typed 6-group wasp-waist upwelling food-web (`EcopathModel`), multi-nation
harvesting game, warming-forcing, and closed-loop MSE parameters for Case Study 03
(`03_transboundary_fisheries`).
"""
function transboundary_fisheries_scenario(; n_nations::Int=3, ecosim_horizon::Real=35.0,
                                          warming_forcing::Real=0.90, mse_horizon::Int=25,
                                          mse_replicates::Int=80, obs_cv::Real=0.22,
                                          seed::Integer=2026)
    spec = transboundary_fisheries_spec()
    forage_pb = parameter_value(spec, :forage_pb_ratio)
    forage_qb = parameter_value(spec, :forage_qb_ratio)

    # 6-group Southern Benguela wasp-waist shelf Ecopath food web (t km^-2, yr^-1)
    # 1: phytoplankton, 2: zooplankton, 3: forage_fish, 4: predatory_fish, 5: seabirds, 6: detritus
    groups = EcosystemEnergetics.EcopathGroup[EcosystemEnergetics.EcopathGroup(:phytoplankton;
                                                                               role=:producer,
                                                                               biomass=38.0,
                                                                               pb=50.0,
                                                                               ee=missing),
                                              EcosystemEnergetics.EcopathGroup(:zooplankton;
                                                                               role=:consumer,
                                                                               biomass=28.0,
                                                                               pb=18.0,
                                                                               qb=65.0,
                                                                               ee=missing,
                                                                               gs=0.25),
                                              EcosystemEnergetics.EcopathGroup(:forage_fish;
                                                                               role=:consumer,
                                                                               biomass=24.0,
                                                                               pb=forage_pb,
                                                                               qb=forage_qb,
                                                                               ee=missing,
                                                                               gs=0.20),
                                              EcosystemEnergetics.EcopathGroup(:predatory_fish;
                                                                               role=:consumer,
                                                                               biomass=4.5,
                                                                               pb=0.65,
                                                                               qb=3.8,
                                                                               ee=missing,
                                                                               gs=0.20),
                                              EcosystemEnergetics.EcopathGroup(:seabirds;
                                                                               role=:consumer,
                                                                               biomass=0.18,
                                                                               pb=0.22,
                                                                               qb=45.0,
                                                                               ee=missing,
                                                                               gs=0.25),
                                              EcosystemEnergetics.EcopathGroup(:detritus;
                                                                               role=:detritus,
                                                                               biomass=45.0)]

    # Diet matrix diet[pred, prey]
    diet = [0.00 0.00 0.00 0.00 0.00 0.00; # phytoplankton
            0.85 0.00 0.00 0.00 0.00 0.15; # zooplankton
            0.10 0.85 0.00 0.00 0.00 0.05; # forage_fish (wasp-waist hub)
            0.00 0.25 0.70 0.05 0.00 0.00; # predatory_fish
            0.00 0.00 0.90 0.10 0.00 0.00; # seabirds (strongly forage-dependent)
            0.00 0.00 0.00 0.00 0.00 0.00] # detritus

    # Two transboundary fleets (North & South shelf states) harvesting forage & predatory fish
    landings = [0.00 0.00;
                0.00 0.00;
                2.20 2.00;
                0.28 0.24;
                0.00 0.00;
                0.00 0.00]
    discards = [0.00 0.00;
                0.00 0.00;
                0.10 0.10;
                0.03 0.03;
                0.001 0.001;
                0.00 0.00]

    ecopath_model = EcosystemEnergetics.EcopathModel(groups, diet; landings=landings,
                                                     discards=discards,
                                                     fleet_names=[:fleet_north,
                                                                  :fleet_south])

    return (; spec, ecopath_model, n_nations, ecosim_horizon=Float64(ecosim_horizon),
            warming_forcing=Float64(warming_forcing), mse_horizon, mse_replicates,
            obs_cv=Float64(obs_cv), forage_K=32.0, seed=Int(seed))
end

# Central finite-difference Jacobian of Ecosim RHS over living compartments (1:5)
function _ecosim_living_jacobian(ecosim::EcosystemEnergetics.EcosimModel,
                                 B_eq::Vector{Float64}; eps::Float64=1e-6)
    n_liv = count(r -> r !== :detritus, ecosim.roles)
    J = Matrix{Float64}(undef, n_liv, n_liv)
    B_work = copy(B_eq)
    for j in 1:n_liv
        h = eps * max(1.0, abs(B_eq[j]))
        B_work[j] = B_eq[j] + h
        fp = EcosystemEnergetics.ecosim_rhs(ecosim, B_work, 0.0)
        B_work[j] = B_eq[j] - h
        fm = EcosystemEnergetics.ecosim_rhs(ecosim, B_work, 0.0)
        B_work[j] = B_eq[j]
        for i in 1:n_liv
            J[i, j] = (fp[i] - fm[i]) / (2.0 * h)
        end
    end
    return J
end

"""
    run_transboundary_fisheries(; seed=2026, kwargs...) -> CaseStudyResult

Execute the full Case Study 03 (`03_transboundary_fisheries`) multi-package pipeline:

1. `EcosystemEnergetics`: Mass-balanced 6-group Southern Benguela wasp-waist `EcopathModel`
   (`balance_ecopath`), trophic levels, Ulanowicz ENA metrics (`relative_ascendency` vs
   Window of Vitality `0.36-0.44`, Finn cycling index), mixed trophic impact (`MTI`), and
   `EcosimModel` dynamic simulations comparing baseline cooperative fishing, non-cooperative
   overfishing under ocean warming (`Free2019`), precautionary one-third forage-floor
   (`Cury2011`) fishing, and top-down vulnerability sensitivity (`v = 2.0` vs `10.0`).
2. `CommunityMatrices` & `ResilienceCore`: Exact equilibrium Jacobian of living trophic
   groups wrapped in `ResilienceCore.ContinuousJacobian` (`isstable`, `resilience`,
   `reactivity`, `jacobian_profile`) and `CommunityMatrices.AlphaMatrix` with exact Genz
   structural feasibility volume (`feasibility_volume_genz`).
3. `BiodiversityMetrics`: Hill numbers (`q = 0, 1, 2`), Shannon entropy, and Pielou evenness
   across living functional groups comparing cooperative versus overfished warming states.
4. `DynamicalResilience`: 1D bistable forage-fish warming-and-harvesting fold bifurcation
   potential landscape (`potential_1d`, barrier height, `kramers_escape_time`) and stochastic
   warming-ramp early-warning signals (`early_warning`: rolling variance and lag-1
   autocorrelation Kendall `tau_variance` and `tau_ac1`, `Dakos2012`).
5. `SocioEcologicalGames`: Exact analytical `N = 3` nation `GreatFishWarModel`
   (`solve_fish_war`, `simulate_fish_war`: cooperative vs Markov-Perfect Nash equilibrium),
   3-nation `CooperativeGame` coalition surplus sharing (`shapley_value`, `banzhaf_index`,
   `in_core`), and Munro (1979) 2-bloc asymmetric `nash_bargaining`.
6. `AdaptiveManagement`: Closed-loop Management Strategy Evaluation (`OperatingModel`
   ensemble spanning warming regime-shift thresholds, `ObservationErrorModel` survey noise,
   `ImplementationErrorModel` IUU catch leakage) comparing four harvest control rules
   (`ConstantRateHCR`, Cury 2011 `HockeyStickHCR`, `ConstantEscapementHCR`) via
   `compare_procedures`.
7. `DecisionAnalysis`: Multi-strategy `DecisionProblem` across an 8-state grid of the three
   explicit `:knowledge_gap` parameters (`:compound_warming_regime_threshold`,
   `:transboundary_iuu_leakage_fraction`, `:predator_low_forage_saturation_exponent`),
   reporting `MaxExpectedUtility`, `GammaMaximin`, `MinimaxRegret`, `evpi`, per-gap
   `evppi`, `evsi` / `enbs` of a joint acoustic-trawl + VMS/AIS compliance audit, and
   `robust_evpi`.

All stochastic stages use deterministic seeded `Xoshiro` streams derived from `seed`.
"""
function run_transboundary_fisheries(; seed::Integer=2026, kwargs...)
    sc = transboundary_fisheries_scenario(; seed, kwargs...)
    spec = sc.spec

    # Verified literature parameters
    v_base = parameter_value(spec, :ecosim_vulnerability)
    cury_thr = parameter_value(spec, :forage_seabird_threshold)
    ac_target = parameter_value(spec, :ena_relative_ascendency_target)
    warming_msy = parameter_value(spec, :warming_msy_decline_fraction)
    fleet_disc = parameter_value(spec, :fleet_discount_factor)
    regime_thr_base = parameter_value(spec, :compound_warming_regime_threshold)
    iuu_base = parameter_value(spec, :transboundary_iuu_leakage_fraction)
    pred_exp_base = parameter_value(spec, :predator_low_forage_saturation_exponent)

    # ==========================================================================
    # Stage 1: EcosystemEnergetics — Ecopath Balance, ENA, MTI & Ecosim Dynamics
    # ==========================================================================
    bal = EcosystemEnergetics.balance_ecopath(sc.ecopath_model)
    tl = EcosystemEnergetics.trophic_levels(bal)
    ena = EcosystemEnergetics.ena_metrics(bal)
    mti = EcosystemEnergetics.mixed_trophic_impact(bal; detritus_negative_feedback=false)

    # Baseline equilibrium Ecosim (v = 2.0) vs top-down vulnerable Ecosim (v = 10.0)
    ecosim_base = EcosystemEnergetics.EcosimModel(bal; vulnerabilities=v_base)
    ecosim_topdown = EcosystemEnergetics.EcosimModel(bal; vulnerabilities=10.0)

    # Simulate 4 management/warming trajectories over ecosim_horizon years (dt=0.01 keeps RK4 well inside CFL for phytoplankton pb=50)
    # (a) Cooperative baseline under stable upwelling
    sim_coop_stable = EcosystemEnergetics.simulate_ecosim(ecosim_base;
                                                          tspan=(0.0, sc.ecosim_horizon),
                                                          dt=0.01,
                                                          fleet_schedule=[1.0, 1.0],
                                                          primary_forcing=1.0)
    # (b) Non-cooperative Fish War (2.5x effort) under warming shelf decline
    sim_fishwar_warm = EcosystemEnergetics.simulate_ecosim(ecosim_base;
                                                           tspan=(0.0, sc.ecosim_horizon),
                                                           dt=0.01,
                                                           fleet_schedule=[2.50, 2.50],
                                                           primary_forcing=sc.warming_forcing)
    # (c) Cooperative precautionary Cury-floor reduction (0.55x effort) under warming
    sim_cury_warm = EcosystemEnergetics.simulate_ecosim(ecosim_base;
                                                        tspan=(0.0, sc.ecosim_horizon),
                                                        dt=0.01,
                                                        fleet_schedule=[0.55, 0.55],
                                                        primary_forcing=sc.warming_forcing)
    # (d) Top-down vulnerable (v = 10) under Fish War + warming
    sim_topdown_warm = EcosystemEnergetics.simulate_ecosim(ecosim_topdown;
                                                           tspan=(0.0, sc.ecosim_horizon),
                                                           dt=0.01,
                                                           fleet_schedule=[2.50, 2.50],
                                                           primary_forcing=sc.warming_forcing)

    # Forage-fish (group 3) and seabird (group 5) terminal biomass retention
    forage_rel_fishwar = sim_fishwar_warm.relative_biomass[3]
    forage_rel_cury = sim_cury_warm.relative_biomass[3]
    seabird_rel_fishwar = sim_fishwar_warm.relative_biomass[5]
    seabird_rel_cury = sim_cury_warm.relative_biomass[5]
    mti_forage_to_seabirds = mti.total_impact[3, 5]

    # ==========================================================================
    # Stage 2: CommunityMatrices & ResilienceCore — Jacobian Stability & Genz Ω
    # ==========================================================================
    B_liv = bal.biomass[1:5]
    J_base = _ecosim_living_jacobian(ecosim_base, bal.biomass)
    J_topdown = _ecosim_living_jacobian(ecosim_topdown, bal.biomass)
    cj_base = ResilienceCore.ContinuousJacobian(J_base, B_liv)
    cj_topdown = ResilienceCore.ContinuousJacobian(J_topdown, B_liv)

    stable_base = ResilienceCore.isstable(cj_base)
    resil_base = ResilienceCore.resilience(cj_base)
    react_base = ResilienceCore.reactivity(cj_base)
    jprof_base = ResilienceCore.jacobian_profile(cj_base)
    resil_topdown = ResilienceCore.resilience(cj_topdown)

    # Convert equilibrium Jacobian of living trophic groups to effective GLV AlphaMatrix A_ij = J_ij / B_i*
    A_glv = Diagonal(1.0 ./ B_liv) * J_base
    r_glv = -(A_glv * B_liv)
    alpha_mat = CommunityMatrices.AlphaMatrix(A_glv, r_glv)
    feas_res = CommunityMatrices.feasibility_volume_genz(Xoshiro(UInt64(seed) + 11),
                                                         alpha_mat.A; n_samples=2000,
                                                         n_shifts=12)

    # ==========================================================================
    # Stage 3: BiodiversityMetrics — Functional-Group Hill Diversity & Evenness
    # ==========================================================================
    B_liv_coop = sim_cury_warm.final_biomass[1:5]
    B_liv_war = sim_fishwar_warm.final_biomass[1:5]

    hill_q1_coop = BiodiversityMetrics.hill_number(B_liv_coop, 1.0)
    hill_q2_coop = BiodiversityMetrics.hill_number(B_liv_coop, 2.0)
    hill_q1_war = BiodiversityMetrics.hill_number(B_liv_war, 1.0)
    shannon_coop = BiodiversityMetrics.shannon_entropy(B_liv_coop)
    evenness_coop = BiodiversityMetrics.pielou_evenness(B_liv_coop)
    evenness_war = BiodiversityMetrics.pielou_evenness(B_liv_war)

    # ==========================================================================
    # Stage 4: DynamicalResilience — 1D Fold-Bifurcation Potential & EWS (Dakos 2012)
    # ==========================================================================
    # Bistable wasp-waist forage-fish model with Allee/predator-pit Holling-III removal:
    # dx/dt = r * x * (1 - x) - c_pred * x^2 / (x^2 + h^2) - F * x,  x = B / K in [0, 1].
    # Parameterised so the lower fold threshold tracks :compound_warming_regime_threshold.
    function _forage_drift(u, p, t)
        x = u[1]
        r_eff, c_pred, h_pit, F_harv = p
        dx = r_eff * x * (1.0 - x) - c_pred * (x^2 / (x^2 + h_pit^2)) - F_harv * x
        return [dx]
    end

    # Compare precautionary harvest (F=0.04, bistable with deep high-stock well & saddle near B/K = 0.25)
    # vs heavy harvest + warming (F=0.09, shrunk barrier approaching fold collapse)
    h_pit_scale = 0.56 * regime_thr_base # places unstable saddle right near regime_thr_base = 0.25
    p_prec = (1.55 * (1.0 - warming_msy), 0.365, h_pit_scale, 0.04)
    p_heavy = (1.55 * (1.0 - 1.5 * warming_msy), 0.365, h_pit_scale, 0.09)
    ode_prec = DynamicalResilience.SciMLBase.ODEProblem(_forage_drift, [0.62], (0.0, 1.0),
                                                        p_prec)
    ode_heavy = DynamicalResilience.SciMLBase.ODEProblem(_forage_drift, [0.62], (0.0, 1.0),
                                                         p_heavy)

    pot_prec = DynamicalResilience.potential_1d(ode_prec, (0.01, 1.05); n=300, sigma=0.04)
    pot_heavy = DynamicalResilience.potential_1d(ode_heavy, (0.01, 1.05); n=300, sigma=0.04)
    barrier_prec = isfinite(pot_prec.barrier) ? pot_prec.barrier : 0.0
    barrier_heavy = isfinite(pot_heavy.barrier) ? pot_heavy.barrier : 0.0
    kramers_prec = isempty(pot_prec.barriers) ? Inf :
                   minimum(b.kramers_time for b in pot_prec.barriers)

    # Stochastic Euler-Maruyama warming+harvest ramp approaching the fold bifurcation -> EWS
    ews_rng = Xoshiro(UInt64(seed) + 21)
    n_ews = 240
    dt_ews = 0.08
    sigma_ews = 0.018
    x_ews = Vector{Float64}(undef, n_ews)
    t_ews = collect(0.0:dt_ews:((n_ews - 1) * dt_ews))
    x_cur = 0.72
    for k in 1:n_ews
        x_ews[k] = x_cur
        frac = (k - 1) / (n_ews - 1)
        # Slow warming + rising effort approaching fold tipping point (stopping just before jump)
        F_t = 0.10 + 0.19 * frac
        r_t = 1.12 - 0.18 * frac
        dx = r_t * x_cur * (1.0 - x_cur) -
             0.28 * (x_cur^2 / (x_cur^2 + regime_thr_base^2)) - F_t * x_cur
        x_cur = clamp(x_cur + dt_ews * dx + sigma_ews * sqrt(dt_ews) * randn(ews_rng), 0.05,
                      1.10)
    end
    ews_res = DynamicalResilience.early_warning(x_ews; t=t_ews, window=0.45,
                                                detrend=:gaussian, bandwidth=0.12)

    # ==========================================================================
    # Stage 5: SocioEcologicalGames — Great Fish War, Shapley Core & Nash Bargaining
    # ==========================================================================
    gfw_model = SocioEcologicalGames.GreatFishWarModel(sc.n_nations, 0.72, fleet_disc;
                                                       player_names=[:nation_north,
                                                                     :nation_south,
                                                                     :distant_water])
    gfw_eq = SocioEcologicalGames.solve_fish_war(gfw_model)
    gfw_sim_nash = SocioEcologicalGames.simulate_fish_war(gfw_model; x0=0.50, horizon=30,
                                                          regime=:nash)
    gfw_sim_coop = SocioEcologicalGames.simulate_fish_war(gfw_model; x0=0.50, horizon=30,
                                                          regime=:cooperative)

    # 3-nation cooperative TU game of annual fishery rent (surplus grows superadditively under cooperation)
    # Ordering = :cardinality: {1}, {2}, {3}, {1,2}, {1,3}, {2,3}, {1,2,3}
    base_nash_rent = 100.0 * gfw_eq.nash_steady_yield
    grand_coop_rent = 100.0 * gfw_eq.coop_steady_yield * 1.45
    # Characteristic function capturing asymmetric EEZ biomass shares + cooperative stock rebuilding bonus
    v_coal = Float64[0.36 * base_nash_rent, 0.34 * base_nash_rent, 0.24 * base_nash_rent,
                     0.78 * grand_coop_rent * 0.82, 0.68 * grand_coop_rent * 0.78,
                     0.64 * grand_coop_rent * 0.76, grand_coop_rent]
    coop_game = SocioEcologicalGames.CooperativeGame(3, v_coal;
                                                     player_names=[:nation_north,
                                                                   :nation_south,
                                                                   :distant_water])
    shapley = SocioEcologicalGames.shapley_value(coop_game)
    banzhaf = SocioEcologicalGames.banzhaf_index(coop_game; normalized=true)
    shapley_in_core = SocioEcologicalGames.in_core(coop_game, shapley)

    # Munro (1979) 2-bloc asymmetric Nash bargaining (Coastal Bloc vs Distant-Water Fleet)
    d_threat = Float64[0.62 * base_nash_rent, 0.38 * base_nash_rent]
    # Concave Pareto frontier of cooperative net rent (side payments enabled up to grand_coop_rent)
    frontier_fn = x1 -> grand_coop_rent - x1 - 0.0005 * (x1 - 0.55 * grand_coop_rent)^2
    nb_sol = SocioEcologicalGames.nash_bargaining(d_threat, frontier_fn;
                                                  bounds=(d_threat[1] + 0.1,
                                                          grand_coop_rent - d_threat[2] -
                                                          0.1), weights=[0.58, 0.42],
                                                  player_names=[:coastal_bloc,
                                                                :distant_water])

    # ==========================================================================
    # Stage 6: AdaptiveManagement — Closed-Loop MSE across Harvest Control Rules
    # ==========================================================================
    K_forage = sc.forage_K
    b_msy_ref = 0.50 * K_forage
    b_lim_cury = cury_thr * K_forage # exact Cury et al. (2011) 0.346 one-third floor
    b_pa_cury = 0.56 * K_forage

    # Operating model with 4-member structural ensemble over warming MSY decline & fold threshold
    om_params = [(; r=0.82, K=K_forage, h_tip=0.16, c_dep=0.14, sigma_p=0.18),
                 (; r=0.76, K=K_forage * 0.94, h_tip=0.25, c_dep=0.20, sigma_p=0.20),
                 (; r=0.70, K=K_forage * 0.88, h_tip=0.34, c_dep=0.24, sigma_p=0.22),
                 (; r=0.66, K=K_forage * 0.84, h_tip=0.42, c_dep=0.28, sigma_p=0.24)]

    function _forage_om_step(B::Float64, real_catch::Float64, p, rng::AbstractRNG)
        B_pos = max(0.0, B - real_catch)
        x = B_pos / p.K
        # Surplus production minus depensatory predator-pit mortality below tipping threshold
        prod = p.r * B_pos * (1.0 - x) -
               p.c_dep * p.K * (x^2 / (x^2 + p.h_tip^2)) * (x < p.h_tip ? 1.15 : 0.35)
        proc_noise = exp(p.sigma_p * randn(rng) - 0.5 * p.sigma_p^2)
        return max(0.05, (B_pos + prod) * proc_noise)
    end

    om = AdaptiveManagement.OperatingModel(; name=:wasp_waist_upwelling,
                                           step=_forage_om_step,
                                           initial_state=0.72 * K_forage, params=om_params,
                                           model_weights=[0.25, 0.30, 0.25, 0.20],
                                           b_msy=b_msy_ref, b_lim=b_lim_cury,
                                           collapse_threshold=0.15 * K_forage)

    obs_err = AdaptiveManagement.ObservationErrorModel(; cv=sc.obs_cv, bias=1.0)
    # Implementation bias captures baseline IUU catch leakage above agreed TAC
    impl_err = AdaptiveManagement.ImplementationErrorModel(; cv=0.10, bias=1.0 + iuu_base,
                                                           max_fraction=0.92)

    hcr_fishwar = AdaptiveManagement.ConstantRateHCR(0.44)
    hcr_fmsy = AdaptiveManagement.ConstantRateHCR(0.28)
    hcr_cury = AdaptiveManagement.HockeyStickHCR(b_lim_cury, b_pa_cury, 0.28; f_min=0.02)
    hcr_escapement = AdaptiveManagement.ConstantEscapementHCR(0.42 * K_forage;
                                                              max_rate=0.35)

    mse_comp = AdaptiveManagement.compare_procedures(om,
                                                     [:fish_war_rate => hcr_fishwar,
                                                      :fixed_fmsy => hcr_fmsy,
                                                      :cury_hockey_stick => hcr_cury,
                                                      :constant_escapement =>
                                                          hcr_escapement];
                                                     obs_model=obs_err,
                                                     impl_model=impl_err,
                                                     horizon=sc.mse_horizon,
                                                     n_replicates=sc.mse_replicates,
                                                     seed=Int(seed) + 301)

    mse_by_name = Dict(r.procedure_name => r for r in mse_comp.results)
    mse_war = mse_by_name[:fish_war_rate]
    mse_fmsy = mse_by_name[:fixed_fmsy]
    mse_cury = mse_by_name[:cury_hockey_stick]
    mse_esc = mse_by_name[:constant_escapement]

    # ==========================================================================
    # Stage 7: DecisionAnalysis — 4 Actions × 8 Knowledge-Gap States + VOI
    # ==========================================================================
    actions = Symbol[:no_intervention_fish_war, :unilateral_fmsy_hcr,
                     :cooperative_cury_floor_hcr, :cooperative_adaptive_enforcement]

    # 8 states crossing the 3 explicit :knowledge_gap parameters
    thr_levels = ((:low_tip_thr, 0.16), (:high_tip_thr, 0.42))
    iuu_levels = ((:low_iuu, 0.05), (:high_iuu, 0.35))
    exp_levels = ((:linear_pred, 1.0), (:steep_pred, 2.8))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_thr = Symbol[]
    part_iuu = Symbol[]
    part_exp = Symbol[]

    for (tl_s, tv) in thr_levels, (il_s, iv) in iuu_levels, (el_s, ev) in exp_levels
        sname = Symbol(tl_s, :_, il_s, :_, el_s)
        push!(state_names, sname)
        push!(state_meta, (; name=sname, tip_thr=tv, iuu_leak=iv, pred_exp=ev))
        push!(part_thr, tl_s)
        push!(part_iuu, il_s)
        push!(part_exp, el_s)
    end

    # Evaluate genuine closed-loop MSE outcomes for every (action, state) pair
    Q = Matrix{Float64}(undef, length(actions), length(state_names))
    for (j, st) in enumerate(state_meta)
        # State-specific operating model
        p_st = (; r=st.tip_thr > 0.30 ? 0.67 : 0.80,
                K=st.tip_thr > 0.30 ? 0.85 * K_forage : 0.96 * K_forage,
                h_tip=st.tip_thr, c_dep=st.tip_thr > 0.30 ? 0.27 : 0.15, sigma_p=0.20)
        om_st = AdaptiveManagement.OperatingModel(; name=st.name, step=_forage_om_step,
                                                  initial_state=0.72 * K_forage,
                                                  params=p_st, b_msy=b_msy_ref,
                                                  b_lim=b_lim_cury,
                                                  collapse_threshold=0.15 * K_forage)

        # Enforcement reduces IUU leakage by 75% under :cooperative_adaptive_enforcement
        impl_unreg = AdaptiveManagement.ImplementationErrorModel(; cv=0.12,
                                                                 bias=1.0 + st.iuu_leak,
                                                                 max_fraction=0.92)
        impl_coop = AdaptiveManagement.ImplementationErrorModel(; cv=0.09,
                                                                bias=1.0 +
                                                                     0.80 * st.iuu_leak,
                                                                max_fraction=0.92)
        impl_enf = AdaptiveManagement.ImplementationErrorModel(; cv=0.06,
                                                               bias=1.0 +
                                                                    0.20 * st.iuu_leak,
                                                               max_fraction=0.90)

        # Run 32 CRN MSE replicates per (action, state) for fast, exact state payoffs
        rep_n = 32
        r_a1 = AdaptiveManagement.run_mse(om_st, hcr_fishwar; obs_model=obs_err,
                                          impl_model=impl_unreg, horizon=sc.mse_horizon,
                                          n_replicates=rep_n, seed=Int(seed) + 400 + j)
        r_a2 = AdaptiveManagement.run_mse(om_st, hcr_fmsy; obs_model=obs_err,
                                          impl_model=impl_unreg, horizon=sc.mse_horizon,
                                          n_replicates=rep_n, seed=Int(seed) + 400 + j)
        r_a3 = AdaptiveManagement.run_mse(om_st, hcr_cury; obs_model=obs_err,
                                          impl_model=impl_coop, horizon=sc.mse_horizon,
                                          n_replicates=rep_n, seed=Int(seed) + 400 + j)
        # Adaptive enforcement pairs tighter Cury+escapement floor with VMS/AIS enforcement
        hcr_adapt = AdaptiveManagement.HockeyStickHCR(max(b_lim_cury, 0.40 * K_forage),
                                                      0.60 * K_forage, 0.25; f_min=0.0)
        r_a4 = AdaptiveManagement.run_mse(om_st, hcr_adapt; obs_model=obs_err,
                                          impl_model=impl_enf, horizon=sc.mse_horizon,
                                          n_replicates=rep_n, seed=Int(seed) + 400 + j)

        # Ecosystem-based utility: discounted fishery yield + seabird/predator nonlinear protection - collapse & enforcement cost
        function _ebfm_utility(res_mse, mgmt_cost::Float64)
            # Seabird/predator penalty scales nonlinearly with p_below_blim^(pred_exp) (Cury 2011)
            pred_loss_pen = 52.0 * (res_mse.p_below_blim)^(0.55 + 0.35 * st.pred_exp) +
                            45.0 * res_mse.collapse_probability
            yield_val = 14.5 * res_mse.mean_yield
            stock_val = 1.4 * res_mse.terminal_biomass - 8.0 * res_mse.aav
            return yield_val + stock_val - pred_loss_pen - mgmt_cost
        end

        Q[1, j] = _ebfm_utility(r_a1, 0.0)
        Q[2, j] = _ebfm_utility(r_a2, 4.0)
        Q[3, j] = _ebfm_utility(r_a3, 9.0)
        Q[4, j] = _ebfm_utility(r_a4, 17.5)
    end

    pt = DecisionAnalysis.PayoffTable(actions, state_names, Q)
    prior_base = Float64[0.14, 0.12, 0.12, 0.12, 0.12, 0.12, 0.13, 0.13]
    prior_precautionary = Float64[0.05, 0.08, 0.07, 0.10, 0.12, 0.18, 0.16, 0.24]
    prior_optimistic = Float64[0.26, 0.14, 0.20, 0.10, 0.10, 0.08, 0.07, 0.05]

    dp = DecisionAnalysis.DecisionProblem(pt,
                                          DecisionAnalysis.FiniteBelief(state_names,
                                                                        prior_base);
                                          baseline=:no_intervention_fish_war)
    credal = DecisionAnalysis.CredalSet(state_names,
                                        [prior_base, prior_precautionary,
                                         prior_optimistic])
    dp_credal = DecisionAnalysis.DecisionProblem(pt, credal;
                                                 baseline=:no_intervention_fish_war)

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = DecisionAnalysis.first_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_thr = Float64(DecisionAnalysis.evppi(dp, part_thr))
    evppi_iuu = Float64(DecisionAnalysis.evppi(dp, part_iuu))
    evppi_exp = Float64(DecisionAnalysis.evppi(dp, part_exp))
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal;
                                            rule=DecisionAnalysis.GammaMaximin())

    # Joint acoustic-trawl survey + AIS/VMS satellite compliance audit (4 composite signals)
    L_audit = zeros(Float64, 4, 8)
    for (j, st) in enumerate(state_meta)
        true_sig = (st.tip_thr > 0.30 ? 2 : 0) + (st.iuu_leak > 0.20 ? 1 : 0) + 1
        for z in 1:4
            L_audit[z, j] = (z == true_sig) ? 0.79 : 0.07
        end
    end
    exp_audit = DecisionAnalysis.Experiment(L_audit;
                                            signals=[:lowTip_lowIUU, :lowTip_highIUU,
                                                     :highTip_lowIUU, :highTip_highIUU],
                                            states=state_names, cost=0.45)
    evsi_audit = Float64(DecisionAnalysis.evsi(dp, exp_audit))
    enbs_audit = Float64(DecisionAnalysis.enbs(dp, exp_audit))

    metrics = Dict{Symbol,Float64}(:ecopath_forage_tl => tl.trophic_level[3],
                                   :ecopath_seabird_tl => tl.trophic_level[5],
                                   :ena_relative_ascendency => ena.relative_ascendency,
                                   :ena_window_vitality_gap =>
                                       abs(ena.relative_ascendency -
                                           ac_target),
                                   :ena_finn_cycling_index => ena.finn_cycling_index,
                                   :mti_forage_on_seabirds => mti_forage_to_seabirds,
                                   :ecosim_forage_rel_fishwar => forage_rel_fishwar,
                                   :ecosim_forage_rel_cury => forage_rel_cury,
                                   :ecosim_seabird_rel_fishwar => seabird_rel_fishwar,
                                   :ecosim_seabird_rel_cury => seabird_rel_cury,
                                   :ecosim_yield_fishwar => sim_fishwar_warm.total_yield,
                                   :ecosim_yield_cury => sim_cury_warm.total_yield,
                                   :jacobian_stable_base => stable_base ? 1.0 : 0.0,
                                   :jacobian_resilience_base => resil_base,
                                   :jacobian_reactivity_base => react_base,
                                   :jacobian_resilience_topdown => resil_topdown,
                                   :feasibility_omega_genz => feas_res.ω,
                                   :hill_q1_cooperative => hill_q1_coop,
                                   :hill_q2_cooperative => hill_q2_coop,
                                   :hill_q1_fishwar => hill_q1_war,
                                   :shannon_entropy_cooperative => shannon_coop,
                                   :pielou_evenness_cooperative => evenness_coop,
                                   :pielou_evenness_fishwar => evenness_war,
                                   :potential_barrier_precautionary => barrier_prec,
                                   :potential_barrier_heavy => barrier_heavy,
                                   :kramers_escape_time_precautionary =>
                                       isfinite(kramers_prec) ?
                                       kramers_prec : 1e9,
                                   :ews_tau_variance => ews_res.tau_variance,
                                   :ews_tau_ac1 => ews_res.tau_ac1,
                                   :fishwar_nash_biomass => gfw_eq.nash_steady_state,
                                   :fishwar_coop_biomass => gfw_eq.coop_steady_state,
                                   :fishwar_biomass_ratio => gfw_eq.biomass_ratio,
                                   :fishwar_welfare_dissipation =>
                                       gfw_eq.welfare_dissipation,
                                   :shapley_in_core => shapley_in_core ? 1.0 : 0.0,
                                   :nash_bargaining_coastal_gain => nb_sol.gains[1],
                                   :mse_collapse_fishwar => mse_war.collapse_probability,
                                   :mse_collapse_fmsy => mse_fmsy.collapse_probability,
                                   :mse_collapse_cury => mse_cury.collapse_probability,
                                   :mse_collapse_escapement => mse_esc.collapse_probability,
                                   :mse_yield_cury => mse_cury.mean_yield,
                                   :mse_yield_fishwar => mse_war.mean_yield,
                                   :mse_p_below_blim_cury => mse_cury.p_below_blim,
                                   :mse_p_below_blim_fishwar => mse_war.p_below_blim,
                                   :expected_utility_recommended => maximum(meu_res.scores),
                                   :expected_gain_over_baseline =>
                                       maximum(DecisionAnalysis.expected_gain_over_baseline(dp)))

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :evppi_warming_regime_threshold => evppi_thr,
                                       :evppi_iuu_compliance_leakage => evppi_iuu,
                                       :evppi_predator_saturation_exponent => evppi_exp,
                                       :evsi_acoustic_vms_audit => evsi_audit,
                                       :enbs_acoustic_vms_audit => enbs_audit,
                                       :robust_evpi_gamma_maximin =>
                                           Float64(rob_evpi.value),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    stages = (;
              foodweb=(; balance=bal, trophic=tl, ena, mti, ecosim_base, ecosim_topdown,
                       sim_coop_stable, sim_fishwar_warm, sim_cury_warm, sim_topdown_warm),
              stability=(; J_base, J_topdown, cj_base, cj_topdown, jprof_base, alpha_mat,
                         feas_res),
              diversity=(; hill_q1_coop, hill_q2_coop, hill_q1_war, shannon_coop,
                         evenness_coop, evenness_war),
              resilience=(; pot_prec, pot_heavy, x_ews, t_ews, ews_res),
              games=(; gfw_model, gfw_eq, gfw_sim_nash, gfw_sim_coop, coop_game, shapley,
                     banzhaf, shapley_in_core, nb_sol),
              mse=(; om, obs_err, impl_err, mse_comp, mse_war, mse_fmsy, mse_cury, mse_esc),
              decision=(; payoff_table=pt, problem=dp, credal_problem=dp_credal, meu_res,
                        gamma_res, regret_res, exp_audit, rob_evpi))

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end

_register_case_study!(:transboundary_fisheries, transboundary_fisheries_spec)
