# Case Study 16: End-to-End Causal, Meta-Analytic, Quantitative-Genetic &
# Value-of-Information Synthesis Across UK Accelerated Adaptation Programmes
#
# Flagship Wave 7 synthesis uniting all 5 new pure-MIT packages (`ModelProvenance`,
# `EcologicalMetaAnalysis`, `EcologicalCausalInference`, `AssistedAdaptationDesign`,
# `EcologicalSensitivity`) with `ExpertElicitation`, `SocioEcologicalGames`,
# `AdaptiveManagement`, `EffectivePopulationSize`, `ResilienceCore`, and `DecisionAnalysis`
# across UK peatlands (FutureMoss), coastal dunes (Marram), upland lochs (AquaAdapt), and
# statutory portfolio governance (TA3-TA5), culminating in live Lean 4.30 exact-rational
# verification of `"guardrail-certificate/1"`, `"voi-certificate/1"`, and
# `"robust-voi-certificate/1"`.

"""
    causal_meta_voi_synthesis_spec() -> CaseStudySpec

Return the complete literature-backed [`CaseStudySpec`](@ref) for Flagship Case Study 16
(`:causal_meta_voi_synthesis`): an end-to-end UK multi-ecosystem restoration and
accelerated-adaptation synthesis spanning peatlands (`FutureMoss`), coastal dunes
(`Marram`), upland lochs (`AquaAdapt`), and statutory portfolio governance (`TA3–TA5`).

Demonstrates the complete eight-class `ModelProvenance.EvidenceLedger` typology — covering
all five parametric evidence grades (`:empirical`, `:meta_analysis`, `:proxy_taxon`,
`:expert_elicitation`, `:knowledge_gap`), all four knowledge-gap classes (`:parametric`,
`:structural`, `:observational_proxy`, `:governance_value_frame`), and orthogonal aleatory
vs. epistemic uncertainty tags (`:aleatory`, `:epistemic`, `:mixed`) — with every citation
key verified against `vignettes/references.bib`.
"""
function causal_meta_voi_synthesis_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :peatland_wtd_ghg_slope,
            "Net peatland GHG abatement per 10 cm water-table rise",
            3.0, 2.2, 4.1, "t CO2e ha^-1 yr^-1 (10 cm)^-1",
            :meta_analysis,
            ["Evans2021", "Hedges1999", "NakagawaSantos2012"],
            "Eddy-covariance synthesis across UK and temperate managed peatlands (Evans2021)",
            "Anchors the UK peatland restoration cluster; site-level heterogeneity drives wide prediction intervals around the grand mean.";
            uncertainty_axis = :mixed,
            transfer_bias_note = "Heterogeneous hydrology across degraded blanket bogs inflates site-level prediction variance (IntHout2016)."
        ),
        LiteratureParameter(
            :sphagnum_plug_shortterm_survival,
            "Short-term micropropagated Sphagnum plug establishment survival",
            0.94, 0.72, 0.99, "proportion",
            :empirical,
            ["Caporn2018", "Keane2025b"],
            "UK upland degraded blanket-bog micropropagation field trials (Caporn2018)",
            "Directly measured 1-3 year establishment survival under favourable rewetting; does not measure multi-decadal drought persistence.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :dune_marram_root_shear_gain,
            "Fractional shear-strength enhancement from marram rhizome reinforcement",
            0.42, 0.22, 0.68, "dimensionless",
            :empirical,
            ["DeBattisti2020", "Reijers2019", "VanDerPutten1993"],
            "Temperate European foredune marram grass biomechanical and clonal trials",
            "Empirically measured dune-stabilisation gain offset by plant-soil nematode feedbacks when burial slows.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :charr_lake_warming_rate,
            "Observed summer surface warming pace of northern temperate lakes",
            0.34, 0.18, 0.56, "degC decade^-1",
            :meta_analysis,
            ["OReilly2015", "Winfield2010", "Elliott2010"],
            "Global and UK lake-warming synthesis across Arctic charr catchments",
            "Sets the directional thermal selection velocity confronting glacial-relict Scottish loch lineages.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :meta_site_heterogeneity_tau,
            "Between-site true effect-size heterogeneity SD (lnRR scale)",
            0.32, 0.15, 0.55, "lnRR",
            :meta_analysis,
            ["NakagawaSantos2012", "IntHout2016", "PustejovskyTipton2018"],
            "Ecological meta-analysis synthesis of multi-site restoration heterogeneity",
            "High ecological heterogeneity causes 95% site prediction intervals to cross zero even when the grand mean CI is strictly positive.";
            uncertainty_axis = :mixed,
            transfer_bias_note = "Clustered site-within-ecosystem measurements require multilevel REML and CR2 small-sample inference."
        ),
        LiteratureParameter(
            :lab_to_wild_transfer_bias,
            "Directional shrinkage from glasshouse/hatchery trials to wild UK sites",
            -0.18, -0.38, -0.04, "lnRR",
            :knowledge_gap,
            ["Falconer1952", "Debes2021", "Turetsky2025", "VeveaHedges1995"],
            "Unmeasured cross-ecosystem external-validity gap for novel UK adaptation trials",
            "Captures combined G x E attenuation, field multi-stressor exposure, and selective reporting between controlled assays and wild deployments.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Downward directional transfer bias applied via ProxyTransferModel and stress-tested in credal VOI."
        ),
        LiteratureParameter(
            :salmonid_thermal_h2_proxy,
            "Controlled-environment salmonid thermal tolerance narrow-sense heritability",
            0.41, 0.18, 0.48, "dimensionless",
            :proxy_taxon,
            ["Perry2005", "Debes2021", "Kruuk2004"],
            "Proxy taxon: Oncorhynchus mykiss and Salmo salar thermal-tolerance families",
            "Directly measured in sister salmonids; wild Scottish charr and Sphagnum intraspecific heritabilities remain unmeasured.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Controlled-environment heritability typically exceeds wild field heritability due to elevated environmental variance."
        ),
        LiteratureParameter(
            :wild_intraspecific_h2_gap,
            "Realised wild narrow-sense heritability for UK adaptive restoration traits",
            0.26, 0.05, 0.52, "dimensionless",
            :knowledge_gap,
            ["Turetsky2025", "Kruuk2004", "Bulmer1971", "BurgerLynch1995"],
            "Unmeasured wild UK Sphagnum drought and Arctic charr thermal h^2",
            "Controls both multi-generation Bulmer selection gain and whether phenotyping trials earn positive ENBS.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :gxe_captive_wild_corr,
            "Genetic correlation (r_G) between captive/glasshouse and wild performance",
            0.62, 0.25, 0.88, "dimensionless",
            :proxy_taxon,
            ["Falconer1952", "Debes2021", "KempthorneNordskog1959"],
            "Proxy domain: salmonid and agronomic cross-environment breeding trials",
            "Attenuates correlated wild response relative to captive selection gain and motivates Kempthorne-Nordskog restricted indices.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Warm-acclimation G x E re-ranking documented in Atlantic salmon (Debes2021) lowers r_G below 0.7."
        ),
        LiteratureParameter(
            :f2_outbreeding_epistasis,
            "Additive-by-additive coadapted epistasis (aa) driving F2 hybrid breakdown",
            0.22, 0.04, 0.42, "fitness-units",
            :proxy_taxon,
            ["Lynch1991", "Gharrett1999", "Frankham2011"],
            "Proxy taxon: divergent postglacial pink salmon and plant line-cross studies",
            "Produces deceptive F1 heterosis masking severe F2 outbreeding depression when divergent lineages are crossed.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Magnitude depends strongly on divergence time (>500 yr) and environmental mismatch (Frankham2011)."
        ),
        LiteratureParameter(
            :ryman_laikre_donor_ne,
            "Effective size of narrow captive/cryopreserved donor cohort (N_ec)",
            20.0, 10.0, 60.0, "individuals",
            :empirical,
            ["RymanLaikre1991", "Christie2012", "Yoshizaki2019"],
            "Supportive-breeding salmonid and UK broodstock supplementation programmes",
            "Small donor effective sizes trigger severe Ryman-Laikre dilution unless paired with split-population wild refuges.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :baci_vs_ci_confounding_sd,
            "Unmeasured site-level confounding SD in observational Control-Impact monitoring",
            0.75, 0.25, 1.25, "effect-SD",
            :meta_analysis,
            ["Christie2019", "Underwood1994", "CallawaySantAnna2021", "Abadie2010"],
            "Global conservation study-design meta-analysis and quasi-experimental literature",
            "Creates substantial bias and Blackwell deficiency in non-randomised Control-Impact designs relative to MBACI, Synthetic Control, and RCTs.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :unmeasured_feedback_confounding,
            "Strength of unmeasured time-varying treatment-confounder feedback in field rollouts",
            0.45, 0.1, 0.85, "dimensionless",
            :knowledge_gap,
            ["HernanRobins2020", "BangRobins2005", "Pearl2009", "BalkePearl1997", "TianPearl2000", "CinelliHazlett2020", "VanderWeeleDing2017"],
            "Unmeasured reactive management targeting across UK multi-year restoration sites",
            "When managers re-treat still-degraded sites based on intermediate ecological status, naive regression suffers collider/overadjustment bias requiring longitudinal IPW or doubly robust ICE g-formula.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :ioannidis_underpowered_power,
            "Baseline statistical power of underpowered ecological field studies",
            0.22, 0.12, 0.45, "dimensionless",
            :proxy_taxon,
            ["Button2013", "Ioannidis2005", "Fraser2018", "VeveaHedges1995"],
            "Proxy domain: neuroscience, ecology/evolution QRP surveys, and meta-research",
            "Drives depressed Positive Predictive Value (PPV < 0.45) and winner's-curse inflation prior to preregistered TA4 protocols.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Cross-disciplinary median power proxy combined with ecological QRP prevalence from Fraser2018."
        ),
        LiteratureParameter(
            :goodhart_effort_substitution,
            "Multitask effort-substitution cross-cost (c_12) between observable KPI and latent resilience",
            0.65, 0.25, 0.88, "dimensionless",
            :knowledge_gap,
            ["HolmstromMilgrom1991", "Rist2014", "HollingMeffe1996", "Altman1999"],
            "Unmeasured institutional contracting response in UK accelerated-adaptation delivery",
            "High effort substitution causes KPI-focused performance contracts with deficient audits to divert effort out of latent resilience (coerced resilience).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :sms_guardrail_confidence,
            "Statutory Safe Minimum Standard chance-constraint confidence level (1 - alpha)",
            0.8, 0.6, 0.95, "dimensionless",
            :expert_elicitation,
            ["Bishop1978", "RockafellarUryasev2000", "IPBES2022", "Pascual2023", "Mace2014", "Runge2011", "Canessa2015"],
            "UK statutory conservation governance and TA5 plural value-frame scoping",
            "Operationalises precautionary safe-minimum-standard thresholds without collapsing latent resilience into an arbitrary scalar exchange rate.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :aleatory_climate_shock_sd,
            "Irreducible inter-annual UK extreme weather / drought anomaly SD",
            0.35, 0.15, 0.6, "utility-SD",
            :empirical,
            ["GallegoSala2010", "Saltelli2010", "Campolongo2007", "Song2016", "StrongOakleyBrennan2014"],
            "UK upland climate-anomaly series and global sensitivity-vs-VOI literature",
            "Shifts all restoration strategies simultaneously, creating a classic variance-sensitivity vs. Value-of-Information priority inversion.";
            uncertainty_axis = :aleatory
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_lab_to_wild_transfer,
            :lab_to_wild_transfer_bias,
            "Directional shrinkage and variance inflation between glasshouse/hatchery trials and heterogeneous UK field sites have not been calibrated jointly across ecosystems.",
            "Causes grand-mean meta-analytic CIs to overstate site-level success probability and understate site failure risk.",
            "Modelled via EcologicalMetaAnalysis REML+HKSJ prediction intervals, multilevel CR2 variance, Vevea-Hedges selection_model, and ProxyTransferModel.",
            "Multi-ecosystem paired glasshouse-to-field calibration network across peatland, dune, and upland loch sites.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.8
        ),
        KnowledgeGap(
            :gap_wild_intraspecific_h2,
            :wild_intraspecific_h2_gap,
            "Wild narrow-sense heritability (h^2) and G x E wild genetic correlations remain unmeasured for UK Sphagnum drought tolerance and glacial-relict Arctic charr thermal limits.",
            "Directly bounds Bulmer-eroded wild selection gain, restricted-index feasibility, and whether breeding outperforms habitat remediation.",
            "Modelled via AssistedAdaptationDesign SelectionProgramme, REML animal-model heritability estimation, PhenotypingStudy ENBS curve, and Stage 5 EVPPI.",
            "Replicated 20-family paternal half-sib / pedigree common-garden phenotyping trial in semi-natural UK field enclosures.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 3.2
        ),
        KnowledgeGap(
            :gap_feedback_confounding,
            :unmeasured_feedback_confounding,
            "Time-varying reactive re-treatment and unmeasured site confounding in non-randomised UK restoration monitoring remain unquantified.",
            "Biases naive observational evaluations and inflates false-reassurance rates when scaling interventions across catchments.",
            "Modelled via EcologicalCausalInference longitudinal IPW, Bang-Robins doubly robust ICE g-formula, Balke-Pearl rational bounds, MBACI/staggered-DiD/Synthetic Control, and Cinelli-Hazlett OVB sensitivity.",
            "Pre-registered staggered MBACI / encouragement RCT pilot with explicit compliance tracking and baseline covariate logging.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 3.6
        ),
        KnowledgeGap(
            :gap_passive_proxy_deficiency,
            :observational_proxy,
            "Routine passive restoration KPIs (short-term plug survival, fry counts, canopy cover) are Blackwell-deficient garblings of latent resilience and F2 genetic integrity.",
            "Degrades audit precision, lowers resilience EVSI, and triggers Goodhart effort diversion under performance contracting.",
            "Modelled via DecisionAnalysis deficiency / is_garbling, ResilienceSideEffectAudit, and SocioEcologicalGames goodhart_blackwell_audit.",
            "Paired active pulse-stress perturbation and genomic N_e / F2 parentage audits benchmarked against passive KPI dashboards.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.4
        ),
        KnowledgeGap(
            :gap_goodhart_contracting,
            :goodhart_effort_substitution,
            "The behavioural elasticity with which delivery teams reallocate effort from latent resilience to contracted headline KPIs has not been measured in UK nature-recovery schemes.",
            "High substitution c_12 turns strong KPI incentives into active coerced-resilience erosion unless paired with low-deficiency audits.",
            "Modelled via Holmstrom-Milgrom MultitaskAgencyGame, goodhart_blackwell_audit, and AdaptiveManagement GuardrailedCMDP.",
            "Randomised monitoring-contract audit pilot comparing KPI-only vs. guardrailed audit-linked restoration grants.",
            :medium;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.9
        ),
        KnowledgeGap(
            :gap_plural_value_frames,
            :governance_value_frame,
            "Stakeholder trade-offs across instrumental KPI delivery, intrinsic ecological resilience, and precautionary stewardship remain normatively contested across UK statutory bodies.",
            "Reverses optimal deployment rankings across value frames and determines whether studies remain ENBS-positive for all stakeholders.",
            "Modelled via DecisionAnalysis value_frame_voi, CredalSet robust_evpi, and exact-rational Lean 4.30 certificates.",
            "TA5 deliberative stakeholder charter workshops establishing shared Safe Minimum Standard floors and multi-frame research priorities.",
            :high;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.5
        ),
    ]

    return CaseStudySpec(
        :causal_meta_voi_synthesis,
        "16_causal_meta_voi_synthesis",
        "End-to-End Causal, Meta-Analytic, Quantitative-Genetic & VOI Synthesis Across UK Accelerated Adaptation",
        "Multi-ecosystem UK restoration & accelerated adaptation (peatlands, coastal dunes, upland lochs, statutory governance)",
        "United Kingdom (Scotland, Pennines, Wales, coastal foredunes, national portfolio)",
        [
            "ARIA Accelerated Adaptation (Flagship End-to-End Synthesis: TA1 FutureMoss / Marram / AquaAdapt x TA3 MERGE x TA4 Verification x TA5 Plural Governance)",
        ],
        [
            :ModelProvenance,
            :EcologicalMetaAnalysis,
            :EcologicalCausalInference,
            :AssistedAdaptationDesign,
            :EcologicalSensitivity,
            :ExpertElicitation,
            :EffectivePopulationSize,
            :SocioEcologicalGames,
            :AdaptiveManagement,
            :DecisionAnalysis,
            :HiGHS,
        ],
        [:CategoricalEcology],
        params,
        gaps,
        [
            "Evans2021",
            "Caporn2018",
            "Keane2025b",
            "GallegoSala2010",
            "Turetsky2025",
            "DeBattisti2020",
            "Reijers2019",
            "VanDerPutten1993",
            "OReilly2015",
            "Winfield2010",
            "Elliott2010",
            "Perry2005",
            "Debes2021",
            "Gharrett1999",
            "Frankham2011",
            "Christie2012",
            "Yoshizaki2019",
            "RymanLaikre1991",
            "BurgerLynch1995",
            "Christie2019",
            "Ioannidis2005",
            "Button2013",
            "Fraser2018",
            "IPBES2022",
            "Pascual2023",
            "Mace2014",
            "Bishop1978",
            "RockafellarUryasev2000",
            "Runge2011",
            "Canessa2015",
            "HollingMeffe1996",
            "Rist2014",
            "Hedges1999",
            "NakagawaSantos2012",
            "IntHout2016",
            "PustejovskyTipton2018",
            "VeveaHedges1995",
            "Pearl2009",
            "BalkePearl1997",
            "TianPearl2000",
            "HernanRobins2020",
            "BangRobins2005",
            "Underwood1994",
            "CallawaySantAnna2021",
            "Abadie2010",
            "CinelliHazlett2020",
            "VanderWeeleDing2017",
            "Bulmer1971",
            "Falconer1952",
            "KempthorneNordskog1959",
            "Lynch1991",
            "Kruuk2004",
            "Saltelli2010",
            "Campolongo2007",
            "Song2016",
            "StrongOakleyBrennan2014",
            "HolmstromMilgrom1991",
            "Altman1999",
        ],
        "Flagship end-to-end Wave 7 synthesis wiring ModelProvenance, EcologicalMetaAnalysis, EcologicalCausalInference, AssistedAdaptationDesign, EcologicalSensitivity, ExpertElicitation, SocioEcologicalGames, AdaptiveManagement, and DecisionAnalysis across UK peatlands, coastal dunes, upland lochs, and statutory governance, culminating in live Lean 4.30 verification of guardrail, VOI, and credal robust-VOI certificates."
    )
end

_register_case_study!(:causal_meta_voi_synthesis, causal_meta_voi_synthesis_spec)

"""
    causal_meta_voi_synthesis_scenario(; kwargs...) -> NamedTuple

Construct the deterministic, literature-grounded parameter scenario for Flagship Case Study
16 (`:causal_meta_voi_synthesis`), allowing keyword overrides for counterfactual stress
tests across meta-analytic transfer shrinkage, causal confounding, breeding intensity,
Goodhart effort substitution, and guardrail confidence floors.
"""
function causal_meta_voi_synthesis_scenario(;
        transfer_shift_lower::Real = -0.28,
        transfer_shift_upper::Real = -0.06,
        transfer_var_inflation::Real = 1.35,
        wild_h2::Real = 0.26,
        gxe_r_G_wild::Real = 0.62,
        wild_h2_ratio::Real = 0.72,
        donor_ne::Real = 20.0,
        wild_ne::Real = 180.0,
        truncation_fraction::Real = 0.2,
        n_breeding_generations::Int = 10,
        min_ne_ratio::Real = 0.6,
        goodhart_c12::Real = 0.65,
        guardrail_min_prob::Real = 0.8,
        n_longitudinal::Int = 1000,
        n_sobol::Int = 512
    )
    return (;
        transfer_shift_lower = Float64(transfer_shift_lower),
        transfer_shift_upper = Float64(transfer_shift_upper),
        transfer_var_inflation = Float64(transfer_var_inflation),
        wild_h2 = Float64(wild_h2),
        gxe_r_G_wild = Float64(gxe_r_G_wild),
        wild_h2_ratio = Float64(wild_h2_ratio),
        donor_ne = Float64(donor_ne),
        wild_ne = Float64(wild_ne),
        truncation_fraction = Float64(truncation_fraction),
        n_breeding_generations = Int(n_breeding_generations),
        min_ne_ratio = Float64(min_ne_ratio),
        goodhart_c12 = Float64(goodhart_c12),
        guardrail_min_prob = Float64(guardrail_min_prob),
        n_longitudinal = Int(n_longitudinal),
        n_sobol = Int(n_sobol),
    )
end

# ------------------------------------------------------------------------------
# Stage 2 Helper: EcologicalMetaAnalysis (REML+HKSJ, PI, Multilevel CR2, Transfer, SelModel)
# ------------------------------------------------------------------------------
function _case16_stage_meta(scen)
    # 12-study illustrative UK multi-ecosystem synthesis panel anchored to published ranges
    # across FutureMoss peatlands, Marram dunes, AquaAdapt lochs, and UK woodlands/wetlands.
    # Calibrated so the REML+HKSJ grand-mean CI is strictly positive (> 0) while high
    # between-site heterogeneity forces the 95% site prediction interval to cross zero!
    labels = String[
        "FlowCountry_Sphagnum", "Pennines_PeatPlug", "Wales_BlanketBog",
        "Norfolk_MarramDune", "Sefton_Foredune", "Wales_DuneStabilise",
        "Windermere_CharrRefuge", "Rannoch_ThermalStock", "Highland_LochRemed",
        "Woodland_PrimedOak", "Riparian_BeaverNFM", "Fenland_RewetPlot",
    ]
    clusters = String[
        "peatlands", "peatlands", "peatlands",
        "coastal_dunes", "coastal_dunes", "coastal_dunes",
        "upland_lochs", "upland_lochs", "upland_lochs",
        "woodlands_wetlands", "woodlands_wetlands", "woodlands_wetlands",
    ]
    m1 = Float64[1.72, 1.48, 0.94, 1.85, 1.56, 1.12, 1.62, 0.88, 1.45, 1.58, 1.68, 1.32]
    sd1 = Float64[0.34, 0.36, 0.3, 0.38, 0.34, 0.32, 0.35, 0.28, 0.33, 0.35, 0.38, 0.31]
    n1 = Int[24, 22, 18, 25, 20, 18, 20, 16, 22, 24, 20, 22]
    m2 = Float64[1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0]
    sd2 = Float64[0.24, 0.26, 0.25, 0.28, 0.26, 0.25, 0.25, 0.24, 0.26, 0.25, 0.27, 0.24]
    n2 = Int[24, 22, 18, 25, 20, 18, 20, 16, 22, 24, 20, 22]

    es = EcologicalMetaAnalysis.escalc(
        :lnRR; m1, sd1, n1, m2, sd2, n2, study_labels = labels
    )
    geary = EcologicalMetaAnalysis.geary_check(m1, sd1, n1)
    meta = EcologicalMetaAnalysis.fit_meta_analysis(
        es; method = :REML, hksj = true, level = 0.95
    )
    pi_site = EcologicalMetaAnalysis.prediction_interval(
        meta; level = 0.95, method = :hts
    )
    ml_meta = EcologicalMetaAnalysis.fit_multilevel_meta(
        es.yi, es.vi, clusters;
        method = :REML, level = 0.95, study_labels = labels
    )
    cr2 = EcologicalMetaAnalysis.robust_variance_cr2(ml_meta, clusters; level = 0.95)
    transfer = EcologicalMetaAnalysis.apply_proxy_transfer(
        meta, scen.transfer_shift_lower, scen.transfer_shift_upper;
        variance_inflation = scen.transfer_var_inflation,
        source_taxon = "UK controlled & pilot ecological restoration trials",
        target_taxon = "Heterogeneous operational UK field deployments",
        level = 0.95,
        notes = "Lab/pilot-to-field directional shrinkage and site-heterogeneity inflation"
    )
    transferred_param = EcologicalMetaAnalysis.to_literature_parameter(
        transfer,
        :uk_restoration_lnrr_transferred,
        "Transferred field restoration log response ratio (lnRR)",
        "lnRR",
        ["Hedges1999", "IntHout2016", "NakagawaSantos2012"],
        "Multi-ecosystem UK pilot trials"
    )
    sel = EcologicalMetaAnalysis.selection_model(
        meta; steps = Float64[0.025], alternative = :greater, level = 0.95
    )
    ppv_underpowered = EcologicalMetaAnalysis.ioannidis_ppv(0.5, 0.22, 0.05, 0.3)
    ppv_preregistered = EcologicalMetaAnalysis.ioannidis_ppv(0.5, 0.82, 0.05, 0.08)
    wc = EcologicalMetaAnalysis.winners_curse_shrinkage(0.38, 0.14; alpha = 0.05)
    rep_pow = EcologicalMetaAnalysis.replication_power(
        wc.shrunk_estimate, 0.14; tau2 = meta.tau2, alpha = 0.05
    )

    # Approximate site-level failure probability P(theta_new < 0) under predictive t distribution
    prob_site_negative = Float64(
        Distributions.cdf(
            Distributions.TDist(max(pi_site.df, 2.0)),
            -pi_site.estimate / max(pi_site.se_pred, 1.0e-9)
        )
    )

    return (;
        effect_sizes = es,
        clusters,
        geary_check = geary,
        meta_reml_hksj = meta,
        prediction_interval = pi_site,
        prob_site_negative,
        multilevel_meta = ml_meta,
        cr2_robust = cr2,
        proxy_transfer = transfer,
        transferred_parameter = transferred_param,
        selection_model = sel,
        ioannidis_ppv_underpowered = ppv_underpowered,
        ioannidis_ppv_preregistered = ppv_preregistered,
        winners_curse = wc,
        replication_power = rep_pow,
    )
end

# ------------------------------------------------------------------------------
# Stage 3 Helper: EcologicalCausalInference (Longitudinal, ADMG/ID, BP/PN, DiD/SC, VOI)
# ------------------------------------------------------------------------------
function _case16_stage_causal(scen, rng::Random.AbstractRNG)
    # 3a. Longitudinal Treatment-Confounder Feedback: L1 -> A1 -> L2 -> A2 -> Y
    #   True structural equations (exact linear-in-parameters DGP):
    #     L1 ~ N(0, 1) (baseline site degradation: higher = healthier)
    #     A1 ~ Bern(logistic(-0.5 * L1)) (degraded sites treated more often at stage 1)
    #     L2 = 0.65 * L1 + 1.40 * A1 + eps_L2   (A1 improves intermediate status L2!)
    #     A2 ~ Bern(logistic(-1.10 * L2 + 0.35 * A1)) (reactive follow-up on degraded sites!)
    #     Y  = 1.0 + 0.50 * L1 + 0.90 * A1 + 1.10 * L2 + 0.85 * A2 + eps_Y
    #   True causal effect of always_treat (A1=1, A2=1) vs never_treat (A1=0, A2=0):
    #     Direct A1 (0.90) + Indirect A1->L2->Y (1.40 * 1.10 = 1.54) + Direct A2 (0.85) = 3.29!
    #   Naive OLS adjusting for L2 blocks the mediated path A1->L2->Y (1.54), reporting ~1.75!
    N = scen.n_longitudinal
    L1 = randn(rng, N)
    p1 = Float64[1.0 / (1.0 + exp(0.5 * L1[i])) for i in 1:N]
    A1 = Float64[rand(rng) < p1[i] ? 1.0 : 0.0 for i in 1:N]
    L2 = 0.65 .* L1 .+ 1.4 .* A1 .+ 0.7 .* randn(rng, N)
    p2 = Float64[1.0 / (1.0 + exp(1.1 * L2[i] - 0.35 * A1[i])) for i in 1:N]
    A2 = Float64[rand(rng) < p2[i] ? 1.0 : 0.0 for i in 1:N]
    Y = 1.0 .+ 0.5 .* L1 .+ 0.9 .* A1 .+ 1.1 .* L2 .+ 0.85 .* A2 .+ 0.8 .* randn(rng, N)
    true_long_ate = 0.9 + 1.4 * 1.1 + 0.85

    # Naive regression Y ~ 1 + L1 + L2 + A1 + A2 (conditioned on post-treatment confounder L2!)
    X_naive = hcat(ones(Float64, N), L1, L2, A1, A2)
    beta_naive = X_naive \ Y
    naive_ols_ate = beta_naive[4] + beta_naive[5]

    ldata = EcologicalCausalInference.LongitudinalData(
        hcat(A1, A2),
        Matrix{Float64}[reshape(L1, N, 1), reshape(L2, N, 1)],
        Y
    )
    long_ipw = EcologicalCausalInference.fit_longitudinal_ipw(
        ldata; stabilized = true, msm_type = :additive
    )
    long_ice_dr = EcologicalCausalInference.fit_ice_gformula(
        ldata; regime_treated = :always_treat, regime_control = :never_treat,
        doubly_robust = true
    )
    # Dynamic adaptive regime: treat at stage 1 always; at stage 2 only if L2 < 0.8
    dyn_regime = (k, l_hist, a_hist) -> k == 1 ? 1.0 : (l_hist[2][1] < 0.8 ? 1.0 : 0.0)
    long_ice_dynamic = EcologicalCausalInference.fit_ice_gformula(
        ldata; regime_treated = dyn_regime, regime_control = :never_treat,
        doubly_robust = true
    )

    # 3b. Pearl ADMG + ID + Exact Rational Balke-Pearl IV Bounds + Tian-Pearl PN/PS/PNS
    admg_frontdoor = EcologicalCausalInference.ADMG(
        Symbol[:A, :M, :Y],
        Pair{Symbol, Symbol}[:A => :M, :M => :Y],
        Tuple{Symbol, Symbol}[(:A, :Y)]
    )
    id_frontdoor = EcologicalCausalInference.identify_causal_effect(
        admg_frontdoor, :A, :Y
    )
    admg_bow_iv = EcologicalCausalInference.ADMG(
        Symbol[:Z, :A, :Y],
        Pair{Symbol, Symbol}[:Z => :A, :A => :Y],
        Tuple{Symbol, Symbol}[(:A, :Y)]
    )
    id_bow_nonid = EcologicalCausalInference.identify_causal_effect(
        admg_bow_iv, :A, :Y
    )

    # Exact rational encouragement trial with field noncompliance (Z = grant offer, A = rewetting, Y = recovery):
    # P(Y=y, A=a | Z=0): p00_0=9/20, p01_0=3/20, p10_0=7/20, p11_0=1/20  (sum = 1)
    # P(Y=y, A=a | Z=1): p00_1=3/20, p01_1=1/10, p10_1=1/20, p11_1=7/10  (sum = 1)
    # Sharp Balke-Pearl bounds [3/20, 1/2] strictly tighten Robins-Manski natural bounds [3/20, 11/20]!
    bp_table_rat = (
        p00_0 = 9 // 20, p00_1 = 3 // 20,
        p01_0 = 3 // 20, p01_1 = 1 // 10,
        p10_0 = 7 // 20, p10_1 = 1 // 20,
        p11_0 = 1 // 20, p11_1 = 7 // 10,
    )
    bp_bounds = EcologicalCausalInference.balke_pearl_bounds(bp_table_rat)

    # Exact rational Tian-Pearl attribution for peatland summer die-off event:
    # X = 1 (drained bog), Y = 1 (Sphagnum carpet die-off during heatwave)
    # Observational joint P(X,Y): p00=9/20, p01=1/20, p10=1/10, p11=2/5 (sum = 1)
    # Interventional mesocosm: P(Y=1|do(X=1)) = 4/5, P(Y=1|do(X=0)) = 3/20
    poc_bounds = EcologicalCausalInference.probabilities_of_causation(
        9 // 20, 1 // 20, 1 // 10, 2 // 5;
        p_y1_do_x1 = 4 // 5, p_y1_do_x0 = 3 // 20, monotonic = false
    )
    poc_monotonic = EcologicalCausalInference.probabilities_of_causation(
        9 // 20, 1 // 20, 1 // 10, 2 // 5;
        p_y1_do_x1 = 4 // 5, p_y1_do_x0 = 3 // 20, monotonic = true
    )

    # 3c. Conservation Econometrics: Staggered Restoration Panel (MBACI vs Callaway-Sant'Anna)
    #     + Single Flagship Catchment Synthetic Control (Abadie et al. 2010)
    n_sites_panel = 24
    n_periods = 8
    unit_vec = Int[]
    time_vec = Int[]
    cohort_vec = Int[]
    treated_vec = Float64[]
    after_vec = Float64[]
    y_panel_vec = Float64[]
    cov_vec = Float64[]

    site_fe = 0.5 .* randn(rng, n_sites_panel)
    site_x = randn(rng, n_sites_panel)
    time_fe = Float64[0.0, 0.08, 0.14, 0.12, 0.18, 0.22, 0.25, 0.28]
    # Cohorts: sites 1..8 treated at t=4 (early), 9..16 treated at t=6 (late), 17..24 never treated
    true_staggered_effects = Float64[]
    for s in 1:n_sites_panel
        g = s <= 8 ? 4 : (s <= 16 ? 6 : 0)
        for t in 1:n_periods
            # Dynamic ecological maturation effect: grows with years since restoration
            eff = if g > 0 && t >= g
                0.45 + 0.18 * (t - g)
            else
                0.0
            end
            if g > 0 && t >= g
                push!(true_staggered_effects, eff)
            end
            y_st = 2.0 + site_fe[s] + 0.25 * site_x[s] + time_fe[t] + eff + 0.24 * randn(rng)
            push!(unit_vec, s)
            push!(time_vec, t)
            push!(cohort_vec, g)
            push!(treated_vec, g > 0 ? 1.0 : 0.0)
            push!(after_vec, (g > 0 && t >= g) ? 1.0 : 0.0)
            push!(y_panel_vec, y_st)
            push!(cov_vec, site_x[s])
        end
    end
    # Exact group-weighted Callaway-Sant'Anna target ATT:
    # cohort 4 (t=4..8 -> avg 0.45 + 0.18*[0,1,2,3,4] = 0.81), cohort 6 (t=6..8 -> avg 0.45 + 0.18*[0,1,2] = 0.63)
    true_cs_att = 0.5 * (0.81 + 0.63)

    # Clean MBACI on early-treated (cohort 4) vs never-treated controls (after = t >= 4)
    # alongside full staggered rollout Callaway-Sant'Anna DiD across all 24 sites!
    early_ctrl_idx = Int[i for i in eachindex(cohort_vec) if cohort_vec[i] == 4 || cohort_vec[i] == 0]
    y_mbaci = y_panel_vec[early_ctrl_idx]
    u_mbaci = unit_vec[early_ctrl_idx]
    t_mbaci = time_vec[early_ctrl_idx]
    tr_mbaci = Float64[cohort_vec[i] == 4 ? 1.0 : 0.0 for i in early_ctrl_idx]
    af_mbaci = Float64[time_vec[i] >= 4 ? 1.0 : 0.0 for i in early_ctrl_idx]
    true_mbaci_att = 0.81

    mbaci_res = EcologicalCausalInference.fit_mbaci(
        y_mbaci, u_mbaci, t_mbaci, tr_mbaci, af_mbaci;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 199,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )
    cs_res = EcologicalCausalInference.fit_staggered_did(
        y_panel_vec, unit_vec, time_vec, cohort_vec;
        control_group = :never_treated, est_method = :dr
    )

    # Synthetic Control for 1 flagship catchment + 10 donor catchments over T = 10 periods (pre = 1:5)
    T_sc = 10
    J_sc = 10
    pre_sc = collect(1:5)
    f1 = Float64[1.0, 1.2, 1.1, 1.4, 1.35, 1.5, 1.6, 1.55, 1.7, 1.75]
    f2 = Float64[0.5, 0.3, 0.7, 0.6, 0.9, 0.85, 1.0, 1.1, 0.95, 1.15]
    load1 = Float64[0.8, 1.1, 0.6, 1.3, 0.9, 1.0, 0.7, 1.2, 0.85, 1.05]
    load2 = Float64[0.7, 0.4, 1.0, 0.5, 0.8, 0.6, 0.9, 0.45, 0.75, 0.55]
    Y0_sc = Matrix{Float64}(undef, T_sc, J_sc)
    for j in 1:J_sc, t in 1:T_sc
        Y0_sc[t, j] = 1.5 + load1[j] * f1[t] + load2[j] * f2[t] + 0.06 * randn(rng)
    end
    w_true = Float64[0.35, 0.25, 0.2, 0.0, 0.2, 0.0, 0.0, 0.0, 0.0, 0.0]
    true_sc_att = 0.72
    y1_sc = Y0_sc * w_true .+ Float64[t <= 5 ? 0.0 : true_sc_att for t in 1:T_sc] .+
        0.05 .* randn(rng, T_sc)
    sc_res = EcologicalCausalInference.fit_synthetic_control(y1_sc, Y0_sc, pre_sc)
    sc_panel = hcat(y1_sc, Y0_sc)
    sc_placebo = EcologicalCausalInference.placebo_test(
        sc_panel, 1, pre_sc; kind = :in_space
    )

    # Confounding sensitivity: Cinelli-Hazlett OVB + VanderWeele-Ding E-value on MBACI
    df_mbaci = max(n_sites_panel - 2, 10)
    ovb_res = EcologicalCausalInference.ovb_sensitivity(
        mbaci_res.estimate, mbaci_res.se, df_mbaci; q = 1.0, alpha = 0.05
    )
    eval_res = EcologicalCausalInference.e_value(
        mbaci_res.estimate; se = mbaci_res.se, sd = 0.8, measure = :md
    )

    # Causal study-design VOI calibration into DecisionAnalysis
    dp_trial = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(
            Symbol[:scale_nationally, :adaptive_phased, :halt_deployment],
            Symbol[:high_benefit, :modest_benefit, :net_harm],
            Float64[
                84.0 18.0 -90.0;
                64.0 36.0 -18.0;
                0.0 6.0 12.0
            ]
        ),
        DecisionAnalysis.FiniteBelief(
            Symbol[:high_benefit, :modest_benefit, :net_harm],
            Float64[0.42, 0.33, 0.25]
        );
        baseline = :halt_deployment
    )
    state_effects = Float64[0.72, 0.16, -0.58]
    trial_designs = Symbol[:ci, :baci, :synthetic_control, :mbaci, :rct]
    trial_costs = Dict{Symbol, Float64}(
        :ci => 1.6,
        :baci => 3.4,
        :synthetic_control => 3.1,
        :mbaci => 4.2,
        :rct => 4.6,
    )
    causal_voi = EcologicalCausalInference.compare_causal_designs_voi(
        dp_trial, trial_designs, state_effects;
        costs = trial_costs,
        reference = :rct,
        sigma_noise = 0.55,
        n_sites = 12,
        n_pre = 4,
        n_post = 4,
        confounding_bias = 0.42,
        confounding_sd = 0.82,
        bins = 25,
        optimizer = HiGHS.Optimizer
    )
    trial_experiments = Dict{Symbol, DecisionAnalysis.Experiment}(
        d => EcologicalCausalInference.causal_design_experiment(
            d, state_effects;
            states = DecisionAnalysis.state_labels(dp_trial),
            sigma_noise = 0.55,
            n_sites = 12,
            n_pre = 4,
            n_post = 4,
            confounding_bias = 0.42,
            confounding_sd = 0.82,
            bins = 25,
            cost = trial_costs[d]
        ) for d in trial_designs
    )

    return (;
        true_longitudinal_ate = true_long_ate,
        naive_ols_ate,
        longitudinal_ipw = long_ipw,
        longitudinal_ice_dr = long_ice_dr,
        longitudinal_ice_dynamic = long_ice_dynamic,
        admg_frontdoor,
        id_frontdoor,
        admg_bow_iv,
        id_bow_nonid,
        balke_pearl_bounds = bp_bounds,
        probabilities_of_causation_bounds = poc_bounds,
        probabilities_of_causation_monotonic = poc_monotonic,
        true_mbaci_att,
        true_staggered_att = true_cs_att,
        mbaci = mbaci_res,
        staggered_did = cs_res,
        true_synthetic_control_att = true_sc_att,
        synthetic_control = sc_res,
        synthetic_control_placebo = sc_placebo,
        ovb_sensitivity = ovb_res,
        e_value = eval_res,
        trial_problem = dp_trial,
        trial_experiments,
        causal_design_voi = causal_voi,
    )
end

# ------------------------------------------------------------------------------
# Stage 4 Helper: AssistedAdaptationDesign (Bulmer+GxE, K-N Index, Lynch F1/F2, RL, REML+ENBS)
# ------------------------------------------------------------------------------
function _case16_stage_breeding(scen, rng::Random.AbstractRNG)
    # 3-trait assisted-adaptation breeding architecture:
    #   trait 1 = thermal/drought stress tolerance
    #   trait 2 = wild juvenile survival (antagonistically correlated with stress tolerance!)
    #   trait 3 = ecological competitiveness / recruitment vigour
    h2_captive = clamp(scen.wild_h2 / max(scen.wild_h2_ratio, 0.2), 0.15, 0.55)
    G_mat = Float64[
        h2_captive -0.08 0.04;
        -0.08 0.24 0.03;
        0.04 0.03 0.26
    ]
    P_mat = Float64[
        1.0 -0.05 0.08;
        -0.05 1.0 0.06;
        0.08 0.06 1.0
    ]
    econ_w = Float64[1.0, 0.15, 0.35]

    idx_unrestricted = AssistedAdaptationDesign.smith_hazel_index(G_mat, P_mat, econ_w)
    idx_restricted = AssistedAdaptationDesign.smith_hazel_index(
        G_mat, P_mat, econ_w; restricted_traits = [2]
    )

    prog_bulmer = AssistedAdaptationDesign.SelectionProgramme(
        G_mat, P_mat;
        trait_names = [:stress_tolerance, :wild_juvenile_survival, :ecological_competitiveness],
        economic_weights = econ_w,
        truncation_fraction = scen.truncation_fraction,
        n_generations = scen.n_breeding_generations,
        ne = scen.donor_ne,
        ploidy = 2,
        bulmer = true,
        r_G_wild = scen.gxe_r_G_wild,
        wild_h2_ratio = scen.wild_h2_ratio,
        target_traits = [1]
    )
    prog_no_bulmer = AssistedAdaptationDesign.SelectionProgramme(
        G_mat, P_mat;
        trait_names = [:stress_tolerance, :wild_juvenile_survival, :ecological_competitiveness],
        economic_weights = econ_w,
        truncation_fraction = scen.truncation_fraction,
        n_generations = scen.n_breeding_generations,
        ne = scen.donor_ne,
        ploidy = 2,
        bulmer = false,
        r_G_wild = scen.gxe_r_G_wild,
        wild_h2_ratio = scen.wild_h2_ratio,
        target_traits = [1]
    )
    prog_restricted = AssistedAdaptationDesign.SelectionProgramme(
        G_mat, P_mat;
        trait_names = [:stress_tolerance, :wild_juvenile_survival, :ecological_competitiveness],
        economic_weights = econ_w,
        restricted_traits = [2],
        truncation_fraction = scen.truncation_fraction,
        n_generations = scen.n_breeding_generations,
        ne = scen.donor_ne,
        ploidy = 2,
        bulmer = true,
        r_G_wild = scen.gxe_r_G_wild,
        wild_h2_ratio = scen.wild_h2_ratio,
        target_traits = [1]
    )

    traj_bulmer = AssistedAdaptationDesign.simulate_selection_response(prog_bulmer)
    traj_no_bulmer = AssistedAdaptationDesign.simulate_selection_response(prog_no_bulmer)
    traj_restricted = AssistedAdaptationDesign.simulate_selection_response(prog_restricted)

    # Lynch (1991) F1 heterosis vs F2 outbreeding breakdown across divergent UK lineages:
    # midparent = z0 + aa = 0.92; F1 = z0 + d + dd = 1.00 (+0.08 heterosis);
    # F2 = z0 + 0.5*d + 0.25*dd = 0.86 (-0.06 breakdown below midparent, -0.14 drop from F1!)
    lynch_model = AssistedAdaptationDesign.LynchEpistasisModel(
        0.7, 0.06, 0.34, 0.22, 0.0, -0.04; recombination_rate = 0.5
    )
    lynch_gens = Symbol[:P1, :P2, :F1, :F2, :BC1, :BC2, :F3]
    lynch_means = Dict{Symbol, Float64}(
        g => AssistedAdaptationDesign.hybrid_generation_mean(lynch_model, g)
            for g in lynch_gens
    )
    midparent = 0.5 * (lynch_means[:P1] + lynch_means[:P2])
    f1_heterosis = lynch_means[:F1] - midparent
    f2_breakdown = midparent - lynch_means[:F2]

    # Ryman-Laikre split-population refuge optimisation
    gain_fn = x_eff -> 1.0 - exp(-2.5 * x_eff) - 0.16 * x_eff^2
    split_opt = AssistedAdaptationDesign.optimal_broodstock_split(
        scen.wild_ne, scen.donor_ne, gain_fn;
        min_ne_ratio = scen.min_ne_ratio,
        refuge_fractions = 0.0:0.1:0.7,
        stocking_grid = 0.0:0.02:1.0
    )

    # 3-generation pedigree REML animal-model heritability estimation
    ids = Int[]
    sires = Int[]
    dams = Int[]
    # Gen 0: 16 founders (1..8 sires, 9..16 dams)
    for i in 1:16
        push!(ids, i)
        push!(sires, 0)
        push!(dams, 0)
    end
    # Gen 1: 48 F1 offspring (8 sires x 2 dams x 3 offspring)
    next_id = 17
    for s in 1:8
        for k in 0:1
            d = 9 + mod(s - 1 + k, 8)
            for _ in 1:3
                push!(ids, next_id)
                push!(sires, s)
                push!(dams, d)
                next_id += 1
            end
        end
    end
    # Gen 2: 32 F2 offspring (crossing F1 individuals across families)
    for m in 1:16
        s_f1 = 16 + m
        d_f1 = 32 + mod(m + 3, 16) + 1
        for _ in 1:2
            push!(ids, next_id)
            push!(sires, s_f1)
            push!(dams, d_f1)
            next_id += 1
        end
    end
    ped = EffectivePopulationSize.PedigreeData(ids, sires, dams)
    A_ped = AssistedAdaptationDesign.pedigree_relationship_matrix(ped)
    q_ped = length(ids)
    va_true = 0.32
    ve_true = 0.68
    L_ped = cholesky(Symmetric(A_ped + 1.0e-10 * I)).L
    u_bv = sqrt(va_true) .* (L_ped * randn(rng, q_ped))
    y_pheno = 10.0 .+ u_bv .+ sqrt(ve_true) .* randn(rng, q_ped)
    reml_h2 = AssistedAdaptationDesign.estimate_heritability(
        ped, y_pheno; method = :animal_model, conf_level = 0.95
    )

    # PhenotypingStudy ENBS curve on a SampleBelief breeding go/no-go decision problem
    n_sb = 240
    h2_draws = Float64[
        clamp(rand(rng, Distributions.Beta(2.4, 6.2)), 0.02, 0.85) for _ in 1:n_sb
    ]
    gxe_draws = Float64[
        clamp(0.62 + 0.1 * randn(rng), 0.25, 0.92) for _ in 1:n_sb
    ]
    u_breed = Float64[
        18.0 + 95.0 * h2_draws[i] * gxe_draws[i] - 24.0 for i in 1:n_sb
    ]
    u_habitat = fill(14.5, n_sb)
    sb_pheno = DecisionAnalysis.SampleBelief((; h2 = h2_draws, gxe = gxe_draws))
    pt_pheno = DecisionAnalysis.PayoffTable(
        Symbol[:selective_breeding, :habitat_only],
        DecisionAnalysis.state_labels(sb_pheno),
        vcat(reshape(u_breed, 1, n_sb), reshape(u_habitat, 1, n_sb))
    )
    dp_pheno = DecisionAnalysis.DecisionProblem(
        pt_pheno, sb_pheno; baseline = :habitat_only
    )
    pheno_enbs = AssistedAdaptationDesign.phenotyping_enbs_curve(
        dp_pheno, :h2;
        family_counts = Int[6, 12, 20, 32, 48],
        offspring_per_family = 10,
        design = :half_sib,
        setup_cost = 0.12,
        per_family_cost = 0.015,
        method = :importance_sampling,
        datasets = 96,
        seed = 2026
    )

    return (;
        G_matrix = G_mat,
        P_matrix = P_mat,
        index_unrestricted = idx_unrestricted,
        index_restricted = idx_restricted,
        programme_bulmer = prog_bulmer,
        programme_restricted = prog_restricted,
        trajectory_bulmer = traj_bulmer,
        trajectory_no_bulmer = traj_no_bulmer,
        trajectory_restricted = traj_restricted,
        lynch_model,
        lynch_generations = lynch_gens,
        lynch_means,
        lynch_midparent = midparent,
        f1_heterosis,
        f2_breakdown,
        broodstock_split = split_opt,
        pedigree = ped,
        reml_heritability = reml_h2,
        phenotyping_problem = dp_pheno,
        phenotyping_enbs = pheno_enbs,
    )
end

# ------------------------------------------------------------------------------
# Stage 5 Helper: EcologicalSensitivity + ExpertElicitation (Sobol, Morris, PRCC, Shapley, VOI)
# ------------------------------------------------------------------------------
function _case16_stage_sensitivity(scen, rng::Random.AbstractRNG)
    # 5-parameter multi-ecosystem synthesis model:
    #   x1 = climate_baseline_shift  (HUGE common variance shift across ALL actions -> #1 Sobol/Morris, ~0 EVPPI!)
    #   x2 = h2_wild                 (drives KPI-scaleup vs guardrailed switching -> TOP EVPPI!)
    #   x3 = gxe_wild_corr           (interacts multiplicatively with h2_wild -> strong EVPPI!)
    #   x4 = confounding_bias        (penalises naive KPI scale-up when trials are confounded -> strong EVPPI!)
    #   x5 = goodhart_decay          (erodes passive-audited KPI outcomes -> moderate EVPPI)
    pnames = Symbol[
        :climate_baseline_shift, :h2_wild, :gxe_wild_corr, :confounding_bias, :goodhart_decay,
    ]
    dists = Distributions.UnivariateDistribution[
        Distributions.Uniform(-1.0, 1.0),    # common baseline climate anomaly (high variance!)
        Distributions.Uniform(0.05, 0.55),   # wild narrow-sense h^2
        Distributions.Uniform(0.25, 0.88),   # captive-to-wild G x E correlation
        Distributions.Uniform(0.0, 0.8),     # observational confounding bias
        Distributions.Uniform(0.1, 0.85),    # Goodhart proxy-gaming decay
    ]

    # Utility of naive KPI-led scale-up vs guardrailed causal portfolio vs status quo
    # Calibrated on the decision boundary (E[u_kpi] ~= E[u_guard] ~= 56.0) while
    # climate_baseline_shift shifts ALL actions identically (dominant global variance driver
    # with zero decision-changing value -> textbook sensitivity-vs-VOI priority inversion!).
    function u_kpi_fn(x)
        return 60.5 + 26.0 * x[1] + 58.0 * x[2] * x[3] - 24.0 * x[4] - 10.0 * x[5]
    end
    function u_guard_fn(x)
        return 56.0 + 26.0 * x[1] + 14.0 * x[2] * x[3] - 3.0 * x[4] - 1.5 * x[5]
    end
    function u_status_quo_fn(x)
        return 36.0 + 26.0 * x[1]
    end

    # 1. QMC Sobol / Saltelli / Jansen indices
    sobol_res = EcologicalSensitivity.sobol_indices(
        u_kpi_fn, dists;
        N = scen.n_sobol,
        estimator = :jansen,
        second_order = true,
        qmc = true,
        n_boot = 80,
        names = pnames,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    # 2. Campolongo-Morris OAT screening
    morris_des = EcologicalSensitivity.morris_trajectories(
        dists;
        n_trajectories = 24,
        n_levels = 4,
        names = pnames,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )
    y_morris = Float64[u_kpi_fn(view(morris_des.X, i, :)) for i in axes(morris_des.X, 1)]
    morris_res = EcologicalSensitivity.morris_screening(
        morris_des, y_morris; n_boot = 80, rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    # 3. Correlated-input Gaussian Shapley effects (capturing positive correlation between h2_wild & gxe_wild_corr)
    mu_sh = Float64[0.0, 0.3, 0.565, 0.4, 0.475]
    sd_sh = Float64[0.577, 0.144, 0.182, 0.231, 0.216]
    R_sh = Matrix{Float64}(I, 5, 5)
    R_sh[2, 3] = 0.55
    R_sh[3, 2] = 0.55
    R_sh[4, 5] = 0.4
    R_sh[5, 4] = 0.4
    Sigma_sh = Diagonal(sd_sh) * R_sh * Diagonal(sd_sh)
    cond_sampler = EcologicalSensitivity.gaussian_conditional_sampler(mu_sh, Sigma_sh)
    shapley_corr = EcologicalSensitivity.shapley_effects(
        u_kpi_fn, cond_sampler, 5;
        mode = :random_perm,
        n_perms = 40,
        n_v = 600,
        n_outer = 30,
        n_inner = 10,
        names = pnames,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    # 4. Joint Monte Carlo sample for PRCC, sample Shapley, and Sensitivity-vs-VOI comparison
    n_mc = 480
    X_mc = Matrix{Float64}(undef, n_mc, 5)
    for j in 1:5, i in 1:n_mc
        X_mc[i, j] = rand(rng, dists[j])
    end
    y_kpi_mc = Float64[u_kpi_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_guard_mc = Float64[u_guard_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_sq_mc = Float64[u_status_quo_fn(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_kpi_mc; names = pnames, n_boot = 80,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )
    shapley_sample = EcologicalSensitivity.shapley_effects_from_samples(
        X_mc, y_kpi_mc; method = :knn, names = pnames,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    u_samples = (;
        climate_baseline_shift = X_mc[:, 1],
        h2_wild = X_mc[:, 2],
        gxe_wild_corr = X_mc[:, 3],
        confounding_bias = X_mc[:, 4],
        goodhart_decay = X_mc[:, 5],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:status_quo, :kpi_single_trait_scaleup, :guardrailed_causal_portfolio],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(
            reshape(y_sq_mc, 1, n_mc),
            reshape(y_kpi_mc, 1, n_mc),
            reshape(y_guard_mc, 1, n_mc)
        )
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :status_quo)

    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_kpi_mc;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    # 5. Second-order 2D Monte Carlo (V vs U) via ExpertElicitation + EcologicalSensitivity
    nsv = 45
    nsu = 80
    rng_mc2d = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    clim_V = ExpertElicitation.mc_stoc(
        Distributions.Normal(0.0, 0.55), :V; nsv = nsv, nsu = nsu, rng = rng_mc2d
    )
    h2_U = ExpertElicitation.mc_stoc(
        Distributions.Uniform(0.05, 0.55), :U; nsv = nsv, nsu = nsu, rng = rng_mc2d
    )
    gxe_U = ExpertElicitation.mc_stoc(
        Distributions.Uniform(0.25, 0.88), :U; nsv = nsv, nsu = nsu, rng = rng_mc2d
    )
    conf_U = ExpertElicitation.mc_stoc(
        Distributions.Uniform(0.0, 0.8), :U; nsv = nsv, nsu = nsu, rng = rng_mc2d
    )
    u_kpi_VU = ExpertElicitation.mc_apply(
        (c, h, g, b) -> 60.5 + 26.0 * c + 58.0 * h * g - 24.0 * b,
        clim_V, h2_U, gxe_U, conf_U
    )
    u_guard_VU = ExpertElicitation.mc_apply(
        (c, h, g, b) -> 56.0 + 26.0 * c + 14.0 * h * g - 3.0 * b,
        clim_V, h2_U, gxe_U, conf_U
    )
    mc_mod = ExpertElicitation.MCModel(;
        climate_baseline_shift = clim_V,
        h2_wild = h2_U,
        gxe_wild_corr = gxe_U,
        confounding_bias = conf_U,
        u_kpi_scaleup = u_kpi_VU,
        u_guardrailed = u_guard_VU
    )
    mc2d_sens = EcologicalSensitivity.mc2d_sensitivity(
        mc_mod, :u_kpi_scaleup;
        v_inputs = Symbol[:climate_baseline_shift],
        u_inputs = Symbol[:h2_wild, :gxe_wild_corr, :confounding_bias],
        method = :prcc,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )
    ee_sens_vs_voi = ExpertElicitation.mc_sensitivity_vs_voi(
        (; u_kpi_scaleup = u_kpi_VU, u_guardrailed = u_guard_VU),
        (; climate_baseline_shift = clim_V),
        (; h2_wild = h2_U, gxe_wild_corr = gxe_U, confounding_bias = conf_U);
        focal_action = :u_kpi_scaleup,
        method = DecisionAnalysis.SplineRegression(),
        baseline = :u_guardrailed
    )

    return (;
        parameter_names = pnames,
        sobol = sobol_res,
        morris = morris_res,
        prcc = prcc_res,
        shapley_correlated = shapley_corr,
        shapley_sample,
        decision_problem_mc = dp_mc,
        sensitivity_vs_voi = sens_vs_voi,
        mc_model = mc_mod,
        mc2d_sensitivity = mc2d_sens,
        expert_elicitation_sens_vs_voi = ee_sens_vs_voi,
    )
end

# ------------------------------------------------------------------------------
# Stage 6 Helper: Agency Goodhart + GuardrailedCMDP + Portfolio Audit + Lean Certs
# ------------------------------------------------------------------------------
function _case16_stage_governance_and_certs(scen, spec::CaseStudySpec, meta_st, breed_st)
    # 6a. Holmstrom-Milgrom Multitask Agency Game & Goodhart-Blackwell Audit
    agency_game = SocioEcologicalGames.MultitaskAgencyGame(;
        v_obs = 1.6,
        v_res = 1.0,
        c_11 = 1.0,
        c_12 = scen.goodhart_c12,
        c_22 = 1.0,
        g_11 = 1.0,
        g_12 = 0.0,
        h_1 = 0.0,
        h_2 = 1.0,
        sigma_obs = 0.35,
        sigma_audit = 0.45,
        risk_aversion = 1.2,
        intrinsic_obs = 0.05,
        intrinsic_res = 0.25
    )
    # Reference active BACI+genomic audit vs high-deficiency passive KPI dashboard (strict garbling!)
    audit_states = Symbol[:resilient_true, :coerced_fragile]
    L_active_audit = Float64[
        0.9 0.1;
        0.1 0.9
    ]
    G_garble = Float64[
        0.6 0.46;
        0.4 0.54
    ]
    L_passive_kpi = G_garble * L_active_audit
    exp_active_audit = DecisionAnalysis.Experiment(
        L_active_audit; signals = Symbol[:audit_pass, :audit_fail], states = audit_states, cost = 3.0
    )
    exp_passive_kpi = DecisionAnalysis.Experiment(
        L_passive_kpi; signals = Symbol[:kpi_green, :kpi_amber], states = audit_states, cost = 0.4
    )
    goodhart_audit = SocioEcologicalGames.goodhart_blackwell_audit(
        agency_game, exp_passive_kpi, exp_active_audit; deficiency_scale = 6.0
    )

    # 6b. Sequential GuardrailedCMDP (AdaptiveManagement + HiGHS)
    mdp_states = Symbol[:intact_diverse, :stressed_buffer, :coerced_fragile, :degraded_collapsed]
    mdp_actions = Symbol[
        :no_intervention, :kpi_intensification, :adaptive_guardrailed, :diversified_refuge_portfolio,
    ]
    # Column-stochastic transitions T[a][s', s] = P(s' | s, a)
    T_no = Float64[
        0.7 0.15 0.05 0.02;
        0.22 0.55 0.2 0.13;
        0.05 0.18 0.45 0.2;
        0.03 0.12 0.3 0.65
    ]
    T_kpi = Float64[
        0.45 0.1 0.04 0.02;
        0.2 0.3 0.12 0.08;
        0.3 0.45 0.56 0.25;
        0.05 0.15 0.28 0.65
    ]
    T_adapt = Float64[
        0.84 0.35 0.18 0.08;
        0.13 0.52 0.44 0.28;
        0.02 0.09 0.28 0.32;
        0.01 0.04 0.1 0.32
    ]
    T_div = Float64[
        0.88 0.42 0.24 0.12;
        0.1 0.48 0.46 0.33;
        0.01 0.07 0.22 0.3;
        0.01 0.03 0.08 0.25
    ]
    R_mdp = Float64[
        42.0 30.0 18.0 8.0;
        64.0 54.0 42.0 24.0;
        52.0 44.0 34.0 20.0;
        48.0 42.0 33.0 22.0
    ]
    mdp = AdaptiveManagement.EcologicalMDP(
        mdp_states, mdp_actions,
        Matrix{Float64}[T_no, T_kpi, T_adapt, T_div],
        R_mdp;
        discount = 0.9,
        baseline = :no_intervention
    )
    # Latent resilience scores [action, state]
    S_ne = Float64[
        0.85 0.72 0.52 0.35;
        0.52 0.45 0.38 0.28;
        0.88 0.8 0.7 0.56;
        0.92 0.86 0.78 0.65
    ]
    S_basin = Float64[
        0.8 0.66 0.45 0.25;
        0.48 0.42 0.34 0.2;
        0.84 0.76 0.64 0.48;
        0.9 0.84 0.74 0.58
    ]
    gcmdp = AdaptiveManagement.GuardrailedCMDP(
        mdp,
        AdaptiveManagement.ResilienceGuardrailSpec[
            AdaptiveManagement.ResilienceGuardrailSpec(:genetic_ne_floor, S_ne, 0.7, 0.8),
            AdaptiveManagement.ResilienceGuardrailSpec(:basin_depth_floor, S_basin, 0.65, 0.75),
        ];
        initial_belief = Float64[0.35, 0.35, 0.2, 0.1]
    )
    gcmdp_res = AdaptiveManagement.solve_guardrailed_cmdp(
        gcmdp; optimizer = HiGHS.Optimizer
    )

    # 6c. National Synthesis Portfolio Decision Problem (5 actions x 8 states)
    #     States = meta_transfer (high/low) x causal_confounding (clean/confounded) x genetics (compatible/incompatible)
    actions = Symbol[
        :no_intervention,
        :kpi_single_trait_scaleup,
        :causal_baci_adaptive,
        :restricted_refuge_adaptation,
        :guardrailed_causal_portfolio,
    ]
    states = Symbol[
        :high_clean_compat, :high_clean_incomp,
        :high_conf_compat, :high_conf_incomp,
        :low_clean_compat, :low_clean_incomp,
        :low_conf_compat, :low_conf_incomp,
    ]
    prior = Float64[0.16, 0.12, 0.14, 0.11, 0.13, 0.11, 0.12, 0.11]

    # Short-term observable KPI payoff (hectares planted / headline survival / early F1 vigour):
    #   kpi_single_trait_scaleup wins naive MEU (~83.4), even though it fails under low transfer / F2 breakdown!
    Q_obs = Float64[
        38.0 36.0 37.0 35.0 34.0 32.0 33.0 31.0;
        92.0 88.0 86.0 82.0 84.0 80.0 78.0 74.0;
        74.0 68.0 72.0 66.0 66.0 60.0 64.0 58.0;
        76.0 72.0 70.0 66.0 69.0 65.0 63.0 59.0;
        79.0 76.0 77.0 74.0 73.0 70.0 71.0 68.0
    ]
    # Latent resilience axes (3 orthogonal guardrails):
    #   1. Site-level prediction floor (reflecting meta-analytic PI & G x E field retention)
    #   2. Ryman-Laikre & F2 genetic integrity floor (reflecting Stage 4 restricted index + split refuge)
    #   3. Causal non-coercion & institutional legitimacy margin (reflecting Stage 3 + Stage 6a Goodhart)
    R_site_pi = Float64[
        0.58 0.56 0.56 0.54 0.48 0.46 0.46 0.44;
        0.62 0.4 0.46 0.3 0.36 0.24 0.28 0.18;
        0.76 0.64 0.72 0.6 0.64 0.54 0.62 0.5;
        0.74 0.7 0.66 0.62 0.64 0.6 0.58 0.54;
        0.84 0.78 0.8 0.74 0.74 0.68 0.72 0.66
    ]
    R_genetic = Float64[
        0.74 0.72 0.74 0.72 0.7 0.68 0.7 0.68;
        0.56 0.32 0.52 0.28 0.48 0.26 0.44 0.22;
        0.76 0.58 0.74 0.56 0.72 0.54 0.7 0.52;
        0.88 0.8 0.86 0.78 0.84 0.76 0.82 0.74;
        0.9 0.84 0.88 0.82 0.86 0.8 0.84 0.78
    ]
    R_causal = Float64[
        0.66 0.64 0.62 0.6 0.64 0.62 0.6 0.58;
        0.6 0.52 0.38 0.3 0.54 0.46 0.34 0.26;
        0.84 0.78 0.76 0.7 0.8 0.74 0.72 0.66;
        0.76 0.74 0.64 0.62 0.72 0.7 0.6 0.58;
        0.88 0.84 0.82 0.78 0.84 0.8 0.78 0.74
    ]

    pt_obs = DecisionAnalysis.PayoffTable(actions, states, Q_obs)
    bel = DecisionAnalysis.FiniteBelief(states, prior)
    dp_obs = DecisionAnalysis.DecisionProblem(pt_obs, bel; baseline = :no_intervention)

    guardrails = ResilienceGuardrail[
        ResilienceGuardrail(
            :site_prediction_floor,
            "Site-level meta-analytic prediction & G x E retention margin",
            DecisionAnalysis.PayoffTable(actions, states, R_site_pi);
            threshold = 0.6,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.PersistenceResilience()
        ),
        ResilienceGuardrail(
            :genetic_ne_f2_integrity,
            "Ryman-Laikre N_e & F2 outbreeding genetic integrity margin",
            DecisionAnalysis.PayoffTable(actions, states, R_genetic);
            threshold = 0.72,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.EvolutionaryRescueResilience()
        ),
        ResilienceGuardrail(
            :causal_noncoercion_margin,
            "Causal identifiability & Goodhart non-coercion margin",
            DecisionAnalysis.PayoffTable(actions, states, R_causal);
            threshold = 0.68,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.StructuralStabilityResilience()
        ),
    ]

    # Monitoring / study experiments over the 8 states
    #   exp_meta_calib: detects meta_transfer (states 1:4 vs 5:8)
    #   exp_causal_baci: detects causal_confounding (states 1,2,5,6 vs 3,4,7,8)
    #   exp_f2_pheno: detects genetic compatibility (odd vs even states)
    #   exp_passive_dashboard: noisy garbling of integrated reference
    L_meta = Float64[
        0.85 0.85 0.85 0.85 0.15 0.15 0.15 0.15;
        0.15 0.15 0.15 0.15 0.85 0.85 0.85 0.85
    ]
    L_causal = Float64[
        0.86 0.86 0.14 0.14 0.86 0.86 0.14 0.14;
        0.14 0.14 0.86 0.86 0.14 0.14 0.86 0.86
    ]
    L_gen = Float64[
        0.88 0.12 0.88 0.12 0.88 0.12 0.88 0.12;
        0.12 0.88 0.12 0.88 0.12 0.88 0.12 0.88
    ]
    # Integrated active reference (8 signals tracking exact 8 states with 0.82 diagonal)
    L_ref = Matrix{Float64}(undef, 8, 8)
    for s in 1:8, z in 1:8
        L_ref[z, s] = z == s ? 0.82 : (0.18 / 7.0)
    end
    # Passive KPI dashboard is an explicit Blackwell garbling of L_ref
    G_dash = Float64[
        0.62 0.58 0.56 0.52 0.44 0.4 0.38 0.34;
        0.38 0.42 0.44 0.48 0.56 0.6 0.62 0.66
    ]
    L_dash = G_dash * L_ref

    exp_meta = DecisionAnalysis.Experiment(
        L_meta; signals = Symbol[:high_transfer, :low_transfer], states = states, cost = 2.8
    )
    exp_causal = DecisionAnalysis.Experiment(
        L_causal; signals = Symbol[:clean_id, :confounded], states = states, cost = 3.6
    )
    exp_gen = DecisionAnalysis.Experiment(
        L_gen; signals = Symbol[:compat_f2, :breakdown_f2], states = states, cost = 3.2
    )
    exp_dash = DecisionAnalysis.Experiment(
        L_dash; signals = Symbol[:kpi_on_track, :kpi_off_track], states = states, cost = 0.5
    )
    exp_ref = DecisionAnalysis.Experiment(
        L_ref; signals = Symbol[Symbol("active_", i) for i in 1:8], states = states, cost = 6.5
    )

    resilience_audit = audit_resilience_side_effects(
        pt_obs, bel, guardrails;
        observable_name = :observable_kpi_5yr,
        baseline = :no_intervention,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(:passive_kpi_dashboard, "Passive KPI dashboard", exp_dash),
            ProxyChannelSpec(:meta_site_calibration, "Meta-site calibration", exp_meta),
            ProxyChannelSpec(:causal_baci_pilot, "Paired BACI / causal pilot", exp_causal),
            ProxyChannelSpec(:genetic_f2_phenotyping, "Pedigree / F2 phenotyping trial", exp_gen),
            ProxyChannelSpec(:integrated_active_audit, "Integrated active stress + genomic audit", exp_ref),
        ],
        reference_experiment = exp_ref,
        primary_resilience_axis = :genetic_ne_f2_integrity,
        optimizer = HiGHS.Optimizer
    )
    guardrailed_evpi_val = _audit_guardrailed_evpi(resilience_audit)
    sc_curve = shadow_cost_curve(
        pt_obs, bel, guardrails, Float64[0.5, 0.65, 0.75, 0.8, 0.9];
        observable_name = :observable_kpi_5yr,
        baseline = :no_intervention,
        optimizer = HiGHS.Optimizer
    )

    # Conjunctive VOI sub-problem (budget-constrained 3-action choice over 4 states where
    # single-axis assays have 0 EVSI yet combining causal + genetic assays unlocks strictly
    # superadditive EVSI — certified in exact Rational{BigInt} via Lean 4.30 "voi-certificate/1"!)
    conj_actions = Symbol[:no_intervention, :habitat_remediation, :targeted_fast_scaleup]
    conj_states = Symbol[:clean_compat, :clean_incomp, :conf_compat, :conf_incomp]
    Q_conj_rat = Rational{BigInt}[
        30 // 1 30 // 1 30 // 1 30 // 1;
        54 // 1 52 // 1 52 // 1 50 // 1;
        84 // 1 20 // 1 20 // 1 10 // 1
    ]
    p_conj_rat = Rational{BigInt}[1 // 4, 1 // 4, 1 // 4, 1 // 4]
    dp_conj_rat = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(conj_actions, conj_states, Q_conj_rat),
        DecisionAnalysis.FiniteBelief(conj_states, p_conj_rat);
        baseline = :no_intervention
    )
    L_conj_causal = Rational{BigInt}[
        9 // 10 9 // 10 1 // 10 1 // 10;
        1 // 10 1 // 10 9 // 10 9 // 10
    ]
    L_conj_gen = Rational{BigInt}[
        9 // 10 1 // 10 9 // 10 1 // 10;
        1 // 10 9 // 10 1 // 10 9 // 10
    ]
    L_conj_meta = Rational{BigInt}[
        4 // 5 3 // 5 2 // 5 1 // 5;
        1 // 5 2 // 5 3 // 5 4 // 5
    ]
    exp_conj_causal = DecisionAnalysis.Experiment(
        L_conj_causal; signals = Symbol[:causal_clean, :causal_conf], states = conj_states,
        cost = 3 // 2
    )
    exp_conj_gen = DecisionAnalysis.Experiment(
        L_conj_gen; signals = Symbol[:gen_compat, :gen_incomp], states = conj_states,
        cost = 3 // 2
    )
    exp_conj_meta = DecisionAnalysis.Experiment(
        L_conj_meta; signals = Symbol[:meta_high, :meta_low], states = conj_states,
        cost = 1 // 1
    )
    conj_voi = DecisionAnalysis.conjunctive_voi_screen(
        dp_conj_rat,
        [exp_conj_causal, exp_conj_gen, exp_conj_meta];
        names = [:causal_pilot, :genetic_f2_trial, :meta_transfer_screen],
        max_order = 3
    )

    # Exact-rational 4-vertex credal problem for Lean 4.30 "robust-voi-certificate/1"
    credal_pts_rat = Vector{Rational{BigInt}}[
        Rational{BigInt}[2 // 5, 1 // 5, 1 // 5, 1 // 5],
        Rational{BigInt}[1 // 5, 2 // 5, 1 // 5, 1 // 5],
        Rational{BigInt}[1 // 5, 1 // 5, 2 // 5, 1 // 5],
        Rational{BigInt}[1 // 5, 1 // 5, 1 // 5, 2 // 5],
    ]
    credal_rat = DecisionAnalysis.CredalSet(conj_states, credal_pts_rat)
    dp_robust_rat = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(conj_actions, conj_states, Q_conj_rat),
        credal_rat;
        baseline = :no_intervention
    )
    rob_evpi = DecisionAnalysis.robust_evpi(dp_robust_rat; optimizer = nothing)

    # Plural Value-Frame VOI across 3 stakeholder frames on the 5-action portfolio
    Q_eco_res = 0.45 .* Q_obs .+ 55.0 .* (0.4 .* R_site_pi .+ 0.6 .* R_genetic)
    Q_precaut = 0.25 .* Q_obs .+ 75.0 .* (0.35 .* R_genetic .+ 0.65 .* R_causal)
    vf_voi = DecisionAnalysis.value_frame_voi(
        (
            instrumental_kpi = pt_obs,
            ecological_resilience = DecisionAnalysis.PayoffTable(actions, states, Q_eco_res),
            precautionary_stewardship = DecisionAnalysis.PayoffTable(actions, states, Q_precaut),
        ),
        bel;
        experiments = (
            passive_kpi = exp_dash,
            meta_calibration = exp_meta,
            causal_baci = exp_causal,
            genetic_f2 = exp_gen,
            integrated_active = exp_ref,
        ),
        baseline = :no_intervention
    )

    # Stage 1 -> Stage 6 closed-loop ModelProvenance VOI audit on the ecological-resilience problem
    dp_eco_res = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(actions, states, Q_eco_res), bel;
        baseline = :no_intervention
    )
    ledger = EvidenceLedger(spec)
    prov_voi_audit = ModelProvenance.audit_provenance_voi(
        ledger,
        dp_eco_res;
        partitions = Dict{Symbol, Vector{Symbol}}(
            :gap_lab_to_wild_transfer => Symbol[:high, :high, :high, :high, :low, :low, :low, :low],
            :gap_feedback_confounding => Symbol[:clean, :clean, :conf, :conf, :clean, :clean, :conf, :conf],
            :gap_wild_intraspecific_h2 => Symbol[:compat, :incomp, :compat, :incomp, :compat, :incomp, :compat, :incomp],
        ),
        experiments = Dict{Symbol, DecisionAnalysis.Experiment}(
            :gap_lab_to_wild_transfer => exp_meta,
            :gap_feedback_confounding => exp_causal,
            :gap_wild_intraspecific_h2 => exp_gen,
            :gap_passive_proxy_deficiency => exp_dash,
        ),
        reference_experiment = exp_ref
    )

    certificates = (;
        guardrail_audit = resilience_audit,
        voi_problem_exact = dp_conj_rat,
        voi_partition = Symbol[:clean, :clean, :conf, :conf],
        voi_experiment_exact = exp_conj_causal,
        voi_joint_experiments_exact = (exp_conj_causal, exp_conj_gen),
        robust_voi_problem_exact = dp_robust_rat,
    )

    return (;
        agency_game,
        goodhart_audit,
        guardrailed_cmdp = gcmdp,
        guardrailed_cmdp_result = gcmdp_res,
        portfolio_problem_observable = dp_obs,
        portfolio_problem_resilience = dp_eco_res,
        resilience_audit,
        guardrailed_evpi = guardrailed_evpi_val,
        shadow_cost_curve = sc_curve,
        conjunctive_voi = conj_voi,
        robust_evpi = rob_evpi,
        value_frame_voi = vf_voi,
        provenance_voi_audit = prov_voi_audit,
        certificates,
    )
end

"""
    run_causal_meta_voi_synthesis(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Flagship Case Study 16 (`:causal_meta_voi_synthesis`) end-to-end across all six
stages uniting `ModelProvenance`, `EcologicalMetaAnalysis`, `EcologicalCausalInference`,
`AssistedAdaptationDesign`, `EcologicalSensitivity`, `ExpertElicitation`,
`SocioEcologicalGames`, `AdaptiveManagement`, and `DecisionAnalysis`:

1. **Stage 1 (`provenance`):** Full 8-class `EvidenceLedger` verification and uncertainty-axis breakdown.
2. **Stage 2 (`meta_analysis`):** REML + HKSJ `escalc(:lnRR)` synthesis, site-level prediction interval, multilevel CR2 robust variance, `ProxyTransferModel`, Vevea–Hedges `selection_model`, and `ioannidis_ppv`.
3. **Stage 3 (`causal_inference`):** Longitudinal IPW & Bang–Robins doubly robust ICE g-formula under treatment–confounder feedback, Pearl `ADMG` & `identify_causal_effect`, exact-rational `balke_pearl_bounds` and Tian–Pearl `probabilities_of_causation`, MBACI vs. Callaway–Sant'Anna staggered DiD vs. Abadie Synthetic Control, Cinelli–Hazlett `ovb_sensitivity` & `e_value`, and `causal_design_experiment` VOI calibration.
4. **Stage 4 (`assisted_adaptation`):** Multivariate `SelectionProgramme` (Bulmer + ``G \\times E`` + Kempthorne–Nordskog restricted index), Lynch (1991) ``F_1`` heterosis vs. ``F_2`` breakdown, Ryman–Laikre `optimal_broodstock_split`, and REML animal-model `estimate_heritability` + `PhenotypingStudy` ENBS.
5. **Stage 5 (`sensitivity`):** QMC Sobol/Saltelli/Jansen, Morris screening, PRCC, correlated-input Shapley effects, `compare_sensitivity_vs_voi` priority-inversion detection, and second-order `mc2d_sensitivity`.
6. **Stage 6 (`governance`, `resilience_audit`, `certificates`):** Holmström–Milgrom `MultitaskAgencyGame` & `goodhart_blackwell_audit`, sequential `GuardrailedCMDP`, `ResilienceSideEffectAudit`, `conjunctive_voi_screen`, `guardrailed_evpi`, `value_frame_voi`, and exact-rational Lean 4.30 bundles for `"guardrail-certificate/1"`, `"voi-certificate/1"`, and `"robust-voi-certificate/1"`.
"""
function run_causal_meta_voi_synthesis(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    spec = causal_meta_voi_synthesis_spec()
    scen = causal_meta_voi_synthesis_scenario(; kwargs...)
    rng = Random.Xoshiro(UInt64(seed))

    # Stage 1: Complete 8-class EvidenceLedger verification
    ledger = EvidenceLedger(spec)
    prov_rep = verify_provenance(ledger)
    prov_sum = ModelProvenance.provenance_summary(ledger)
    stage_provenance = (; ledger, report = prov_rep, summary = prov_sum)

    # Stage 2: Meta-analysis & external-validity transfer
    stage_meta = _case16_stage_meta(scen)

    # Stage 3: Causal inference & conservation econometrics
    stage_causal = _case16_stage_causal(scen, Random.Xoshiro(UInt64(seed) + 101))

    # Stage 4: Assisted adaptation & quantitative genetics
    stage_breeding = _case16_stage_breeding(scen, Random.Xoshiro(UInt64(seed) + 202))

    # Stage 5: Global sensitivity vs Value of Information
    stage_sensitivity = _case16_stage_sensitivity(scen, Random.Xoshiro(UInt64(seed) + 303))

    # Stage 6: Agency, GuardrailedCMDP, Portfolio Audit & Exact Lean 4.30 Certificates
    stage_gov = _case16_stage_governance_and_certs(scen, spec, stage_meta, stage_breeding)
    aud = stage_gov.resilience_audit

    rec_action = aud.guardrailed_pure_action === nothing ? aud.naive_action :
        aud.guardrailed_pure_action

    cum_captive = stage_breeding.trajectory_bulmer.mean_phenotype[end, 1]
    cum_wild = stage_breeding.trajectory_bulmer.cumulative_wild_response[end, 1]
    cum_no_bulmer = stage_breeding.trajectory_no_bulmer.mean_phenotype[end, 1]

    metrics = Dict{Symbol, Float64}(
        # Stage 1
        :provenance_n_parameters => Float64(prov_rep.n_parameters),
        :provenance_n_gaps => Float64(prov_rep.n_gaps),
        :provenance_non_empirical_share => Float64(prov_rep.non_empirical_share),
        # Stage 2
        :meta_grand_mean_lnrr => stage_meta.meta_reml_hksj.mu,
        :meta_ci_lower => stage_meta.meta_reml_hksj.ci_lower,
        :meta_ci_upper => stage_meta.meta_reml_hksj.ci_upper,
        :meta_pi_lower => stage_meta.prediction_interval.lower,
        :meta_pi_upper => stage_meta.prediction_interval.upper,
        :meta_prob_site_negative => stage_meta.prob_site_negative,
        :meta_i2_total => stage_meta.multilevel_meta.I2_total,
        :meta_cr2_se => stage_meta.cr2_robust.se[1],
        :meta_transfer_mean_mid => 0.5 * (
            stage_meta.proxy_transfer.predictive_mean_lower +
                stage_meta.proxy_transfer.predictive_mean_upper
        ),
        :meta_transfer_interval_lower => stage_meta.proxy_transfer.interval_lower,
        :meta_transfer_interval_upper => stage_meta.proxy_transfer.interval_upper,
        :meta_selmodel_mu => stage_meta.selection_model.mu,
        :meta_ppv_underpowered => stage_meta.ioannidis_ppv_underpowered,
        :meta_ppv_preregistered => stage_meta.ioannidis_ppv_preregistered,
        # Stage 3
        :causal_true_long_ate => stage_causal.true_longitudinal_ate,
        :causal_naive_ols_ate => stage_causal.naive_ols_ate,
        :causal_long_ipw_ate => stage_causal.longitudinal_ipw.ate_always_vs_never,
        :causal_long_ice_dr_ate => stage_causal.longitudinal_ice_dr.contrast,
        :causal_long_ice_dynamic_ate => stage_causal.longitudinal_ice_dynamic.contrast,
        :causal_bp_ate_lower => Float64(stage_causal.balke_pearl_bounds.ate_lower),
        :causal_bp_ate_upper => Float64(stage_causal.balke_pearl_bounds.ate_upper),
        :causal_pn_monotonic => Float64(stage_causal.probabilities_of_causation_monotonic.pn[1]),
        :causal_ps_monotonic => Float64(stage_causal.probabilities_of_causation_monotonic.ps[1]),
        :causal_pns_monotonic => Float64(stage_causal.probabilities_of_causation_monotonic.pns[1]),
        :causal_mbaci_att => stage_causal.mbaci.estimate,
        :causal_staggered_did_att => stage_causal.staggered_did.overall_att,
        :causal_synthetic_control_att => stage_causal.synthetic_control.post_att,
        :causal_ovb_rv_q => stage_causal.ovb_sensitivity.rv_q,
        :causal_e_value_point => stage_causal.e_value.point,
        # Stage 4
        :breeding_captive_gain => cum_captive,
        :breeding_wild_gain => cum_wild,
        :breeding_gxe_retention => cum_captive > 0.0 ? cum_wild / cum_captive : 0.0,
        :breeding_bulmer_erosion => cum_no_bulmer > 0.0 ? 1.0 - cum_captive / cum_no_bulmer : 0.0,
        :breeding_restricted_surv_response =>
            stage_breeding.index_restricted.expected_unit_response[2],
        :breeding_unrestricted_surv_response =>
            stage_breeding.index_unrestricted.expected_unit_response[2],
        :breeding_f1_heterosis => stage_breeding.f1_heterosis,
        :breeding_f2_breakdown => stage_breeding.f2_breakdown,
        :breeding_optimal_refuge_fraction => stage_breeding.broodstock_split.optimal_refuge_fraction,
        :breeding_optimal_stocking_fraction =>
            stage_breeding.broodstock_split.optimal_stocking_fraction,
        :breeding_split_ne_ratio => stage_breeding.broodstock_split.ne_ratio,
        :breeding_reml_h2 => stage_breeding.reml_heritability.h2,
        :breeding_pheno_opt_families => Float64(stage_breeding.phenotyping_enbs.optimal.n),
        # Stage 5
        :sensitivity_sobol_s1_climate => stage_sensitivity.sobol.first_order[1],
        :sensitivity_sobol_st_h2 => stage_sensitivity.sobol.total_order[2],
        :sensitivity_morris_mustar_climate => stage_sensitivity.morris.mu_star[1],
        :sensitivity_has_priority_inversion =>
            stage_sensitivity.sensitivity_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :sensitivity_n_inversions =>
            Float64(length(stage_sensitivity.sensitivity_vs_voi.priority_inversions)),
        :sensitivity_mc2d_v_share => stage_sensitivity.mc2d_sensitivity.v_variance_share,
        :sensitivity_mc2d_u_share => stage_sensitivity.mc2d_sensitivity.u_variance_share,
        # Stage 6
        :goodhart_deficiency => stage_gov.goodhart_audit.deficiency,
        :goodhart_resilience_effort_loss => stage_gov.goodhart_audit.resilience_effort_loss,
        :goodhart_welfare_loss => stage_gov.goodhart_audit.welfare_loss_from_proxy,
        :goodhart_coerced_induced => stage_gov.goodhart_audit.coerced_resilience_induced ? 1.0 : 0.0,
        :cmdp_unconstrained_value => stage_gov.guardrailed_cmdp_result.unconstrained_value,
        :cmdp_guardrailed_value => stage_gov.guardrailed_cmdp_result.guardrailed_value,
        :cmdp_shadow_cost => stage_gov.guardrailed_cmdp_result.shadow_cost,
        :cmdp_coerced_detected => stage_gov.guardrailed_cmdp_result.coerced_detected ? 1.0 : 0.0,
        # Standardised resilience-audit metrics
        :audit_coerced_resilience_detected => aud.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_baseline_erosion_detected => aud.baseline_erosion_detected ? 1.0 : 0.0,
        :audit_guardrail_breach_detected => aud.guardrail_breach_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => aud.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => aud.shadow_cost_mixed,
        :audit_shadow_cost_pure => aud.shadow_cost_pure,
        :audit_passive_proxy_deficiency => aud.proxy_channels[1].blackwell_deficiency,
        :audit_passive_proxy_is_garbling =>
            aud.proxy_channels[1].is_garbling_of_reference ? 1.0 : 0.0,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi_conjunctive => Float64(stage_gov.conjunctive_voi.evpi),
        :conjunctive_max_synergy => Float64(stage_gov.conjunctive_voi.max_synergy),
        :conjunctive_pair_causal_gen_evsi => Float64(stage_gov.conjunctive_voi.pairs[1].evsi),
        :conjunctive_triple_evsi => Float64(stage_gov.conjunctive_voi.triples[1].evsi),
        :robust_evpi_lower => Float64(stage_gov.robust_evpi.lower),
        :robust_evpi_upper => Float64(stage_gov.robust_evpi.upper),
        :guardrailed_evpi => stage_gov.guardrailed_evpi,
        :causal_trial_evpi => stage_causal.causal_design_voi.evpi,
        :sensitivity_mc_evpi => stage_sensitivity.sensitivity_vs_voi.evpi,
        :phenotyping_evpi => Float64(stage_breeding.phenotyping_enbs.evpi),
        :phenotyping_opt_enbs => Float64(stage_breeding.phenotyping_enbs.optimal.enbs),
        :value_frame_all_agree => stage_gov.value_frame_voi.all_frames_agree ? 1.0 : 0.0,
        :value_frame_n_always_pos_enbs => Float64(length(stage_gov.value_frame_voi.always_positive_enbs)),
    )

    # Box 4 CommitmentLedger situating Case 16 in the 2x2 Observable/Latent x
    # Uncontested/Contested taxonomy (coupled causal/epistemic synthesis bridging latent
    # resilience guardrails and plural stakeholder value frames).
    c16_commitments = ConceptualCommitment[
        ConceptualCommitment(
            :synthesis_plural_value_frames,
            :accelerated_adaptation_value,
            :substantive,
            :assessment_purpose,
            "Three-frame plural valuation (instrumental KPI, ecological resilience, precautionary stewardship) with inter-frame VOI auditing",
            [
                "Instrumental short-term KPI maximisation alone",
                "Single-agency consensus weight vector without plural audit",
            ],
            "UK statutory bodies hold legitimately distinct priorities across short-term delivery, ecological resilience, and precautionary biosafety.";
            citations = ["IPBES2022", "Pascual2023", "Mace2014", "NewmanPeresNeto2026"]
        ),
        ConceptualCommitment(
            :cross_ecosystem_biological_scope,
            :resilience,
            :substantive,
            :biological_dimension,
            "Joint site-level prediction retention, Ryman-Laikre/F2 genetic integrity, and causal Goodhart non-coercion floors",
            [
                "Headline establishment survival / F1 vigour alone",
                "Single-ecosystem carbon-only accounting",
            ],
            "Captures hidden F2 outbreeding depression, Ryman-Laikre dilution, and Goodhart effort diversion missed by short-term KPIs.";
            citations = ["RymanLaikre1991", "Lynch1991", "HolmstromMilgrom1991", "Rist2014"]
        ),
        ConceptualCommitment(
            :regional_site_transfer_scale,
            :restoration_effectiveness,
            :substantive,
            :spatial_scale,
            "Site-level predictive distribution (95% HTS prediction interval + ProxyTransferModel) across heterogeneous UK ecosystems",
            [
                "Random-effects grand-mean confidence interval alone",
                "Single controlled glasshouse/hatchery pilot site",
            ],
            "Grand-mean CIs conceal substantial local site-failure risk when between-site heterogeneity I^2 exceeds 80%.";
            citations = ["IntHout2016", "NakagawaSantos2012", "Evans2021"]
        ),
        ConceptualCommitment(
            :restricted_index_and_sms_curvature,
            :resilience,
            :representational,
            :utility_curvature,
            "Kempthorne-Nordskog zero-erosion breeding restriction paired with 80% chance-constrained SMS guardrails and GuardrailedCMDP",
            [
                "Unrestricted Smith-Hazel economic selection index",
                "Unconstrained Bellman MDP maximising short-term KPI",
            ],
            "Prevents correlated wild-survival erosion and coerced resilience without collapsing latent genetics into an arbitrary price.";
            citations = ["KempthorneNordskog1959", "Bishop1978", "RockafellarUryasev2000", "Altman1999"]
        ),
        ConceptualCommitment(
            :causal_and_meta_estimators,
            :causal_identification,
            :technical,
            :scale_representation,
            "REML+HKSJ with CR2 cluster variance, Bang-Robins doubly robust ICE g-formula, Balke-Pearl bounds, and QMC Sobol vs. EVPPI",
            [
                "Naive OLS conditioning on post-treatment time-varying confounders",
                "Variance-only Sobol ranking ignoring EVPPI priority inversions",
            ],
            "Conditional on fixed target estimands and stakeholder frames, estimator unbiasedness and VOI precision are data-resolvable technical criteria.";
            consequential = false,
            citations = ["BangRobins2005", "HernanRobins2020", "BalkePearl1997", "StrongOakleyBrennan2014"]
        ),
    ]
    c16_raw_ledger = CommitmentLedger(
        "Case 16: UK Multi-Ecosystem Causal, Meta-Analytic & VOI Synthesis",
        c16_commitments;
        notes = "2x2 taxonomy locus: Coupled Latent-Epistemic + Plural Value-Frame governance bridging Case 15 (latent resilience) and Case 17 (essentially contested biodiversity)."
    )
    c16_ledger = annotate_consequential_commitments(
        c16_raw_ledger,
        Dict{Symbol, Bool}(
            :synthesis_plural_value_frames => !stage_gov.value_frame_voi.all_frames_agree,
            :cross_ecosystem_biological_scope => aud.coerced_resilience_detected,
            :regional_site_transfer_scale => (stage_meta.prob_site_negative > 0.05),
            :restricted_index_and_sms_curvature => (
                aud.guardrail_breach_detected || stage_gov.guardrailed_cmdp_result.coerced_detected
            ),
            :causal_and_meta_estimators => false,
        )
    )
    verify_commitments(c16_ledger; require_alternatives = true, require_citations = true)

    stages = (;
        scenario = scen,
        provenance = stage_provenance,
        meta_analysis = stage_meta,
        causal_inference = stage_causal,
        assisted_adaptation = stage_breeding,
        sensitivity = stage_sensitivity,
        governance = stage_gov,
        resilience_audit = aud,
        commitment_ledger = c16_ledger,
        certificates = stage_gov.certificates,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end
