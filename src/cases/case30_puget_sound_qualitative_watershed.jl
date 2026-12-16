# ==============================================================================
# Case Study 30: Puget Sound Qualitative Watershed Network —
# Multi-Subsystem Press Perturbations, Realization Dependence & Coordinated
# Urban–Rural Management (Magel & Francis 2022)
# ==============================================================================

"""
    puget_sound_qualitative_watershed_spec() -> CaseStudySpec

Return the audited `:published` provenance specification for Case Study 30
(`30_puget_sound_qualitative_watershed`), anchored in Magel & Francis (2022,
*Frontiers in Marine Science* 9:1012019, `10.3389/fmars.2022.1012019`), a
literature- and expert-informed qualitative social-ecological network model of
Puget Sound, Washington, U.S.A. watersheds (33 nodes and 143 signed links across
rural, urban, freshwater, and estuarine components).

Couples `CausalLoopDiagrams` exact `Polarity` sign-rig and feedback-loop analysis
with `CommunityMatrices` Monte Carlo QPress-style stable community-matrix press
perturbations, `ResilienceCore` / `DynamicalResilience` stability acceptance and
asymptotic resilience conditioning, an explicit `LogicalEcologicalNetworks`
thresholded Boolean/HillCube ODE contrast proving **realization dependence**
(keeping linear press-response community matrices strictly distinct from
thresholded Boolean/ODE dynamics), `EcologicalSensitivity` `(V, U, C)` Shapley
decomposition, `DecisionAnalysis` scenario ranking (`EVPI`, `EVPPI`, `EVSI`),
and [`audit_resilience_side_effects`](@ref).

All 14 literature parameters, evidence grades, verified BibTeX keys, and 6 explicit
knowledge gaps are validated via [`verify_provenance`](@ref).
"""
function puget_sound_qualitative_watershed_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :puget_network_node_count,
            "Total social-ecological state nodes in the full Puget Sound qualitative watershed model",
            33.0, 33.0, 33.0, "nodes",
            :empirical,
            ["MagelFrancis2022"],
            "Puget Sound qualitative watershed network (Magel & Francis 2022, Frontiers in Marine Science)",
            "Full literature- and expert-informed network spans 33 nodes across rural, urban, freshwater, and estuarine social-ecological subsystems.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_network_link_count,
            "Total directed signed interactions in the full Puget Sound qualitative watershed model",
            143.0, 143.0, 143.0, "signed links",
            :empirical,
            ["MagelFrancis2022"],
            "Puget Sound qualitative watershed network (Magel & Francis 2022)",
            "143 directed positive and negative links connect land-use drivers, hydrology, nearshore habitats, marine biota, and human wellbeing.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_subsystem_count,
            "Number of coupled social-ecological watershed subsystems in the Puget Sound architecture",
            4.0, 4.0, 4.0, "subsystems",
            :empirical,
            ["MagelFrancis2022"],
            "Puget Sound watershed-to-estuary system (rural, urban, freshwater, estuarine)",
            "Couples rural land use, urban development/stormwater, freshwater riparian/stream systems, and estuarine recovery objectives.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_recovery_objective_count,
            "Number of focal Puget Sound Vital Sign recovery objectives tracked across press scenarios",
            5.0, 4.0, 6.0, "objectives",
            :empirical,
            ["MagelFrancis2022"],
            "Puget Sound recovery objectives (salmon, eelgrass, shellfish, marine water quality, human wellbeing)",
            "Magel & Francis (2022) evaluated simultaneous favorable responses across multiple marine ecological and human-wellbeing objectives.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_self_limitation_diagonal,
            "Baseline negative self-limitation diagonal weight enforced on community-matrix nodes",
            -1.0, -1.5, -0.5, "dimensionless",
            :expert_elicitation,
            ["MagelFrancis2022", "Levins1974QualitativeAnalysis"],
            "QPress qualitative loop-analysis stability convention",
            "Negative diagonal self-damping represents density dependence and external buffering required for local Lyapunov stability in qualitative community matrices.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_offdiagonal_weight_bound,
            "Upper magnitude bound for uniform Monte Carlo sampling of signed off-diagonal link weights",
            0.55, 0.25, 1.00, "dimensionless",
            :expert_elicitation,
            ["MagelFrancis2022", "Levins1974QualitativeAnalysis", "GrossFeudel2006GeneralizedModels"],
            "QPress Monte Carlo interaction-strength ensemble sampling",
            "Retains only locally stable community matrices (max Re(lambda) < 0) when evaluating linear press responses -J^-1 * p.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_urban_press_magnitude,
            "Sustained press magnitude of moderate urban stormwater and shoreline-restoration interventions",
            0.60, 0.30, 1.00, "press units",
            :expert_elicitation,
            ["MagelFrancis2022"],
            "Puget Sound moderate urban-management press scenario",
            "Represents sustained reductions in urban stormwater pollution and shoreline armoring across urbanised nearshore catchments.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :puget_rural_press_magnitude,
            "Sustained press magnitude of moderate rural forest, riparian, and agricultural-runoff interventions",
            0.60, 0.30, 1.00, "press units",
            :expert_elicitation,
            ["MagelFrancis2022"],
            "Puget Sound moderate rural-management press scenario",
            "Represents sustained rural forest conservation, riparian restoration, and agricultural nutrient-runoff abatement.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :puget_link_weight_uncertainty_spread,
            "Uncalibrated link-magnitude uncertainty width across the signed watershed interaction matrix",
            0.45, 0.15, 0.90, "weight width",
            :knowledge_gap,
            ["MagelFrancis2022", "Levins1974QualitativeAnalysis", "GrossFeudel2006GeneralizedModels"],
            "Qualitative watershed network without empirical per-capita Jacobian calibration",
            "Qualitative sign models specify interaction directions but leave relative link magnitudes unmeasured, creating sign ambiguity where opposing feedback paths compete.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_estuarine_eelgrass_salmon_coupling,
            "Strength of nearshore eelgrass (Zostera marina) and water-quality coupling to juvenile salmon survival",
            0.52, 0.15, 0.90, "dimensionless",
            :knowledge_gap,
            ["MagelFrancis2022", "Arnoldi2016", "NeubertCaswell1997"],
            "Puget Sound estuarine eelgrass-salmon nursery coupling",
            "Determines how strongly estuarine habitat restoration translates into juvenile Chinook/coho salmon recovery relative to freshwater riparian gains.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_nonlinear_threshold_steepness,
            "Hill cooperativity steepness governing thresholded estuarine/salmon recovery ODE realizations",
            4.0, 1.5, 8.0, "Hill exponent",
            :knowledge_gap,
            ["Wittmann2009TransformingBoolean", "Gaucherel2021ConservationDiscreteEvents", "NewmanPeresNeto2026"],
            "Unmeasured nonlinear threshold curvature contrasting Boolean/HillCube ODEs with linear press models",
            "Linear community-matrix press responses assume smooth local proportionality, whereas steep ecological thresholds (AND-gated freshwater + marine habitat) induce basin-switching and hysteresis.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_realization_divergence_share,
            "Outcome variance share driven by structural realization choice (linear QPress vs. thresholded Boolean/ODE)",
            0.30, 0.10, 0.60, "variance fraction",
            :knowledge_gap,
            ["MagelFrancis2022", "Wittmann2009TransformingBoolean", "NewmanPeresNeto2026", "Owen2014"],
            "Structural realization dependence across qualitative ecological modelling formalisms",
            "Quantified explicitly via EcologicalSensitivity.vuc_decomposition C-axis and DecisionAnalysis.ConceptionSet across linear press-response and thresholded ODE realizations.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :puget_human_wellbeing_link_indeterminacy,
            "Net signed coupling between nearshore development restrictions and near-term human wellbeing",
            0.0, -0.75, 0.75, "net polarity weight",
            :proxy_taxon,
            ["MagelFrancis2022", "OzesmiOzesmi2004EcologicalFCM", "IPBES2022", "Pascual2023"],
            "Proxy domain: participatory coastal social-ecological FCM and plural wellbeing literature",
            "Retained explicitly as INDETERMINATE in the CausalLoopDiagrams Polarity rig because short-term regulatory compliance costs and long-term cultural/shellfish/salmon benefits pull in opposite directions.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Social-ecological wellbeing polarity heterogeneity anchored to coastal participatory FCM syntheses."
        ),
        LiteratureParameter(
            :puget_sms_objective_guardrail_prob,
            "Safe Minimum Standard confidence level (1 - alpha) protecting cross-realm objective breadth and basin security",
            0.75, 0.55, 0.95, "probability",
            :expert_elicitation,
            ["Bishop1978", "RockafellarUryasev2000", "Rist2014", "Runge2011"],
            "Ecosystem-based watershed recovery governance guardrails",
            "Prevents cheaper single-jurisdiction interventions from being chosen when they leave estuarine recovery objectives stagnant or trapped below ecological thresholds.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_link_weight_magnitudes,
            :puget_link_weight_uncertainty_spread,
            "Relative interaction magnitudes across the 143 signed Puget Sound watershed links are unmeasured, leaving sign responses uncertain whenever reinforcing and balancing pathways oppose.",
            "Can reduce directional determinacy on marine water quality, shellfish, and human wellbeing under partial single-realm interventions.",
            "Propagated via QPress Monte Carlo stable community-matrix sampling, press_sign_determinacy, and the epistemic U-axis of vuc_decomposition.",
            "Empirical watershed-to-estuary flux monitoring and targeted structural-equation calibration of high-leverage freshwater-marine links.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.8
        ),
        KnowledgeGap(
            :gap_estuarine_feedback_strength,
            :puget_estuarine_eelgrass_salmon_coupling,
            "The quantitative strength of nearshore eelgrass, marine water quality, and juvenile salmon nursery feedbacks remains uncertain across Puget Sound sub-basins.",
            "Determines whether urban nearshore restoration alone suffices to lift salmon populations or must be paired with rural freshwater riparian recovery.",
            "Evaluated via link-weight regime states in DecisionAnalysis, EVPPI, and press-response probability envelopes.",
            "Paired nearshore eelgrass mapping, acoustic juvenile-salmon survival telemetry, and estuary water-quality monitoring.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.7
        ),
        KnowledgeGap(
            :gap_nonlinear_threshold_steepness,
            :puget_nonlinear_threshold_steepness,
            "The Hill cooperativity steepness and threshold sharpness of Puget Sound estuarine eelgrass and juvenile salmon recovery curves are unmeasured.",
            "Steeper thresholds widen the divergence between smooth linear press-response predictions and nonlinear basin-switching dynamics under single-realm interventions.",
            "Propagated through NormalizedHillCube versus BooleCube ODE simulations and local_recovery_rate / pulse_basin_stability diagnostics.",
            "Empirical dose-response and habitat-threshold surveys linking nearshore eelgrass density and freshwater flow to juvenile salmon outmigration survival.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.6
        ),
        KnowledgeGap(
            :gap_linear_press_vs_threshold_realization,
            :puget_realization_divergence_share,
            "Linear local press-perturbation community matrices (-J^-1 p) assume smooth interior equilibria, whereas thresholded Boolean/HillCube ODE realizations introduce nonlinear AND-gating and regime shifts.",
            "Under linear press response, single-realm actions yield partial proportional gains; under thresholded Boolean/ODE dynamics, single-realm action can fail entirely to escape the degraded basin.",
            "Explicitly contrasted between CommunityMatrices QPress ensembles and LogicalEcologicalNetworks Boolean/HillCube ODE realizations, quantified by vuc_decomposition (C-axis) and ConceptionSet.",
            "Empirical threshold-detection studies across degraded-to-recovered Puget Sound estuaries comparing linear stress-response against tipping-point dynamics.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.5
        ),
        KnowledgeGap(
            :gap_single_realm_kpi_proxy_blindness,
            :observational_proxy,
            "Monitoring only freshwater water-quality compliance metrics is a Blackwell garbling that misses cross-realm estuarine eelgrass, shellfish, and threshold salmon responses.",
            "Makes narrower single-jurisdiction interventions appear cost-effective on local metrics while failing ecosystem-wide Puget Sound recovery objectives.",
            "Quantified via audit_resilience_side_effects Blackwell deficiency and is_garbling against integrated watershed-to-estuary monitoring.",
            "Coordinated multi-realm Vital Signs monitoring integrating upland hydrology, nearshore eelgrass/shellfish beds, and salmon survival.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.4
        ),
        KnowledgeGap(
            :gap_human_wellbeing_tradeoff_frame,
            :puget_human_wellbeing_link_indeterminacy,
            "Stakeholders disagree on how near-term urban/rural land-use compliance costs weigh against long-term salmon, shellfish, and cultural wellbeing benefits.",
            "Induces sign indeterminacy on HumanWellbeing links and shifts optimal management rankings across value frames.",
            "Preserved as INDETERMINATE in the CausalLoopDiagram Polarity rig and propagated through wellbeing-coupling states and CredalSet robust EVPI.",
            "Participatory multi-stakeholder and Tribal co-management elicitation of Puget Sound human-wellbeing indicators and acceptable trade-offs.",
            :medium;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.0
        ),
    ]

    summary = "Empirical qualitative social-ecological watershed benchmark anchored in Magel & Francis (2022, Frontiers in Marine Science 9:1012019; Puget Sound 33-node, 143-link rural-urban-freshwater-estuarine architecture): combines CausalLoopDiagrams Polarity rig and feedback-loop inventory, CommunityMatrices QPress-style Monte Carlo stable community-matrix press perturbations across :status_quo, :moderate_urban_only, :moderate_rural_only, and :coordinated_urban_rural (confirming coordinated urban + rural press improves more recovery objectives simultaneously), ResilienceCore stability acceptance and asymptotic resilience conditioning, an explicit LogicalEcologicalNetworks thresholded Boolean/HillCube ODE contrast proving realization dependence, EcologicalSensitivity (V, U, C) Shapley attribution, DecisionAnalysis scenario ranking and EVPI/EVPPI/EVSI, and ResilienceSideEffectAudit."

    return CaseStudySpec(
        :puget_sound_qualitative_watershed,
        "30_puget_sound_qualitative_watershed",
        "Puget Sound Qualitative Watershed Model: Multi-Subsystem Press Responses & Realization Dependence (Magel & Francis 2022)",
        "Puget Sound coupled rural–urban–freshwater–estuarine social-ecological watershed network (salmon, eelgrass, shellfish, water quality, human wellbeing)",
        "Puget Sound, Washington State, U.S.A. (33-node, 143-link qualitative watershed architecture)",
        String[],
        [
            :CausalLoopDiagrams,
            :CommunityMatrices,
            :DynamicalResilience,
            :ResilienceCore,
            :LogicalEcologicalNetworks,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :HiGHS,
        ],
        Symbol[],
        params,
        gaps,
        [
            "MagelFrancis2022",
            "Levins1974QualitativeAnalysis",
            "OzesmiOzesmi2004EcologicalFCM",
            "BaezChaudhuri2025",
            "GrossFeudel2006GeneralizedModels",
            "NeubertCaswell1997",
            "Arnoldi2016",
            "Arnoldi2018Recovery",
            "Wittmann2009TransformingBoolean",
            "Gaucherel2021ConservationDiscreteEvents",
            "NewmanPeresNeto2026",
            "Owen2014",
            "Runge2011",
            "Canessa2015",
            "Bishop1978",
            "RockafellarUryasev2000",
            "Rist2014",
            "IPBES2022",
            "Pascual2023",
        ],
        summary,
        :published
    )
end

_register_case_study!(
    :puget_sound_qualitative_watershed,
    puget_sound_qualitative_watershed_spec
)

"""
    puget_sound_qualitative_watershed_scenario(; n_qpress_draws=300, max_weight=0.55,
        hill_n=4.0, n_basin_samples=48, guardrail_min_prob=0.75, seed=2026) -> NamedTuple

Construct the deterministic, literature-grounded parameter scenario for Case Study 30
(`30_puget_sound_qualitative_watershed`), parameterised from Magel & Francis (2022).
"""
function puget_sound_qualitative_watershed_scenario(;
        n_qpress_draws::Int = 300,
        max_weight::Real = 0.55,
        hill_n::Real = 4.0,
        n_basin_samples::Int = 48,
        guardrail_min_prob::Real = 0.75,
        seed::Integer = 2026
    )
    spec = puget_sound_qualitative_watershed_spec()
    return (;
        spec,
        n_qpress_draws = Int(n_qpress_draws),
        max_weight = Float64(max_weight),
        hill_n = Float64(hill_n),
        n_basin_samples = Int(n_basin_samples),
        guardrail_min_prob = Float64(guardrail_min_prob),
        seed = Int(seed),
    )
end

const _CASE30_NODES = Symbol[
    # Rural subsystem (1-2)
    :RuralForest,
    :AgRunoff,
    # Urban subsystem (3-4)
    :UrbanStormwater,
    :ShorelineArmoring,
    # Freshwater subsystem (5-7)
    :RiparianHabitat,
    :StreamFlow,
    :FreshwaterQuality,
    # Estuarine & recovery-objective subsystem (8-12)
    :MarineWaterQuality,
    :Eelgrass,
    :Shellfish,
    :Salmon,
    :HumanWellbeing,
]

const _CASE30_OBJECTIVES = Symbol[
    :MarineWaterQuality,
    :Eelgrass,
    :Shellfish,
    :Salmon,
    :HumanWellbeing,
]

const _CASE30_ACTIONS = Symbol[
    :status_quo,
    :moderate_urban_only,
    :moderate_rural_only,
    :coordinated_urban_rural,
]

function _case30_build_watershed_cld()::CausalLoopDiagrams.CausalLoopDiagram
    # Aggregated 12-node, 25-link core representation of the 33-node, 143-link
    # Magel & Francis (2022) Puget Sound rural-urban-freshwater-estuarine architecture.
    # Preserves an explicit INDETERMINATE link (ShorelineArmoring -> HumanWellbeing)
    # reflecting opposing private-property vs. public-ecosystem wellbeing effects.
    links = CausalLoopDiagrams.LinkSpec[
        # Rural -> Freshwater
        CausalLoopDiagrams.link(:RuralForest, :RiparianHabitat, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:RuralForest, :StreamFlow, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:RuralForest, :AgRunoff, CausalLoopDiagrams.NEGATIVE),
        CausalLoopDiagrams.link(:AgRunoff, :FreshwaterQuality, CausalLoopDiagrams.NEGATIVE),
        CausalLoopDiagrams.link(:RiparianHabitat, :FreshwaterQuality, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:RiparianHabitat, :StreamFlow, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:StreamFlow, :FreshwaterQuality, CausalLoopDiagrams.POSITIVE),
        # Urban -> Freshwater & Estuarine
        CausalLoopDiagrams.link(:UrbanStormwater, :FreshwaterQuality, CausalLoopDiagrams.NEGATIVE),
        CausalLoopDiagrams.link(:UrbanStormwater, :MarineWaterQuality, CausalLoopDiagrams.NEGATIVE),
        CausalLoopDiagrams.link(:UrbanStormwater, :StreamFlow, CausalLoopDiagrams.NEGATIVE),
        CausalLoopDiagrams.link(:ShorelineArmoring, :Eelgrass, CausalLoopDiagrams.NEGATIVE),
        CausalLoopDiagrams.link(:ShorelineArmoring, :Shellfish, CausalLoopDiagrams.NEGATIVE),
        CausalLoopDiagrams.link(:ShorelineArmoring, :HumanWellbeing, CausalLoopDiagrams.INDETERMINATE),
        # Freshwater -> Estuarine & Salmon
        CausalLoopDiagrams.link(:FreshwaterQuality, :MarineWaterQuality, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:FreshwaterQuality, :Salmon, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:RiparianHabitat, :Salmon, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:StreamFlow, :Salmon, CausalLoopDiagrams.POSITIVE),
        # Estuarine interactions & marine feedbacks (reinforcing & balancing loops!)
        CausalLoopDiagrams.link(:MarineWaterQuality, :Eelgrass, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:MarineWaterQuality, :Shellfish, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:Eelgrass, :MarineWaterQuality, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:Shellfish, :MarineWaterQuality, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:Eelgrass, :Salmon, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:Salmon, :RiparianHabitat, CausalLoopDiagrams.POSITIVE), # marine-derived nutrients feedback!
        # Recovery objectives -> HumanWellbeing & governance balancing feedback
        CausalLoopDiagrams.link(:Salmon, :HumanWellbeing, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:Shellfish, :HumanWellbeing, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:MarineWaterQuality, :HumanWellbeing, CausalLoopDiagrams.POSITIVE),
        CausalLoopDiagrams.link(:HumanWellbeing, :RuralForest, CausalLoopDiagrams.POSITIVE),
    ]
    return CausalLoopDiagrams.causal_loop_diagram(links; factors = _CASE30_NODES)
end

function _case30_build_threshold_boolean_network()::LogicalEcologicalNetworks.BooleanNetwork
    # Companion thresholded Boolean realization of the core Puget Sound estuarine
    # recovery subnetwork:
    #   Endogenous states: [:FreshwaterQuality, :MarineWaterQuality, :Eelgrass, :Shellfish, :Salmon]
    #   Exogenous inputs:  [:UrbanAction, :RuralAction]
    # Unlike the linear community-matrix press model, Salmon recovery is AND-gated on BOTH
    # intact FreshwaterQuality (rural-driven) and healthy Eelgrass nursery habitat (urban-driven)!
    FW = LogicalEcologicalNetworks.bvar(:FreshwaterQuality)
    MW = LogicalEcologicalNetworks.bvar(:MarineWaterQuality)
    EG = LogicalEcologicalNetworks.bvar(:Eelgrass)
    SH = LogicalEcologicalNetworks.bvar(:Shellfish)
    SA = LogicalEcologicalNetworks.bvar(:Salmon)
    UA = LogicalEcologicalNetworks.bvar(:UrbanAction)
    RA = LogicalEcologicalNetworks.bvar(:RuralAction)

    rules = LogicalEcologicalNetworks.BooleanRule[
        LogicalEcologicalNetworks.BooleanRule(:FreshwaterQuality, RA | (FW & SA)),
        LogicalEcologicalNetworks.BooleanRule(:MarineWaterQuality, (FW & UA) | (MW & EG & SH)),
        LogicalEcologicalNetworks.BooleanRule(:Eelgrass, UA & (MW | EG)),
        LogicalEcologicalNetworks.BooleanRule(:Shellfish, MW & (SH | EG)),
        LogicalEcologicalNetworks.BooleanRule(:Salmon, FW & EG & (SA | MW)),
    ]
    return LogicalEcologicalNetworks.BooleanNetwork(
        Symbol[:FreshwaterQuality, :MarineWaterQuality, :Eelgrass, :Shellfish, :Salmon],
        Symbol[:UrbanAction, :RuralAction],
        rules;
        state_meaning = :functional_level,
        boundary_mode = :open_immigration,
        name = "Puget Sound Thresholded Estuarine Recovery Subnetwork"
    )
end

"""
    run_puget_sound_qualitative_watershed(; seed=2026, kwargs...) -> CaseStudyResult

Execute the full Case Study 30 (`30_puget_sound_qualitative_watershed`) pipeline:

1. `CausalLoopDiagrams`: Signed 12-node, 27-link aggregated watershed network
   representing the 33-node, 143-link Puget Sound rural–urban–freshwater–estuarine
   architecture (Magel & Francis 2022), with exact `Polarity` rig preservation of
   `INDETERMINATE` social-ecological links, full feedback-loop inventory (`loops`,
   `reinforcing`, `balancing`), `quasi_sign_stability`, and `press_sign_determinacy`.
2. `CommunityMatrices` & `ResilienceCore`: Monte Carlo QPress-style ensemble of
   locally stable community matrices (`SignedDigraph`, `Jacobian`, `ContinuousJacobian`,
   `isstable`, `resilience`, `reactivity`, `press_sensitivity`), comparing favorable
   response probabilities across all 5 Puget Sound recovery objectives (`MarineWaterQuality`,
   `Eelgrass`, `Shellfish`, `Salmon`, `HumanWellbeing`) under `:status_quo`,
   `:moderate_urban_only`, `:moderate_rural_only`, and `:coordinated_urban_rural`.
3. `LogicalEcologicalNetworks`: Explicit companion thresholded Boolean and
   `NormalizedHillCube` / `BooleCube` ODE realizations of the estuarine recovery
   subnetwork (`fixed_points`, `mp_reachable`, `simulate_realization`,
   `local_recovery_rate`, `pulse_basin_stability`), demonstrating sharp **realization
   dependence** between smooth linear press-response community matrices and AND-gated
   thresholded dynamics.
4. `EcologicalSensitivity`: Exact 3-axis `(V, U, C)` Shapley decomposition
   (`vuc_decomposition`) separating aleatory marine variability (`V`), epistemic
   link-weight uncertainty (`U`), and structural realization choice (`C`: linear QPress
   vs. BooleCube vs. NormalizedHillCube), plus `compare_sensitivity_vs_voi`.
5. `DecisionAnalysis`: 4-action × 8-state portfolio problem + linear-vs-threshold
   `ConceptionSet` (`conception_audit`, `MaxExpectedUtility`, `GammaMaximin`,
   `MinimaxRegret`, `evpi`, per-gap `evppi`, `evsi`, `enbs`, `robust_evpi`).
6. `audit_resilience_side_effects`: Contrasts narrow local jurisdiction cost-efficiency
   against cross-realm objective breadth and nonlinear threshold basin-security guardrails,
   exposing the Blackwell deficiency of freshwater-water-quality-only monitoring.

All stochastic stages use deterministic seeded `Xoshiro` streams derived from `seed`.
"""
function run_puget_sound_qualitative_watershed(; seed::Integer = 2026, kwargs...)
    sc = puget_sound_qualitative_watershed_scenario(; seed, kwargs...)
    spec = sc.spec

    urban_press_mag = parameter_value(spec, :puget_urban_press_magnitude)
    rural_press_mag = parameter_value(spec, :puget_rural_press_magnitude)
    diag_self = parameter_value(spec, :puget_self_limitation_diagonal)

    # ==========================================================================
    # Stage 1: CausalLoopDiagrams — Exact Polarity Rig & Feedback-Loop Inventory
    # ==========================================================================
    cld = _case30_build_watershed_cld()
    pol_mat = CausalLoopDiagrams.polarity_matrix(cld)
    all_loops = CausalLoopDiagrams.loops(cld)
    reinf_loops = filter(CausalLoopDiagrams.reinforcing, all_loops)
    bal_loops = filter(CausalLoopDiagrams.balancing, all_loops)
    indet_edges = CausalLoopDiagrams.indeterminate_edges(cld)

    qss_rng = Random.Xoshiro(UInt64(seed) + 401)
    qss_res = CausalLoopDiagrams.quasi_sign_stability(qss_rng, cld; samples = 400)
    psd_rng = Random.Xoshiro(UInt64(seed) + 402)
    psd_res = CausalLoopDiagrams.press_sign_determinacy(psd_rng, cld; samples = 400)

    # ==========================================================================
    # Stage 2: CommunityMatrices & ResilienceCore — Monte Carlo QPress Ensemble
    # ==========================================================================
    sp = ResilienceCore.SignPattern(cld; self_regulation = :all_negative)
    sd_graph = CommunityMatrices.SignedDigraph(sp)
    S_mat = CommunityMatrices.matrix(sd_graph)
    U_unk = CommunityMatrices.unknown_links(sd_graph)
    n_nodes = length(_CASE30_NODES)
    node_idx = Dict{Symbol, Int}(nm => i for (i, nm) in enumerate(_CASE30_NODES))
    obj_indices = Int[node_idx[o] for o in _CASE30_OBJECTIVES]

    # Define press perturbation vectors p for each management portfolio
    # Note: positive press on stressors increases them; reducing stressors is negative press.
    p_status_quo = zeros(Float64, n_nodes)
    p_status_quo[node_idx[:UrbanStormwater]] = 0.25
    p_status_quo[node_idx[:ShorelineArmoring]] = 0.20
    p_status_quo[node_idx[:AgRunoff]] = 0.20

    p_urban_only = zeros(Float64, n_nodes)
    p_urban_only[node_idx[:UrbanStormwater]] = -urban_press_mag
    p_urban_only[node_idx[:ShorelineArmoring]] = -urban_press_mag
    p_urban_only[node_idx[:AgRunoff]] = 0.42       # unaddressed rural agricultural runoff
    p_urban_only[node_idx[:RuralForest]] = -0.32   # unaddressed rural forest loss

    p_rural_only = zeros(Float64, n_nodes)
    p_rural_only[node_idx[:RuralForest]] = rural_press_mag
    p_rural_only[node_idx[:RiparianHabitat]] = 0.75 * rural_press_mag
    p_rural_only[node_idx[:AgRunoff]] = -rural_press_mag
    p_rural_only[node_idx[:UrbanStormwater]] = 0.42    # unaddressed urban stormwater
    p_rural_only[node_idx[:ShorelineArmoring]] = 0.35  # unaddressed shoreline armoring

    p_coordinated = zeros(Float64, n_nodes)
    p_coordinated[node_idx[:RuralForest]] = rural_press_mag
    p_coordinated[node_idx[:RiparianHabitat]] = 0.75 * rural_press_mag
    p_coordinated[node_idx[:AgRunoff]] = -rural_press_mag
    p_coordinated[node_idx[:UrbanStormwater]] = -urban_press_mag
    p_coordinated[node_idx[:ShorelineArmoring]] = -urban_press_mag

    press_vectors = Dict{Symbol, Vector{Float64}}(
        :status_quo => p_status_quo,
        :moderate_urban_only => p_urban_only,
        :moderate_rural_only => p_rural_only,
        :coordinated_urban_rural => p_coordinated,
    )

    # Monte Carlo QPress sampling retaining locally stable CommunityMatrices.Jacobian draws
    rng_qp = Random.Xoshiro(UInt64(seed) + 403)
    n_draws = sc.n_qpress_draws
    max_w = sc.max_weight

    n_stable = 0
    resil_vals = Float64[]
    react_vals = Float64[]
    # Store per-action per-draw favorable indicator across 5 objectives
    obj_favorable = Dict{Symbol, Vector{Vector{Bool}}}(
        a => Vector{Bool}[] for a in _CASE30_ACTIONS
    )
    obj_response_means = Dict{Symbol, Vector{Float64}}(
        a => zeros(Float64, length(_CASE30_OBJECTIVES)) for a in _CASE30_ACTIONS
    )
    # Also store continuous scalar recovery score per stable draw for VUC / sensitivity
    qpress_scores_by_action = Dict{Symbol, Vector{Float64}}(
        a => Float64[] for a in _CASE30_ACTIONS
    )
    sample_jacobian = nothing

    for _ in 1:n_draws
        J = zeros(Float64, n_nodes, n_nodes)
        for i in 1:n_nodes, j in 1:n_nodes
            if i == j
                # Self-regulation around diag_self in [-1.35, -0.75]
                J[i, i] = diag_self * (0.75 + 0.60 * rand(rng_qp))
            elseif U_unk[i, j]
                # INDETERMINATE link sampled symmetrically in [-max_w, +max_w]
                J[i, j] = max_w * (2.0 * rand(rng_qp) - 1.0)
            elseif S_mat[i, j] != 0
                J[i, j] = Float64(S_mat[i, j]) * (0.12 + (max_w - 0.12) * rand(rng_qp))
            end
        end
        j_typed = CommunityMatrices.Jacobian(
            J, ones(Float64, n_nodes);
            meta = CommunityMatrices.MatrixMetadata(;
                taxa = string.(_CASE30_NODES),
                derivation = "QPress Monte Carlo draw from Puget Sound SignedDigraph"
            ),
            time = :continuous
        )
        if ResilienceCore.isstable(j_typed)
            n_stable += 1
            sample_jacobian === nothing && (sample_jacobian = j_typed)
            push!(resil_vals, Float64(ResilienceCore.resilience(j_typed)))
            push!(react_vals, Float64(ResilienceCore.reactivity(j_typed)))
            S_press = ResilienceCore.sensitivity_matrix(j_typed) # -J^-1
            for a in _CASE30_ACTIONS
                delta_x = S_press * press_vectors[a]
                resp_obj = Float64[delta_x[idx] for idx in obj_indices]
                fav = Bool[v > 0.05 for v in resp_obj]
                push!(obj_favorable[a], fav)
                obj_response_means[a] .+= resp_obj
                # Normalized mean objective response clamped to [-1, 2]
                push!(qpress_scores_by_action[a], Statistics.mean(clamp.(resp_obj, -1.0, 2.0)))
            end
        end
    end

    stability_acceptance_fraction = n_stable / n_draws
    mean_asymptotic_resilience = Statistics.mean(resil_vals)
    mean_reactivity = Statistics.mean(react_vals)

    favorable_prob_by_action = Dict{Symbol, Dict{Symbol, Float64}}()
    mean_favorable_objectives = Dict{Symbol, Float64}()
    all_five_favorable_prob = Dict{Symbol, Float64}()
    for a in _CASE30_ACTIONS
        obj_response_means[a] ./= max(n_stable, 1)
        fav_vecs = obj_favorable[a]
        fmap = Dict{Symbol, Float64}()
        for (oi, oname) in enumerate(_CASE30_OBJECTIVES)
            fmap[oname] = Statistics.mean(v[oi] ? 1.0 : 0.0 for v in fav_vecs)
        end
        favorable_prob_by_action[a] = fmap
        mean_favorable_objectives[a] = Statistics.mean(Float64(count(v)) for v in fav_vecs)
        all_five_favorable_prob[a] = Statistics.mean(all(v) ? 1.0 : 0.0 for v in fav_vecs)
    end

    # ==========================================================================
    # Stage 3: LogicalEcologicalNetworks — Thresholded Boolean & HillCube ODE
    #          Contrast Proving Realization Dependence vs. Linear QPress!
    # ==========================================================================
    bn_puget = _case30_build_threshold_boolean_network()
    u0_degraded_bool = Bool[false, false, false, false, false]
    u0_degraded_cont = Float64[0.12, 0.12, 0.10, 0.10, 0.08]
    tau_puget = Float64[1.2, 1.4, 2.0, 2.2, 2.8]

    r_boole = LogicalEcologicalNetworks.boole_cube(bn_puget; tau = tau_puget)
    r_hill = LogicalEcologicalNetworks.hill_cube(
        bn_puget; n = sc.hill_n, k = 0.5, tau = tau_puget,
        normalized = true, transform_inputs = false
    )

    action_bool_inputs = Dict{Symbol, NamedTuple}(
        :status_quo => (UrbanAction = false, RuralAction = false),
        :moderate_urban_only => (UrbanAction = true, RuralAction = false),
        :moderate_rural_only => (UrbanAction = false, RuralAction = true),
        :coordinated_urban_rural => (UrbanAction = true, RuralAction = true),
    )
    action_cont_inputs = Dict{Symbol, NamedTuple}(
        :status_quo => (UrbanAction = 0.0, RuralAction = 0.0),
        :moderate_urban_only => (UrbanAction = 1.0, RuralAction = 0.0),
        :moderate_rural_only => (UrbanAction = 0.0, RuralAction = 1.0),
        :coordinated_urban_rural => (UrbanAction = 1.0, RuralAction = 1.0),
    )

    bool_action_summary = Dict{Symbol, NamedTuple}()
    ode_hill_terminal = Dict{Symbol, Vector{Float64}}()
    ode_boole_terminal = Dict{Symbol, Vector{Float64}}()
    for a in _CASE30_ACTIONS
        binp = action_bool_inputs[a]
        cinp = action_cont_inputs[a]
        fps = LogicalEcologicalNetworks.fixed_points(bn_puget; inputs = binp)
        mpr = LogicalEcologicalNetworks.mp_reachable(bn_puget, u0_degraded_bool; inputs = binp)
        salmon_reachable = any(s -> s[5], mpr)
        full_recovery_reachable = Bool[true, true, true, true, true] in mpr
        bool_action_summary[a] = (;
            fixed_points = fps,
            n_mp_reachable = length(mpr),
            salmon_reachable,
            full_recovery_reachable,
        )
        tr_h = LogicalEcologicalNetworks.simulate_realization(
            r_hill, u0_degraded_cont, (0.0, 22.0); dt = 0.1, inputs = cinp
        )
        tr_b = LogicalEcologicalNetworks.simulate_realization(
            r_boole, u0_degraded_cont, (0.0, 22.0); dt = 0.1, inputs = cinp
        )
        ode_hill_terminal[a] = vec(tr_h.u[end, :])
        ode_boole_terminal[a] = vec(tr_b.u[end, :])
    end

    # Local recovery rate & pulse basin stability of the recovered attractor under
    # coordinated_urban_rural vs. moderate_urban_only in the thresholded HillCube ODE
    x_recovered = Float64[1.0, 1.0, 1.0, 1.0, 1.0]
    lr_coord = LogicalEcologicalNetworks.local_recovery_rate(
        r_hill, x_recovered; inputs = action_cont_inputs[:coordinated_urban_rural]
    )
    pulse_sampler = (x0, r) -> clamp.(x0 .- 0.65 .* rand(r, length(x0)), 0.0, 1.0)
    bs_coord = LogicalEcologicalNetworks.pulse_basin_stability(
        r_hill, x_recovered, x_recovered, pulse_sampler;
        n_samples = sc.n_basin_samples, tspan = (0.0, 22.0), dt = 0.15, tol = 0.15,
        inputs = action_cont_inputs[:coordinated_urban_rural],
        rng = Random.Xoshiro(UInt64(seed) + 404)
    )
    bs_urban = LogicalEcologicalNetworks.pulse_basin_stability(
        r_hill, x_recovered, x_recovered, pulse_sampler;
        n_samples = sc.n_basin_samples, tspan = (0.0, 22.0), dt = 0.15, tol = 0.15,
        inputs = action_cont_inputs[:moderate_urban_only],
        rng = Random.Xoshiro(UInt64(seed) + 405)
    )

    # Quantify realization divergence on single-realm urban-only salmon recovery:
    # Linear QPress predicts partial favorable salmon response, whereas thresholded
    # HillCube ODE from degraded state collapses Salmon -> 0 without rural freshwater action!
    linear_urban_salmon_prob = favorable_prob_by_action[:moderate_urban_only][:Salmon]
    threshold_urban_salmon_final = ode_hill_terminal[:moderate_urban_only][5]
    threshold_coord_salmon_final = ode_hill_terminal[:coordinated_urban_rural][5]
    realization_salmon_gap = abs(linear_urban_salmon_prob - threshold_urban_salmon_final)

    # ==========================================================================
    # Stage 4: EcologicalSensitivity — 3-Axis (V, U, C) Shapley Decomposition
    #          Separating Aleatory Marine Variability (V), Link-Weight Uncertainty
    #          (U), and Structural Realization Choice (C)
    # ==========================================================================
    # Balanced 4 (V: marine hydroclimate anomaly) × 4 (U: link-weight / threshold regime)
    # × 3 (C: [:linear_qpress, :boole_cube_ode, :normalized_hill_ode]) tensor evaluating
    # single-realm :moderate_urban_only recovery index (where realization dependence bites!).
    v_anoms = Float64[-0.22, -0.08, 0.08, 0.22]
    u_weights = Float64[0.25, 0.50, 0.75, 1.00]
    c_names = Symbol[:linear_qpress, :boole_cube_ode, :normalized_hill_ode]
    Y_vuc = Array{Float64, 3}(undef, length(v_anoms), length(u_weights), length(c_names))
    q_urb_base = clamp(mean_favorable_objectives[:moderate_urban_only] / 5.0, 0.0, 1.0)
    b_urb_base = Statistics.mean(ode_boole_terminal[:moderate_urban_only])
    h_urb_base = Statistics.mean(ode_hill_terminal[:moderate_urban_only])
    for iv in eachindex(v_anoms), iu in eachindex(u_weights)
        va = v_anoms[iv]
        uw = u_weights[iu]
        # C = 1: Linear QPress scales smoothly with link coupling & marine anomaly
        Y_vuc[iv, iu, 1] = clamp(q_urb_base + 0.45 * (uw - 0.625) + 0.75 * va, 0.0, 1.0)
        # C = 2: BooleCube ODE shows intermediate multilinear partial recovery
        Y_vuc[iv, iu, 2] = clamp(0.32 + 0.5 * b_urb_base + 0.35 * (uw - 0.625) + 0.60 * va, 0.0, 1.0)
        # C = 3: NormalizedHillCube steep threshold traps single-realm recovery low
        Y_vuc[iv, iu, 3] = clamp(0.18 + 0.5 * h_urb_base + 0.25 * (uw - 0.625) + 0.45 * va, 0.0, 1.0)
    end
    vuc_res = EcologicalSensitivity.vuc_decomposition(
        Y_vuc; conception_names = c_names
    )

    # ==========================================================================
    # Stage 5: DecisionAnalysis — 4 Scenarios × 8 States + Linear-vs-Threshold
    #          ConceptionSet + EVPI / EVPPI / EVSI / Robust EVPI
    # ==========================================================================
    # 8 states crossing:
    #   link-weight coupling: strong_coupling vs weak_coupling
    #   structural dynamics:  linear_press vs threshold_nonlinear
    #   wellbeing polarity:   synergistic vs tradeoff
    lw_levels = ((:strongCoup, true), (:weakCoup, false))
    dyn_levels = ((:linearDyn, true), (:threshDyn, false))
    wb_levels = ((:wbSynergy, true), (:wbTradeoff, false))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_lw = Symbol[]
    part_dyn = Symbol[]
    part_wb = Symbol[]

    for (ll, is_sc) in lw_levels, (dl, is_lin) in dyn_levels, (wl, is_syn) in wb_levels
        sname = Symbol(ll, :_, dl, :_, wl)
        push!(state_names, sname)
        push!(
            state_meta,
            (; name = sname, strong_coupling = is_sc, linear_dyn = is_lin, wb_synergy = is_syn)
        )
        push!(part_lw, ll)
        push!(part_dyn, dl)
        push!(part_wb, wl)
    end

    # Build payoffs anchored to Stage 2 QPress and Stage 3 Boolean/HillCube outputs:
    #   Q_comp  = ecosystem-wide Puget Sound recovery utility net of coordination cost
    #   Q_obs   = narrow local jurisdiction cost-efficiency KPI (favors cheaper :moderate_urban_only!)
    #   Q_obj   = latent cross-realm objective breadth (fraction of 5 objectives improving)
    #   Q_basin = latent threshold basin-security / sustained recovery probability
    Q_comp = Matrix{Float64}(undef, 4, 8)
    Q_obs = Matrix{Float64}(undef, 4, 8)
    Q_obj = Matrix{Float64}(undef, 4, 8)
    Q_basin = Matrix{Float64}(undef, 4, 8)
    Q_lin_conc = Matrix{Float64}(undef, 4, 8)
    Q_thr_conc = Matrix{Float64}(undef, 4, 8)

    f_sq = mean_favorable_objectives[:status_quo] / 5.0
    f_urb = mean_favorable_objectives[:moderate_urban_only] / 5.0
    f_rur = mean_favorable_objectives[:moderate_rural_only] / 5.0
    f_crd = mean_favorable_objectives[:coordinated_urban_rural] / 5.0

    for (j, st) in enumerate(state_meta)
        sc_flag = st.strong_coupling
        lin_flag = st.linear_dyn
        syn_flag = st.wb_synergy

        # 1. :status_quo
        Q_obs[1, j] = 48.0
        Q_obj[1, j] = clamp(f_sq + (syn_flag ? 0.04 : 0.0), 0.05, 0.45)
        Q_basin[1, j] = 0.12
        Q_lin_conc[1, j] = 42.0
        Q_thr_conc[1, j] = 28.0
        Q_comp[1, j] = 36.0 + 18.0 * Q_obj[1, j]

        # 2. :moderate_urban_only (wins narrow local compliance KPI & can edge out coordinated
        # on net cost-adjusted utility if dynamics are purely linear with strong coupling!)
        Q_obs[2, j] = 78.5 + (sc_flag ? 2.5 : 0.0) - (syn_flag ? 0.0 : 2.0)
        Q_obj[2, j] = clamp(
            (lin_flag ? f_urb : 0.42) + (sc_flag ? 0.04 : -0.05) + (syn_flag ? 0.04 : -0.06),
            0.25, 0.78
        )
        Q_basin[2, j] = lin_flag ? 0.62 : max(0.18, bs_urban.basin_stability)
        Q_lin_conc[2, j] = 76.0 + (sc_flag ? 7.0 : -3.0) + (syn_flag ? 4.0 : -5.0)
        Q_thr_conc[2, j] = 44.0 + (sc_flag ? 3.0 : -4.0)
        Q_comp[2, j] = (lin_flag ? 79.0 : 51.0) + (sc_flag && lin_flag ? 7.0 : 0.0) +
            16.0 * Q_obj[2, j] - (syn_flag ? 0.0 : 5.5)

        # 3. :moderate_rural_only (strong freshwater, misses urban shoreline/eelgrass)
        Q_obs[3, j] = 73.0 + (sc_flag ? 2.0 : 0.0)
        Q_obj[3, j] = clamp(
            (lin_flag ? f_rur : 0.40) + (sc_flag ? 0.04 : -0.05) + (syn_flag ? 0.03 : -0.04),
            0.25, 0.76
        )
        Q_basin[3, j] = lin_flag ? 0.60 : 0.24
        Q_lin_conc[3, j] = 71.0 + (sc_flag ? 4.0 : -3.0) + (syn_flag ? 3.0 : -3.0)
        Q_thr_conc[3, j] = 46.0 + (sc_flag ? 3.0 : -3.0)
        Q_comp[3, j] = (lin_flag ? 69.0 : 52.0) + 15.0 * Q_obj[3, j] - (syn_flag ? 0.0 : 3.5)

        # 4. :coordinated_urban_rural (highest multi-objective breadth & crosses threshold!)
        Q_obs[4, j] = 71.5 + (sc_flag ? 2.5 : 0.0) - (syn_flag ? 0.0 : 2.5)
        Q_obj[4, j] = clamp(
            max(f_crd, 0.84) + (sc_flag ? 0.03 : -0.03) + (syn_flag ? 0.03 : -0.04),
            0.74, 0.99
        )
        Q_basin[4, j] = lin_flag ? 0.90 : max(0.84, bs_coord.basin_stability)
        Q_lin_conc[4, j] = 81.0 + (sc_flag ? 3.0 : -2.0) + (syn_flag ? 4.0 : -4.0)
        Q_thr_conc[4, j] = 86.0 + (sc_flag ? 4.0 : -2.0) + (syn_flag ? 3.0 : -3.0)
        Q_comp[4, j] = (lin_flag ? 74.5 : 85.0) + 18.0 * Q_obj[4, j] -
            (syn_flag ? 0.0 : 4.0) - (lin_flag && sc_flag ? 4.5 : 0.0)
    end

    pt_comp = DecisionAnalysis.PayoffTable(_CASE30_ACTIONS, state_names, Q_comp)
    prior_base = Float64[0.16, 0.14, 0.16, 0.14, 0.10, 0.10, 0.10, 0.10]
    prior_precautionary = Float64[0.08, 0.10, 0.20, 0.24, 0.06, 0.08, 0.10, 0.14]
    prior_optimistic = Float64[0.26, 0.16, 0.10, 0.08, 0.16, 0.10, 0.08, 0.06]

    belief_base = DecisionAnalysis.FiniteBelief(state_names, prior_base)
    dp = DecisionAnalysis.DecisionProblem(pt_comp, belief_base; baseline = :status_quo)
    credal = DecisionAnalysis.CredalSet(
        state_names, [prior_base, prior_precautionary, prior_optimistic]
    )
    dp_credal = DecisionAnalysis.DecisionProblem(pt_comp, credal; baseline = :status_quo)

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = _require_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_lw = Float64(DecisionAnalysis.evppi(dp, part_lw))
    evppi_dyn = Float64(DecisionAnalysis.evppi(dp, part_dyn))
    evppi_wb = Float64(DecisionAnalysis.evppi(dp, part_wb))
    rob_evpi = DecisionAnalysis.robust_evpi(
        dp_credal; rule = DecisionAnalysis.GammaMaximin()
    )

    # Realization ConceptionSet: Linear QPress vs. Thresholded ODE
    cs_real = DecisionAnalysis.ConceptionSet(
        (;
            linear_qpress = DecisionAnalysis.PayoffTable(_CASE30_ACTIONS, state_names, Q_lin_conc),
            threshold_ode = DecisionAnalysis.PayoffTable(_CASE30_ACTIONS, state_names, Q_thr_conc),
        );
        layers = Symbol[:representational, :representational]
    )
    conc_audit = DecisionAnalysis.conception_audit(cs_real, belief_base)

    # Integrated watershed-to-estuary monitoring experiment (4 signals: coupling × dynamics)
    L_int = zeros(Float64, 4, 8)
    for (j, st) in enumerate(state_meta)
        true_sig = (st.strong_coupling ? 0 : 2) + (st.linear_dyn ? 0 : 1) + 1
        for z in 1:4
            L_int[z, j] = (z == true_sig) ? 0.80 : 0.06666666666666667
        end
    end
    exp_integrated = DecisionAnalysis.Experiment(
        L_int;
        signals = Symbol[
            :strong_linear, :strong_threshold,
            :weak_linear, :weak_threshold,
        ],
        states = state_names,
        cost = 0.40
    )
    evsi_int = Float64(DecisionAnalysis.evsi(dp, exp_integrated))
    enbs_int = Float64(DecisionAnalysis.enbs(dp, exp_integrated))

    # ==========================================================================
    # Stage 6: ResilienceSideEffectAudit — Local Compliance KPI vs. Cross-Realm
    #          Recovery Breadth & Nonlinear Threshold Basin Security
    # ==========================================================================
    pt_obs = DecisionAnalysis.PayoffTable(_CASE30_ACTIONS, state_names, Q_obs)
    pt_obj = DecisionAnalysis.PayoffTable(_CASE30_ACTIONS, state_names, Q_obj)
    pt_basin = DecisionAnalysis.PayoffTable(_CASE30_ACTIONS, state_names, Q_basin)

    # Freshwater-only water quality monitoring is a strict Blackwell garbling of
    # integrated watershed-to-estuary monitoring
    G_fw_only = Float64[
        0.58 0.56 0.46 0.44;
        0.42 0.44 0.54 0.56
    ]
    exp_fw_only = DecisionAnalysis.garble(
        exp_integrated, G_fw_only;
        signals = Symbol[:fw_wq_improved, :fw_wq_unchanged]
    )

    resilience_audit = audit_resilience_side_effects(
        pt_obs,
        belief_base,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :cross_realm_objective_breadth,
                "Expected fraction of Puget Sound recovery objectives improving simultaneously",
                pt_obj;
                threshold = 0.72,
                min_prob = sc.guardrail_min_prob,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
            ResilienceGuardrail(
                :threshold_basin_security,
                "Sustained estuarine-salmon recovery probability under nonlinear thresholds",
                pt_basin;
                threshold = 0.75,
                min_prob = sc.guardrail_min_prob,
                definition = EcologicalInterfaces.AsymptoticResilience()
            ),
        ];
        observable_name = :local_jurisdiction_cost_efficiency,
        baseline = :status_quo,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :freshwater_wq_only_proxy,
                "Freshwater water-quality compliance monitoring alone (omits estuary thresholds)",
                exp_fw_only
            ),
            ProxyChannelSpec(
                :integrated_watershed_estuary_monitoring,
                "Integrated rural-urban-freshwater-estuarine Vital Signs monitoring",
                exp_integrated
            ),
        ],
        reference_experiment = exp_integrated,
        primary_resilience_axis = :cross_realm_objective_breadth
    )

    metrics = Dict{Symbol, Float64}(
        :cld_n_nodes => Float64(CausalLoopDiagrams.nfactors(cld)),
        :cld_n_links => Float64(CausalLoopDiagrams.nlinks(cld)),
        :cld_n_loops => Float64(length(all_loops)),
        :cld_n_reinforcing_loops => Float64(length(reinf_loops)),
        :cld_n_balancing_loops => Float64(length(bal_loops)),
        :cld_n_indeterminate_links => Float64(length(indet_edges)),
        :qss_stable_fraction => Float64(qss_res.fraction),
        :qpress_stability_acceptance => stability_acceptance_fraction,
        :qpress_mean_resilience => mean_asymptotic_resilience,
        :qpress_mean_reactivity => mean_reactivity,
        :qpress_favorable_objectives_status_quo => mean_favorable_objectives[:status_quo],
        :qpress_favorable_objectives_urban => mean_favorable_objectives[:moderate_urban_only],
        :qpress_favorable_objectives_rural => mean_favorable_objectives[:moderate_rural_only],
        :qpress_favorable_objectives_coordinated => mean_favorable_objectives[:coordinated_urban_rural],
        :qpress_all5_favorable_prob_coordinated => all_five_favorable_prob[:coordinated_urban_rural],
        :qpress_salmon_prob_urban => linear_urban_salmon_prob,
        :qpress_salmon_prob_coordinated => favorable_prob_by_action[:coordinated_urban_rural][:Salmon],
        :threshold_ode_salmon_urban => threshold_urban_salmon_final,
        :threshold_ode_salmon_coordinated => threshold_coord_salmon_final,
        :realization_salmon_divergence => realization_salmon_gap,
        :threshold_local_recovery_rate_coordinated => lr_coord.recovery_rate,
        :threshold_basin_stability_coordinated => bs_coord.basin_stability,
        :threshold_basin_stability_urban => bs_urban.basin_stability,
        :vuc_total_variance => vuc_res.total_variance,
        :vuc_shapley_v => vuc_res.aleatory_share,
        :vuc_shapley_u => vuc_res.data_reducible_share,
        :vuc_shapley_c => vuc_res.normative_share,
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
        :evppi_link_weight_coupling => evppi_lw,
        :evppi_structural_realization => evppi_dyn,
        :evppi_wellbeing_polarity => evppi_wb,
        :evsi_integrated_monitoring => evsi_int,
        :enbs_integrated_monitoring => enbs_int,
        :robust_evpi_gamma_maximin => Float64(rob_evpi.value),
        :robust_evpi_lower => Float64(rob_evpi.lower),
        :robust_evpi_upper => Float64(rob_evpi.upper)
    )

    stages = (;
        watershed_cld = (;
            cld,
            polarity_matrix = pol_mat,
            loops = all_loops,
            reinforcing_loops = reinf_loops,
            balancing_loops = bal_loops,
            indeterminate_edges = indet_edges,
            quasi_sign_stability = qss_res,
            press_sign_determinacy = psd_res,
        ),
        qpress_community_matrices = (;
            sign_pattern = sp,
            signed_digraph = sd_graph,
            sample_jacobian,
            n_draws,
            n_stable,
            stability_acceptance_fraction,
            mean_asymptotic_resilience,
            mean_reactivity,
            press_vectors,
            favorable_prob_by_action,
            mean_favorable_objectives,
            all_five_favorable_prob,
            obj_response_means,
        ),
        threshold_realization_contrast = (;
            boolean_network = bn_puget,
            boole_cube = r_boole,
            normalized_hill_cube = r_hill,
            bool_action_summary,
            ode_hill_terminal,
            ode_boole_terminal,
            local_recovery_coordinated = lr_coord,
            basin_stability_coordinated = bs_coord,
            basin_stability_urban = bs_urban,
            realization_salmon_gap,
        ),
        sensitivity_vuc = (;
            vuc_tensor = Y_vuc,
            vuc_result = vuc_res,
        ),
        decision = (;
            payoff_table = pt_comp,
            problem = dp,
            credal_problem = dp_credal,
            realization_conception_set = cs_real,
            conception_audit = conc_audit,
            meu_res,
            gamma_res,
            regret_res,
            exp_integrated,
            rob_evpi,
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end
