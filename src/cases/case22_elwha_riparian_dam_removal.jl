# Case Study 22: Elwha River Two-Dam Removal & Riparian Vegetation Recovery
#
# Published empirical case study anchored in Brown et al. (2022, Ecological Applications,
# 10.1002/eap.2591; USGS 2005–2017 Elwha River vegetation & environmental survey).
#
# Integrates LandscapeConnectivity (dendritic river connectivity before/after two-dam
# removal), EcologicalCausalInference (reach-specific BACI contrasts + Cinelli–Hazlett OVB
# & E-value confounding sensitivity), EcologicalMetaAnalysis (REML + HKSJ + multilevel CR2
# across reaches and landforms showing why a single river-wide pooled coefficient hides the
# floodplain vs. lowest-reach opposite-sign response), EcologicalSensitivity (Sobol, Morris,
# PRCC, and sensitivity-vs-VOI priority inversion), DecisionAnalysis (MEU, Minimax Regret,
# EVPI, EVPPI, EVSI across four riparian restoration strategies), and
# audit_resilience_side_effects.

const _CASE22_KEY_CITATIONS = String[
    "Brown2022", "Atkinson2022", "SauraPascualHortal2007",
    "Underwood1994", "Christie2019", "CinelliHazlett2020", "VanderWeeleDing2017",
    "Hedges1999", "NakagawaSantos2012", "IntHout2016", "PustejovskyTipton2018",
    "Saltelli2010", "Campolongo2007", "StrongOakleyBrennan2014",
    "Runge2011", "Canessa2015", "Bishop1978", "HollingMeffe1996", "Rist2014",
]

const _CASE22_ACTIONS = Symbol[
    :no_active_riparian_action,
    :uniform_riverwide_seeding,
    :reach_targeted_floodplain_seeding,
    :adaptive_sediment_monitored_restoration,
]

"""
    elwha_riparian_dam_removal_spec() -> CaseStudySpec

Return the complete `:published` literature-backed [`CaseStudySpec`](@ref) for Case Study
22 (`22_elwha_riparian_dam_removal`): downstream riparian plant diversity recovery after
removal of the Elwha and Glines Canyon Dams on the Elwha River, Washington, USA
(`Brown2022`, USGS 2005–2017 surveys).

Pre-removal native riparian plant richness below the dams was 41% lower than upstream
reference reaches; six years after removal began, native richness between the dams rose
~31%, while the released sediment pulse mediated recovery oppositely across landforms—
increasing native richness on newly deposited floodplains while reducing richness in
heavily aggraded lowest-reach settings.

All 14 [`LiteratureParameter`](@ref) entries (7 `:empirical`, 3 `:meta_analysis`, and 4
`:knowledge_gap`) and 5 [`KnowledgeGap`](@ref) entries trace to verified primary sources
in `vignettes/references.bib`.
"""
function elwha_riparian_dam_removal_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :pre_dam_native_richness_deficit,
            "Pre-removal native riparian plant richness deficit below dams vs. upstream reference",
            0.41, 0.32, 0.50, "proportion",
            :empirical,
            ["Brown2022"],
            "Elwha River, Washington, USA (USGS pre-removal surveys 2005–2010)",
            "Native riparian species richness below Elwha and Glines Canyon Dams was 41% lower than upstream unimpounded reference reaches prior to dam removal.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :between_dam_richness_gain_6yr,
            "Relative native riparian richness increase between dams 6 years after removal began",
            0.31, 0.20, 0.42, "proportion",
            :empirical,
            ["Brown2022"],
            "Elwha River middle reach between Glines Canyon and Elwha Dams (2011–2017)",
            "Six years after dam removal commenced, native riparian plant richness in the reach between the two dams increased by approximately 31%.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :elwha_dam_rkm,
            "Location of lower Elwha Dam upstream from river mouth",
            7.9, 7.5, 8.2, "rkm",
            :empirical,
            ["Brown2022"],
            "Lower Elwha River, Olympic Peninsula, Washington, USA",
            "Elwha Dam (32 m high) blocked longitudinal propagule, water, and sediment transport at river kilometre 7.9 until removal (2011–2012).";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :glines_canyon_dam_rkm,
            "Location of upper Glines Canyon Dam upstream from river mouth",
            21.6, 21.0, 22.0, "rkm",
            :empirical,
            ["Brown2022"],
            "Middle Elwha River, Olympic National Park, Washington, USA",
            "Glines Canyon Dam (64 m high) impounded Lake Mills at river kilometre 21.6 until phased removal completed in August 2014.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :usgs_survey_span_yr,
            "USGS Elwha River vegetation and environmental survey duration",
            12.0, 10.0, 13.0, "yr",
            :empirical,
            ["Brown2022"],
            "Elwha River permanent riparian plots (2005–2017)",
            "Twelve-year pre- and post-removal monitoring across upstream reference, between-dam, and lowest-reach landforms.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :floodplain_sediment_lnrr,
            "Native richness log response ratio (lnRR) on newly deposited floodplain landforms",
            0.27, 0.14, 0.40, "lnRR",
            :empirical,
            ["Brown2022", "Hedges1999"],
            "Elwha River newly deposited floodplains (2011–2017)",
            "Restored hydrochory and fine/mixed sediment deposition stimulated native plant establishment (~+31% richness, ln(1.31) ≈ 0.27) on newly deposited floodplains.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :lowest_reach_sediment_lnrr,
            "Native richness log response ratio (lnRR) in heavily aggraded lowest-reach settings",
            -0.22, -0.38, -0.06, "lnRR",
            :empirical,
            ["Brown2022", "Hedges1999"],
            "Elwha River lowest reach below former Elwha Dam (2011–2017)",
            "Severe sediment pulse burial and bar instability reduced native riparian richness in certain lowest-reach landforms, reversing the sign of the floodplain response.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :restoration_site_heterogeneity_tau,
            "Between-stratum restoration effect heterogeneity SD (lnRR scale)",
            0.28, 0.14, 0.48, "lnRR",
            :meta_analysis,
            ["Atkinson2022", "NakagawaSantos2012", "IntHout2016", "PustejovskyTipton2018"],
            "Global terrestrial restoration meta-analysis and ecological synthesis standards",
            "High spatial and geomorphic heterogeneity causes pooled grand means to mask negative local strata, widening 95% prediction intervals across zero.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :baci_causal_accuracy_gain,
            "Fractional confounding reduction achieved by replicated BACI vs. post-only survey",
            0.65, 0.40, 0.85, "dimensionless",
            :meta_analysis,
            ["Christie2019", "Underwood1994", "CinelliHazlett2020", "VanderWeeleDing2017"],
            "Global conservation study-design meta-analysis and OVB sensitivity literature",
            "Upstream-reference BACI contrasts substantially reduce bias relative to Control-Impact or After-only monitoring, though landform-level sediment confounding persists.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :sms_riparian_guardrail_confidence,
            "Safe Minimum Standard confidence floor (1 - alpha) for native riparian resilience",
            0.75, 0.60, 0.90, "dimensionless",
            :meta_analysis,
            ["Bishop1978", "HollingMeffe1996", "Rist2014", "Runge2011", "Canessa2015"],
            "Precautionary conservation governance and resilience-guardrail framework",
            "Sets the chance-constraint probability floor preventing short-term uniform cover gains from masking lowest-reach native richness loss or non-native takeover.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :sediment_pulse_persistence_yr,
            "Duration of elevated bedload instability and fine-sediment reworking post-removal",
            8.0, 4.0, 18.0, "yr",
            :knowledge_gap,
            ["Brown2022", "Atkinson2022"],
            "Unmeasured multi-decadal geomorphic relaxation of the lower Elwha River",
            "Controls whether newly deposited bars stabilise rapidly for native colonisation or undergo repeated scour/burial that washes out uniform seeding.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :lowest_reach_burial_reversal_rate,
            "Rate at which buried lowest-reach bars recover toward upstream reference richness",
            0.35, 0.08, 0.72, "proportion decade^-1",
            :knowledge_gap,
            ["Brown2022", "Atkinson2022"],
            "Unmeasured >6-year trajectory in aggraded lowest-reach Elwha River settings",
            "Determines whether initial lowest-reach richness losses self-correct passively or require targeted post-pulse native planting.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :nonnative_colonization_risk,
            "Probability that bare sediment surfaces shift to persistent non-native dominance",
            0.32, 0.10, 0.65, "dimensionless",
            :knowledge_gap,
            ["Brown2022", "Atkinson2022"],
            "Unmeasured long-term competitive trajectory of invasive species on Elwha alluvium",
            "Freshly exposed sediment surfaces favour both native pioneer species and non-native ruderals; persistent invasion threatens long-term canopy composition.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :revegetation_seeding_survival_gain,
            "Incremental native richness and survival gain from targeted floodplain seeding",
            0.24, 0.05, 0.50, "proportion",
            :knowledge_gap,
            ["Brown2022", "Atkinson2022", "Saltelli2010", "StrongOakleyBrennan2014"],
            "Unmeasured operational efficacy of reach-targeted vs. uniform riparian seeding",
            "Active seeding accelerates native canopy closure on stable floodplains but risks high washout cost when broadcast uniformly across mobile lowest-reach bars.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_sediment_pulse_persistence,
            :sediment_pulse_persistence_yr,
            "Multi-decadal duration of sediment-pulse transport, bar reworking, and channel incision after two-dam removal remains uncertain beyond the 6-year USGS survey window.",
            "If sediment instability persists beyond 8–10 years, uniform river-wide seeding suffers severe washout losses relative to adaptive sediment-monitored restoration.",
            "Parameterised as a binary/continuous regime axis inside DecisionAnalysis EVPI/EVPPI and EcologicalSensitivity Sobol/VOI decomposition.",
            "Repeated LiDAR bathymetry and monumented cross-section elevation monitoring paired with permanent riparian richness plots through years 7–20 post-removal.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.2
        ),
        KnowledgeGap(
            :gap_lowest_reach_reversal,
            :lowest_reach_burial_reversal_rate,
            "Whether negative native-richness responses in heavily aggraded lowest-reach settings reverse spontaneously or persist as a degraded bar state is unmeasured.",
            "Persistent lowest-reach deficits require reach-specific follow-up planting once bedload flux declines, rather than assuming between-dam gains generalise downstream.",
            "Explicitly separated from between-dam floodplains in EcologicalCausalInference BACI and EcologicalMetaAnalysis subgroup REML models.",
            "Landform-stratified BACI resurveys contrasting stable middle-reach floodplains against aggraded lowest-reach bars with sediment-depth covariates.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.8
        ),
        KnowledgeGap(
            :gap_nonnative_colonization,
            :nonnative_colonization_risk,
            "Long-term persistence versus shade-out of non-native plant species colonising newly deposited Elwha River alluvium remains unquantified.",
            "High non-native persistence breaches native-dominance resilience guardrails under passive or poorly timed restoration, favouring monitored adaptive control.",
            "Tracked as a state axis in DecisionAnalysis and as the :native_vs_nonnative_dominance guardrail in audit_resilience_side_effects.",
            "Paired native/non-native cover and recruitment monitoring along elevation and sediment-texture transects with selective weeding trials.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.6
        ),
        KnowledgeGap(
            :gap_seeding_survival_gain,
            :revegetation_seeding_survival_gain,
            "Net survival and diversity gain of active native seeding over natural hydrochory across contrasting geomorphic surfaces is not experimentally resolved.",
            "Determines whether active planting cost is justified on stabilised floodplains or outperformed by passive dispersal plus targeted invasive control.",
            "Evaluated across EcologicalSensitivity PRCC/Sobol and DecisionAnalysis EVPPI/EVSI contrasting uniform vs. reach-targeted and adaptive seeding.",
            "Replicated split-plot native seeding versus natural-hydrochory exclosures stratified across floodplain, terrace, and lowest-reach bar landforms.",
            :medium;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.5
        ),
        KnowledgeGap(
            :gap_landform_aggregation_masking,
            :structural,
            "Pooling riparian vegetation plots into a single river-wide average obscures opposite-sign responses driven by sediment-pulse mediation across floodplains versus lowest-reach settings.",
            "Managers relying on a single pooled river-wide recovery metric or coarse aerial cover proxy misallocate seeding effort and overlook lowest-reach richness erosion.",
            "Demonstrated via EcologicalMetaAnalysis REML+HKSJ prediction intervals and multilevel CR2 variance alongside Blackwell-deficiency auditing of aerial cover vs. landform BACI.",
            "Hierarchical landform-by-reach monitoring designs reporting reach-specific BACI contrasts and sediment-depth interaction terms rather than river-wide aggregates.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.0
        ),
    ]

    return CaseStudySpec(
        :elwha_riparian_dam_removal,
        "22_elwha_riparian_dam_removal",
        "Elwha River Two-Dam Removal & Riparian Vegetation Recovery",
        "Riparian plant communities across upstream reference, between-dam floodplain, and lowest-reach aggrading landforms following removal of Elwha and Glines Canyon Dams on the Elwha River.",
        "Elwha River watershed, Olympic Peninsula, Washington, USA (rkm 0–45).",
        String["Published Empirical Benchmark — Large-scale dendritic river reconnection, sediment-mediated heterogeneous recovery, and landform-targeted adaptive restoration (Brown2022)"],
        Symbol[
            :LandscapeConnectivity,
            :EcologicalCausalInference,
            :EcologicalMetaAnalysis,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :EcologicalInterfaces,
            :HiGHS,
        ],
        Symbol[:CategoricalEcology],
        params,
        gaps,
        copy(_CASE22_KEY_CITATIONS),
        "Evaluates the landmark Elwha River two-dam removal (Brown2022; USGS 2005–2017 surveys) by coupling dendritic river connectivity restoration (LandscapeConnectivity), reach-specific BACI and OVB confounding sensitivity (EcologicalCausalInference), multilevel REML+HKSJ meta-analysis showing how a single river-wide pooled mean hides opposite-sign floodplain (+31% richness) vs. lowest-reach sediment-burial responses (EcologicalMetaAnalysis), sensitivity-vs-VOI priority inversion (EcologicalSensitivity), decision analysis with EVPI/EVPPI/EVSI (DecisionAnalysis), and resilience side-effect auditing.",
        :published
    )
end

"""
    elwha_riparian_dam_removal_scenario(; kwargs...) -> NamedTuple

Construct a validated parameter configuration for Case Study 22
(`:elwha_riparian_dam_removal`), initialised from [`elwha_riparian_dam_removal_spec`](@ref)
and supporting keyword overrides for counterfactual stress tests on sediment-pulse
persistence, lowest-reach reversal, non-native colonisation risk, and seeding gain.
"""
function elwha_riparian_dam_removal_scenario(;
        sediment_pulse_persistence_yr::Union{Nothing, Real} = nothing,
        lowest_reach_burial_reversal_rate::Union{Nothing, Real} = nothing,
        nonnative_colonization_risk::Union{Nothing, Real} = nothing,
        revegetation_seeding_survival_gain::Union{Nothing, Real} = nothing,
        n_sobol::Integer = 256
    )
    spec = elwha_riparian_dam_removal_spec()
    sed_yr = sediment_pulse_persistence_yr === nothing ?
        parameter_value(spec, :sediment_pulse_persistence_yr) :
        Float64(sediment_pulse_persistence_yr)
    rev_rate = lowest_reach_burial_reversal_rate === nothing ?
        parameter_value(spec, :lowest_reach_burial_reversal_rate) :
        Float64(lowest_reach_burial_reversal_rate)
    inv_risk = nonnative_colonization_risk === nothing ?
        parameter_value(spec, :nonnative_colonization_risk) :
        Float64(nonnative_colonization_risk)
    seed_gain = revegetation_seeding_survival_gain === nothing ?
        parameter_value(spec, :revegetation_seeding_survival_gain) :
        Float64(revegetation_seeding_survival_gain)

    (1.0 <= sed_yr <= 30.0) ||
        throw(ArgumentError("sediment_pulse_persistence_yr must lie in [1, 30], got $sed_yr"))
    (0.0 <= rev_rate <= 1.0) ||
        throw(ArgumentError("lowest_reach_burial_reversal_rate must lie in [0, 1], got $rev_rate"))
    (0.0 <= inv_risk <= 1.0) ||
        throw(ArgumentError("nonnative_colonization_risk must lie in [0, 1], got $inv_risk"))
    (0.0 <= seed_gain <= 1.0) ||
        throw(ArgumentError("revegetation_seeding_survival_gain must lie in [0, 1], got $seed_gain"))

    return (;
        spec,
        pre_dam_native_richness_deficit = parameter_value(spec, :pre_dam_native_richness_deficit),
        between_dam_richness_gain_6yr = parameter_value(spec, :between_dam_richness_gain_6yr),
        elwha_dam_rkm = parameter_value(spec, :elwha_dam_rkm),
        glines_canyon_dam_rkm = parameter_value(spec, :glines_canyon_dam_rkm),
        floodplain_sediment_lnrr = parameter_value(spec, :floodplain_sediment_lnrr),
        lowest_reach_sediment_lnrr = parameter_value(spec, :lowest_reach_sediment_lnrr),
        sms_riparian_guardrail_confidence = parameter_value(spec, :sms_riparian_guardrail_confidence),
        sediment_pulse_persistence_yr = sed_yr,
        lowest_reach_burial_reversal_rate = rev_rate,
        nonnative_colonization_risk = inv_risk,
        revegetation_seeding_survival_gain = seed_gain,
        n_sobol = Int(n_sobol),
    )
end

# Build 8-reach Elwha River dendritic network (lengths in km; total = 54.0 km):
#   Reaches 1..3: Upper Olympic National Park reference basin (above Glines Canyon Dam, rkm 21.6)
#   Reaches 4..6: Middle basin between Glines Canyon Dam and Elwha Dam (rkm 7.9–21.6)
#   Reaches 7..8: Lower Elwha reach & estuary/delta (below Elwha Dam, rkm 0–7.9)
#   Edge (3, 4) = Glines Canyon Dam; Edge (6, 7) = Elwha Dam
function _case22_build_elwha_river(
        glines_pass_up::Float64, glines_pass_down::Float64,
        elwha_pass_up::Float64, elwha_pass_down::Float64
    )
    reach_names = Symbol[
        :upper_west_trib, :upper_east_trib, :upper_ref_mainstem,
        :middle_floodplain_mainstem, :indian_creek_trib, :middle_canyon_reach,
        :lowest_reach_bars, :elwha_delta_outlet,
    ]
    lengths = Float64[10.5, 9.5, 11.0, 6.8, 5.2, 3.1, 4.9, 3.0]
    edges = Tuple{Int, Int}[
        (1, 3), (2, 3),
        (3, 4), # Glines Canyon Dam (rkm 21.6)
        (4, 6), (5, 6),
        (6, 7), # Elwha Dam (rkm 7.9)
        (7, 8),
    ]
    barrier_names = Symbol[
        :upper_west_conf, :upper_east_conf,
        :glines_canyon_dam,
        :middle_conf, :indian_creek_conf,
        :elwha_dam,
        :delta_conf,
    ]
    pup = Float64[0.98, 0.98, glines_pass_up, 0.98, 0.95, elwha_pass_up, 0.99]
    pdown = Float64[0.99, 0.99, glines_pass_down, 0.99, 0.98, elwha_pass_down, 0.99]
    # Decommissioning costs (USD millions, indicative) for barrier-removal priority analysis
    costs = Float64[1.0, 1.0, 65.0, 1.0, 2.0, 45.0, 1.0]
    return LandscapeConnectivity.RiverNetwork(
        lengths, edges;
        reach_names = reach_names,
        outlet = :elwha_delta_outlet,
        passability_up = pup,
        passability_down = pdown,
        barrier_names = barrier_names,
        barrier_costs = costs
    )
end

function _case22_evaluate_cell(
        action::Symbol, sediment_state::Symbol, invasion_state::Symbol,
        seeding_state::Symbol, scen
    )
    prolonged = sediment_state === :prolonged_aggradation
    high_inv = invasion_state === :high_invasion
    high_seed = seeding_state === :high_establishment

    # Native richness recovery score (between-dam floodplains + lowest-reach bars)
    # and latent resilience indices in [0, 1]:
    #   lowest_reach_richness_idx: native richness retention in aggraded lowest-reach settings
    #   native_dominance_idx: resistance to non-native species dominance on exposed alluvium
    #   short_term_cover_kpi: 3-year total green-up / stem cover KPI (blind to burial washout & invasion!)
    cost = 0.0
    if action === :no_active_riparian_action
        cost = 2.0
        between_gain = 34.0 + (prolonged ? -4.0 : 8.0)
        lowest_idx = clamp(
            0.58 + 0.18 * scen.lowest_reach_burial_reversal_rate -
                (prolonged ? 0.20 : -0.08) - (high_inv ? 0.12 : 0.0),
            0.15, 0.95
        )
        nat_dom_idx = clamp(
            0.78 - (high_inv ? 0.26 : 0.03) - (prolonged ? 0.06 : 0.0),
            0.20, 0.95
        )
        obs_kpi = 54.0 + (prolonged ? -4.0 : 4.0) - cost
    elseif action === :uniform_riverwide_seeding
        cost = 18.0
        # Blanket seeding gives rapid 3-yr total vegetation cover KPI, but suffers heavy washout
        # under prolonged aggradation and fails to control non-natives in disturbed lowest reaches!
        between_gain = 38.0 + (high_seed ? 10.0 : 0.0) - (prolonged ? 14.0 : 0.0)
        lowest_idx = clamp(
            0.54 + (high_seed ? 0.06 : -0.04) - (prolonged ? 0.24 : 0.04) -
                (high_inv ? 0.12 : 0.02),
            0.15, 0.95
        )
        nat_dom_idx = clamp(
            0.66 - (high_inv ? 0.26 : 0.06) - (prolonged ? 0.10 : 0.02),
            0.20, 0.95
        )
        # Short-term green-up KPI rewards dense river-wide stem counts before washout/invasion!
        obs_kpi = 86.0 + (high_seed ? 6.0 : 2.0) - (prolonged ? 4.0 : 0.0) - 0.35 * cost
    elseif action === :reach_targeted_floodplain_seeding
        cost = 11.5
        between_gain = 46.0 + (high_seed ? 14.0 : 2.0) - (prolonged ? 7.0 : -3.0)
        lowest_idx = clamp(
            0.70 + 0.12 * scen.lowest_reach_burial_reversal_rate -
                (prolonged ? 0.16 : -0.05) - (high_inv ? 0.12 : 0.0),
            0.25, 0.96
        )
        nat_dom_idx = clamp(
            0.82 - (high_inv ? 0.18 : 0.02) - (prolonged ? 0.05 : 0.0),
            0.30, 0.96
        )
        obs_kpi = 73.0 + (high_seed ? 6.0 : 2.0) - 0.35 * cost
    else # :adaptive_sediment_monitored_restoration
        cost = 21.5
        # Defers lowest-reach planting until bedload stabilises + pairs targeted floodplain seeding
        # with invasive control on freshly deposited alluvium (higher monitoring/staging overhead,
        # paying off strongly under prolonged aggradation or high invasion!).
        between_gain = 47.0 + (high_seed ? 11.0 : 5.0) - (prolonged ? 1.0 : 0.0)
        lowest_idx = clamp(
            0.81 + 0.10 * scen.lowest_reach_burial_reversal_rate -
                (prolonged ? 0.05 : 0.0) - (high_inv ? 0.04 : 0.0),
            0.40, 0.98
        )
        nat_dom_idx = clamp(
            0.89 - (high_inv ? 0.06 : 0.02) - (prolonged ? 0.02 : 0.0),
            0.45, 0.98
        )
        obs_kpi = 75.5 + (high_seed ? 5.0 : 2.0) - 0.35 * cost
    end

    # Comprehensive ecological utility combining native richness recovery across reaches,
    # native dominance, and management cost
    payoff = between_gain + 36.0 * lowest_idx + 28.0 * nat_dom_idx - cost
    return (;
        action,
        payoff,
        obs_kpi,
        lowest_reach_richness_idx = lowest_idx,
        native_dominance_idx = nat_dom_idx,
    )
end

"""
    run_elwha_riparian_dam_removal(; seed = 2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 22 (`:elwha_riparian_dam_removal`) empirical workflow
anchored in `Brown2022` (Elwha River two-dam removal, USGS 2005–2017 surveys):

1. **`LandscapeConnectivity`**: 8-reach Elwha River dendritic network comparing pre-removal
   (both Elwha & Glines Canyon Dams intact), staged single-dam removal, and full two-dam
   removal via `dendritic_connectivity_index` (`:diadromous` and `:potamodromous`),
   `barrier_removal_priority`, and `remove_barriers`.
2. **`EcologicalCausalInference`**: Reach-and-landform BACI contrasts (`fit_mbaci`)
   capturing the 41% pre-dam deficit, ~31% between-dam floodplain recovery, and negative
   lowest-reach sediment-burial dip, plus Cinelli–Hazlett `ovb_sensitivity` and
   VanderWeele–Ding `e_value`.
3. **`EcologicalMetaAnalysis`**: 10-stratum `escalc(:lnRR)` REML + HKSJ meta-analysis,
   `prediction_interval`, multilevel REML + CR2 robust variance (`fit_multilevel_meta`,
   `robust_variance_cr2`), and subgroup floodplain vs. lowest-reach fits showing why one
   river-wide pooled coefficient hides the opposite-sign landform response.
4. **`EcologicalSensitivity`**: QMC Sobol (`sobol_indices`), Campolongo–Morris screening
   (`morris_trajectories`, `morris_screening`), `prcc`, and `compare_sensitivity_vs_voi`
   revealing sensitivity-vs-VOI priority inversion between flood variance and sediment-pulse
   mediation.
5. **`DecisionAnalysis` & `audit_resilience_side_effects`**: Evaluates
   `:no_active_riparian_action`, `:uniform_riverwide_seeding`,
   `:reach_targeted_floodplain_seeding`, and `:adaptive_sediment_monitored_restoration`
   with `evpi`, `evppi`, `evsi`, and resilience guardrail auditing against lowest-reach
   native richness loss and non-native colonisation.
"""
function run_elwha_riparian_dam_removal(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    scen = elwha_riparian_dam_removal_scenario(; kwargs...)
    spec = scen.spec
    rng = Random.Xoshiro(UInt64(seed))

    # ------------------------------------------------------------------
    # Stage 1: LandscapeConnectivity — Elwha River two-dam removal DCI
    # ------------------------------------------------------------------
    river_dammed = _case22_build_elwha_river(0.0, 0.12, 0.0, 0.15)
    river_elwha_removed = _case22_build_elwha_river(0.0, 0.12, 0.99, 0.99)
    barrier_prio = LandscapeConnectivity.barrier_removal_priority(
        river_dammed; mode = :diadromous, budget = 115.0, method = :exact
    )
    river_free = LandscapeConnectivity.remove_barriers(
        river_dammed,
        [:elwha_dam, :glines_canyon_dam];
        passability_up = 0.99,
        passability_down = 0.99
    )

    dci_d_pre = LandscapeConnectivity.dendritic_connectivity_index(
        river_dammed; mode = :diadromous
    )
    dci_p_pre = LandscapeConnectivity.dendritic_connectivity_index(
        river_dammed; mode = :potamodromous
    )
    dci_d_mid = LandscapeConnectivity.dendritic_connectivity_index(
        river_elwha_removed; mode = :diadromous
    )
    dci_d_post = LandscapeConnectivity.dendritic_connectivity_index(
        river_free; mode = :diadromous
    )
    dci_p_post = LandscapeConnectivity.dendritic_connectivity_index(
        river_free; mode = :potamodromous
    )

    stage_connectivity = (;
        river_dammed,
        river_elwha_removed,
        river_free,
        barrier_priority = barrier_prio,
        dci_diadromous_pre = dci_d_pre,
        dci_potamodromous_pre = dci_p_pre,
        dci_diadromous_single_removed = dci_d_mid,
        dci_diadromous_post = dci_d_post,
        dci_potamodromous_post = dci_p_post,
        dci_diadromous_gain = dci_d_post - dci_d_pre,
    )

    # ------------------------------------------------------------------
    # Stage 2: EcologicalCausalInference — Reach-specific BACI & OVB
    # ------------------------------------------------------------------
    # Replicated USGS plot-level log native species richness (2005–2017; 3 pre, 4 post periods):
    #   Upstream reference baseline richness ~ 22 species -> log(22) ≈ 3.091
    #   Below-dam pre-removal richness = 41% lower -> 22 * 0.59 ≈ 13.0 -> log(13) ≈ 2.565
    #   Between-dam floodplains post-removal: +31% gain -> lnRR ≈ +0.270
    #   Lowest-reach aggraded bars post-removal: burial reduction -> lnRR ≈ -0.220
    n_ref = 8
    n_mid = 8
    n_low = 8
    n_periods = 7 # t = 1..3 pre-removal, t = 4..7 post-removal (through yr 6)
    time_trend = Float64[0.0, 0.02, -0.01, 0.03, 0.04, 0.02, 0.05]

    base_ref_log = log(22.0)
    pre_deficit_log = log(1.0 - scen.pre_dam_native_richness_deficit) # ≈ -0.528
    true_mid_att = log(1.0 + scen.between_dam_richness_gain_6yr)      # ≈ +0.270
    true_low_att = scen.lowest_reach_sediment_lnrr                    # ≈ -0.220

    function _build_baci_panel(n_ctrl::Int, n_trt::Int, trt_att::Float64, r::AbstractRNG)
        y = Float64[]
        u = Int[]
        t = Int[]
        tr = Float64[]
        af = Float64[]
        n_tot = n_ctrl + n_trt
        unit_fe = 0.09 .* randn(r, n_tot)
        for s in 1:n_tot
            is_trt = s > n_ctrl
            for k in 1:n_periods
                is_after = k >= 4
                mu = base_ref_log + unit_fe[s] + time_trend[k] +
                    (is_trt ? pre_deficit_log : 0.0) +
                    ((is_trt && is_after) ? trt_att : 0.0)
                push!(y, mu + 0.08 * randn(r))
                push!(u, s)
                push!(t, k)
                push!(tr, is_trt ? 1.0 : 0.0)
                push!(af, is_after ? 1.0 : 0.0)
            end
        end
        return (; y, u, t, tr, af)
    end

    rng_causal = Random.Xoshiro(UInt64(seed) + 101)
    panel_mid = _build_baci_panel(n_ref, n_mid, true_mid_att, rng_causal)
    panel_low = _build_baci_panel(n_ref, n_low, true_low_att, rng_causal)

    mbaci_between_dam = EcologicalCausalInference.fit_mbaci(
        panel_mid.y, panel_mid.u, panel_mid.t, panel_mid.tr, panel_mid.af;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 149,
        rng = Random.Xoshiro(UInt64(seed) + 102)
    )
    mbaci_lowest_reach = EcologicalCausalInference.fit_mbaci(
        panel_low.y, panel_low.u, panel_low.t, panel_low.tr, panel_low.af;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 149,
        rng = Random.Xoshiro(UInt64(seed) + 103)
    )

    # Pooled downstream BACI (combining middle-reach floodplains & lowest-reach bars)
    y_pool = vcat(panel_mid.y, panel_low.y[(n_ref * n_periods + 1):end])
    u_pool = vcat(panel_mid.u, panel_low.u[(n_ref * n_periods + 1):end] .+ n_mid)
    t_pool = vcat(panel_mid.t, panel_low.t[(n_ref * n_periods + 1):end])
    tr_pool = vcat(panel_mid.tr, panel_low.tr[(n_ref * n_periods + 1):end])
    af_pool = vcat(panel_mid.af, panel_low.af[(n_ref * n_periods + 1):end])
    mbaci_pooled = EcologicalCausalInference.fit_mbaci(
        y_pool, u_pool, t_pool, tr_pool, af_pool;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 149,
        rng = Random.Xoshiro(UInt64(seed) + 104)
    )

    ovb_between = EcologicalCausalInference.ovb_sensitivity(
        mbaci_between_dam.estimate, mbaci_between_dam.se, n_ref + n_mid - 2;
        q = 1.0, alpha = 0.05
    )
    eval_between = EcologicalCausalInference.e_value(
        mbaci_between_dam.estimate; se = mbaci_between_dam.se, sd = 0.16, measure = :md
    )

    stage_causal = (;
        true_between_dam_att = true_mid_att,
        true_lowest_reach_att = true_low_att,
        mbaci_between_dam,
        mbaci_lowest_reach,
        mbaci_pooled,
        ovb_between_dam = ovb_between,
        e_value_between_dam = eval_between,
    )

    # ------------------------------------------------------------------
    # Stage 3: EcologicalMetaAnalysis — Reach x Landform Partial Pooling
    # ------------------------------------------------------------------
    # 10 reach x landform strata anchored to Brown2022:
    #   Floodplains (between dams & mid bars): positive richness recovery (+26% to +38%)
    #   Terraces (elevated above sediment pulse): modest change (+5% to +12%)
    #   Lowest-reach sediment-buried bars: negative richness response (-16% to -28%)
    strata_labels = String[
        "Mid_Floodplain_Upper", "Mid_Floodplain_Central", "Mid_Floodplain_Lower",
        "Mid_SideChannel_Bar", "Mid_Terrace_Upper", "Mid_Terrace_Lower",
        "Low_Floodplain_Margin", "Low_Aggraded_Bar_Upper",
        "Low_Aggraded_Bar_Mid", "Low_Delta_Buried_Bar",
    ]
    landform_clusters = String[
        "floodplain", "floodplain", "floodplain", "floodplain",
        "terrace", "terrace",
        "lowest_reach_burial", "lowest_reach_burial",
        "lowest_reach_burial", "lowest_reach_burial",
    ]
    # Mean native species richness post-removal (m1) vs pre-removal (m2) per plot
    m1_meta = Float64[17.8, 17.1, 16.6, 16.9, 14.4, 13.8, 12.2, 10.6, 9.9, 9.5]
    sd1_meta = Float64[2.6, 2.5, 2.4, 2.6, 2.2, 2.1, 2.3, 2.2, 2.1, 2.0]
    n1_meta = Int[16, 18, 16, 14, 15, 14, 14, 16, 16, 14]
    m2_meta = Float64[13.0, 13.0, 12.8, 13.2, 13.0, 12.9, 13.1, 13.0, 12.9, 13.1]
    sd2_meta = Float64[2.1, 2.2, 2.0, 2.1, 2.0, 2.0, 2.1, 2.0, 2.1, 2.0]
    n2_meta = Int[16, 18, 16, 14, 15, 14, 14, 16, 16, 14]

    es_all = EcologicalMetaAnalysis.escalc(
        :lnRR; m1 = m1_meta, sd1 = sd1_meta, n1 = n1_meta,
        m2 = m2_meta, sd2 = sd2_meta, n2 = n2_meta, study_labels = strata_labels
    )
    meta_riverwide = EcologicalMetaAnalysis.fit_meta_analysis(
        es_all; method = :REML, hksj = true, level = 0.95
    )
    pi_riverwide = EcologicalMetaAnalysis.prediction_interval(
        meta_riverwide; level = 0.95, method = :hts
    )
    ml_landform = EcologicalMetaAnalysis.fit_multilevel_meta(
        es_all.yi, es_all.vi, landform_clusters;
        method = :REML, level = 0.95, study_labels = strata_labels
    )
    cr2_landform = EcologicalMetaAnalysis.robust_variance_cr2(
        ml_landform, landform_clusters; level = 0.95
    )

    # Subgroup fits proving opposite-sign mediation hidden by river-wide pooling!
    fp_idx = 1:4
    lr_idx = 7:10
    es_fp = EcologicalMetaAnalysis.escalc(
        :lnRR; m1 = m1_meta[fp_idx], sd1 = sd1_meta[fp_idx], n1 = n1_meta[fp_idx],
        m2 = m2_meta[fp_idx], sd2 = sd2_meta[fp_idx], n2 = n2_meta[fp_idx],
        study_labels = strata_labels[fp_idx]
    )
    es_lr = EcologicalMetaAnalysis.escalc(
        :lnRR; m1 = m1_meta[lr_idx], sd1 = sd1_meta[lr_idx], n1 = n1_meta[lr_idx],
        m2 = m2_meta[lr_idx], sd2 = sd2_meta[lr_idx], n2 = n2_meta[lr_idx],
        study_labels = strata_labels[lr_idx]
    )
    meta_floodplain = EcologicalMetaAnalysis.fit_meta_analysis(
        es_fp; method = :REML, hksj = true, level = 0.95
    )
    meta_lowest_reach = EcologicalMetaAnalysis.fit_meta_analysis(
        es_lr; method = :REML, hksj = true, level = 0.95
    )

    stage_meta = (;
        effect_sizes = es_all,
        landform_clusters,
        meta_riverwide,
        prediction_interval = pi_riverwide,
        multilevel_landform = ml_landform,
        cr2_landform,
        meta_floodplain,
        meta_lowest_reach,
        sign_contrast_gap = meta_floodplain.mu - meta_lowest_reach.mu,
    )

    # ------------------------------------------------------------------
    # Stage 4: EcologicalSensitivity — Sensitivity-vs-VOI Inversion
    # ------------------------------------------------------------------
    # x1 = interannual_flood_anomaly (large common variance shift across all actions -> #1 Sobol/Morris, ~0 EVPPI)
    # x2 = sediment_pulse_severity   (reverses uniform vs adaptive seeding -> top EVPPI)
    # x3 = revegetation_seeding_gain (drives active vs passive value -> strong EVPPI)
    # x4 = nonnative_colonization    (penalises unmonitored actions -> strong EVPPI)
    pnames = Symbol[
        :interannual_flood_anomaly,
        :sediment_pulse_severity,
        :revegetation_seeding_gain,
        :nonnative_colonization,
    ]
    dists = Distributions.UnivariateDistribution[
        Distributions.Uniform(-1.0, 1.0),
        Distributions.Uniform(0.0, 1.0),
        Distributions.Uniform(0.05, 0.50),
        Distributions.Uniform(0.10, 0.65),
    ]

    function u_uniform_fn(x)
        return 76.0 + 24.0 * x[1] - 28.0 * x[2] + 34.0 * x[3] - 20.0 * x[4]
    end
    function u_adaptive_fn(x)
        return 70.5 + 24.0 * x[1] - 4.0 * x[2] + 18.0 * x[3] - 4.0 * x[4]
    end
    function u_passive_fn(x)
        return 56.0 + 24.0 * x[1] - 10.0 * x[2] - 14.0 * x[4]
    end

    sobol_res = EcologicalSensitivity.sobol_indices(
        u_uniform_fn, dists;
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
    y_morris = Float64[u_uniform_fn(view(morris_des.X, i, :)) for i in axes(morris_des.X, 1)]
    morris_res = EcologicalSensitivity.morris_screening(
        morris_des, y_morris; n_boot = 40, rng = Random.Xoshiro(UInt64(seed) + 203)
    )

    n_mc = 360
    rng_mc = Random.Xoshiro(UInt64(seed) + 204)
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(rng_mc, dists[j])
    end
    y_uni_mc = Float64[u_uniform_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_ada_mc = Float64[u_adaptive_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_pas_mc = Float64[u_passive_fn(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_uni_mc; names = pnames, n_boot = 40,
        rng = Random.Xoshiro(UInt64(seed) + 205)
    )
    u_samples = (;
        interannual_flood_anomaly = X_mc[:, 1],
        sediment_pulse_severity = X_mc[:, 2],
        revegetation_seeding_gain = X_mc[:, 3],
        nonnative_colonization = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:no_active_riparian_action, :uniform_riverwide_seeding, :adaptive_sediment_monitored_restoration],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(
            reshape(y_pas_mc, 1, n_mc),
            reshape(y_uni_mc, 1, n_mc),
            reshape(y_ada_mc, 1, n_mc)
        )
    )
    dp_mc = DecisionAnalysis.DecisionProblem(
        pt_mc, sb_mc; baseline = :no_active_riparian_action
    )
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_uni_mc;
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
    # Stage 5: DecisionAnalysis — 4 Actions x 8 States + EVPI/EVPPI/EVSI
    # ------------------------------------------------------------------
    sed_levels = [:rapid_stabilization, :prolonged_aggradation]
    inv_levels = [:low_invasion, :high_invasion]
    seed_levels = [:high_establishment, :low_establishment]

    state_labels = Symbol[]
    part_sed = Symbol[]
    part_inv = Symbol[]
    part_seed = Symbol[]
    state_tuples = Tuple{Symbol, Symbol, Symbol}[]
    for s in sed_levels, v in inv_levels, e in seed_levels
        push!(state_labels, Symbol(s, :_, v, :_, e))
        push!(part_sed, s)
        push!(part_inv, v)
        push!(part_seed, e)
        push!(state_tuples, (s, v, e))
    end

    n_act = length(_CASE22_ACTIONS)
    n_st = length(state_labels)
    Q = Matrix{Float64}(undef, n_act, n_st)
    Q_obs = Matrix{Float64}(undef, n_act, n_st)
    Q_lowest = Matrix{Float64}(undef, n_act, n_st)
    Q_natdom = Matrix{Float64}(undef, n_act, n_st)
    for (j, (s_st, i_st, e_st)) in enumerate(state_tuples)
        for (i, a) in enumerate(_CASE22_ACTIONS)
            ev = _case22_evaluate_cell(a, s_st, i_st, e_st, scen)
            Q[i, j] = ev.payoff
            Q_obs[i, j] = ev.obs_kpi
            Q_lowest[i, j] = ev.lowest_reach_richness_idx
            Q_natdom[i, j] = ev.native_dominance_idx
        end
    end

    p_prolonged = clamp((scen.sediment_pulse_persistence_yr - 4.0) / 14.0 + 0.25, 0.25, 0.75)
    p_high_inv = clamp(scen.nonnative_colonization_risk + 0.18, 0.25, 0.75)
    p_high_seed = clamp(scen.revegetation_seeding_survival_gain + 0.26, 0.25, 0.75)
    prior_probs = Float64[
        (part_sed[j] === :prolonged_aggradation ? p_prolonged : 1.0 - p_prolonged) *
            (part_inv[j] === :high_invasion ? p_high_inv : 1.0 - p_high_inv) *
            (part_seed[j] === :high_establishment ? p_high_seed : 1.0 - p_high_seed)
            for j in 1:n_st
    ]
    prior_probs ./= sum(prior_probs)

    bel = DecisionAnalysis.FiniteBelief(state_labels, prior_probs)
    pt = DecisionAnalysis.PayoffTable(_CASE22_ACTIONS, state_labels, Q)
    dp = DecisionAnalysis.DecisionProblem(pt, bel; baseline = :no_active_riparian_action)
    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    mmr_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_sed = Float64(DecisionAnalysis.evppi(dp, part_sed))
    evppi_inv = Float64(DecisionAnalysis.evppi(dp, part_inv))
    evppi_seed = Float64(DecisionAnalysis.evppi(dp, part_seed))

    # Reference experiment: landform-stratified sediment & richness BACI monitoring (8 signals)
    L_baci_ref = Matrix{Float64}(undef, n_st, n_st)
    for s in 1:n_st, z in 1:n_st
        L_baci_ref[z, s] = z == s ? 0.84 : (0.16 / (n_st - 1))
    end
    # Passive river-wide aerial cover survey: explicit Blackwell garbling of landform BACI!
    G_aerial = Float64[
        0.64 0.60 0.56 0.52 0.48 0.44 0.40 0.36;
        0.36 0.40 0.44 0.48 0.52 0.56 0.60 0.64
    ]
    L_aerial = G_aerial * L_baci_ref

    exp_baci_mon = DecisionAnalysis.Experiment(
        L_baci_ref;
        signals = Symbol[Symbol("baci_sig_", k) for k in 1:n_st],
        states = state_labels,
        cost = 2.0
    )
    exp_aerial = DecisionAnalysis.Experiment(
        L_aerial;
        signals = Symbol[:greenup_high, :greenup_low],
        states = state_labels,
        cost = 0.6
    )

    evsi_baci = Float64(DecisionAnalysis.evsi(dp, exp_baci_mon))
    evsi_aerial = Float64(DecisionAnalysis.evsi(dp, exp_aerial))

    # ------------------------------------------------------------------
    # Stage 6: audit_resilience_side_effects — Uniform Seeding KPI Trap
    # ------------------------------------------------------------------
    pt_obs = DecisionAnalysis.PayoffTable(_CASE22_ACTIONS, state_labels, Q_obs)
    pt_lowest = DecisionAnalysis.PayoffTable(_CASE22_ACTIONS, state_labels, Q_lowest)
    pt_natdom = DecisionAnalysis.PayoffTable(_CASE22_ACTIONS, state_labels, Q_natdom)

    resilience_audit = audit_resilience_side_effects(
        pt_obs,
        bel,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :lowest_reach_native_richness_floor,
                "Native riparian plant richness retention in aggraded lowest-reach settings",
                pt_lowest;
                threshold = 0.68,
                min_prob = scen.sms_riparian_guardrail_confidence,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
            ResilienceGuardrail(
                :native_vs_nonnative_dominance,
                "Native community dominance resistance against non-native alluvium invasion",
                pt_natdom;
                threshold = 0.74,
                min_prob = scen.sms_riparian_guardrail_confidence,
                definition = EcologicalInterfaces.StructuralStabilityResilience()
            ),
        ];
        observable_name = :short_term_cover_kpi,
        baseline = :no_active_riparian_action,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :aerial_cover_survey,
                "Passive river-wide aerial vegetation cover survey",
                exp_aerial
            ),
            ProxyChannelSpec(
                :landform_baci_monitoring,
                "Landform-stratified sediment & richness BACI monitoring",
                exp_baci_mon
            ),
        ],
        reference_experiment = exp_baci_mon,
        primary_resilience_axis = :lowest_reach_native_richness_floor,
        optimizer = HiGHS.Optimizer
    )

    rec_action = _require_choice(meu_res)

    metrics = Dict{Symbol, Float64}(
        :dci_diadromous_pre => dci_d_pre,
        :dci_diadromous_post => dci_d_post,
        :dci_potamodromous_pre => dci_p_pre,
        :dci_potamodromous_post => dci_p_post,
        :baci_between_dam_att => mbaci_between_dam.estimate,
        :baci_lowest_reach_att => mbaci_lowest_reach.estimate,
        :baci_pooled_att => mbaci_pooled.estimate,
        :ovb_rv_q_between_dam => ovb_between.rv_q,
        :e_value_between_dam => eval_between.point,
        :meta_riverwide_lnrr => meta_riverwide.mu,
        :meta_riverwide_pi_lower => pi_riverwide.lower,
        :meta_riverwide_pi_upper => pi_riverwide.upper,
        :meta_floodplain_lnrr => meta_floodplain.mu,
        :meta_lowest_reach_lnrr => meta_lowest_reach.mu,
        :meta_landform_sign_gap => meta_floodplain.mu - meta_lowest_reach.mu,
        :sobol_flood_first_order => sobol_res.first_order[1],
        :sobol_sediment_first_order => sobol_res.first_order[2],
        :sensitivity_priority_inversion => sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :evpi => evpi_val,
        :evsi_baci_monitoring => evsi_baci,
        :evsi_aerial_survey => evsi_aerial,
        :audit_coerced_resilience => resilience_audit.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => resilience_audit.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_pure => resilience_audit.shadow_cost_pure,
        :audit_aerial_deficiency => resilience_audit.proxy_channels[1].blackwell_deficiency,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => evpi_val,
        :evppi_sediment_pulse => evppi_sed,
        :evppi_nonnative_invasion => evppi_inv,
        :evppi_seeding_efficacy => evppi_seed,
        :evsi_landform_baci => evsi_baci,
        :evsi_aerial_cover => evsi_aerial,
    )

    stages = (;
        scenario = scen,
        connectivity = stage_connectivity,
        causal = stage_causal,
        meta_analysis = stage_meta,
        sensitivity = stage_sensitivity,
        decision = (;
            problem = dp,
            meu = meu_res,
            minimax_regret = mmr_res,
            experiments = (;
                aerial_cover_survey = exp_aerial,
                landform_baci_monitoring = exp_baci_mon,
            ),
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:elwha_riparian_dam_removal, elwha_riparian_dam_removal_spec)
