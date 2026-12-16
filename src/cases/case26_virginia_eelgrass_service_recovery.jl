# ==============================================================================
# Case Study 26: Virginia Coast Reserve Eelgrass (Zostera marina) Restoration,
# Clarity-Feedback Bistability & Ecosystem Service Recovery (Orth et al. 2020)
# ==============================================================================

"""
    virginia_eelgrass_service_recovery_spec() -> CaseStudySpec

Return the audited `:published` provenance specification for Case Study 26
(`26_virginia_eelgrass_service_recovery`), anchored directly in the two-decade
Virginia Coast Reserve (VCR) *Zostera marina* seed-broadcasting restoration
programme (Orth et al. 2020, *Science Advances* 6:eabc6434, DOI
`10.1126/sciadv.abc6434`).

Beginning in 1999 across four Virginia coastal bays, broadcast seeding (~213 ha seeded
cumulatively) triggered positive sediment-stabilization and water-clarity feedbacks that
expanded restored eelgrass meadows to 3,612 ha, drove sediment organic carbon and
nitrogen accumulation following a ~9-year maturation lag, and supported multi-fold
invertebrate and finfish recovery. Crucially, the programme is a non-randomized
longitudinal management outcome with distinct recovery trajectories for mapped meadow
area versus lagged carbon and faunal ecosystem services.

All 13 literature parameters, verified BibTeX keys, and 4 explicit knowledge gaps are
validated via [`verify_provenance`](@ref).
"""
function virginia_eelgrass_service_recovery_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :restoration_start_year,
            "Initiation year of large-scale Zostera marina seed broadcasting in the Virginia Coast Reserve",
            1999.0, 1999.0, 2001.0, "year",
            :empirical,
            ["Orth2020"],
            "Virginia Coast Reserve coastal lagoons (South Bay, Cobb Bay, Hog Island Bay, Spider Crab Bay)",
            "Orth et al. (2020) document continuous broadcast seeding starting in 1999 (with large-scale expansion from 2001 onward).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :restored_meadow_area_ha,
            "Restored Zostera marina meadow area achieved across VCR coastal bays",
            3612.0, 3200.0, 3900.0, "ha",
            :empirical,
            ["Orth2020"],
            "Aerial mapping of restored Virginia Coast Reserve seagrass meadows",
            "Orth et al. (2020) report expansion to 3,612 ha of restored eelgrass meadow by 2018 following natural recruitment beyond initial seeded plots.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :cumulative_seeded_area_ha,
            "Cumulative directly seeded area triggering spontaneous landscape expansion",
            213.0, 180.0, 250.0, "ha",
            :empirical,
            ["Orth2020"],
            "VCR broadcast seeding footprint (74.5 million seeds across ~213 ha)",
            "Direct seed broadcasting over ~213 ha catalyzed a >16-fold natural expansion to 3,612 ha once meadows crossed local sediment-stabilization thresholds (Orth et al. 2020).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :turbidity_reduction_fraction,
            "Fractional reduction in suspended-sediment turbidity inside established eelgrass meadows",
            0.46, 0.28, 0.62, "fraction",
            :empirical,
            ["Orth2020", "Scheffer2001"],
            "VCR water-quality monitoring inside restored meadows vs unvegetated bare bays",
            "Dense eelgrass canopies baffle wave energy and stabilize bottom sediments, lowering turbidity and reinforcing light penetration via positive feedback (Orth et al. 2020; Scheffer et al. 2001).";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :sediment_carbon_accumulation_rate,
            "Mature restored eelgrass sediment organic carbon accumulation rate",
            0.36, 0.18, 0.62, "t C ha^-1 yr^-1",
            :empirical,
            ["Orth2020"],
            "VCR South Bay chronosequence sediment cores (0-20 yr post-seeding)",
            "Orth et al. (2020) measured accelerating blue-carbon storage in restored sediments once meadows matured past the ~9-year establishment phase.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :sediment_nitrogen_accumulation_rate,
            "Mature restored eelgrass sediment nitrogen sequestration rate",
            0.032, 0.015, 0.058, "t N ha^-1 yr^-1",
            :empirical,
            ["Orth2020"],
            "VCR sediment core nitrogen profiles across restored meadow age classes",
            "Sediment nitrogen burial co-accumulated with organic carbon in mature eelgrass meadows, enhancing coastal nutrient retention (Orth et al. 2020).";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :faunal_biomass_recovery_multiplier,
            "Multi-fold increase in invertebrate and finfish biomass in restored meadows vs bare flats",
            4.2, 2.4, 7.5, "fold-change",
            :empirical,
            ["Orth2020"],
            "VCR seine and benthic invertebrate surveys across restored vs unvegetated flats",
            "Restored Zostera meadows supported multi-fold higher invertebrate and fish biomass and diversity than adjacent bare sediment flats (Orth et al. 2020).";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :carbon_service_lag_years,
            "Time lag between initial meadow colonization and rapid sediment carbon/nitrogen sequestration",
            9.0, 6.0, 12.0, "years",
            :empirical,
            ["Orth2020"],
            "VCR chronosequence comparing aerial meadow area vs sediment C/N stocks",
            "Orth et al. (2020) showed that sediment carbon and nitrogen pools remained modest during early colonization and surged roughly 9 years after seeding, decoupling area from service delivery.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :bistable_density_threshold,
            "Critical relative seagrass cover threshold separating turbid-bare and clear-meadow basins",
            0.28, 0.16, 0.44, "relative cover",
            :meta_analysis,
            ["Orth2020", "Scheffer2001", "Scheffer2015", "Carpenter2001"],
            "Shallow coastal lagoon macrophyte–turbidity alternative stable state literature",
            "Positive sediment-stabilization feedback creates a bistable Allee/clarity threshold below which resuspension traps lagoons in an unvegetated turbid state.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :bay_trajectory_heterogeneity_tau,
            "Between-bay heterogeneity SD in log response ratio of restoration recovery",
            0.28, 0.12, 0.5, "lnRR",
            :meta_analysis,
            ["Orth2020", "IntHout2016", "NakagawaSantos2012"],
            "Cross-bay synthesis across South, Cobb, Hog Island, and Spider Crab Bays",
            "Hydrodynamic exposure, fetch, and depth differences generate substantial cross-bay variability in meadow expansion speed and sediment carbon accumulation.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :seeding_effort_cost_index,
            "Relative annual operational cost index of seed harvesting and broadcast seeding per target block",
            1.0, 0.6, 1.6, "cost index",
            :empirical,
            ["Orth2020", "Runge2011", "Canessa2015"],
            "VCR mechanical/manual Zostera marina seed harvesting and broadcast programme",
            "Broadcast seeding is dramatically cheaper per hectare than shoot transplantation, yet still competes with monitoring and heatwave-buffer budgets.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :unmeasured_water_quality_confounding,
            "Fraction of longitudinal VCR recovery potentially attributable to concurrent regional water-quality or climate trends",
            0.22, 0.04, 0.52, "fraction",
            :knowledge_gap,
            ["Orth2020", "Christie2019", "Underwood1994", "CinelliHazlett2020"],
            "Non-randomized longitudinal restoration outcome without randomized control bays (unmeasured)",
            "Genuine causal-inference gap: VCR restoration was an operational management programme rather than a randomized trial, so unmeasured regional water-quality improvements or hydrodynamic shifts could confound naive pre/post attributions.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :marine_heatwave_tipping_stress,
            "Future summer marine heatwave mortality pressure pushing Z. marina toward the turbid-state fold bifurcation",
            0.32, 0.1, 0.65, "stress index",
            :knowledge_gap,
            ["Orth2020", "Scheffer2015", "Ashwin2012Tipping", "Temmerman2013"],
            "Mid-Atlantic summer >28-30 degC thermal anomalies on restored VCR eelgrass (unmeasured future regime)",
            "Genuine dynamical-resilience gap: Zostera marina sits near its southern thermal limit in Virginia; severe summer heatwaves can erode shoot density below the sediment-stabilization threshold and trigger hysteretic collapse.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_longitudinal_confounding,
            :unmeasured_water_quality_confounding,
            "VCR eelgrass recovery is a non-randomized longitudinal management outcome where concurrent regional water-quality or climate shifts could confound pre/post attributions.",
            "Over-attributing passive regional clarity improvements to broadcast seeding can misallocate future seeding effort into hydrodynamically unsuitable bays.",
            "Longitudinal MBACI estimation paired with Cinelli-Hazlett ovb_sensitivity and VanderWeele-Ding e_value in EcologicalCausalInference.jl.",
            "Multi-bay stratified BACI monitoring with paired unseeded hydrodynamic reference flats and continuous turbidity/nutrient logging.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.0
        ),
        KnowledgeGap(
            :gap_heatwave_clarity_tipping,
            :marine_heatwave_tipping_stress,
            "Exact marine-heatwave thermal mortality threshold that destroys the clear-water eelgrass attractor and triggers hysteretic collapse back to a turbid bare state is uncertain.",
            "Stopping seeding prematurely leaves newly expanded meadows near the fold bifurcation vulnerable to irreversible post-heatwave turbidity lock-in.",
            "1D bistable seagrass-turbidity potential landscape (potential_1d) and fold continuation (resilience_along) in DynamicalResilience.jl coupled into DecisionAnalysis VOI.",
            "Continuous bottom-water thermal/PAR sensor arrays paired with post-heatwave shoot-density and sediment-resuspension pulse-recovery transects.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.4
        ),
        KnowledgeGap(
            :gap_area_vs_service_proxy_lag,
            :observational_proxy,
            "Annual aerial meadow-area mapping is a lagging, Blackwell-deficient proxy for mature sediment carbon sequestration, faunal biomass, and proximity to the clarity fold threshold.",
            "Evaluating restoration solely on mapped hectares hides thin, young, or heat-stressed meadows that have not yet secured sediment carbon or clarity-basin stability.",
            "Imperfect-observation POMDP in AdaptiveManagement.jl and Blackwell deficiency / garbling audit in audit_resilience_side_effects.",
            "Integrated monitoring combining aerial mapping with benthic sediment-core C/N chronosequences, water-clarity sensors, and faunal seine surveys.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.9
        ),
        KnowledgeGap(
            :gap_bay_transfer_heterogeneity,
            :bay_trajectory_heterogeneity_tau,
            "Substantial cross-bay heterogeneity in sediment-stabilization speed and carbon accumulation limits transferability of South Bay trajectories to untested coastal lagoons.",
            "High prediction-interval width means new coastal bays may fail to cross the clarity threshold under fixed low-density seeding prescriptions.",
            "REML + HKSJ meta-analysis and Higgins-Thompson-Spiegelhalter prediction interval in EcologicalMetaAnalysis.jl.",
            "Cross-bay multi-lagoon pilot seeding blocks stratified by fetch, depth, and baseline suspended-sediment regime.",
            :medium;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.1
        ),
    ]

    summary = "Empirical Virginia Coast Reserve Zostera marina restoration case study (Orth et al. 2020, Science Advances) uniting 1D bistable seagrass–turbidity potential landscapes and fold continuation (DynamicalResilience), non-randomized longitudinal MBACI + OVB/E-value confounding sensitivity (EcologicalCausalInference), cross-bay REML+HKSJ trajectory synthesis and prediction intervals (EcologicalMetaAnalysis), sequential adaptive seeding MDP/POMDP (AdaptiveManagement), sensitivity-vs-VOI diagnostics (EcologicalSensitivity), restoration strategy VOI (DecisionAnalysis), and mapped-area vs latent clarity-basin/carbon-service guardrail auditing."

    return CaseStudySpec(
        :virginia_eelgrass_service_recovery,
        "26_virginia_eelgrass_service_recovery",
        "Virginia Coast Reserve Eelgrass Restoration, Clarity-Feedback Bistability & Ecosystem Service Recovery",
        "Temperate coastal lagoon Zostera marina meadows under positive sediment-stabilization clarity feedbacks, blue-carbon accumulation, and marine heatwave stress",
        "Virginia Coast Reserve (South, Cobb, Hog Island, and Spider Crab Bays), Virginia, USA",
        String[],
        [
            :DynamicalResilience,
            :EcologicalCausalInference,
            :EcologicalMetaAnalysis,
            :AdaptiveManagement,
            :EcologicalSensitivity,
            :DecisionAnalysis,
        ],
        [:ResilienceCore],
        params,
        gaps,
        [
            "Orth2020",
            "Scheffer2001",
            "Scheffer2015",
            "Carpenter2001",
            "Dakos2012",
            "BoettigerHastings2012",
            "Menck2013BasinStability",
            "Ashwin2012Tipping",
            "Temmerman2013",
            "Christie2019",
            "Underwood1994",
            "CinelliHazlett2020",
            "VanderWeeleDing2017",
            "HernanRobins2020",
            "Hedges1999",
            "NakagawaSantos2012",
            "IntHout2016",
            "Saltelli2010",
            "StrongOakleyBrennan2014",
            "Runge2011",
            "Canessa2015",
            "Rist2014",
            "Bishop1978",
        ],
        summary,
        :published
    )
end

# 1D seagrass-turbidity bistable ODE RHS (SciML-free DynamicalResilience function API):
# Positive sediment-stabilization clarity feedback S^2 / (S^2 + h^2) creates two alternative
# attractors (bare turbid lagoon S ~ 0 vs dense clear-water meadow S ~ 0.85) under moderate stress.
function _case26_eelgrass_clarity_rhs(u, p, t)
    S = max(u[1], 0.0)
    clarity_feedback = (S^2 + p.c_base) / (S^2 + p.h_turb^2)
    dS = p.r_growth * S * (1.0 - S) * clarity_feedback - (p.m0 + p.m_heat) * S + p.u_seed
    return [dS]
end

"""
    virginia_eelgrass_service_recovery_scenario(; n_bays_panel = 12, n_years_panel = 10,
                                                pomdp_horizon = 12, n_mc = 360,
                                                seed = 2026) -> NamedTuple

Construct the empirical Virginia Coast Reserve *Zostera marina* restoration scenario for
Case Study 26 (`26_virginia_eelgrass_service_recovery`), parameterizing the 1D
seagrass–turbidity bistable clarity model, longitudinal bay-year monitoring panel,
cross-bay service trajectory synthesis dataset, and adaptive seeding POMDP horizon.
"""
function virginia_eelgrass_service_recovery_scenario(;
        n_bays_panel::Int = 12,
        n_years_panel::Int = 10,
        pomdp_horizon::Int = 12,
        n_mc::Int = 360,
        seed::Integer = 2026
    )
    spec = virginia_eelgrass_service_recovery_spec()
    h_turb = parameter_value(spec, :bistable_density_threshold)

    p_baseline = (;
        r_growth = 2.0,
        c_base = 0.004,
        h_turb = h_turb,
        m0 = 0.26,
        m_heat = 0.14,
        u_seed = 0.008,
    )
    p_heatwave = (;
        r_growth = 2.0,
        c_base = 0.004,
        h_turb = h_turb,
        m0 = 0.26,
        m_heat = 0.34,
        u_seed = 0.008,
    )

    return (;
        spec,
        p_baseline,
        p_heatwave,
        n_bays_panel,
        n_years_panel,
        pomdp_horizon,
        n_mc,
        seed = Int(seed),
    )
end

"""
    run_virginia_eelgrass_service_recovery(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Case Study 26 (`26_virginia_eelgrass_service_recovery`, `:published`, Orth et al.
2020) across six integrated stages:

1. `DynamicalResilience`: 1D seagrass–turbidity bistable potential landscape
   (`potential_1d` at baseline vs marine-heatwave stress) and fold-bifurcation
   continuation (`resilience_along`) along heatwave mortality stress capturing positive
   sediment-stabilization clarity feedback.
2. `EcologicalCausalInference`: Non-randomized longitudinal pre/post bay monitoring
   analysis (`fit_mbaci`), Cinelli–Hazlett omitted-variable sensitivity
   (`ovb_sensitivity`), and VanderWeele–Ding `e_value` testing robustness against
   concurrent regional water-quality and climate trends.
3. `EcologicalMetaAnalysis`: Cross-bay and multi-service (clarity/area vs carbon/faunal)
   trajectory synthesis via `escalc(:lnRR)`, REML + HKSJ `fit_meta_analysis`, and
   Higgins–Thompson–Spiegelhalter `prediction_interval`.
4. `AdaptiveManagement`: Four-state sequential adaptive seeding `EcologicalMDP`
   (`value_iteration`) and imperfect-aerial-survey `EcologicalPOMDP` (`solve_qmdp`,
   `solve_pbvi`, `simulate_pomdp`) comparing continue-seeding vs hold-and-monitor policies.
5. `EcologicalSensitivity`: QMC Sobol (`sobol_indices`), PRCC (`prcc`), and
   `compare_sensitivity_vs_voi` across inter-annual storm turbidity noise, bistable
   clarity threshold, marine heatwave stress, and longitudinal confounding.
6. `DecisionAnalysis` & [`audit_resilience_side_effects`](@ref): Evaluates four
   restoration strategies (`:stop_seeding_passive_expansion`, `:targeted_threshold_seeding`,
   `:broad_annual_seed_broadcasting`, `:adaptive_clarity_gated_seeding`) over 8 epistemic
   states with `evpi`, per-axis `evppi`, `evsi`/`enbs`, `robust_evpi`, and an
   observable-area vs latent clarity-basin and carbon/faunal guardrail audit.
"""
function run_virginia_eelgrass_service_recovery(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    sc = virginia_eelgrass_service_recovery_scenario(; seed, kwargs...)
    spec = sc.spec

    # Verified literature parameters
    restored_ha = parameter_value(spec, :restored_meadow_area_ha)
    seeded_ha = parameter_value(spec, :cumulative_seeded_area_ha)
    turb_red = parameter_value(spec, :turbidity_reduction_fraction)
    c_rate = parameter_value(spec, :sediment_carbon_accumulation_rate)
    faunal_mult = parameter_value(spec, :faunal_biomass_recovery_multiplier)
    c_lag = parameter_value(spec, :carbon_service_lag_years)
    h_thr = parameter_value(spec, :bistable_density_threshold)
    conf_base = parameter_value(spec, :unmeasured_water_quality_confounding)
    heat_base = parameter_value(spec, :marine_heatwave_tipping_stress)

    # ==========================================================================
    # Stage 1: DynamicalResilience — 1D Seagrass–Turbidity Potential & Fold Curve
    # ==========================================================================
    pot_base = DynamicalResilience.potential_1d(
        _case26_eelgrass_clarity_rhs,
        [0.8], (0.0, 40.0), sc.p_baseline,
        (0.005, 0.99); n = 400, sigma = 0.08
    )
    pot_heat = DynamicalResilience.potential_1d(
        _case26_eelgrass_clarity_rhs,
        [0.8], (0.0, 40.0), sc.p_heatwave,
        (0.005, 0.99); n = 400, sigma = 0.08
    )

    # Extract clear-meadow (upper attractor) escape barrier depth & Kramers escape time
    function _upper_barrier_stats(pot)
        if isempty(pot.barriers)
            return (0.0, 1.0)
        end
        # Pick barrier associated with the highest-cover attractor (largest x)
        best_b = pot.barriers[argmax([b.attractor for b in pot.barriers])]
        kt = isfinite(best_b.kramers_time) ? min(best_b.kramers_time, 1.0e9) : 1.0e9
        return (Float64(best_b.barrier), Float64(kt))
    end
    barrier_base, kramers_base = _upper_barrier_stats(pot_base)
    barrier_heat, kramers_heat = _upper_barrier_stats(pot_heat)

    # Continuation along marine heatwave stress m_heat tracking the clear-water meadow branch
    heat_grid = collect(range(0.05, 0.65; length = 41))
    cont_heat = DynamicalResilience.resilience_along(
        _case26_eelgrass_clarity_rhs,
        [0.85], (0.0, 40.0), sc.p_baseline,
        (p, v) -> (;
            p.r_growth, p.c_base, p.h_turb, p.m0,
            m_heat = v, p.u_seed,
        ),
        heat_grid
    )
    fold_heat_est = cont_heat.transition === nothing ? 0.55 : Float64(cont_heat.transition.estimate)

    # ==========================================================================
    # Stage 2: EcologicalCausalInference — Longitudinal Pre/Post Contrast & OVB
    # ==========================================================================
    c_rng = Xoshiro(UInt64(seed) + 101)
    n_sites = sc.n_bays_panel
    n_yrs = sc.n_years_panel
    unit_v = Int[]
    time_v = Int[]
    treat_v = Float64[]
    after_v = Float64[]
    y_service = Float64[]

    # 6 seeded lagoon sub-basins vs 6 unseeded bare reference flats across 10 periods
    # (periods 1-3 pre-seeding, 4-10 post-seeding, with a positive concurrent regional
    # water-quality trend so naive before/after overstates seeding effect!)
    site_fe = 0.25 .* randn(c_rng, n_sites)
    regional_wq_trend = Float64[0.0, 0.04, 0.08, 0.14, 0.19, 0.24, 0.28, 0.32, 0.35, 0.38]
    for s in 1:n_sites
        is_seeded = s <= div(n_sites, 2)
        for t in 1:n_yrs
            is_after = t >= 4
            # Progressive post-seeding clarity + faunal/carbon service gain
            seeding_gain = (is_seeded && is_after) ? (0.48 + 0.14 * (t - 4)) : 0.0
            y_val = 1.2 + site_fe[s] + regional_wq_trend[t] + seeding_gain + 0.16 * randn(c_rng)
            push!(unit_v, s)
            push!(time_v, t)
            push!(treat_v, is_seeded ? 1.0 : 0.0)
            push!(after_v, is_after ? 1.0 : 0.0)
            push!(y_service, y_val)
        end
    end

    # Naive pre/post change on seeded bays only (confounded by regional water-quality trend!)
    seeded_pre = Float64[y_service[i] for i in eachindex(y_service) if treat_v[i] == 1.0 && after_v[i] == 0.0]
    seeded_post = Float64[y_service[i] for i in eachindex(y_service) if treat_v[i] == 1.0 && after_v[i] == 1.0]
    naive_prepost_diff = mean(seeded_post) - mean(seeded_pre)

    mbaci_vcr = EcologicalCausalInference.fit_mbaci(
        y_service, unit_v, time_v, treat_v, after_v;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 149,
        rng = Xoshiro(UInt64(seed) + 102)
    )
    ovb_vcr = EcologicalCausalInference.ovb_sensitivity(
        mbaci_vcr.estimate, mbaci_vcr.se, max(n_sites - 2, 8); q = 1.0, alpha = 0.05
    )
    eval_vcr = EcologicalCausalInference.e_value(
        mbaci_vcr.estimate; se = mbaci_vcr.se, sd = 0.55, measure = :md
    )

    # ==========================================================================
    # Stage 3: EcologicalMetaAnalysis — Cross-Bay & Multi-Service Synthesis
    # ==========================================================================
    # 8 bay-service trajectory records spanning the 4 VCR bays (South, Cobb, Hog Island,
    # Spider Crab) across clarity/habitat vs lagged carbon/faunal service metrics
    bay_labels = String[
        "SouthBay_HabitatClarity", "CobbBay_HabitatClarity",
        "HogIslandBay_HabitatClarity", "SpiderCrabBay_HabitatClarity",
        "SouthBay_CarbonFauna", "CobbBay_CarbonFauna",
        "HogIslandBay_CarbonFauna", "SpiderCrabBay_CarbonFauna",
    ]
    m1_bay = Float64[2.65, 2.15, 2.38, 1.42, 2.25, 1.58, 1.72, 1.08]
    sd1_bay = Float64[0.42, 0.38, 0.4, 0.34, 0.44, 0.38, 0.36, 0.3]
    n1_bay = Int[20, 18, 18, 14, 18, 16, 16, 12]
    m2_bay = fill(1.0, 8)
    sd2_bay = fill(0.26, 8)
    n2_bay = Int[20, 18, 18, 14, 18, 16, 16, 12]

    es_vcr = EcologicalMetaAnalysis.escalc(
        :lnRR; m1 = m1_bay, sd1 = sd1_bay, n1 = n1_bay,
        m2 = m2_bay, sd2 = sd2_bay, n2 = n2_bay, study_labels = bay_labels
    )
    meta_vcr = EcologicalMetaAnalysis.fit_meta_analysis(
        es_vcr; method = :REML, hksj = true, level = 0.95
    )
    pi_vcr = EcologicalMetaAnalysis.prediction_interval(
        meta_vcr; level = 0.95, method = :hts
    )

    # ==========================================================================
    # Stage 4: AdaptiveManagement — Sequential Adaptive Seeding MDP & POMDP
    # ==========================================================================
    am_states = Symbol[:bare_turbid, :patchy_subthreshold, :expanding_meadow, :mature_clear_meadow]
    am_actions = Symbol[:hold_and_monitor, :targeted_threshold_seeding, :broad_annual_seeding]
    am_obs = Symbol[:bare_aerial, :patchy_aerial, :dense_meadow_aerial]

    # Column-stochastic transitions T[a][s', s] capturing bistable threshold dynamics:
    # Below threshold (:bare_turbid / :patchy_subthreshold), passive holding rarely crosses;
    # once mature (:mature_clear_meadow), positive clarity feedback sustains meadows cheaply!
    T_hold = Float64[
        0.92 0.32 0.08 0.04;
        0.07 0.5 0.22 0.1;
        0.01 0.16 0.54 0.18;
        0.0 0.02 0.16 0.68
    ]
    T_targ = Float64[
        0.48 0.1 0.03 0.02;
        0.38 0.32 0.1 0.06;
        0.12 0.46 0.52 0.14;
        0.02 0.12 0.35 0.78
    ]
    T_broad = Float64[
        0.34 0.06 0.02 0.02;
        0.4 0.26 0.08 0.05;
        0.22 0.52 0.5 0.13;
        0.04 0.16 0.4 0.8
    ]
    # Rewards R[a, s]: mature clear meadows deliver highest carbon/faunal service; broad seeding
    # incurs unnecessary operational cost when meadow is already self-sustaining
    R_am = Float64[
        4.0 14.0 34.0 54.0;
        -2.0 18.0 33.0 46.0;
        -8.0 13.0 27.0 38.0
    ]
    # Aerial-survey observation kernels O[a][o, s]: aerial mapping confuses young expanding
    # meadows with mature sediment-stabilized carbon meadows
    O_aerial = Float64[
        0.9 0.22 0.04 0.01;
        0.09 0.64 0.34 0.12;
        0.01 0.14 0.62 0.87
    ]
    O_clarity = Float64[
        0.94 0.14 0.02 0.0;
        0.06 0.78 0.18 0.04;
        0.0 0.08 0.8 0.96
    ]

    mdp_vcr = AdaptiveManagement.EcologicalMDP(
        am_states, am_actions,
        Matrix{Float64}[T_hold, T_targ, T_broad],
        R_am; discount = 0.92, baseline = :hold_and_monitor
    )
    mdp_pol = AdaptiveManagement.value_iteration(mdp_vcr)
    pomdp_vcr = AdaptiveManagement.EcologicalPOMDP(
        mdp_vcr, am_obs,
        Matrix{Float64}[O_aerial, O_clarity, O_aerial];
        signal_of = :next
    )
    b0_vcr = Float64[0.15, 0.35, 0.35, 0.15]
    qmdp_vcr = AdaptiveManagement.solve_qmdp(pomdp_vcr; b0 = b0_vcr)
    pbvi_vcr = AdaptiveManagement.solve_pbvi(
        pomdp_vcr; b0 = b0_vcr, n_beliefs = 32, max_iter = 50,
        expansion_steps = 3, rng = Xoshiro(UInt64(seed) + 201)
    )
    pomdp_sim = AdaptiveManagement.simulate_pomdp(
        pomdp_vcr, pbvi_vcr, b0_vcr;
        horizon = sc.pomdp_horizon, rng = Xoshiro(UInt64(seed) + 202)
    )
    qmdp_val = Float64(AdaptiveManagement.alpha_value(qmdp_vcr, b0_vcr))
    pbvi_val = Float64(AdaptiveManagement.alpha_value(pbvi_vcr, b0_vcr))
    pbvi_action = AdaptiveManagement.alpha_action(pbvi_vcr, b0_vcr)

    # ==========================================================================
    # Stage 5: EcologicalSensitivity — Variance Sensitivity vs VOI
    # ==========================================================================
    s_rng = Xoshiro(UInt64(seed) + 301)
    pnames = Symbol[:storm_turbidity_noise, :bistable_threshold, :heatwave_stress, :wq_confounding]
    dists = (
        Distributions.Normal(0.0, 0.55),
        Distributions.Uniform(0.16, 0.44),
        Distributions.Uniform(0.1, 0.65),
        Distributions.Uniform(0.04, 0.52),
    )
    u_stop_fn = x -> 58.0 + 34.0 * x[1] - 42.0 * x[3] - 28.0 * (x[2] - 0.28) + 18.0 * x[4]
    u_targ_fn = x -> 53.0 + 34.0 * x[1] - 10.0 * x[3] + 38.0 * (x[2] - 0.28) - 24.0 * x[4]
    u_adapt_fn = x -> 51.0 + 34.0 * x[1] + 22.0 * (x[3] - 0.35) + 12.0 * (x[2] - 0.28) - 6.0 * x[4]

    sobol_vcr = EcologicalSensitivity.sobol_indices(
        u_targ_fn, collect(dists);
        N = 256, second_order = false, names = pnames, n_boot = 60,
        rng = Xoshiro(UInt64(seed) + 303)
    )

    n_mc = sc.n_mc
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(s_rng, dists[j])
    end
    y_stop_mc = Float64[u_stop_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_targ_mc = Float64[u_targ_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_adapt_mc = Float64[u_adapt_fn(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_vcr = EcologicalSensitivity.prcc(
        X_mc, y_targ_mc; names = pnames, n_boot = 60, rng = Xoshiro(UInt64(seed) + 304)
    )
    u_samples = (;
        storm_turbidity_noise = X_mc[:, 1],
        bistable_threshold = X_mc[:, 2],
        heatwave_stress = X_mc[:, 3],
        wq_confounding = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:stop_seeding_passive_expansion, :targeted_threshold_seeding, :adaptive_clarity_gated_seeding],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(
            reshape(y_stop_mc, 1, n_mc),
            reshape(y_targ_mc, 1, n_mc),
            reshape(y_adapt_mc, 1, n_mc)
        )
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :stop_seeding_passive_expansion)
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_targ_mc;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Xoshiro(UInt64(seed) + 305)
    )

    # ==========================================================================
    # Stage 6: DecisionAnalysis & Resilience Side-Effect Audit
    # ==========================================================================
    actions = Symbol[
        :stop_seeding_passive_expansion,
        :targeted_threshold_seeding,
        :broad_annual_seed_broadcasting,
        :adaptive_clarity_gated_seeding,
    ]

    # 8 states crossing heatwave_stress (mild/severe) × bistable_threshold (low/high) × wq_confounding (low/high)
    heat_levels = ((:mild_heat, 0.14), (:severe_heat, 0.44))
    thr_levels = ((:low_threshold, 0.2), (:high_threshold, 0.4))
    wq_levels = ((:seeding_driven, 0.08), (:wq_confounded, 0.44))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_heat = Symbol[]
    part_thr = Symbol[]
    part_wq = Symbol[]

    for (hl, hv) in heat_levels, (tl, tv) in thr_levels, (wl, wv) in wq_levels
        sn = Symbol(hl, :_, tl, :_, wl)
        push!(state_names, sn)
        push!(state_meta, (; name = sn, heat = hv, thr = tv, wq = wv))
        push!(part_heat, hl)
        push!(part_thr, tl)
        push!(part_wq, wl)
    end

    expansion_ratio = restored_ha / seeded_ha
    service_scale = log(faunal_mult) + 10.0 * c_rate

    # Primary long-term coastal ecosystem-service utility Q_service
    # Observable short-term mapped-hectares-per-dollar KPI Q_area_kpi
    Q_service = Matrix{Float64}(undef, length(actions), length(state_names))
    Q_area_kpi = Matrix{Float64}(undef, length(actions), length(state_names))
    R_clarity = Matrix{Float64}(undef, length(actions), length(state_names))
    R_carbon = Matrix{Float64}(undef, length(actions), length(state_names))

    for (j, st) in enumerate(state_meta)
        # Proximity to heatwave fold bifurcation from Stage 1 continuation
        fold_margin = max(0.0, fold_heat_est - st.heat)
        seeding_eff = 1.0 - 0.65 * st.wq

        # Action 1: Stop seeding / passive expansion (wins when mild heat + low threshold +
        # wq-confounded passive clarity; fails badly under severe heatwaves or high thresholds!)
        Q_service[1, j] = 66.0 + 42.0 * fold_margin - 48.0 * st.thr + 22.0 * st.wq - 28.0 * st.heat
        Q_area_kpi[1, j] = 86.0 + 10.0 * fold_margin - 8.0 * st.thr
        R_clarity[1, j] = clamp(0.45 + 0.9 * fold_margin - 0.45 * st.thr, 0.1, 0.98)
        R_carbon[1, j] = clamp(0.5 + 0.6 * fold_margin - 0.35 * st.thr, 0.1, 0.98)

        # Action 2: Targeted threshold seeding (wins under mild heat + high threshold +
        # genuine seeding-driven clarity without paying full sensor-gating overhead)
        Q_service[2, j] = 56.0 + 36.0 * fold_margin + 46.0 * seeding_eff * (0.3 + st.thr) +
            1.4 * service_scale - 30.0 * st.heat - 8.0
        Q_area_kpi[2, j] = 82.0 + 8.0 * seeding_eff - 5.0 * st.heat
        R_clarity[2, j] = clamp(0.68 + 0.65 * fold_margin + 0.18 * seeding_eff - 0.28 * st.thr, 0.1, 0.98)
        R_carbon[2, j] = clamp(0.66 + 0.5 * fold_margin + 0.14 * seeding_eff - 0.2 * st.thr, 0.1, 0.98)

        # Action 3: Broad annual seed broadcasting (high upfront area expansion KPI, higher cost,
        # wastes effort on already-mature or wq-confounded flats)
        Q_service[3, j] = 52.0 + 28.0 * fold_margin + 32.0 * seeding_eff +
            1.2 * service_scale - 22.0 * st.heat - 14.0
        Q_area_kpi[3, j] = 89.5 + 6.0 * seeding_eff - 4.0 * st.heat
        R_clarity[3, j] = clamp(0.72 + 0.6 * fold_margin + 0.12 * seeding_eff - 0.22 * st.thr, 0.1, 0.98)
        R_carbon[3, j] = clamp(0.62 + 0.45 * fold_margin + 0.1 * seeding_eff - 0.24 * st.thr, 0.1, 0.98)

        # Action 4: Adaptive clarity-gated seeding (pays sensor/adaptive overhead in mild years,
        # but wins decisively under severe marine heatwave tipping stress!)
        Q_service[4, j] = 57.0 + 26.0 * fold_margin + 30.0 * seeding_eff * (0.4 + 0.5 * st.thr) +
            1.5 * service_scale + 18.0 * st.heat - 11.5
        Q_area_kpi[4, j] = 79.0 + 7.0 * seeding_eff - 2.0 * st.heat
        R_clarity[4, j] = clamp(0.84 + 0.35 * fold_margin + 0.08 * seeding_eff - 0.08 * st.thr, 0.1, 0.98)
        R_carbon[4, j] = clamp(0.82 + 0.3 * fold_margin + 0.08 * seeding_eff - 0.06 * st.thr, 0.1, 0.98)
    end

    pt_service = DecisionAnalysis.PayoffTable(actions, state_names, Q_service)
    pt_area_kpi = DecisionAnalysis.PayoffTable(actions, state_names, Q_area_kpi)
    pt_clarity = DecisionAnalysis.PayoffTable(actions, state_names, R_clarity)
    pt_carbon = DecisionAnalysis.PayoffTable(actions, state_names, R_carbon)

    function _case26_prior(p_sev_heat::Float64, p_hi_thr::Float64, p_wq_conf::Float64)
        w = Vector{Float64}(undef, length(state_meta))
        for (j, st) in enumerate(state_meta)
            w1 = st.heat > 0.25 ? p_sev_heat : (1.0 - p_sev_heat)
            w2 = st.thr > 0.3 ? p_hi_thr : (1.0 - p_hi_thr)
            w3 = st.wq > 0.25 ? p_wq_conf : (1.0 - p_wq_conf)
            w[j] = w1 * w2 * w3
        end
        return w ./ sum(w)
    end

    prior_base = _case26_prior(0.45, 0.5, 0.35)
    prior_precaut = _case26_prior(0.72, 0.68, 0.55)
    prior_opt = _case26_prior(0.22, 0.32, 0.18)

    belief_base = DecisionAnalysis.FiniteBelief(state_names, prior_base)
    credal = DecisionAnalysis.CredalSet(state_names, [prior_base, prior_precaut, prior_opt])

    dp_service = DecisionAnalysis.DecisionProblem(
        pt_service, belief_base; baseline = :stop_seeding_passive_expansion
    )
    dp_credal = DecisionAnalysis.DecisionProblem(
        pt_service, credal; baseline = :stop_seeding_passive_expansion
    )

    meu_res = DecisionAnalysis.decide(dp_service, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = _require_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp_service))
    evppi_heat = Float64(DecisionAnalysis.evppi(dp_service, part_heat))
    evppi_thr = Float64(DecisionAnalysis.evppi(dp_service, part_thr))
    evppi_wq = Float64(DecisionAnalysis.evppi(dp_service, part_wq))
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal; rule = DecisionAnalysis.GammaMaximin())

    # Active water-clarity + benthic sediment-core + thermal-logger monitoring reference
    L_clarity_mon = Matrix{Float64}(undef, 8, 8)
    for s in 1:8, z in 1:8
        L_clarity_mon[z, s] = z == s ? 0.84 : (0.16 / 7.0)
    end
    exp_clarity_mon = DecisionAnalysis.Experiment(
        L_clarity_mon;
        signals = Symbol[Symbol(:clarity_sensor_, i) for i in 1:8],
        states = state_names,
        cost = 0.9
    )
    evsi_clarity = Float64(DecisionAnalysis.evsi(dp_service, exp_clarity_mon))
    enbs_clarity = Float64(DecisionAnalysis.enbs(dp_service, exp_clarity_mon))

    # Passive annual aerial-area mapping only: strict Blackwell garbling of clarity+core monitoring
    G_aerial = Float64[
        0.66 0.62 0.56 0.52 0.44 0.4 0.36 0.32;
        0.34 0.38 0.44 0.48 0.56 0.6 0.64 0.68
    ]
    exp_aerial_proxy = DecisionAnalysis.garble(
        exp_clarity_mon, G_aerial;
        signals = Symbol[:high_mapped_area, :low_mapped_area],
        cost = 0.2
    )

    resilience_audit = audit_resilience_side_effects(
        pt_area_kpi,
        belief_base,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :clarity_basin_margin,
                "Clear-water seagrass basin stability margin above turbid fold bifurcation",
                pt_clarity;
                threshold = 0.78,
                min_prob = 0.75,
                definition = EcologicalInterfaces.StructuralStabilityResilience()
            ),
            ResilienceGuardrail(
                :carbon_faunal_service_floor,
                "Mature sediment carbon/nitrogen and faunal service delivery floor",
                pt_carbon;
                threshold = 0.76,
                min_prob = 0.75,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
        ];
        observable_name = :mapped_area_kpi,
        baseline = :stop_seeding_passive_expansion,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :aerial_area_mapping_only,
                "Passive annual aerial meadow-area mapping proxy",
                exp_aerial_proxy
            ),
            ProxyChannelSpec(
                :clarity_thermal_sediment_array,
                "Active water-clarity, bottom-thermal & sediment-core monitoring",
                exp_clarity_mon
            ),
        ],
        reference_experiment = exp_clarity_mon,
        primary_resilience_axis = :clarity_basin_margin
    )

    metrics = Dict{Symbol, Float64}(
        :restored_meadow_area_ha => restored_ha,
        :seeded_to_restored_expansion_ratio => expansion_ratio,
        :turbidity_reduction_fraction => turb_red,
        :carbon_service_lag_years => c_lag,
        :potential_n_attractors_baseline => Float64(length(pot_base.attractors)),
        :potential_barrier_baseline => barrier_base,
        :potential_barrier_heatwave => barrier_heat,
        :kramers_escape_time_baseline => kramers_base,
        :kramers_escape_time_heatwave => kramers_heat,
        :fold_heatwave_stress_threshold => fold_heat_est,
        :causal_naive_prepost_diff => naive_prepost_diff,
        :causal_mbaci_att => mbaci_vcr.estimate,
        :causal_mbaci_se => mbaci_vcr.se,
        :causal_ovb_rv_q => ovb_vcr.rv_q,
        :causal_e_value_point => eval_vcr.point,
        :meta_grand_mean_lnrr => meta_vcr.mu,
        :meta_tau2 => meta_vcr.tau2,
        :meta_pi_lower => pi_vcr.lower,
        :meta_pi_upper => pi_vcr.upper,
        :pomdp_qmdp_value => qmdp_val,
        :pomdp_pbvi_value => pbvi_val,
        :pomdp_sim_mean_return => mean(pomdp_sim.discounted_return),
        :sensitivity_sobol_s1_storm => sobol_vcr.first_order[1],
        :sensitivity_sobol_st_heatwave => sobol_vcr.total_order[3],
        :sensitivity_has_priority_inversion =>
            sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :expected_utility_recommended => maximum(meu_res.scores),
        :expected_gain_over_baseline =>
            maximum(DecisionAnalysis.expected_gain_over_baseline(dp_service)),
        :audit_coerced_resilience =>
            resilience_audit.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible =>
            resilience_audit.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => resilience_audit.shadow_cost_mixed,
        :audit_shadow_cost_pure => resilience_audit.shadow_cost_pure,
        :audit_proxy_deficiency =>
            resilience_audit.proxy_channels[1].blackwell_deficiency,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => evpi_val,
        :evppi_heatwave_stress => evppi_heat,
        :evppi_bistable_threshold => evppi_thr,
        :evppi_water_quality_confounding => evppi_wq,
        :evsi_clarity_thermal_sediment => evsi_clarity,
        :enbs_clarity_thermal_sediment => enbs_clarity,
        :robust_evpi_gamma_maximin => Float64(rob_evpi.value),
        :robust_evpi_lower => Float64(rob_evpi.lower),
        :robust_evpi_upper => Float64(rob_evpi.upper),
        :sensitivity_mc_evpi => sens_vs_voi.evpi,
    )

    stages = (;
        scenario = sc,
        dynamical_resilience = (;
            pot_base, pot_heat, barrier_base, barrier_heat,
            kramers_base, kramers_heat, cont_heat, fold_heat_est,
        ),
        causal_longitudinal = (;
            naive_prepost_diff, mbaci_vcr, ovb_vcr, eval_vcr,
        ),
        meta_synthesis = (; es_vcr, meta_vcr, pi_vcr),
        adaptive_seeding = (;
            mdp_vcr, mdp_pol, pomdp_vcr, b0_vcr,
            qmdp_vcr, pbvi_vcr, pomdp_sim, qmdp_val, pbvi_val, pbvi_action,
        ),
        sensitivity = (; sobol_vcr, prcc_vcr, sens_vs_voi, dp_mc),
        decision = (;
            payoff_service = pt_service,
            payoff_area_kpi = pt_area_kpi,
            problem_service = dp_service,
            credal_problem = dp_credal,
            meu_res, gamma_res, regret_res, exp_clarity_mon, exp_aerial_proxy, rob_evpi,
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end

_register_case_study!(:virginia_eelgrass_service_recovery, virginia_eelgrass_service_recovery_spec)
