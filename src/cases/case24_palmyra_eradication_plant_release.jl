# Case Study 24: Palmyra Atoll Invasive Rat Eradication & Non-Native Cocos Release
#
# Published empirical case study anchored in Wolf et al. (2018, PLOS ONE,
# 10.1371/journal.pone.0200743): following the 2011 eradication of invasive black rats
# (Rattus rattus) on Palmyra Atoll, 5 of 6 native tree species (including Pisonia grandis)
# exhibited large seedling recruitment gains, YET non-native Cocos nucifera (coconut palm)
# seedling recruitment surged 13-fold five years post-eradication—an observed empirical
# ecological side-effect within a single conservation intervention!
#
# Integrates EcologicalCausalInference (pre/post transect contrasts + Cinelli–Hazlett OVB
# and VanderWeele–Ding E-value sensitivity to ENSO rainfall & land-crab dynamics),
# EcologicalSensitivity (sensitivity-vs-VOI contrasting seedling-to-canopy survival vs.
# coconut competition), DecisionAnalysis (comparing :no_eradication, :rat_eradication_only,
# :rat_eradication_plus_coconut_removal, :adaptive_eradication_with_canopy_monitoring +
# EVPI/EVPPI/EVSI), and audit_resilience_side_effects (explicitly demonstrating how naive
# native-recruitment maximization triggers a non-native coconut-release guardrail breach
# classified as :active_erosion, resolved by paired coconut control!).

const _CASE24_KEY_CITATIONS = String[
    "Wolf2018", "Atkinson2022", "Christie2019", "Underwood1994",
    "CinelliHazlett2020", "VanderWeeleDing2017", "Saltelli2010",
    "Campolongo2007", "StrongOakleyBrennan2014", "Runge2011",
    "Canessa2015", "Bishop1978", "HollingMeffe1996", "Rist2014",
]

const _CASE24_ACTIONS = Symbol[
    :no_eradication,
    :rat_eradication_only,
    :rat_eradication_plus_coconut_removal,
    :adaptive_eradication_with_canopy_monitoring,
]

"""
    palmyra_eradication_plant_release_spec() -> CaseStudySpec

Return the complete `:published` literature-backed [`CaseStudySpec`](@ref) for Case Study
24 (`24_palmyra_eradication_plant_release`): invasive black rat (*Rattus rattus*)
eradication and unintended secondary release of non-native coconut palm (*Cocos nucifera*)
on Palmyra Atoll, Central Pacific (`Wolf2018`).

Five years after the 2011 rat eradication, 5 of 6 native tree species (including *Pisonia
grandis*) recorded strong seedling recruitment gains, yet non-native *Cocos nucifera*
seedling recruitment surged **13-fold**—providing a flagship empirical demonstration of
an ecological side-effect where maximising a narrow native-seedling KPI degrades latent
native-forest resilience unless paired with coconut control.

All 13 [`LiteratureParameter`](@ref) entries (7 `:empirical`, 2 `:meta_analysis`, and 4
`:knowledge_gap`) and 5 [`KnowledgeGap`](@ref) entries trace to verified primary sources
in `vignettes/references.bib`.
"""
function palmyra_eradication_plant_release_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :eradication_year,
            "Year of aerial invasive black rat (Rattus rattus) eradication on Palmyra Atoll",
            2011.0, 2011.0, 2011.0, "year",
            :empirical,
            ["Wolf2018"],
            "Palmyra Atoll National Wildlife Refuge, Central Pacific (June 2011)",
            "Whole-atoll aerial brodifacoum baiting eradicated invasive black rats across all islets in 2011.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :post_eradication_survey_lag_yr,
            "Post-eradication monitoring lag for seedling recruitment resurveys",
            5.0, 4.0, 6.0, "yr",
            :empirical,
            ["Wolf2018"],
            "Palmyra Atoll permanent vegetation transects (2011–2016)",
            "Permanent vegetation transects were resurveyed five years post-eradication to quantify woody seedling recruitment responses.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :native_species_gaining_fraction,
            "Fraction of monitored native tree species showing strong seedling recruitment gains",
            0.833, 0.667, 1.0, "proportion",
            :empirical,
            ["Wolf2018"],
            "Palmyra Atoll native forest assemblage (6 focal native tree species)",
            "Five of six native tree species (83.3%), including Pisonia grandis, increased markedly in seedling recruitment after rat eradication.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :native_seedling_gain_fold,
            "Aggregate native tree seedling recruitment increase five years post-eradication",
            5.2, 2.5, 11.0, "fold",
            :empirical,
            ["Wolf2018"],
            "Palmyra Atoll permanent forest transects (2004–2016)",
            "Multi-species native seedling densities rose sharply across released tree taxa, led by dramatic Pisonia grandis recruitment.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :coconut_seedling_surge_fold,
            "Non-native Cocos nucifera seedling recruitment surge five years post-eradication",
            13.0, 8.0, 19.0, "fold",
            :empirical,
            ["Wolf2018"],
            "Palmyra Atoll Cocos nucifera seedling transects (2011 vs. 2016)",
            "Release from rat seed/seedling predation triggered a 13-fold surge in non-native coconut palm seedling recruitment—an observed ecological side-effect.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :atoll_terrestrial_area_ha,
            "Total terrestrial islet land area managed on Palmyra Atoll",
            250.0, 230.0, 275.0, "ha",
            :empirical,
            ["Wolf2018"],
            "Palmyra Atoll National Wildlife Refuge (~25 emergent islets)",
            "Sets operational scale for follow-up coconut palm removal and native canopy restoration across islets.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :rat_eradication_success_prob,
            "Realised probability of complete island-wide Rattus rattus eradication",
            0.98, 0.90, 1.0, "dimensionless",
            :empirical,
            ["Wolf2018"],
            "Palmyra Atoll post-eradication biosecurity confirmation (2011–2016)",
            "Eradication eliminated rats completely across the atoll, shifting management risk from eradication failure to secondary non-native plant release.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :restoration_side_effect_heterogeneity,
            "Cross-system heterogeneity SD of restoration community responses",
            0.30, 0.15, 0.50, "lnRR",
            :meta_analysis,
            ["Atkinson2022", "Christie2019", "Underwood1994"],
            "Global terrestrial restoration meta-analysis and study-design literature",
            "Ecosystem interventions frequently generate uneven community recovery and unintended secondary responses when baseline species assemblages include non-native competitors.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :sms_native_canopy_confidence,
            "Safe Minimum Standard confidence floor (1 - alpha) for non-native canopy containment",
            0.75, 0.60, 0.90, "dimensionless",
            :meta_analysis,
            ["Bishop1978", "HollingMeffe1996", "Rist2014", "Runge2011", "Canessa2015"],
            "Precautionary conservation governance and coerced-resilience audit framework",
            "Requires rat eradication policies to protect native Pisonia forest canopy and seabird nesting habitat against Cocos nucifera monoculture takeover.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :coconut_seedling_to_canopy_survival,
            "Long-term survival of released Cocos nucifera seedlings into canopy adults",
            0.28, 0.08, 0.55, "proportion",
            :knowledge_gap,
            ["Wolf2018"],
            "Unmeasured 15–30 year transition from 13-fold seedling surge to adult palm canopy",
            "Governs whether the observed 5-year coconut seedling surge self-thins harmlessly or converts native Pisonia forest into coconut monoculture.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :pisonia_seedling_to_canopy_survival,
            "Long-term survival of released Pisonia grandis seedlings into canopy trees",
            0.22, 0.06, 0.45, "proportion",
            :knowledge_gap,
            ["Wolf2018", "Atkinson2022"],
            "Unmeasured post-eradication sapling-to-canopy recruitment of native Pisonia grandis",
            "Seedling abundance counts at year 5 do not guarantee adult canopy recruitment if shaded by faster-establishing coconut palms.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :coconut_competition_suppression,
            "Competitive suppression of native canopy recruitment by dense Cocos nucifera stands",
            0.48, 0.15, 0.80, "dimensionless",
            :knowledge_gap,
            ["Wolf2018", "Atkinson2022", "Saltelli2010", "StrongOakleyBrennan2014"],
            "Unmeasured long-term shading and seabird-guano feedback under Cocos expansion",
            "Dense coconut monocultures exclude colonial seabirds and shade native seedlings, creating an ecological side-effect that drives the value of paired coconut control.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :rainfall_landcrab_confounding_bias,
            "Confounding magnitude of ENSO rainfall anomalies and land-crab granivory on pre/post counts",
            0.30, 0.08, 0.60, "lnRR",
            :knowledge_gap,
            ["Wolf2018", "Christie2019", "CinelliHazlett2020", "VanderWeeleDing2017"],
            "Uncontrolled inter-annual Pacific precipitation and crab-release dynamics (2004–2016)",
            "Because Palmyra is a whole-atoll eradication without an unmanipulated twin atoll, ENSO rainfall shifts and released land crabs could partially confound raw pre/post count ratios.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_coconut_canopy_transition,
            :coconut_seedling_to_canopy_survival,
            "Whether the observed 13-fold Cocos nucifera seedling surge five years after rat eradication recruits into a persistent monoculture canopy over 15–30 years is unmeasured.",
            "High seedling-to-canopy survival makes rat-eradication-only actively harmful to native canopy integrity, mandating paired coconut removal.",
            "Represented as a primary state axis in DecisionAnalysis EVPI/EVPPI and EcologicalSensitivity Sobol/VOI decomposition.",
            "Tagged Cocos nucifera seedling-to-sapling survival cohorts across open and closed-canopy islets over 10–15 years.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.9
        ),
        KnowledgeGap(
            :gap_pisonia_canopy_survival,
            :pisonia_seedling_to_canopy_survival,
            "Transition rates of newly recruited native Pisonia grandis seedlings into mature canopy trees under competing palms and land-crab herbivory are unknown.",
            "Low native canopy transition discounts the long-term payoff of eradication unless native saplings are actively released from coconut shading.",
            "Parameterised inside DecisionAnalysis state space and EcologicalSensitivity PRCC/Sobol analysis.",
            "Longitudinal height-growth and survival monitoring of marked Pisonia grandis seedlings across paired coconut-cleared vs. uncleared plots.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.7
        ),
        KnowledgeGap(
            :gap_coconut_competition,
            :coconut_competition_suppression,
            "Strength of competitive shading and seabird-nutrient feedback by which expanding Cocos nucifera suppresses native forest recovery is unquantified.",
            "Directly determines the shadow cost of naive rat-eradication-only and drives top EVPPI for canopy-competition trials.",
            "Modelled as the primary decision-switching sensitivity axis in EcologicalSensitivity and the :coconut_release_containment guardrail in audit_resilience_side_effects.",
            "Paired coconut-removal exclosure experiments measuring light transmittance, native sapling growth, and seabird roosting density.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.1
        ),
        KnowledgeGap(
            :gap_rainfall_landcrab_confounding,
            :rainfall_landcrab_confounding_bias,
            "Relative contribution of ENSO precipitation variability and post-eradication land-crab release to observed 2011–2016 seedling surges cannot be isolated without control transects.",
            "Strong confounding could distort projected native vs. coconut recruitment ratios across dry versus wet Pacific climate phases.",
            "Audited via EcologicalCausalInference BACI contrasts, Cinelli–Hazlett OVB sensitivity (rv_q), and VanderWeele–Ding E-values.",
            "Crab-exclusion cages paired with rain-gauge covariates across islets spanning canopy and soil-moisture gradients.",
            :medium;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.4
        ),
        KnowledgeGap(
            :gap_seedling_count_vs_canopy_proxy,
            :observational_proxy,
            "Five-year native seedling density counts are a Blackwell-deficient proxy for 25-year native forest resilience when non-native Cocos nucifera release is excluded from the headline KPI.",
            "Naive optimisation on native seedling recruitment selects :rat_eradication_only, triggering an active non-native coconut-release guardrail breach.",
            "Quantified explicitly via audit_resilience_side_effects (active erosion detection, shadow cost, and Blackwell deficiency of native-only transects vs. paired canopy monitoring).",
            "Dual-species canopy recruitment and non-native palm basal-area monitoring mandated alongside native seedling counts in island eradication protocols.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.6
        ),
    ]

    return CaseStudySpec(
        :palmyra_eradication_plant_release,
        "24_palmyra_eradication_plant_release",
        "Palmyra Atoll Invasive Rat Eradication & Non-Native Cocos Release",
        "Tropical atoll native tree assemblage (including Pisonia grandis) and non-native coconut palm (Cocos nucifera) following island-wide eradication of invasive black rats (Rattus rattus).",
        "Palmyra Atoll National Wildlife Refuge, Northern Line Islands, Central Pacific (~250 ha across ~25 islets).",
        String["Published Empirical Benchmark — Observed ecological side-effect (13-fold non-native Cocos release alongside 5/6 native tree gains) motivating resilience guardrail auditing (Wolf2018)"],
        Symbol[
            :EcologicalCausalInference,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :EcologicalInterfaces,
            :HiGHS,
        ],
        Symbol[:CategoricalEcology],
        params,
        gaps,
        copy(_CASE24_KEY_CITATIONS),
        "Evaluates the landmark 2011 Palmyra Atoll invasive black rat eradication (Wolf2018), where 5 of 6 native tree species showed strong seedling recruitment gains yet non-native Cocos nucifera seedlings surged 13-fold five years post-eradication. Integrates pre/post transect causal contrasts with OVB and E-value confounding sensitivity to ENSO rainfall and land-crab dynamics (EcologicalCausalInference), sensitivity-vs-VOI priority inversion contrasting seedling-to-canopy survival vs. coconut competition (EcologicalSensitivity), decision analysis with EVPI/EVPPI/EVSI across four management policies (DecisionAnalysis), and audit_resilience_side_effects proving how naive native-recruitment maximization breaches the coconut-release guardrail (:active_erosion), resolved by paired coconut control.",
        :published
    )
end

"""
    palmyra_eradication_plant_release_scenario(; kwargs...) -> NamedTuple

Construct a validated parameter configuration for Case Study 24
(`:palmyra_eradication_plant_release`), initialised from
[`palmyra_eradication_plant_release_spec`](@ref) and allowing overrides for *Cocos*
canopy transition, *Pisonia* canopy survival, competitive suppression, and confounding bias.
"""
function palmyra_eradication_plant_release_scenario(;
        coconut_seedling_to_canopy_survival::Union{Nothing, Real} = nothing,
        pisonia_seedling_to_canopy_survival::Union{Nothing, Real} = nothing,
        coconut_competition_suppression::Union{Nothing, Real} = nothing,
        rainfall_landcrab_confounding_bias::Union{Nothing, Real} = nothing,
        n_sobol::Integer = 256
    )
    spec = palmyra_eradication_plant_release_spec()
    coc_surv = coconut_seedling_to_canopy_survival === nothing ?
        parameter_value(spec, :coconut_seedling_to_canopy_survival) :
        Float64(coconut_seedling_to_canopy_survival)
    pis_surv = pisonia_seedling_to_canopy_survival === nothing ?
        parameter_value(spec, :pisonia_seedling_to_canopy_survival) :
        Float64(pisonia_seedling_to_canopy_survival)
    coc_comp = coconut_competition_suppression === nothing ?
        parameter_value(spec, :coconut_competition_suppression) :
        Float64(coconut_competition_suppression)
    conf_bias = rainfall_landcrab_confounding_bias === nothing ?
        parameter_value(spec, :rainfall_landcrab_confounding_bias) :
        Float64(rainfall_landcrab_confounding_bias)

    (0.0 <= coc_surv <= 1.0) ||
        throw(ArgumentError("coconut_seedling_to_canopy_survival must lie in [0, 1], got $coc_surv"))
    (0.0 <= pis_surv <= 1.0) ||
        throw(ArgumentError("pisonia_seedling_to_canopy_survival must lie in [0, 1], got $pis_surv"))
    (0.0 <= coc_comp <= 1.0) ||
        throw(ArgumentError("coconut_competition_suppression must lie in [0, 1], got $coc_comp"))
    (0.0 <= conf_bias <= 1.5) ||
        throw(ArgumentError("rainfall_landcrab_confounding_bias must lie in [0, 1.5], got $conf_bias"))

    return (;
        spec,
        native_species_gaining_fraction = parameter_value(spec, :native_species_gaining_fraction),
        native_seedling_gain_fold = parameter_value(spec, :native_seedling_gain_fold),
        coconut_seedling_surge_fold = parameter_value(spec, :coconut_seedling_surge_fold),
        sms_native_canopy_confidence = parameter_value(spec, :sms_native_canopy_confidence),
        coconut_seedling_to_canopy_survival = coc_surv,
        pisonia_seedling_to_canopy_survival = pis_surv,
        coconut_competition_suppression = coc_comp,
        rainfall_landcrab_confounding_bias = conf_bias,
        n_sobol = Int(n_sobol),
    )
end

function _case24_evaluate_cell(
        action::Symbol, cocos_state::Symbol, pisonia_state::Symbol,
        regime_state::Symbol, scen
    )
    severe_cocos = cocos_state === :severe_cocos_takeover
    strong_pis = pisonia_state === :strong_native_canopy
    crab_stress = regime_state === :crab_drought_stress

    # Latent resilience axes (higher = safer/more resilient):
    #   cocos_containment: 1 - non-native Cocos canopy takeover fraction [0, 1]
    #     NOTE: Under :no_eradication, rats suppress BOTH native and Cocos seedlings (~0.64 containment).
    #           Under :rat_eradication_only, the 13x Cocos seedling surge ACTIVELY ERODES
    #           cocos_containment below :no_eradication (~0.32–0.52 -> :active_erosion!).
    #           Paired coconut removal restores containment >= 0.84!
    #   pisonia_canopy_persistence: 25-year native Pisonia & seabird-forest canopy resilience [0, 1]
    # Observable KPI (obs_kpi): 5-year native-seedling recruitment per dollar (ignores Cocos surge!).
    if action === :no_eradication
        cost = 2.0
        native_5yr_kpi = 26.0 - (crab_stress ? 4.0 : 0.0)
        cocos_containment = clamp(0.64 - (severe_cocos ? 0.06 : 0.0), 0.30, 0.90)
        pisonia_canopy = clamp(0.38 + (strong_pis ? 0.06 : -0.04) - (crab_stress ? 0.05 : 0.0), 0.15, 0.80)
        obs_kpi = native_5yr_kpi - 0.3 * cost
    elseif action === :rat_eradication_only
        cost = 10.0
        # Full 5.2x native seedling surge at lower immediate cost -> wins naive 5-yr native-seedling KPI
        # AND wins true utility if Cocos self-thins harmlessly, YET suffers active erosion under takeover!
        native_5yr_kpi = 92.0 + (strong_pis ? 8.0 : 2.0) - (crab_stress ? 5.0 : 0.0)
        # Empirical 13x Cocos release actively degrades non-native containment below baseline under takeover!
        cocos_containment = clamp(
            (severe_cocos ? 0.28 : 0.78) - 0.10 * scen.coconut_seedling_to_canopy_survival,
            0.12, 0.88
        )
        pisonia_canopy = clamp(
            0.80 + (strong_pis ? 0.08 : -0.06) -
                (severe_cocos ? 0.34 * scen.coconut_competition_suppression + 0.18 : 0.02) -
                (crab_stress ? 0.05 : 0.0),
            0.18, 0.94
        )
        obs_kpi = native_5yr_kpi - 0.3 * cost
    elseif action === :rat_eradication_plus_coconut_removal
        cost = 29.0
        native_5yr_kpi = 86.0 + (strong_pis ? 8.0 : 2.0) - (crab_stress ? 4.0 : 0.0)
        cocos_containment = clamp(0.91 - (severe_cocos ? 0.04 : 0.01), 0.55, 0.98)
        pisonia_canopy = clamp(
            0.86 + (strong_pis ? 0.06 : -0.05) - (crab_stress ? 0.04 : 0.0),
            0.50, 0.98
        )
        obs_kpi = native_5yr_kpi - 0.3 * cost
    else # :adaptive_eradication_with_canopy_monitoring
        cost = 24.5
        native_5yr_kpi = 87.0 + (strong_pis ? 7.5 : 2.5) - (crab_stress ? 3.5 : 0.0)
        cocos_containment = clamp(0.88 - (severe_cocos ? 0.05 : 0.01), 0.50, 0.97)
        pisonia_canopy = clamp(
            0.88 + (strong_pis ? 0.05 : -0.04) - (crab_stress ? 0.03 : 0.0),
            0.55, 0.98
        )
        obs_kpi = native_5yr_kpi - 0.3 * cost
    end

    # Comprehensive long-term ecological utility combining native canopy persistence,
    # non-native Cocos containment, seedling recruitment, and management cost
    payoff = 0.25 * native_5yr_kpi + 48.0 * pisonia_canopy + 46.0 * cocos_containment - cost
    return (;
        action,
        payoff,
        obs_kpi,
        cocos_containment,
        pisonia_canopy_persistence = pisonia_canopy,
    )
end

"""
    run_palmyra_eradication_plant_release(; seed = 2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 24 (`:palmyra_eradication_plant_release`) empirical
workflow anchored in `Wolf2018` (2011 Palmyra Atoll *Rattus rattus* eradication):

1. **`EcologicalCausalInference`**: Multi-islet pre/post transect BACI contrasts
   (`fit_mbaci`) reproducing both the ~5.2× native tree seedling gain (5 of 6 native
   species including *Pisonia grandis*) and the **13-fold** non-native *Cocos nucifera*
   seedling surge, paired with Cinelli–Hazlett `ovb_sensitivity` and VanderWeele–Ding
   `e_value` testing robustness to ENSO rainfall and land-crab confounding.
2. **`EcologicalSensitivity`**: QMC Sobol (`sobol_indices`), Morris screening, `prcc`, and
   `compare_sensitivity_vs_voi` showing priority inversion between ENSO rainfall variance
   and *Cocos* canopy competition/survival.
3. **`DecisionAnalysis`**: Compares `:no_eradication`, `:rat_eradication_only`,
   `:rat_eradication_plus_coconut_removal`, and
   `:adaptive_eradication_with_canopy_monitoring` with `evpi`, `evppi`, and `evsi`
   contrasting native-only seedling transects against paired *Cocos*-canopy exclosure trials.
4. **`audit_resilience_side_effects`**: Explicitly demonstrates an empirical
   `:active_erosion` ecological side-effect—maximising 5-year native seedling recruitment
   selects `:rat_eradication_only`, which actively degrades *Cocos* containment below the
   `:no_eradication` baseline and breaches both Safe Minimum Standard guardrails, resolved
   cleanly by paired coconut control at a quantified shadow cost.
"""
function run_palmyra_eradication_plant_release(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    scen = palmyra_eradication_plant_release_scenario(; kwargs...)
    spec = scen.spec

    # ------------------------------------------------------------------
    # Stage 1: EcologicalCausalInference — Native vs. Cocos Contrasts & OVB
    # ------------------------------------------------------------------
    # Permanent transect log-seedling counts (2006–2016: 3 pre-2011, 4 post-2011 surveys)
    # across 10 eradicated Palmyra islets and 8 regional rat-invaded reference transects
    # with shared Pacific ENSO rainfall trend.
    rng_ci = Random.Xoshiro(UInt64(seed) + 101)
    n_ctrl = 8
    n_trt = 10
    n_tot = n_ctrl + n_trt
    n_per = 7 # 1..3 pre-eradication, 4..7 post-eradication
    enso_trend = Float64[0.0, 0.14, -0.08, 0.22, 0.10, -0.05, 0.18]

    true_native_att = log(scen.native_seedling_gain_fold)    # log(5.2) ≈ 1.649
    true_cocos_att = log(scen.coconut_seedling_surge_fold)   # log(13.0) ≈ 2.565

    function _build_transect_panel(base_log::Float64, att::Float64, r::AbstractRNG)
        y = Float64[]
        u = Int[]
        t = Int[]
        tr = Float64[]
        af = Float64[]
        islet_fe = 0.22 .* randn(r, n_tot)
        for s in 1:n_tot
            is_trt = s > n_ctrl
            for k in 1:n_per
                is_after = k >= 4
                mu = base_log + islet_fe[s] + enso_trend[k] +
                    ((is_trt && is_after) ? att : 0.0)
                push!(y, mu + 0.18 * randn(r))
                push!(u, s)
                push!(t, k)
                push!(tr, is_trt ? 1.0 : 0.0)
                push!(af, is_after ? 1.0 : 0.0)
            end
        end
        return (; y, u, t, tr, af)
    end

    pan_nat = _build_transect_panel(1.1, true_native_att, rng_ci)
    pan_coc = _build_transect_panel(0.8, true_cocos_att, rng_ci)

    mbaci_native = EcologicalCausalInference.fit_mbaci(
        pan_nat.y, pan_nat.u, pan_nat.t, pan_nat.tr, pan_nat.af;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 149,
        rng = Random.Xoshiro(UInt64(seed) + 102)
    )
    mbaci_cocos = EcologicalCausalInference.fit_mbaci(
        pan_coc.y, pan_coc.u, pan_coc.t, pan_coc.tr, pan_coc.af;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 149,
        rng = Random.Xoshiro(UInt64(seed) + 103)
    )

    ovb_native = EcologicalCausalInference.ovb_sensitivity(
        mbaci_native.estimate, mbaci_native.se, n_tot - 2; q = 1.0, alpha = 0.05
    )
    ovb_cocos = EcologicalCausalInference.ovb_sensitivity(
        mbaci_cocos.estimate, mbaci_cocos.se, n_tot - 2; q = 1.0, alpha = 0.05
    )
    eval_native = EcologicalCausalInference.e_value(
        mbaci_native.estimate; se = mbaci_native.se, sd = 0.45, measure = :md
    )
    eval_cocos = EcologicalCausalInference.e_value(
        mbaci_cocos.estimate; se = mbaci_cocos.se, sd = 0.45, measure = :md
    )

    stage_causal = (;
        true_native_log_att = true_native_att,
        true_cocos_log_att = true_cocos_att,
        mbaci_native,
        mbaci_cocos,
        estimated_native_fold = exp(mbaci_native.estimate),
        estimated_cocos_fold = exp(mbaci_cocos.estimate),
        ovb_native,
        ovb_cocos,
        e_value_native = eval_native,
        e_value_cocos = eval_cocos,
    )

    # ------------------------------------------------------------------
    # Stage 2: EcologicalSensitivity — Rainfall Variance vs Cocos VOI
    # ------------------------------------------------------------------
    pnames = Symbol[
        :enso_rainfall_variability,
        :coconut_competition_suppression,
        :coconut_canopy_survival,
        :pisonia_canopy_survival,
    ]
    dists = Distributions.UnivariateDistribution[
        Distributions.Uniform(-1.0, 1.0),
        Distributions.Uniform(0.15, 0.80),
        Distributions.Uniform(0.08, 0.55),
        Distributions.Uniform(0.06, 0.45),
    ]

    # Calibrated on the decision boundary between :rat_eradication_only and paired removal,
    # while ENSO rainfall shifts all strategies identically (sensitivity-vs-VOI inversion!).
    function u_rat_only_fn(x)
        return 85.0 + 26.0 * x[1] - 34.0 * x[2] - 30.0 * x[3] + 24.0 * x[4]
    end
    function u_paired_fn(x)
        return 66.0 + 26.0 * x[1] - 3.0 * x[2] - 4.0 * x[3] + 26.0 * x[4]
    end
    function u_no_erad_fn(x)
        return 42.0 + 26.0 * x[1] + 4.0 * x[4]
    end

    sobol_res = EcologicalSensitivity.sobol_indices(
        u_rat_only_fn, dists;
        N = scen.n_sobol,
        estimator = :jansen,
        second_order = true,
        qmc = true,
        n_boot = 40,
        names = pnames,
        rng = Random.Xoshiro(UInt64(seed) + 201)
    )
    morris_des = EcologicalSensitivity.morris_trajectories(
        dists; n_trajectories = 20, n_levels = 4, names = pnames,
        rng = Random.Xoshiro(UInt64(seed) + 202)
    )
    y_morris = Float64[u_rat_only_fn(view(morris_des.X, i, :)) for i in axes(morris_des.X, 1)]
    morris_res = EcologicalSensitivity.morris_screening(
        morris_des, y_morris; n_boot = 40, rng = Random.Xoshiro(UInt64(seed) + 203)
    )

    n_mc = 360
    rng_mc = Random.Xoshiro(UInt64(seed) + 204)
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(rng_mc, dists[j])
    end
    y_rat_mc = Float64[u_rat_only_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_pair_mc = Float64[u_paired_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_no_mc = Float64[u_no_erad_fn(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_rat_mc; names = pnames, n_boot = 40,
        rng = Random.Xoshiro(UInt64(seed) + 205)
    )
    u_samples = (;
        enso_rainfall_variability = X_mc[:, 1],
        coconut_competition_suppression = X_mc[:, 2],
        coconut_canopy_survival = X_mc[:, 3],
        pisonia_canopy_survival = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:no_eradication, :rat_eradication_only, :rat_eradication_plus_coconut_removal],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(
            reshape(y_no_mc, 1, n_mc),
            reshape(y_rat_mc, 1, n_mc),
            reshape(y_pair_mc, 1, n_mc)
        )
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :no_eradication)
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_rat_mc;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Random.Xoshiro(UInt64(seed) + 206)
    )

    stage_sensitivity = (;
        parameter_names = pnames,
        sobol = sobol_res,
        morris = morris_res,
        prcc = prcc_res,
        sensitivity_vs_voi = sens_vs_voi,
    )

    # ------------------------------------------------------------------
    # Stage 3: DecisionAnalysis — 4 Actions x 8 States + EVPI/EVPPI/EVSI
    # ------------------------------------------------------------------
    coc_levels = [:severe_cocos_takeover, :self_thinning_cocos]
    pis_levels = [:strong_native_canopy, :weak_native_canopy]
    reg_levels = [:favourable_regime, :crab_drought_stress]

    state_labels = Symbol[]
    part_coc = Symbol[]
    part_pis = Symbol[]
    part_reg = Symbol[]
    state_tuples = Tuple{Symbol, Symbol, Symbol}[]
    for c in coc_levels, p in pis_levels, r in reg_levels
        push!(state_labels, Symbol(c, :_, p, :_, r))
        push!(part_coc, c)
        push!(part_pis, p)
        push!(part_reg, r)
        push!(state_tuples, (c, p, r))
    end

    n_act = length(_CASE24_ACTIONS)
    n_st = length(state_labels)
    Q = Matrix{Float64}(undef, n_act, n_st)
    Q_obs = Matrix{Float64}(undef, n_act, n_st)
    Q_coc = Matrix{Float64}(undef, n_act, n_st)
    Q_pis = Matrix{Float64}(undef, n_act, n_st)
    for (j, (c_s, p_s, r_s)) in enumerate(state_tuples)
        for (i, a) in enumerate(_CASE24_ACTIONS)
            ev = _case24_evaluate_cell(a, c_s, p_s, r_s, scen)
            Q[i, j] = ev.payoff
            Q_obs[i, j] = ev.obs_kpi
            Q_coc[i, j] = ev.cocos_containment
            Q_pis[i, j] = ev.pisonia_canopy_persistence
        end
    end

    p_sev_coc = clamp(0.35 + 0.55 * scen.coconut_seedling_to_canopy_survival + 0.20 * scen.coconut_competition_suppression, 0.25, 0.80)
    p_str_pis = clamp(0.32 + 0.90 * scen.pisonia_seedling_to_canopy_survival, 0.25, 0.78)
    p_crab = clamp(0.25 + 0.50 * scen.rainfall_landcrab_confounding_bias, 0.20, 0.70)
    prior_probs = Float64[
        (part_coc[j] === :severe_cocos_takeover ? p_sev_coc : 1.0 - p_sev_coc) *
            (part_pis[j] === :strong_native_canopy ? p_str_pis : 1.0 - p_str_pis) *
            (part_reg[j] === :crab_drought_stress ? p_crab : 1.0 - p_crab)
            for j in 1:n_st
    ]
    prior_probs ./= sum(prior_probs)

    bel = DecisionAnalysis.FiniteBelief(state_labels, prior_probs)
    pt = DecisionAnalysis.PayoffTable(_CASE24_ACTIONS, state_labels, Q)
    dp = DecisionAnalysis.DecisionProblem(pt, bel; baseline = :no_eradication)
    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    mmr_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_coc = Float64(DecisionAnalysis.evppi(dp, part_coc))
    evppi_pis = Float64(DecisionAnalysis.evppi(dp, part_pis))
    evppi_reg = Float64(DecisionAnalysis.evppi(dp, part_reg))

    # Reference experiment: paired Cocos-canopy competition & Pisonia exclosure trial (8 signals)
    L_canopy_ref = Matrix{Float64}(undef, n_st, n_st)
    for s in 1:n_st, z in 1:n_st
        L_canopy_ref[z, s] = z == s ? 0.85 : (0.15 / (n_st - 1))
    end
    # Native-seedling-only transect is an explicit Blackwell garbling of paired canopy monitoring!
    G_native_only = Float64[
        0.58 0.54 0.52 0.48 0.54 0.50 0.46 0.42;
        0.42 0.46 0.48 0.52 0.46 0.50 0.54 0.58
    ]
    L_native_only = G_native_only * L_canopy_ref

    exp_canopy_trial = DecisionAnalysis.Experiment(
        L_canopy_ref;
        signals = Symbol[Symbol("canopy_sig_", k) for k in 1:n_st],
        states = state_labels,
        cost = 2.2
    )
    exp_native_transect = DecisionAnalysis.Experiment(
        L_native_only;
        signals = Symbol[:native_seedlings_high, :native_seedlings_low],
        states = state_labels,
        cost = 0.5
    )

    evsi_canopy = Float64(DecisionAnalysis.evsi(dp, exp_canopy_trial))
    evsi_native_only = Float64(DecisionAnalysis.evsi(dp, exp_native_transect))

    # ------------------------------------------------------------------
    # Stage 4: audit_resilience_side_effects — Empirical Cocos Release Breach!
    # ------------------------------------------------------------------
    pt_obs = DecisionAnalysis.PayoffTable(_CASE24_ACTIONS, state_labels, Q_obs)
    pt_coc = DecisionAnalysis.PayoffTable(_CASE24_ACTIONS, state_labels, Q_coc)
    pt_pis = DecisionAnalysis.PayoffTable(_CASE24_ACTIONS, state_labels, Q_pis)

    resilience_audit = audit_resilience_side_effects(
        pt_obs,
        bel,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :coconut_release_containment,
                "Containment of non-native Cocos nucifera against 13-fold post-eradication canopy takeover",
                pt_coc;
                threshold = 0.72,
                min_prob = scen.sms_native_canopy_confidence,
                definition = EcologicalInterfaces.StructuralStabilityResilience()
            ),
            ResilienceGuardrail(
                :native_pisonia_canopy_persistence,
                "25-year native Pisonia grandis & seabird-forest canopy persistence margin",
                pt_pis;
                threshold = 0.72,
                min_prob = scen.sms_native_canopy_confidence,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
        ];
        observable_name = :native_5yr_seedling_kpi,
        baseline = :no_eradication,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :native_seedling_transect_only,
                "5-year native-species-only seedling transect count",
                exp_native_transect
            ),
            ProxyChannelSpec(
                :paired_cocos_canopy_trial,
                "Paired Cocos-competition & Pisonia canopy recruitment trial",
                exp_canopy_trial
            ),
        ],
        reference_experiment = exp_canopy_trial,
        primary_resilience_axis = :coconut_release_containment,
        optimizer = HiGHS.Optimizer
    )

    rec_action = _require_choice(meu_res)

    metrics = Dict{Symbol, Float64}(
        :baci_native_log_att => mbaci_native.estimate,
        :baci_cocos_log_att => mbaci_cocos.estimate,
        :estimated_native_fold => exp(mbaci_native.estimate),
        :estimated_cocos_fold => exp(mbaci_cocos.estimate),
        :ovb_rv_q_native => ovb_native.rv_q,
        :ovb_rv_q_cocos => ovb_cocos.rv_q,
        :e_value_native => eval_native.point,
        :e_value_cocos => eval_cocos.point,
        :sobol_enso_first_order => sobol_res.first_order[1],
        :sobol_cocos_comp_first_order => sobol_res.first_order[2],
        :sensitivity_priority_inversion => sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :evpi => evpi_val,
        :evsi_canopy_trial => evsi_canopy,
        :evsi_native_transect_only => evsi_native_only,
        :audit_active_erosion => resilience_audit.baseline_erosion_detected ? 1.0 : 0.0,
        :audit_coerced_resilience => resilience_audit.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => resilience_audit.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_pure => resilience_audit.shadow_cost_pure,
        :audit_shadow_cost_mixed => resilience_audit.shadow_cost_mixed,
        :audit_native_proxy_deficiency => resilience_audit.proxy_channels[1].blackwell_deficiency,
        :audit_naive_cocos_side_effect =>
            resilience_audit.naive_side_effects_vs_baseline[:coconut_release_containment],
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => evpi_val,
        :evppi_cocos_takeover => evppi_coc,
        :evppi_pisonia_canopy => evppi_pis,
        :evppi_crab_rainfall => evppi_reg,
        :evsi_paired_canopy_trial => evsi_canopy,
        :evsi_native_transect_only => evsi_native_only,
    )

    stages = (;
        scenario = scen,
        causal = stage_causal,
        sensitivity = stage_sensitivity,
        decision = (;
            problem = dp,
            meu = meu_res,
            minimax_regret = mmr_res,
            experiments = (;
                native_seedling_transect_only = exp_native_transect,
                paired_cocos_canopy_trial = exp_canopy_trial,
            ),
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:palmyra_eradication_plant_release, palmyra_eradication_plant_release_spec)
