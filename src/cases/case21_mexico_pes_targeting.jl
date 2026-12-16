# Case Study 21: Mexico PSAH Payments for Ecosystem Services Targeting Trade-Offs
#
# Published empirical benchmark anchored in Alix-Garcia, Sims & Yanez-Pagans (2015, AEJ:
# Economic Policy) evaluating Mexico's national Payments for Hydrological Ecosystem Services
# (PSAH) beneficiary vs. rejected-applicant panel. Documents a 40-51% (baseline 45.5%)
# reduction in expected land-cover loss alongside small positive household poverty/wealth
# gains, and a measured distributional targeting trade-off: environmental additionality peaks
# in high-deforestation-risk localities whereas poverty gains peak in high-poverty,
# moderate-risk localities. Integrates EcologicalCausalInference, SocioEcologicalGames,
# EcologicalSensitivity, DecisionAnalysis (ConceptionSet + value_frame_voi + EVPI/EVPPI/EVSI),
# and audit_resilience_side_effects.

const _CASE21_KEY_CITATIONS = String[
    "AlixGarcia2015",
    "Ferraro2008",
    "CallawaySantAnna2021",
    "CinelliHazlett2020",
    "VanderWeeleDing2017",
    "Christie2019",
    "Saltelli2010",
    "StrongOakleyBrennan2014",
    "IPBES2022",
    "Pascual2023",
    "Mace2014",
    "Canessa2015",
    "Runge2011",
    "Bishop1978",
    "HolmstromMilgrom1991",
]

const _CASE21_ACTIONS = Symbol[
    :status_quo_untargeted,
    :deforestation_risk_targeting,
    :poverty_first_targeting,
    :constrained_pareto_targeting,
]

"""
    mexico_pes_targeting_spec() -> CaseStudySpec

Return the literature-backed [`CaseStudySpec`](@ref) for Case Study 21
(`21_mexico_pes_targeting`, category `:published`): Mexico's national Payments for
Hydrological Ecosystem Services (PSAH) program (`AlixGarcia2015`).

Anchors on the beneficiary vs. rejected-applicant quasi-experimental panel showing a
40-51% (baseline 45.5%) reduction in expected forest-cover loss, small positive
household poverty/wealth gains, and a sharp distributional targeting frontier where
avoided deforestation peaks in high-risk localities while poverty alleviation peaks in
high-poverty, moderate-risk localities. All 13 [`LiteratureParameter`](@ref) entries and
5 [`KnowledgeGap`](@ref) entries trace to verified citations in
`vignettes/references.bib`.
"""
function mexico_pes_targeting_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :psah_deforestation_reduction_frac,
            "Proportional reduction in expected land-cover loss under PSAH contracts",
            0.455, 0.4, 0.51, "proportion", :empirical,
            ["AlixGarcia2015"],
            "Mexico PSAH national beneficiary vs. rejected-applicant panel (AlixGarcia2015)",
            "PSAH enrollment reduced expected forest-cover loss by 40-51% (midpoint 45.5%) relative to matched rejected-applicant control localities.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :psah_baseline_annual_loss_high_risk,
            "Baseline annual deforestation hazard in high-risk eligible localities",
            0.024, 0.015, 0.038, "proportion yr^-1", :empirical,
            ["AlixGarcia2015"],
            "High-deforestation-risk PSAH applicant stratum (Mexico, 2003-2010)",
            "Localities closer to roads, markets, and pasture frontiers exhibit substantially higher counterfactual clearing rates, driving environmental additionality.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :psah_baseline_annual_loss_mod_risk,
            "Baseline annual deforestation hazard in high-poverty moderate-risk localities",
            0.008, 0.004, 0.014, "proportion yr^-1", :empirical,
            ["AlixGarcia2015"],
            "High-poverty / moderate-risk PSAH applicant stratum (Mexico, 2003-2010)",
            "Remote high-marginalization localities have lower baseline forest clearing pressure, reducing avoided hectares per dollar spent.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :psah_poverty_wealth_gain_sd,
            "Average household wealth/poverty-index improvement in beneficiary localities",
            0.035, 0.015, 0.06, "SD", :empirical,
            ["AlixGarcia2015"],
            "Mexico Census locality wealth & poverty panel matched to PSAH cohorts (AlixGarcia2015)",
            "PSAH produced small but statistically significant positive household wealth/poverty-alleviation gains across enrolled communities.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :psah_high_poverty_gain_multiplier,
            "Relative poverty-alleviation multiplier in high-poverty moderate-risk localities",
            1.85, 1.3, 2.4, "dimensionless", :empirical,
            ["AlixGarcia2015"],
            "Distributional heterogeneity across Mexican marginalization strata (AlixGarcia2015)",
            "Household welfare gains from PSAH cash transfers concentrate in high-poverty, moderate-risk localities rather than high-deforestation-risk frontiers.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :psah_payment_per_ha_usd,
            "Annual PSAH hydrological ecosystem service payment rate",
            35.0, 27.0, 45.0, "USD ha^-1 yr^-1", :empirical,
            ["AlixGarcia2015"],
            "CONAFOR PSAH national contract schedules (2003-2010)",
            "Standard flat per-hectare payment (~300-400 MXN/ha/yr) for cloud forest and temperate/tropical hydrological priority zones.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :psah_contract_duration_yr,
            "Standard PSAH conservation contract duration",
            5.0, 5.0, 5.0, "yr", :empirical,
            ["AlixGarcia2015"],
            "CONAFOR PSAH institutional contract design",
            "Conditional annual payments disbursed over a 5-year contract contingent on maintaining forest canopy cover.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :psah_compliance_monitoring_rate,
            "Annual satellite and field compliance verification probability",
            0.88, 0.75, 0.96, "proportion", :empirical,
            ["AlixGarcia2015", "Ferraro2008"],
            "CONAFOR satellite forest-cover compliance auditing",
            "High conditionality enforcement underpins observed deforestation reductions relative to unconditional subsidies.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :psah_opportunity_cost_high_risk_usd,
            "Estimated landowner clearing opportunity cost in high-risk zones",
            32.0, 22.0, 48.0, "USD ha^-1 yr^-1", :proxy_taxon,
            ["AlixGarcia2015", "Ferraro2008"],
            "PES asymmetric-information and agricultural-rent literature",
            "Higher pasture and crop rents near frontier markets tighten enrollment and compliance incentives in high-deforestation-risk localities.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Heterogeneous private opportunity costs create adverse selection under flat-rate PES payments (Ferraro2008)."
        ),
        LiteratureParameter(
            :psah_residual_selection_bias,
            "Potential residual time-varying selection bias between enrolled and rejected applicants",
            0.14, 0.02, 0.32, "proportion", :knowledge_gap,
            ["AlixGarcia2015", "CinelliHazlett2020", "VanderWeeleDing2017"],
            "Unmeasured time-varying local governance or market shocks in applicant panels",
            "Even when comparing accepted vs. rejected applicants with matching and DiD, unobserved local shocks may shift estimated additionality.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :psah_slippage_leakage_fraction,
            "Off-parcel deforestation leakage/slippage fraction inside or adjacent to enrolled ejidos",
            0.12, 0.02, 0.28, "proportion", :knowledge_gap,
            ["AlixGarcia2015", "Ferraro2008"],
            "Unmeasured spatial spillover of land clearing to unenrolled communal or neighboring parcels",
            "Local agricultural displacement can partially offset on-parcel avoided deforestation, reducing net watershed additionality.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :psah_post_contract_permanence,
            "Fraction of avoided forest loss persisting after 5-year PSAH payments terminate",
            0.58, 0.25, 0.85, "proportion", :knowledge_gap,
            ["AlixGarcia2015", "Ferraro2008"],
            "Unmeasured long-run permanence beyond 5-year contract expiration",
            "Determines whether PSAH induces durable community forest governance or temporary clearing deferral.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :psah_equity_vs_forest_weight,
            "Normative social weight placed on poverty alleviation relative to avoided deforestation",
            0.45, 0.15, 0.8, "dimensionless", :knowledge_gap,
            ["AlixGarcia2015", "IPBES2022", "Pascual2023", "Mace2014"],
            "Plural stakeholder valuation of dual environmental and social-equity mandates",
            "No empirical measurement can resolve how society should weight avoided deforestation against household poverty reduction along the PSAH Pareto frontier.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_psah_time_varying_selection,
            :psah_residual_selection_bias,
            "Degree of residual time-varying unobserved selection bias between accepted PSAH beneficiaries and matched rejected applicants.",
            "Strong unobserved confounding could shrink estimated deforestation additionality below cost-effectiveness thresholds.",
            "Modelled via EcologicalCausalInference MBACI/staggered-DiD, Cinelli-Hazlett ovb_sensitivity, and VanderWeele-Ding e_value.",
            "Lottery-based tie-breaker randomization near CONAFOR application score cutoffs (regression discontinuity / RCT) paired with panel tracking.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.4
        ),
        KnowledgeGap(
            :gap_psah_local_leakage,
            :psah_slippage_leakage_fraction,
            "Magnitude of within-ejido and cross-boundary deforestation leakage induced by partial-parcel PSAH enrollment.",
            "High leakage erodes net watershed forest retention even when enrolled parcels pass satellite compliance audits.",
            "Modelled via SocioEcologicalGames landowner selective-leakage best response and DecisionAnalysis leakage state axis & EVPPI.",
            "Wall-to-wall watershed remote sensing tracking unenrolled communal and neighboring parcels matched to beneficiary and rejected ejidos.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.1
        ),
        KnowledgeGap(
            :gap_psah_post_contract_permanence,
            :psah_post_contract_permanence,
            "Multi-year persistence of avoided deforestation after 5-year PSAH payments end.",
            "Low post-contract permanence reduces long-run watershed resilience unless contracts fund durable local governance or renewal pathways.",
            "Modelled via ResilienceSideEffectAudit net_watershed_permanence_floor guardrail across leakage and additionality states.",
            "Longitudinal 10-15 year post-exit satellite and household panel follow-up of non-renewed vs. renewed PSAH cohorts.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.6
        ),
        KnowledgeGap(
            :gap_psah_normative_targeting_weight,
            :psah_equity_vs_forest_weight,
            "Irreducible normative contestation over the social exchange rate between avoided deforestation (high-risk zones) and poverty alleviation (high-poverty moderate-risk zones).",
            "Reverses the optimal PES targeting rule across environmental-additionality vs. poverty-alleviation value frames even with perfect empirical data.",
            "Modelled via DecisionAnalysis ConceptionSet, conception_audit, and value_frame_voi exposing post-information normative disagreement.",
            "Deliberative multi-stakeholder targeting charters (CONAFOR, ejidos, water utilities, social-development ministries) setting explicit equity floors.",
            :high;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.4
        ),
        KnowledgeGap(
            :gap_psah_compliance_monitoring_gaming,
            :psah_compliance_monitoring_rate,
            "Deficiency of coarse canopy-cover satellite audits for detecting understory grazing, selective logging, and household welfare spillovers.",
            "Canopy-only proxies miss both off-parcel leakage and heterogeneous poverty outcomes across communities.",
            "Modelled via audit_resilience_side_effects comparing canopy-only audit proxy against integrated panel socioeconomic evaluation.",
            "Combined high-resolution LiDAR/radar degradation audits and longitudinal household livelihood surveys.",
            :medium;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.8
        ),
    ]

    return CaseStudySpec(
        :mexico_pes_targeting,
        "21_mexico_pes_targeting",
        "Mexico PSAH Payments for Ecosystem Services Targeting Trade-Offs",
        "National Payments for Hydrological Ecosystem Services (PSAH) forests, ejido/private landowners, and rural households across high-deforestation-risk and high-poverty strata.",
        "Mexico (national CONAFOR PSAH priority hydrological watersheds, 2003-2010 evaluation cohorts).",
        String["Published Empirical Benchmark — Quasi-experimental PES effectiveness & environmental-vs-poverty targeting frontier (Alix-Garcia et al. 2015)"],
        Symbol[
            :EcologicalCausalInference,
            :SocioEcologicalGames,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :HiGHS,
        ],
        Symbol[:CategoricalEcology],
        params,
        gaps,
        copy(_CASE21_KEY_CITATIONS),
        "Evaluates Mexico's PSAH Payments for Ecosystem Services program (Alix-Garcia, Sims & Yanez-Pagans 2015) across EcologicalCausalInference (beneficiary vs. rejected-applicant MBACI & staggered DiD reproducing 40-51% deforestation reduction, Cinelli-Hazlett OVB & E-value sensitivity, causal trial VOI), SocioEcologicalGames (CONAFOR-landowner Stackelberg compliance & leakage game), EcologicalSensitivity (heterogeneity & sensitivity-vs-VOI priority inversion), and DecisionAnalysis plural-value ConceptionSet + value_frame_voi + ResilienceSideEffectAudit formalizing the environmental-additionality vs. poverty-alleviation targeting trade-off.",
        :published
    )
end

"""
    mexico_pes_targeting_scenario(; deforestation_reduction_frac=nothing,
                                  poverty_wealth_gain_sd=nothing,
                                  slippage_leakage_fraction=nothing,
                                  post_contract_permanence=nothing,
                                  equity_vs_forest_weight=nothing) -> NamedTuple

Build a validated parameter configuration for Case Study 21
(`:mexico_pes_targeting`), defaulting to [`mexico_pes_targeting_spec`](@ref) while allowing
overrides of deforestation reduction, poverty wealth gain, leakage fraction, post-contract
permanence, and normative equity weight.
"""
function mexico_pes_targeting_scenario(;
        deforestation_reduction_frac::Union{Nothing, Real} = nothing,
        poverty_wealth_gain_sd::Union{Nothing, Real} = nothing,
        slippage_leakage_fraction::Union{Nothing, Real} = nothing,
        post_contract_permanence::Union{Nothing, Real} = nothing,
        equity_vs_forest_weight::Union{Nothing, Real} = nothing
    )
    spec = mexico_pes_targeting_spec()
    def_red = deforestation_reduction_frac === nothing ?
        parameter_value(spec, :psah_deforestation_reduction_frac) :
        Float64(deforestation_reduction_frac)
    pov_sd = poverty_wealth_gain_sd === nothing ?
        parameter_value(spec, :psah_poverty_wealth_gain_sd) :
        Float64(poverty_wealth_gain_sd)
    leak = slippage_leakage_fraction === nothing ?
        parameter_value(spec, :psah_slippage_leakage_fraction) :
        Float64(slippage_leakage_fraction)
    perm = post_contract_permanence === nothing ?
        parameter_value(spec, :psah_post_contract_permanence) :
        Float64(post_contract_permanence)
    eq_w = equity_vs_forest_weight === nothing ?
        parameter_value(spec, :psah_equity_vs_forest_weight) :
        Float64(equity_vs_forest_weight)

    (0.1 <= def_red <= 0.8) ||
        throw(ArgumentError("deforestation_reduction_frac must lie in [0.1, 0.8], got $def_red"))
    (0.0 <= pov_sd <= 0.25) ||
        throw(ArgumentError("poverty_wealth_gain_sd must lie in [0.0, 0.25], got $pov_sd"))
    (0.0 <= leak <= 0.6) ||
        throw(ArgumentError("slippage_leakage_fraction must lie in [0.0, 0.6], got $leak"))
    (0.1 <= perm <= 1.0) ||
        throw(ArgumentError("post_contract_permanence must lie in [0.1, 1.0], got $perm"))
    (0.0 <= eq_w <= 1.0) ||
        throw(ArgumentError("equity_vs_forest_weight must lie in [0.0, 1.0], got $eq_w"))

    return (;
        spec,
        deforestation_reduction_frac = def_red,
        baseline_loss_high_risk = parameter_value(spec, :psah_baseline_annual_loss_high_risk),
        baseline_loss_mod_risk = parameter_value(spec, :psah_baseline_annual_loss_mod_risk),
        poverty_wealth_gain_sd = pov_sd,
        high_poverty_gain_multiplier = parameter_value(spec, :psah_high_poverty_gain_multiplier),
        payment_per_ha_usd = parameter_value(spec, :psah_payment_per_ha_usd),
        contract_duration_yr = parameter_value(spec, :psah_contract_duration_yr),
        compliance_monitoring_rate = parameter_value(spec, :psah_compliance_monitoring_rate),
        opportunity_cost_high_risk_usd = parameter_value(
            spec, :psah_opportunity_cost_high_risk_usd
        ),
        residual_selection_bias = parameter_value(spec, :psah_residual_selection_bias),
        slippage_leakage_fraction = leak,
        post_contract_permanence = perm,
        equity_vs_forest_weight = eq_w,
    )
end

# ------------------------------------------------------------------------------
# Stage 1: EcologicalCausalInference — Beneficiary vs. Rejected-Applicant Panel DiD & OVB
# ------------------------------------------------------------------------------
function _case21_stage_causal(scen, rng::Random.AbstractRNG)
    # 30 matched applicant localities (10 early enrolled cohort t=4, 10 late cohort t=5,
    # 10 rejected-applicant control localities cohort=0) over 7 periods (pre=1:3, post=4:7).
    # Outcome Y = annual forest-cover retention score (scaled percentage points avoided loss),
    # calibrated so enrolled localities reduce expected land-cover loss by ~45.5% (40-51%).
    n_loc = 30
    n_periods = 7
    y_vec = Float64[]
    u_vec = Int[]
    t_vec = Int[]
    cohort_vec = Int[]

    loc_fe = 0.45 .* randn(rng, n_loc)
    time_fe = Float64[0.0, -0.1, -0.18, -0.24, -0.3, -0.35, -0.4]
    # Half of each cohort is high-deforestation-risk (stronger absolute avoided loss),
    # half is high-poverty / moderate-risk (smaller avoided loss, stronger poverty gain).
    base_risk_avg = 0.5 * (scen.baseline_loss_high_risk + scen.baseline_loss_mod_risk)
    # Avoided loss in percentage points per 5-year equivalent window (~3.6 pp at 45.5% reduction)
    true_avoided_high = 500.0 * scen.baseline_loss_high_risk * scen.deforestation_reduction_frac
    true_avoided_mod = 500.0 * scen.baseline_loss_mod_risk * scen.deforestation_reduction_frac

    for loc in 1:n_loc
        g = loc <= 10 ? 4 : (loc <= 20 ? 5 : 0)
        is_high_risk = isodd(loc)
        for t in 1:n_periods
            eff = if g > 0 && t >= g
                is_high_risk ? true_avoided_high : true_avoided_mod
            else
                0.0
            end
            y_val = 92.0 + loc_fe[loc] + time_fe[t] + eff + 0.55 * randn(rng)
            push!(y_vec, y_val)
            push!(u_vec, loc)
            push!(t_vec, t)
            push!(cohort_vec, g)
        end
    end

    # Clean MBACI comparing early beneficiaries (cohort 4) vs. rejected applicants (cohort 0)
    idx_early = Int[i for i in eachindex(cohort_vec) if cohort_vec[i] == 4 || cohort_vec[i] == 0]
    mbaci_pes = EcologicalCausalInference.fit_mbaci(
        y_vec[idx_early],
        u_vec[idx_early],
        t_vec[idx_early],
        Float64[cohort_vec[i] == 4 ? 1.0 : 0.0 for i in idx_early],
        Float64[t_vec[i] >= 4 ? 1.0 : 0.0 for i in idx_early];
        fixed_effects = true, vcov_type = :cr2, wild_boot = 99,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )
    # Staggered cohort Callaway-Sant'Anna DiD across all 30 applicant localities
    cs_pes = EcologicalCausalInference.fit_staggered_did(
        y_vec, u_vec, t_vec, cohort_vec;
        control_group = :never_treated, est_method = :dr
    )

    # Sensitivity to residual time-varying selection bias (Cinelli-Hazlett OVB & VanderWeele-Ding E-value)
    ovb_res = EcologicalCausalInference.ovb_sensitivity(
        mbaci_pes.estimate, mbaci_pes.se, 18; q = 1.0, alpha = 0.05
    )
    eval_res = EcologicalCausalInference.e_value(
        mbaci_pes.estimate; se = mbaci_pes.se, sd = 2.0, measure = :md
    )

    implied_reduction_frac = clamp(
        mbaci_pes.estimate / max(500.0 * base_risk_avg, 1.0e-6), 0.0, 1.0
    )

    # Causal trial VOI comparing observational CI vs BACI vs MBACI vs RCT for PES targeting
    dp_trial = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(
            Symbol[:expand_targeted_pes, :pareto_constrained_pes, :freeze_expansion],
            Symbol[:high_additionality, :moderate_additionality, :selection_artifact],
            Float64[
                82.0 38.0 -22.0;
                66.0 48.0 12.0;
                25.0 25.0 25.0
            ]
        ),
        DecisionAnalysis.FiniteBelief(
            Symbol[:high_additionality, :moderate_additionality, :selection_artifact],
            Float64[0.45, 0.35, 0.2]
        );
        baseline = :freeze_expansion
    )
    state_effects = Float64[0.51, 0.4, 0.1]
    designs = Symbol[:ci, :baci, :mbaci, :rct]
    costs = Dict{Symbol, Float64}(:ci => 0.9, :baci => 2.0, :mbaci => 2.8, :rct => 3.9)
    causal_voi = EcologicalCausalInference.compare_causal_designs_voi(
        dp_trial, designs, state_effects;
        costs = costs,
        reference = :rct,
        sigma_noise = 0.14,
        n_sites = 16,
        n_pre = 3,
        n_post = 4,
        confounding_bias = 0.16,
        confounding_sd = 0.22,
        bins = 21,
        optimizer = HiGHS.Optimizer
    )

    return (;
        true_avoided_high_pp = true_avoided_high,
        true_avoided_mod_pp = true_avoided_mod,
        implied_reduction_frac,
        mbaci = mbaci_pes,
        staggered_did = cs_pes,
        ovb_sensitivity = ovb_res,
        e_value = eval_res,
        causal_design_voi = causal_voi,
    )
end

# ------------------------------------------------------------------------------
# Stage 2: SocioEcologicalGames — CONAFOR (Leader) vs. Landowner/Ejido (Follower)
# ------------------------------------------------------------------------------
function _case21_stage_game(scen)
    # Leader (CONAFOR agency) contract designs:
    #   [:flat_untargeted_payment, :risk_targeted_audited_payment, :pareto_community_contract]
    # Follower (Landowner / Ejido) behavioral responses:
    #   [:comply_conserve, :selective_leakage, :non_enroll_clear]
    leader_acts = Symbol[
        :flat_untargeted_payment,
        :risk_targeted_audited_payment,
        :pareto_community_contract,
    ]
    follower_acts = Symbol[:comply_conserve, :selective_leakage, :non_enroll_clear]

    leak_pen = 18.0 * scen.slippage_leakage_fraction
    U_agency = Float64[
        58.0 (36.0 - leak_pen) 18.0;
        78.0 (44.0 - leak_pen) 24.0;
        82.0 (52.0 - leak_pen) 26.0
    ]
    U_landowner = Float64[
        54.0 62.0 50.0;  # under untargeted flat pay, selective leakage beats pure compliance
        66.0 60.0 52.0;  # conditional audit makes compliance beat leakage
        74.0 61.0 48.0   # community Pareto contract yields highest landowner compliance payoff
    ]

    stack_game = SocioEcologicalGames.StackelbergGame(
        U_agency, U_landowner;
        leader_actions = leader_acts,
        follower_actions = follower_acts
    )
    sse_sol = SocioEcologicalGames.solve_stackelberg(stack_game; optimizer = HiGHS.Optimizer)
    sse_pure = SocioEcologicalGames.solve_stackelberg_pure(stack_game)
    bimat = SocioEcologicalGames.BimatrixGame(
        U_agency, U_landowner;
        row_actions = leader_acts,
        col_actions = follower_acts,
        players = (:conafor_agency, :landowner_ejido)
    )
    pure_nash = SocioEcologicalGames.pure_nash_equilibria(bimat)

    return (;
        stackelberg_game = stack_game,
        sse = sse_sol,
        sse_pure = sse_pure,
        leader_action_name = sse_pure.leader_action_name,
        follower_action_name = sse_pure.follower_action_name,
        bimatrix = bimat,
        pure_nash = pure_nash,
    )
end

# ------------------------------------------------------------------------------
# Stage 3: EcologicalSensitivity — Heterogeneity & Targeting Sensitivity-vs-VOI
# ------------------------------------------------------------------------------
function _case21_stage_sensitivity(scen, rng::Random.AbstractRNG)
    # 4 parameters:
    #   x1 = macro_commodity_price_shock (large common variance across ALL targeting rules -> #1 Sobol, ~0 VOI!)
    #   x2 = deforestation_risk_gradient (drives risk-targeting additionality -> high EVPPI!)
    #   x3 = poverty_gain_elasticity     (drives poverty-first targeting value -> high EVPPI!)
    #   x4 = stakeholder_equity_weight   (normative shift along the Pareto frontier -> high EVPPI!)
    pnames = Symbol[
        :macro_commodity_price_shock,
        :deforestation_risk_gradient,
        :poverty_gain_elasticity,
        :stakeholder_equity_weight,
    ]
    dists = Distributions.UnivariateDistribution[
        Distributions.Uniform(-1.0, 1.0),
        Distributions.Uniform(0.5, 1.8),
        Distributions.Uniform(0.5, 2.2),
        Distributions.Uniform(0.15, 0.85),
    ]

    function u_risk_target(x)
        env_gain = 42.0 * x[2]
        pov_gain = 14.0 * x[3]
        return 30.0 - 24.0 * x[1] + (1.0 - x[4]) * env_gain + x[4] * pov_gain
    end
    function u_poverty_target(x)
        env_gain = 18.0 * x[2]
        pov_gain = 38.0 * x[3]
        return 30.0 - 24.0 * x[1] + (1.0 - x[4]) * env_gain + x[4] * pov_gain
    end
    function u_pareto_target(x)
        env_gain = 34.0 * x[2]
        pov_gain = 30.0 * x[3]
        return 30.0 - 24.0 * x[1] + (1.0 - x[4]) * env_gain + x[4] * pov_gain - 2.0
    end

    sobol_res = EcologicalSensitivity.sobol_indices(
        u_risk_target, dists;
        N = 256,
        estimator = :jansen,
        second_order = false,
        qmc = true,
        n_boot = 40,
        names = pnames,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    n_mc = 320
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(rng, dists[j])
    end
    y_risk = Float64[u_risk_target(view(X_mc, i, :)) for i in 1:n_mc]
    y_pov = Float64[u_poverty_target(view(X_mc, i, :)) for i in 1:n_mc]
    y_par = Float64[u_pareto_target(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_risk; names = pnames, n_boot = 40,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    u_samples = (;
        macro_commodity_price_shock = X_mc[:, 1],
        deforestation_risk_gradient = X_mc[:, 2],
        poverty_gain_elasticity = X_mc[:, 3],
        stakeholder_equity_weight = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:deforestation_risk_targeting, :poverty_first_targeting, :constrained_pareto_targeting],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(reshape(y_risk, 1, n_mc), reshape(y_pov, 1, n_mc), reshape(y_par, 1, n_mc))
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :constrained_pareto_targeting)

    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_risk;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    return (;
        parameter_names = pnames,
        sobol = sobol_res,
        prcc = prcc_res,
        sensitivity_vs_voi = sens_vs_voi,
    )
end

# ------------------------------------------------------------------------------
# Stage 4: Plural-Value Targeting Frontier (ConceptionSet, value_frame_voi) & Audit
# ------------------------------------------------------------------------------
function _case21_stage_decision_and_audit(scen)
    add_levels = Symbol[:high_additionality_51pct, :modest_additionality_40pct]
    leak_levels = Symbol[:low_leakage, :high_leakage]
    pov_levels = Symbol[:strong_poverty_gain, :weak_poverty_gain]

    states = Symbol[]
    part_add = Symbol[]
    part_leak = Symbol[]
    part_pov = Symbol[]
    tuples = Tuple{Symbol, Symbol, Symbol}[]
    for ad in add_levels, lk in leak_levels, pv in pov_levels
        push!(states, Symbol(ad, :_, lk, :_, pv))
        push!(part_add, ad)
        push!(part_leak, lk)
        push!(part_pov, pv)
        push!(tuples, (ad, lk, pv))
    end

    n_act = length(_CASE21_ACTIONS)
    n_st = length(states)
    Q_env = Matrix{Float64}(undef, n_act, n_st)      # Environmental-additionality frame
    Q_pov = Matrix{Float64}(undef, n_act, n_st)      # Poverty-alleviation frame
    Q_bal = Matrix{Float64}(undef, n_act, n_st)      # Balanced social-ecological frame
    Q_obs_forest = Matrix{Float64}(undef, n_act, n_st) # Observable canopy-only KPI
    R_equity = Matrix{Float64}(undef, n_act, n_st)     # Latent poverty/equity guardrail
    R_permanence = Matrix{Float64}(undef, n_act, n_st) # Latent net watershed permanence guardrail

    w_eq = scen.equity_vs_forest_weight
    for (j, (ad, lk, pv)) in enumerate(tuples)
        red_frac = ad === :high_additionality_51pct ? 0.51 : 0.4
        leak_frac = lk === :high_leakage ? min(0.28, 1.8 * scen.slippage_leakage_fraction) :
            max(0.04, 0.5 * scen.slippage_leakage_fraction)
        pov_mult = pv === :strong_poverty_gain ? 1.35 : 0.72
        net_mult = (1.0 - leak_frac) * (0.45 + 0.55 * scen.post_contract_permanence)

        for (i, a) in enumerate(_CASE21_ACTIONS)
            if a === :status_quo_untargeted
                # Mixed allocation across applicants (baseline PSAH 2003-2010)
                env_s = 54.0 * (red_frac / 0.455) * net_mult + 16.0
                pov_s = 46.0 * pov_mult + 14.0
                Q_env[i, j] = env_s
                Q_pov[i, j] = pov_s
                Q_bal[i, j] = (1.0 - w_eq) * env_s + w_eq * pov_s
                Q_obs_forest[i, j] = 60.0 * (red_frac / 0.455)
                R_equity[i, j] = clamp(0.52 + 0.14 * pov_mult, 0.0, 1.0)
                R_permanence[i, j] = clamp(0.5 + 0.34 * net_mult, 0.0, 1.0)
            elseif a === :deforestation_risk_targeting
                # Concentrates payments on high-deforestation-risk parcels: MAX env additionality,
                # LOW poverty gain (misses high-poverty/moderate-risk localities; AlixGarcia2015)!
                env_s = 94.0 * (red_frac / 0.455) * net_mult + 24.0
                pov_s = 22.0 * pov_mult + 10.0
                Q_env[i, j] = env_s
                Q_pov[i, j] = pov_s
                Q_bal[i, j] = (1.0 - w_eq) * env_s + w_eq * pov_s
                Q_obs_forest[i, j] = 88.0 * (red_frac / 0.455) # wins naive canopy KPI!
                R_equity[i, j] = clamp(0.32 + 0.1 * pov_mult, 0.0, 1.0)
                R_permanence[i, j] = clamp(0.58 + 0.36 * net_mult - 0.18 * leak_frac, 0.0, 1.0)
            elseif a === :poverty_first_targeting
                # Concentrates payments on high-poverty moderate-risk localities: MAX poverty gain,
                # LOW avoided deforestation!
                env_s = 34.0 * (red_frac / 0.455) * net_mult + 14.0
                pov_s = 86.0 * pov_mult + 22.0
                Q_env[i, j] = env_s
                Q_pov[i, j] = pov_s
                Q_bal[i, j] = (1.0 - w_eq) * env_s + w_eq * pov_s
                Q_obs_forest[i, j] = 44.0 * (red_frac / 0.455)
                R_equity[i, j] = clamp(0.76 + 0.14 * pov_mult, 0.0, 1.0)
                R_permanence[i, j] = clamp(0.46 + 0.28 * net_mult, 0.0, 1.0)
            else # :constrained_pareto_targeting
                # Stratified risk + high-poverty quota with leakage-checked community contracts
                # (incurs -1.8 administrative stratification cost relative to pure single-axis rules)
                env_s = 70.0 * (red_frac / 0.455) * (net_mult + 0.04) + 17.0
                pov_s = 64.0 * pov_mult + 17.0
                Q_env[i, j] = env_s
                Q_pov[i, j] = pov_s
                Q_bal[i, j] = (1.0 - w_eq) * env_s + w_eq * pov_s - 1.8
                Q_obs_forest[i, j] = 74.0 * (red_frac / 0.455)
                R_equity[i, j] = clamp(0.7 + 0.12 * pov_mult, 0.0, 1.0)
                R_permanence[i, j] = clamp(0.64 + 0.32 * net_mult, 0.0, 1.0)
            end
        end
    end

    prior = Float64[
        (part_add[j] === :high_additionality_51pct ? 0.5 : 0.5) *
            (part_leak[j] === :low_leakage ? 0.55 : 0.45) *
            (part_pov[j] === :strong_poverty_gain ? 0.5 : 0.5)
            for j in 1:n_st
    ]
    prior ./= sum(prior)

    bel = DecisionAnalysis.FiniteBelief(states, prior)
    pt_env = DecisionAnalysis.PayoffTable(_CASE21_ACTIONS, states, Q_env)
    pt_pov = DecisionAnalysis.PayoffTable(_CASE21_ACTIONS, states, Q_pov)
    pt_bal = DecisionAnalysis.PayoffTable(_CASE21_ACTIONS, states, Q_bal)

    dp_bal = DecisionAnalysis.DecisionProblem(pt_bal, bel; baseline = :status_quo_untargeted)
    dp_env = DecisionAnalysis.DecisionProblem(pt_env, bel; baseline = :status_quo_untargeted)
    dp_pov = DecisionAnalysis.DecisionProblem(pt_pov, bel; baseline = :status_quo_untargeted)

    meu_bal = DecisionAnalysis.decide(dp_bal, DecisionAnalysis.MaxExpectedUtility())
    meu_env = DecisionAnalysis.decide(dp_env, DecisionAnalysis.MaxExpectedUtility())
    meu_pov = DecisionAnalysis.decide(dp_pov, DecisionAnalysis.MaxExpectedUtility())
    mmr_bal = DecisionAnalysis.decide(dp_bal, DecisionAnalysis.MinimaxRegret())

    # Experiments:
    #   exp_canopy_audit: satellite canopy cover only (garbling of full socioeconomic + leakage panel)
    #   exp_panel_eval: matched beneficiary/rejected-applicant panel + watershed leakage survey
    L_panel = Matrix{Float64}(undef, 4, n_st)
    for j in 1:n_st
        sig_idx = (part_leak[j] === :low_leakage ? 0 : 2) +
            (part_pov[j] === :strong_poverty_gain ? 1 : 2)
        for z in 1:4
            L_panel[z, j] = z == sig_idx ? 0.85 : 0.05
        end
    end
    G_canopy = Float64[
        0.58 0.56 0.44 0.42;
        0.42 0.44 0.56 0.58
    ]
    L_canopy = G_canopy * L_panel

    exp_canopy = DecisionAnalysis.Experiment(
        L_canopy;
        signals = Symbol[:canopy_intact, :canopy_loss],
        states = states,
        cost = 0.7
    )
    exp_panel = DecisionAnalysis.Experiment(
        L_panel;
        signals = Symbol[:low_leak_strong_pov, :low_leak_weak_pov, :high_leak_strong_pov, :high_leak_weak_pov],
        states = states,
        cost = 2.6
    )

    # Explicit Plural-Value ConceptionSet & Value-Frame VOI (AlixGarcia2015 targeting trade-off!)
    conceptions = DecisionAnalysis.ConceptionSet(
        Symbol[:environmental_additionality, :poverty_alleviation, :balanced_social_ecological],
        [pt_env, pt_pov, pt_bal];
        layers = Symbol[:substantive, :substantive, :substantive],
        metadata = [
            (; mandate = :avoided_deforestation),
            (; mandate = :poverty_alleviation),
            (; mandate = :dual_mandate_pareto),
        ]
    )
    conc_audit = DecisionAnalysis.conception_audit(
        conceptions, bel;
        experiments = (; canopy_audit = exp_canopy, panel_evaluation = exp_panel),
        baseline = :status_quo_untargeted,
        optimizer = HiGHS.Optimizer
    )
    vf_voi = DecisionAnalysis.value_frame_voi(
        (
            environmental_additionality = pt_env,
            poverty_alleviation = pt_pov,
            balanced_social_ecological = pt_bal,
        ),
        bel;
        experiments = (
            canopy_audit = exp_canopy,
            panel_evaluation = exp_panel,
        ),
        baseline = :status_quo_untargeted
    )

    evpi_val = Float64(DecisionAnalysis.evpi(dp_bal))
    evppi_add = Float64(DecisionAnalysis.evppi(dp_bal, part_add))
    evppi_leak = Float64(DecisionAnalysis.evppi(dp_bal, part_leak))
    evppi_pov = Float64(DecisionAnalysis.evppi(dp_bal, part_pov))
    evsi_canopy = Float64(DecisionAnalysis.evsi(dp_bal, exp_canopy))
    evsi_panel = Float64(DecisionAnalysis.evsi(dp_bal, exp_panel))

    # Observable-vs-Latent Resilience Side-Effect Audit:
    # Naive maximization of observable enrolled-parcel canopy KPI picks :deforestation_risk_targeting,
    # actively eroding household poverty-equity relative to untargeted baseline!
    pt_obs_forest = DecisionAnalysis.PayoffTable(_CASE21_ACTIONS, states, Q_obs_forest)
    pt_equity = DecisionAnalysis.PayoffTable(_CASE21_ACTIONS, states, R_equity)
    pt_perm = DecisionAnalysis.PayoffTable(_CASE21_ACTIONS, states, R_permanence)

    resilience_audit = audit_resilience_side_effects(
        pt_obs_forest,
        bel,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :poverty_equity_floor,
                "Household poverty-alleviation & distributional equity floor",
                pt_equity;
                threshold = 0.72,
                min_prob = 0.8,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
            ResilienceGuardrail(
                :net_watershed_permanence_floor,
                "Leakage- and post-contract-adjusted watershed forest permanence margin",
                pt_perm;
                threshold = 0.75,
                min_prob = 0.75,
                definition = EcologicalInterfaces.StructuralStabilityResilience()
            ),
        ];
        observable_name = :enrolled_canopy_only_kpi,
        baseline = :status_quo_untargeted,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :canopy_only_audit,
                "Enrolled-parcel satellite canopy-cover audit only",
                exp_canopy
            ),
            ProxyChannelSpec(
                :panel_socioeconomic_leakage_eval,
                "Matched beneficiary-vs-rejected panel + watershed leakage evaluation",
                exp_panel
            ),
        ],
        reference_experiment = exp_panel,
        primary_resilience_axis = :poverty_equity_floor,
        optimizer = HiGHS.Optimizer
    )

    return (;
        problem_balanced = dp_bal,
        problem_environmental = dp_env,
        problem_poverty = dp_pov,
        meu_balanced = meu_bal,
        meu_environmental = meu_env,
        meu_poverty = meu_pov,
        minimax_regret = mmr_bal,
        conceptions,
        conception_audit = conc_audit,
        value_frame_voi = vf_voi,
        evpi = evpi_val,
        evppi_additionality = evppi_add,
        evppi_leakage = evppi_leak,
        evppi_poverty_elasticity = evppi_pov,
        evsi_canopy_audit = evsi_canopy,
        evsi_panel_eval = evsi_panel,
        experiments = (; canopy_audit = exp_canopy, panel_evaluation = exp_panel),
        resilience_audit,
    )
end

"""
    run_mexico_pes_targeting(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Case Study 21 (`:mexico_pes_targeting`, category `:published`), anchored in
Mexico's national PSAH Payments for Ecosystem Services program (`AlixGarcia2015`), across
four integrated analytical stages:

1. **`causal_inference` (`EcologicalCausalInference`):** Beneficiary vs. rejected-applicant
   MBACI and staggered Callaway–Sant'Anna DiD reproducing the 40-51% (baseline 45.5%)
   reduction in expected land-cover loss, plus Cinelli–Hazlett `ovb_sensitivity`,
   VanderWeele–Ding `e_value`, and causal trial VOI.
2. **`socio_ecological_game` (`SocioEcologicalGames`):** CONAFOR agency (leader) vs.
   landowner/ejido (follower) `StackelbergGame` and `BimatrixGame` modeling compliance vs.
   selective leakage under flat vs. conditional community contracts.
3. **`sensitivity` (`EcologicalSensitivity`):** Sobol/Jansen, PRCC, and
   `compare_sensitivity_vs_voi` across macro commodity shocks, deforestation-risk gradient,
   poverty elasticity, and stakeholder equity weight.
4. **`plural_value_decision` & `resilience_audit` (`DecisionAnalysis`):** Explicit
   plural-value targeting frontier (`ConceptionSet`, `conception_audit`,
   `value_frame_voi`, `evpi`/`evppi`/`evsi`) across environmental-additionality,
   poverty-alleviation, and balanced frames, plus [`audit_resilience_side_effects`](@ref)
   exposing equity erosion under naive canopy-only targeting.
"""
function run_mexico_pes_targeting(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    scen = mexico_pes_targeting_scenario(; kwargs...)
    spec = scen.spec

    st_causal = _case21_stage_causal(scen, Random.Xoshiro(UInt64(seed) + 211))
    st_game = _case21_stage_game(scen)
    st_sens = _case21_stage_sensitivity(scen, Random.Xoshiro(UInt64(seed) + 212))
    st_dec = _case21_stage_decision_and_audit(scen)

    rec_action = _require_choice(st_dec.meu_balanced)
    ra = st_dec.resilience_audit
    ca = st_dec.conception_audit

    metrics = Dict{Symbol, Float64}(
        :causal_mbaci_avoided_loss_pp => st_causal.mbaci.estimate,
        :causal_mbaci_se => st_causal.mbaci.se,
        :causal_staggered_att => st_causal.staggered_did.overall_att,
        :causal_implied_reduction_frac => st_causal.implied_reduction_frac,
        :causal_ovb_rv => st_causal.ovb_sensitivity.rv_q,
        :causal_e_value => st_causal.e_value.point,
        :stackelberg_agency_payoff => st_game.sse.leader_payoff,
        :stackelberg_landowner_payoff => st_game.sse.follower_payoff,
        :sens_priority_inversion => st_sens.sensitivity_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :plural_all_frames_agree => st_dec.value_frame_voi.all_frames_agree ? 1.0 : 0.0,
        :conception_residual_normative_conflict => Float64(ca.residual_normative_conflict),
        :conception_unanimous_count => Float64(length(ca.unanimous_actions)),
        :evpi => st_dec.evpi,
        :evsi_canopy_audit => st_dec.evsi_canopy_audit,
        :evsi_panel_eval => st_dec.evsi_panel_eval,
        :audit_coerced_resilience => ra.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => ra.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => ra.shadow_cost_mixed,
        :audit_shadow_cost_pure => ra.shadow_cost_pure,
        :audit_proxy_deficiency => ra.proxy_channels[1].blackwell_deficiency,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => st_dec.evpi,
        :evppi_additionality => st_dec.evppi_additionality,
        :evppi_leakage => st_dec.evppi_leakage,
        :evppi_poverty_elasticity => st_dec.evppi_poverty_elasticity,
        :evsi_canopy_audit => st_dec.evsi_canopy_audit,
        :evsi_panel_eval => st_dec.evsi_panel_eval,
    )

    stages = (;
        scenario = scen,
        causal_inference = st_causal,
        socio_ecological_game = st_game,
        sensitivity = st_sens,
        plural_value_decision = (;
            problem_balanced = st_dec.problem_balanced,
            problem_environmental = st_dec.problem_environmental,
            problem_poverty = st_dec.problem_poverty,
            meu_balanced = st_dec.meu_balanced,
            meu_environmental = st_dec.meu_environmental,
            meu_poverty = st_dec.meu_poverty,
            minimax_regret = st_dec.minimax_regret,
            conceptions = st_dec.conceptions,
            conception_audit = st_dec.conception_audit,
            value_frame_voi = st_dec.value_frame_voi,
            experiments = st_dec.experiments,
        ),
        resilience_audit = ra,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:mexico_pes_targeting, mexico_pes_targeting_spec)
