# Case Study 15: Observable Outcomes vs. Latent Resilience Side-Effects in Accelerated Adaptation
#
# Synthesises a core practical limitation of accelerated-adaptation programmes:
# ecological resilience is latent and plural ("of what, to what?") rather than a directly
# observable field outcome. Managers optimise measurable indicators (yield, survival,
# standing stock, canopy cover), yet interventions that maximise observable utility can
# induce negative side-effects on latent basin depth, transient reactivity, and genetic
# evolutionary-rescue capacity ("coerced resilience"). Rather than inventing arbitrary
# scalar utility weights for unobservable resilience, this case study couples mechanistic
# dynamical models (`DynamicalResilience`, `ResilienceCore`, `EffectivePopulationSize`)
# with probabilistic safe-minimum-standard guardrails (`constrained_policy_model`),
# proxy Blackwell deficiency (`deficiency`, `is_garbling`, `evsi`), continuous Scenario
# Discovery (`SampleBelief`, `prim_boxes`), and `value_of_waiting` for active stress testing.

"""
    resilience_side_effects_spec() -> CaseStudySpec

Return the complete literature-backed [`CaseStudySpec`](@ref) for Case Study 15:
observable management outcomes versus latent, multi-definition resilience side-effects,
coerced resilience, probabilistic safe-minimum-standard guardrails, and proxy monitoring
deficiency across accelerated-adaptation interventions.

All 14 parameters (2 `:empirical`, 4 `:meta_analysis`, 2 `:proxy_taxon`, 2
`:expert_elicitation`, and 4 `:knowledge_gap`) and 5 explicit [`KnowledgeGap`](@ref)
entries trace to verified primary sources in `vignettes/references.bib`.
"""
function resilience_side_effects_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :ews_empirical_detection_rate,
            "Empirical consistency of passive early-warning indicators before nonlinear change",
            0.42, 0.2, 0.65, "dimensionless",
            :empirical,
            ["Burthe2016", "BoettigerHastings2012", "Dakos2012"],
            "Long-term ecological time series across 125 UK/freshwater/marine datasets (Burthe2016)",
            "Passive rolling variance and lag-1 autocorrelation show inconsistent pre-transition detection under realistic observation noise and short monitoring windows."
        ),
        LiteratureParameter(
            :coerced_barrier_erosion_factor,
            "Fractional reduction in latent potential barrier under intensive input/trait coercion",
            0.48, 0.2, 0.78, "dimensionless",
            :knowledge_gap,
            ["Rist2014", "HollingMeffe1996", "Scheffer2001"],
            "Unmeasured cross-intervention field parameter (conceptually grounded in Rist2014 coerced resilience)",
            "Quantifies how much an intervention that raises nominal standing equilibrium narrows the Freidlin-Wentzell basin of attraction to novel shocks."
        ),
        LiteratureParameter(
            :asymptotic_return_boost,
            "Nominal increase in asymptotic local return rate under tight trait/input control",
            0.35, 0.1, 0.65, "yr^-1",
            :meta_analysis,
            ["Arnoldi2016", "Donohue2016", "Carpenter2001"],
            "Mathematical and empirical synthesis of multidimensional ecological stability",
            "Tightening local feedback around a target state speeds asymptotic recovery from tiny perturbations while potentially altering transient amplification."
        ),
        LiteratureParameter(
            :nonnormal_coupling_asymmetry,
            "Asymmetric off-diagonal feedback strength driving positive transient reactivity",
            1.85, 0.6, 3.2, "yr^-1",
            :knowledge_gap,
            ["NeubertCaswell1997", "Arnoldi2016"],
            "Unmeasured asymmetric trophic/stressor coupling under novel accelerated-adaptation deployments",
            "Large non-normal off-diagonal coupling produces positive reactivity (nu_0 > 0) and transient amplification even when asymptotic resilience -Re(lambda_1) increases."
        ),
        LiteratureParameter(
            :ryman_laikre_captive_fraction,
            "Captive/engineered broodstock contribution fraction (x) in supplementation",
            0.45, 0.1, 0.75, "dimensionless",
            :empirical,
            ["RymanLaikre1991"],
            "Supportive breeding and hatchery-wild supplementation systems (RymanLaikre1991)",
            "High contribution from a narrow donor cohort raises short-term observable census recruitment while depressing total effective population size N_e."
        ),
        LiteratureParameter(
            :donor_ne_ratio,
            "Effective-to-census ratio of narrow engineered/selected donor cohort (N_ec / N_ew)",
            0.08, 0.02, 0.35, "dimensionless",
            :proxy_taxon,
            ["RymanLaikre1991", "BurgerLynch1995"],
            "Proxy domain: salmonid and forest-tree supportive breeding programmes",
            "Small founder or clonal donor pools induce acute Ryman-Laikre dilution and narrow standing additive genetic variance V_A."
        ),
        LiteratureParameter(
            :environmental_warming_speed,
            "Background environmental shift speed in phenotypic standard deviations per generation",
            0.11, 0.05, 0.25, "SD gen^-1",
            :meta_analysis,
            ["BurgerLynch1995"],
            "Quantitative-genetic evolutionary rescue synthesis under directional change",
            "Sets the critical evolutionary-rescue threshold v_c below which genetic-variance erosion triggers delayed collapse."
        ),
        LiteratureParameter(
            :latent_shock_amplitude,
            "Process-noise and novel-shock standard deviation sigma testing basin escape",
            0.085, 0.035, 0.16, "state-units yr^-1/2",
            :knowledge_gap,
            ["Scheffer2001", "Scheffer2015", "Carpenter2001"],
            "Unmeasured tail amplitude of compound novel climate/pathogen disturbances",
            "Governs Kramers escape rate and whether shallow coerced basins survive multi-decadal extreme events."
        ),
        LiteratureParameter(
            :safe_minimum_standard_prob,
            "Chance-constraint confidence level (1 - alpha) on latent resilience guardrails",
            0.8, 0.5, 0.95, "dimensionless",
            :expert_elicitation,
            ["Bishop1978", "RockafellarUryasev2000"],
            "Safe Minimum Standard conservation decision rule (Bishop1978)",
            "Avoids forcing latent resilience into scalar utility by bounding the probability of breaching ecological safety thresholds."
        ),
        LiteratureParameter(
            :ews_observation_noise_sd,
            "Field observation noise standard deviation masking critical slowing down",
            0.045, 0.01, 0.12, "state-units",
            :proxy_taxon,
            ["BoettigerHastings2012", "Burthe2016", "Scheffer2015"],
            "Proxy domain: ecological monitoring series with sampling and measurement error",
            "Observation noise attenuates lag-1 autocorrelation and inflates false-reassurance rates in passive EWS monitoring."
        ),
        LiteratureParameter(
            :stress_test_accuracy,
            "Diagnostic accuracy of contained mesocosm pulse-stress + genomic N_e assay",
            0.88, 0.72, 0.96, "dimensionless",
            :meta_analysis,
            ["Runge2011", "Canessa2015", "Scheffer2015"],
            "Structured adaptive-management and perturbation-experiment literature",
            "Active experimental perturbation directly probes return rate, reactivity, and genomic N_e rather than waiting for passive tipping."
        ),
        LiteratureParameter(
            :stress_test_delay_penalty,
            "Observable outcome discount from delaying full deployment to run active stress tests",
            2.2, 0.5, 10.0, "utility-points",
            :expert_elicitation,
            ["Runge2011", "Canessa2015"],
            "Programme-level Value of Waiting and adaptive staging trade-off",
            "Foregone short-term measurable benefit during a contained pre-deployment resilience trial."
        ),
        LiteratureParameter(
            :latent_model_misspecification_radius,
            "Info-gap uncertainty horizon around the mechanistic latent-resilience model",
            0.25, 0.05, 0.5, "dimensionless",
            :meta_analysis,
            ["BenHaim2006", "Regan2005"],
            "Info-gap conservation decision robustness synthesis",
            "Accounts for structural uncertainty in the mechanistic model used to infer unobservable resilience."
        ),
        LiteratureParameter(
            :proxy_gaming_attenuation,
            "Attenuation of passive proxy informativeness under Goodhart target pressure",
            0.55, 0.15, 0.9, "dimensionless",
            :knowledge_gap,
            ["HollingMeffe1996", "Rist2014", "Donohue2016"],
            "Unmeasured institutional feedback between measurable KPIs and hidden stability loss",
            "Measures how strongly optimising a measurable KPI decouples that metric from underlying latent basin depth."
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :coerced_basin_erosion,
            :coerced_barrier_erosion_factor,
            "Direct field estimates of how yield- or trait-enhancing interventions alter latent potential-barrier depth under novel shocks do not exist for accelerated adaptation deployments.",
            "Interventions maximising measurable standing stock can silently thin the basin of attraction, causing abrupt collapse under compound extremes.",
            "Modelled via DynamicalResilience.potential_1d / noise_tipping_probability across 8 latent states and continuous SampleBelief + prim_boxes Scenario Discovery.",
            "Replicated mesocosm pulse-perturbation experiments measuring recovery boundaries across management intensities.",
            :high
        ),
        KnowledgeGap(
            :nonnormal_reactivity_coupling,
            :nonnormal_coupling_asymmetry,
            "Off-diagonal asymmetric community feedbacks induced by novel trait or microbiome interventions are rarely parameterised before field release.",
            "Can flip an apparently faster-recovering system (higher asymptotic resilience) into severe short-term amplification (positive reactivity nu_0 > 0) and secondary pest/stressor outbreaks.",
            "Contrasted explicitly via ResilienceCore.ContinuousJacobian (AsymptoticResilience vs TransientReactivity and amplification_envelope) and separate chance-constrained guardrails.",
            "Multi-species microcosm perturbation-response matrices estimating both eigenvalues and initial perturbation growth rates.",
            :high
        ),
        KnowledgeGap(
            :compound_shock_tail,
            :latent_shock_amplitude,
            "Tail frequencies and magnitudes of compound novel climate-pathogen shocks over 20-50 year horizons are deeply uncertain.",
            "Determines whether a narrowed basin escapes via Kramers noise-tipping before adaptive management can respond.",
            "Evaluated across safe vs fragile shock regimes, CVaR tail resilience, CredalSet GammaMaximin, and Ben-Haim info_gap_robustness.",
            "Long-term paleoclimate/extreme-event ensemble attribution coupled to disturbance-response monitoring.",
            :high
        ),
        KnowledgeGap(
            :proxy_goodhart_decoupling,
            :proxy_gaming_attenuation,
            "How rapidly observable KPIs and passive early-warning signals decouple from latent resilience under management coercion is unmeasured empirically.",
            "Produces high Blackwell deficiency and false reassurance, causing managers to scale fragile interventions while believing resilience is intact.",
            "Quantified via DecisionAnalysis.deficiency, is_garbling, deficiency_value_bound, resilience EVSI, and value_of_waiting across four proxy channels.",
            "Paired BACI monitoring comparing passive KPI/EWS streams against destructive or experimental pulse-stress audits.",
            :high
        ),
        KnowledgeGap(
            :plural_resilience_incommensurability,
            :structural,
            "No universal scalar utility exchange rate exists between observable short-term services and multiple incommensurable latent resilience axes.",
            "Forcing unobservable resilience into a single utility score hides normatively contested trade-offs and reverses choices across weightings.",
            "Avoided via DecisionAnalysis.constrained_policy_model probabilistic guardrails, shadow_cost_curve sweeps, and observable-vs-latent ParetoFront analysis.",
            "Structured multi-stakeholder safe-minimum-standard charter elicitation coupled with mechanistic guardrail audits.",
            :medium
        ),
    ]

    return CaseStudySpec(
        :resilience_side_effects,
        "15_resilience_side_effects",
        "Observable Outcomes vs. Latent Resilience Side-Effects in Accelerated Adaptation",
        "Cross-scale ecological production, community, and evolutionary-rescue systems under coerced vs. guardrailed adaptation",
        "Cross-ecosystem UK and temperate accelerated-adaptation synthesis",
        [
            "ARIA Accelerated Adaptation (Cross-Programme: TA1 Systems x TA3 MERGE x TA4 Verification x TA5 Safe Minimum Standards)",
        ],
        [
            :EcologicalInterfaces,
            :ResilienceCore,
            :DynamicalResilience,
            :CommunityMatrices,
            :EffectivePopulationSize,
            :PopulationViability,
            :DecisionAnalysis,
            :HiGHS,
        ],
        [:CategoricalEcology],
        params,
        gaps,
        [
            "HollingMeffe1996",
            "Carpenter2001",
            "NeubertCaswell1997",
            "Scheffer2001",
            "Rist2014",
            "Scheffer2015",
            "Arnoldi2016",
            "Donohue2016",
            "BoettigerHastings2012",
            "Burthe2016",
            "Dakos2012",
            "RymanLaikre1991",
            "BurgerLynch1995",
            "Bishop1978",
            "RockafellarUryasev2000",
            "BenHaim2006",
            "Regan2005",
            "Runge2011",
            "Canessa2015",
        ],
        "Demonstrates why ecological resilience cannot be treated as a directly observable utility term: contrasts naive optimisation of measurable outcomes against latent side-effects across Freidlin-Wentzell basin depth, non-normal transient reactivity, and Ryman-Laikre evolutionary rescue, using chance-constrained safe-minimum-standard guardrails, shadow-cost curves, Blackwell proxy deficiency, PRIM Scenario Discovery, and Value of Waiting."
    )
end

"""
    resilience_side_effects_scenario(; kwargs...) -> NamedTuple

Construct the baseline parameter scenario for Case Study 15 from
[`resilience_side_effects_spec`](@ref), allowing keyword overrides for sensitivity runs.
"""
function resilience_side_effects_scenario(;
        ews_empirical_detection_rate::Union{Nothing, Real} = nothing,
        coerced_barrier_erosion_factor::Union{Nothing, Real} = nothing,
        asymptotic_return_boost::Union{Nothing, Real} = nothing,
        nonnormal_coupling_asymmetry::Union{Nothing, Real} = nothing,
        ryman_laikre_captive_fraction::Union{Nothing, Real} = nothing,
        donor_ne_ratio::Union{Nothing, Real} = nothing,
        environmental_warming_speed::Union{Nothing, Real} = nothing,
        latent_shock_amplitude::Union{Nothing, Real} = nothing,
        safe_minimum_standard_prob::Union{Nothing, Real} = nothing,
        ews_observation_noise_sd::Union{Nothing, Real} = nothing,
        stress_test_accuracy::Union{Nothing, Real} = nothing,
        stress_test_delay_penalty::Union{Nothing, Real} = nothing,
        latent_model_misspecification_radius::Union{Nothing, Real} = nothing,
        proxy_gaming_attenuation::Union{Nothing, Real} = nothing
    )
    spec = resilience_side_effects_spec()
    val(sym, ov) = ov === nothing ? parameter_value(spec, sym) : Float64(ov)
    return (
        ews_detection_rate = val(:ews_empirical_detection_rate, ews_empirical_detection_rate),
        coerced_erosion = val(:coerced_barrier_erosion_factor, coerced_barrier_erosion_factor),
        asymptotic_boost = val(:asymptotic_return_boost, asymptotic_return_boost),
        nonnormal_asymmetry = val(:nonnormal_coupling_asymmetry, nonnormal_coupling_asymmetry),
        captive_fraction = val(:ryman_laikre_captive_fraction, ryman_laikre_captive_fraction),
        donor_ne_ratio = val(:donor_ne_ratio, donor_ne_ratio),
        warming_speed = val(:environmental_warming_speed, environmental_warming_speed),
        shock_sigma = val(:latent_shock_amplitude, latent_shock_amplitude),
        sms_min_prob = val(:safe_minimum_standard_prob, safe_minimum_standard_prob),
        ews_obs_noise = val(:ews_observation_noise_sd, ews_observation_noise_sd),
        stress_accuracy = val(:stress_test_accuracy, stress_test_accuracy),
        delay_penalty = val(:stress_test_delay_penalty, stress_test_delay_penalty),
        infogap_radius = val(
            :latent_model_misspecification_radius,
            latent_model_misspecification_radius
        ),
        proxy_attenuation = val(:proxy_gaming_attenuation, proxy_gaming_attenuation),
    )
end

# Canonical bistable managed resource model (May / Scheffer-type fold bifurcation):
#   dx/dt = r_eff * x * (1 - x / K_eff) - h_eff * x^2 / (x^2 + s_half^2)
# Intensive coercion raises carrying capacity K_eff (higher observable standing stock x*!)
# while simultaneously increasing nonlinear extraction/fragility pressure h_eff and
# shifting s_half, shrinking the Freidlin-Wentzell escape barrier toward collapse!
@inline function _case15_bistable_rhs(
        x::Real, r_eff::Float64, K_eff::Float64, h_eff::Float64, s_half::Float64
    )
    x_pos = max(x, zero(x))
    return r_eff * x_pos * (1.0 - x_pos / K_eff) -
        h_eff * (x_pos^2) / (x_pos^2 + s_half^2)
end

function _case15_strategy_potential(
        r_eff::Float64, K_eff::Float64, h_eff::Float64, s_half::Float64, sigma::Float64
    )
    rhs = (u, p, t) -> [_case15_bistable_rhs(u[1], p[1], p[2], p[3], p[4])]
    pot = DynamicalResilience.potential_1d(
        rhs, [0.85 * K_eff], (0.0, 50.0),
        (r_eff, K_eff, h_eff, s_half), (0.0, 1.35 * K_eff);
        n = 420, sigma = sigma
    )
    # High equilibrium and its escape barrier to the left (collapse toward x ≈ 0)
    left_bars = filter(b -> b.direction === :left && b.attractor > 0.35 * K_eff, pot.barriers)
    if isempty(left_bars)
        x_star = isempty(pot.attractors) ? 0.0 : maximum(pot.attractors)
        barrier = 0.0
        kramers = 0.0
    else
        # Choose the highest-state attractor's left escape barrier
        best = left_bars[argmax([b.attractor for b in left_bars])]
        x_star = best.attractor
        barrier = best.barrier
        kramers = best.kramers_time
    end
    # Approximate finite-horizon (T = 25 yr) escape survival probability from Kramers rate
    p_survive = kramers > 1.0e-9 ? exp(-25.0 / kramers) : 0.0
    return (; pot, x_star, barrier, kramers, p_survive)
end

function _case15_community_stability(
        diag_damping::Float64, asym_coupling::Float64, sym_buffer::Float64
    )
    # 3-compartment (Resource, Focal Target, Secondary Stressor) Jacobian.
    # Increasing `diag_damping` improves asymptotic resilience (-Re lambda_1),
    # while increasing asymmetric off-diagonal `asym_coupling` inflates positive
    # transient reactivity nu_0 > 0 and max_amplification!
    J = Float64[
        -diag_damping asym_coupling 0.35;
        -0.25 (-diag_damping - 0.1) (0.75 * asym_coupling);
        0.1 -0.2 (-diag_damping - sym_buffer)
    ]
    cj = ResilienceCore.ContinuousJacobian(J, [1.0, 1.0, 1.0])
    asymp = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.AsymptoticResilience(), cj
    )
    react = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.TransientReactivity(), cj
    )
    t_grid = collect(0.0:0.15:6.0)
    env = Float64[ResilienceCore.amplification_envelope(cj, t) for t in t_grid]
    max_amp = maximum(env)
    return (;
        cj,
        asymptotic_resilience = asymp.value,
        reactivity = react.value,
        max_amplification = max_amp,
        t_grid,
        envelope = env,
    )
end

"""
    run_resilience_side_effects(; seed=2026, scenario=resilience_side_effects_scenario(),
                                n_mc_draws=600) -> CaseStudyResult

Execute Case Study 15 across four coupled stages:

1. **Plural Latent Resilience Mechanics (`dynamics`):** Evaluates 5 management strategies
   (`:no_intervention`, `:yield_intensification`, `:narrow_trait_engineering`,
   `:guardrailed_adaptation`, `:portfolio_adaptive_probing`) across three orthogonal
   mechanistic models:
   - Bistable fold-bifurcation potential landscapes (`DynamicalResilience.potential_1d`,
     Freidlin–Wentzell escape barrier, Kramers escape time),
   - Non-normal 3-compartment community Jacobians (`ResilienceCore.ContinuousJacobian`,
     `AsymptoticResilience` vs. `TransientReactivity` & `amplification_envelope`), and
   - Supportive-breeding genetic dilution & moving-optimum evolutionary rescue
     (`EffectivePopulationSize.RymanLaikreEffectiveSize`, `EcoEvoMovingOptimumModel`,
     `CriticalSpeedResilience`, `EvolutionaryRescueResilience`).
2. **Imperfect Observability & Proxy Deficiency (`observability`):** Simulates passive
   early-warning signals (`DynamicalResilience.early_warning`) on safe versus coerced
   basins and audits four monitoring `Experiment` channels via `evsi`, `enbs`,
   `deficiency`, `deficiency_value_bound`, `is_garbling`, and `voi_profile`.
3. **Chance-Constrained Guardrails & Deep Uncertainty (`guardrails`):** Runs
   [`audit_resilience_side_effects`](@ref), traces [`shadow_cost_curve`](@ref) over
   confidence levels `1 - α ∈ [0.50, 0.95]`, evaluates `CredalSet` / `GammaMaximin` /
   `EAdmissible` / `info_gap_robustness`, and quantifies `DecisionAnalysis.value_of_waiting`
   for active pre-deployment pulse-stress probing.
4. **Continuous Scenario Discovery (`scenario_discovery`):** Draws `n_mc_draws` parameter
   combinations in a `DecisionAnalysis.SampleBelief` and uses `DecisionAnalysis.prim_boxes`
   to identify the unmeasured parameter regime where observable-outcome optimisation
   induces a coerced-resilience collapse.
"""
function run_resilience_side_effects(;
        seed::Integer = 2026,
        scenario = resilience_side_effects_scenario(),
        n_mc_draws::Integer = 600
    )::CaseStudyResult
    spec = resilience_side_effects_spec()
    rng = Random.Xoshiro(Int(seed))
    sc = scenario

    actions = Symbol[
        :no_intervention,
        :yield_intensification,
        :narrow_trait_engineering,
        :guardrailed_adaptation,
        :portfolio_adaptive_probing,
    ]

    # =========================================================================
    # Stage 1: Plural Latent Resilience Mechanics Across 5 Strategies
    # =========================================================================
    # Pillar 1A: Bistable fold-bifurcation potential landscape (DynamicalResilience)
    # Yield intensification & narrow trait engineering raise K_eff (higher observable
    # standing stock x*!) while simultaneously pushing nonlinear stress coupling h_eff
    # close to the fold bifurcation (shrinking the Freidlin-Wentzell escape barrier!).
    erosion = sc.coerced_erosion
    pot_specs = Dict{Symbol, NTuple{4, Float64}}(
        :no_intervention => (1.0, 1.0, 0.215, 0.11),
        :yield_intensification => (0.88, 1.48, 0.235 + 0.18 * erosion, 0.16),
        :narrow_trait_engineering => (0.85, 1.56, 0.235 + 0.2 * erosion, 0.17),
        :guardrailed_adaptation => (1.12, 1.15, 0.228, 0.11),
        :portfolio_adaptive_probing => (1.1, 1.12, 0.222, 0.11)
    )
    pot_by_action = Dict(
        a => _case15_strategy_potential(
            pot_specs[a][1], pot_specs[a][2], pot_specs[a][3], pot_specs[a][4],
            sc.shock_sigma
        ) for a in actions
    )

    # Pillar 1B: Asymptotic engineering resilience vs. transient reactivity (ResilienceCore)
    # Tight control (:narrow_trait_engineering & :yield_intensification) boosts local
    # asymptotic return rate (-Re lambda_1), yet asymmetric coupling inflates reactivity > 0!
    asym = sc.nonnormal_asymmetry
    boost = sc.asymptotic_boost
    comm_specs = Dict{Symbol, NTuple{3, Float64}}(
        :no_intervention => (0.55, 0.65, 0.15),
        :yield_intensification => (0.55 + 0.7 * boost, 1.05 * asym, 0.05),
        :narrow_trait_engineering => (0.55 + boost, 1.18 * asym, 0.04),
        :guardrailed_adaptation => (0.55 + 0.55 * boost, 0.55, 0.28),
        :portfolio_adaptive_probing => (0.55 + 0.45 * boost, 0.45, 0.32)
    )
    comm_by_action = Dict(
        a => _case15_community_stability(
            comm_specs[a][1], comm_specs[a][2], comm_specs[a][3]
        ) for a in actions
    )

    # Pillar 1C: Demographic census vs. Ryman-Laikre evolutionary rescue (EffectivePopulationSize)
    wild_ne = 250.0
    captive_ne_narrow = max(6.0, wild_ne * sc.donor_ne_ratio)
    captive_ne_diverse = max(90.0, wild_ne * 0.65)
    rl_narrow = EffectivePopulationSize.RymanLaikreEffectiveSize(;
        stocking_fraction = sc.captive_fraction,
        ne_captive = captive_ne_narrow,
        ne_wild = wild_ne
    )
    rl_diverse = EffectivePopulationSize.RymanLaikreEffectiveSize(;
        stocking_fraction = 0.25,
        ne_captive = captive_ne_diverse,
        ne_wild = wild_ne
    )
    ne_narrow_val = Float64(EcologicalInterfaces.effective_size(rl_narrow, 800.0).value)
    ne_diverse_val = Float64(EcologicalInterfaces.effective_size(rl_diverse, 800.0).value)

    function _make_ecoevo(va0::Float64, ne_rho::Float64, r_max::Float64)
        return EffectivePopulationSize.EcoEvoMovingOptimumModel(;
            r_max = r_max,
            omega2 = 4.0,
            V_E = max(0.05, 1.0 - va0),
            V_M = 0.002,
            carrying_capacity = 1000.0,
            optimum_speed = sc.warming_speed,
            N0 = 800.0,
            V_A0 = va0,
            ne_definition = EffectivePopulationSize.ProportionalEffectiveSize(ne_rho),
            selection_variance_fn = EffectivePopulationSize.BulmerSelectionVariance(;
                strength = 0.45
            ),
            lethal_equivalents = 3.14,
            env_sd = 0.07,
            tspan = (0.0, 12.0)
        )
    end

    ee_base = _make_ecoevo(0.28, 0.3, 0.42)
    ee_narrow = _make_ecoevo(0.09, clamp(ne_narrow_val / 800.0, 0.02, 0.4), 0.48)
    ee_guard = _make_ecoevo(0.36, clamp(ne_diverse_val / 800.0, 0.1, 0.5), 0.48)
    ee_port = _make_ecoevo(0.4, 0.35, 0.48)

    cs_base = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.CriticalSpeedResilience(), ee_base
    ).value
    cs_narrow = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.CriticalSpeedResilience(), ee_narrow
    ).value
    cs_guard = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.CriticalSpeedResilience(), ee_guard
    ).value
    cs_port = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.CriticalSpeedResilience(), ee_port
    ).value

    rescue_base = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.EvolutionaryRescueResilience(;
            horizon = 12.0, threshold = 30.0
        ),
        ee_base;
        n_reps = 40,
        rng = Random.Xoshiro(rand(rng, UInt64))
    ).value
    rescue_narrow = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.EvolutionaryRescueResilience(;
            horizon = 12.0, threshold = 30.0
        ),
        ee_narrow;
        n_reps = 40,
        rng = Random.Xoshiro(rand(rng, UInt64))
    ).value
    rescue_guard = EcologicalInterfaces.evaluate_resilience(
        EcologicalInterfaces.EvolutionaryRescueResilience(;
            horizon = 12.0, threshold = 30.0
        ),
        ee_guard;
        n_reps = 40,
        rng = Random.Xoshiro(rand(rng, UInt64))
    ).value

    evo_margin_by_action = Dict{Symbol, Float64}(
        :no_intervention => cs_base - sc.warming_speed,
        :yield_intensification => (0.85 * cs_base) - sc.warming_speed,
        :narrow_trait_engineering => cs_narrow - sc.warming_speed,
        :guardrailed_adaptation => cs_guard - sc.warming_speed,
        :portfolio_adaptive_probing => cs_port - sc.warming_speed
    )

    dynamics_stage = (;
        pot_by_action,
        comm_by_action,
        ne_wild = wild_ne,
        ne_narrow_ryman_laikre = ne_narrow_val,
        ne_diverse_guardrailed = ne_diverse_val,
        critical_speed_base = cs_base,
        critical_speed_narrow = cs_narrow,
        critical_speed_guardrailed = cs_guard,
        critical_speed_portfolio = cs_port,
        rescue_prob_base = rescue_base,
        rescue_prob_narrow = rescue_narrow,
        rescue_prob_guardrailed = rescue_guard,
        evo_margin_by_action,
    )

    # =========================================================================
    # Stage 2: Imperfect Observability — Passive EWS vs. Active Stress Testing
    # =========================================================================
    # Simulate noisy Euler-Maruyama trajectories under gradual stressor ramp for
    # coerced (:narrow_trait_engineering) vs. guardrailed (:guardrailed_adaptation)
    n_t = 160
    dt = 0.25
    t_ews = collect(1:n_t)
    function _sim_ramp(p_tup::NTuple{4, Float64}, obs_sd::Float64, local_rng)
        r_e, K_e, h_e, s_h = p_tup
        x_true = Vector{Float64}(undef, n_t)
        x_obs = Vector{Float64}(undef, n_t)
        x_true[1] = 0.88 * K_e
        x_obs[1] = x_true[1] + obs_sd * randn(local_rng)
        for k in 2:n_t
            ramp = 0.45 + 0.56 * ((k - 1) / (n_t - 1))
            drift = _case15_bistable_rhs(x_true[k - 1], r_e, K_e, h_e * ramp, s_h)
            x_true[k] = clamp(
                x_true[k - 1] + dt * drift + 0.015 * sqrt(dt) * randn(local_rng),
                0.02, 1.45 * K_e
            )
            x_obs[k] = max(0.01, x_true[k] + obs_sd * randn(local_rng))
        end
        return x_true, x_obs
    end

    x_coerced_true, x_coerced_obs = _sim_ramp(
        pot_specs[:narrow_trait_engineering], sc.ews_obs_noise, rng
    )
    x_guard_true, x_guard_obs = _sim_ramp(
        pot_specs[:guardrailed_adaptation], sc.ews_obs_noise, rng
    )
    ews_coerced_clean = DynamicalResilience.early_warning(
        x_coerced_true; t = t_ews, window = 0.4, detrend = :gaussian, bandwidth = 0.12
    )
    ews_coerced_noisy = DynamicalResilience.early_warning(
        x_coerced_obs; t = t_ews, window = 0.4, detrend = :gaussian, bandwidth = 0.12
    )
    ews_guard_noisy = DynamicalResilience.early_warning(
        x_guard_obs; t = t_ews, window = 0.4, detrend = :gaussian, bandwidth = 0.12
    )

    # 8 latent dynamical states:
    # (basin_erosion in {:mild_erosion, :severe_erosion})
    # x (reactivity_regime in {:damped_coupling, :reactive_amplification})
    # x (genetic_regime in {:broad_va, :narrow_va})
    state_specs = [
        (:mild_damped_broad, false, false, false),
        (:mild_damped_narrow, false, false, true),
        (:mild_reactive_broad, false, true, false),
        (:mild_reactive_narrow, false, true, true),
        (:severe_damped_broad, true, false, false),
        (:severe_damped_narrow, true, false, true),
        (:severe_reactive_broad, true, true, false),
        (:severe_reactive_narrow, true, true, true),
    ]
    states = Symbol[s[1] for s in state_specs]

    # Baseline belief over the 8 latent resilience states
    p_sev = clamp(0.25 + 0.65 * sc.coerced_erosion, 0.2, 0.85)
    p_react = clamp(0.2 + 0.25 * sc.nonnormal_asymmetry, 0.2, 0.8)
    p_narr = clamp(0.25 + 0.55 * sc.captive_fraction, 0.2, 0.8)
    prior_probs = Float64[
        (sev ? p_sev : 1.0 - p_sev) *
            (re ? p_react : 1.0 - p_react) *
            (na ? p_narr : 1.0 - p_narr)
            for (_, sev, re, na) in state_specs
    ]
    prior_probs ./= sum(prior_probs)
    belief = DecisionAnalysis.FiniteBelief(states, prior_probs)

    # Observable outcome PayoffTable Q_obs (measurable 5-yr yield / survival net of cost):
    # Under calm measurable KPIs, :narrow_trait_engineering and :yield_intensification look best!
    Q_obs = Matrix{Float64}(undef, length(actions), length(states))
    Q_basin = Matrix{Float64}(undef, length(actions), length(states))
    Q_react_margin = Matrix{Float64}(undef, length(actions), length(states))
    Q_evo = Matrix{Float64}(undef, length(actions), length(states))

    bar_base = pot_by_action[:no_intervention].barrier
    bar_int = pot_by_action[:yield_intensification].barrier
    bar_eng = pot_by_action[:narrow_trait_engineering].barrier
    bar_grd = pot_by_action[:guardrailed_adaptation].barrier
    bar_prt = pot_by_action[:portfolio_adaptive_probing].barrier

    r_base = comm_by_action[:no_intervention].reactivity
    r_int = comm_by_action[:yield_intensification].reactivity
    r_eng = comm_by_action[:narrow_trait_engineering].reactivity
    r_grd = comm_by_action[:guardrailed_adaptation].reactivity
    r_prt = comm_by_action[:portfolio_adaptive_probing].reactivity

    for (j, (_, sev, re, na)) in enumerate(state_specs)
        sev_m = sev ? 0.55 : 1.05
        re_shift = re ? 0.45 : -0.15
        va_shift = na ? -0.035 : 0.025

        # 1. No intervention: low observable yield, moderate baseline resilience
        Q_obs[1, j] = 52.0 - (sev ? 4.0 : 0.0)
        Q_basin[1, j] = bar_base * (sev ? 0.85 : 1.05)
        Q_react_margin[1, j] = -r_base - 0.12 * re_shift
        Q_evo[1, j] = evo_margin_by_action[:no_intervention] + va_shift

        # 2. Yield intensification: strong observable yield, erodes basin & reactivity
        Q_obs[2, j] = 86.0 - (sev ? 6.0 : 0.0) - (re ? 3.0 : 0.0)
        Q_basin[2, j] = bar_int * sev_m
        Q_react_margin[2, j] = -r_int - re_shift
        Q_evo[2, j] = evo_margin_by_action[:yield_intensification] + va_shift - 0.015

        # 3. Narrow trait engineering: HIGHEST measurable short-term outcome (naive winner!),
        #    strong if all 3 latent risks are benign, severe coerced-resilience side-effects
        #    on basin, reactivity, AND evolutionary rescue under adverse regimes!
        Q_obs[3, j] = 94.0 - (sev ? 4.0 : 0.0) - (na ? 3.0 : 0.0)
        Q_basin[3, j] = bar_eng * sev_m
        Q_react_margin[3, j] = -r_eng - 1.15 * re_shift
        Q_evo[3, j] = evo_margin_by_action[:narrow_trait_engineering] + 1.1 * va_shift

        # 4. Guardrailed adaptation: slightly lower measurable short-term yield (shadow cost!),
        #    preserves deep basin, negative reactivity, and positive genetic rescue margin
        Q_obs[4, j] = 79.0 - (sev ? 2.0 : 0.0) - (na ? 1.5 : 0.0)
        Q_basin[4, j] = bar_grd * (sev ? 0.94 : 1.08)
        Q_react_margin[4, j] = -r_grd - 0.15 * re_shift
        Q_evo[4, j] = evo_margin_by_action[:guardrailed_adaptation] + 0.55 * va_shift

        # 5. Portfolio adaptive probing: highest resilience margins at largest upfront cost
        Q_obs[5, j] = 73.5 - (sev ? 1.0 : 0.0)
        Q_basin[5, j] = bar_prt * (sev ? 0.98 : 1.1)
        Q_react_margin[5, j] = -r_prt - 0.1 * re_shift
        Q_evo[5, j] = evo_margin_by_action[:portfolio_adaptive_probing] + 0.4 * va_shift
    end

    pt_obs = DecisionAnalysis.PayoffTable(actions, states, Q_obs)
    pt_basin = DecisionAnalysis.PayoffTable(actions, states, Q_basin)
    pt_react = DecisionAnalysis.PayoffTable(actions, states, Q_react_margin)
    pt_evo = DecisionAnalysis.PayoffTable(actions, states, Q_evo)

    # Four competing monitoring channels on the 8 latent resilience states:
    # (1) Reference high-information mesocosm pulse-stress + genomic N_e assay (8 signals)
    acc = sc.stress_accuracy
    off = (1.0 - acc) / 7.0
    L_stress = [i == j ? acc : off for i in 1:8, j in 1:8]
    exp_stress = DecisionAnalysis.Experiment(
        L_stress;
        signals = Symbol[Symbol("sig_", s) for s in states],
        states = states,
        cost = 0.008
    )

    # (2) Passive EWS monitoring (2 signals: detects basin erosion imperfectly at empirical
    #     Burthe2016 / BoettigerHastings2012 rate, blind to genetic N_e dilution)
    # Constructed as an explicit garbling of exp_stress so Blackwell preorder holds exactly!
    p_ews_hi = clamp(0.5 + 0.42 * sc.ews_detection_rate, 0.55, 0.85)
    p_ews_lo = 1.0 - p_ews_hi
    G_ews = Matrix{Float64}(undef, 2, 8)
    for j in 1:8
        sev = state_specs[j][2]
        re = state_specs[j][3]
        p_alarm = sev ? (re ? p_ews_hi : 0.88 * p_ews_hi + 0.06) : p_ews_lo
        G_ews[1, j] = p_alarm
        G_ews[2, j] = 1.0 - p_alarm
    end
    exp_ews = DecisionAnalysis.garble(
        exp_stress, G_ews;
        signals = [:ews_warning, :ews_quiescent]
    )

    # (3) Genomic N_e / V_A assay only (sharp on narrow vs broad V_A, blind to physical fold)
    G_gen = Matrix{Float64}(undef, 2, 8)
    for j in 1:8
        na = state_specs[j][4]
        G_gen[1, j] = na ? 0.9 : 0.1
        G_gen[2, j] = 1.0 - G_gen[1, j]
    end
    exp_genomic = DecisionAnalysis.garble(
        exp_stress, G_gen;
        signals = [:narrow_va_alert, :broad_va_ok]
    )

    # (4) Observable short-term yield KPI only (heavily attenuated by proxy gaming!)
    att = sc.proxy_attenuation
    G_yield = Matrix{Float64}(undef, 2, 8)
    for j in 1:8
        sev = state_specs[j][2]
        p_dip = 0.5 + 0.18 * (1.0 - att) * (sev ? 1.0 : -1.0)
        G_yield[1, j] = p_dip
        G_yield[2, j] = 1.0 - p_dip
    end
    exp_yield_only = DecisionAnalysis.garble(
        exp_stress, G_yield;
        signals = [:yield_dip_obs, :yield_high_obs]
    )

    # Build a composite latent resilience-adjusted value table solely to quantify
    # monitoring EVSI / Value of Waiting for preventing resilience collapse
    Q_latent_loss = Matrix{Float64}(undef, length(actions), length(states))
    for i in eachindex(actions), j in eachindex(states)
        basin_pen = Q_basin[i, j] < 0.85 * bar_base ?
            26.0 * (0.85 * bar_base - Q_basin[i, j]) / max(bar_base, 1.0e-6) : 0.0
        react_pen = Q_react_margin[i, j] < -0.25 ?
            16.0 * (-0.25 - Q_react_margin[i, j]) : 0.0
        evo_pen = Q_evo[i, j] < 0.0 ? 220.0 * (-Q_evo[i, j]) : 0.0
        # Under all-benign state 1 (:mild_damped_broad), narrow trait engineering avoids collapse
        Q_latent_loss[i, j] = Q_obs[i, j] - (j == 1 ? 0.15 : 1.0) * (basin_pen + react_pen + evo_pen)
    end
    pt_latent_loss = DecisionAnalysis.PayoffTable(actions, states, Q_latent_loss)
    dp_latent_loss = DecisionAnalysis.DecisionProblem(
        pt_latent_loss, belief; baseline = :no_intervention
    )

    voi_stress_profile = DecisionAnalysis.voi_profile(dp_latent_loss, exp_stress)
    voi_ews_profile = DecisionAnalysis.voi_profile(dp_latent_loss, exp_ews)

    observability_stage = (;
        t_ews,
        x_coerced_true,
        x_coerced_obs,
        x_guard_true,
        x_guard_obs,
        ews_coerced_clean,
        ews_coerced_noisy,
        ews_guard_noisy,
        exp_yield_only,
        exp_ews,
        exp_genomic,
        exp_stress,
        voi_stress_profile,
        voi_ews_profile,
    )

    # =========================================================================
    # Stage 3: Guardrailed Decision Analysis, Shadow-Cost Curve & Value of Waiting
    # =========================================================================
    guardrails = ResilienceGuardrail[
        ResilienceGuardrail(
            :basin_stability_barrier,
            "Freidlin-Wentzell potential barrier against fold collapse",
            pt_basin;
            threshold = 0.85 * bar_base,
            min_prob = sc.sms_min_prob,
            definition = EcologicalInterfaces.AsymptoticResilience()
        ),
        ResilienceGuardrail(
            :transient_reactivity_margin,
            "Negative reactivity margin (-nu_0) preventing transient amplification",
            pt_react;
            threshold = -0.25,
            min_prob = sc.sms_min_prob,
            definition = EcologicalInterfaces.TransientReactivity()
        ),
        ResilienceGuardrail(
            :evolutionary_rescue_margin,
            "Critical warming-rate evolutionary-rescue margin (v_c - v)",
            pt_evo;
            threshold = 0.0,
            min_prob = sc.sms_min_prob,
            definition = EcologicalInterfaces.CriticalSpeedResilience()
        ),
    ]

    proxy_specs = ProxyChannelSpec[
        ProxyChannelSpec(
            :observable_yield_only,
            "Short-term observable yield/KPI stream only",
            exp_yield_only
        ),
        ProxyChannelSpec(
            :passive_ews_monitoring,
            "Passive rolling variance / AR(1) EWS monitoring",
            exp_ews
        ),
        ProxyChannelSpec(
            :genetic_ne_panel,
            "eDNA + genomic N_e / V_A panel only",
            exp_genomic
        ),
        ProxyChannelSpec(
            :pulse_stress_and_genomics,
            "Mesocosm pulse-stress perturbation + genomic N_e assay",
            exp_stress
        ),
    ]

    resilience_audit = audit_resilience_side_effects(
        pt_obs,
        belief,
        guardrails;
        observable_name = :measurable_5yr_outcome,
        baseline = :no_intervention,
        proxy_experiments = proxy_specs,
        reference_experiment = exp_stress,
        primary_resilience_axis = :basin_stability_barrier
    )

    # Also compute resilience-value EVSI on dp_latent_loss so utility-scale EVSI & Value of Waiting match
    evpi_collapse = Float64(DecisionAnalysis.evpi(dp_latent_loss))
    evsi_yield_collapse = Float64(DecisionAnalysis.evsi(dp_latent_loss, exp_yield_only))
    evsi_ews_collapse = Float64(DecisionAnalysis.evsi(dp_latent_loss, exp_ews))
    evsi_genomic_collapse = Float64(DecisionAnalysis.evsi(dp_latent_loss, exp_genomic))
    evsi_stress_collapse = Float64(DecisionAnalysis.evsi(dp_latent_loss, exp_stress))

    # Shadow-cost curve across chance-constraint confidence 1 - alpha in [0.50, 0.95]
    confidence_grid = Float64[0.5, 0.6, 0.7, 0.8, 0.9, 0.95]
    sc_curve = shadow_cost_curve(
        pt_obs, belief, guardrails, confidence_grid;
        observable_name = :measurable_5yr_outcome,
        baseline = :no_intervention
    )

    # Credal set & Ben-Haim info-gap robustness over structural uncertainty in latent model
    p_optimistic = Float64[
        (s[2] ? 0.25 : 0.75) * (s[3] ? 0.25 : 0.75) * (s[4] ? 0.25 : 0.75)
            for s in state_specs
    ]
    p_optimistic ./= sum(p_optimistic)
    p_precautionary = Float64[
        (s[2] ? 0.78 : 0.22) * (s[3] ? 0.75 : 0.25) * (s[4] ? 0.75 : 0.25)
            for s in state_specs
    ]
    p_precautionary ./= sum(p_precautionary)
    credal = DecisionAnalysis.CredalSet(states, [prior_probs, p_optimistic, p_precautionary])
    dp_latent_credal = DecisionAnalysis.DecisionProblem(
        pt_latent_loss, credal; baseline = :no_intervention
    )
    res_gmm = DecisionAnalysis.decide(dp_latent_credal, DecisionAnalysis.GammaMaximin())
    res_eadm = DecisionAnalysis.decide(dp_latent_credal, DecisionAnalysis.EAdmissible())
    info_gap_res = DecisionAnalysis.info_gap_robustness(dp_latent_loss, 68.0)

    # Value of Waiting: delaying full deployment (incurring sc.delay_penalty on non-baseline
    # actions) to run either passive EWS or active pulse-stress + genomic screening first
    Q_delayed = copy(Q_latent_loss)
    for i in 2:length(actions), j in eachindex(states)
        Q_delayed[i, j] -= sc.delay_penalty
    end
    pt_delayed = DecisionAnalysis.PayoffTable(actions, states, Q_delayed)
    vow_stress = DecisionAnalysis.value_of_waiting(dp_latent_loss, pt_delayed, exp_stress)
    vow_ews = DecisionAnalysis.value_of_waiting(dp_latent_loss, pt_delayed, exp_ews)

    guardrails_stage = (;
        payoff_observable = pt_obs,
        payoff_basin = pt_basin,
        payoff_reactivity_margin = pt_react,
        payoff_evolutionary_margin = pt_evo,
        payoff_latent_adjusted = pt_latent_loss,
        belief,
        credal,
        guardrails,
        shadow_cost_curve = sc_curve,
        gamma_maximin = res_gmm,
        e_admissible = res_eadm,
        info_gap = info_gap_res,
        vow_stress,
        vow_ews,
        evpi_collapse,
        evsi_yield_collapse,
        evsi_ews_collapse,
        evsi_genomic_collapse,
        evsi_stress_collapse,
    )

    # =========================================================================
    # Stage 4: Continuous Parameter-Space Scenario Discovery (`SampleBelief` + `prim_boxes`)
    # =========================================================================
    n_mc = Int(n_mc_draws)
    erosion_draws = Float64[0.15 + 0.7 * rand(rng) for _ in 1:n_mc]
    asym_draws = Float64[0.5 + 2.7 * rand(rng) for _ in 1:n_mc]
    dilution_draws = Float64[0.1 + 0.65 * rand(rng) for _ in 1:n_mc]
    shock_draws = Float64[0.035 + 0.125 * rand(rng) for _ in 1:n_mc]

    # Identify draws where the naive observable-optimal action (:narrow_trait_engineering)
    # suffers a coerced-resilience trap (latent barrier erosion + reactivity/genetic loss
    # drives net performance below guardrailed adaptation by > 10 points).
    trap_cases = Vector{Bool}(undef, n_mc)
    latent_gap_draws = Vector{Float64}(undef, n_mc)
    for k in 1:n_mc
        # Coerced risk score combining basin thinning under shock, reactivity amplification,
        # and Ryman-Laikre genetic dilution
        basin_loss = 34.0 * erosion_draws[k] * (shock_draws[k] / 0.085)
        react_loss = 9.5 * max(0.0, asym_draws[k] - 1.1)
        gen_loss = 22.0 * max(0.0, dilution_draws[k] - 0.25)
        net_naive = 90.0 - basin_loss - react_loss - gen_loss
        net_guard = 78.0 - 4.0 * (shock_draws[k] / 0.085)
        latent_gap_draws[k] = net_guard - net_naive
        trap_cases[k] = latent_gap_draws[k] > 8.0
    end

    sb_mc = DecisionAnalysis.SampleBelief(
        (;
            coerced_erosion = erosion_draws,
            nonnormal_asymmetry = asym_draws,
            genetic_dilution = dilution_draws,
            shock_sigma = shock_draws,
        )
    )
    prim_res = DecisionAnalysis.prim_boxes(sb_mc, trap_cases; peel_alpha = 0.08, min_mass = 0.15)
    prim_top = isempty(prim_res.frontier) ? first(prim_res.trajectory) :
        prim_res.frontier[argmax([b.density for b in prim_res.frontier])]

    scenario_discovery_stage = (;
        sample_belief = sb_mc,
        trap_cases,
        trap_rate = mean(trap_cases),
        latent_gap_draws,
        prim = prim_res,
        prim_top_box = prim_top,
    )

    rec_action = resilience_audit.guardrailed_pure_action === nothing ?
        _require_choice(res_gmm) :
        resilience_audit.guardrailed_pure_action

    rep_yield = resilience_audit.proxy_channels[1]
    rep_ews = resilience_audit.proxy_channels[2]
    rep_gen = resilience_audit.proxy_channels[3]
    rep_str = resilience_audit.proxy_channels[4]

    metrics = Dict{Symbol, Float64}(
        :observable_eq_no_intervention => pot_by_action[:no_intervention].x_star,
        :observable_eq_narrow_engineering => pot_by_action[:narrow_trait_engineering].x_star,
        :potential_barrier_no_intervention => bar_base,
        :potential_barrier_narrow_engineering => bar_eng,
        :potential_barrier_guardrailed => bar_grd,
        :asymptotic_resilience_no_intervention => comm_by_action[:no_intervention].asymptotic_resilience,
        :asymptotic_resilience_narrow_engineering => comm_by_action[:narrow_trait_engineering].asymptotic_resilience,
        :reactivity_no_intervention => r_base,
        :reactivity_narrow_engineering => r_eng,
        :reactivity_guardrailed => r_grd,
        :max_amplification_narrow_engineering => comm_by_action[:narrow_trait_engineering].max_amplification,
        :max_amplification_guardrailed => comm_by_action[:guardrailed_adaptation].max_amplification,
        :ne_ryman_laikre_narrow => ne_narrow_val,
        :ne_diverse_guardrailed => ne_diverse_val,
        :critical_speed_narrow => cs_narrow,
        :critical_speed_guardrailed => cs_guard,
        :ews_tau_ac1_clean => ews_coerced_clean.tau_ac1,
        :ews_tau_ac1_noisy => ews_coerced_noisy.tau_ac1,
        :ews_tau_var_noisy => ews_coerced_noisy.tau_variance,
        :naive_expected_observable => resilience_audit.naive_expected_observable,
        :guardrailed_expected_observable => resilience_audit.guardrailed_expected_observable,
        :audit_coerced_resilience => resilience_audit.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => resilience_audit.guardrailed_feasible ? 1.0 : 0.0,
        :audit_n_naive_breaches => Float64(length(resilience_audit.naive_violates_guardrails)),
        :audit_shadow_cost_mixed => resilience_audit.shadow_cost_mixed,
        :audit_shadow_cost_pure => resilience_audit.shadow_cost_pure,
        :audit_proxy_deficiency_yield => rep_yield.blackwell_deficiency,
        :audit_proxy_deficiency_ews => rep_ews.blackwell_deficiency,
        :audit_proxy_deficiency_genomic => rep_gen.blackwell_deficiency,
        :audit_proxy_deficiency_stress => rep_str.blackwell_deficiency,
        :vow_stress_value => Float64(vow_stress.value),
        :vow_ews_value => Float64(vow_ews.value),
        :prim_trap_base_rate => scenario_discovery_stage.trap_rate,
        :prim_top_box_density => Float64(prim_top.density),
        :prim_top_box_coverage => Float64(prim_top.coverage),
        :info_gap_best_horizon => Float64(maximum(info_gap_res.robustness))
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi_resilience_collapse => evpi_collapse,
        :evsi_observable_yield_only => evsi_yield_collapse,
        :evsi_passive_ews => evsi_ews_collapse,
        :evsi_genetic_ne_panel => evsi_genomic_collapse,
        :evsi_pulse_stress_and_genomics => evsi_stress_collapse,
        :deficiency_yield_vs_stress => rep_yield.blackwell_deficiency,
        :deficiency_ews_vs_stress => rep_ews.blackwell_deficiency,
        :deficiency_genomic_vs_stress => rep_gen.blackwell_deficiency,
        :value_of_waiting_stress_test => Float64(vow_stress.value),
        :value_of_waiting_passive_ews => Float64(vow_ews.value)
    )

    # Box 4 CommitmentLedger situating Case 15 in the 2x2 Observable/Latent x
    # Uncontested/Contested taxonomy (latent dynamical resilience operationalised through
    # plural Safe Minimum Standards rather than an arbitrary scalar utility rate).
    c15_commitments = ConceptualCommitment[
        ConceptualCommitment(
            :resilience_plural_axes,
            :resilience,
            :substantive,
            :biological_dimension,
            "Plural latent dynamical axes: Freidlin-Wentzell basin barrier, non-normal transient reactivity, and Ryman-Laikre evolutionary-rescue velocity",
            [
                "Asymptotic local return rate (-Re lambda_1) alone",
                "Observable standing biomass / 5-year yield KPI alone",
            ],
            "Resilience is latent and plural ('of what, to what?'); improving local return rate can coexist with positive reactivity and eroded basin depth.";
            citations = ["Carpenter2001", "Donohue2016", "Arnoldi2016", "Rist2014", "NewmanPeresNeto2026"]
        ),
        ConceptualCommitment(
            :sms_guardrail_formulation,
            :resilience,
            :representational,
            :utility_curvature,
            "Chance-constrained Safe Minimum Standards P(R_k >= tau_k) >= 1 - alpha keeping objective in measurable KPI units",
            [
                "Linear weighted scalar sum of observable yield and latent resilience",
                "Unconstrained expected observable utility maximisation",
            ],
            "Avoids inventing an arbitrary exchange rate between measurable output and unobservable dynamical stability while surfacing exact shadow costs.";
            citations = ["Bishop1978", "RockafellarUryasev2000", "HollingMeffe1996"]
        ),
        ConceptualCommitment(
            :resilience_temporal_horizon,
            :resilience,
            :substantive,
            :temporal_frame,
            "25-year multi-shock escape and 12-generation evolutionary-rescue horizon",
            [
                "5-year calm-regime measurable KPI reporting window",
                "Infinite-horizon steady-state asymptotics alone",
            ],
            "Coerced resilience appears superior in 5-year calm windows while collapsing under multi-decadal compound shocks.";
            citations = ["Scheffer2001", "Scheffer2015", "BurgerLynch1995"]
        ),
        ConceptualCommitment(
            :resilience_governance_purpose,
            :resilience,
            :substantive,
            :assessment_purpose,
            "Pre-deployment stage-gate screening to prevent coerced-resilience side-effects in accelerated adaptation",
            [
                "Maximising short-term measurable output without safety floors",
                "Purely retrospective post-collapse monitoring",
            ],
            "Stage-gate screening couples active perturbation verification with transparent shadow-cost disclosure.";
            citations = ["Rist2014", "Runge2011", "Canessa2015"]
        ),
        ConceptualCommitment(
            :ews_and_stress_test_estimation,
            :resilience,
            :technical,
            :membership_scope,
            "Active mesocosm pulse-stress + genomic N_e assay benchmarked via Blackwell deficiency against passive EWS",
            [
                "Passive rolling variance and AR(1) early-warning signals alone",
                "Short-term yield KPI monitoring alone",
            ],
            "Conditional on fixed resilience axes and SMS thresholds, proxy informativeness and detection accuracy are empirically testable technical properties.";
            consequential = false,
            citations = ["Burthe2016", "BoettigerHastings2012", "Dakos2012"]
        ),
    ]
    c15_raw_ledger = CommitmentLedger(
        "Case 15: Observable Outcomes vs. Latent Resilience Side-Effects",
        c15_commitments;
        notes = "2x2 taxonomy locus: Latent x Partially Contested ('of what, to what?' resilience) audited via Safe Minimum Standards."
    )
    c15_ledger = annotate_consequential_commitments(
        c15_raw_ledger,
        Dict{Symbol, Bool}(
            :resilience_plural_axes => resilience_audit.coerced_resilience_detected,
            :sms_guardrail_formulation => resilience_audit.guardrail_breach_detected,
            :resilience_temporal_horizon => resilience_audit.baseline_erosion_detected,
            :resilience_governance_purpose => resilience_audit.coerced_resilience_detected,
            :ews_and_stress_test_estimation => false,
        )
    )
    verify_commitments(c15_ledger; require_alternatives = true, require_citations = true)

    stages = (;
        scenario = sc,
        dynamics = dynamics_stage,
        observability = observability_stage,
        guardrails = guardrails_stage,
        scenario_discovery = scenario_discovery_stage,
        resilience_audit = resilience_audit,
        commitment_ledger = c15_ledger,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:resilience_side_effects, resilience_side_effects_spec)
