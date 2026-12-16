# ==============================================================================
# Case Study 28: Midcontinent Mallard Adaptive Harvest Management —
# 20-Year Bayesian Model-Weight Learning, Identifiability Asymmetry &
# Predictive Adequacy Auditing (Johnson et al. 2015)
# ==============================================================================

"""
    mallard_adaptive_harvest_learning_spec() -> CaseStudySpec

Return the audited `:published` provenance specification for Case Study 28
(`28_mallard_adaptive_harvest_learning`), anchored in the 20-year U.S. midcontinent
mallard (*Anas platyrhynchos*) Adaptive Harvest Management (AHM) programme
(1995–2013; Johnson et al. 2015, *Wildlife Society Bulletin* 39(1):9–19,
`10.1002/wsb.518`).

Models the four competing demographic hypotheses crossing weak versus strong
reproductive density dependence (`Rw`, `Rs`) and additive versus compensatory
harvest mortality (`Sa`, `Sc`). Reproduces the empirical learning asymmetry over
1996–2013 — decisive convergence from uniform 0.25 weights to 0.96 support for
weak density dependence (`Rw`) versus 0.04 for strong density dependence (`Rs`),
while additive versus compensatory mortality remained far less resolved — together
with systematic population underprediction across all four models demonstrating
that relative Bayesian model weights cannot replace absolute structural
model-adequacy checks.

All 14 literature parameters, evidence grades, verified BibTeX keys, and 5 explicit
knowledge gaps are validated via [`verify_provenance`](@ref).
"""
function mallard_adaptive_harvest_learning_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :mallard_adult_female_baseline_survival,
            "Annual baseline survival probability of adult female midcontinent mallards in absence of harvest",
            0.58, 0.50, 0.66, "yr^-1",
            :empirical,
            ["Johnson2015"],
            "Midcontinent North American mallard (Anas platyrhynchos) banding and AHM synthesis",
            "Baseline non-harvest adult female annual survival anchoring the four-model AHM demographic ensemble (Johnson et al. 2015).";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :mallard_adult_male_baseline_survival,
            "Annual baseline survival probability of adult male midcontinent mallards in absence of harvest",
            0.68, 0.60, 0.76, "yr^-1",
            :empirical,
            ["Johnson2015"],
            "Midcontinent North American mallard (Anas platyrhynchos) banding and AHM synthesis",
            "Adult males experience lower breeding-season predation mortality than females, yielding higher baseline survival in AHM survival submodels (Johnson et al. 2015).";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :mallard_young_survival_multiplier,
            "First-year (juvenile-to-adult) survival ratio relative to adult mallards",
            0.82, 0.70, 0.94, "dimensionless",
            :empirical,
            ["Johnson2015"],
            "Midcontinent North American mallard banding recovery series",
            "Captures elevated first-year natural and harvest vulnerability of hatch-year birds entering the autumn flight.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :mallard_weak_dd_slope,
            "Weak reproductive density-dependence attenuation coefficient on autumn age ratio",
            0.032, 0.015, 0.055, "million^-1",
            :empirical,
            ["Johnson2015"],
            "U.S. midcontinent mallard AHM weak density-dependence submodel (Rw)",
            "Mild negative dependence of per-capita reproductive rate on breeding population size; gained 0.96 posterior model weight over 1996–2013 (Johnson et al. 2015).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :mallard_strong_dd_slope,
            "Strong reproductive density-dependence attenuation coefficient on autumn age ratio",
            0.095, 0.065, 0.130, "million^-1",
            :empirical,
            ["Johnson2015"],
            "U.S. midcontinent mallard AHM strong density-dependence submodel (Rs)",
            "Steep reproductive suppression at high breeding densities; posterior weight declined from 0.50 combined prior to 0.04 by 2013 (Johnson et al. 2015).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :mallard_may_pond_productivity_effect,
            "Marginal recruitment boost per million Canadian Prairie May ponds",
            0.145, 0.085, 0.220, "age-ratio (million ponds)^-1",
            :empirical,
            ["Johnson2015", "AndoMallory2012"],
            "Prairie Pothole Region Canadian May pond counts and mallard recruitment",
            "Inter-annual variation in Prairie Pothole wetland abundance is the dominant aleatory driver of mallard recruitment and breeding population trajectories.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :mallard_liberal_harvest_rate,
            "Expected adult harvest rate under the AHM liberal hunting regulatory package",
            0.125, 0.095, 0.155, "yr^-1",
            :empirical,
            ["Johnson2015"],
            "U.S. Fish and Wildlife Service AHM liberal regulatory package (1995–2013)",
            "Predominantly enacted regulatory package during wet prairie years (1997–2013), limiting experimental contrast across harvest rates.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :mallard_moderate_harvest_rate,
            "Expected adult harvest rate under the AHM moderate hunting regulatory package",
            0.092, 0.070, 0.115, "yr^-1",
            :empirical,
            ["Johnson2015"],
            "U.S. Fish and Wildlife Service AHM moderate regulatory package",
            "Intermediate hunting season length and bag limit bridging restrictive conservation and liberal harvest.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :mallard_restrictive_harvest_rate,
            "Expected adult harvest rate under the AHM restrictive or closed regulatory package",
            0.052, 0.005, 0.075, "yr^-1",
            :empirical,
            ["Johnson2015"],
            "U.S. Fish and Wildlife Service AHM restrictive / closed regulatory packages",
            "Conservative regulatory regime deployed when breeding populations or Canadian May ponds drop near NAWMP floor thresholds.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :mallard_bpop_survey_cv,
            "Annual aerial Waterfowl Breeding Population and Habitat Survey (BPOP) observation CV",
            0.085, 0.050, 0.140, "CV",
            :empirical,
            ["Johnson2015", "MacKenzie2002"],
            "North American Waterfowl Breeding Population and Habitat Survey",
            "Observation noise in visibility-corrected aerial transect counts complicates annual model-likelihood discrimination and trend detection.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :mallard_weak_dd_posterior_weight_2013,
            "Empirical 2013 combined Bayesian posterior weight supporting weak reproductive density dependence",
            0.96, 0.90, 0.99, "probability",
            :empirical,
            ["Johnson2015"],
            "18-year AHM Bayesian updating record (1996–2013; Johnson et al. 2015)",
            "Over 1996–2013, model weights shifted from uniform 0.25 per model (0.50 weak vs. 0.50 strong) to 0.96 weak vs. 0.04 strong density dependence.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :mallard_additive_mortality_weight_gap,
            "Unresolved degree of harvest mortality additivity versus compensation (0 = compensatory, 1 = additive)",
            0.48, 0.15, 0.85, "fraction",
            :knowledge_gap,
            ["Johnson2015", "Runge2011", "Canessa2015"],
            "Midcontinent mallard AHM survival submodels (Sa vs. Sc, weakly resolved 1996–2013)",
            "Because predominantly liberal regulations were enacted across 1997–2013, harvest-rate contrast was insufficient to decisively separate additive from compensatory mortality.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :mallard_structural_underprediction_bias,
            "Systematic annual population underprediction residual across all four AHM models",
            0.78, 0.20, 1.65, "million birds",
            :knowledge_gap,
            ["Johnson2015", "Punt2016", "HollingMeffe1996"],
            "Observed minus model-averaged predicted midcontinent mallard BPOP (1996–2013)",
            "All four competing models systematically underpredicted observed midcontinent mallard abundance, proving that relative Bayes weights cannot diagnose structural model inadequacy.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :mallard_prairie_pond_nonstationarity,
            "Decadal nonstationary drift in Prairie Pothole wetland hydrology and breeding-range distribution",
            0.12, 0.00, 0.30, "fractional shift decade^-1",
            :knowledge_gap,
            ["Johnson2015", "AndoMallory2012", "Gregory2012"],
            "Prairie Pothole Region wetland drainage and climate-driven hydroperiod shift",
            "Nonstationary breeding-habitat dynamics and northward redistribution outside traditional survey strata challenge stationary single-loop AHM models.";
            uncertainty_axis = :mixed
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_mortality_compensation_identifiability,
            :mallard_additive_mortality_weight_gap,
            "Additive versus compensatory harvest mortality remained weakly resolved after 18 years of AHM because liberal regulations predominated during wet prairie conditions, limiting harvest-rate contrast.",
            "Underestimating harvest additivity during multi-year prairie drought causes liberal regulations to erode adult survival and push breeding populations below NAWMP conservation floors.",
            "Propagated across the four-model MatrixProjectionModel ensemble, AdaptiveModelPOMDP, 8-state DecisionProblem, and EVPPI decomposition.",
            "Targeted banding-recovery survival analyses paired with controlled harvest-rate contrast and double-loop adaptive probing.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.6
        ),
        KnowledgeGap(
            :gap_structural_underprediction_misspecification,
            :mallard_structural_underprediction_bias,
            "All four competing AHM demographic models systematically underpredicted observed midcontinent mallard breeding populations over 1996–2013 despite rapid convergence of relative model weights.",
            "Relying solely on relative Bayes weights creates false confidence in a misspecified model set and delays double-loop model revision when system dynamics shift.",
            "Audited via sequential predictive-adequacy residual diagnostics, Wald SPRT underprediction alarm, and structural-nonstationarity states in DecisionAnalysis.",
            "Formal double-loop model-adequacy auditing (posterior predictive checks, out-of-sample residual monitoring, and structural model-set expansion).",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.8
        ),
        KnowledgeGap(
            :gap_prairie_pond_nonstationarity,
            :mallard_prairie_pond_nonstationarity,
            "Climate-driven hydroperiod changes, wetland drainage, and breeding-range shifts alter the historical relationship between Canadian May ponds and mallard recruitment.",
            "Stationary pond–recruitment curves mispredict carrying capacity and optimal harvest rates under novel hydroclimatic regimes.",
            "Tested via nonstationary states in the 8-state decision problem, CredalSet robust EVPI, and sensitivity-vs-VOI separation of aleatory pond noise from epistemic drift.",
            "Spatially explicit dynamic wetland-hydrology monitoring coupled with expanded northern-boreal breeding-population survey calibration.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :mixed,
            estimated_study_cost = 2.2
        ),
        KnowledgeGap(
            :gap_relative_weight_proxy_blindness,
            :observational_proxy,
            "Monitoring only relative Bayesian model weights (which sum identically to 1 across the four candidate models) is a Blackwell garbling that masks absolute structural underprediction.",
            "Can keep harvest regulations locked on liberal packages even when the entire candidate model ensemble diverges from observed demographic dynamics.",
            "Quantified via audit_resilience_side_effects comparing relative-weight-only monitoring against integrated banding + predictive-adequacy auditing.",
            "Joint annual reporting of Bayesian model weights alongside absolute predictive residual z-scores, banding survival estimates, and SPRT adequacy triggers.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.4
        ),
        KnowledgeGap(
            :gap_harvest_vs_conservation_value_frame,
            :governance_value_frame,
            "Stakeholders trade off annual hunter harvest opportunity and regulatory stability against precautionary NAWMP breeding-population safety buffers.",
            "Maximising short-term harvest opportunity favors liberal regulations that breach conservation guardrails under additive mortality and drought.",
            "Formalised through Safe Minimum Standard chance guardrails in audit_resilience_side_effects and multi-rule comparison (MEU, GammaMaximin, MinimaxRegret).",
            "Structured flyway council stakeholder elicitation calibrating explicit NAWMP population floors and regulatory-volatility tolerances.",
            :medium;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.9
        ),
    ]

    summary = "Empirical 20-year U.S. midcontinent mallard Adaptive Harvest Management (AHM) benchmark (Johnson et al. 2015, Wildlife Society Bulletin 39:9-19): pairs a 4-model age/sex MatrixProjectionModels ensemble (weak/strong reproductive density dependence x additive/compensatory harvest mortality) with EcologicalMonitoring survey noise and SPRT predictive-adequacy alarms, AdaptiveManagement 18-season Bayesian weight updating (converging to 0.96 weak DD vs. 0.04 strong DD while leaving mortality additivity weakly resolved and revealing systematic population underprediction across all four models), AdaptiveModelPOMDP structural EVPI, EcologicalSensitivity sensitivity-vs-VOI separation of aleatory May-pond variation from epistemic model/adequacy uncertainty, DecisionAnalysis regulatory portfolio ranking (EVPI/EVPPI/EVSI/ENBS), and ResilienceSideEffectAudit contrasting short-term harvest yield against NAWMP breeding-population and structural-adequacy guardrails."

    return CaseStudySpec(
        :mallard_adaptive_harvest_learning,
        "28_mallard_adaptive_harvest_learning",
        "Midcontinent Mallard Adaptive Harvest Management: 20-Year Model Learning & Predictive Adequacy (Johnson et al. 2015)",
        "Midcontinent North American mallard (Anas platyrhynchos) breeding population and Prairie Pothole wetland harvest system",
        "North American Prairie Pothole Region & Mississippi/Central Flyways (U.S. and Canada, 1995–2013)",
        String[],
        [
            :MatrixProjectionModels,
            :EcologicalMonitoring,
            :AdaptiveManagement,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :HiGHS,
        ],
        Symbol[],
        params,
        gaps,
        [
            "Johnson2015",
            "AndoMallory2012",
            "Runge2011",
            "Canessa2015",
            "Maxwell2015",
            "McDonaldMadden2010",
            "Punt2016",
            "MacKenzie2002",
            "Saltelli2010",
            "StrongOakleyBrennan2014",
            "Song2016",
            "Bishop1978",
            "RockafellarUryasev2000",
            "Rist2014",
            "HollingMeffe1996",
            "Gregory2012",
        ],
        summary,
        :published
    )
end

_register_case_study!(
    :mallard_adaptive_harvest_learning,
    mallard_adaptive_harvest_learning_spec
)

"""
    mallard_adaptive_harvest_learning_scenario(; n_seasons=18, nawmp_goal=8.5,
        bpop_init=8.3, survey_cv=0.085, structural_bias=0.78,
        guardrail_min_prob=0.75, n_sensitivity_samples=160, seed=2026) -> NamedTuple

Construct the deterministic, literature-grounded parameter scenario for Case Study 28
(`28_mallard_adaptive_harvest_learning`), parameterised from Johnson et al. (2015) for
18 annual Bayesian updating seasons (1996–2013), NAWMP breeding population goal
(8.5 million birds), BPOP survey observation CV, and systematic model-ensemble
underprediction magnitude.
"""
function mallard_adaptive_harvest_learning_scenario(;
        n_seasons::Int = 18,
        nawmp_goal::Real = 8.5,
        bpop_init::Real = 8.3,
        survey_cv::Real = 0.085,
        structural_bias::Real = 0.78,
        guardrail_min_prob::Real = 0.75,
        n_sensitivity_samples::Int = 160,
        seed::Integer = 2026
    )
    spec = mallard_adaptive_harvest_learning_spec()
    return (;
        spec,
        n_seasons = Int(n_seasons),
        nawmp_goal = Float64(nawmp_goal),
        bpop_init = Float64(bpop_init),
        survey_cv = Float64(survey_cv),
        structural_bias = Float64(structural_bias),
        guardrail_min_prob = Float64(guardrail_min_prob),
        n_sensitivity_samples = Int(n_sensitivity_samples),
        seed = Int(seed),
    )
end

# ------------------------------------------------------------------------------
# Internal Demographic Helpers for the 4-Model Mallard AHM Ensemble
# ------------------------------------------------------------------------------

const _CASE28_MODEL_NAMES = Symbol[:SaRw, :ScRw, :SaRs, :ScRs]

function _case28_survival(
        s0::Float64,
        harvest_rate::Float64,
        mortality_mode::Symbol
    )::Float64
    # Additive mortality: S = s0 * (1 - h)
    # Compensatory mortality: partial compensation below harvest threshold c_thr = 0.08,
    # so Sa vs. Sc diverge modestly at liberal harvest rates (~2-3% annual survival gap)
    # unless harvest rates span much wider experimental contrast (Johnson et al. 2015).
    if mortality_mode === :additive
        return clamp(s0 * (1.0 - harvest_rate), 0.15, 0.95)
    else
        c_thr = 0.09
        excess = max(0.0, harvest_rate - c_thr)
        return clamp(s0 * (1.0 - 0.88 * harvest_rate - 0.12 * excess), 0.15, 0.95)
    end
end

function _case28_age_ratio(
        bpop::Float64,
        ponds::Float64,
        dd_mode::Symbol,
        weak_dd::Float64,
        strong_dd::Float64,
        pond_eff::Float64
    )::Float64
    # Autumn female-young per adult-female recruitment ratio R(N, P)
    # Weak DD stays productive at N ~ 8-11M; strong DD drops sharply as N rises above ~5M.
    base_r = dd_mode === :weak ? 1.06 : 1.34
    slope = dd_mode === :weak ? weak_dd : strong_dd
    r_val = base_r + pond_eff * (ponds - 3.0) - slope * bpop
    return clamp(r_val, 0.30, 1.85)
end

function _case28_build_mpm(
        s_af0::Float64,
        s_am0::Float64,
        juv_ratio::Float64,
        harvest_rate::Float64,
        bpop::Float64,
        ponds::Float64,
        mortality_mode::Symbol,
        dd_mode::Symbol,
        weak_dd::Float64,
        strong_dd::Float64,
        pond_eff::Float64
    )
    # 4-stage post-breeding age/sex matrix:
    # 1 = juvenile_f, 2 = adult_f, 3 = juvenile_m, 4 = adult_m
    s_af = _case28_survival(s_af0, 0.78 * harvest_rate, mortality_mode)
    s_am = _case28_survival(s_am0, harvest_rate, mortality_mode)
    s_jf = _case28_survival(s_af0 * juv_ratio, 1.15 * harvest_rate, mortality_mode)
    s_jm = _case28_survival(s_am0 * juv_ratio, 1.25 * harvest_rate, mortality_mode)
    age_r = _case28_age_ratio(bpop, ponds, dd_mode, weak_dd, strong_dd, pond_eff)

    # Survival/transition matrix U (juveniles advance to adults; adults survive as adults)
    U = Float64[
        0.0  0.0  0.0  0.0;
        s_jf s_af 0.0  0.0;
        0.0  0.0  0.0  0.0;
        0.0  0.0  s_jm s_am
    ]
    # Reproduction matrix F (female-driven production of female & male fledglings; 50:50 sex ratio)
    f_af = age_r * s_af
    f_jf = 0.82 * age_r * s_jf
    F = Float64[
        0.5 * f_jf 0.5 * f_af 0.0 0.0;
        0.0        0.0        0.0 0.0;
        0.5 * f_jf 0.5 * f_af 0.0 0.0;
        0.0        0.0        0.0 0.0
    ]
    stage_names = Symbol[:juvenile_f, :adult_f, :juvenile_m, :adult_m]
    mpm = MatrixProjectionModels.MatrixProjectionModel(U, F; stage_names = stage_names)
    return (; mpm, s_af, s_am, s_jf, s_jm, age_ratio = age_r)
end

function _case28_one_step_bpop(
        bpop::Float64,
        ponds::Float64,
        harvest_rate::Float64,
        mortality_mode::Symbol,
        dd_mode::Symbol,
        s_af0::Float64,
        s_am0::Float64,
        juv_ratio::Float64,
        weak_dd::Float64,
        strong_dd::Float64,
        pond_eff::Float64
    )::Float64
    s_af = _case28_survival(s_af0, 0.78 * harvest_rate, mortality_mode)
    s_am = _case28_survival(s_am0, harvest_rate, mortality_mode)
    s_jf = _case28_survival(s_af0 * juv_ratio, 1.15 * harvest_rate, mortality_mode)
    s_jm = _case28_survival(s_am0 * juv_ratio, 1.25 * harvest_rate, mortality_mode)
    age_r = _case28_age_ratio(bpop, ponds, dd_mode, weak_dd, strong_dd, pond_eff)
    # Midcontinent spring BPOP balance equation (female-anchored sex-weighted survival + recruitment)
    growth_factor = 0.5 * (s_af + s_am) + 0.52 * age_r * 0.5 * (s_jf + s_jm)
    return max(0.5, bpop * growth_factor)
end

"""
    run_mallard_adaptive_harvest_learning(; seed=2026, kwargs...) -> CaseStudyResult

Execute the full Case Study 28 (`28_mallard_adaptive_harvest_learning`) pipeline:

1. `MatrixProjectionModels`: 4-model age/sex mallard demographic matrix ensemble
   (`SaRw`, `ScRw`, `SaRs`, `ScRs`), extracting `lambda`, `damping_ratio`,
   `net_repro_rate`, `gen_time`, and `elasticity` under liberal vs. restrictive harvest.
2. `EcologicalMonitoring`: Aerial BPOP and Canadian May-pond `ObservationChannel`
   composition (`parallel_channels`, `shannon_mutual_information`), multi-year
   `trend_power` under survey CV, and Wald `sprt_test` sequential predictive-adequacy
   alarm detecting systematic underprediction.
3. `AdaptiveManagement`: 18-season (1996–2013) Bayesian model-weight updating across the
   4 competing models — reproducing convergence to ~0.96 support for weak density
   dependence while additive vs. compensatory mortality remains weakly resolved and all
   four models systematically underpredict observed abundance — plus a 4-model
   `AdaptiveModelPOMDP` evaluating `evpi_structural_uncertainty` and
   `passive_adaptive_policy`.
4. `EcologicalSensitivity`: `compare_sensitivity_vs_voi` separating high-variance
   aleatory Prairie Pothole May-pond variability from epistemic density-dependence,
   mortality-additivity, and structural-underprediction parameters.
5. `DecisionAnalysis`: 4-action regulatory portfolio (`:closed_or_restrictive`,
   `:moderate_regulation`, `:liberal_regulation`, `:adaptive_ahm_with_adequacy_audit`)
   across 8 uncertainty states, reporting `MaxExpectedUtility`, `GammaMaximin`,
   `MinimaxRegret`, `evpi`, per-gap `evppi`, `evsi` / `enbs` of an integrated banding +
   adequacy audit, and `robust_evpi`.
6. `audit_resilience_side_effects`: Contrasts short-term harvest opportunity against
   NAWMP breeding-population safety and structural-adequacy guardrails, exposing the
   Blackwell deficiency of relative-model-weight-only monitoring.

All stochastic stages use deterministic seeded `Xoshiro` streams derived from `seed`.
"""
function run_mallard_adaptive_harvest_learning(; seed::Integer = 2026, kwargs...)
    sc = mallard_adaptive_harvest_learning_scenario(; seed, kwargs...)
    spec = sc.spec

    s_af0 = parameter_value(spec, :mallard_adult_female_baseline_survival)
    s_am0 = parameter_value(spec, :mallard_adult_male_baseline_survival)
    juv_ratio = parameter_value(spec, :mallard_young_survival_multiplier)
    weak_dd = parameter_value(spec, :mallard_weak_dd_slope)
    strong_dd = parameter_value(spec, :mallard_strong_dd_slope)
    pond_eff = parameter_value(spec, :mallard_may_pond_productivity_effect)
    h_lib = parameter_value(spec, :mallard_liberal_harvest_rate)
    h_mod = parameter_value(spec, :mallard_moderate_harvest_rate)
    h_res = parameter_value(spec, :mallard_restrictive_harvest_rate)
    survey_cv = sc.survey_cv

    # ==========================================================================
    # Stage 1: MatrixProjectionModels — 4-Model Age/Sex Mallard Demographic Ensemble
    # ==========================================================================
    model_defs = (
        SaRw = (:additive, :weak),
        ScRw = (:compensatory, :weak),
        SaRs = (:additive, :strong),
        ScRs = (:compensatory, :strong),
    )

    mpm_liberal = Dict{Symbol, NamedTuple}()
    mpm_restrictive = Dict{Symbol, NamedTuple}()
    for mname in _CASE28_MODEL_NAMES
        mmode, ddmode = getproperty(model_defs, mname)
        built_lib = _case28_build_mpm(
            s_af0, s_am0, juv_ratio, h_lib, 9.0, 3.8,
            mmode, ddmode, weak_dd, strong_dd, pond_eff
        )
        built_res = _case28_build_mpm(
            s_af0, s_am0, juv_ratio, h_res, 9.0, 3.8,
            mmode, ddmode, weak_dd, strong_dd, pond_eff
        )
        m_lib = built_lib.mpm
        m_res = built_res.mpm
        # Note: adult female (stage 2) & juvenile female (stage 1) form the reproductive core;
        # extract female 2x2 Leslie submatrix for clean irreducible R0 / gen_time / elasticity.
        U_f_lib = m_lib.U[1:2, 1:2]
        F_f_lib = m_lib.F[1:2, 1:2]
        mpm_f_lib = MatrixProjectionModels.MatrixProjectionModel(
            U_f_lib, F_f_lib; stage_names = Symbol[:juvenile_f, :adult_f]
        )
        U_f_res = m_res.U[1:2, 1:2]
        F_f_res = m_res.F[1:2, 1:2]
        mpm_f_res = MatrixProjectionModels.MatrixProjectionModel(
            U_f_res, F_f_res; stage_names = Symbol[:juvenile_f, :adult_f]
        )
        mpm_liberal[mname] = (;
            mpm_full = m_lib,
            mpm_female = mpm_f_lib,
            lambda = Float64(MatrixProjectionModels.lambda(mpm_f_lib)),
            damping_ratio = Float64(MatrixProjectionModels.damping_ratio(mpm_f_lib)),
            net_repro_rate = Float64(MatrixProjectionModels.net_repro_rate(mpm_f_lib)),
            gen_time = Float64(MatrixProjectionModels.gen_time(U_f_lib, F_f_lib)),
            elasticity = MatrixProjectionModels.elasticity(mpm_f_lib),
            age_ratio = built_lib.age_ratio,
        )
        mpm_restrictive[mname] = (;
            mpm_full = m_res,
            mpm_female = mpm_f_res,
            lambda = Float64(MatrixProjectionModels.lambda(mpm_f_res)),
            damping_ratio = Float64(MatrixProjectionModels.damping_ratio(mpm_f_res)),
            net_repro_rate = Float64(MatrixProjectionModels.net_repro_rate(mpm_f_res)),
            gen_time = Float64(MatrixProjectionModels.gen_time(U_f_res, F_f_res)),
            elasticity = MatrixProjectionModels.elasticity(mpm_f_res),
            age_ratio = built_res.age_ratio,
        )
    end

    # ==========================================================================
    # Stage 2: AdaptiveManagement — 18-Season (1996–2013) Bayesian Learning &
    #          Predictive Adequacy Residual Diagnostics + AdaptiveModelPOMDP
    # ==========================================================================
    # Stylized 18-year (1996–2013) Canadian May pond counts (millions) and observed
    # harvest-package schedule (mostly liberal after 1996, matching Johnson et al. 2015).
    ponds_series = Float64[
        5.0, 5.1, 2.5, 3.9, 2.4, 2.7, 1.4, 3.5, 2.5,
        3.9, 4.4, 5.0, 3.1, 3.6, 3.7, 4.9, 3.9, 4.6,
    ]
    harvest_series = Float64[
        h_mod, h_lib, h_lib, h_lib, h_lib, h_lib, h_lib, h_lib, h_lib,
        h_lib, h_lib, h_lib, h_lib, h_lib, h_lib, h_lib, h_lib, h_lib,
    ]
    n_t = sc.n_seasons
    ponds_vec = Float64[ponds_series[mod1(t, length(ponds_series))] for t in 1:n_t]
    harv_vec = Float64[harvest_series[mod1(t, length(harvest_series))] for t in 1:n_t]

    # Generate realistic observed BPOP trajectory with weak density dependence,
    # intermediate additivity, survey error, AND positive structural underprediction
    # (+structural_bias) reflecting the empirical 1996-2013 underprediction anomaly!
    rng_ahm = Random.Xoshiro(UInt64(seed) + 101)
    obs_bpop = Vector{Float64}(undef, n_t + 1)
    obs_bpop[1] = sc.bpop_init
    pred_by_model = Matrix{Float64}(undef, n_t, 4)
    weights_hist = Matrix{Float64}(undef, n_t + 1, 4)
    weights_hist[1, :] .= 0.25
    model_avg_pred = Vector{Float64}(undef, n_t)
    adequacy_residuals = Vector{Float64}(undef, n_t)

    # Prediction sigma combines survey observation error and annual demographic process SD
    for t in 1:n_t
        b_prev = obs_bpop[t]
        p_t = ponds_vec[t]
        h_t = harv_vec[t]
        # Each competing model predicts next spring's BPOP
        for (m_idx, mname) in enumerate(_CASE28_MODEL_NAMES)
            mmode, ddmode = getproperty(model_defs, mname)
            pred_by_model[t, m_idx] = _case28_one_step_bpop(
                b_prev, p_t, h_t, mmode, ddmode,
                s_af0, s_am0, juv_ratio, weak_dd, strong_dd, pond_eff
            )
        end
        # True observed BPOP tracks weak density dependence (mixture of SaRw/ScRw)
        # PLUS systematic structural underprediction drift (~+0.78M) & observation noise
        w_true_pred = 0.48 * pred_by_model[t, 1] + 0.52 * pred_by_model[t, 2]
        drift_t = sc.structural_bias * (0.85 + 0.15 * (p_t / 4.0))
        proc_obs = 0.22 * randn(rng_ahm)
        b_next_raw = 0.85 * w_true_pred + 0.15 * 8.6 + drift_t + proc_obs
        obs_bpop[t + 1] = clamp(b_next_raw, 5.2, 12.2)

        # Model-averaged prediction BEFORE updating weights at season t
        w_prev = vec(weights_hist[t, :])
        y_hat = dot(w_prev, vec(pred_by_model[t, :]))
        model_avg_pred[t] = y_hat
        adequacy_residuals[t] = obs_bpop[t + 1] - y_hat

        # Standard Bayesian likelihood update (with predictive SD combining aerial survey CV
        # and inter-annual environmental process variance, ~1.35M birds in AHM)
        sigma_pred = max(1.30, survey_cv * obs_bpop[t + 1] + 0.58)
        log_liks = Float64[
            -0.5 * ((obs_bpop[t + 1] - pred_by_model[t, m]) / sigma_pred)^2
                for m in 1:4
        ]
        ll_max = maximum(log_liks)
        unnorm = Float64[w_prev[m] * exp(log_liks[m] - ll_max) for m in 1:4]
        weights_hist[t + 1, :] .= unnorm ./ sum(unnorm)
    end

    final_weights = vec(weights_hist[end, :])
    weak_dd_weight_final = final_weights[1] + final_weights[2]
    strong_dd_weight_final = final_weights[3] + final_weights[4]
    additive_weight_final = final_weights[1] + final_weights[3]
    compensatory_weight_final = final_weights[2] + final_weights[4]

    # Predictive adequacy diagnostics (mean residual, fraction underpredicted, z-statistic)
    mean_residual = Statistics.mean(adequacy_residuals)
    sd_residual = Statistics.std(adequacy_residuals)
    underprediction_fraction = Statistics.mean(r -> r > 0.0 ? 1.0 : 0.0, adequacy_residuals)
    adequacy_z_stat = mean_residual / (max(sd_residual, 1.0e-6) / sqrt(n_t))
    # Even the highest-predicting model in the set underpredicts systematically
    max_model_mean_resid = Statistics.mean(
        obs_bpop[t + 1] - maximum(view(pred_by_model, t, :)) for t in 1:n_t
    )

    # Real AdaptiveManagement.AdaptiveModelPOMDP across the 4 structural mallard models
    # 3 discrete BPOP states: [:low_bpop, :moderate_bpop, :high_bpop]
    # 3 discrete harvest actions: [:restrictive, :moderate, :liberal]
    phys_states = Symbol[:low_bpop, :moderate_bpop, :high_bpop]
    pomdp_actions = Symbol[:restrictive, :moderate, :liberal]
    bpop_centers = Float64[6.0, 8.5, 11.0]
    act_h = Float64[h_res, h_mod, h_lib]

    # Harvest + breeding-floor conservation reward matrix R[action, state]
    R_mdp = Float64[
        3.0  5.5  6.8;   # restrictive
        3.2  7.2  8.8;   # moderate
        1.2  7.6 10.6    # liberal (penalized severely if BPOP is low)
    ]

    function _build_mallard_mdp(mmode::Symbol, ddmode::Symbol)
        Ts = Vector{Matrix{Float64}}(undef, 3)
        for (ai, hv) in enumerate(act_h)
            T = zeros(Float64, 3, 3)
            for (si, b0) in enumerate(bpop_centers)
                # Average transition over wet/average/dry pond years
                for (pw, pond_v) in ((0.25, 2.2), (0.5, 3.6), (0.25, 4.9))
                    b1 = _case28_one_step_bpop(
                        b0, pond_v, hv, mmode, ddmode,
                        s_af0, s_am0, juv_ratio, weak_dd, strong_dd, pond_eff
                    )
                    # Smooth kernel weights onto 3 BPOP bins
                    raw = Float64[exp(-0.5 * ((b1 - c) / 1.35)^2) for c in bpop_centers]
                    raw ./= sum(raw)
                    T[:, si] .+= pw .* raw
                end
            end
            Ts[ai] = T
        end
        return AdaptiveManagement.EcologicalMDP(
            phys_states, pomdp_actions, Ts, R_mdp; discount = 0.92
        )
    end

    mdp_models = AdaptiveManagement.EcologicalMDP[
        _build_mallard_mdp(getproperty(model_defs, m)[1], getproperty(model_defs, m)[2])
            for m in _CASE28_MODEL_NAMES
    ]
    am_pomdp = AdaptiveManagement.AdaptiveModelPOMDP(_CASE28_MODEL_NAMES, mdp_models)
    passive_pol = AdaptiveManagement.passive_adaptive_policy(am_pomdp)
    evpi_struct = AdaptiveManagement.evpi_structural_uncertainty(
        am_pomdp, :moderate_bpop, Float64[0.25, 0.25, 0.25, 0.25]
    )
    b0_joint = AdaptiveManagement.joint_belief(
        am_pomdp, :moderate_bpop, Float64[0.25, 0.25, 0.25, 0.25]
    )
    passive_action_init = passive_pol(b0_joint, 1)
    b1_joint, p_obs1 = AdaptiveManagement.belief_update(
        am_pomdp.pomdp, b0_joint, :liberal, :high_bpop
    )
    w_after_1step = AdaptiveManagement.belief_over_models(am_pomdp, b1_joint)

    # ==========================================================================
    # Stage 3: EcologicalMonitoring — BPOP & Pond Observation Channels,
    #          Trend Power & Wald SPRT Predictive-Adequacy Alarm
    # ==========================================================================
    ch_bpop = EcologicalMonitoring.ObservationChannel(
        Symbol[:low_bpop, :moderate_bpop, :high_bpop],
        Symbol[:obs_low, :obs_moderate, :obs_high],
        Float64[
            0.84 0.10 0.02;
            0.14 0.80 0.14;
            0.02 0.10 0.84
        ];
        state_name = :bpop_state, obs_name = :aerial_bpop
    )
    ch_ponds = EcologicalMonitoring.ObservationChannel(
        Symbol[:dry_prairie, :wet_prairie],
        Symbol[:obs_dry, :obs_wet],
        Float64[
            0.88 0.11;
            0.12 0.89
        ];
        state_name = :pond_state, obs_name = :pond_survey
    )
    ch_joint_survey = EcologicalMonitoring.parallel_channels(ch_bpop, ch_ponds)
    mi_bpop = Float64(
        EcologicalMonitoring.shannon_mutual_information(Float64[0.25, 0.50, 0.25], ch_bpop)
    )
    mi_joint = Float64(
        EcologicalMonitoring.shannon_mutual_information(
            fill(1.0 / 6.0, 6), ch_joint_survey
        )
    )
    # Trend-detection power for a -3% yr^-1 decline over 10 years with BPOP survey CV
    tp_bpop = EcologicalMonitoring.trend_power(;
        annual_change = -0.03,
        n_years = 10,
        n_sites = 12,
        sigma_obs = survey_cv,
        sigma_process = 0.09,
        alpha = 0.05
    )
    # Wald SPRT predictive-adequacy test on the 18 annual prediction residuals:
    # H0: unbiased predictions (mean residual = 0.0) vs H1: underprediction (+0.65M)
    sprt_adequacy = EcologicalMonitoring.sprt_test(
        adequacy_residuals;
        h0 = 0.0,
        h1 = 0.65,
        distribution = :normal,
        sigma = max(sd_residual, 0.4),
        alpha = 0.05,
        beta = 0.10
    )

    # ==========================================================================
    # Stage 4: EcologicalSensitivity — Sensitivity-vs-VOI Separating Aleatory
    #          May-Pond Variability from Epistemic Mortality & Adequacy Gaps
    # ==========================================================================
    rng_sens = Random.Xoshiro(UInt64(seed) + 202)
    nsamp = sc.n_sensitivity_samples
    u_dd = rand(rng_sens, nsamp)                    # 0 = weak DD, 1 = strong DD
    u_add = rand(rng_sens, nsamp)                   # 0 = compensatory, 1 = additive
    u_bias = 0.15 .+ 1.25 .* rand(rng_sens, nsamp)  # structural underprediction bias (M)
    v_ponds = 3.5 .+ 1.15 .* randn(rng_sens, nsamp) # aleatory Canadian May ponds (M)

    # 4 actions evaluated across the nsamp continuous realizations
    sens_actions = Symbol[
        :closed_or_restrictive,
        :moderate_regulation,
        :liberal_regulation,
        :adaptive_ahm_with_adequacy_audit,
    ]
    Q_sens = Matrix{Float64}(undef, 4, nsamp)
    y_focal_bpop = Vector{Float64}(undef, nsamp)
    for k in 1:nsamp
        dd_k = u_dd[k]
        add_k = u_add[k]
        bias_k = u_bias[k]
        pond_k = clamp(v_ponds[k], 1.2, 6.2)

        # Focal ecological state (liberal-harvest next-year BPOP) is heavily driven by
        # aleatory May ponds, whereas optimal harvest choice flips on additivity & bias!
        b_lib = 8.4 + 1.35 * (pond_k - 3.5) - 1.15 * dd_k - 1.30 * add_k + 0.45 * bias_k
        y_focal_bpop[k] = b_lib

        # Action utilities:
        # 1. closed_or_restrictive: safe under additive/strong DD, foregoes harvest
        Q_sens[1, k] = 54.0 + 3.2 * (pond_k - 3.5) + 3.5 * add_k + 2.0 * dd_k
        # 2. moderate_regulation: balanced harvest & survival
        Q_sens[2, k] = 63.0 + 4.0 * (pond_k - 3.5) - 4.0 * add_k - 3.0 * dd_k + 1.5 * bias_k
        # 3. liberal_regulation: high yield when compensatory & stationary, heavy crash penalty when additive + biased
        Q_sens[3, k] = 74.0 + 4.8 * (pond_k - 3.5) - 24.0 * add_k - 11.0 * dd_k - 10.5 * (bias_k - 0.5)
        # 4. adaptive_ahm_with_adequacy_audit: adapts harvest & revises structural bias
        Q_sens[4, k] = 71.0 + 4.2 * (pond_k - 3.5) - 6.0 * add_k - 2.5 * dd_k + 3.5 * bias_k
    end
    u_nt = (;
        density_dependence = u_dd,
        mortality_additivity = u_add,
        structural_underprediction = u_bias,
    )
    v_nt = (; may_pond_variability = v_ponds)
    sb_sens = DecisionAnalysis.SampleBelief(u_nt)
    pt_sens = DecisionAnalysis.PayoffTable(
        sens_actions, DecisionAnalysis.state_labels(sb_sens), Q_sens
    )
    dp_sens = DecisionAnalysis.DecisionProblem(
        pt_sens, sb_sens; baseline = :closed_or_restrictive
    )
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_sens, u_nt, y_focal_bpop;
        v_samples = v_nt,
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Random.Xoshiro(UInt64(seed) + 203)
    )

    # ==========================================================================
    # Stage 5: DecisionAnalysis — 4 Regulatory Portfolios × 8 Uncertainty States
    # ==========================================================================
    actions = copy(sens_actions)
    # 8 states crossing:
    #   density dependence: weak_dd vs strong_dd
    #   harvest mortality:  compensatory vs additive
    #   model adequacy:     stationary vs underpredicted_nonstationary
    dd_levels = ((:weakDD, :weak), (:strongDD, :strong))
    mort_levels = ((:comp, :compensatory), (:add, :additive))
    adeq_levels = ((:stat, false), (:nonstat, true))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_dd = Symbol[]
    part_mort = Symbol[]
    part_adeq = Symbol[]

    for (dl, dm) in dd_levels, (ml, mm) in mort_levels, (al, nonstat) in adeq_levels
        sname = Symbol(dl, :_, ml, :_, al)
        push!(state_names, sname)
        push!(state_meta, (; name = sname, dd = dm, mort = mm, nonstationary = nonstat))
        push!(part_dd, dl)
        push!(part_mort, ml)
        push!(part_adeq, al)
    end

    # Construct payoff matrices:
    #   Q      = composite AHM utility (sustainable harvest + NAWMP floor + adequacy protection - cost)
    #   Q_obs  = short-term observable hunter harvest bag utility (favors :liberal_regulation!)
    #   Q_bpop = latent NAWMP breeding-population safety margin (fraction of goal retained)
    #   Q_adeq = latent structural-adequacy / double-loop revision resilience margin
    Q = Matrix{Float64}(undef, 4, 8)
    Q_obs = Matrix{Float64}(undef, 4, 8)
    Q_bpop = Matrix{Float64}(undef, 4, 8)
    Q_adeq = Matrix{Float64}(undef, 4, 8)

    for (j, st) in enumerate(state_meta)
        mkey = Symbol(
            st.mort === :additive ? :Sa : :Sc,
            st.dd === :weak ? :Rw : :Rs
        )
        lam_lib = mpm_liberal[mkey].lambda
        lam_res = mpm_restrictive[mkey].lambda
        lam_mod = 0.5 * (lam_lib + lam_res)

        is_add = st.mort === :additive
        is_strong = st.dd === :strong
        is_ns = st.nonstationary

        # Action 1: :closed_or_restrictive (high population safety, low harvest)
        Q_obs[1, j] = 44.0 - (is_strong ? 2.0 : 0.0)
        Q_bpop[1, j] = clamp(0.86 + 0.12 * (lam_res - 1.0) - (is_ns ? 0.04 : 0.0), 0.55, 0.99)
        Q_adeq[1, j] = is_ns ? 0.72 : 0.84
        Q[1, j] = 56.0 + 10.0 * Q_bpop[1, j] - (is_ns ? 4.0 : 0.0)

        # Action 2: :moderate_regulation (balanced, still lacks active adequacy revision)
        Q_obs[2, j] = 66.0 - (is_add ? 3.5 : 0.0) - (is_strong ? 2.5 : 0.0)
        Q_bpop[2, j] = clamp(
            0.79 + 0.15 * (lam_mod - 1.0) - (is_add ? 0.07 : 0.0) - (is_ns ? 0.09 : 0.0),
            0.40, 0.96
        )
        Q_adeq[2, j] = is_ns ? 0.62 : 0.82
        Q[2, j] = 65.5 + 12.0 * Q_bpop[2, j] - (is_add ? 5.0 : 0.0) - (is_ns ? 7.5 : 0.0)

        # Action 3: :liberal_regulation (highest short-term harvest bag; wins composite when
        # compensatory & stationary, but erodes BPOP severely under additive + nonstat!)
        Q_obs[3, j] = 84.5 - (is_add ? 4.5 : 0.0) - (is_strong ? 3.0 : 0.0) - (is_ns ? 2.0 : 0.0)
        Q_bpop[3, j] = clamp(
            0.74 + 0.18 * (lam_lib - 1.0) - (is_add ? 0.19 : 0.0) -
                (is_strong ? 0.09 : 0.0) - (is_ns ? 0.11 : 0.0),
            0.25, 0.92
        )
        Q_adeq[3, j] = is_ns ? 0.42 : 0.74
        Q[3, j] = 86.0 + 14.0 * Q_bpop[3, j] - (is_add ? 26.0 : 0.0) -
            (is_strong ? 12.0 : 0.0) - (is_ns ? 19.0 : 0.0)

        # Action 4: :adaptive_ahm_with_adequacy_audit (double-loop AHM + structural adequacy audit;
        # pays monitoring & flexibility overhead, dominates whenever additive or nonstationary!)
        Q_obs[4, j] = 75.5 - (is_add ? 4.0 : 0.0) - (is_strong ? 2.0 : 0.0) - 2.5
        Q_bpop[4, j] = clamp(
            0.84 + 0.12 * (lam_mod - 1.0) - (is_add ? 0.03 : 0.0) - (is_ns ? 0.02 : 0.0),
            0.70, 0.97
        )
        Q_adeq[4, j] = is_ns ? 0.88 : 0.93
        Q[4, j] = 74.5 + 15.0 * Q_bpop[4, j] + 6.0 * Q_adeq[4, j] -
            (is_add ? 5.5 : 0.0) - (is_strong ? 2.5 : 0.0) - 5.5
    end

    pt = DecisionAnalysis.PayoffTable(actions, state_names, Q)
    # Empirical post-1996-2013 informed prior: weak DD favored (~0.84), mortality uncertain (~0.48 add),
    # nonstationarity/underprediction highly plausible (~0.58)
    prior_base = Float64[0.18, 0.26, 0.17, 0.23, 0.04, 0.04, 0.04, 0.04]
    prior_precautionary = Float64[0.08, 0.22, 0.14, 0.34, 0.03, 0.05, 0.05, 0.09]
    prior_optimistic = Float64[0.34, 0.20, 0.20, 0.12, 0.05, 0.03, 0.04, 0.02]

    belief_base = DecisionAnalysis.FiniteBelief(state_names, prior_base)
    dp = DecisionAnalysis.DecisionProblem(
        pt, belief_base; baseline = :closed_or_restrictive
    )
    credal = DecisionAnalysis.CredalSet(
        state_names, [prior_base, prior_precautionary, prior_optimistic]
    )
    dp_credal = DecisionAnalysis.DecisionProblem(
        pt, credal; baseline = :closed_or_restrictive
    )

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = _require_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_dd = Float64(DecisionAnalysis.evppi(dp, part_dd))
    evppi_mort = Float64(DecisionAnalysis.evppi(dp, part_mort))
    evppi_adeq = Float64(DecisionAnalysis.evppi(dp, part_adeq))
    rob_evpi = DecisionAnalysis.robust_evpi(
        dp_credal; rule = DecisionAnalysis.GammaMaximin()
    )

    # Integrated banding + predictive-adequacy audit (4 composite signals: mort × adequacy)
    L_audit = zeros(Float64, 4, 8)
    for (j, st) in enumerate(state_meta)
        true_sig = (st.mort === :additive ? 2 : 0) + (st.nonstationary ? 1 : 0) + 1
        for z in 1:4
            L_audit[z, j] = (z == true_sig) ? 0.82 : 0.06
        end
    end
    exp_banding_audit = DecisionAnalysis.Experiment(
        L_audit;
        signals = Symbol[
            :comp_stationary, :comp_underpredicted,
            :add_stationary, :add_underpredicted,
        ],
        states = state_names,
        cost = 0.55
    )
    evsi_audit = Float64(DecisionAnalysis.evsi(dp, exp_banding_audit))
    enbs_audit = Float64(DecisionAnalysis.enbs(dp, exp_banding_audit))

    # ==========================================================================
    # Stage 6: ResilienceSideEffectAudit — Short-Term Harvest Bag vs. Latent
    #          NAWMP Breeding-Population Floor & Structural-Adequacy Guardrails
    # ==========================================================================
    pt_obs = DecisionAnalysis.PayoffTable(actions, state_names, Q_obs)
    pt_bpop = DecisionAnalysis.PayoffTable(actions, state_names, Q_bpop)
    pt_adeq = DecisionAnalysis.PayoffTable(actions, state_names, Q_adeq)

    # Relative-Bayes-weights-only proxy is a strict Blackwell garbling of the full
    # banding + predictive-adequacy audit (blind to absolute underprediction!)
    G_weights_only = Float64[
        0.58 0.56 0.44 0.42;
        0.42 0.44 0.56 0.58
    ]
    exp_weights_only = DecisionAnalysis.garble(
        exp_banding_audit, G_weights_only;
        signals = Symbol[:weak_dd_weight_high, :ambiguous_weight_signal]
    )

    resilience_audit = audit_resilience_side_effects(
        pt_obs,
        belief_base,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :nawmp_breeding_floor,
                "Midcontinent mallard NAWMP breeding-population safety margin",
                pt_bpop;
                threshold = 0.72,
                min_prob = sc.guardrail_min_prob,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
            ResilienceGuardrail(
                :structural_adequacy_buffer,
                "Double-loop structural model-adequacy and nonstationarity safety margin",
                pt_adeq;
                threshold = 0.75,
                min_prob = sc.guardrail_min_prob,
                definition = EcologicalInterfaces.AsymptoticResilience()
            ),
        ];
        observable_name = :short_term_hunter_harvest_utility,
        baseline = :closed_or_restrictive,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :relative_weights_only,
                "Relative Bayesian model weights without absolute adequacy check",
                exp_weights_only
            ),
            ProxyChannelSpec(
                :banding_and_adequacy_audit,
                "Integrated banding survival + predictive-adequacy residual audit",
                exp_banding_audit
            ),
        ],
        reference_experiment = exp_banding_audit,
        primary_resilience_axis = :nawmp_breeding_floor
    )

    metrics = Dict{Symbol, Float64}(
        :mpm_lambda_SaRw_liberal => mpm_liberal[:SaRw].lambda,
        :mpm_lambda_ScRw_liberal => mpm_liberal[:ScRw].lambda,
        :mpm_lambda_SaRs_liberal => mpm_liberal[:SaRs].lambda,
        :mpm_lambda_ScRs_liberal => mpm_liberal[:ScRs].lambda,
        :mpm_lambda_SaRw_restrictive => mpm_restrictive[:SaRw].lambda,
        :mpm_damping_SaRw => mpm_liberal[:SaRw].damping_ratio,
        :mpm_gen_time_SaRw => mpm_liberal[:SaRw].gen_time,
        :monitoring_mi_bpop => mi_bpop,
        :monitoring_mi_joint => mi_joint,
        :monitoring_trend_power => Float64(tp_bpop.power),
        :sprt_adequacy_final_llr => Float64(sprt_adequacy.final_llr),
        :sprt_adequacy_rejected_h0 => sprt_adequacy.decision === :reject_h0 ? 1.0 : 0.0,
        :ahm_weak_dd_weight_final => weak_dd_weight_final,
        :ahm_strong_dd_weight_final => strong_dd_weight_final,
        :ahm_additive_weight_final => additive_weight_final,
        :ahm_compensatory_weight_final => compensatory_weight_final,
        :ahm_mean_prediction_residual => mean_residual,
        :ahm_underprediction_fraction => underprediction_fraction,
        :ahm_adequacy_z_stat => adequacy_z_stat,
        :ahm_max_model_mean_residual => max_model_mean_resid,
        :pomdp_structural_evpi => Float64(evpi_struct.evpi),
        :sens_voi_kendall_tau => Float64(sens_vs_voi.kendall_tau),
        :sens_voi_has_inversion => sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :expected_utility_recommended => Float64(maximum(meu_res.scores)),
        :expected_gain_over_baseline =>
            Float64(maximum(DecisionAnalysis.expected_gain_over_baseline(dp))),
        :audit_coerced_resilience =>
            resilience_audit.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible =>
            resilience_audit.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => resilience_audit.shadow_cost_mixed,
        :audit_shadow_cost_pure => resilience_audit.shadow_cost_pure,
        :audit_proxy_deficiency =>
            resilience_audit.proxy_channels[1].blackwell_deficiency
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => evpi_val,
        :evppi_density_dependence => evppi_dd,
        :evppi_mortality_mechanism => evppi_mort,
        :evppi_structural_adequacy => evppi_adeq,
        :evsi_banding_adequacy_audit => evsi_audit,
        :enbs_banding_adequacy_audit => enbs_audit,
        :pomdp_structural_evpi => Float64(evpi_struct.evpi),
        :robust_evpi_gamma_maximin => Float64(rob_evpi.value),
        :robust_evpi_lower => Float64(rob_evpi.lower),
        :robust_evpi_upper => Float64(rob_evpi.upper)
    )

    stages = (;
        demography_mpm = (;
            model_names = _CASE28_MODEL_NAMES,
            liberal = mpm_liberal,
            restrictive = mpm_restrictive,
        ),
        monitoring = (;
            ch_bpop,
            ch_ponds,
            ch_joint_survey,
            mi_bpop,
            mi_joint,
            trend_power = tp_bpop,
            sprt_adequacy,
        ),
        adaptive_learning = (;
            ponds_series = ponds_vec,
            harvest_series = harv_vec,
            obs_bpop,
            pred_by_model,
            model_avg_pred,
            adequacy_residuals,
            weights_hist,
            final_weights,
            weak_dd_weight_final,
            strong_dd_weight_final,
            additive_weight_final,
            compensatory_weight_final,
            mean_residual,
            underprediction_fraction,
            adequacy_z_stat,
            max_model_mean_resid,
            am_pomdp,
            passive_pol,
            passive_action_init,
            evpi_structural = evpi_struct,
            w_after_1step,
            p_obs1,
        ),
        sensitivity_voi = (;
            sample_problem = dp_sens,
            comparison = sens_vs_voi,
        ),
        decision = (;
            payoff_table = pt,
            problem = dp,
            credal_problem = dp_credal,
            meu_res,
            gamma_res,
            regret_res,
            exp_banding_audit,
            rob_evpi,
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end
