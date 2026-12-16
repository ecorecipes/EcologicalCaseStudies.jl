# ==============================================================================
# Case Study 29: Global Terrestrial Restoration — Mean Biodiversity Gains,
# Variability Reduction & Persistent Reference Gaps (Atkinson et al. 2022)
# ==============================================================================

"""
    restoration_mean_variability_spec() -> CaseStudySpec

Return the audited `:published` provenance specification for Case Study 29
(`29_restoration_mean_variability`), anchored in Atkinson et al. (2022,
*Ecology Letters* 25(7):1725–1737, `10.1111/ele.14025`), a global meta-analysis of
83 terrestrial ecosystem restoration studies comparing restored sites against both
degraded and intact reference baselines across mean biodiversity (lnRR) and
biodiversity variability (lnCVR).

Relative to degraded ecosystems, restoration increased mean biodiversity by +20%
(`lnRR ≈ +0.182`) and reduced biodiversity variability (CV) by −14%
(`lnCVR ≈ −0.151`); yet relative to intact reference ecosystems, restored sites
still exhibited −13% lower mean biodiversity (`lnRR ≈ −0.139`) and +20% higher
variability (`lnCVR ≈ +0.182`), and those reference gaps persisted across
restoration age.

All 14 literature parameters, evidence grades, verified BibTeX keys, and 5 explicit
knowledge gaps are validated via [`verify_provenance`](@ref).
"""
function restoration_mean_variability_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :restoration_meta_study_count,
            "Number of terrestrial restoration studies synthesised in the global mean-and-variability meta-analysis",
            83.0, 83.0, 83.0, "studies",
            :meta_analysis,
            ["Atkinson2022"],
            "Global terrestrial ecosystem restoration synthesis (Atkinson et al. 2022, Ecology Letters)",
            "Atkinson et al. (2022) compiled 83 terrestrial restoration studies reporting both mean biodiversity and spatial/temporal dispersion against degraded and reference baselines.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :mean_biodiv_gain_vs_degraded_lnrr,
            "Log response ratio (lnRR) of mean biodiversity in restored versus degraded terrestrial sites",
            0.1823, 0.1100, 0.2550, "lnRR",
            :meta_analysis,
            ["Atkinson2022", "Hedges1999"],
            "Global terrestrial restoration meta-analysis (restored vs. degraded; Atkinson et al. 2022)",
            "Corresponds to a +20% average gain in mean biodiversity relative to degraded sites (exp(0.1823) = 1.20), though between-site heterogeneity yields wide site-level prediction intervals.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :variability_change_vs_degraded_lncvr,
            "Log coefficient-of-variation ratio (lnCVR) of biodiversity in restored versus degraded sites",
            -0.1508, -0.2550, -0.0480, "lnCVR",
            :meta_analysis,
            ["Atkinson2022", "NakagawaSantos2012"],
            "Global terrestrial restoration meta-analysis (restored vs. degraded; Atkinson et al. 2022)",
            "Corresponds to a −14% average reduction in biodiversity CV relative to degraded sites (exp(-0.1508) = 0.86), indicating partial stabilisation of ecological outcomes.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :mean_biodiv_gap_vs_reference_lnrr,
            "Log response ratio (lnRR) of mean biodiversity in restored versus intact reference ecosystems",
            -0.1393, -0.2200, -0.0580, "lnRR",
            :meta_analysis,
            ["Atkinson2022", "Hedges1999"],
            "Global terrestrial restoration meta-analysis (restored vs. intact reference; Atkinson et al. 2022)",
            "Corresponds to a −13% persistent mean biodiversity shortfall relative to intact reference ecosystems (exp(-0.1393) = 0.87).";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :variability_excess_vs_reference_lncvr,
            "Log coefficient-of-variation ratio (lnCVR) of biodiversity in restored versus intact reference sites",
            0.1823, 0.0650, 0.3050, "lnCVR",
            :meta_analysis,
            ["Atkinson2022", "NakagawaSantos2012"],
            "Global terrestrial restoration meta-analysis (restored vs. intact reference; Atkinson et al. 2022)",
            "Corresponds to +20% higher biodiversity variability (CV) in restored sites relative to intact reference ecosystems (exp(0.1823) = 1.20).";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :between_study_tau_mean_lnrr,
            "Between-study heterogeneity standard deviation (tau) for restoration mean biodiversity lnRR",
            0.31, 0.18, 0.48, "lnRR",
            :meta_analysis,
            ["Atkinson2022", "IntHout2016", "NakagawaSantos2012"],
            "Multilevel random-effects restoration synthesis (Atkinson et al. 2022)",
            "Substantial ecological heterogeneity causes 95% site-level prediction intervals (IntHout et al. 2016) to span zero even when grand-mean CIs are strictly positive.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :between_study_tau_var_lncvr,
            "Between-study heterogeneity standard deviation (tau) for restoration biodiversity variability lnCVR",
            0.36, 0.20, 0.55, "lnCVR",
            :meta_analysis,
            ["Atkinson2022", "IntHout2016", "PustejovskyTipton2018"],
            "Multilevel random-effects variability synthesis (Atkinson et al. 2022)",
            "Site-to-site dispersion in biodiversity variability responses is at least as heterogeneous as mean responses, requiring cluster-robust CR2 inference.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :restoration_age_closure_slope,
            "Annual rate of change in restored-vs-reference biodiversity gap per year of restoration age",
            0.0018, -0.0055, 0.0095, "lnRR yr^-1",
            :meta_analysis,
            ["Atkinson2022"],
            "Restoration age meta-regression across terrestrial chronosequences (Atkinson et al. 2022)",
            "Near-zero slope demonstrates that reference gaps in both mean biodiversity and variability persist across restoration age rather than closing automatically with time.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :taxonomic_group_response_spread,
            "Cross-taxon standard deviation of restoration lnRR across plants, invertebrates, and vertebrates",
            0.14, 0.04, 0.28, "lnRR",
            :meta_analysis,
            ["Atkinson2022", "Hill1973", "Jost2007"],
            "Multi-taxon terrestrial restoration synthesis (plants, invertebrates, vertebrates)",
            "Vascular plants and fast-colonising generalists often recover mean richness faster than specialised invertebrates and higher trophic guilds.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :reference_baseline_definition_shift,
            "Sensitivity of estimated reference gap (lnRR) to historical versus contemporary intact reference choice",
            -0.10, -0.24, 0.04, "lnRR",
            :knowledge_gap,
            ["Atkinson2022", "NewmanPeresNeto2026", "IPBES2022"],
            "Choice of ecological reference baseline across heterogeneous landscape matrices",
            "Contemporary 'intact' reference remnants are often partially degraded relative to historical baselines, shifting perceived restoration closure.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :active_multiguild_cv_reduction_gap,
            "Additional lnCVR variability reduction from active multi-guild / microhabitat-buffered restoration vs. passive recovery",
            -0.13, -0.28, 0.02, "lnCVR",
            :knowledge_gap,
            ["Atkinson2022", "Christie2019", "Baselga2010"],
            "Comparative active versus passive terrestrial restoration variability trials",
            "Whether active multi-guild seeding and spatial microhabitat buffering reliably suppress site-level CV below passive regeneration remains poorly constrained.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :multidecadal_asymptote_ceiling_gap,
            "Long-term (>50 yr) asymptotic restored-vs-reference biodiversity shortfall under legacy land-use degradation",
            -0.11, -0.25, -0.01, "lnRR",
            :knowledge_gap,
            ["Atkinson2022", "Runge2011"],
            "Long-term terrestrial secondary succession and restoration trajectories (>50 yr)",
            "Most primary restoration studies span <30 years, leaving open whether soil and dispersal legacies impose a permanent biodiversity and stability ceiling.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :publication_selection_bias_proxy,
            "Small-study / selective-reporting upward bias in published restoration lnRR syntheses",
            0.055, 0.000, 0.150, "lnRR",
            :proxy_taxon,
            ["VeveaHedges1995", "NakagawaSantos2012", "Christie2019"],
            "Proxy domain: ecological and conservation meta-analytic publication-bias benchmarks",
            "Monitored via Egger regression, Begg rank test, Duval-Tweedie trim-and-fill, and Vevea-Hedges step selection models.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Selective-reporting magnitude anchored to cross-disciplinary ecology meta-research benchmarks."
        ),
        LiteratureParameter(
            :sms_variability_guardrail_confidence,
            "Safe Minimum Standard confidence level (1 - alpha) protecting biodiversity stability and reference closure",
            0.75, 0.55, 0.95, "probability",
            :expert_elicitation,
            ["Bishop1978", "RockafellarUryasev2000", "Rist2014", "Canessa2015"],
            "Precautionary restoration governance and biodiversity offsetting frameworks",
            "Prevents restoration portfolios from trading away intact reference ecosystems or accepting volatile outcomes solely to maximise mean richness gain over degraded land.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_reference_baseline_definition,
            :reference_baseline_definition_shift,
            "The choice of intact reference benchmark (historical pristine versus contemporary remnant) substantially shifts estimated restoration closure in both mean and variability.",
            "Using degraded-adjacent remnants as reference baselines can overstate restoration equivalence and encourage unwarranted biodiversity offsetting of intact ecosystems.",
            "Propagated across the 8-state decision problem, 3-conception ConceptionSet, and sensitivity-vs-VOI analysis.",
            "Standardised paired multi-reference monitoring networks benchmarking restored plots against both local remnants and minimally disturbed regional intact baselines.",
            :high;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.1
        ),
        KnowledgeGap(
            :gap_active_variability_suppression,
            :active_multiguild_cv_reduction_gap,
            "It remains empirically uncertain how much active multi-guild restoration and microhabitat heterogeneity reduce spatial/temporal biodiversity CV compared with fast-canopy or passive interventions.",
            "Determines whether higher up-front restoration investment reliably closes the +20% variability excess relative to intact reference sites.",
            "Evaluated via EVPPI on variability-suppression states, BiodiversityMetrics multi-replicate CV profiles, and EVSI/ENBS of replicated multi-site trials.",
            "Replicated Before-After-Control-Impact (MBACI) trials reporting both mean Hill diversity (q=0,1,2) and spatial/temporal CV across active and passive treatments.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.6
        ),
        KnowledgeGap(
            :gap_multidecadal_recovery_asymptote,
            :multidecadal_asymptote_ceiling_gap,
            "Because reference gaps in mean biodiversity (−13%) and variability (+20%) persist across observed restoration ages, whether multi-decadal trajectories eventually close or plateau permanently is unknown.",
            "Directly governs the balance between preserving existing intact reference habitat versus relying on restoration offsets to replace lost ecosystems.",
            "Tested via age meta-regression in EcologicalMetaAnalysis, persistent-gap vs. slow-convergence states in DecisionAnalysis, and CredalSet robust EVPI.",
            "Long-term (>40 yr) resampled restoration chronosequences paired with soil-legacy and dispersal-limitation diagnostics.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.0
        ),
        KnowledgeGap(
            :gap_mean_only_kpi_proxy_blindness,
            :observational_proxy,
            "Tracking only mean species richness gain relative to degraded baselines is a Blackwell garbling that conceals persistent variability excess (+20% CV) and intact-reference deficits (−13% mean).",
            "Causes restoration programmes to favour fast-canopy single-guild plantings that boost headline richness while leaving ecosystems more volatile and far from reference condition.",
            "Quantified via audit_resilience_side_effects Blackwell deficiency and is_garbling against replicated mean + CV + reference monitoring.",
            "Mandatory dual-moment (mean and CV) and dual-baseline (degraded and intact reference) reporting in all restoration evaluation protocols.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.2
        ),
        KnowledgeGap(
            :gap_endpoint_conception_pluralism,
            :governance_value_frame,
            "Optimising mean biodiversity gain over degraded sites, minimising biodiversity variability (CV), and closing intact-reference gaps represent distinct substantive conservation conceptions that rank portfolios differently.",
            "Single-endpoint optimisation masks normative and operational disagreement across restoration funding schemes and offsetting policies.",
            "Analysed explicitly via DecisionAnalysis.ConceptionSet, conception_audit, and EcologicalSensitivity.decision_flip_attribution.",
            "Multi-criteria restoration charters requiring explicit disclosure of baseline (degraded vs. reference) and distributional moment (mean vs. CV) targets.",
            :high;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.8
        ),
    ]

    summary = "Empirical global terrestrial restoration meta-analysis benchmark (Atkinson et al. 2022, Ecology Letters 25:1725-1737, 83 studies): runs EcologicalMetaAnalysis (REML+HKSJ, site-level prediction intervals, multilevel CR2, Egger/Begg/trim-and-fill/selection publication-bias checks, and restoration-age meta-regression) separately for mean biodiversity (lnRR) and biodiversity variability (lnCVR) against both degraded (+20% mean, -14% CV) and intact reference (-13% mean, +20% CV) baselines; couples BiodiversityMetrics multi-replicate Hill/evenness/beta-diversity and CV diagnostics, EcologicalSensitivity sensitivity-vs-VOI separation of site heterogeneity from reference/age/taxonomic uncertainty, DecisionAnalysis multi-endpoint ConceptionSet and EVPI/EVPPI/EVSI portfolio selection, and ResilienceSideEffectAudit exposing why mean-only KPIs breach variability and intact-reference guardrails."

    return CaseStudySpec(
        :restoration_mean_variability,
        "29_restoration_mean_variability",
        "Global Terrestrial Restoration: Mean Biodiversity, Variability & Persistent Reference Gaps (Atkinson et al. 2022)",
        "Restored terrestrial ecosystems benchmarked against degraded and intact reference baselines across plants, invertebrates, and vertebrates",
        "Global terrestrial biomes (83 restoration studies synthesised in Atkinson et al. 2022)",
        String[],
        [
            :EcologicalMetaAnalysis,
            :BiodiversityMetrics,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :HiGHS,
        ],
        Symbol[],
        params,
        gaps,
        [
            "Atkinson2022",
            "Hedges1999",
            "NakagawaSantos2012",
            "IntHout2016",
            "PustejovskyTipton2018",
            "VeveaHedges1995",
            "Hill1973",
            "Jost2007",
            "Baselga2010",
            "ChaoJost2012",
            "NewmanPeresNeto2026",
            "Saltelli2010",
            "StrongOakleyBrennan2014",
            "Runge2011",
            "Canessa2015",
            "Bishop1978",
            "RockafellarUryasev2000",
            "Rist2014",
            "Christie2019",
            "IPBES2022",
        ],
        summary,
        :published
    )
end

_register_case_study!(
    :restoration_mean_variability,
    restoration_mean_variability_spec
)

"""
    restoration_mean_variability_scenario(; n_panel_studies=24, guardrail_min_prob=0.75,
        n_sensitivity_samples=160, seed=2026) -> NamedTuple

Construct the deterministic, literature-grounded parameter scenario for Case Study 29
(`29_restoration_mean_variability`), anchored to Atkinson et al. (2022, *Ecology Letters*
25:1725–1737).
"""
function restoration_mean_variability_scenario(;
        n_panel_studies::Int = 24,
        guardrail_min_prob::Real = 0.75,
        n_sensitivity_samples::Int = 160,
        seed::Integer = 2026
    )
    spec = restoration_mean_variability_spec()
    return (;
        spec,
        n_panel_studies = Int(n_panel_studies),
        guardrail_min_prob = Float64(guardrail_min_prob),
        n_sensitivity_samples = Int(n_sensitivity_samples),
        seed = Int(seed),
    )
end

# Exact Nakagawa et al. (2015) small-sample bias-corrected log coefficient-of-variation
# ratio (lnCVR) and delta-method sampling variance used in Atkinson et al. (2022).
function _case29_calc_lncvr(
        m1::Vector{Float64}, sd1::Vector{Float64}, n1::Vector{Int},
        m2::Vector{Float64}, sd2::Vector{Float64}, n2::Vector{Int}
    )
    k = length(m1)
    yi = Vector{Float64}(undef, k)
    vi = Vector{Float64}(undef, k)
    @inbounds for i in 1:k
        cv1 = sd1[i] / m1[i]
        cv2 = sd2[i] / m2[i]
        yi[i] = log(cv1 / cv2) + 0.5 / (n1[i] - 1) - 0.5 / (n2[i] - 1)
        vi[i] = (cv1^2) / n1[i] + 0.5 / (n1[i] - 1) +
            (cv2^2) / n2[i] + 0.5 / (n2[i] - 1)
    end
    return yi, vi
end

function _case29_run_meta_block(
        yi::Vector{Float64}, vi::Vector{Float64},
        clusters::Vector{String}, labels::Vector{String};
        sel_alt::Symbol = :greater
    )
    meta = EcologicalMetaAnalysis.fit_meta_analysis(
        yi, vi; method = :REML, hksj = true, level = 0.95, study_labels = labels
    )
    pi_site = EcologicalMetaAnalysis.prediction_interval(
        meta; level = 0.95, method = :hts
    )
    ml = EcologicalMetaAnalysis.fit_multilevel_meta(
        yi, vi, clusters; method = :REML, level = 0.95, study_labels = labels
    )
    cr2 = EcologicalMetaAnalysis.robust_variance_cr2(ml, clusters; level = 0.95)
    eg = EcologicalMetaAnalysis.egger_test(meta)
    bg = EcologicalMetaAnalysis.begg_rank_test(meta)
    tf = EcologicalMetaAnalysis.trim_and_fill(meta)
    sel = EcologicalMetaAnalysis.selection_model(
        meta; steps = Float64[0.025], alternative = sel_alt, level = 0.95
    )
    pct_change = 100.0 * (exp(meta.mu) - 1.0)
    return (;
        meta, prediction_interval = pi_site, multilevel = ml, cr2,
        egger = eg, begg = bg, trim_and_fill = tf, selection = sel,
        pct_change,
    )
end

"""
    run_restoration_mean_variability(; seed=2026, kwargs...) -> CaseStudyResult

Execute the full Case Study 29 (`29_restoration_mean_variability`) pipeline:

1. `EcologicalMetaAnalysis`: Stratified 24-study terrestrial restoration panel calibrated
   to Atkinson et al. (2022, *Ecology Letters* 25:1725–1737), running REML+HKSJ,
   site-level prediction intervals (`prediction_interval`), multilevel CR2 cluster-robust
   inference, Egger/Begg/trim-and-fill/Vevea-Hedges bias diagnostics, and restoration-age
   `fit_meta_regression` separately for all four empirical contrasts:
   - Mean biodiversity vs. degraded (`lnRR ≈ +0.182`, +20%)
   - Biodiversity variability vs. degraded (`lnCVR ≈ −0.151`, −14%)
   - Mean biodiversity vs. intact reference (`lnRR ≈ −0.139`, −13%)
   - Biodiversity variability vs. intact reference (`lnCVR ≈ +0.182`, +20%)
2. `BiodiversityMetrics`: Multi-replicate site abundance matrices comparing `:degraded`,
   `:restored_mean_focused`, `:restored_stabilizing`, and `:intact_reference` across
   Hill numbers (`q = 0, 1, 2`), Pielou evenness, Jost `alpha_beta_gamma`,
   `baselga_multisite`, and cross-site biodiversity CV.
3. `EcologicalSensitivity`: `compare_sensitivity_vs_voi` separating aleatory site-level
   heterogeneity from epistemic restoration-age persistence, reference definition,
   taxonomic dispersion, and active variability-suppression effects.
4. `DecisionAnalysis`: Multi-endpoint `ConceptionSet` (`:mean_gain_vs_degraded`,
   `:variability_suppression`, `:close_reference_gap`) with `conception_audit` and
   `decision_flip_attribution`, proving that optimizing mean biodiversity vs. minimizing
   variability vs. closing reference gaps favors distinct restoration portfolios, plus
   composite `DecisionProblem` (`MaxExpectedUtility`, `GammaMaximin`, `MinimaxRegret`,
   `evpi`, per-gap `evppi`, `evsi` / `enbs`, and `robust_evpi`).
5. `audit_resilience_side_effects`: Contrasts observable mean richness gain vs. degraded
   against latent variability-stability and intact-reference closure guardrails, exposing
   the Blackwell deficiency of mean-richness-only monitoring.

All stochastic stages use deterministic seeded `Xoshiro` streams derived from `seed`.
"""
function run_restoration_mean_variability(; seed::Integer = 2026, kwargs...)
    sc = restoration_mean_variability_scenario(; seed, kwargs...)
    spec = sc.spec

    lnrr_deg_target = parameter_value(spec, :mean_biodiv_gain_vs_degraded_lnrr)
    lncvr_deg_target = parameter_value(spec, :variability_change_vs_degraded_lncvr)
    lnrr_ref_target = parameter_value(spec, :mean_biodiv_gap_vs_reference_lnrr)
    lncvr_ref_target = parameter_value(spec, :variability_excess_vs_reference_lncvr)
    tau_mean = parameter_value(spec, :between_study_tau_mean_lnrr)
    tau_var = parameter_value(spec, :between_study_tau_var_lncvr)

    # ==========================================================================
    # Stage 1: EcologicalMetaAnalysis — 4 Contrasts (Mean lnRR & Variability lnCVR
    #          vs. Degraded and vs. Intact Reference) + Age Meta-Regression
    # ==========================================================================
    rng_meta = Random.Xoshiro(UInt64(seed) + 301)
    k = sc.n_panel_studies
    taxa_pool = String[
        "forest_plants", "grassland_plants", "invertebrates", "vertebrates",
    ]
    clusters = String[taxa_pool[mod1(i, 4)] for i in 1:k]
    labels = String["$(clusters[i])_study_$i" for i in 1:k]
    # Restoration ages spanning 3 to 45 years
    ages_yr = Float64[3.0 + 42.0 * (i - 1) / max(k - 1, 1) for i in 1:k]

    # Sample sizes typical of terrestrial restoration field studies (n = 8..28 plots)
    n_rest = Int[10 + mod(3 * i, 18) for i in 1:k]
    n_deg = Int[10 + mod(5 * i, 16) for i in 1:k]
    n_ref = Int[10 + mod(7 * i, 16) for i in 1:k]

    # Generate zero-mean centred study-level heterogeneity draws so the panel hits
    # Atkinson et al. (2022) empirical targets cleanly with realistic high I^2!
    z_m_deg = randn(rng_meta, k); z_m_deg .-= Statistics.mean(z_m_deg)
    z_m_ref = randn(rng_meta, k); z_m_ref .-= Statistics.mean(z_m_ref)
    z_v_deg = randn(rng_meta, k); z_v_deg .-= Statistics.mean(z_v_deg)
    z_v_ref = randn(rng_meta, k); z_v_ref .-= Statistics.mean(z_v_ref)

    # Taxonomic offsets (plants slightly stronger mean gain, invertebrates/vertebrates slower)
    taxon_off = Float64[
        clusters[i] == "forest_plants" ? 0.05 :
        (clusters[i] == "grassland_plants" ? 0.03 :
        (clusters[i] == "invertebrates" ? -0.04 : -0.04))
            for i in 1:k
    ]
    age_c = ages_yr .- Statistics.mean(ages_yr)

    # Construct restored, degraded, and reference group means & SDs
    m_deg = Float64[18.0 + 2.5 * mod(i, 4) for i in 1:k]
    cv_deg = Float64[0.44 + 0.03 * mod(i, 3) for i in 1:k]
    sd_deg = m_deg .* cv_deg

    # Restored vs. Degraded: +20% mean (lnRR ~ +0.182), -14% CV (lnCVR ~ -0.151)
    lnrr_deg_true = Float64[
        lnrr_deg_target - 0.018 + taxon_off[i] + 0.0012 * age_c[i] + 0.78 * tau_mean * z_m_deg[i]
            for i in 1:k
    ]
    lncvr_deg_true = Float64[
        lncvr_deg_target + 0.032 - 0.5 * taxon_off[i] + 0.78 * tau_var * z_v_deg[i]
            for i in 1:k
    ]
    m_rest = Float64[m_deg[i] * exp(lnrr_deg_true[i]) for i in 1:k]
    cv_rest = Float64[clamp(cv_deg[i] * exp(lncvr_deg_true[i]), 0.10, 0.95) for i in 1:k]
    sd_rest = m_rest .* cv_rest

    # Intact Reference vs. Restored: restored has -13% mean (lnRR ~ -0.139) and +20% CV (lnCVR ~ +0.182)
    # Near-zero age slope so reference gaps persist across restoration age!
    lnrr_ref_true = Float64[
        lnrr_ref_target - 0.012 + 0.5 * taxon_off[i] + 0.0015 * age_c[i] + 0.74 * tau_mean * z_m_ref[i]
            for i in 1:k
    ]
    lncvr_ref_true = Float64[
        lncvr_ref_target - 0.004 - 0.4 * taxon_off[i] - 0.0010 * age_c[i] + 0.74 * tau_var * z_v_ref[i]
            for i in 1:k
    ]
    m_ref = Float64[m_rest[i] * exp(-lnrr_ref_true[i]) for i in 1:k]
    cv_ref = Float64[clamp(cv_rest[i] * exp(-lncvr_ref_true[i]), 0.08, 0.85) for i in 1:k]
    sd_ref = m_ref .* cv_ref

    # Exact Hedges (1999) escalc(:lnRR) for mean biodiversity contrasts
    es_mean_vs_deg = EcologicalMetaAnalysis.escalc(
        :lnRR; m1 = m_rest, sd1 = sd_rest, n1 = n_rest,
        m2 = m_deg, sd2 = sd_deg, n2 = n_deg, study_labels = labels
    )
    es_mean_vs_ref = EcologicalMetaAnalysis.escalc(
        :lnRR; m1 = m_rest, sd1 = sd_rest, n1 = n_rest,
        m2 = m_ref, sd2 = sd_ref, n2 = n_ref, study_labels = labels
    )
    geary_rest = EcologicalMetaAnalysis.geary_check(m_rest, sd_rest, n_rest)

    # Exact Nakagawa (2015) lnCVR effect sizes & sampling variances
    yi_cvr_deg, vi_cvr_deg = _case29_calc_lncvr(m_rest, sd_rest, n_rest, m_deg, sd_deg, n_deg)
    yi_cvr_ref, vi_cvr_ref = _case29_calc_lncvr(m_rest, sd_rest, n_rest, m_ref, sd_ref, n_ref)

    meta_mean_vs_deg = _case29_run_meta_block(
        es_mean_vs_deg.yi, es_mean_vs_deg.vi, clusters, labels; sel_alt = :greater
    )
    meta_var_vs_deg = _case29_run_meta_block(
        yi_cvr_deg, vi_cvr_deg, clusters, labels; sel_alt = :less
    )
    meta_mean_vs_ref = _case29_run_meta_block(
        es_mean_vs_ref.yi, es_mean_vs_ref.vi, clusters, labels; sel_alt = :less
    )
    meta_var_vs_ref = _case29_run_meta_block(
        yi_cvr_ref, vi_cvr_ref, clusters, labels; sel_alt = :greater
    )

    # Restoration-age meta-regressions testing persistence of reference gaps
    age_reg_mean_ref = EcologicalMetaAnalysis.fit_meta_regression(
        es_mean_vs_ref.yi, es_mean_vs_ref.vi, reshape(ages_yr, k, 1);
        method = :REML, hksj = true, moderator_names = ["restoration_age_yr"],
        study_labels = labels
    )
    age_reg_var_ref = EcologicalMetaAnalysis.fit_meta_regression(
        yi_cvr_ref, vi_cvr_ref, reshape(ages_yr, k, 1);
        method = :REML, hksj = true, moderator_names = ["restoration_age_yr"],
        study_labels = labels
    )

    # ==========================================================================
    # Stage 2: BiodiversityMetrics — Mean Richness vs. Evenness & Cross-Site CV
    # ==========================================================================
    # 6 replicate plots × 12 terrestrial species across 4 ecosystem conditions:
    # - degraded: low richness, uneven, high spatial CV
    # - restored_mean_focused: fast-canopy / generalist planting boosts mean richness
    #   +20% over degraded, but retains high cross-site CV and skewed dominance!
    # - restored_stabilizing: active multi-guild + microhabitat buffering reduces CV
    #   and improves evenness while narrowing reference shortfall
    # - intact_reference: highest mean Hill diversity (q=0,1,2), highest evenness, lowest CV
    comm_degraded = Float64[
        28 12  4  1  0  0  1  0  0  0  0  0;
        14  3  1  0  0  0  0  0  0  0  0  0;
        34 16  6  3  2  1  0  1  0  0  0  0;
        18  5  2  0  0  0  0  0  0  0  0  0;
        30 14  5  2  1  0  0  0  1  0  0  0;
        12  2  1  0  0  0  0  0  0  0  0  0
    ]
    comm_mean_focused = Float64[
        42 18  7  3  2  1  1  1  0  0  0  0;
        15  4  2  1  0  0  0  0  0  0  0  0;
        48 22 10  5  3  2  2  1  1  1  0  0;
        20  6  2  1  1  0  0  0  0  0  0  0;
        44 20  8  4  2  2  1  1  1  0  0  0;
        16  5  1  1  0  0  0  0  0  0  0  0
    ]
    comm_stabilizing = Float64[
        18 14 11  9  7  5  4  3  2  1  0  0;
        16 13 10  8  6  5  3  2  1  0  0  0;
        20 15 12  9  7  6  4  3  2  1  1  0;
        17 13 11  8  6  4  3  2  2  0  0  0;
        19 14 11  9  7  5  4  3  1  1  0  0;
        16 12 10  7  6  5  3  2  1  1  0  0
    ]
    comm_reference = Float64[
        16 15 13 12 11  9  8  7  6  5  4  3;
        15 14 13 11 10  9  8  7  6  4  4  2;
        17 15 14 12 10  9  8  7  5  5  3  3;
        16 14 13 12 11  8  8  6  6  5  4  2;
        15 15 12 11 10  9  7  7  6  5  4  3;
        16 14 13 11 11  9  8  6  5  4  4  3
    ]

    function _summarise_comm(M::Matrix{Float64})
        n_rep = size(M, 1)
        q0 = Float64[BiodiversityMetrics.hill_number(vec(M[r, :]), 0.0) for r in 1:n_rep]
        q1 = Float64[BiodiversityMetrics.hill_number(vec(M[r, :]), 1.0) for r in 1:n_rep]
        q2 = Float64[BiodiversityMetrics.hill_number(vec(M[r, :]), 2.0) for r in 1:n_rep]
        ev = Float64[BiodiversityMetrics.pielou_evenness(vec(M[r, :])) for r in 1:n_rep]
        abg = BiodiversityMetrics.alpha_beta_gamma(M, 1.0)
        bm = BiodiversityMetrics.baselga_multisite(M .> 0.0; family = :sorensen)
        mean_q0 = Statistics.mean(q0)
        mean_q1 = Statistics.mean(q1)
        mean_q2 = Statistics.mean(q2)
        cv_q0 = Statistics.std(q0) / mean_q0
        cv_q1 = Statistics.std(q1) / mean_q1
        return (;
            q0, q1, q2, evenness = ev,
            mean_q0, mean_q1, mean_q2,
            mean_evenness = Statistics.mean(ev),
            cv_q0, cv_q1,
            alpha_beta_gamma = abg,
            baselga = bm,
        )
    end

    biodiv_degraded = _summarise_comm(comm_degraded)
    biodiv_mean_focused = _summarise_comm(comm_mean_focused)
    biodiv_stabilizing = _summarise_comm(comm_stabilizing)
    biodiv_reference = _summarise_comm(comm_reference)

    # ==========================================================================
    # Stage 3: EcologicalSensitivity — Sensitivity-vs-VOI Across Restoration Age,
    #          Reference Definition, Taxonomic Group & Site Heterogeneity
    # ==========================================================================
    rng_sens = Random.Xoshiro(UInt64(seed) + 302)
    nsamp = sc.n_sensitivity_samples
    u_ref_shift = -0.22 .+ 0.24 .* rand(rng_sens, nsamp)     # reference baseline definition shift
    u_age_slope = -0.004 .+ 0.012 .* rand(rng_sens, nsamp)   # age-closure slope
    u_cv_active = -0.26 .+ 0.26 .* rand(rng_sens, nsamp)     # active CV reduction effect
    u_taxon_gap = 0.04 .+ 0.24 .* rand(rng_sens, nsamp)      # multi-taxon lag
    v_site_het = tau_mean .* randn(rng_sens, nsamp)          # aleatory site heterogeneity

    actions = Symbol[
        :passive_regeneration,
        :fast_canopy_mean_focused,
        :heterogeneity_buffered_restoration,
        :protect_intact_and_buffered_restoration,
    ]
    Q_sens = Matrix{Float64}(undef, 4, nsamp)
    y_focal_site_lnrr = Vector{Float64}(undef, nsamp)
    for s in 1:nsamp
        rs = u_ref_shift[s]
        ag = u_age_slope[s]
        cva = u_cv_active[s]
        tx = u_taxon_gap[s]
        sh = v_site_het[s]

        # Focal site-level restored biodiversity outcome is dominated by aleatory site
        # heterogeneity, whereas portfolio choice flips on active CV effect & reference shift!
        y_focal_site_lnrr[s] = lnrr_deg_target + sh + 15.0 * ag - 0.35 * tx

        Q_sens[1, s] = 48.0 + 18.0 * sh + 120.0 * ag - 14.0 * tx
        Q_sens[2, s] = 56.0 + 19.0 * sh + 60.0 * ag + 28.0 * rs - 20.0 * tx
        Q_sens[3, s] = 62.0 + 17.0 * sh - 48.0 * cva + 14.0 * rs - 12.0 * tx
        Q_sens[4, s] = 69.0 + 16.0 * sh - 32.0 * cva - 26.0 * rs - 6.0 * tx
    end

    u_nt = (;
        reference_definition_shift = u_ref_shift,
        restoration_age_slope = u_age_slope,
        active_cv_suppression = u_cv_active,
        taxonomic_lag = u_taxon_gap,
    )
    v_nt = (; site_heterogeneity = v_site_het)
    sb_sens = DecisionAnalysis.SampleBelief(u_nt)
    pt_sens = DecisionAnalysis.PayoffTable(
        actions, DecisionAnalysis.state_labels(sb_sens), Q_sens
    )
    dp_sens = DecisionAnalysis.DecisionProblem(
        pt_sens, sb_sens; baseline = :passive_regeneration
    )
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_sens, u_nt, y_focal_site_lnrr;
        v_samples = v_nt,
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Random.Xoshiro(UInt64(seed) + 303)
    )

    # ==========================================================================
    # Stage 4: DecisionAnalysis — Multi-Endpoint ConceptionSet & Portfolio VOI
    # ==========================================================================
    # 8 states crossing:
    #   reference definition: strict_historical vs contemporary_remnant
    #   age trajectory:       persistent_gap vs slow_convergence
    #   taxonomic scope:      multitrophic vs plants_only
    ref_levels = ((:strictRef, true), (:remnantRef, false))
    age_levels = ((:persistGap, true), (:slowClose, false))
    tax_levels = ((:multiTax, true), (:plantDom, false))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_ref = Symbol[]
    part_age = Symbol[]
    part_tax = Symbol[]

    for (rl, is_strict) in ref_levels, (al, is_pers) in age_levels, (tl, is_multi) in tax_levels
        sname = Symbol(rl, :_, al, :_, tl)
        push!(state_names, sname)
        push!(
            state_meta,
            (; name = sname, strict_ref = is_strict, persistent = is_pers, multitrophic = is_multi)
        )
        push!(part_ref, rl)
        push!(part_age, al)
        push!(part_tax, tl)
    end

    # Three rival restoration conceptions:
    #   1. Q_mean_deg: maximise mean biodiversity gain vs. degraded (favors :fast_canopy_mean_focused!)
    #   2. Q_var_stab: minimise biodiversity CV / maximise stability (favors :heterogeneity_buffered_restoration!)
    #   3. Q_ref_close: close intact-reference mean + CV gap (favors :protect_intact_and_buffered_restoration!)
    # Plus composite decision payoff Q_comp balancing mean, stability, reference closure & cost.
    Q_mean_deg = Matrix{Float64}(undef, 4, 8)
    Q_var_stab = Matrix{Float64}(undef, 4, 8)
    Q_ref_close = Matrix{Float64}(undef, 4, 8)
    Q_comp = Matrix{Float64}(undef, 4, 8)

    for (j, st) in enumerate(state_meta)
        sr = st.strict_ref
        pg = st.persistent
        mt = st.multitrophic

        # Action 1: :passive_regeneration
        Q_mean_deg[1, j] = 52.0 - (pg ? 4.0 : 0.0) - (mt ? 4.0 : 0.0)
        Q_var_stab[1, j] = 0.56 - (pg ? 0.05 : 0.0) - (mt ? 0.04 : 0.0)
        Q_ref_close[1, j] = 0.52 - (sr ? 0.07 : 0.0) - (pg ? 0.06 : 0.0)
        Q_comp[1, j] = 51.0 - (pg ? 5.0 : 0.0) - (sr ? 4.0 : 0.0) - (mt ? 3.5 : 0.0)

        # Action 2: :fast_canopy_mean_focused (wins observable mean-gain vs. degraded, but high CV & poor reference closure!)
        Q_mean_deg[2, j] = 81.5 - (mt ? 3.0 : 0.0) - (pg ? 1.5 : 0.0)
        Q_var_stab[2, j] = 0.48 - (mt ? 0.06 : 0.0) - (pg ? 0.05 : 0.0)
        Q_ref_close[2, j] = 0.46 - (sr ? 0.09 : 0.0) - (pg ? 0.07 : 0.0)
        Q_comp[2, j] = 64.0 - (sr ? 11.0 : 0.0) - (pg ? 9.5 : 0.0) - (mt ? 8.0 : 0.0)

        # Action 3: :heterogeneity_buffered_restoration (wins variability suppression;
        # wins composite when reference is contemporary remnant and gap closes over time!)
        Q_mean_deg[3, j] = 73.0 - (mt ? 1.5 : 0.0) - (pg ? 1.0 : 0.0)
        Q_var_stab[3, j] = 0.86 - (mt ? 0.03 : 0.0) - (pg ? 0.03 : 0.0)
        Q_ref_close[3, j] = 0.72 - (sr ? 0.08 : 0.0) - (pg ? 0.06 : 0.0)
        Q_comp[3, j] = 81.0 - (sr ? 11.5 : 0.0) - (pg ? 9.5 : 0.0) - (mt ? 3.0 : 0.0)

        # Action 4: :protect_intact_and_buffered_restoration (wins intact-reference closure &
        # composite whenever strict historical reference or persistent gap holds!)
        Q_mean_deg[4, j] = 71.0 - (mt ? 1.0 : 0.0)
        Q_var_stab[4, j] = 0.83 - (mt ? 0.02 : 0.0) - (pg ? 0.02 : 0.0)
        Q_ref_close[4, j] = 0.91 - (sr ? 0.03 : 0.0) - (pg ? 0.02 : 0.0)
        Q_comp[4, j] = 79.5 - (sr ? 2.0 : 0.0) - (pg ? 1.5 : 0.0) - (mt ? 2.0 : 0.0) -
            (!sr && !pg ? 9.5 : 0.0)
    end

    # Scale stability & reference tables for ConceptionSet comparison alongside mean gain
    pt_c_mean = DecisionAnalysis.PayoffTable(actions, state_names, Q_mean_deg)
    pt_c_var = DecisionAnalysis.PayoffTable(actions, state_names, 100.0 .* Q_var_stab)
    pt_c_ref = DecisionAnalysis.PayoffTable(actions, state_names, 100.0 .* Q_ref_close)
    conception_set = DecisionAnalysis.ConceptionSet(
        (;
            mean_gain_vs_degraded = pt_c_mean,
            variability_suppression = pt_c_var,
            close_reference_gap = pt_c_ref,
        );
        layers = Symbol[:substantive, :substantive, :substantive]
    )

    prior_base = Float64[0.24, 0.14, 0.10, 0.07, 0.18, 0.11, 0.09, 0.07]
    prior_precautionary = Float64[0.36, 0.16, 0.12, 0.06, 0.14, 0.07, 0.05, 0.04]
    prior_optimistic = Float64[0.08, 0.10, 0.14, 0.16, 0.10, 0.12, 0.14, 0.16]

    belief_base = DecisionAnalysis.FiniteBelief(state_names, prior_base)
    conc_audit = DecisionAnalysis.conception_audit(conception_set, belief_base)
    flip_attr = EcologicalSensitivity.decision_flip_attribution(conception_set, belief_base)

    pt_comp = DecisionAnalysis.PayoffTable(actions, state_names, Q_comp)
    dp = DecisionAnalysis.DecisionProblem(
        pt_comp, belief_base; baseline = :passive_regeneration
    )
    credal = DecisionAnalysis.CredalSet(
        state_names, [prior_base, prior_precautionary, prior_optimistic]
    )
    dp_credal = DecisionAnalysis.DecisionProblem(
        pt_comp, credal; baseline = :passive_regeneration
    )

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = _require_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_ref = Float64(DecisionAnalysis.evppi(dp, part_ref))
    evppi_age = Float64(DecisionAnalysis.evppi(dp, part_age))
    evppi_tax = Float64(DecisionAnalysis.evppi(dp, part_tax))
    rob_evpi = DecisionAnalysis.robust_evpi(
        dp_credal; rule = DecisionAnalysis.GammaMaximin()
    )

    # Paired replicated mean + CV + intact-reference monitoring study (4 signals: ref × age)
    L_mon = zeros(Float64, 4, 8)
    for (j, st) in enumerate(state_meta)
        true_sig = (st.strict_ref ? 0 : 2) + (st.persistent ? 0 : 1) + 1
        for z in 1:4
            L_mon[z, j] = (z == true_sig) ? 0.81 : 0.06333333333333334
        end
    end
    exp_full_mon = DecisionAnalysis.Experiment(
        L_mon;
        signals = Symbol[
            :strict_persistent, :strict_closing,
            :remnant_persistent, :remnant_closing,
        ],
        states = state_names,
        cost = 0.45
    )
    evsi_mon = Float64(DecisionAnalysis.evsi(dp, exp_full_mon))
    enbs_mon = Float64(DecisionAnalysis.enbs(dp, exp_full_mon))

    # ==========================================================================
    # Stage 5: ResilienceSideEffectAudit — Mean-Richness KPI vs. Latent
    #          Variability-Stability & Intact-Reference Closure Guardrails
    # ==========================================================================
    pt_var_guard = DecisionAnalysis.PayoffTable(actions, state_names, Q_var_stab)
    pt_ref_guard = DecisionAnalysis.PayoffTable(actions, state_names, Q_ref_close)

    # Mean-richness-only monitoring is a strict Blackwell garbling of full dual-moment
    # (mean + CV) and dual-baseline (degraded + intact reference) monitoring
    G_mean_only = Float64[
        0.58 0.56 0.46 0.44;
        0.42 0.44 0.54 0.56
    ]
    exp_mean_only = DecisionAnalysis.garble(
        exp_full_mon, G_mean_only;
        signals = Symbol[:mean_richness_up, :mean_richness_flat]
    )

    resilience_audit = audit_resilience_side_effects(
        pt_c_mean,
        belief_base,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :variability_stability_margin,
                "Biodiversity temporal/spatial invariability (low CV) safety margin",
                pt_var_guard;
                threshold = 0.72,
                min_prob = sc.guardrail_min_prob,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
            ResilienceGuardrail(
                :intact_reference_closure,
                "Proximity of restored community to intact reference mean and CV",
                pt_ref_guard;
                threshold = 0.76,
                min_prob = sc.guardrail_min_prob,
                definition = EcologicalInterfaces.AsymptoticResilience()
            ),
        ];
        observable_name = :mean_biodiversity_gain_vs_degraded,
        baseline = :passive_regeneration,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :mean_richness_only_survey,
                "Mean species richness vs. degraded baseline only (omits CV and reference)",
                exp_mean_only
            ),
            ProxyChannelSpec(
                :dual_moment_reference_monitoring,
                "Replicated mean + CV monitoring against degraded and intact reference baselines",
                exp_full_mon
            ),
        ],
        reference_experiment = exp_full_mon,
        primary_resilience_axis = :variability_stability_margin
    )

    metrics = Dict{Symbol, Float64}(
        :meta_mean_vs_degraded_lnrr => meta_mean_vs_deg.meta.mu,
        :meta_mean_vs_degraded_pct => meta_mean_vs_deg.pct_change,
        :meta_mean_vs_degraded_I2 => meta_mean_vs_deg.meta.I2,
        :meta_mean_vs_degraded_pi_width =>
            meta_mean_vs_deg.prediction_interval.upper -
            meta_mean_vs_deg.prediction_interval.lower,
        :meta_var_vs_degraded_lncvr => meta_var_vs_deg.meta.mu,
        :meta_var_vs_degraded_pct => meta_var_vs_deg.pct_change,
        :meta_mean_vs_reference_lnrr => meta_mean_vs_ref.meta.mu,
        :meta_mean_vs_reference_pct => meta_mean_vs_ref.pct_change,
        :meta_var_vs_reference_lncvr => meta_var_vs_ref.meta.mu,
        :meta_var_vs_reference_pct => meta_var_vs_ref.pct_change,
        :meta_age_slope_mean_ref => age_reg_mean_ref.beta[2],
        :meta_age_slope_var_ref => age_reg_var_ref.beta[2],
        :meta_egger_pval_mean_deg => meta_mean_vs_deg.egger.pval,
        :biodiv_mean_q0_degraded => biodiv_degraded.mean_q0,
        :biodiv_mean_q0_mean_focused => biodiv_mean_focused.mean_q0,
        :biodiv_mean_q0_stabilizing => biodiv_stabilizing.mean_q0,
        :biodiv_mean_q0_reference => biodiv_reference.mean_q0,
        :biodiv_cv_q0_mean_focused => biodiv_mean_focused.cv_q0,
        :biodiv_cv_q0_stabilizing => biodiv_stabilizing.cv_q0,
        :biodiv_cv_q0_reference => biodiv_reference.cv_q0,
        :biodiv_evenness_mean_focused => biodiv_mean_focused.mean_evenness,
        :biodiv_evenness_reference => biodiv_reference.mean_evenness,
        :sens_voi_kendall_tau => Float64(sens_vs_voi.kendall_tau),
        :sens_voi_has_inversion => sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :conception_post_info_consensus => Float64(conc_audit.post_info_consensus_prob),
        :conception_normative_flip_share => Float64(flip_attr.normative_flip_share),
        :conception_epistemic_flip_share => Float64(flip_attr.epistemic_flip_share),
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
        :evppi_reference_definition => evppi_ref,
        :evppi_age_persistence => evppi_age,
        :evppi_taxonomic_scope => evppi_tax,
        :evsi_dual_moment_monitoring => evsi_mon,
        :enbs_dual_moment_monitoring => enbs_mon,
        :robust_evpi_gamma_maximin => Float64(rob_evpi.value),
        :robust_evpi_lower => Float64(rob_evpi.lower),
        :robust_evpi_upper => Float64(rob_evpi.upper)
    )

    stages = (;
        meta_analysis = (;
            labels,
            clusters,
            ages_yr,
            geary_rest,
            es_mean_vs_deg,
            es_mean_vs_ref,
            mean_vs_degraded = meta_mean_vs_deg,
            var_vs_degraded = meta_var_vs_deg,
            mean_vs_reference = meta_mean_vs_ref,
            var_vs_reference = meta_var_vs_ref,
            age_reg_mean_ref,
            age_reg_var_ref,
        ),
        biodiversity_endpoints = (;
            degraded = biodiv_degraded,
            restored_mean_focused = biodiv_mean_focused,
            restored_stabilizing = biodiv_stabilizing,
            intact_reference = biodiv_reference,
        ),
        sensitivity_voi = (;
            sample_problem = dp_sens,
            comparison = sens_vs_voi,
        ),
        decision_and_conceptions = (;
            conception_set,
            conception_audit = conc_audit,
            decision_flip_attribution = flip_attr,
            payoff_table = pt_comp,
            problem = dp,
            credal_problem = dp_credal,
            meu_res,
            gamma_res,
            regret_res,
            exp_full_mon,
            rob_evpi,
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end
