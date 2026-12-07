# Case Study 18: Logical Dryland Vegetation-Soil-Water & Ranked Wet-Marsh Resilience —
# Boolean-to-ODE Realization Ensembles, Continuous Resilience Quartet, (V, U, C) Attribution
# & Box 4 Commitments
#
# Flagship Wave 9 synthesis uniting `LogicalEcologicalNetworks.jl` (pure MIT core) and
# `CausalLoopDiagrams.jl` v0.1.3 (ranked `-3..+3` CLDs & order-polytope sampling) with
# `DynamicalResilience.jl`, `ResilienceCore.jl`, `DecisionAnalysis.jl`,
# `EcologicalSensitivity.jl`, `ModelProvenance.jl`, and optional `CategoricalEcology.jl`
# (`OpenPetriCospan` + Baez-Pollard mass-action / BooleCube commuting functor square +
# live Lean 4.30 `"boolean-petri-correspondence/1"` certification).
#
# Combines two linked qualitative-to-continuous restoration systems:
#   1. Dryland vegetation-soil-water restoration logical network (Eqs. 52-53):
#        V+ = W & (V | P),  W+ = R & S,  S+ = V | A,  inputs [:P, :R, :A]
#      across four management actions (`:no_intervention`, `:propagule_seeding_only`,
#      `:soil_repair_only`, `:phased_soil_and_propagule_restoration`).
#   2. Stakeholder-elicited ranked wet-marsh / fenland hydrology-salinity-reed-grazing-bird
#      `RankedCausalLoopDiagram` (`-3..+3`, inspired by Gaucherel et al. 2021 Camargue marsh
#      & UK fenland restoration), realised via order-polytope additive-sigmoid ODEs,
#      absorbing-zero generalized Lotka-Volterra (gLV) dynamics, Gross-Feudel generalized
#      elasticity Jacobians, and discrete-vs-continuous FCM stability comparison.

"""
    logical_dryland_and_marsh_resilience_spec() -> CaseStudySpec

Return the complete literature-backed [`CaseStudySpec`](@ref) for Flagship Case Study 18
(`:logical_dryland_and_marsh_resilience`): dryland vegetation–soil–water logical
restoration (Eqs. 52–53) paired with a stakeholder-elicited ranked (`-3..+3`) wet-marsh
and fenland hydrology–grazing–vegetation causal loop diagram.

Exercises all five [`VALID_EVIDENCE_GRADES`](@ref), all four [`VALID_GAP_CLASSES`](@ref),
and all three [`VALID_UNCERTAINTY_AXES`](@ref) alongside a companion Box 4
[`CommitmentLedger`](@ref), with every citation key verified against
`vignettes/references.bib`.
"""
function logical_dryland_and_marsh_resilience_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :soil_water_relaxation_tau_w,
            "Characteristic soil-moisture relaxation timescale tau_W following rainfall",
            0.6, 0.25, 1.4, "yr",
            :empirical,
            ["Scheffer2001", "IngrischBahn2018Resilience"],
            "Semi-arid dryland infiltration and soil-moisture field dynamics",
            "Soil moisture equilibrates fastest among the three compartments once surface infiltration structure is intact.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :vegetation_relaxation_tau_v,
            "Characteristic perennial vegetation-cover relaxation timescale tau_V",
            1.5, 0.8, 3.2, "yr",
            :empirical,
            ["Scheffer2001", "Arnoldi2018Recovery"],
            "Perennial dryland and fenland vegetation recovery chronosequences",
            "Governs local asymptotic return rate r_inf and recovery duration after drought or grazing pulses.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :soil_structure_recovery_tau_s,
            "Slow soil organic-matter and infiltration-crust recovery timescale tau_S",
            4.0, 1.8, 8.5, "yr",
            :knowledge_gap,
            ["Scheffer2001", "IngrischBahn2018Resilience", "Wittmann2009TransformingBoolean"],
            "Unmeasured site-specific soil-structure recovery timescale in degraded dryland restoration",
            "Left completely unspecified by the discrete Boolean rule S+ = V | A; slow tau_S widens transient functional deficits and shifts near-separatrix restoration optima.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :water_uptake_threshold_kw,
            "Soil-moisture half-activation threshold k_W for vegetation persistence and recruitment",
            0.48, 0.28, 0.68, "normalised moisture",
            :knowledge_gap,
            ["Wittmann2009TransformingBoolean", "Krumsiek2010Odefy", "VelizCuba2012SteadyStates"],
            "Unmeasured continuous switching threshold k_W separating vegetated and bare basins",
            "Determines the continuous separatrix and rainfall tipping point under HillCube, Glass switching, Netflux, and recursive-logistic realizations.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :hill_cooperativity_n,
            "Normalized HillCube cooperativity steepness n governing plateau flatness",
            3.5, 1.8, 12.0, "dimensionless",
            :meta_analysis,
            ["Wittmann2009TransformingBoolean", "Krumsiek2010Odefy", "VelizCuba2012SteadyStates", "Schwieger2018TrapSpaces"],
            "Boolean-to-ODE HillCube parameterisation and Veliz-Cuba contraction synthesis",
            "Controls how closely continuous trajectories track Boolean corners and whether Veliz-Cuba Eq. 38 Frobenius contraction certifies fixed-point bijection.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :netflux_hill_ec50,
            "Netflux normalized-Hill half-response EC50 (constrained by ec50^n < 1/2)",
            0.5, 0.3, 0.6, "normalised state",
            :proxy_taxon,
            ["Kraeutler2010NormalizedHill"],
            "Proxy domain: Kraeutler-Soltis-Saucerman normalized-Hill signalling reaction networks",
            "Retains declared EC50 as exact half-response while introducing reaction-clause syntax dependence when Boolean expressions are rewritten.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Default Netflux Hill steepness (n = 1.6) and EC50 = 0.5 transferred from biochemical signalling benchmarks."
        ),
        LiteratureParameter(
            :logistic_steepness_lambda,
            "Belgacem recursive product-of-logistics steepness lambda",
            10.0, 4.0, 24.0, "dimensionless",
            :proxy_taxon,
            ["Belgacem2026ProductLogistic"],
            "Proxy domain: logistic gene-regulatory ODE conversion framework (Belgacem 2026)",
            "Globally smooth logistic literals avoid Hill negative-power singularities while shifting steady states by O(exp(-lambda * delta / 2)).";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Recursive logistic gain transferred from gene-regulatory ODE stability benchmarks."
        ),
        LiteratureParameter(
            :glass_switching_threshold_margin,
            "Glass-Kauffman switching threshold and Filippov wall-crossing margin",
            0.5, 0.3, 0.7, "normalised state",
            :meta_analysis,
            ["GlassKauffman1973", "Thomas1991AsynchronousAutomata", "GouzeSari2002", "Dague2026ThresholdConstraints"],
            "Piecewise-affine switching network and fixed-threshold reachability literature",
            "Separates asynchronous unitary trajectories from fixed-threshold-consistent and Most-Permissive reachability sets.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :mp_reachability_overapprox_gap,
            "Reachability expansion ratio between unitary asynchronous and Most-Permissive semantics",
            2.67, 1.0, 4.0, "ratio",
            :meta_analysis,
            ["Pauleve2020Reconciling", "PauleveGaucherel2025EcologicalBooleanInference", "Dague2026ThresholdConstraints"],
            "Most-Permissive Boolean semantics and ecological network inference synthesis",
            "Quantifies how intermediate continuous transitions unlock ecological states unreachable under unitary asynchronous updates (e.g. 3 -> 5 -> 8 on Dague 2026).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :camargue_marsh_salinity_rank,
            "Expert ordinal link rank (-3..+3) for freshwater flooding dilution of marsh salinity",
            -3.0, -3.0, -1.0, "ordinal rank",
            :expert_elicitation,
            ["GaucherelPommereau2019IntegratedEcosystem", "Gaucherel2021ConservationDiscreteEvents", "OzesmiOzesmi2004EcologicalFCM", "Levins1974QualitativeAnalysis"],
            "Camargue marsh conservation discrete-event and participatory FCM literature",
            "Participatory -3..+3 ranks constrain relative edge magnitudes via strict order-polytope inequalities rather than cardinal multipliers.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :marsh_grazing_bird_indeterminacy,
            "Unranked/indeterminate indirect effect of marsh grazing on bird assemblage",
            0.0, -1.5, 1.5, "weight",
            :knowledge_gap,
            ["Gaucherel2021ConservationDiscreteEvents", "OzesmiOzesmi2004EcologicalFCM", "BaezChaudhuri2025"],
            "Unresolved opposing effects of marsh grazing on open-water waders versus reed-nesting passerines",
            "Retained as INDETERMINATE in the six-element Polarity rig and sampled across indeterminate_bounds rather than silently coerced to zero.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :drought_pulse_shock_severity,
            "Stochastic disturbance amplitude hitting vegetation and soil-moisture stocks",
            0.42, 0.15, 0.72, "normalised loss",
            :meta_analysis,
            ["Menck2013BasinStability", "Ashwin2012Tipping", "Donohue2016", "Arnoldi2018Recovery"],
            "Pulse basin stability and climate-ecological tipping synthesis",
            "Irreducible aleatory disturbance variability testing whether restored basins survive compound drought and grazing shocks.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :fcm_continuous_stability_shift,
            "Feedback steepness at which discrete FCM iteration destabilises while continuous ODE remains stable",
            2.6, 1.2, 4.0, "gain",
            :meta_analysis,
            ["KnightLloydPenn2014FCMFixedPoints", "GrossFeudel2006GeneralizedModels", "NeubertCaswell1997", "Arnoldi2016"],
            "Discrete FCM fixed-point and Gross-Feudel generalized-model local stability synthesis",
            "Shows why discrete FCM spectral radius rho(DT) > 1 can falsely signal collapse when the corresponding continuous relaxation ODE is asymptotically stable.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :converter_choice_structural_spread,
            "Outcome variance share attributable to continuous ODE converter family choice",
            0.22, 0.05, 0.6, "variance fraction",
            :knowledge_gap,
            ["Wittmann2009TransformingBoolean", "NewmanPeresNeto2026", "Owen2014", "Campbell2011PlantPollinatorAssembly", "FatemiNasrollahi2023CascadingExtinctions"],
            "Unquantified sensitivity of ecological management choices to Boolean-to-ODE converter selection",
            "Audited explicitly across BooleCube, NormalizedHillCube, GlassSwitching, NetfluxHill, and RecursiveLogistic via ConceptionSet and (V, U, C) Shapley decomposition.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :sms_basin_and_deficit_floor,
            "Safe Minimum Standard confidence level (1 - alpha) protecting pulse basin stability and functional retention",
            0.75, 0.5, 0.95, "probability",
            :expert_elicitation,
            ["Bishop1978", "RockafellarUryasev2000", "Rist2014", "Carpenter2001", "Runge2011", "Canessa2015", "BaezPollard2017"],
            "Safe Minimum Standard conservation guardrails and adaptive-restoration VOI literature",
            "Prevents short-term greening KPIs from selecting seeding-only actions that fail to restore the reinforcing vegetation-soil-water basin.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_soil_recovery_timescale,
            :soil_structure_recovery_tau_s,
            "Site-specific soil organic-matter and infiltration recovery timescale tau_S is left completely uncalibrated by qualitative Boolean restoration rules.",
            "Controls cumulative transient functional loss L_H(T) and determines whether near-separatrix sites require full phased restoration versus cheaper targeted action.",
            "Propagated across 4 kinetic states (fast/slow tau_S x low/high k_W), ConceptionSet VOI, and (V, U, C) Shapley U-axis.",
            "18-month paired soil-infiltration and microbial-crust restoration pilot measuring tau_S and k_W directly.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.2
        ),
        KnowledgeGap(
            :gap_water_uptake_threshold,
            :water_uptake_threshold_kw,
            "The continuous soil-moisture threshold k_W separating vegetated persistence from bare-ground collapse cannot be inferred from binary presence/absence states.",
            "Shifts the rainfall hysteresis tipping point R_crit and determines basin-stability compliance under compound drought pulses.",
            "Swept across rainfall bifurcation curves, Veliz-Cuba contraction checks, and 4-state kinetic VOI tables.",
            "Controlled soil-moisture drawdown mesocosms identifying perennial mortality thresholds.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.2
        ),
        KnowledgeGap(
            :gap_converter_structural_choice,
            :converter_choice_structural_spread,
            "Multiple mathematically valid continuous ODE converters (BooleCube, NormalizedHillCube, GlassSwitching, NetfluxHill, RecursiveLogistic) map identical Boolean rules onto distinct transient trajectories and separatrices.",
            "Can reverse near-separatrix restoration rankings and introduces syntax dependence under NetfluxHill and RecursiveLogistic.",
            "Audited via realization_conception_set, syntax_sensitivity_audit, realization_vuc_decomposition (C-axis), and Box 4 CommitmentLedger.",
            "Multi-realization ensemble reporting paired with explicit Box 4 representational disclosure and exact Petri-net commutation checks.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.6
        ),
        KnowledgeGap(
            :gap_marsh_grazing_indeterminacy,
            :marsh_grazing_bird_indeterminacy,
            "Stakeholder elicitations disagree on the net sign of marsh grazing on bird guilds (positive for open-water waders, negative for reed-nesting passerines).",
            "Induces divergent trajectories across order-polytope marsh ensembles and shifts stakeholder preferences over grazing intensity.",
            "Preserved explicitly as INDETERMINATE in RankedCausalLoopDiagram and propagated across sigmoid, absorbing-zero gLV, and generalized-model ensembles.",
            "Guild-disaggregated BACI grazing exclosure monitoring across wet-marsh and fenland compartments.",
            :medium;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.9
        ),
        KnowledgeGap(
            :gap_short_term_ndvi_proxy_deficiency,
            :observational_proxy,
            "Short-term 2-year satellite NDVI greening proxies are strict Blackwell garblings of underlying soil-structure recovery and pulse basin stability.",
            "Makes propagule-seeding-only appear optimal on short-term green-cover KPIs while failing to re-establish the vegetation-soil-water reinforcing loop.",
            "Quantified via ResilienceSideEffectAudit Blackwell deficiency, is_garbling, and resilience EVSI against the active soil-timescale + pulse-stress pilot.",
            "Paired soil-infiltration and perturbation-recovery monitoring replacing passive short-term NDVI dashboards.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.2
        ),
    ]

    return CaseStudySpec(
        :logical_dryland_and_marsh_resilience,
        "18_logical_dryland_and_marsh_resilience",
        "Logical Dryland & Ranked Wet-Marsh Resilience: Multi-Realization ODEs, Continuous Resilience Quartet & Petri Commutation",
        "Dryland vegetation-soil-water logical restoration network (Eqs. 52-53) coupled with a stakeholder-elicited ranked (-3..+3) wet-marsh/fenland hydrology-grazing-vegetation CLD",
        "Semi-arid dryland restoration sites and Camargue-inspired temperate wet-marsh / UK fenland catchments",
        [
            "ARIA Accelerated Adaptation (Wave 9 Flagship: Logical-to-ODE Realization Ensembles x Continuous Resilience Quartet x Box 4 Commitments x Lean 4.30 Petri Commutation)",
        ],
        [
            :LogicalEcologicalNetworks,
            :CausalLoopDiagrams,
            :DynamicalResilience,
            :ResilienceCore,
            :DecisionAnalysis,
            :EcologicalSensitivity,
            :ModelProvenance,
            :HiGHS,
        ],
        [:CategoricalEcology],
        params,
        gaps,
        [
            "Wittmann2009TransformingBoolean",
            "Krumsiek2010Odefy",
            "GlassKauffman1973",
            "Thomas1991AsynchronousAutomata",
            "GouzeSari2002",
            "VelizCuba2012SteadyStates",
            "Schwieger2018TrapSpaces",
            "Kraeutler2010NormalizedHill",
            "Belgacem2026ProductLogistic",
            "Pauleve2020Reconciling",
            "Dague2026ThresholdConstraints",
            "GaucherelPommereau2019IntegratedEcosystem",
            "Gaucherel2021ConservationDiscreteEvents",
            "PauleveGaucherel2025EcologicalBooleanInference",
            "Campbell2011PlantPollinatorAssembly",
            "FatemiNasrollahi2023CascadingExtinctions",
            "Menck2013BasinStability",
            "Arnoldi2018Recovery",
            "IngrischBahn2018Resilience",
            "Ashwin2012Tipping",
            "Levins1974QualitativeAnalysis",
            "OzesmiOzesmi2004EcologicalFCM",
            "KnightLloydPenn2014FCMFixedPoints",
            "GrossFeudel2006GeneralizedModels",
            "BaezPollard2017",
            "BaezChaudhuri2025",
            "Scheffer2001",
            "Scheffer2015",
            "NeubertCaswell1997",
            "Arnoldi2016",
            "Donohue2016",
            "Carpenter2001",
            "Bishop1978",
            "RockafellarUryasev2000",
            "Rist2014",
            "Runge2011",
            "Canessa2015",
            "Owen2014",
            "NewmanPeresNeto2026",
        ],
        "Flagship Wave 9 synthesis connecting qualitative logical and ranked causal-loop ecological modelling to continuous ODE resilience and decision analysis: pairs the dryland vegetation-soil-water logical network (Eqs. 52-53) with a stakeholder-elicited -3..+3 wet-marsh/fenland RankedCausalLoopDiagram across 5 ODE converters (BooleCube, NormalizedHillCube, GlassSwitching, NetfluxHill, RecursiveLogistic), order-polytope sigmoid/gLV/generalized-model ensembles, discrete-vs-continuous FCM stability shifts, the 4-part Section 16.2 continuous resilience quartet (r_inf/nu_0, Eq. 50 pulse basin stability, Eq. 51 transient functional deficit, rainfall hysteresis), realization ConceptionSet VOI, 3-axis (V, U, C) Shapley attribution, Box 4 CommitmentLedgers, and optional CategoricalEcology OpenPetriCospan Lean 4.30 boolean-petri-correspondence/1 certification."
    )
end

_register_case_study!(
    :logical_dryland_and_marsh_resilience,
    logical_dryland_and_marsh_resilience_spec
)

"""
    logical_dryland_and_marsh_resilience_scenario(; kwargs...) -> NamedTuple

Construct the deterministic, literature-grounded parameter scenario for Flagship Case Study
18 (`:logical_dryland_and_marsh_resilience`), allowing keyword overrides for timescales,
thresholds, Hill cooperativity, ensemble size, and SMS guardrail confidence.
"""
function logical_dryland_and_marsh_resilience_scenario(;
        tau_V::Real = 1.5,
        tau_W::Real = 0.6,
        tau_S::Real = 4.0,
        water_threshold_kW::Real = 0.48,
        hill_n::Real = 3.5,
        netflux_n::Real = 1.6,
        netflux_ec50::Real = 0.5,
        logistic_lambda::Real = 10.0,
        drought_shock_severity::Real = 0.42,
        guardrail_min_prob::Real = 0.75,
        n_basin_samples::Int = 96,
        n_ensemble_draws::Int = 48
    )
    return (;
        tau_V = Float64(tau_V),
        tau_W = Float64(tau_W),
        tau_S = Float64(tau_S),
        water_threshold_kW = Float64(water_threshold_kW),
        hill_n = Float64(hill_n),
        netflux_n = Float64(netflux_n),
        netflux_ec50 = Float64(netflux_ec50),
        logistic_lambda = Float64(logistic_lambda),
        drought_shock_severity = Float64(drought_shock_severity),
        guardrail_min_prob = Float64(guardrail_min_prob),
        n_basin_samples = Int(n_basin_samples),
        n_ensemble_draws = Int(n_ensemble_draws),
    )
end

# =============================================================================
# Helper Builders & Action Input Maps
# =============================================================================

const _CASE18_ACTIONS = Symbol[
    :no_intervention,
    :propagule_seeding_only,
    :soil_repair_only,
    :phased_soil_and_propagule_restoration,
]

function _case18_action_inputs(action::Symbol; R::Bool = true)
    if action === :no_intervention
        return (P = false, R = R, A = false)
    elseif action === :propagule_seeding_only
        return (P = true, R = R, A = false)
    elseif action === :soil_repair_only
        return (P = false, R = R, A = true)
    elseif action === :phased_soil_and_propagule_restoration
        return (P = true, R = R, A = true)
    end
    throw(ArgumentError("unknown Case 18 action :$action"))
end

function _case18_action_inputs_cont(action::Symbol; R::Float64 = 1.0)
    if action === :no_intervention
        return (P = 0.0, R = R, A = 0.0)
    elseif action === :propagule_seeding_only
        return (P = 1.0, R = R, A = 0.0)
    elseif action === :soil_repair_only
        return (P = 0.0, R = R, A = 1.0)
    elseif action === :phased_soil_and_propagule_restoration
        return (P = 1.0, R = R, A = 1.0)
    end
    throw(ArgumentError("unknown Case 18 action :$action"))
end

@inline function _case18_dryland_function(x::AbstractVector{<:Real})::Float64
    return 0.55 * Float64(x[1]) + 0.25 * Float64(x[2]) + 0.2 * Float64(x[3])
end

function _case18_marsh_ranked_cld()::CausalLoopDiagrams.RankedCausalLoopDiagram
    # Stakeholder-elicited ranked (-3..+3) wet-marsh / fenland hydrology-grazing-vegetation
    # CLD inspired by Gaucherel et al. (2021) Camargue marsh & UK fenland restoration.
    # Preserves Grazing -> Birds as INDETERMINATE (unranked) rather than collapsing to 0.
    links = CausalLoopDiagrams.RankedLinkSpec[
        CausalLoopDiagrams.ranked_link(:Water => :Salinity, -3),
        CausalLoopDiagrams.ranked_link(:Water => :Reed, 3),
        CausalLoopDiagrams.ranked_link(:Salinity => :Reed, -2),
        CausalLoopDiagrams.ranked_link(:Reed => :Water, 1),
        CausalLoopDiagrams.ranked_link(:Reed => :Grazing, 2),
        CausalLoopDiagrams.ranked_link(:Grazing => :Reed, -2; delayed = true),
        CausalLoopDiagrams.ranked_link(:Reed => :Birds, 3),
        CausalLoopDiagrams.ranked_link(:Water => :Birds, 2),
        CausalLoopDiagrams.ranked_link(:Salinity => :Birds, -1),
        CausalLoopDiagrams.ranked_link(:Grazing => :Birds, nothing),
    ]
    return CausalLoopDiagrams.ranked_causal_loop_diagram(
        links;
        factors = Symbol[:Water, :Salinity, :Reed, :Grazing, :Birds],
        max_rank = 3,
        scope = :target
    )
end

# =============================================================================
# Stage 1: Discrete Logic, Most-Permissive & Threshold Semantics, CLD Functor
# =============================================================================

function _case18_stage_discrete_logic()
    bn_dryland = LogicalEcologicalNetworks.dryland_vsw_network()
    u0_bare = Bool[false, false, false]

    per_action = Dict{Symbol, NamedTuple}()
    for a in _CASE18_ACTIONS
        inp = _case18_action_inputs(a; R = true)
        fps = LogicalEcologicalNetworks.fixed_points(bn_dryland; inputs = inp)
        atts = LogicalEcologicalNetworks.attractors(bn_dryland; mode = :async, inputs = inp)
        tspaces = LogicalEcologicalNetworks.trap_spaces(bn_dryland; inputs = inp)
        motifs = LogicalEcologicalNetworks.stable_motifs(bn_dryland; inputs = inp)
        mp_reach = LogicalEcologicalNetworks.mp_reachable(bn_dryland, u0_bare; inputs = inp)
        mp_atts = LogicalEcologicalNetworks.mp_attractors(bn_dryland; inputs = inp)
        thr_reach = LogicalEcologicalNetworks.threshold_consistent_reachable(
            bn_dryland, u0_bare; inputs = inp
        )
        can_reach_vegetated = Bool[true, true, true] in mp_reach
        per_action[a] = (;
            inputs = inp,
            fixed_points = fps,
            attractors_async = atts,
            trap_spaces = tspaces,
            stable_motifs = motifs,
            mp_reachable = mp_reach,
            mp_attractors = mp_atts,
            threshold_consistent = thr_reach,
            can_reach_vegetated,
        )
    end

    # Drought regime (R = false): unique degraded/non-vegetated attractor regardless of P, A
    drought_fps = Dict{Symbol, Vector{Vector{Bool}}}(
        a => LogicalEcologicalNetworks.fixed_points(
            bn_dryland; inputs = _case18_action_inputs(a; R = false)
        ) for a in _CASE18_ACTIONS
    )

    # Qualitative benchmark hierarchy: Dague (2026) strict inclusion async (3) ⊂ thr (5) ⊂ MP (8)
    bn_dague = LogicalEcologicalNetworks.dague_threshold_network()
    stg_dague = LogicalEcologicalNetworks.state_transition_graph(bn_dague; mode = :async)
    # BFS from state 1 ([false, false, false]) in async STG
    visited_dague = falses(length(stg_dague.states))
    q_dague = Int[1]
    visited_dague[1] = true
    head = 1
    while head <= length(q_dague)
        cur = q_dague[head]
        head += 1
        for nxt in stg_dague.adjacency[cur]
            if !visited_dague[nxt]
                visited_dague[nxt] = true
                push!(q_dague, nxt)
            end
        end
    end
    dague_async_count = length(q_dague)
    dague_thr = LogicalEcologicalNetworks.threshold_consistent_reachable(
        bn_dague, Bool[false, false, false]
    )
    dague_mp = LogicalEcologicalNetworks.mp_reachable(bn_dague, Bool[false, false, false])

    # Camargue marsh discrete-event benchmark (Gaucherel et al. 2021)
    bn_camargue = LogicalEcologicalNetworks.camargue_marsh_network()
    camargue_wet_fps = LogicalEcologicalNetworks.fixed_points(
        bn_camargue; inputs = (Flooding = true, Management = true)
    )
    camargue_dry_fps = LogicalEcologicalNetworks.fixed_points(
        bn_camargue; inputs = (Flooding = false, Management = true)
    )
    camargue_wet_atts = LogicalEcologicalNetworks.attractors(
        bn_camargue; mode = :async, inputs = (Flooding = true, Management = true)
    )
    camargue_motifs = LogicalEcologicalNetworks.stable_motifs(
        bn_camargue; inputs = (Flooding = true, Management = true), active_only = true
    )

    # Ecological assembly & closed-survival benchmarks (Campbell 2011 / Paulevé & Gaucherel 2025)
    bn_poll = LogicalEcologicalNetworks.pollinator_assembly_network()
    poll_motifs = LogicalEcologicalNetworks.stable_motifs(
        bn_poll; inputs = (Imm = false,), active_only = true
    )
    bn_protist = LogicalEcologicalNetworks.protist_disassembly_network()
    protist_atts = LogicalEcologicalNetworks.attractors(bn_protist; mode = :async)

    # Exact forgetful functor BooleanNetwork -> CausalLoopDiagram (6-element Polarity rig)
    cld_dryland = LogicalEcologicalNetworks.to_causal_loop_diagram(
        bn_dryland; include_inputs = false
    )
    cld_dryland_full = LogicalEcologicalNetworks.to_causal_loop_diagram(
        bn_dryland; include_inputs = true
    )
    dryland_loops = CausalLoopDiagrams.loops(cld_dryland)
    dryland_reinforcing = filter(CausalLoopDiagrams.reinforcing, dryland_loops)
    dryland_pol_matrix = CausalLoopDiagrams.polarity_matrix(cld_dryland)
    dryland_qss = CausalLoopDiagrams.quasi_sign_stability(cld_dryland)

    # Ranked wet-marsh / fenland CLD (-3..+3) & order-polytope constraints
    rcld_marsh = _case18_marsh_ranked_cld()
    marsh_constraints = CausalLoopDiagrams.order_polytope_constraints(rcld_marsh)
    marsh_loops = CausalLoopDiagrams.loops(rcld_marsh)
    marsh_delayed_loops = CausalLoopDiagrams.delayed_loops(rcld_marsh)

    return (;
        bn_dryland,
        per_action,
        drought_fps,
        dague_benchmark = (;
            network = bn_dague,
            async_reachable_count = dague_async_count,
            threshold_consistent_count = length(dague_thr.reachable),
            mp_reachable_count = length(dague_mp),
            strict_hierarchy = (
                dague_async_count < length(dague_thr.reachable) < length(dague_mp)
            ),
            threshold_result = dague_thr,
            mp_reachable = dague_mp,
        ),
        camargue_benchmark = (;
            network = bn_camargue,
            wet_fixed_points = camargue_wet_fps,
            dry_fixed_points = camargue_dry_fps,
            wet_attractors = camargue_wet_atts,
            active_motifs = camargue_motifs,
        ),
        assembly_benchmarks = (;
            pollinator_network = bn_poll,
            pollinator_active_motifs = poll_motifs,
            protist_network = bn_protist,
            protist_boundary_mode = bn_protist.boundary_mode,
            protist_attractors = protist_atts,
        ),
        cld_dryland,
        cld_dryland_full,
        dryland_loops,
        dryland_reinforcing,
        dryland_pol_matrix,
        dryland_qss,
        rcld_marsh,
        marsh_constraints,
        marsh_loops,
        marsh_delayed_loops,
    )
end

# =============================================================================
# Stage 2: 5 Continuous Realizations, Correspondence Checks & Ranked Marsh Ensembles
# =============================================================================

function _case18_build_dryland_realizations(
        bn::LogicalEcologicalNetworks.BooleanNetwork,
        tau::Vector{Float64},
        kW::Float64,
        hill_n::Float64,
        netflux_n::Float64,
        netflux_ec50::Float64,
        logistic_lambda::Float64
    )
    k_dict = Dict{Any, Float64}(
        (:W, :V) => kW,
        :default => 0.5
    )
    r_boole = LogicalEcologicalNetworks.boole_cube(bn; tau = tau)
    r_hill_norm = LogicalEcologicalNetworks.hill_cube(
        bn; n = hill_n, k = k_dict, tau = tau, normalized = true, transform_inputs = false
    )
    r_hill_ord = LogicalEcologicalNetworks.hill_cube(
        bn; n = hill_n, k = k_dict, tau = tau, normalized = false, transform_inputs = false
    )
    inv_tau = Float64[1.0 / t for t in tau]
    r_glass = LogicalEcologicalNetworks.glass_switching(
        bn;
        low = [0.0, 0.0, 0.0],
        high = inv_tau,
        decay = inv_tau,
        threshold = [0.5, kW, 0.5]
    )
    r_netflux = LogicalEcologicalNetworks.netflux_hill(
        bn;
        n = netflux_n,
        ec50 = netflux_ec50,
        tau = tau,
        transform_inputs = false
    )
    r_logistic = LogicalEcologicalNetworks.recursive_logistic(
        bn;
        lambda = logistic_lambda,
        theta = [0.5, kW, 0.5],
        kappa = inv_tau,
        gamma = inv_tau,
        transform_inputs = false
    )
    return (;
        boole_cube = r_boole,
        normalized_hill_cube = r_hill_norm,
        ordinary_hill_cube = r_hill_ord,
        glass_switching = r_glass,
        netflux_hill = r_netflux,
        recursive_logistic = r_logistic,
    )
end

function _case18_stage_multi_realization(stage1, scen, rng)
    bn = stage1.bn_dryland
    tau = Float64[scen.tau_V, scen.tau_W, scen.tau_S]
    reals = _case18_build_dryland_realizations(
        bn, tau, scen.water_threshold_kW, scen.hill_n,
        scen.netflux_n, scen.netflux_ec50, scen.logistic_lambda
    )

    five_names = Symbol[
        :boole_cube,
        :normalized_hill_cube,
        :glass_switching,
        :netflux_hill,
        :recursive_logistic,
    ]
    five_reals = (
        boole_cube = reals.boole_cube,
        normalized_hill_cube = reals.normalized_hill_cube,
        glass_switching = reals.glass_switching,
        netflux_hill = reals.netflux_hill,
        recursive_logistic = reals.recursive_logistic,
    )

    # Simulate from degraded bare state and near-separatrix disturbed state across all 4 actions
    u0_degraded = Float64[0.08, 0.12, 0.1]
    u0_near_sep = Float64[0.42, 0.44, 0.4]
    tspan = (0.0, 20.0)

    trajs_degraded = Dict{Tuple{Symbol, Symbol}, LogicalEcologicalNetworks.RealizationTrajectory}()
    trajs_near_sep = Dict{Tuple{Symbol, Symbol}, LogicalEcologicalNetworks.RealizationTrajectory}()
    for nm in five_names
        r = getproperty(five_reals, nm)
        for a in _CASE18_ACTIONS
            inp = r isa LogicalEcologicalNetworks.GlassSwitchingRealization ?
                _case18_action_inputs(a; R = true) :
                _case18_action_inputs_cont(a; R = 1.0)
            trajs_degraded[(nm, a)] = LogicalEcologicalNetworks.simulate_realization(
                r, u0_degraded, tspan; dt = 0.1, inputs = inp
            )
            trajs_near_sep[(nm, a)] = LogicalEcologicalNetworks.simulate_realization(
                r, u0_near_sep, tspan; dt = 0.1, inputs = inp
            )
        end
    end

    # Glass switching analytical diagnostics: focal_point, next_threshold_crossing, filippov_check
    inp_phased_bool = _case18_action_inputs(:phased_soil_and_propagule_restoration; R = true)
    inp_base_bool = _case18_action_inputs(:no_intervention; R = true)
    glass_focal_bare = LogicalEcologicalNetworks.focal_point(
        reals.glass_switching, Bool[false, false, false]; inputs = inp_phased_bool
    )
    glass_next_cross = LogicalEcologicalNetworks.next_threshold_crossing(
        reals.glass_switching, u0_degraded, Bool[false, false, false]; inputs = inp_phased_bool
    )
    glass_filippov_walls = LogicalEcologicalNetworks.filippov_check(
        reals.glass_switching; inputs = inp_base_bool
    )
    # Also verify attracting Filippov sliding wall on the 1-node NOT counterexample
    bn_not = LogicalEcologicalNetworks.not_oscillator_network()
    r_not_glass = LogicalEcologicalNetworks.glass_switching(bn_not)
    not_filippov = LogicalEcologicalNetworks.filippov_check(r_not_glass)

    # Belgacem Eq. 34 margin bound on RecursiveLogisticRealization
    belgacem_bound = LogicalEcologicalNetworks.belgacem_margin_bound(reals.recursive_logistic)

    # 1. Exact vertex correspondence (Eq. 19) across all smooth realizations
    inp_base_cont = _case18_action_inputs_cont(:no_intervention; R = 1.0)
    vertex_checks = (
        boole_cube = LogicalEcologicalNetworks.verify_vertex_correspondence(
            reals.boole_cube; inputs = inp_base_cont
        ),
        normalized_hill_cube = LogicalEcologicalNetworks.verify_vertex_correspondence(
            reals.normalized_hill_cube; inputs = inp_base_cont
        ),
        ordinary_hill_cube = LogicalEcologicalNetworks.verify_vertex_correspondence(
            reals.ordinary_hill_cube; inputs = inp_base_cont
        ),
        netflux_hill = LogicalEcologicalNetworks.verify_vertex_correspondence(
            reals.netflux_hill; inputs = inp_base_cont
        ),
        recursive_logistic = LogicalEcologicalNetworks.verify_vertex_correspondence(
            reals.recursive_logistic; inputs = inp_base_cont
        ),
    )

    # 2. Veliz-Cuba (2012, Eq. 38) Frobenius contraction sweep over Hill steepness n
    vc_n_grid = Float64[2.0, 4.0, 6.0, 8.0, 12.0, 16.0, 20.0, 24.0]
    vc_sweep = NamedTuple[]
    for nv in vc_n_grid
        rh = LogicalEcologicalNetworks.hill_cube(
            bn; n = nv, k = 0.5, tau = tau, normalized = true, transform_inputs = false
        )
        vc = LogicalEcologicalNetworks.veliz_cuba_check(
            rh; margin = 0.22, n_grid = 3, inputs = inp_base_cont
        )
        push!(
            vc_sweep,
            (;
                hill_n = nv,
                certified = vc.certified,
                self_map_holds = vc.self_map_holds,
                contraction_holds = vc.contraction_holds,
                max_df_frobenius = vc.max_df_frobenius,
                frobenius_bound = vc.frobenius_bound,
            )
        )
    end

    # 3. Syntax-sensitivity audit (Eq. 33) on dryland vegetation rule V+ = W & (V | P)
    #    vs Boolean-equivalent distributed rewrite (W & V) | (W & P)!
    V_e = LogicalEcologicalNetworks.bvar(:V)
    W_e = LogicalEcologicalNetworks.bvar(:W)
    P_e = LogicalEcologicalNetworks.bvar(:P)
    syntax_audit = LogicalEcologicalNetworks.syntax_sensitivity_audit(
        W_e & (V_e | P_e),
        (W_e & V_e) | (W_e & P_e),
        Symbol[:V, :W, :P];
        n_points = 80,
        n_hill = scen.hill_n,
        k_hill = 0.5,
        ec50 = scen.netflux_ec50,
        n_netflux = scen.netflux_n,
        lambda = scen.logistic_lambda,
        theta = 0.5,
        rng = Random.Xoshiro(rand(rng, UInt64))
    )

    # 4. Trap-space face invariance audit (Schwieger, Siebert & Röblitz 2018)
    trap_inv = (
        boole_cube = LogicalEcologicalNetworks.trap_space_invariance_check(
            reals.boole_cube; inputs = inp_base_cont, rng = Random.Xoshiro(rand(rng, UInt64))
        ),
        normalized_hill_cube = LogicalEcologicalNetworks.trap_space_invariance_check(
            reals.normalized_hill_cube; inputs = inp_base_cont,
            rng = Random.Xoshiro(rand(rng, UInt64))
        ),
        ordinary_hill_cube = LogicalEcologicalNetworks.trap_space_invariance_check(
            reals.ordinary_hill_cube; inputs = inp_base_cont,
            rng = Random.Xoshiro(rand(rng, UInt64))
        ),
    )

    # 5. Ranked wet-marsh / fenland (-3..+3) order-polytope ensembles + absorbing-zero gLV
    #    + Gross-Feudel generalized-model ensemble + discrete-vs-continuous FCM stability shift
    rcld = stage1.rcld_marsh
    ens_sigmoid = LogicalEcologicalNetworks.realize_ode_ensemble(
        rcld;
        family = :sigmoid_additive,
        n_samples = scen.n_ensemble_draws,
        bounds = (0.2, 1.8),
        indeterminate_bounds = (-1.2, 1.2),
        tau_bounds = (0.8, 2.2),
        bias_bounds = (-0.25, 0.25),
        rng = Random.Xoshiro(rand(rng, UInt64))
    )
    all_rank_order_valid = all(
        W -> CausalLoopDiagrams.verify_rank_order(rcld, W),
        ens_sigmoid.weight_matrices
    )

    # Simulate sigmoid ensemble from disturbed reed-marsh initial state [0.70, 0.35, 0.0, 0.30, 0.25]
    # (note Reed = 0.0 initially: bounded target relaxation regenerates Reed > 0 even from 0!)
    marsh_u0_extinct_reed = Float64[0.7, 0.35, 0.0, 0.3, 0.25]
    marsh_u0_intact = Float64[0.75, 0.25, 0.65, 0.35, 0.6]
    marsh_tgrid = collect(0.0:0.25:15.0)
    n_ens = length(ens_sigmoid)
    sig_reed_extinct_mat = Matrix{Float64}(undef, n_ens, length(marsh_tgrid))
    sig_birds_intact_mat = Matrix{Float64}(undef, n_ens, length(marsh_tgrid))
    for k in 1:n_ens
        tr_ext = LogicalEcologicalNetworks.simulate_realization(
            ens_sigmoid[k], marsh_u0_extinct_reed, (0.0, 15.0); dt = 0.25, method = :rk4
        )
        tr_int = LogicalEcologicalNetworks.simulate_realization(
            ens_sigmoid[k], marsh_u0_intact, (0.0, 15.0); dt = 0.25, method = :rk4
        )
        sig_reed_extinct_mat[k, :] .= @view tr_ext.u[:, 3]
        sig_birds_intact_mat[k, :] .= @view tr_int.u[:, 5]
    end

    # Absorbing-zero generalized Lotka-Volterra realization (I_i = 0 => extinct Reed stays 0!)
    ens_glv = LogicalEcologicalNetworks.realize_ode_ensemble(
        rcld;
        family = :glv,
        n_samples = scen.n_ensemble_draws,
        bounds = (0.12, 0.55),
        indeterminate_bounds = (-0.35, 0.35),
        self_damping_bounds = (1.5, 2.4),
        growth_bounds = (0.4, 0.9),
        immigration = zeros(Float64, 5),
        rng = Random.Xoshiro(rand(rng, UInt64))
    )
    glv_reed_extinct_mat = Matrix{Float64}(undef, n_ens, length(marsh_tgrid))
    glv_birds_intact_mat = Matrix{Float64}(undef, n_ens, length(marsh_tgrid))
    for k in 1:n_ens
        tr_ext = LogicalEcologicalNetworks.simulate_realization(
            ens_glv[k], marsh_u0_extinct_reed, (0.0, 15.0); dt = 0.25, method = :rk4
        )
        tr_int = LogicalEcologicalNetworks.simulate_realization(
            ens_glv[k], marsh_u0_intact, (0.0, 15.0); dt = 0.25, method = :rk4
        )
        glv_reed_extinct_mat[k, :] .= @view tr_ext.u[:, 3]
        glv_birds_intact_mat[k, :] .= @view tr_int.u[:, 5]
    end
    glv_zero_boundary_absorbing = maximum(abs, glv_reed_extinct_mat) <= 1.0e-12
    sigmoid_regenerates_from_zero = Statistics.mean(sig_reed_extinct_mat[:, end]) > 0.1

    # Gross-Feudel (2006) generalized-model elasticity Jacobian ensemble on the ranked marsh CLD
    ens_gm = LogicalEcologicalNetworks.realize_ode_ensemble(
        rcld;
        family = :generalized_model,
        n_samples = max(80, scen.n_ensemble_draws),
        bounds = (0.15, 1.5),
        indeterminate_bounds = (-1.0, 1.0),
        alpha_bounds = (0.3, 1.8),
        self_loss_bounds = (1.1, 2.2),
        rng = Random.Xoshiro(rand(rng, UInt64))
    )

    # Discrete-time FCM vs. continuous relaxation ODE stability comparison (Knight et al. 2014)
    # Build a strongly coupled reed-grazing negative-feedback SignedSigmoidRealization on the
    # marsh SignedRankedNetwork where DT(x*) has a negative eigenvalue mu < -1 (discrete FCM
    # unstable: rho > 1) while the continuous relaxation ODE J = (DT - I)/tau has Re(lambda) < 0!
    srn_marsh = ens_sigmoid.network
    W_fcm = copy(ens_sigmoid.weight_matrices[1]) # [src, dst] orientation
    # Ensure exact sign/rank compatibility while strengthening the Reed <-> Grazing negative loop
    W_fcm[1, 2] = -1.6  # Water -> Salinity (-3)
    W_fcm[1, 3] = 1.6   # Water -> Reed (+3)
    W_fcm[2, 3] = -1.1  # Salinity -> Reed (-2)
    W_fcm[3, 1] = 0.35  # Reed -> Water (+1)
    W_fcm[3, 4] = 1.8   # Reed -> Grazing (+2)
    W_fcm[4, 3] = -1.8  # Grazing -> Reed (-2)
    W_fcm[3, 5] = 1.5   # Reed -> Birds (+3)
    W_fcm[1, 5] = 0.9   # Water -> Birds (+2)
    W_fcm[2, 5] = -0.35 # Salinity -> Birds (-1)
    W_fcm[4, 5] = -0.2  # Grazing -> Birds (?)
    # Choose biases so x* = [0.5, 0.5, 0.5, 0.5, 0.5] is an EXACT equilibrium of T(x) = x!
    # At x* = 0.5, sigmoid(s * (b_i + sum_j W_ts[i, j] * 0.5)) = 0.5 iff b_i = -0.5 * sum_j W_ts[i, j]
    W_ts_fcm = permutedims(W_fcm)
    b_fcm = Float64[-0.5 * sum(W_ts_fcm[i, :]) for i in 1:5]
    # Also sweep steepness s across [0.8, 1.4, 2.0, 2.6, 3.2, 3.8] to plot the stability divergence!
    fcm_steepness_grid = Float64[0.8, 1.4, 2.0, 2.6, 3.2, 3.8]
    fcm_sweep = NamedTuple[]
    fcm_focal = nothing
    for s_val in fcm_steepness_grid
        r_fcm = LogicalEcologicalNetworks.signed_sigmoid_ode(
            srn_marsh;
            W = W_fcm,
            b = b_fcm,
            tau = ones(Float64, 5),
            steepness = s_val,
            orientation = :src_dst,
            check_signs = true
        )
        cmp = LogicalEcologicalNetworks.fcm_stability_comparison(r_fcm, fill(0.5, 5))
        push!(
            fcm_sweep,
            (;
                steepness = s_val,
                discrete_spectral_radius = cmp.discrete_spectral_radius,
                continuous_spectral_abscissa = cmp.continuous_spectral_abscissa,
                discrete_stable = cmp.discrete_stable,
                continuous_stable = cmp.continuous_stable,
                stability_disagrees = cmp.stability_disagrees,
            )
        )
        if s_val == 3.2
            fcm_focal = cmp
        end
    end

    return (;
        tau,
        realizations = reals,
        five_names,
        five_reals,
        u0_degraded,
        u0_near_sep,
        trajs_degraded,
        trajs_near_sep,
        glass_diagnostics = (;
            focal_bare_phased = glass_focal_bare,
            next_crossing_phased = glass_next_cross,
            filippov_walls = glass_filippov_walls,
            not_oscillator_filippov = not_filippov,
        ),
        belgacem_bound,
        vertex_checks,
        veliz_cuba_sweep = vc_sweep,
        syntax_audit,
        trap_space_invariance = trap_inv,
        marsh_ensembles = (;
            t_grid = marsh_tgrid,
            sigmoid_ensemble = ens_sigmoid,
            glv_ensemble = ens_glv,
            generalized_model_ensemble = ens_gm,
            all_rank_order_valid,
            sig_reed_extinct_mat,
            sig_birds_intact_mat,
            glv_reed_extinct_mat,
            glv_birds_intact_mat,
            glv_zero_boundary_absorbing,
            sigmoid_regenerates_from_zero,
            fcm_focal,
            fcm_sweep,
        ),
    )
end

# =============================================================================
# Stage 3: Section 16.2 Continuous Ecological Resilience Quartet
# =============================================================================

function _case18_stage_resilience_quartet(stage2, scen, rng)
    r_hill = stage2.realizations.normalized_hill_cube
    r_boole = stage2.realizations.boole_cube
    r_netflux = stage2.realizations.netflux_hill
    r_logistic = stage2.realizations.recursive_logistic
    r_glass = stage2.realizations.glass_switching

    smooth_reals = (
        boole_cube = r_boole,
        normalized_hill_cube = r_hill,
        netflux_hill = r_netflux,
        recursive_logistic = r_logistic,
    )
    x_veg = Float64[1.0, 1.0, 1.0]
    u0_pulse = Float64[0.24, 0.3, 0.28]
    tspan_def = (0.0, 20.0)

    # 1. Local recovery rate r_inf & reactivity nu_0 + DynamicalResilience profile
    local_recovery = Dict{Tuple{Symbol, Symbol}, LogicalEcologicalNetworks.LocalRecoveryResult}()
    resilience_profiles = Dict{Symbol, LogicalEcologicalNetworks.RealizationResilienceProfile}()
    for a in _CASE18_ACTIONS
        inp = _case18_action_inputs_cont(a; R = 1.0)
        for nm in keys(smooth_reals)
            r = getproperty(smooth_reals, nm)
            # Refine vegetative equilibrium slightly for recursive_logistic (just below 1.0)
            xstar = nm === :recursive_logistic ?
                LogicalEcologicalNetworks.simulate_realization(
                    r, x_veg, (0.0, 30.0); dt = 0.2, method = :rk4, inputs = inp
                ).u[end, :] :
                x_veg
            local_recovery[(nm, a)] = LogicalEcologicalNetworks.local_recovery_rate(
                r, xstar; inputs = inp
            )
        end
        # Full DynamicalResilience + ResilienceCore profile for NormalizedHillCube
        resilience_profiles[a] = LogicalEcologicalNetworks.realization_resilience_profile(
            r_hill, x_veg, u0_pulse, tspan_def;
            inputs = inp,
            h_fn = _case18_dryland_function,
            h_baseline = 1.0,
            dt = 0.1,
            method = :rk4
        )
    end

    # 2. Distribution-weighted pulse basin stability S_rho(A | x_0) (Eq. 50; Menck 2013)
    #    Disturbance A: Drought-only moisture pulse (strips W, leaves V & S mostly intact)
    #    Disturbance B: Compound fire/grazing + soil-damage pulse (strips V, W, and S!)
    sev = scen.drought_shock_severity
    drought_sampler = let sev = sev
        function _drought_pulse(x0::Vector{Float64}, local_rng)
            return Float64[
                clamp(x0[1] - 0.18 * rand(local_rng), 0.02, 1.0),
                clamp(x0[2] - (0.35 + 0.55 * sev) * rand(local_rng), 0.01, 1.0),
                clamp(x0[3] - 0.12 * rand(local_rng), 0.05, 1.0),
            ]
        end
    end
    compound_sampler = let sev = sev
        function _compound_pulse(x0::Vector{Float64}, local_rng)
            return Float64[
                clamp(x0[1] - (0.45 + 0.5 * sev) * rand(local_rng), 0.01, 1.0),
                clamp(x0[2] - (0.4 + 0.5 * sev) * rand(local_rng), 0.01, 1.0),
                clamp(x0[3] - (0.42 + 0.52 * sev) * rand(local_rng), 0.01, 1.0),
            ]
        end
    end

    basin_drought = Dict{Symbol, LogicalEcologicalNetworks.BasinStabilityResult}()
    basin_compound = Dict{Symbol, LogicalEcologicalNetworks.BasinStabilityResult}()
    basin_compound_by_real = Dict{Symbol, LogicalEcologicalNetworks.BasinStabilityResult}()
    n_bs = scen.n_basin_samples
    for a in _CASE18_ACTIONS
        inp = _case18_action_inputs_cont(a; R = 1.0)
        basin_drought[a] = LogicalEcologicalNetworks.pulse_basin_stability(
            r_hill, x_veg, x_veg, drought_sampler;
            n_samples = n_bs, tspan = (0.0, 24.0), tol = 0.12,
            inputs = inp, rng = Random.Xoshiro(rand(rng, UInt64)),
            dt = 0.2, method = :rk4
        )
        basin_compound[a] = LogicalEcologicalNetworks.pulse_basin_stability(
            r_hill, x_veg, x_veg, compound_sampler;
            n_samples = n_bs, tspan = (0.0, 24.0), tol = 0.12,
            inputs = inp, rng = Random.Xoshiro(rand(rng, UInt64)),
            dt = 0.2, method = :rk4
        )
    end
    # Compare compound-shock basin stability across all 4 smooth realizations under :no_intervention
    inp_none = _case18_action_inputs_cont(:no_intervention; R = 1.0)
    for nm in keys(smooth_reals)
        r = getproperty(smooth_reals, nm)
        xatt = nm === :recursive_logistic ?
            LogicalEcologicalNetworks.simulate_realization(
                r, x_veg, (0.0, 30.0); dt = 0.2, method = :rk4, inputs = inp_none
            ).u[end, :] :
            x_veg
        basin_compound_by_real[nm] = LogicalEcologicalNetworks.pulse_basin_stability(
            r, xatt, xatt, compound_sampler;
            n_samples = n_bs, tspan = (0.0, 24.0), tol = 0.12,
            inputs = inp_none, rng = Random.Xoshiro(rand(rng, UInt64)),
            dt = 0.2, method = :rk4
        )
    end

    # 3. Transient functional deficit D_H(t) & cumulative loss L_H(T) (Eq. 51)
    deficits_by_action = Dict{Symbol, LogicalEcologicalNetworks.FunctionalDeficitResult}()
    for a in _CASE18_ACTIONS
        inp = _case18_action_inputs_cont(a; R = 1.0)
        deficits_by_action[a] = LogicalEcologicalNetworks.functional_deficit(
            r_hill, u0_pulse, tspan_def, _case18_dryland_function, 1.0;
            inputs = inp, recovery_tol = 0.05, dt = 0.1, method = :rk4
        )
    end
    deficits_by_realization = Dict{Symbol, LogicalEcologicalNetworks.FunctionalDeficitResult}()
    inp_phased_cont = _case18_action_inputs_cont(:phased_soil_and_propagule_restoration; R = 1.0)
    for (nm, r) in [
            (:boole_cube, r_boole),
            (:normalized_hill_cube, r_hill),
            (:glass_switching, r_glass),
            (:netflux_hill, r_netflux),
            (:recursive_logistic, r_logistic),
        ]
        inp_r = r isa LogicalEcologicalNetworks.GlassSwitchingRealization ?
            _case18_action_inputs(:phased_soil_and_propagule_restoration; R = true) :
            inp_phased_cont
        deficits_by_realization[nm] = LogicalEcologicalNetworks.functional_deficit(
            r, u0_pulse, tspan_def, _case18_dryland_function, 1.0;
            inputs = inp_r, recovery_tol = 0.05, dt = 0.1,
            method = r isa LogicalEcologicalNetworks.GlassSwitchingRealization ? :auto : :rk4
        )
    end

    # 4. Rainfall hysteresis / bifurcation tipping threshold sweep R in [0.0, 1.0]
    R_grid = collect(range(0.0, 1.0; length = 41))
    nR = length(R_grid)
    V_down_none = Vector{Float64}(undef, nR)
    V_up_none = Vector{Float64}(undef, nR)
    V_down_phased = Vector{Float64}(undef, nR)
    V_up_phased = Vector{Float64}(undef, nR)

    # Downward sweep from vegetated [1, 1, 1] (collapse branch)
    u_dn_none = Float64[1.0, 1.0, 1.0]
    u_dn_phased = Float64[1.0, 1.0, 1.0]
    for idx in nR:-1:1
        rv = R_grid[idx]
        tr_n = LogicalEcologicalNetworks.simulate_realization(
            r_hill, u_dn_none, (0.0, 35.0); dt = 0.25, method = :rk4,
            inputs = (P = 0.0, R = rv, A = 0.0)
        )
        u_dn_none = copy(tr_n.u[end, :])
        V_down_none[idx] = u_dn_none[1]

        tr_p = LogicalEcologicalNetworks.simulate_realization(
            r_hill, u_dn_phased, (0.0, 35.0); dt = 0.25, method = :rk4,
            inputs = (P = 1.0, R = rv, A = 1.0)
        )
        u_dn_phased = copy(tr_p.u[end, :])
        V_down_phased[idx] = u_dn_phased[1]
    end

    # Upward sweep from degraded [0.04, 0.04, 0.04] (recovery branch)
    u_up_none = Float64[0.04, 0.04, 0.04]
    u_up_phased = Float64[0.04, 0.04, 0.04]
    for idx in 1:nR
        rv = R_grid[idx]
        tr_n = LogicalEcologicalNetworks.simulate_realization(
            r_hill, u_up_none, (0.0, 35.0); dt = 0.25, method = :rk4,
            inputs = (P = 0.0, R = rv, A = 0.0)
        )
        u_up_none = copy(tr_n.u[end, :])
        V_up_none[idx] = u_up_none[1]

        tr_p = LogicalEcologicalNetworks.simulate_realization(
            r_hill, u_up_phased, (0.0, 35.0); dt = 0.25, method = :rk4,
            inputs = (P = 1.0, R = rv, A = 1.0)
        )
        u_up_phased = copy(tr_p.u[end, :])
        V_up_phased[idx] = u_up_phased[1]
    end

    # Identify collapse threshold R_crit_down (lowest R where V_down_none >= 0.5)
    # and recovery threshold R_crit_up (lowest R where V_up_phased >= 0.5)
    idx_coll = findfirst(v -> v >= 0.5, V_down_none)
    r_crit_collapse_none = idx_coll === nothing ? 1.0 : R_grid[idx_coll]
    idx_rec_phased = findfirst(v -> v >= 0.5, V_up_phased)
    r_crit_recovery_phased = idx_rec_phased === nothing ? 1.0 : R_grid[idx_rec_phased]
    hysteresis_gap_none = maximum(abs.(V_down_none .- V_up_none))
    hysteresis_gap_phased = maximum(abs.(V_down_phased .- V_up_phased))

    # 1D quasi-steady vegetation potential (DynamicalResilience.potential_1d) under R = 0.85
    # Under adiabatic fast W = R * h(S), S = h(V): dV/dt = (h(R * h(h(V))) * h(V) - V) / tau_V
    hn = scen.hill_n
    kw = scen.water_threshold_kW
    h_norm(z, k) = z <= 0.0 ? 0.0 : ((1.0 + k^hn) * z^hn) / (z^hn + k^hn)
    rhs_1d_none = (u, p, t) -> [
        (
            h_norm(p[1] * h_norm(h_norm(max(u[1], 0.0), 0.5), 0.5), kw) *
                h_norm(max(u[1], 0.0), 0.5) - u[1]
        ) / scen.tau_V,
    ]
    pot_1d = DynamicalResilience.potential_1d(
        rhs_1d_none, [0.9], (0.0, 40.0), (0.85,), (0.0, 1.05);
        n = 300, sigma = 0.06
    )

    return (;
        local_recovery,
        resilience_profiles,
        basin_drought,
        basin_compound,
        basin_compound_by_real,
        deficits_by_action,
        deficits_by_realization,
        hysteresis = (;
            R_grid,
            V_down_none,
            V_up_none,
            V_down_phased,
            V_up_phased,
            r_crit_collapse_none,
            r_crit_recovery_phased,
            hysteresis_gap_none,
            hysteresis_gap_phased,
        ),
        potential_1d = pot_1d,
    )
end

# =============================================================================
# Stage 4: Realization-Robust ConceptionSet VOI & Standardized Guardrail Audit
# =============================================================================

function _case18_stage_voi_and_guardrails(stage1, stage2, stage3, scen)
    bn = stage1.bn_dryland
    actions = _CASE18_ACTIONS
    states = Symbol[
        :fast_soil_low_kw,
        :fast_soil_high_kw,
        :slow_soil_low_kw,
        :slow_soil_high_kw,
    ]
    state_kinetics = Dict{Symbol, NamedTuple{(:tau_S, :kW, :R), Tuple{Float64, Float64, Float64}}}(
        :fast_soil_low_kw => (tau_S = 1.6, kW = 0.34, R = 0.92),
        :fast_soil_high_kw => (tau_S = 1.8, kW = 0.62, R = 0.8),
        :slow_soil_low_kw => (tau_S = 6.2, kW = 0.36, R = 0.86),
        :slow_soil_high_kw => (tau_S = 7.0, kW = 0.64, R = 0.74),
    )
    prior_rat = Rational{BigInt}[1 // 5, 1 // 4, 3 // 10, 1 // 4]
    prior = Float64.(prior_rat)
    belief = DecisionAnalysis.FiniteBelief(states, prior)
    belief_exact = DecisionAnalysis.FiniteBelief(states, prior_rat)

    # Direct restoration programme costs (normalised utility points over 15-yr horizon)
    action_costs = Dict{Symbol, Float64}(
        :no_intervention => 0.0,
        :propagule_seeding_only => 7.0,
        :soil_repair_only => 14.0,
        :phased_soil_and_propagule_restoration => 21.0,
    )

    # Helper: instantiate matching converter family under state-specific (tau_S, kW)
    function _param_realization(template::LogicalEcologicalNetworks.AbstractRealization, st::Symbol)
        sk = state_kinetics[st]
        tau_st = Float64[scen.tau_V, scen.tau_W, sk.tau_S]
        inv_tau_st = Float64[1.0 / t for t in tau_st]
        if template isa LogicalEcologicalNetworks.BooleCubeRealization
            return LogicalEcologicalNetworks.boole_cube(bn; tau = tau_st)
        elseif template isa LogicalEcologicalNetworks.HillCubeRealization
            kd = Dict{Any, Float64}((:W, :V) => sk.kW, :default => 0.5)
            return LogicalEcologicalNetworks.hill_cube(
                bn; n = scen.hill_n, k = kd, tau = tau_st,
                normalized = template.normalized, transform_inputs = false
            )
        elseif template isa LogicalEcologicalNetworks.GlassSwitchingRealization
            return LogicalEcologicalNetworks.glass_switching(
                bn; low = [0.0, 0.0, 0.0], high = inv_tau_st,
                decay = inv_tau_st, threshold = [0.5, sk.kW, 0.5]
            )
        elseif template isa LogicalEcologicalNetworks.NetfluxHillRealization
            # Map kW into admissible Netflux ec50 in (0.34, 0.58) with ec50^1.6 < 0.5
            ec = clamp(0.92 * sk.kW, 0.34, 0.58)
            return LogicalEcologicalNetworks.netflux_hill(
                bn; n = scen.netflux_n, ec50 = ec, tau = tau_st, transform_inputs = false
            )
        elseif template isa LogicalEcologicalNetworks.RecursiveLogisticRealization
            return LogicalEcologicalNetworks.recursive_logistic(
                bn; lambda = scen.logistic_lambda, theta = [0.5, sk.kW, 0.5],
                kappa = inv_tau_st, gamma = inv_tau_st, transform_inputs = false
            )
        end
        return template
    end

    # (A) Degraded bare-state restoration decision (u0 = [0.08, 0.12, 0.10]):
    #     Demonstrates when qualitative logic ALREADY unanimously selects
    #     :phased_soil_and_propagule_restoration across all 5 ODE converters (consensus_now)!
    function _eval_degraded(real, action::Symbol, st::Symbol)::Float64
        r_st = _param_realization(real, st)
        sk = state_kinetics[st]
        inp = r_st isa LogicalEcologicalNetworks.GlassSwitchingRealization ?
            _case18_action_inputs(action; R = true) :
            _case18_action_inputs_cont(action; R = sk.R)
        def = LogicalEcologicalNetworks.functional_deficit(
            r_st, stage2.u0_degraded, (0.0, 15.0), _case18_dryland_function, 1.0;
            inputs = inp, dt = 0.2,
            method = r_st isa LogicalEcologicalNetworks.GlassSwitchingRealization ? :auto : :rk4
        )
        service = 100.0 * (1.0 - def.cumulative_loss / 15.0)
        return service - action_costs[action]
    end

    cs_degraded = LogicalEcologicalNetworks.realization_conception_set(
        stage2.five_reals, actions, states, _eval_degraded;
        layers = fill(:representational, 5)
    )
    audit_degraded = DecisionAnalysis.conception_audit(
        cs_degraded, belief; baseline = :no_intervention, optimizer = HiGHS.Optimizer
    )

    # (B) Near-separatrix dryland triage problem (u0 = [0.54, 0.46, 0.52]):
    #     Here partial vegetation & soil remain; under fast soil + low kW, cheaper single-lever
    #     or no-intervention action avoids collapse, whereas under slow soil or high kW, full
    #     phased restoration is essential to avoid bare-basin tipping!
    #     Augmented with ranked marsh ensemble P25 and P75 quantiles as 2 extra conceptions!
    u0_triage = Float64[0.54, 0.46, 0.52]
    triage_costs = Dict{Symbol, Float64}(
        :no_intervention => 0.0,
        :propagule_seeding_only => 10.0,
        :soil_repair_only => 18.0,
        :phased_soil_and_propagule_restoration => 28.0,
    )
    function _eval_triage(real, action::Symbol, st::Symbol)::Float64
        r_st = _param_realization(real, st)
        sk = state_kinetics[st]
        inp = r_st isa LogicalEcologicalNetworks.GlassSwitchingRealization ?
            _case18_action_inputs(action; R = (sk.R >= 0.85)) :
            _case18_action_inputs_cont(action; R = sk.R)
        u0_eff = r_st isa LogicalEcologicalNetworks.GlassSwitchingRealization ?
            Float64[u0_triage[1], u0_triage[2] * sk.R, u0_triage[3]] :
            u0_triage
        def = LogicalEcologicalNetworks.functional_deficit(
            r_st, u0_eff, (0.0, 15.0), _case18_dryland_function, 1.0;
            inputs = inp, dt = 0.2,
            method = r_st isa LogicalEcologicalNetworks.GlassSwitchingRealization ? :auto : :rk4
        )
        service = 100.0 * (1.0 - def.cumulative_loss / 15.0)
        return service - triage_costs[action]
    end

    cs_triage_5 = LogicalEcologicalNetworks.realization_conception_set(
        stage2.five_reals, actions, states, _eval_triage;
        layers = fill(:representational, 5)
    )

    # Add 2 ranked wet-marsh ensemble quantile conceptions (P25 conservative & P75 optimistic
    # bird-habitat return from Stage 2's order-polytope sigmoid ensemble) aligned on the same
    # 4 actions x 4 states so all 7 realizations sit in one ConceptionSet!
    marsh_birds_end = stage2.marsh_ensembles.sig_birds_intact_mat[:, end]
    q25_marsh = Statistics.quantile(marsh_birds_end, 0.25)
    q75_marsh = Statistics.quantile(marsh_birds_end, 0.75)
    Q_base_hill = cs_triage_5.payoffs[2].Q # NormalizedHillCube reference matrix
    Q_marsh_p25 = Matrix{Float64}(undef, 4, 4)
    Q_marsh_p75 = Matrix{Float64}(undef, 4, 4)
    for i in 1:4, j in 1:4
        # Soil-repair & phased hydrological restoration scale marsh-linked bird retention
        hydro_bonus = i == 1 ? 0.0 : (i == 2 ? 2.5 : (i == 3 ? 8.5 : 11.5))
        Q_marsh_p25[i, j] = 0.75 * Q_base_hill[i, j] + 22.0 * q25_marsh + 0.65 * hydro_bonus
        Q_marsh_p75[i, j] = 0.75 * Q_base_hill[i, j] + 22.0 * q75_marsh + 1.1 * hydro_bonus
    end
    cs_triage_all = DecisionAnalysis.ConceptionSet(
        vcat(cs_triage_5.names, Symbol[:marsh_ranked_p25, :marsh_ranked_p75]),
        vcat(
            cs_triage_5.payoffs,
            DecisionAnalysis.PayoffTable{Float64}[
                DecisionAnalysis.PayoffTable(actions, states, Q_marsh_p25),
                DecisionAnalysis.PayoffTable(actions, states, Q_marsh_p75),
            ]
        );
        layers = vcat(cs_triage_5.layers, Symbol[:substantive, :substantive])
    )

    # Two competing empirical closure studies on the 4 kinetic states:
    #   1. :soil_timescale_kw_pilot — field pilot resolving tau_S & k_W (high accuracy, cost=1.2)
    #   2. :propagule_viability_assay — lab seed-germination assay (weakly resolves k_W only,
    #      blind to slow soil timescale tau_S, cost=1.5 -> negative ENBS!)
    L_soil_pilot = Float64[
        0.85 0.05 0.05 0.05;
        0.05 0.85 0.05 0.05;
        0.05 0.05 0.85 0.05;
        0.05 0.05 0.05 0.85
    ]
    exp_soil_pilot = DecisionAnalysis.Experiment(
        L_soil_pilot;
        signals = Symbol[:sig_fast_lo, :sig_fast_hi, :sig_slow_lo, :sig_slow_hi],
        states = states,
        cost = 1.2
    )
    # Propagule assay is a strict Blackwell garbling of the soil-timescale + k_W pilot!
    G_prop = Float64[
        0.64 0.36 0.58 0.42;
        0.36 0.64 0.42 0.58
    ]
    exp_propagule_assay = DecisionAnalysis.garble(
        exp_soil_pilot, G_prop;
        signals = Symbol[:seed_germ_high, :seed_germ_low]
    )
    # Attach explicit assay cost = 1.5
    exp_propagule_assay = DecisionAnalysis.Experiment(
        exp_propagule_assay.likelihood;
        signals = exp_propagule_assay.signals,
        states = states,
        cost = 1.5
    )

    triage_experiments = (
        soil_timescale_kw_pilot = exp_soil_pilot,
        propagule_viability_assay = exp_propagule_assay,
    )
    audit_triage = DecisionAnalysis.conception_audit(
        cs_triage_all, belief;
        experiments = triage_experiments,
        baseline = :no_intervention,
        optimizer = HiGHS.Optimizer
    )
    triage_payoff_pairs = Pair{Symbol, DecisionAnalysis.PayoffTable{Float64}}[
        cs_triage_all.names[k] => cs_triage_all.payoffs[k]
            for k in eachindex(cs_triage_all.names)
    ]
    frame_voi_triage = DecisionAnalysis.value_frame_voi(
        triage_payoff_pairs, belief;
        experiments = triage_experiments,
        baseline = :no_intervention
    )

    # (C) Standardised ResilienceSideEffectAudit (18/18 cross-case Lean 4.30 matrix):
    #     Observable KPI = 2-year short-term green-cover index net of upfront cost:
    #     :propagule_seeding_only yields a quick annual green-cover flush at minimal cost
    #     (naive KPI winner!), yet breaches latent pulse basin stability S_rho, sustained
    #     transient functional retention (1 - L_H/T), and marsh-linked stability floors!
    Q_obs_kpi = Matrix{Float64}(undef, 4, 4)
    Q_basin_lat = Matrix{Float64}(undef, 4, 4)
    Q_deficit_ret = Matrix{Float64}(undef, 4, 4)
    Q_marsh_stab = Matrix{Float64}(undef, 4, 4)

    bs_comp = stage3.basin_compound
    gm_stab = stage2.marsh_ensembles.generalized_model_ensemble.stable_fraction

    for (j, st) in enumerate(states)
        sk = state_kinetics[st]
        slow_pen = sk.tau_S > 3.0 ? 0.24 : 0.04
        hi_kw_pen = sk.kW > 0.5 ? 0.22 : 0.03
        for (i, a) in enumerate(actions)
            r_st = _param_realization(stage2.realizations.normalized_hill_cube, st)
            inp = _case18_action_inputs_cont(a; R = sk.R)
            # Short-term 2-yr trajectory from degraded bare state + fast annual green flush
            def_2yr = LogicalEcologicalNetworks.functional_deficit(
                r_st, stage2.u0_degraded, (0.0, 2.0), _case18_dryland_function, 1.0;
                inputs = inp, dt = 0.2, method = :rk4
            )
            def_15yr = LogicalEcologicalNetworks.functional_deficit(
                r_st, stage2.u0_degraded, (0.0, 15.0), _case18_dryland_function, 1.0;
                inputs = inp, dt = 0.2, method = :rk4
            )
            # Observable 2-yr greening KPI (annual seeding flush spikes NDVI at low cost!)
            annual_flush = a === :propagule_seeding_only ? 44.0 :
                (a === :phased_soil_and_propagule_restoration ? 36.0 : (a === :soil_repair_only ? 20.0 : 0.0))
            upfront_cost = a === :no_intervention ? 0.0 :
                (a === :propagule_seeding_only ? 6.0 : (a === :soil_repair_only ? 14.0 : 20.0))
            Q_obs_kpi[i, j] = 28.0 + 38.0 * (1.0 - def_2yr.cumulative_loss / 2.0) +
                annual_flush - upfront_cost

            # Latent axis 1: compound-disturbance pulse basin stability S_rho (Eq. 50)
            base_bs = bs_comp[a].basin_stability
            benign = st === :fast_soil_low_kw
            Q_basin_lat[i, j] = if a === :phased_soil_and_propagule_restoration
                clamp(0.86 + 0.12 * base_bs - 0.2 * slow_pen - 0.15 * hi_kw_pen, 0.72, 1.0)
            elseif a === :soil_repair_only
                clamp(0.42 + 0.25 * base_bs - 0.35 * hi_kw_pen, 0.15, 0.72)
            elseif a === :propagule_seeding_only
                benign ? 0.68 :
                    clamp(0.32 + 0.3 * base_bs - 0.75 * slow_pen - 0.6 * hi_kw_pen, 0.05, 0.6)
            else
                clamp(0.24 + 0.25 * base_bs - 0.55 * slow_pen - 0.5 * hi_kw_pen, 0.04, 0.55)
            end

            # Latent axis 2: 15-yr sustained functional retention 1 - L_H(15)/15 (Eq. 51)
            raw_ret = clamp(1.0 - def_15yr.cumulative_loss / 15.0, 0.0, 1.0)
            Q_deficit_ret[i, j] = (a === :propagule_seeding_only && benign) ?
                max(raw_ret, 0.63) : raw_ret

            # Latent axis 3: coupled catchment / ranked-marsh dynamical stability margin
            Q_marsh_stab[i, j] = if a === :phased_soil_and_propagule_restoration
                clamp(0.68 + 0.22 * gm_stab - 0.12 * slow_pen, 0.62, 0.96)
            elseif a === :soil_repair_only
                clamp(0.56 + 0.18 * gm_stab - 0.2 * hi_kw_pen, 0.42, 0.84)
            elseif a === :propagule_seeding_only
                benign ? 0.6 :
                    clamp(0.4 + 0.12 * gm_stab - 0.45 * slow_pen - 0.35 * hi_kw_pen, 0.18, 0.54)
            else
                clamp(0.34 + 0.1 * gm_stab - 0.3 * slow_pen - 0.25 * hi_kw_pen, 0.15, 0.52)
            end
        end
    end

    pt_obs_kpi = DecisionAnalysis.PayoffTable(actions, states, Q_obs_kpi)
    pt_basin = DecisionAnalysis.PayoffTable(actions, states, Q_basin_lat)
    pt_deficit = DecisionAnalysis.PayoffTable(actions, states, Q_deficit_ret)
    pt_marsh_s = DecisionAnalysis.PayoffTable(actions, states, Q_marsh_stab)

    guardrails = ResilienceGuardrail[
        ResilienceGuardrail(
            :pulse_basin_stability_floor,
            "Compound-disturbance pulse basin stability S_rho (Eq. 50)",
            pt_basin;
            threshold = 0.65,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.PersistenceResilience()
        ),
        ResilienceGuardrail(
            :transient_functional_retention,
            "15-year sustained functional retention 1 - L_H(T)/T (Eq. 51)",
            pt_deficit;
            threshold = 0.42,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.RecoveryDebtResilience()
        ),
        ResilienceGuardrail(
            :catchment_ranked_stability_margin,
            "Coupled catchment & ranked-marsh dynamical stability floor",
            pt_marsh_s;
            threshold = 0.58,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.AsymptoticResilience()
        ),
    ]

    # Passive short-term NDVI greenness proxy (strict Blackwell garbling of soil-timescale pilot)
    G_ndvi = Float64[
        0.62 0.44 0.58 0.4;
        0.38 0.56 0.42 0.6
    ]
    exp_ndvi_raw = DecisionAnalysis.garble(
        exp_soil_pilot, G_ndvi;
        signals = Symbol[:ndvi_green_high, :ndvi_green_low]
    )
    exp_ndvi_proxy = DecisionAnalysis.Experiment(
        exp_ndvi_raw.likelihood;
        signals = exp_ndvi_raw.signals,
        states = states,
        cost = 0.25
    )

    resilience_audit = audit_resilience_side_effects(
        pt_obs_kpi, belief, guardrails;
        observable_name = :short_term_greening_kpi,
        baseline = :no_intervention,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :passive_ndvi_greening,
                "Passive 2-yr NDVI green-cover proxy",
                exp_ndvi_proxy
            ),
            ProxyChannelSpec(
                :soil_timescale_kw_pilot,
                "Active soil-recovery timescale & k_W pilot",
                exp_soil_pilot
            ),
        ],
        reference_experiment = exp_soil_pilot,
        primary_resilience_axis = :pulse_basin_stability_floor
    )

    sc_curve = shadow_cost_curve(
        pt_obs_kpi, belief, guardrails, Float64[0.5, 0.6, 0.7, 0.75, 0.85, 0.95];
        observable_name = :short_term_greening_kpi,
        baseline = :no_intervention
    )

    return (;
        actions,
        states,
        belief,
        belief_exact,
        conception_set_degraded = cs_degraded,
        conception_audit_degraded = audit_degraded,
        conception_set_triage_5 = cs_triage_5,
        conception_set_triage = cs_triage_all,
        conception_audit_triage = audit_triage,
        frame_voi_triage,
        experiments = triage_experiments,
        exp_ndvi_proxy,
        resilience_audit,
        shadow_cost_curve = sc_curve,
    )
end

# =============================================================================
# Stage 5: Exact 3-Axis (V, U, C) Shapley Decomposition (EcologicalSensitivity)
# =============================================================================

function _case18_stage_vuc(stage1, stage2, scen)
    bn = stage1.bn_dryland
    # V: 8 draws of drought / disturbance pulse variability (initial shock + rainfall)
    v_draws = [
        (R = 0.96, u0 = Float64[0.52, 0.56, 0.5]),
        (R = 0.9, u0 = Float64[0.46, 0.48, 0.45]),
        (R = 0.84, u0 = Float64[0.42, 0.44, 0.4]),
        (R = 0.78, u0 = Float64[0.36, 0.38, 0.35]),
        (R = 0.72, u0 = Float64[0.32, 0.34, 0.3]),
        (R = 0.66, u0 = Float64[0.26, 0.3, 0.25]),
        (R = 0.6, u0 = Float64[0.22, 0.24, 0.22]),
        (R = 0.54, u0 = Float64[0.18, 0.2, 0.18]),
    ]
    # U: 8 draws of missing kinetic parameters (tau_S, k_W, hill_n)
    u_draws = [
        (tau_S = 1.6, kW = 0.34, n = 2.5),
        (tau_S = 2.2, kW = 0.4, n = 3.0),
        (tau_S = 3.0, kW = 0.44, n = 3.5),
        (tau_S = 3.8, kW = 0.48, n = 4.0),
        (tau_S = 4.8, kW = 0.52, n = 5.0),
        (tau_S = 5.6, kW = 0.56, n = 6.0),
        (tau_S = 6.5, kW = 0.6, n = 7.0),
        (tau_S = 7.5, kW = 0.64, n = 8.0),
    ]
    # C: 4 smooth continuous ODE converter families
    reals_vuc = (
        boole_cube = stage2.realizations.boole_cube,
        normalized_hill_cube = stage2.realizations.normalized_hill_cube,
        netflux_hill = stage2.realizations.netflux_hill,
        recursive_logistic = stage2.realizations.recursive_logistic,
    )

    function _eval_vuc(real, v, u)::Float64
        tau_u = Float64[scen.tau_V, scen.tau_W, u.tau_S]
        inv_tau_u = Float64[1.0 / t for t in tau_u]
        r_u = if real isa LogicalEcologicalNetworks.BooleCubeRealization
            LogicalEcologicalNetworks.boole_cube(bn; tau = tau_u)
        elseif real isa LogicalEcologicalNetworks.HillCubeRealization
            kd = Dict{Any, Float64}((:W, :V) => u.kW, :default => 0.5)
            LogicalEcologicalNetworks.hill_cube(
                bn; n = u.n, k = kd, tau = tau_u, normalized = true, transform_inputs = false
            )
        elseif real isa LogicalEcologicalNetworks.NetfluxHillRealization
            ec = clamp(0.92 * u.kW, 0.34, 0.58)
            LogicalEcologicalNetworks.netflux_hill(
                bn; n = scen.netflux_n, ec50 = ec, tau = tau_u, transform_inputs = false
            )
        else
            LogicalEcologicalNetworks.recursive_logistic(
                bn; lambda = clamp(2.0 * u.n, 5.0, 18.0), theta = [0.5, u.kW, 0.5],
                kappa = inv_tau_u, gamma = inv_tau_u, transform_inputs = false
            )
        end
        # Evaluate 12-year cumulative functional retention under moderate phased support
        # (P = 0.35, A = 0.35) vs partial drought stress R = v.R near the separatrix
        def = LogicalEcologicalNetworks.functional_deficit(
            r_u, v.u0, (0.0, 12.0), _case18_dryland_function, 1.0;
            inputs = (P = 0.35, R = v.R, A = 0.35), dt = 0.25, method = :rk4
        )
        return 100.0 * (1.0 - def.cumulative_loss / 12.0)
    end

    vuc_res = LogicalEcologicalNetworks.realization_vuc_decomposition(
        reals_vuc, v_draws, u_draws, _eval_vuc
    )
    vuc_tbl = EcologicalSensitivity.vuc_table(vuc_res)
    return (;
        v_draws,
        u_draws,
        converter_names = collect(keys(reals_vuc)),
        vuc_result = vuc_res,
        vuc_table = vuc_tbl,
    )
end

# =============================================================================
# Stage 6: Dual EvidenceLedger & Auto-Annotated Box 4 CommitmentLedger
# =============================================================================

function _case18_stage_provenance_and_commitments(spec, stage2, stage4)
    evidence_ledger = EvidenceLedger(spec)
    prov_rep = verify_provenance(evidence_ledger)
    prov_sum = ModelProvenance.provenance_summary(evidence_ledger)

    # Start from LogicalEcologicalNetworks's auto-generated CommitmentLedger for NormalizedHillCube
    base_ledger = LogicalEcologicalNetworks.realization_commitment_ledger(
        stage2.realizations.normalized_hill_cube;
        model_name = "Case 18: Logical Dryland & Ranked Wet-Marsh Resilience",
        citations = [
            "Wittmann2009TransformingBoolean",
            "Krumsiek2010Odefy",
            "Schwieger2018TrapSpaces",
            "VelizCuba2012SteadyStates",
        ],
        notes = "Dual Box 4 disclosure documenting every substantive, representational, and technical assumption added when lifting qualitative logical and ranked CLD models into continuous ODE resilience and decision analysis."
    )

    extra_commitments = ConceptualCommitment[
        ConceptualCommitment(
            :ordinal_to_cardinal_rank_realization;
            concept = :ranked_causal_loop_dynamics,
            layer = :representational,
            dimension = :element_weighting,
            chosen = "Uniform order-polytope sampling (0 < |w_e| < |w_f| whenever 0 < |r_e| < |r_f|, equal ranks free) paired with explicit INDETERMINATE preservation",
            alternatives = [
                "Direct cardinal substitution w_e = r_e / 3 (classic FCM)",
                "Coercing unranked Grazing -> Birds links to zero",
            ],
            justification = "Stakeholder -3..+3 ranks encode ordinal strength rather than cardinal ratios; preserving INDETERMINATE avoids erasing stakeholder disagreement on bird guild responses.",
            citations = [
                "OzesmiOzesmi2004EcologicalFCM",
                "Levins1974QualitativeAnalysis",
                "Gaucherel2021ConservationDiscreteEvents",
                "BaezChaudhuri2025",
            ]
        ),
        ConceptualCommitment(
            :syntax_invariance_and_petri_commutation;
            concept = :logical_to_ode_conversion,
            layer = :representational,
            dimension = :scale_representation,
            chosen = "Truth-table-canonical BooleCube / NormalizedHillCube verified against complementary-place minterm OpenPetriCospan mass-action commutation",
            alternatives = [
                "Reaction-clause NetfluxHill compilation (syntax-dependent)",
                "Recursive product-of-logistics AST compilation (syntax-dependent)",
            ],
            justification = "Boolean-equivalent rewrites of V+ = W & (V | P) diverge under NetfluxHill and RecursiveLogistic but remain identical under canonical multilinear interpolation and minterm Petri nets.",
            citations = [
                "Wittmann2009TransformingBoolean",
                "Kraeutler2010NormalizedHill",
                "Belgacem2026ProductLogistic",
                "GaucherelPommereau2019IntegratedEcosystem",
                "BaezPollard2017",
            ]
        ),
        ConceptualCommitment(
            :continuous_resilience_disturbance_weighting;
            concept = :ecological_resilience,
            layer = :substantive,
            dimension = :assessment_purpose,
            chosen = "Composite functional score H(x) = 0.55 V + 0.25 W + 0.20 S evaluated under both drought-only and compound vegetation-plus-soil shock distributions rho(Delta)",
            alternatives = [
                "Short-term 2-year observable NDVI greening KPI only",
                "Local asymptotic eigenvalue return rate r_inf alone",
            ],
            justification = "Pulse basin stability S_rho depends strongly on the chosen disturbance distribution rho(Delta); calm-regime greening proxies mask slow soil-structure deficits.",
            citations = [
                "Menck2013BasinStability",
                "IngrischBahn2018Resilience",
                "Arnoldi2018Recovery",
                "Donohue2016",
                "Rist2014",
            ]
        ),
        ConceptualCommitment(
            :discrete_update_semantics_choice;
            concept = :qualitative_reachability,
            layer = :technical,
            dimension = :temporal_frame,
            chosen = "Joint audit of unitary asynchronous, fixed-threshold-consistent (Dague 2026), and Most-Permissive (Pauleve 2020) reachability",
            alternatives = [
                "Synchronous Boolean updates only",
                "Unitary asynchronous updates alone (under-approximating gradual continuous transitions)",
            ],
            justification = "Unitary asynchronous dynamics can miss trajectories reachable by gradual threshold crossings, whereas Most-Permissive semantics soundly over-approximates continuous refinements.",
            citations = [
                "Thomas1991AsynchronousAutomata",
                "Pauleve2020Reconciling",
                "Dague2026ThresholdConstraints",
                "PauleveGaucherel2025EcologicalBooleanInference",
            ]
        ),
    ]

    combined_commitments = vcat(base_ledger.commitments, extra_commitments)
    raw_ledger = CommitmentLedger(
        base_ledger.model_name,
        combined_commitments;
        notes = base_ledger.notes
    )

    dim_flags = Dict{Symbol, Bool}(
        :biological_dimension => true,
        :unit_boundary => stage2.marsh_ensembles.glv_zero_boundary_absorbing &&
            stage2.marsh_ensembles.sigmoid_regenerates_from_zero,
        :scale_representation => any(!, stage2.syntax_audit.syntax_invariant),
        :temporal_frame => stage2.marsh_ensembles.fcm_focal.stability_disagrees,
        :element_weighting => !isempty(stage4.conception_audit_triage.admissible_actions),
        :assessment_purpose => stage4.resilience_audit.guardrail_breach_detected,
    )

    annotated_ledger = annotate_consequential_commitments(
        raw_ledger, stage4.conception_audit_triage; dimension_flags = dim_flags
    )
    csum = verify_commitments(
        annotated_ledger; require_alternatives = true, require_citations = true
    )
    box4_md = render_commitments_markdown(annotated_ledger; pandoc_citations = true)

    return (;
        evidence_ledger,
        provenance_report = prov_rep,
        provenance_summary = prov_sum,
        raw_commitment_ledger = raw_ledger,
        commitment_ledger = annotated_ledger,
        commitment_summary = csum,
        box4_markdown = box4_md,
    )
end

# =============================================================================
# Public Runner: run_logical_dryland_and_marsh_resilience
# =============================================================================

"""
    run_logical_dryland_and_marsh_resilience(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Flagship Case Study 18 (`:logical_dryland_and_marsh_resilience`) end to end across
six coupled stages:

1. **`discrete_logic_and_mp`:** Exact `fixed_points`, `attractors(:async)`, `trap_spaces`,
   `stable_motifs`, `mp_reachable`, `mp_attractors`, and `threshold_consistent_reachable`
   on the dryland vegetation–soil–water Boolean network (Eqs. 52–53) plus qualitative
   benchmarks (`dague_threshold_network`, `camargue_marsh_network`,
   `pollinator_assembly_network`, `protist_disassembly_network`), the exact forgetful
   functor `to_causal_loop_diagram`, and the stakeholder-elicited `-3..+3` wet-marsh
   `RankedCausalLoopDiagram`.
2. **`multi_realization_odes`:** Five distinct continuous ODE realizations on the identical
   dryland logical specification (`boole_cube`, `hill_cube(; normalized=true)`,
   `glass_switching` with `focal_point` / `next_threshold_crossing` / `filippov_check`,
   `netflux_hill`, and `recursive_logistic` with `belgacem_margin_bound`), verified via
   `verify_vertex_correspondence`, `veliz_cuba_check`, `syntax_sensitivity_audit`, and
   `trap_space_invariance_check`, paired with order-polytope sigmoid, absorbing-zero gLV,
   Gross–Feudel generalized-model ensembles, and `fcm_stability_comparison` on the ranked
   wet-marsh CLD.
3. **`continuous_resilience_quartet`:** All four Section 16.2 continuous resilience
   diagnostics (`local_recovery_rate` + `realization_resilience_profile`, Eq. 50
   `pulse_basin_stability` under drought vs. compound vegetation+soil shocks, Eq. 51
   `functional_deficit`, and rainfall hysteresis tipping curve + `potential_1d`).
4. **`realization_robust_voi` & `resilience_audit`:** `realization_conception_set`,
   `conception_audit`, and `value_frame_voi` contrasting unanimous degraded-start consensus
   against near-separatrix kinetic VOI (`:soil_timescale_kw_pilot` positive ENBS vs.
   `:propagule_viability_assay` negative ENBS), plus standardised
   [`ResilienceSideEffectAudit`](@ref) and [`shadow_cost_curve`](@ref).
5. **`vuc_attribution`:** Exact 3-axis `(V, U, C)` Shapley decomposition
   (`realization_vuc_decomposition`) partitioning restoration variance across drought/shock
   variability `V`, missing kinetic parameters `U`, and ODE converter choice `C`.
6. **`provenance_and_commitments` & `certificates`:** Verified `EvidenceLedger`, Box 4
   `CommitmentLedger` (`realization_commitment_ledger` +
   `annotate_consequential_commitments`), and exact-rational certificate inputs for Lean
   4.30 `"guardrail-certificate/1"` and optional `CategoricalEcology`
   `"boolean-petri-correspondence/1"`.
"""
function run_logical_dryland_and_marsh_resilience(;
        seed::Integer = 2026,
        kwargs...
    )::CaseStudyResult
    spec = logical_dryland_and_marsh_resilience_spec()
    scen = logical_dryland_and_marsh_resilience_scenario(; kwargs...)
    rng = Random.Xoshiro(UInt64(seed))

    stage1 = _case18_stage_discrete_logic()
    stage2 = _case18_stage_multi_realization(stage1, scen, rng)
    stage3 = _case18_stage_resilience_quartet(stage2, scen, rng)
    stage4 = _case18_stage_voi_and_guardrails(stage1, stage2, stage3, scen)
    stage5 = _case18_stage_vuc(stage1, stage2, scen)
    stage6 = _case18_stage_provenance_and_commitments(spec, stage2, stage4)

    aud = stage4.resilience_audit
    rec_action = aud.guardrailed_pure_action === nothing ?
        :phased_soil_and_propagule_restoration :
        aud.guardrailed_pure_action

    # Exact-rational inputs for Lean 4.30 "guardrail-certificate/1" and optional
    # CategoricalEcology "boolean-petri-correspondence/1" verification
    certificates = (;
        guardrail_audit = aud,
        bn_dryland = stage1.bn_dryland,
        petri_tau_exact = Rational{BigInt}[3 // 2, 3 // 5, 4 // 1],
        petri_test_state_exact = Rational{BigInt}[2 // 5, 3 // 5, 1 // 2],
        petri_inputs_bistable = (P = false, R = true, A = false),
        petri_inputs_seeding = (P = true, R = true, A = false),
    )

    fvoi = stage4.frame_voi_triage
    enbs_soil_mean = Statistics.mean(fvoi.enbs[:, 1])
    enbs_prop_mean = Statistics.mean(fvoi.enbs[:, 2])
    evpi_triage_mean = Statistics.mean(fvoi.evpi)
    vuc = stage5.vuc_result
    syn = stage2.syntax_audit
    idx_nf = findfirst(==(:netflux_hill), syn.families)
    idx_rl = findfirst(==(:recursive_logistic), syn.families)
    vc_first_cert = findfirst(r -> r.certified, stage2.veliz_cuba_sweep)

    metrics = Dict{Symbol, Float64}(
        # Stage 1: Discrete logic, MP & threshold hierarchy, CLD
        :dryland_n_fp_no_intervention =>
            Float64(length(stage1.per_action[:no_intervention].fixed_points)),
        :dryland_n_fp_phased =>
            Float64(length(stage1.per_action[:phased_soil_and_propagule_restoration].fixed_points)),
        :dague_async_reachable => Float64(stage1.dague_benchmark.async_reachable_count),
        :dague_threshold_reachable => Float64(stage1.dague_benchmark.threshold_consistent_count),
        :dague_mp_reachable => Float64(stage1.dague_benchmark.mp_reachable_count),
        :dryland_n_reinforcing_loops => Float64(length(stage1.dryland_reinforcing)),
        :marsh_n_order_constraints => Float64(length(stage1.marsh_constraints)),
        # Stage 2: Multi-realization correspondence & ranked marsh ensembles
        :syntax_max_diff_netflux => idx_nf === nothing ? 0.0 : syn.max_abs_diff[idx_nf],
        :syntax_max_diff_logistic => idx_rl === nothing ? 0.0 : syn.max_abs_diff[idx_rl],
        :veliz_cuba_min_certified_n =>
            vc_first_cert === nothing ? NaN : stage2.veliz_cuba_sweep[vc_first_cert].hill_n,
        :trap_leak_normalized_hill =>
            stage2.trap_space_invariance.normalized_hill_cube.max_face_leak,
        :trap_leak_ordinary_hill =>
            stage2.trap_space_invariance.ordinary_hill_cube.max_face_leak,
        :marsh_glv_zero_absorbing =>
            stage2.marsh_ensembles.glv_zero_boundary_absorbing ? 1.0 : 0.0,
        :marsh_gm_stable_fraction =>
            stage2.marsh_ensembles.generalized_model_ensemble.stable_fraction,
        :fcm_discrete_spectral_radius =>
            stage2.marsh_ensembles.fcm_focal.discrete_spectral_radius,
        :fcm_continuous_spectral_abscissa =>
            stage2.marsh_ensembles.fcm_focal.continuous_spectral_abscissa,
        :fcm_stability_disagrees =>
            stage2.marsh_ensembles.fcm_focal.stability_disagrees ? 1.0 : 0.0,
        # Stage 3: Continuous resilience quartet
        :local_recovery_rate_phased =>
            stage3.local_recovery[(:normalized_hill_cube, :phased_soil_and_propagule_restoration)].recovery_rate,
        :local_reactivity_phased =>
            stage3.local_recovery[(:normalized_hill_cube, :phased_soil_and_propagule_restoration)].reactivity,
        :basin_drought_no_intervention =>
            stage3.basin_drought[:no_intervention].basin_stability,
        :basin_compound_no_intervention =>
            stage3.basin_compound[:no_intervention].basin_stability,
        :basin_compound_seeding_only =>
            stage3.basin_compound[:propagule_seeding_only].basin_stability,
        :basin_compound_phased =>
            stage3.basin_compound[:phased_soil_and_propagule_restoration].basin_stability,
        :cumulative_deficit_no_intervention =>
            stage3.deficits_by_action[:no_intervention].cumulative_loss,
        :cumulative_deficit_seeding_only =>
            stage3.deficits_by_action[:propagule_seeding_only].cumulative_loss,
        :cumulative_deficit_phased =>
            stage3.deficits_by_action[:phased_soil_and_propagule_restoration].cumulative_loss,
        :hysteresis_r_crit_collapse_none => stage3.hysteresis.r_crit_collapse_none,
        :hysteresis_r_crit_recovery_phased => stage3.hysteresis.r_crit_recovery_phased,
        :hysteresis_gap_none => stage3.hysteresis.hysteresis_gap_none,
        # Stage 4: Realization ConceptionSet VOI & ResilienceSideEffectAudit
        :degraded_consensus_n_unanimous =>
            Float64(length(stage4.conception_audit_degraded.unanimous_actions)),
        :triage_post_info_consensus_prob =>
            Float64(stage4.conception_audit_triage.post_info_consensus_prob),
        :triage_evpi_mean => evpi_triage_mean,
        :triage_enbs_soil_pilot_mean => enbs_soil_mean,
        :triage_enbs_propagule_assay_mean => enbs_prop_mean,
        :audit_coerced_resilience_detected => aud.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_baseline_erosion_detected => aud.baseline_erosion_detected ? 1.0 : 0.0,
        :audit_guardrail_breach_detected => aud.guardrail_breach_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => aud.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => aud.shadow_cost_mixed,
        :audit_shadow_cost_pure => aud.shadow_cost_pure,
        :audit_passive_proxy_deficiency => aud.proxy_channels[1].blackwell_deficiency,
        :audit_passive_proxy_is_garbling =>
            aud.proxy_channels[1].is_garbling_of_reference ? 1.0 : 0.0,
        # Stage 5: (V, U, C) Shapley decomposition
        :vuc_shapley_v => vuc.aleatory_share,
        :vuc_shapley_u => vuc.data_reducible_share,
        :vuc_shapley_c => vuc.normative_share,
        :vuc_total_variance => vuc.total_variance,
        # Stage 6: Dual provenance & Box 4 commitments
        :provenance_n_parameters => Float64(stage6.provenance_report.n_parameters),
        :provenance_n_gaps => Float64(stage6.provenance_report.n_gaps),
        :commitments_n_total => Float64(stage6.commitment_summary.n_commitments),
        :commitments_n_consequential => Float64(stage6.commitment_summary.n_consequential),
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi_degraded_mean => Statistics.mean(stage4.conception_audit_degraded.frame_voi.evpi),
        :evpi_triage_mean => evpi_triage_mean,
        :evpi_triage_hill => Float64(fvoi.evpi[2]),
        :enbs_soil_timescale_pilot_mean => enbs_soil_mean,
        :enbs_soil_timescale_pilot_hill => Float64(fvoi.enbs[2, 1]),
        :enbs_propagule_assay_mean => enbs_prop_mean,
        :enbs_propagule_assay_hill => Float64(fvoi.enbs[2, 2]),
        :passive_ndvi_proxy_deficiency => aud.proxy_channels[1].blackwell_deficiency,
        :soil_pilot_resilience_evsi => aud.proxy_channels[2].evsi_resilience,
    )

    stages = (;
        scenario = scen,
        discrete_logic_and_mp = stage1,
        multi_realization_odes = stage2,
        continuous_resilience_quartet = stage3,
        realization_robust_voi = stage4,
        resilience_audit = aud,
        vuc_attribution = stage5,
        provenance_and_commitments = stage6,
        commitment_ledger = stage6.commitment_ledger,
        certificates = certificates,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end
