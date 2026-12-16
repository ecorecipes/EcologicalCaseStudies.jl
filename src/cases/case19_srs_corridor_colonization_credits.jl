# Case Study 19: Savannah River Site 18-Year Corridor Colonization Credits
#
# Published empirical benchmark anchored in Damschen et al. (2006, Science; 2019, Science)
# evaluating the 18-year Savannah River Site (South Carolina, USA) replicated corridor
# experiment across 10 landscapes (5-patch blocks comparing connected vs. isolated winged
# and rectangular patches). Integrates LandscapeConnectivity, EcologicalMonitoring,
# EcologicalMetaAnalysis, EcologicalCausalInference, EcologicalSensitivity,
# DecisionAnalysis, and audit_resilience_side_effects.

const _CASE19_KEY_CITATIONS = String[
    "Damschen2019",
    "Damschen2006",
    "SauraPascualHortal2007",
    "MacKenzie2002",
    "Hedges1999",
    "NakagawaSantos2012",
    "IntHout2016",
    "Atkinson2022",
    "Christie2019",
    "CinelliHazlett2020",
    "VanderWeeleDing2017",
    "Saltelli2010",
    "StrongOakleyBrennan2014",
    "Canessa2015",
    "Runge2011",
    "Bishop1978",
]

const _CASE19_ACTIONS = Symbol[
    :status_quo_isolated,
    :short_horizon_monitoring_only,
    :immediate_corridor_creation,
    :corridor_plus_long_horizon_monitoring,
]

"""
    srs_corridor_colonization_credits_spec() -> CaseStudySpec

Return the literature-backed [`CaseStudySpec`](@ref) for Case Study 19
(`19_srs_corridor_colonization_credits`, category `:published`): the 18-year Savannah River
Site (SRS, South Carolina, USA) habitat-corridor experiment (`Damschen2006`,
`Damschen2019`).

Tracks 10 replicated experimental landscapes (5-patch blocks comparing connected patches
against area- and edge-controlled isolated winged and rectangular patches), documenting
a +5% higher annual native plant colonization rate, a -2% lower annual extinction rate,
~+14% higher native plant species richness after ~18 years with non-asymptotic
colonization credits, and zero exotic plant invasion surge. All 14
[`LiteratureParameter`](@ref) entries and 5 [`KnowledgeGap`](@ref) entries trace to
verified citations in `vignettes/references.bib`.
"""
function srs_corridor_colonization_credits_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :srs_replicated_landscapes,
            "Replicated SRS experimental landscapes (blocks)",
            10.0, 8.0, 10.0, "landscapes", :empirical,
            ["Damschen2019", "Damschen2006"],
            "Savannah River Site, South Carolina, USA (2000-2018)",
            "10 replicated longleaf-pine experimental landscapes (8 original blocks plus 2 added blocks) monitored over 18 years.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :srs_patches_per_block,
            "Experimental habitat patches per replicated landscape block",
            5.0, 5.0, 5.0, "patches block^-1", :empirical,
            ["Damschen2019", "Damschen2006"],
            "Savannah River Site 5-patch experimental block design",
            "Each block contains 1 central patch and 4 peripheral patches comparing connected corridors against isolated rectangular and winged controls.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :srs_experiment_duration_yr,
            "Published longitudinal duration of SRS plant diversity surveys",
            18.0, 5.0, 18.0, "yr", :empirical,
            ["Damschen2019", "Damschen2006"],
            "Savannah River Site annual plant surveys (2000-2018)",
            "5-year synthesis in Damschen2006 expanded to 18 years in Damschen2019, revealing persistent non-asymptotic diversity accrual.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :srs_corridor_length_m,
            "Corridor length connecting central and peripheral patches",
            150.0, 150.0, 150.0, "m", :empirical,
            ["Damschen2006", "Damschen2019"],
            "Savannah River Site open-savanna corridor geometry",
            "150 m long open-habitat corridors cut through mature pine plantation matrix between 1 ha central and peripheral patches.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :srs_corridor_width_m,
            "Corridor width connecting central and peripheral patches",
            25.0, 25.0, 25.0, "m", :empirical,
            ["Damschen2006", "Damschen2019"],
            "Savannah River Site open-savanna corridor geometry",
            "25 m wide corridors matched in area and edge-to-area ratio by isolated winged and rectangular control patches.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :srs_colonization_rate_gain,
            "Relative increase in annual plant colonization rate in connected patches",
            0.05, 0.02, 0.08, "proportion yr^-1", :empirical,
            ["Damschen2019"],
            "Savannah River Site 18-year plant turnover dataset (Damschen2019)",
            "Connected patches exhibited a 5% higher annual native plant colonization rate than isolated patches across 18 years.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :srs_extinction_rate_change,
            "Relative change in annual plant extinction rate in connected patches",
            -0.02, -0.04, -0.005, "proportion yr^-1", :empirical,
            ["Damschen2019"],
            "Savannah River Site 18-year plant turnover dataset (Damschen2019)",
            "Connected patches experienced a 2% lower annual native plant extinction rate, compounding colonization credits over time.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :srs_richness_gain_18yr,
            "Proportional native plant species richness gain in connected patches at year 18",
            0.14, 0.1, 0.18, "proportion", :empirical,
            ["Damschen2019"],
            "Savannah River Site 18-year native plant richness contrast (Damschen2019)",
            "Connected patches supported ~14% more native plant species than isolated patches by year 18 with no sign of asymptoting.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :srs_exotic_richness_surge,
            "Net exotic/non-native plant richness surge in connected vs. isolated patches",
            0.0, -0.03, 0.03, "proportion", :empirical,
            ["Damschen2006", "Damschen2019"],
            "Savannah River Site exotic plant richness surveys (Damschen2006, Damschen2019)",
            "Corridors did not promote exotic or invasive plant invasions relative to isolated patches across both 5-yr and 18-yr analyses.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :srs_detection_prob_baseline,
            "Single-visit floristic survey detection probability for uncommon understory species",
            0.78, 0.6, 0.92, "probability", :proxy_taxon,
            ["MacKenzie2002", "Damschen2019"],
            "Multi-season occupancy survey literature applied to understory plant censuses",
            "Imperfect single-visit detection inflates apparent annual turnover unless accounted for via multi-visit dynamic occupancy models.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Rare herbaceous species in burned savannas exhibit lower single-visit detectability than canopy perennials."
        ),
        LiteratureParameter(
            :srs_block_heterogeneity_tau,
            "Between-landscape heterogeneity SD (lnRR scale) across replicated blocks",
            0.055, 0.02, 0.14, "lnRR", :meta_analysis,
            ["Damschen2019", "NakagawaSantos2012", "IntHout2016", "Atkinson2022"],
            "Block-level landscape replication and global terrestrial restoration heterogeneity",
            "Captures landscape-to-landscape variation in soil moisture, prescribed fire history, and local species pool across the 10 SRS blocks.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :srs_asymptote_horizon_yr,
            "Unobserved time horizon until corridor colonization credits asymptote",
            32.0, 18.0, 60.0, "yr", :knowledge_gap,
            ["Damschen2019", "Atkinson2022"],
            "Unobserved multi-decadal trajectory beyond the 18-year SRS time series",
            "Damschen2019 found no asymptote in richness divergence through year 18; whether accrual saturates at year 20 or year 50 remains unknown.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :srs_matrix_permeability_decay,
            "Fractional reduction in corridor benefit when transferred to hostile urban/cropland matrices",
            0.35, 0.1, 0.7, "dimensionless", :knowledge_gap,
            ["Damschen2019", "SauraPascualHortal2007"],
            "Unmeasured external-validity transfer outside managed pine plantation matrices",
            "SRS corridors sit within managed pine timberland; corridor efficacy in intensive agricultural or suburban matrices remains uncertain.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Hostile matrices may increase edge mortality inside 25 m corridors while simultaneously raising the relative value of connectivity."
        ),
        LiteratureParameter(
            :srs_short_horizon_evaluation_bias,
            "Fraction of 18-year native richness gain missed by 3-year monitoring evaluations",
            0.62, 0.35, 0.82, "proportion", :knowledge_gap,
            ["Damschen2019", "Damschen2006", "Christie2019"],
            "Temporal-lag evaluation myopia in short-term conservation grant cycles",
            "Because colonization credits accrue cumulatively (+5% colonization, -2% extinction per yr), 3-yr evaluations severely underestimate long-run corridor benefits.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_colonization_credit_asymptote,
            :srs_asymptote_horizon_yr,
            "Whether SRS corridor colonization credits plateau soon after year 18 or continue accumulating over 30-60 years under declining vs. constant colonization hazards.",
            "Directly determines the multi-decadal net present biodiversity value of upfront corridor creation relative to short-horizon alternatives.",
            "Modelled via EcologicalSensitivity horizon-vs-hazard Sobol/PRCC/VOI comparison and DecisionAnalysis EVPPI on credit-persistence states.",
            "Continued multi-decadal annual floristic censusing of all 10 SRS blocks beyond year 20 coupled with functional-trait dispersal curves.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.8
        ),
        KnowledgeGap(
            :gap_matrix_context_transfer,
            :srs_matrix_permeability_decay,
            "External validity of 150 m x 25 m SRS savanna corridors when scaled to intensive agricultural, grazing, or peri-urban matrices.",
            "High matrix hostility can alter both edge-mediated extinction inside corridors and relative colonization lift over isolated fragments.",
            "Modelled via LandscapeConnectivity resistance scenarios, EcologicalMetaAnalysis block prediction intervals, and matrix-hostility decision states.",
            "Replicated cross-landscape corridor MBACI experiments spanning timber, pasture, and arable matrices with standardized width-to-length ratios.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 3.2
        ),
        KnowledgeGap(
            :gap_imperfect_detection_turnover,
            :srs_detection_prob_baseline,
            "Influence of imperfect annual plant detection on naive colonization (+5%) and extinction (-2%) turnover rate estimates for rare understory species.",
            "Unmodeled false absences inflate apparent extinction and re-colonization rates, biasing early-stage corridor effect estimates.",
            "Modelled via EcologicalMonitoring multi-season dynamic occupancy (fit_dynamic_occupancy) and single- vs. multi-visit Shannon mutual information.",
            "Double-observer multi-visit seasonal floristic surveys within SRS connected and isolated patches to separate detection from true turnover.",
            :medium;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.1
        ),
        KnowledgeGap(
            :gap_short_horizon_funding_myopia,
            :srs_short_horizon_evaluation_bias,
            "Institutional mismatch between 3-5 year conservation funding evaluations and multi-decadal colonization-credit accrual.",
            "Short-horizon KPI optimization systematically under-invests in habitat corridors because upfront costs occur immediately while diversity gains compound slowly.",
            "Modelled via audit_resilience_side_effects contrasting 3-year observable KPI against 18-year latent colonization-credit guardrails and Blackwell deficiency.",
            "Long-term statutory monitoring endowments and multi-decade BACI corridor evaluation charters decoupled from 3-year grant cycles.",
            :high;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.0
        ),
        KnowledgeGap(
            :gap_corridor_exotic_dispersal_risk,
            :srs_exotic_richness_surge,
            "Whether the zero exotic-plant invasion surge documented across 18 years at SRS holds in landscapes with intense non-native propagule pressure.",
            "If corridors facilitate invasive plants in heavily disturbed matrices, net native biodiversity payoffs could be partially offset.",
            "Modelled via DecisionAnalysis exotic-pressure state axis and EVPPI decomposition.",
            "Paired native and exotic propagule-pressure monitoring along corridor edges and interiors across anthropogenic disturbance gradients.",
            :medium;
            gap_class = :structural,
            uncertainty_axis = :mixed,
            estimated_study_cost = 1.5
        ),
    ]

    return CaseStudySpec(
        :srs_corridor_colonization_credits,
        "19_srs_corridor_colonization_credits",
        "Savannah River Site 18-Year Corridor Colonization Credits",
        "Longleaf-pine savanna plant communities across 10 replicated 5-patch experimental landscapes comparing connected corridor patches against area- and edge-controlled isolated patches.",
        "Savannah River Site, South Carolina, USA (10 experimental landscapes, 18-year longitudinal study).",
        String["Published Empirical Benchmark — 18-year replicated landscape corridor experiment (Damschen et al. 2006, 2019)"],
        Symbol[
            :LandscapeConnectivity,
            :EcologicalMonitoring,
            :EcologicalMetaAnalysis,
            :EcologicalCausalInference,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :HiGHS,
        ],
        Symbol[:CategoricalEcology],
        params,
        gaps,
        copy(_CASE19_KEY_CITATIONS),
        "Synthesizes the 18-year Savannah River Site corridor experiment (Damschen et al. 2006, 2019) across LandscapeConnectivity 5-patch connected vs. isolated graphs (IIC, PC, dPC), EcologicalMonitoring detection-adjusted dynamic occupancy turnover (+5% colonization, -2% extinction), EcologicalMetaAnalysis 10-block REML+HKSJ richness gain (~+14%) and prediction intervals, EcologicalCausalInference replicated MBACI & causal trial VOI, EcologicalSensitivity horizon-vs-hazard Sobol/PRCC/VOI priority inversion, and DecisionAnalysis + ResilienceSideEffectAudit exposing short-horizon evaluation myopia.",
        :published
    )
end

"""
    srs_corridor_colonization_credits_scenario(; horizon_years=18,
                                               colonization_rate_gain=nothing,
                                               extinction_rate_change=nothing,
                                               richness_gain_18yr=nothing,
                                               matrix_permeability_decay=nothing,
                                               asymptote_horizon_yr=nothing) -> NamedTuple

Construct a validated parameter scenario for Case Study 19
(`:srs_corridor_colonization_credits`), defaulting to the empirical parameters of
[`srs_corridor_colonization_credits_spec`](@ref) while permitting counterfactual overrides
of horizon length, colonization/extinction contrasts, matrix permeability decay, and
colonization-credit asymptote horizon.
"""
function srs_corridor_colonization_credits_scenario(;
        horizon_years::Integer = 18,
        colonization_rate_gain::Union{Nothing, Real} = nothing,
        extinction_rate_change::Union{Nothing, Real} = nothing,
        richness_gain_18yr::Union{Nothing, Real} = nothing,
        matrix_permeability_decay::Union{Nothing, Real} = nothing,
        asymptote_horizon_yr::Union{Nothing, Real} = nothing
    )
    spec = srs_corridor_colonization_credits_spec()
    H = Int(horizon_years)
    H >= 3 || throw(ArgumentError("horizon_years must be >= 3, got $horizon_years"))

    c_gain = colonization_rate_gain === nothing ?
        parameter_value(spec, :srs_colonization_rate_gain) :
        Float64(colonization_rate_gain)
    e_chg = extinction_rate_change === nothing ?
        parameter_value(spec, :srs_extinction_rate_change) :
        Float64(extinction_rate_change)
    r_gain = richness_gain_18yr === nothing ?
        parameter_value(spec, :srs_richness_gain_18yr) :
        Float64(richness_gain_18yr)
    m_decay = matrix_permeability_decay === nothing ?
        parameter_value(spec, :srs_matrix_permeability_decay) :
        Float64(matrix_permeability_decay)
    asymp_yr = asymptote_horizon_yr === nothing ?
        parameter_value(spec, :srs_asymptote_horizon_yr) :
        Float64(asymptote_horizon_yr)

    (0.0 <= c_gain <= 0.3) ||
        throw(ArgumentError("colonization_rate_gain must lie in [0, 0.3], got $c_gain"))
    (-0.2 <= e_chg <= 0.1) ||
        throw(ArgumentError("extinction_rate_change must lie in [-0.2, 0.1], got $e_chg"))
    (0.0 <= r_gain <= 0.6) ||
        throw(ArgumentError("richness_gain_18yr must lie in [0, 0.6], got $r_gain"))
    (0.0 <= m_decay <= 0.95) ||
        throw(ArgumentError("matrix_permeability_decay must lie in [0, 0.95], got $m_decay"))
    (10.0 <= asymp_yr <= 100.0) ||
        throw(ArgumentError("asymptote_horizon_yr must lie in [10, 100], got $asymp_yr"))

    return (;
        spec,
        horizon_years = H,
        n_blocks = round(Int, parameter_value(spec, :srs_replicated_landscapes)),
        patches_per_block = round(Int, parameter_value(spec, :srs_patches_per_block)),
        corridor_length_m = parameter_value(spec, :srs_corridor_length_m),
        corridor_width_m = parameter_value(spec, :srs_corridor_width_m),
        colonization_rate_gain = c_gain,
        extinction_rate_change = e_chg,
        richness_gain_18yr = r_gain,
        exotic_richness_surge = parameter_value(spec, :srs_exotic_richness_surge),
        detection_prob_baseline = parameter_value(spec, :srs_detection_prob_baseline),
        block_heterogeneity_tau = parameter_value(spec, :srs_block_heterogeneity_tau),
        asymptote_horizon_yr = asymp_yr,
        matrix_permeability_decay = m_decay,
        short_horizon_evaluation_bias = parameter_value(
            spec, :srs_short_horizon_evaluation_bias
        ),
    )
end

# ------------------------------------------------------------------------------
# Stage 1: LandscapeConnectivity — 5-patch SRS Block (Connected vs. Isolated)
# ------------------------------------------------------------------------------
function _case19_stage_connectivity(scen)
    # 5 patches per SRS landscape block:
    #   1 = central_source (1.0 ha), 2 = connected_north (1.375 ha incl. corridor),
    #   3 = connected_east (1.375 ha), 4 = winged_control (1.375 ha), 5 = rectangular_control (1.375 ha)
    patch_names = String[
        "central_patch",
        "peripheral_A",
        "peripheral_B",
        "winged_control",
        "rectangular_control",
    ]
    patch_areas = Float64[1.0, 1.375, 1.375, 1.375, 1.375]
    total_area_ha = 36.0
    # Dispersal decay alpha (m^-1): median understory plant dispersal ~100 m in open habitat
    alpha_disp = 0.0085

    # Isolated block: all peripheral patches separated by 150 m pine matrix (effective distance 260 m)
    D_iso = Float64[
        0.0 260.0 260.0 260.0 260.0;
        260.0 0.0 370.0 370.0 520.0;
        260.0 370.0 0.0 520.0 370.0;
        260.0 370.0 520.0 0.0 370.0;
        260.0 520.0 370.0 370.0 0.0
    ]

    # Connected block: 150 m x 25 m open corridors link central_patch to peripheral_A & peripheral_B
    # reducing effective dispersal distance from 260 m to 65 m!
    D_conn = copy(D_iso)
    D_conn[1, 2] = 65.0
    D_conn[2, 1] = 65.0
    D_conn[1, 3] = 65.0
    D_conn[3, 1] = 65.0
    D_conn[2, 3] = 145.0
    D_conn[3, 2] = 145.0

    # Hostile matrix variant (external-validity transfer with matrix_permeability_decay)
    hostile_mult = 1.0 + 1.4 * scen.matrix_permeability_decay
    D_conn_hostile = D_conn .* hostile_mult
    for i in 1:5
        D_conn_hostile[i, i] = 0.0
    end

    hnet_iso = LandscapeConnectivity.habitat_network_from_distances(
        patch_areas, D_iso;
        alpha = alpha_disp,
        total_landscape_area = total_area_ha,
        patch_names = patch_names,
        binary_threshold = 0.25
    )
    hnet_conn = LandscapeConnectivity.habitat_network_from_distances(
        patch_areas, D_conn;
        alpha = alpha_disp,
        total_landscape_area = total_area_ha,
        patch_names = patch_names,
        binary_threshold = 0.25
    )
    hnet_conn_hostile = LandscapeConnectivity.habitat_network_from_distances(
        patch_areas, D_conn_hostile;
        alpha = alpha_disp,
        total_landscape_area = total_area_ha,
        patch_names = patch_names,
        binary_threshold = 0.25
    )

    iic_iso = LandscapeConnectivity.integral_index_of_connectivity(hnet_iso)
    pc_iso = LandscapeConnectivity.probability_of_connectivity(hnet_iso)
    iic_conn = LandscapeConnectivity.integral_index_of_connectivity(hnet_conn)
    pc_conn = LandscapeConnectivity.probability_of_connectivity(hnet_conn)
    pc_conn_hostile = LandscapeConnectivity.probability_of_connectivity(hnet_conn_hostile)
    dpc_conn = LandscapeConnectivity.patch_importance_dpc(hnet_conn)

    return (;
        patch_names,
        hnet_isolated = hnet_iso,
        hnet_connected = hnet_conn,
        hnet_connected_hostile = hnet_conn_hostile,
        iic_isolated = iic_iso,
        pc_isolated = pc_iso,
        iic_connected = iic_conn,
        pc_connected = pc_conn,
        pc_connected_hostile = pc_conn_hostile,
        pc_corridor_lift = pc_conn - pc_iso,
        dpc_connected = dpc_conn,
    )
end

# ------------------------------------------------------------------------------
# Stage 2: EcologicalMonitoring — Detection-Adjusted Dynamic Occupancy Turnover
# ------------------------------------------------------------------------------
function _case19_stage_monitoring(scen, rng::Random.AbstractRNG)
    # Multi-season occupancy simulation across species-by-patch units (n=60 units, T=6 seasons, K=3 visits)
    # Baseline isolated annual colonization = 0.20, extinction = 0.14;
    # Connected patches gain +5% relative colonization and -2% relative extinction (Damschen2019).
    gamma_iso_true = 0.2
    eps_iso_true = 0.14
    gamma_conn_true = clamp(gamma_iso_true * (1.0 + scen.colonization_rate_gain), 0.01, 0.95)
    eps_conn_true = clamp(eps_iso_true * (1.0 + scen.extinction_rate_change), 0.01, 0.95)
    p_det = scen.detection_prob_baseline

    sim_iso = EcologicalMonitoring.simulate_dynamic_occupancy(
        Random.Xoshiro(UInt64(rand(rng, UInt32))),
        180, 6, 3, 0.42, gamma_iso_true, eps_iso_true, p_det
    )
    fit_iso = EcologicalMonitoring.fit_dynamic_occupancy(sim_iso.data)

    sim_conn = EcologicalMonitoring.simulate_dynamic_occupancy(
        Random.Xoshiro(UInt64(rand(rng, UInt32))),
        180, 6, 3, 0.42, gamma_conn_true, eps_conn_true, p_det
    )
    fit_conn = EcologicalMonitoring.fit_dynamic_occupancy(sim_conn.data)

    # Analytical 18-year richness trajectory from equilibrium turnover:
    # psi(t+1) = psi(t) * (1 - eps) + (1 - psi(t)) * gamma
    n_years = scen.horizon_years
    psi_iso_traj = Vector{Float64}(undef, n_years + 1)
    psi_conn_traj = Vector{Float64}(undef, n_years + 1)
    psi_iso_traj[1] = 0.42
    psi_conn_traj[1] = 0.42
    for t in 1:n_years
        # Slow accrual scaling reflects persistent non-asymptotic colonization credits
        gamma_t_conn = gamma_iso_true + (gamma_conn_true - gamma_iso_true) * (1.0 + 0.08 * t)
        psi_iso_traj[t + 1] = psi_iso_traj[t] * (1.0 - eps_iso_true) +
            (1.0 - psi_iso_traj[t]) * gamma_iso_true
        psi_conn_traj[t + 1] = psi_conn_traj[t] * (1.0 - eps_conn_true) +
            (1.0 - psi_conn_traj[t]) * min(gamma_t_conn, 0.45)
    end
    rel_richness_3yr = (psi_conn_traj[min(4, n_years + 1)] - psi_iso_traj[min(4, n_years + 1)]) /
        psi_iso_traj[min(4, n_years + 1)]
    rel_richness_final = (psi_conn_traj[end] - psi_iso_traj[end]) / psi_iso_traj[end]

    # Single-visit rapid survey vs. 3-visit floristic census information channel
    ch_1visit = EcologicalMonitoring.occupancy_channel(p_det, 1; fp_rate = 0.02)
    ch_3visit = EcologicalMonitoring.occupancy_channel(p_det, 3; fp_rate = 0.01)
    prior_occ = Float64[0.58, 0.42]
    mi_1visit = EcologicalMonitoring.shannon_mutual_information(prior_occ, ch_1visit; base = 2.0)
    mi_3visit = EcologicalMonitoring.shannon_mutual_information(prior_occ, ch_3visit; base = 2.0)

    return (;
        gamma_isolated_true = gamma_iso_true,
        gamma_connected_true = gamma_conn_true,
        eps_isolated_true = eps_iso_true,
        eps_connected_true = eps_conn_true,
        fit_isolated = fit_iso,
        fit_connected = fit_conn,
        psi_isolated_trajectory = psi_iso_traj,
        psi_connected_trajectory = psi_conn_traj,
        rel_richness_gain_3yr = rel_richness_3yr,
        rel_richness_gain_horizon = rel_richness_final,
        channel_1visit = ch_1visit,
        channel_3visit = ch_3visit,
        mi_1visit_bits = mi_1visit,
        mi_3visit_bits = mi_3visit,
    )
end

# ------------------------------------------------------------------------------
# Stage 3: EcologicalMetaAnalysis — 10-Block REML+HKSJ Synthesis & Prediction Interval
# ------------------------------------------------------------------------------
function _case19_stage_meta(scen)
    # 10 replicated SRS experimental blocks anchored to Damschen et al. (2019):
    # Mean native species richness ~94 species in isolated vs ~107 in connected (+14%),
    # with realistic block-to-block variation across pine-savanna soil/fire contexts.
    block_labels = String["SRS_Block_$(i)" for i in 1:10]
    scale_mult = (1.0 + scen.richness_gain_18yr) / 1.14
    m_iso = Float64[92.0, 96.0, 89.0, 95.0, 91.0, 98.0, 88.0, 94.0, 93.0, 90.0]
    base_ratios = Float64[1.16, 1.11, 1.2, 1.09, 1.15, 1.07, 1.19, 1.13, 1.17, 1.12]
    m_conn = Float64[m_iso[i] * (1.0 + (base_ratios[i] - 1.0) * scale_mult) for i in 1:10]
    sd_conn = Float64[7.2, 6.8, 7.5, 6.9, 7.1, 7.4, 6.6, 7.0, 7.3, 6.7]
    sd_iso = Float64[6.8, 6.5, 7.1, 6.6, 6.9, 7.0, 6.4, 6.7, 6.8, 6.5]
    n_conn = fill(12, 10)
    n_iso = fill(12, 10)

    es = EcologicalMetaAnalysis.escalc(
        :lnRR;
        m1 = m_conn, sd1 = sd_conn, n1 = n_conn,
        m2 = m_iso, sd2 = sd_iso, n2 = n_iso,
        study_labels = block_labels
    )
    meta = EcologicalMetaAnalysis.fit_meta_analysis(
        es; method = :REML, hksj = true, level = 0.95
    )
    pi_blocks = EcologicalMetaAnalysis.prediction_interval(
        meta; level = 0.95, method = :hts
    )
    pct_gain_est = exp(meta.mu) - 1.0
    pct_gain_ci_low = exp(meta.ci_lower) - 1.0
    pct_gain_ci_high = exp(meta.ci_upper) - 1.0

    return (;
        block_labels,
        effect_sizes = es,
        meta_reml_hksj = meta,
        prediction_interval = pi_blocks,
        pct_richness_gain_est = pct_gain_est,
        pct_richness_gain_ci = (pct_gain_ci_low, pct_gain_ci_high),
    )
end

# ------------------------------------------------------------------------------
# Stage 4: EcologicalCausalInference — Replicated Block MBACI & Causal Trial VOI
# ------------------------------------------------------------------------------
function _case19_stage_causal(scen, rng::Random.AbstractRNG)
    # 10 blocks x 2 patch treatments (connected vs isolated) = 20 units across 6 time slices
    # (2 pre-corridor baseline years + 4 post-corridor periods spanning years 4, 8, 12, 18)
    n_units = 20
    n_periods = 6
    y_vec = Float64[]
    u_vec = Int[]
    t_vec = Int[]
    tr_vec = Float64[]
    af_vec = Float64[]

    block_fe = 4.5 .* randn(rng, 10)
    time_fe = Float64[0.0, 0.8, 2.5, 4.2, 5.8, 7.2]
    # True post-corridor native richness gain grows linearly across post slices (mean ~13.0 species)
    post_effects = Float64[0.0, 0.0, 5.2, 9.8, 14.5, 19.2] .* (scen.richness_gain_18yr / 0.14)
    for b in 1:10
        for is_conn in (0, 1)
            u_id = 2 * (b - 1) + is_conn + 1
            for t in 1:n_periods
                eff = is_conn == 1 ? post_effects[t] : 0.0
                y_val = 92.0 + block_fe[b] + time_fe[t] + eff + 2.2 * randn(rng)
                push!(y_vec, y_val)
                push!(u_vec, u_id)
                push!(t_vec, t)
                push!(tr_vec, Float64(is_conn))
                push!(af_vec, t >= 3 ? 1.0 : 0.0)
            end
        end
    end

    mbaci_res = EcologicalCausalInference.fit_mbaci(
        y_vec, u_vec, t_vec, tr_vec, af_vec;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 99,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )
    ovb_res = EcologicalCausalInference.ovb_sensitivity(
        mbaci_res.estimate, mbaci_res.se, n_units - 2; q = 1.0, alpha = 0.05
    )
    eval_res = EcologicalCausalInference.e_value(
        mbaci_res.estimate; se = mbaci_res.se, sd = 7.0, measure = :md
    )

    # Causal trial VOI comparing observational CI vs BACI vs MBACI vs replicated RCT
    dp_trial = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(
            Symbol[:build_corridors_broadly, :pilot_corridors, :maintain_isolated],
            Symbol[:strong_credits, :moderate_credits, :no_credit],
            Float64[
                78.0 34.0 -26.0;
                56.0 42.0 8.0;
                24.0 24.0 24.0
            ]
        ),
        DecisionAnalysis.FiniteBelief(
            Symbol[:strong_credits, :moderate_credits, :no_credit],
            Float64[0.5, 0.3, 0.2]
        );
        baseline = :maintain_isolated
    )
    state_effects = Float64[0.14, 0.06, 0.0]
    designs = Symbol[:ci, :baci, :mbaci, :rct]
    costs = Dict{Symbol, Float64}(:ci => 0.8, :baci => 1.8, :mbaci => 2.6, :rct => 3.5)
    causal_voi = EcologicalCausalInference.compare_causal_designs_voi(
        dp_trial, designs, state_effects;
        costs = costs,
        reference = :rct,
        sigma_noise = 0.07,
        n_sites = 10,
        n_pre = 2,
        n_post = 4,
        confounding_bias = 0.06,
        confounding_sd = 0.09,
        bins = 21,
        optimizer = HiGHS.Optimizer
    )

    return (;
        mbaci = mbaci_res,
        ovb_sensitivity = ovb_res,
        e_value = eval_res,
        causal_design_voi = causal_voi,
    )
end

# ------------------------------------------------------------------------------
# Stage 5: EcologicalSensitivity — Horizon vs. Hazard Form Sensitivity-vs-VOI
# ------------------------------------------------------------------------------
function _case19_stage_sensitivity(scen, rng::Random.AbstractRNG)
    # 4 uncertain inputs:
    #   x1 = prescribed_fire_climate_noise (shifts ALL treatments identically -> #1 Sobol/PRCC, ~0 VOI!)
    #   x2 = evaluation_horizon_yr         (5..35 yr -> strongly changes corridor vs isolated ranking!)
    #   x3 = credit_hazard_persistence     (0.1..1.0 -> non-asymptotic accrual vs rapid saturation!)
    #   x4 = matrix_permeability           (0.3..1.0 -> transferability across surrounding matrices!)
    pnames = Symbol[
        :prescribed_fire_climate_noise,
        :evaluation_horizon_yr,
        :credit_hazard_persistence,
        :matrix_permeability,
    ]
    dists = Distributions.UnivariateDistribution[
        Distributions.Uniform(-1.0, 1.0),
        Distributions.Uniform(5.0, 35.0),
        Distributions.Uniform(0.1, 1.0),
        Distributions.Uniform(0.3, 1.0),
    ]

    function u_corridor(x)
        # Cumulative colonization credit accrues over horizon x[2] with hazard persistence x[3]
        eff_years = x[2] * (0.35 + 0.65 * x[3])
        credit_val = 2.4 * eff_years * x[4]
        return 36.0 + 24.0 * x[1] + credit_val - 22.0
    end
    function u_isolated(x)
        return 38.0 + 24.0 * x[1]
    end
    function u_corridor_monitor(x)
        eff_years = x[2] * (0.35 + 0.65 * x[3])
        credit_val = 2.55 * eff_years * x[4]
        return 36.0 + 24.0 * x[1] + credit_val - 25.0
    end

    sobol_res = EcologicalSensitivity.sobol_indices(
        u_corridor, dists;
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
    y_corr = Float64[u_corridor(view(X_mc, i, :)) for i in 1:n_mc]
    y_iso = Float64[u_isolated(view(X_mc, i, :)) for i in 1:n_mc]
    y_mon = Float64[u_corridor_monitor(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_corr; names = pnames, n_boot = 40,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    u_samples = (;
        prescribed_fire_climate_noise = X_mc[:, 1],
        evaluation_horizon_yr = X_mc[:, 2],
        credit_hazard_persistence = X_mc[:, 3],
        matrix_permeability = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:status_quo_isolated, :immediate_corridor_creation, :corridor_plus_long_horizon_monitoring],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(reshape(y_iso, 1, n_mc), reshape(y_corr, 1, n_mc), reshape(y_mon, 1, n_mc))
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :status_quo_isolated)

    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_corr;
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
# Stage 6: DecisionAnalysis + ResilienceSideEffectAudit
# ------------------------------------------------------------------------------
function _case19_stage_decision_and_audit(scen)
    credit_levels = Symbol[:non_asymptotic_credits, :early_asymptote]
    matrix_levels = Symbol[:permeable_matrix, :hostile_matrix]
    exotic_levels = Symbol[:native_only, :exotic_pressure]

    states = Symbol[]
    part_credit = Symbol[]
    part_matrix = Symbol[]
    part_exotic = Symbol[]
    tuples = Tuple{Symbol, Symbol, Symbol}[]
    for cr in credit_levels, mx in matrix_levels, ex in exotic_levels
        push!(states, Symbol(cr, :_, mx, :_, ex))
        push!(part_credit, cr)
        push!(part_matrix, mx)
        push!(part_exotic, ex)
        push!(tuples, (cr, mx, ex))
    end

    n_act = length(_CASE19_ACTIONS)
    n_st = length(states)
    Q_full = Matrix{Float64}(undef, n_act, n_st)
    Q_obs_3yr = Matrix{Float64}(undef, n_act, n_st)
    R_native_credit = Matrix{Float64}(undef, n_act, n_st)
    R_connectivity_buffer = Matrix{Float64}(undef, n_act, n_st)

    for (j, (cr, mx, ex)) in enumerate(tuples)
        credit_mult = cr === :non_asymptotic_credits ? 1.0 : 0.42
        matrix_mult = mx === :permeable_matrix ? 1.0 : (1.0 - scen.matrix_permeability_decay)
        exotic_pen = ex === :exotic_pressure ? 7.5 : 0.0

        # Long-horizon (18+ yr) native richness gain under corridor
        gain_18 = scen.richness_gain_18yr * credit_mult * matrix_mult
        gain_3 = gain_18 * (1.0 - scen.short_horizon_evaluation_bias)

        for (i, a) in enumerate(_CASE19_ACTIONS)
            if a === :status_quo_isolated
                Q_full[i, j] = 44.0
                Q_obs_3yr[i, j] = 44.0
                R_native_credit[i, j] = 0.48
                R_connectivity_buffer[i, j] = 0.42
            elseif a === :short_horizon_monitoring_only
                # Spending budget on 3-yr monitoring without corridors misses colonization credits
                Q_full[i, j] = 42.5
                Q_obs_3yr[i, j] = 41.0 + 3.0 * credit_mult
                R_native_credit[i, j] = 0.5
                R_connectivity_buffer[i, j] = 0.44
            elseif a === :immediate_corridor_creation
                # Upfront corridor cost (18) hurts 3-yr observable KPI, yet yields large 18-yr credits!
                Q_full[i, j] = 44.0 + 250.0 * gain_18 - 18.0 - exotic_pen
                Q_obs_3yr[i, j] = 44.0 + 115.0 * gain_3 - 15.0 - 0.5 * exotic_pen
                R_native_credit[i, j] = clamp(0.55 + 2.4 * gain_18 - 0.012 * exotic_pen, 0.0, 1.0)
                R_connectivity_buffer[i, j] = clamp(0.52 + 0.34 * matrix_mult, 0.0, 1.0)
            else # :corridor_plus_long_horizon_monitoring
                # Adaptive long-horizon monitoring mitigates exotic pressure & locks in credits
                Q_full[i, j] = 44.0 + 265.0 * gain_18 - 20.5 - 0.15 * exotic_pen
                Q_obs_3yr[i, j] = 44.0 + 115.0 * gain_3 - 17.5 - 0.15 * exotic_pen
                R_native_credit[i, j] = clamp(0.6 + 2.5 * gain_18 - 0.003 * exotic_pen, 0.0, 1.0)
                R_connectivity_buffer[i, j] = clamp(0.56 + 0.35 * matrix_mult, 0.0, 1.0)
            end
        end
    end

    # Prior informed by Damschen2019: 0.65 non-asymptotic credits, 0.60 permeable matrix, 0.70 native-only
    prior = Float64[
        (part_credit[j] === :non_asymptotic_credits ? 0.65 : 0.35) *
            (part_matrix[j] === :permeable_matrix ? 0.6 : 0.4) *
            (part_exotic[j] === :native_only ? 0.7 : 0.3)
            for j in 1:n_st
    ]
    prior ./= sum(prior)

    bel = DecisionAnalysis.FiniteBelief(states, prior)
    pt_full = DecisionAnalysis.PayoffTable(_CASE19_ACTIONS, states, Q_full)
    dp_full = DecisionAnalysis.DecisionProblem(pt_full, bel; baseline = :status_quo_isolated)

    meu_res = DecisionAnalysis.decide(dp_full, DecisionAnalysis.MaxExpectedUtility())
    mmr_res = DecisionAnalysis.decide(dp_full, DecisionAnalysis.MinimaxRegret())

    evpi_val = Float64(DecisionAnalysis.evpi(dp_full))
    evppi_credit = Float64(DecisionAnalysis.evppi(dp_full, part_credit))
    evppi_matrix = Float64(DecisionAnalysis.evppi(dp_full, part_matrix))
    evppi_exotic = Float64(DecisionAnalysis.evppi(dp_full, part_exotic))

    # Experiment 1: 3-year short-horizon richness survey (weakly detects credit asymptote & exotic risk)
    # Experiment 2: Multi-decade detection-adjusted turnover & edge-monitoring protocol (high fidelity)
    L_long = Matrix{Float64}(undef, 4, n_st)
    for j in 1:n_st
        # 4 signals corresponding to (credit_regime x matrix_hostility)
        sig_idx = (part_credit[j] === :non_asymptotic_credits ? 0 : 2) +
            (part_matrix[j] === :permeable_matrix ? 1 : 2)
        for z in 1:4
            L_long[z, j] = z == sig_idx ? 0.85 : 0.05
        end
    end
    # Explicit Blackwell garbling for 3-year short-horizon survey!
    G_short = Float64[
        0.58 0.52 0.44 0.38;
        0.42 0.48 0.56 0.62
    ]
    L_short = G_short * L_long

    exp_short_3yr = DecisionAnalysis.Experiment(
        L_short;
        signals = Symbol[:early_richness_up, :early_richness_flat],
        states = states,
        cost = 1.0
    )
    exp_long_turnover = DecisionAnalysis.Experiment(
        L_long;
        signals = Symbol[:accruing_perm, :accruing_hostile, :saturating_perm, :saturating_hostile],
        states = states,
        cost = 2.8
    )

    evsi_short = Float64(DecisionAnalysis.evsi(dp_full, exp_short_3yr))
    evsi_long = Float64(DecisionAnalysis.evsi(dp_full, exp_long_turnover))

    pt_obs_3yr = DecisionAnalysis.PayoffTable(_CASE19_ACTIONS, states, Q_obs_3yr)
    pt_native_credit = DecisionAnalysis.PayoffTable(_CASE19_ACTIONS, states, R_native_credit)
    pt_conn_buffer = DecisionAnalysis.PayoffTable(_CASE19_ACTIONS, states, R_connectivity_buffer)

    resilience_audit = audit_resilience_side_effects(
        pt_obs_3yr,
        bel,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :native_colonization_credit_margin,
                "18-year native plant colonization-credit accumulation margin",
                pt_native_credit;
                threshold = 0.68,
                min_prob = 0.75,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
            ResilienceGuardrail(
                :connectivity_persistence_margin,
                "Landscape patch connectivity and reduced-extinction buffer",
                pt_conn_buffer;
                threshold = 0.7,
                min_prob = 0.75,
                definition = EcologicalInterfaces.StructuralStabilityResilience()
            ),
        ];
        observable_name = :short_horizon_3yr_kpi,
        baseline = :status_quo_isolated,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :short_3yr_survey,
                "3-year short-horizon richness survey",
                exp_short_3yr
            ),
            ProxyChannelSpec(
                :long_horizon_turnover_monitoring,
                "Multi-decade detection-adjusted turnover monitoring",
                exp_long_turnover
            ),
        ],
        reference_experiment = exp_long_turnover,
        primary_resilience_axis = :native_colonization_credit_margin,
        optimizer = HiGHS.Optimizer
    )

    return (;
        problem = dp_full,
        meu = meu_res,
        minimax_regret = mmr_res,
        evpi = evpi_val,
        evppi_credit,
        evppi_matrix,
        evppi_exotic,
        evsi_short_3yr = evsi_short,
        evsi_long_turnover = evsi_long,
        experiments = (; short_3yr = exp_short_3yr, long_turnover = exp_long_turnover),
        resilience_audit,
    )
end

"""
    run_srs_corridor_colonization_credits(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Case Study 19 (`:srs_corridor_colonization_credits`, category `:published`),
uniting six analytical stages anchored in the 18-year Savannah River Site corridor
experiment (`Damschen2006`, `Damschen2019`):

1. **`connectivity` (`LandscapeConnectivity`):** 5-patch connected vs. isolated block
   networks (`IIC`, `PC`, `dPC`) and hostile-matrix transfer decay.
2. **`monitoring` (`EcologicalMonitoring`):** Detection-adjusted multi-season dynamic
   occupancy reproducing +5% colonization gain and -2% extinction reduction, plus 1-visit
   vs. 3-visit floristic survey mutual information.
3. **`meta_analysis` (`EcologicalMetaAnalysis`):** 10-block REML+HKSJ `escalc(:lnRR)`
   synthesis (~+14% native richness gain) and site-level prediction interval.
4. **`causal_inference` (`EcologicalCausalInference`):** Replicated 10-block MBACI
   treatment contrast, Cinelli–Hazlett OVB & VanderWeele–Ding E-value sensitivity, and
   causal study-design VOI (`ci`, `baci`, `mbaci`, `rct`).
5. **`sensitivity` (`EcologicalSensitivity`):** Sobol/Jansen, PRCC, and
   `compare_sensitivity_vs_voi` contrasting background fire/climate variance against
   evaluation horizon and colonization-credit hazard persistence.
6. **`decision` & `resilience_audit` (`DecisionAnalysis`):** Expected-utility /
   minimax-regret selection across 4 corridor-and-monitoring actions (`evpi`, `evppi`,
   `evsi`) plus [`audit_resilience_side_effects`](@ref) diagnosing 3-year short-horizon
   evaluation myopia.
"""
function run_srs_corridor_colonization_credits(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    scen = srs_corridor_colonization_credits_scenario(; kwargs...)
    spec = scen.spec

    st_conn = _case19_stage_connectivity(scen)
    st_mon = _case19_stage_monitoring(scen, Random.Xoshiro(UInt64(seed) + 19))
    st_meta = _case19_stage_meta(scen)
    st_causal = _case19_stage_causal(scen, Random.Xoshiro(UInt64(seed) + 191))
    st_sens = _case19_stage_sensitivity(scen, Random.Xoshiro(UInt64(seed) + 192))
    st_dec = _case19_stage_decision_and_audit(scen)

    rec_action = _require_choice(st_dec.meu)
    ra = st_dec.resilience_audit

    metrics = Dict{Symbol, Float64}(
        :pc_isolated => st_conn.pc_isolated,
        :pc_connected => st_conn.pc_connected,
        :iic_isolated => st_conn.iic_isolated,
        :iic_connected => st_conn.iic_connected,
        :pc_corridor_lift => st_conn.pc_corridor_lift,
        :dyn_occ_gamma_isolated => st_mon.fit_isolated.gamma[1],
        :dyn_occ_gamma_connected => st_mon.fit_connected.gamma[1],
        :dyn_occ_eps_isolated => st_mon.fit_isolated.epsilon[1],
        :dyn_occ_eps_connected => st_mon.fit_connected.epsilon[1],
        :richness_gain_3yr => st_mon.rel_richness_gain_3yr,
        :richness_gain_horizon => st_mon.rel_richness_gain_horizon,
        :mi_1visit_bits => st_mon.mi_1visit_bits,
        :mi_3visit_bits => st_mon.mi_3visit_bits,
        :meta_lnrr_estimate => st_meta.meta_reml_hksj.mu,
        :meta_pct_richness_gain => st_meta.pct_richness_gain_est,
        :meta_tau2 => st_meta.meta_reml_hksj.tau2,
        :meta_pi_lower => st_meta.prediction_interval.lower,
        :meta_pi_upper => st_meta.prediction_interval.upper,
        :causal_mbaci_estimate => st_causal.mbaci.estimate,
        :causal_mbaci_se => st_causal.mbaci.se,
        :causal_ovb_rv => st_causal.ovb_sensitivity.rv_q,
        :causal_e_value => st_causal.e_value.point,
        :sens_priority_inversion => st_sens.sensitivity_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :evpi => st_dec.evpi,
        :evsi_short_3yr => st_dec.evsi_short_3yr,
        :evsi_long_turnover => st_dec.evsi_long_turnover,
        :audit_coerced_resilience => ra.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => ra.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => ra.shadow_cost_mixed,
        :audit_shadow_cost_pure => ra.shadow_cost_pure,
        :audit_proxy_deficiency => ra.proxy_channels[1].blackwell_deficiency,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => st_dec.evpi,
        :evppi_credit_persistence => st_dec.evppi_credit,
        :evppi_matrix_hostility => st_dec.evppi_matrix,
        :evppi_exotic_risk => st_dec.evppi_exotic,
        :evsi_short_3yr => st_dec.evsi_short_3yr,
        :evsi_long_turnover => st_dec.evsi_long_turnover,
    )

    stages = (;
        scenario = scen,
        connectivity = st_conn,
        monitoring = st_mon,
        meta_analysis = st_meta,
        causal_inference = st_causal,
        sensitivity = st_sens,
        decision = (;
            problem = st_dec.problem,
            meu = st_dec.meu,
            minimax_regret = st_dec.minimax_regret,
            experiments = st_dec.experiments,
        ),
        resilience_audit = ra,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:srs_corridor_colonization_credits, srs_corridor_colonization_credits_spec)
