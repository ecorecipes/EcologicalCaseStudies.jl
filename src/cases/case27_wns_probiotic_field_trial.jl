# ==============================================================================
# Case Study 27: White-Nose Syndrome Probiotic Field Trial in Hibernating Little
# Brown Bats — Context Reversal, Detection Bounds & Trial VOI (Hoyt et al. 2019)
# ==============================================================================

"""
    wns_probiotic_field_trial_spec() -> CaseStudySpec

Return the audited `:published` provenance specification for Case Study 27
(`27_wns_probiotic_field_trial`), anchored directly in the randomized field trial of
*Pseudomonas fluorescens* probiotic bacteria applied to hibernating little brown bats
(*Myotis lucifugus*) to mitigate white-nose syndrome (*Pseudogymnoascus destructans*,
*Pd*; Hoyt et al. 2019, *Scientific Reports* 9:9158, DOI
`10.1038/s41598-019-45453-z`).

In the Wisconsin mine trial, free-flying treated bats exhibited 6/13 (46.2%) apparent
overwinter survival versus 1/12 (8.3%) in controls, whereas caged bats showed identical
4/15 (26.7%) survival in both treated and control arms — exposing a stark free-flying
versus caged treatment-context reversal alongside small sample sizes, PIT-tag detection
and emigration uncertainty, and unmeasured cross-hibernaculum microclimate variation.

All 13 literature parameters, verified BibTeX keys, and 4 explicit knowledge gaps are
validated via [`verify_provenance`](@ref).
"""
function wns_probiotic_field_trial_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :free_flying_treated_survival,
            "Apparent overwinter survival fraction of free-flying Myotis lucifugus treated with P. fluorescens (6/13)",
            6.0 / 13.0, 0.192, 0.749, "proportion",
            :empirical,
            ["Hoyt2019"],
            "Free-flying PIT-tagged Myotis lucifugus in Wisconsin hibernaculum trial (n = 13)",
            "Hoyt et al. (2019) recorded 6 of 13 (46.2%, exact binomial 95% CI [19.2%, 74.9%]) free-flying probiotic-treated bats surviving to spring emergence.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :free_flying_control_survival,
            "Apparent overwinter survival fraction of free-flying sham-treated control Myotis lucifugus (1/12)",
            1.0 / 12.0, 0.002, 0.385, "proportion",
            :empirical,
            ["Hoyt2019"],
            "Free-flying PIT-tagged Myotis lucifugus control arm (n = 12)",
            "Hoyt et al. (2019) recorded 1 of 12 (8.3%, exact binomial 95% CI [0.2%, 38.5%]) free-flying control bats returning at spring emergence.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :caged_treated_survival,
            "Overwinter survival fraction of caged Myotis lucifugus treated with P. fluorescens (4/15)",
            4.0 / 15.0, 0.078, 0.551, "proportion",
            :empirical,
            ["Hoyt2019"],
            "Caged Myotis lucifugus probiotic treatment arm in Wisconsin mine (n = 15)",
            "Hoyt et al. (2019) recorded 4 of 15 (26.7%, exact binomial 95% CI [7.8%, 55.1%]) caged probiotic-treated bats surviving overwinter.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :caged_control_survival,
            "Overwinter survival fraction of caged sham-treated control Myotis lucifugus (4/15)",
            4.0 / 15.0, 0.078, 0.551, "proportion",
            :empirical,
            ["Hoyt2019"],
            "Caged Myotis lucifugus control arm in Wisconsin mine (n = 15)",
            "Hoyt et al. (2019) recorded 4 of 15 (26.7%) caged control bats surviving overwinter, showing zero survival difference in caged bats in contrast to free-flying bats.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :hibernation_duration_days,
            "Length of winter hibernation period during the Wisconsin WNS probiotic trial",
            160.0, 120.0, 200.0, "days",
            :empirical,
            ["Hoyt2019"],
            "Upper Midwest Myotis lucifugus hibernation season",
            "Overwinter WNS progression spans roughly 4-6.5 months of torpor and periodic arousals between autumn treatment and spring emergence (Hoyt et al. 2019).";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :hibernaculum_temp_c,
            "Typical winter roost temperature in WNS-affected Myotis lucifugus hibernacula",
            7.0, 3.0, 12.0, "degC",
            :empirical,
            ["Hoyt2019", "Fisher2020"],
            "North American temperate mine/cave hibernacula",
            "Hibernaculum microclimate (temperature and humidity) jointly governs Pseudogymnoascus destructans fungal growth and Pseudomonas fluorescens persistence.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :probiotic_fungal_load_reduction,
            "Fractional reduction in Pd fungal load achieved by P. fluorescens skin colonization",
            0.52, 0.15, 0.85, "fraction",
            :empirical,
            ["Hoyt2019", "Bletz2013", "Woodhams2016"],
            "Myotis lucifugus wing swabs and wildlife antifungal probiotic benchmarks",
            "Hoyt et al. (2019) found probiotic application reduced WNS disease severity/fungal loads early in hibernation, though persistence and survival linkage varied sharply by context.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :small_trial_baseline_power,
            "Statistical power of a single-mine ~25-bat randomized stratum to detect moderate survival gains",
            0.34, 0.15, 0.62, "power",
            :meta_analysis,
            ["Hoyt2019", "Button2013", "Ioannidis2005"],
            "Small-sample ecological field RCT power and winner's-curse benchmarks",
            "With n = 13 treated and n = 12 control free-flying bats, statistically significant contrasts remain vulnerable to wide CIs and winner's-curse magnitude inflation (Button et al. 2013).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :broad_deployment_cost_multiplier,
            "Operational and biosafety cost multiplier of premature broad mine deployment vs targeted roost treatment",
            3.2, 1.8, 5.5, "cost ratio",
            :proxy_taxon,
            ["Hoyt2019", "Canessa2018", "Runge2011"],
            "Wildlife fungal-disease field bioaugmentation programme cost benchmarks",
            "Broad multi-mine deployment before confirming replication and microclimate match carries high logistical and disturbance costs relative to a confirmatory multi-mine RCT.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :pit_tag_detection_prob,
            "Per-occasion PIT-tag antenna recapture/detection probability of surviving free-flying bats",
            0.72, 0.42, 0.94, "probability",
            :knowledge_gap,
            ["Hoyt2019", "MacKenzie2002", "DiRenzo2018", "GuilleraArroita2012"],
            "Free-flying PIT-tagged Myotis lucifugus exiting mine portals (incomplete detection/emigration)",
            "Genuine observational gap: apparent spring return confounds true overwinter survival with site fidelity and PIT-antenna detection probability; differential emigration between treated and control bats can bias apparent survival.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :free_vs_caged_context_interaction,
            "True causal treatment-by-context survival interaction separating free-flying (+37.8 pp) and caged (0.0 pp) strata",
            0.378, -0.08, 0.68, "survival diff",
            :knowledge_gap,
            ["Hoyt2019", "Pearl2009", "HernanRobins2020"],
            "Mechanism of free-flying vs caged treatment reversal in Hoyt et al. (2019) (unmeasured)",
            "Genuine structural gap: whether the +37.8 pp free-flying vs 0.0 pp caged divergence reflects real behavioural thermoregulation/microclimate choice blocked by cages, or small-sample noise plus emigration bias, remains unresolved.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :multi_mine_microclimate_heterogeneity,
            "Between-hibernaculum heterogeneity SD in probiotic survival efficacy across roost microclimates",
            0.3, 0.1, 0.58, "effect SD",
            :knowledge_gap,
            ["Hoyt2019", "MuletzWolz2017", "Woodhams2016", "Christie2019"],
            "Untested North American hibernacula varying in temperature and vapour pressure deficit (unmeasured)",
            "Genuine external-validity gap: single-mine trials cannot identify cross-mine temperature/humidity mismatch between psychrophilic Pd and Pseudomonas fluorescens (analogous to amphibian probiotic thermal mismatch, Muletz-Wolz et al. 2017).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :roost_disturbance_microbiome_risk,
            "Probability that broad probiotic spraying induces non-target skin-microbiome disruption or costly winter arousals",
            0.16, 0.02, 0.42, "probability",
            :knowledge_gap,
            ["Hoyt2019", "Bates2018", "Bletz2013", "Rist2014"],
            "Hibernating Myotis roosts under repeated handling or broad spray deployment (unmeasured)",
            "Genuine ecological-safety gap: repeated handling and aerosolized bioaugmentation during deep torpor risk depleting fat reserves and perturbing protective commensal skin bacteria.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_free_vs_caged_mechanism,
            :free_vs_caged_context_interaction,
            "The mechanism behind the stark free-flying (6/13 vs 1/12) versus caged (4/15 vs 4/15) treatment-effect reversal in Hoyt et al. (2019) is unresolved.",
            "If the free-flying gain is largely small-sample noise or differential roost emigration rather than genuine thermoregulatory synergy, immediate broad deployment wastes conservation funds and disturbs bats.",
            "Stratified causal contrast, Balke-Pearl and Manski partial-identification bounds in EcologicalCausalInference.jl, plus DecisionAnalysis EVPPI/EVSI.",
            "Multi-mine blinded randomized controlled trial with paired microclimate loggers and pre-registered sample size powered for >= 0.80 power.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.6
        ),
        KnowledgeGap(
            :gap_pit_detection_and_emigration,
            :pit_tag_detection_prob,
            "Single-portal PIT-tag return rates conflate true overwinter survival with recapture probability and permanent emigration to alternate hibernacula.",
            "Differential emigration or imperfect antenna detection can create large apparent survival gaps even when true survival difference is modest or zero.",
            "Multi-occasion Cormack-Jolly-Seber capture-recapture fitting (fit_cjs), detection-adjusted bounds, and ObservationChannel mutual information in EcologicalMonitoring.jl.",
            "Dual-antenna portal arrays paired with acoustic/thermal emergence monitoring and regional hibernaculum recapture networks.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.2
        ),
        KnowledgeGap(
            :gap_multi_mine_microclimate,
            :multi_mine_microclimate_heterogeneity,
            "Single-mine testing does not identify how hibernaculum temperature and humidity heterogeneity modulate P. fluorescens vs Pd competition across mines.",
            "Thermal mismatch in cold caves can neutralize probiotic protection where Pd persists on cave substrates, reversing broad-deployment net utility.",
            "Two-microclimate MultiHostEnvModel and thermal_mismatch analysis in WildlifeEpidemiology.jl coupled into DecisionAnalysis credal VOI.",
            "Stratified multi-mine probiotic trial spanning cold (3-5 degC) and moderate (7-10 degC) hibernacula with longitudinal wing-swab qPCR.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.0
        ),
        KnowledgeGap(
            :gap_roost_microbiome_and_arousal,
            :roost_disturbance_microbiome_risk,
            "Non-target disturbance to hibernating bat arousal energy budgets and native skin/cave microbiota under broad probiotic deployment is unmeasured.",
            "Unverified large-scale spraying could actively erode colony overwinter viability relative to no intervention if disturbance costs exceed realized probiotic benefit.",
            "Explicit arousal/microbiome safety guardrail in audit_resilience_side_effects contrasting naive apparent-return maximization against latent colony safety.",
            "Pre-deployment non-invasive arousal-monitoring and 16S skin-microbiome safety surveillance within the multi-mine blinded RCT.",
            :medium;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.1
        ),
    ]

    summary = "Empirical white-nose syndrome probiotic field trial case study (Hoyt et al. 2019, Scientific Reports) uniting Cormack-Jolly-Seber PIT-tag survival vs detection separation and observation channels (EcologicalMonitoring), exact free-flying (6/13 vs 1/12) vs caged (4/15 vs 4/15) stratified causal contrasts, exact Balke-Pearl and Manski attrition/non-detection bounds, and trial-design VOI (EcologicalCausalInference), two-microclimate Pd–probiotic environmental-reservoir epidemiology and thermal mismatch (WildlifeEpidemiology), sensitivity-vs-VOI diagnostics (EcologicalSensitivity), WNS deployment decision analysis with EVPI/EVPPI/EVSI (DecisionAnalysis), and apparent-return vs true colony-viability guardrail auditing."

    return CaseStudySpec(
        :wns_probiotic_field_trial,
        "27_wns_probiotic_field_trial",
        "White-Nose Syndrome Probiotic Field Trial: Context Reversal, PIT-Tag Detection Bounds & Trial VOI",
        "Hibernating little brown bats (Myotis lucifugus) challenged by Pseudogymnoascus destructans and treated with Pseudomonas fluorescens probiotic bacteria",
        "Wisconsin mine hibernaculum field trial and North American WNS hibernacula",
        String[],
        [
            :EcologicalMonitoring,
            :EcologicalCausalInference,
            :WildlifeEpidemiology,
            :EcologicalSensitivity,
            :DecisionAnalysis,
        ],
        [:ResilienceCore],
        params,
        gaps,
        [
            "Hoyt2019",
            "MacKenzie2002",
            "DiRenzo2018",
            "GuilleraArroita2012",
            "BalkePearl1997",
            "TianPearl2000",
            "Pearl2009",
            "HernanRobins2020",
            "CinelliHazlett2020",
            "Christie2019",
            "Bletz2013",
            "Woodhams2016",
            "MuletzWolz2017",
            "Harris2009",
            "Bates2018",
            "Canessa2018",
            "Fisher2020",
            "Button2013",
            "Ioannidis2005",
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

"""
    wns_probiotic_field_trial_scenario(; n_cjs_cohorts = [40, 35, 35, 30],
                                       roost_temp_c = 7.0, n_mc = 360,
                                       seed = 2026) -> NamedTuple

Construct the empirical Hoyt et al. (2019) WNS probiotic trial scenario for Case Study 27
(`27_wns_probiotic_field_trial`), storing the exact published free-flying (6/13 treated vs
1/12 control) and caged (4/15 treated vs 4/15 control) trial counts alongside CJS PIT-tag
recapture simulation parameters, roost temperature, and Monte Carlo sensitivity sample size.
"""
function wns_probiotic_field_trial_scenario(;
        n_cjs_cohorts::Vector{Int} = Int[40, 35, 35, 30],
        roost_temp_c::Real = 7.0,
        n_mc::Int = 360,
        seed::Integer = 2026
    )
    spec = wns_probiotic_field_trial_spec()
    trial_counts = (;
        free_treated_surv = 6,
        free_treated_n = 13,
        free_control_surv = 1,
        free_control_n = 12,
        caged_treated_surv = 4,
        caged_treated_n = 15,
        caged_control_surv = 4,
        caged_control_n = 15,
    )
    return (;
        spec,
        trial_counts,
        n_cjs_cohorts = copy(n_cjs_cohorts),
        roost_temp_c = Float64(roost_temp_c),
        n_mc,
        seed = Int(seed),
    )
end

# Build a 2-microclimate (cool humid vs moderate roost) Myotis lucifugus + Pd cave reservoir model
function _case27_build_wns_model(;
        probiotic_clearance::Float64 = 0.0,
        probiotic_protection::Float64 = 0.0,
        caging_stress_mult::Float64 = 1.0,
        temp_scale_cool::Float64 = 1.0,
        temp_scale_warm::Float64 = 0.72,
        disturbance_mort::Float64 = 0.0
    )
    # Two hibernaculum microclimate strata:
    #   1. Cool humid roost (5 degC: high Pd persistence, stronger thermal mismatch for probiotic)
    #   2. Moderate roost (9 degC: better probiotic colonization in free-flying bats)
    beta_mat = Float64[
        0.00052 * temp_scale_cool 0.00012 * temp_scale_cool;
        0.0001 * temp_scale_warm 0.00038 * temp_scale_warm
    ]
    alpha_vec = Float64[
        0.0115 * caging_stress_mult + disturbance_mort,
        0.0085 * caging_stress_mult + disturbance_mort,
    ]
    # Natural recovery during winter torpor is negligible without probiotic fungal suppression
    gamma_vec = Float64[0.001, 0.0015]
    mu_vec = Float64[0.0012 + 0.5 * disturbance_mort, 0.001 + 0.5 * disturbance_mort]
    rec_vec = Float64[0.0, 0.0] # closed winter hibernation cohort (no winter births)
    # Environmental cave-wall Pd reservoir persists across the 160-day winter
    shed_vec = Float64[0.14 * temp_scale_cool, 0.1 * temp_scale_warm]
    env_tr = Float64[0.00018 * temp_scale_cool, 0.00012 * temp_scale_warm]
    env_decay = 1.0 / 240.0

    # Probiotic effectiveness is attenuated in cool roosts (thermal mismatch) and under caging stress
    eff_cool = probiotic_clearance * 0.55 / caging_stress_mult
    eff_warm = probiotic_clearance * 1.0 / caging_stress_mult
    prot_cool = probiotic_protection * 0.5 / caging_stress_mult
    prot_warm = probiotic_protection * 1.0 / caging_stress_mult

    return WildlifeEpidemiology.MultiHostEnvModel(;
        beta = beta_mat,
        gamma = gamma_vec,
        species_names = Symbol[:cool_humid_roost, :moderate_roost],
        compartment_type = :SIR,
        transmission_mode = :density,
        N0 = Float64[120.0, 120.0],
        mu = mu_vec,
        recruitment = rec_vec,
        alpha = alpha_vec,
        vaccination_rate = Float64[prot_cool, prot_warm],
        treatment_rate = Float64[eff_cool, eff_warm],
        shedding = shed_vec,
        env_transmission = env_tr,
        env_decay = env_decay,
        biosecurity_reduction = 0.0,
        W0 = 18.0,
        has_environment = true,
        I0 = Float64[28.0, 22.0]
    )
end

"""
    run_wns_probiotic_field_trial(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Case Study 27 (`27_wns_probiotic_field_trial`, `:published`, Hoyt et al. 2019)
across five integrated stages:

1. `EcologicalMonitoring`: Cormack–Jolly–Seber (`simulate_cjs`, `fit_cjs`) PIT-tag
   capture–recapture separating true overwinter survival ``\\phi`` from antenna detection
   ``p``, detection-adjusted survival bounds on the exact Hoyt (2019) free-flying returns
   (6/13 vs 1/12), and `cmr_detection_channel` / `occupancy_channel` mutual information
   contrasting single-antenna vs dual-antenna + acoustic recapture monitoring.
2. `EcologicalCausalInference`: Exact Hoyt (2019) 55-bat stratified analysis quantifying
   the free-flying (+37.8 pp) vs caged (0.0 pp) context reversal, pooled `fit_aipw`,
   exact-rational `balke_pearl_bounds` and `manski_bounds` under PIT-tag non-detection /
   emigration, and `compare_causal_designs_voi` comparing single-mine pilot vs multi-mine
   blinded RCT designs.
3. `WildlifeEpidemiology`: Two-microclimate (*cool humid* vs *moderate* roost) plus
   persistent cave-substrate *Pd* reservoir `MultiHostEnvModel` (`multihost_ngm`,
   `simulate_multihost`) contrasting untreated, caged-context, and free-flying probiotic
   regimes, plus `BriereTPC`/`GaussianTPC` `thermal_mismatch` across hibernaculum
   temperatures.
4. `EcologicalSensitivity`: QMC Sobol (`sobol_indices`), PRCC (`prcc`), and
   `compare_sensitivity_vs_voi` contrasting sensitivity to aleatory winter severity vs
   epistemic context interaction, PIT-tag detection probability, and multi-mine
   microclimate heterogeneity.
5. `DecisionAnalysis` & [`audit_resilience_side_effects`](@ref): Evaluates four WNS
   management options (`:no_probiotic_intervention`, `:immediate_broad_mine_deployment`,
   `:targeted_free_flying_roost_treatment`, `:multi_mine_blinded_rct_first`) over 8
   epistemic states with `evpi`, per-axis `evppi`, `evsi`/`enbs` of a multi-mine blinded
   RCT, `robust_evpi`, and an apparent-PIT-return vs latent colony-viability &
   roost-microbiome safety guardrail audit.
"""
function run_wns_probiotic_field_trial(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    sc = wns_probiotic_field_trial_scenario(; seed, kwargs...)
    spec = sc.spec
    tc = sc.trial_counts

    # Exact empirical Hoyt (2019) proportions & context reversal
    s_free_tr = tc.free_treated_surv / tc.free_treated_n     # 6/13 = 0.461538...
    s_free_ct = tc.free_control_surv / tc.free_control_n     # 1/12 = 0.083333...
    s_cage_tr = tc.caged_treated_surv / tc.caged_treated_n   # 4/15 = 0.266667...
    s_cage_ct = tc.caged_control_surv / tc.caged_control_n   # 4/15 = 0.266667...

    rd_free = s_free_tr - s_free_ct
    rd_caged = s_cage_tr - s_cage_ct
    context_interaction_obs = rd_free - rd_caged

    p_det_base = parameter_value(spec, :pit_tag_detection_prob)
    p_det_lo, p_det_hi = parameter_interval(spec, :pit_tag_detection_prob)
    hib_days = parameter_value(spec, :hibernation_duration_days)
    pd_red_base = parameter_value(spec, :probiotic_fungal_load_reduction)

    # ==========================================================================
    # Stage 1: EcologicalMonitoring — CJS PIT-Tag Survival vs Detection Bounds
    # ==========================================================================
    # Multi-period PIT-tag recapture histories separating true survival phi from detection p
    cjs_treat_sim = EcologicalMonitoring.simulate_cjs(
        Xoshiro(UInt64(seed) + 11), sc.n_cjs_cohorts, 0.56, p_det_base
    )
    cjs_ctrl_sim = EcologicalMonitoring.simulate_cjs(
        Xoshiro(UInt64(seed) + 12), sc.n_cjs_cohorts, 0.28, p_det_base
    )
    cjs_treat_fit = EcologicalMonitoring.fit_cjs(cjs_treat_sim.data; phi = :constant, p = :constant)
    cjs_ctrl_fit = EcologicalMonitoring.fit_cjs(cjs_ctrl_sim.data; phi = :constant, p = :constant)

    # Detection-adjusted true overwinter survival bounds for free-flying treated & control bats:
    # Under constant p_det in [p_det_lo, p_det_hi], apparent return = phi * p_det
    adj_free_tr_lo = clamp(s_free_tr / p_det_hi, 0.0, 1.0)
    adj_free_tr_hi = clamp(s_free_tr / p_det_lo, 0.0, 1.0)
    adj_free_ct_lo = clamp(s_free_ct / p_det_hi, 0.0, 1.0)
    adj_free_ct_hi = clamp(s_free_ct / p_det_lo, 0.0, 1.0)

    # Single-antenna PIT portal vs dual-antenna + acoustic emergence monitoring channel
    ch_single_pit = EcologicalMonitoring.cmr_detection_channel(0.55, 1)
    ch_dual_pit = EcologicalMonitoring.cmr_detection_channel(0.84, 3)
    prior_surv = Float64[0.55, 0.45]
    mi_single_pit = EcologicalMonitoring.shannon_mutual_information(
        prior_surv, ch_single_pit; base = 2.0
    )
    mi_dual_pit = EcologicalMonitoring.shannon_mutual_information(
        prior_surv, ch_dual_pit; base = 2.0
    )
    exp_dual_pit = EcologicalMonitoring.to_experiment(ch_dual_pit; cost = 0.6)

    # ==========================================================================
    # Stage 2: EcologicalCausalInference — Exact Hoyt Strata, Bounds & Trial VOI
    # ==========================================================================
    # Exact 55-bat empirical dataset: A = probiotic (1/0), C = free-flying (1) vs caged (0)
    A_hoyt = vcat(
        ones(Float64, tc.free_treated_n),
        zeros(Float64, tc.free_control_n),
        ones(Float64, tc.caged_treated_n),
        zeros(Float64, tc.caged_control_n),
    )
    C_free = vcat(
        ones(Float64, tc.free_treated_n + tc.free_control_n),
        zeros(Float64, tc.caged_treated_n + tc.caged_control_n),
    )
    Y_hoyt = vcat(
        ones(Float64, tc.free_treated_surv),
        zeros(Float64, tc.free_treated_n - tc.free_treated_surv),
        ones(Float64, tc.free_control_surv),
        zeros(Float64, tc.free_control_n - tc.free_control_surv),
        ones(Float64, tc.caged_treated_surv),
        zeros(Float64, tc.caged_treated_n - tc.caged_treated_surv),
        ones(Float64, tc.caged_control_surv),
        zeros(Float64, tc.caged_control_n - tc.caged_control_surv),
    )
    L_hoyt = reshape(C_free, length(A_hoyt), 1)

    aipw_pooled = EcologicalCausalInference.fit_aipw(
        A_hoyt, Y_hoyt, L_hoyt;
        estimand = :ate, outcome_family = :binomial,
        rng = Xoshiro(UInt64(seed) + 101)
    )

    # Worst-case Manski attrition/partial-identification bounds on the free-flying stratum
    p_tr_free = tc.free_treated_n / (tc.free_treated_n + tc.free_control_n)
    manski_free = EcologicalCausalInference.manski_bounds(
        p_tr_free, s_free_tr, s_free_ct; y_min = 0.0, y_max = 1.0, mtr = :none
    )

    # Exact rational Balke-Pearl bounds for imperfect probiotic colonization / PIT compliance:
    # Z = randomized probiotic assignment, A = sustained wing colonization through mid-winter,
    # Y = spring survival (exact fractions grounded in Hoyt 2019 free-flying return rates).
    bp_table = (
        p00_0 = 11 // 12, p00_1 = 4 // 13,
        p01_0 = 0 // 1, p01_1 = 3 // 13,
        p10_0 = 1 // 12, p10_1 = 1 // 13,
        p11_0 = 0 // 1, p11_1 = 5 // 13,
    )
    bp_wns = EcologicalCausalInference.balke_pearl_bounds(bp_table)

    # Trial-design VOI comparing observational single-mine follow-up vs multi-mine blinded RCT
    dp_trial = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(
            Symbol[:deploy_broadly, :targeted_free_flying, :hold_no_deployment],
            Symbol[:strong_free_benefit, :context_dependent_modest, :null_or_harm],
            Float64[
                78.0 28.0 -42.0;
                62.0 46.0 -8.0;
                12.0 16.0 18.0
            ]
        ),
        DecisionAnalysis.FiniteBelief(
            Symbol[:strong_free_benefit, :context_dependent_modest, :null_or_harm],
            Float64[0.32, 0.38, 0.3]
        );
        baseline = :hold_no_deployment
    )
    state_effs = Float64[0.38, 0.14, -0.06]
    trial_designs = Symbol[:ci, :baci, :mbaci, :rct]
    trial_costs = Dict{Symbol, Float64}(
        :ci => 1.0, :baci => 2.2, :mbaci => 3.0, :rct => 3.4
    )
    causal_trial_voi = EcologicalCausalInference.compare_causal_designs_voi(
        dp_trial, trial_designs, state_effs;
        costs = trial_costs,
        reference = :rct,
        sigma_noise = 0.28,
        n_sites = 8,
        n_pre = 2,
        n_post = 2,
        confounding_bias = 0.18,
        confounding_sd = 0.3,
        bins = 21,
        optimizer = HiGHS.Optimizer
    )

    # ==========================================================================
    # Stage 3: WildlifeEpidemiology — Two-Microclimate Pd & Thermal Mismatch
    # ==========================================================================
    # Psychrophilic Pd TPC (grows 1-16 degC, peak ~12.5 degC) vs P. fluorescens probiotic TPC
    pd_tpc = WildlifeEpidemiology.BriereTPC(1.0, 0.5, 19.5; m = 0.55)
    pf_tpc = WildlifeEpidemiology.GaussianTPC(1.0, 14.5, 5.0)
    tm_roost = WildlifeEpidemiology.thermal_mismatch(pd_tpc, pf_tpc, sc.roost_temp_c)

    epi_ctrl = _case27_build_wns_model(;
        probiotic_clearance = 0.0, probiotic_protection = 0.0, caging_stress_mult = 1.0
    )
    epi_caged_tr = _case27_build_wns_model(;
        probiotic_clearance = 0.012 * pd_red_base,
        probiotic_protection = 0.008 * pd_red_base,
        caging_stress_mult = 1.28,
        disturbance_mort = 0.0022
    )
    epi_free_tr = _case27_build_wns_model(;
        probiotic_clearance = 0.026 * pd_red_base,
        probiotic_protection = 0.022 * pd_red_base,
        caging_stress_mult = 1.0
    )

    dfe_winter = Float64[120.0, 120.0, 0.0, 0.0, 0.0, 0.0, 0.0]
    ngm_ctrl = WildlifeEpidemiology.multihost_ngm(epi_ctrl; dfe = dfe_winter)
    ngm_caged = WildlifeEpidemiology.multihost_ngm(epi_caged_tr; dfe = dfe_winter)
    ngm_free = WildlifeEpidemiology.multihost_ngm(epi_free_tr; dfe = dfe_winter)

    sim_ctrl = WildlifeEpidemiology.simulate_multihost(epi_ctrl; tspan = (0.0, hib_days), dt = 1.0)
    sim_caged = WildlifeEpidemiology.simulate_multihost(
        epi_caged_tr; tspan = (0.0, hib_days), dt = 1.0
    )
    sim_free = WildlifeEpidemiology.simulate_multihost(
        epi_free_tr; tspan = (0.0, hib_days), dt = 1.0
    )

    surv_epi_ctrl = sum(sim_ctrl.total_population[end, :]) / 240.0
    surv_epi_caged = sum(sim_caged.total_population[end, :]) / 240.0
    surv_epi_free = sum(sim_free.total_population[end, :]) / 240.0
    surv_epi_free_cool = sim_free.total_population[end, 1] / 120.0
    surv_epi_free_mod = sim_free.total_population[end, 2] / 120.0

    # ==========================================================================
    # Stage 4: EcologicalSensitivity — Context-Dependence vs Detection VOI
    # ==========================================================================
    s_rng = Xoshiro(UInt64(seed) + 301)
    pnames = Symbol[
        :winter_severity_noise, :context_true_benefit, :pit_detection_prob, :mine_heterogeneity,
    ]
    dists = (
        Distributions.Normal(0.0, 0.52),
        Distributions.Uniform(-0.08, 0.48),
        Distributions.Uniform(0.42, 0.94),
        Distributions.Uniform(0.1, 0.58),
    )
    u_none_fn = x -> 42.0 + 34.0 * x[1]
    u_broad_fn = x -> 34.0 + 34.0 * x[1] + 98.0 * x[2] - 32.0 * x[4] - 12.0 * (1.0 - x[3])
    u_rct_fn = x -> 45.0 + 34.0 * x[1] + 38.0 * max(0.0, x[2]) - 8.0 * x[4] + 10.0 * (1.0 - x[3])

    sobol_wns = EcologicalSensitivity.sobol_indices(
        u_broad_fn, collect(dists);
        N = 256, second_order = false, names = pnames, n_boot = 60,
        rng = Xoshiro(UInt64(seed) + 303)
    )

    n_mc = sc.n_mc
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(s_rng, dists[j])
    end
    y_none_mc = Float64[u_none_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_broad_mc = Float64[u_broad_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_rct_mc = Float64[u_rct_fn(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_wns = EcologicalSensitivity.prcc(
        X_mc, y_broad_mc; names = pnames, n_boot = 60, rng = Xoshiro(UInt64(seed) + 304)
    )
    u_samples = (;
        winter_severity_noise = X_mc[:, 1],
        context_true_benefit = X_mc[:, 2],
        pit_detection_prob = X_mc[:, 3],
        mine_heterogeneity = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:no_probiotic_intervention, :immediate_broad_mine_deployment, :multi_mine_blinded_rct_first],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(
            reshape(y_none_mc, 1, n_mc),
            reshape(y_broad_mc, 1, n_mc),
            reshape(y_rct_mc, 1, n_mc)
        )
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :no_probiotic_intervention)
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_broad_mc;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Xoshiro(UInt64(seed) + 305)
    )

    # ==========================================================================
    # Stage 5: DecisionAnalysis & Resilience Side-Effect Audit
    # ==========================================================================
    actions = Symbol[
        :no_probiotic_intervention,
        :immediate_broad_mine_deployment,
        :targeted_free_flying_roost_treatment,
        :multi_mine_blinded_rct_first,
    ]

    # 8 epistemic states crossing:
    #   context_effect (true_free_benefit / null_or_artifact)
    #   × pit_bias (low_emigration_bias / high_emigration_bias)
    #   × microclimate (matched_roosts / cold_mismatched_roosts)
    ctx_levels = ((:true_free_benefit, 0.34), (:null_or_artifact, 0.02))
    pit_levels = ((:low_pit_bias, 0.06), (:high_pit_bias, 0.32))
    clim_levels = ((:matched_microclimate, 1.0), (:cold_mismatched, 0.35))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_ctx = Symbol[]
    part_pit = Symbol[]
    part_clim = Symbol[]

    for (cl, cv) in ctx_levels, (pl, pv) in pit_levels, (ml, mv) in clim_levels
        sn = Symbol(cl, :_, pl, :_, ml)
        push!(state_names, sn)
        push!(state_meta, (; name = sn, true_ben = cv, pit_bias = pv, clim_match = mv))
        push!(part_ctx, cl)
        push!(part_pit, pl)
        push!(part_clim, ml)
    end

    epi_gain = max(0.0, surv_epi_free - surv_epi_ctrl)
    Q_viability = Matrix{Float64}(undef, length(actions), length(state_names))
    Q_apparent_pit = Matrix{Float64}(undef, length(actions), length(state_names))
    R_colony = Matrix{Float64}(undef, length(actions), length(state_names))
    R_roost_safe = Matrix{Float64}(undef, length(actions), length(state_names))

    for (j, st) in enumerate(state_meta)
        realized_surv_gain = st.true_ben * st.clim_match * (1.0 - 0.55 * st.pit_bias)

        # Action 1: No probiotic intervention (wins if probiotic effect is null/artifact —
        # avoids disturbance and trial/deployment expenditure!)
        Q_viability[1, j] = 44.0 + 18.0 * surv_epi_ctrl
        Q_apparent_pit[1, j] = 32.0
        R_colony[1, j] = 0.42
        R_roost_safe[1, j] = 0.88

        # Action 2: Immediate broad mine deployment (wins if true_free_benefit + matched
        # microclimate + low PIT bias — captures full survival immediately without RCT delay;
        # suffers severe disturbance/cost loss if null or cold-mismatched!)
        Q_viability[2, j] = 36.0 + 18.0 * surv_epi_ctrl + 185.0 * realized_surv_gain +
            22.0 * epi_gain * st.clim_match - 28.0 * (1.0 - st.clim_match) -
            18.0 * st.pit_bias - 18.0
        Q_apparent_pit[2, j] = 74.0 + 22.0 * st.true_ben + 16.0 * st.pit_bias - 4.0 * (1.0 - st.clim_match)
        R_colony[2, j] = clamp(0.4 + 1.4 * realized_surv_gain - 0.16 * (1.0 - st.clim_match), 0.1, 0.98)
        R_roost_safe[2, j] = clamp(0.46 + 0.3 * st.clim_match - 0.18 * (st.true_ben < 0.1 ? 1.0 : 0.0), 0.1, 0.98)

        # Action 3: Targeted free-flying roost treatment (wins when true benefit holds in
        # moderate roosts while cold roosts are mismatched)
        Q_viability[3, j] = 38.0 + 18.0 * surv_epi_ctrl + 140.0 * realized_surv_gain +
            16.0 * epi_gain * st.clim_match - 6.0 * (1.0 - st.clim_match) -
            10.0 * st.pit_bias - 7.5
        Q_apparent_pit[3, j] = 68.0 + 18.0 * st.true_ben + 10.0 * st.pit_bias
        R_colony[3, j] = clamp(0.56 + 1.05 * realized_surv_gain - 0.06 * (1.0 - st.clim_match), 0.1, 0.98)
        R_roost_safe[3, j] = clamp(0.76 + 0.12 * st.clim_match - 0.08 * (st.true_ben < 0.1 ? 1.0 : 0.0), 0.1, 0.98)

        # Action 4: Multi-mine blinded RCT first (robust under prior uncertainty — avoids
        # catastrophic broad failure while sacrificing one winter of full-scale deployment
        # if benefit is already genuinely strong and matched!)
        Q_viability[4, j] = 43.0 + 18.0 * surv_epi_ctrl + 88.0 * realized_surv_gain +
            10.0 * epi_gain - 3.0 * (1.0 - st.clim_match) - 4.5
        Q_apparent_pit[4, j] = 56.0 + 12.0 * st.true_ben
        R_colony[4, j] = clamp(0.74 + 0.55 * realized_surv_gain, 0.1, 0.98)
        R_roost_safe[4, j] = clamp(0.86 + 0.06 * st.clim_match, 0.1, 0.98)
    end

    pt_viability = DecisionAnalysis.PayoffTable(actions, state_names, Q_viability)
    pt_apparent_pit = DecisionAnalysis.PayoffTable(actions, state_names, Q_apparent_pit)
    pt_colony = DecisionAnalysis.PayoffTable(actions, state_names, R_colony)
    pt_roost_safe = DecisionAnalysis.PayoffTable(actions, state_names, R_roost_safe)

    function _case27_prior(p_true_ben::Float64, p_hi_pit::Float64, p_match::Float64)
        w = Vector{Float64}(undef, length(state_meta))
        for (j, st) in enumerate(state_meta)
            w1 = st.true_ben > 0.15 ? p_true_ben : (1.0 - p_true_ben)
            w2 = st.pit_bias > 0.15 ? p_hi_pit : (1.0 - p_hi_pit)
            w3 = st.clim_match > 0.6 ? p_match : (1.0 - p_match)
            w[j] = w1 * w2 * w3
        end
        return w ./ sum(w)
    end

    prior_base = _case27_prior(0.45, 0.45, 0.5)
    prior_precaut = _case27_prior(0.25, 0.68, 0.3)
    prior_opt = _case27_prior(0.75, 0.25, 0.72)

    belief_base = DecisionAnalysis.FiniteBelief(state_names, prior_base)
    credal = DecisionAnalysis.CredalSet(state_names, [prior_base, prior_precaut, prior_opt])

    dp_viability = DecisionAnalysis.DecisionProblem(
        pt_viability, belief_base; baseline = :no_probiotic_intervention
    )
    dp_credal = DecisionAnalysis.DecisionProblem(
        pt_viability, credal; baseline = :no_probiotic_intervention
    )

    meu_res = DecisionAnalysis.decide(dp_viability, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = _require_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp_viability))
    evppi_ctx = Float64(DecisionAnalysis.evppi(dp_viability, part_ctx))
    evppi_pit = Float64(DecisionAnalysis.evppi(dp_viability, part_pit))
    evppi_clim = Float64(DecisionAnalysis.evppi(dp_viability, part_clim))
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal; rule = DecisionAnalysis.GammaMaximin())

    # Active multi-mine blinded RCT with dual-antenna PIT recapture & microclimate loggers
    L_rct = Matrix{Float64}(undef, 8, 8)
    for s in 1:8, z in 1:8
        L_rct[z, s] = z == s ? 0.85 : (0.15 / 7.0)
    end
    exp_rct = DecisionAnalysis.Experiment(
        L_rct;
        signals = Symbol[Symbol(:rct_sig_, i) for i in 1:8],
        states = state_names,
        cost = 1.6
    )
    evsi_rct = Float64(DecisionAnalysis.evsi(dp_viability, exp_rct))
    enbs_rct = Float64(DecisionAnalysis.enbs(dp_viability, exp_rct))

    # Passive single-antenna PIT-tag return count proxy: strict Blackwell garbling of exp_rct
    G_single_pit = Float64[
        0.65 0.58 0.62 0.55 0.42 0.36 0.4 0.34;
        0.35 0.42 0.38 0.45 0.58 0.64 0.6 0.66
    ]
    exp_pit_proxy = DecisionAnalysis.garble(
        exp_rct, G_single_pit;
        signals = Symbol[:high_pit_return, :low_pit_return],
        cost = 0.3
    )

    resilience_audit = audit_resilience_side_effects(
        pt_apparent_pit,
        belief_base,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :true_colony_overwinter_viability,
                "Detection-corrected multi-mine overwinter colony survival margin",
                pt_colony;
                threshold = 0.72,
                min_prob = 0.75,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
            ResilienceGuardrail(
                :roost_microbiome_and_arousal_safety,
                "Protection against premature roost disturbance and skin-microbiome disruption",
                pt_roost_safe;
                threshold = 0.8,
                min_prob = 0.75,
                definition = EcologicalInterfaces.StructuralStabilityResilience()
            ),
        ];
        observable_name = :apparent_pit_return_kpi,
        baseline = :no_probiotic_intervention,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :single_antenna_pit_proxy,
                "Single-portal apparent PIT-tag return count proxy",
                exp_pit_proxy
            ),
            ProxyChannelSpec(
                :multi_mine_blinded_rct_dual_pit,
                "Multi-mine blinded RCT with dual-antenna CJS PIT recapture",
                exp_rct
            ),
        ],
        reference_experiment = exp_rct,
        primary_resilience_axis = :true_colony_overwinter_viability
    )

    metrics = Dict{Symbol, Float64}(
        :hoyt_free_treated_surv => s_free_tr,
        :hoyt_free_control_surv => s_free_ct,
        :hoyt_caged_treated_surv => s_cage_tr,
        :hoyt_caged_control_surv => s_cage_ct,
        :hoyt_free_rd => rd_free,
        :hoyt_caged_rd => rd_caged,
        :hoyt_context_interaction => context_interaction_obs,
        :cjs_treated_phi_hat => cjs_treat_fit.phi[1],
        :cjs_control_phi_hat => cjs_ctrl_fit.phi[1],
        :cjs_treated_p_hat => cjs_treat_fit.p[1],
        :detection_adj_free_tr_lo => adj_free_tr_lo,
        :detection_adj_free_tr_hi => adj_free_tr_hi,
        :detection_adj_free_ct_lo => adj_free_ct_lo,
        :detection_adj_free_ct_hi => adj_free_ct_hi,
        :mi_single_pit_bits => mi_single_pit,
        :mi_dual_pit_bits => mi_dual_pit,
        :causal_aipw_pooled_ate => aipw_pooled.estimate,
        :causal_manski_free_ate_lo => Float64(manski_free.ate_lower),
        :causal_manski_free_ate_hi => Float64(manski_free.ate_upper),
        :causal_bp_ate_lo => Float64(bp_wns.ate_lower),
        :causal_bp_ate_hi => Float64(bp_wns.ate_upper),
        :epi_r0_control => ngm_ctrl.r0,
        :epi_r0_caged_probiotic => ngm_caged.r0,
        :epi_r0_free_probiotic => ngm_free.r0,
        :epi_surv_control => surv_epi_ctrl,
        :epi_surv_caged_probiotic => surv_epi_caged,
        :epi_surv_free_probiotic => surv_epi_free,
        :epi_surv_free_cool_roost => surv_epi_free_cool,
        :epi_surv_free_mod_roost => surv_epi_free_mod,
        :probiotic_thermal_perf_roost => tm_roost.probiotic_performance,
        :sensitivity_sobol_s1_winter => sobol_wns.first_order[1],
        :sensitivity_sobol_st_context => sobol_wns.total_order[2],
        :sensitivity_has_priority_inversion =>
            sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :expected_utility_recommended => maximum(meu_res.scores),
        :expected_gain_over_baseline =>
            maximum(DecisionAnalysis.expected_gain_over_baseline(dp_viability)),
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
        :evppi_context_effect => evppi_ctx,
        :evppi_pit_detection_bias => evppi_pit,
        :evppi_microclimate_match => evppi_clim,
        :evsi_multi_mine_rct => evsi_rct,
        :enbs_multi_mine_rct => enbs_rct,
        :robust_evpi_gamma_maximin => Float64(rob_evpi.value),
        :robust_evpi_lower => Float64(rob_evpi.lower),
        :robust_evpi_upper => Float64(rob_evpi.upper),
        :causal_trial_design_evpi => causal_trial_voi.evpi,
        :sensitivity_mc_evpi => sens_vs_voi.evpi,
    )

    stages = (;
        scenario = sc,
        monitoring = (;
            cjs_treat_sim, cjs_ctrl_sim, cjs_treat_fit, cjs_ctrl_fit,
            ch_single_pit, ch_dual_pit, mi_single_pit, mi_dual_pit, exp_dual_pit,
        ),
        causal_trial = (;
            aipw_pooled, manski_free, bp_wns, causal_trial_voi,
        ),
        epidemiology = (;
            pd_tpc, pf_tpc, tm_roost,
            epi_ctrl, epi_caged_tr, epi_free_tr,
            ngm_ctrl, ngm_caged, ngm_free,
            sim_ctrl, sim_caged, sim_free,
        ),
        sensitivity = (; sobol_wns, prcc_wns, sens_vs_voi, dp_mc),
        decision = (;
            payoff_viability = pt_viability,
            payoff_apparent_pit = pt_apparent_pit,
            problem_viability = dp_viability,
            credal_problem = dp_credal,
            meu_res, gamma_res, regret_res, exp_rct, exp_pit_proxy, rob_evpi,
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end

_register_case_study!(:wns_probiotic_field_trial, wns_probiotic_field_trial_spec)
