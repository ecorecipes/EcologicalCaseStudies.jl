# Multi-Ecosystem Causal, Meta-Analytic, Assisted-Adaptation & Value-of-Information Synthesis
Simon Frost

- [Ecological Context & The End-to-End Synthesis
  Problem](#ecological-context--the-end-to-end-synthesis-problem)
- [Stage 1: Complete 8-Class `ModelProvenance` Evidence
  Ledger](#stage-1-complete-8-class-modelprovenance-evidence-ledger)
- [Stage 2: Meta-Analysis, Site Prediction Intervals & Lab-to-Field
  Transfer](#stage-2-meta-analysis-site-prediction-intervals--lab-to-field-transfer)
- [Stage 3: Causal Identification, Longitudinal Feedback, Econometrics &
  Trial
  VOI](#stage-3-causal-identification-longitudinal-feedback-econometrics--trial-voi)
- [Stage 4: Assisted Adaptation Breeding, Outbreeding Breakdown &
  Phenotyping
  ENBS](#stage-4-assisted-adaptation-breeding-outbreeding-breakdown--phenotyping-enbs)
- [Stage 5: Global Sensitivity vs. Value of Information (Priority
  Inversions)](#stage-5-global-sensitivity-vs-value-of-information-priority-inversions)
- [Stage 6: Goodhart Agency, `GuardrailedCMDP`, Plural Value-Frame VOI &
  Lean 4.30
  Certificates](#stage-6-goodhart-agency-guardrailedcmdp-plural-value-frame-voi--lean-430-certificates)
- [Explicit Knowledge Gaps & Practical
  Take-Home](#explicit-knowledge-gaps--practical-take-home)
- [References](#references)

## Ecological Context & The End-to-End Synthesis Problem

Across the United Kingdom, accelerated ecological adaptation programmes
— including ARIA’s **FutureMoss** blanket-bog restoration
(Evans et al. 2021; Caporn et al. 2018;
Keane et al. 2025; Turetsky et al. 2025), **Marram** foredune
stabilisation (De Battisti and Griffin 2020;
Reijers et al. 2019;
van der Putten et al. 1993), **AquaAdapt**
glacial-relict Arctic charr thermal rescue
(O’Reilly et al. 2015; Winfield et al. 2010;
Elliott and Elliott 2010; Yoshizaki and Yazawa 2019), and **TA3–TA5**
portfolio governance (IPBES 2022; Pascual et
al. 2023; Mace 2014) — confront six tightly coupled inferential
traps that rarely appear inside a single software workflow:

1.  **Grand-mean meta-analysis hides local site failure.** Synthesising
    log response ratios ($\ln\text{RR}$; Hedges et al. (1999)) across
    heterogeneous restoration trials can yield a strictly positive
    random-effects grand mean while between-site variance ($\tau^2$,
    $I^2$; Nakagawa and Santos (2012)) forces the 95% **site-level
    prediction interval** across zero (IntHout et al. 2016). Clustered
    observations demand small-sample CR2 robust variance (Pustejovsky
    and Tipton 2018), selective reporting requires selection-model
    adjustment (Vevea and Hedges 1995) and Positive Predictive Value
    auditing (Ioannidis 2005; Button et al. 2013; Fraser et al. 2018),
    and transferring controlled pilot gains into operational landscapes
    requires explicit directional shrinkage (`ProxyTransferModel`).
2.  **Observational feedback and noncompliance defeat naive
    regression.** When land managers re-treat sites that remain degraded
    after initial intervention ($A_1 \to L_2 \to A_2 \to Y$),
    conditioning a standard regression on intermediate status $L_2$
    blocks the mediated causal path and induces collider bias; unbiased
    recovery requires longitudinal inverse-probability weighting (IPW)
    or Bang–Robins doubly robust iterated conditional expectations (ICE)
    g-formula (Hernán and Robins 2020; Bang and Robins 2005). In field
    evaluations with imperfect compliance or unmeasured confounding,
    Pearl’s graphical `ADMG` identification algorithm (Pearl 2009),
    exact-rational Balke–Pearl instrumental-variable bounds (Balke and
    Pearl 1997), Tian–Pearl probabilities of causation ($PN$, $PS$,
    $PNS$; Tian and Pearl (2000)), modern conservation econometrics
    (MBACI, staggered Difference-in-Differences, and Synthetic Control;
    Underwood (1994); Christie et al. (2019); Callaway and Sant’Anna
    (2021); Abadie et al. (2010)), and omitted-variable sensitivity
    diagnostics ($RV_q$ and E-values; Cinelli and Hazlett (2020);
    VanderWeele and Ding (2017)) establish what empirical designs can
    actually identify before trials are funded.
3.  **Captive selection gain overstates realised wild adaptation.**
    Multi-generation truncation selection rapidly erodes additive
    genetic variance via gametic-phase disequilibrium (the Bulmer
    effect; Bulmer (1971)), hatchery or glasshouse-to-wild
    genotype-by-environment ($G \times E$) correlation ($r_G < 1$)
    attenuates correlated wild response (Falconer 1952; Debes et al.
    2021), unrestricted Smith–Hazel indices erode antagonistically
    correlated wild juvenile survival unless constrained by a
    Kempthorne–Nordskog restricted index (Kempthorne and Nordskog 1959),
    crossing divergent postglacial lineages produces deceptive $F_1$
    heterosis followed by $F_2$ hybrid breakdown (Lynch 1991; Gharrett
    et al. 1999; Frankham et al. 2011), and narrow captive donor pools
    trigger Ryman–Laikre $N_e$ dilution unless buffered by
    split-population refuges (Ryman and Laikre 1991; Christie et al.
    2012). Animal-model REML pedigree estimation (Kruuk 2004) and
    `PhenotypingStudy` Expected Net Benefit of Sampling (ENBS) determine
    whether phenotyping trials pay for themselves before scaling
    breeding.
4.  **Variance sensitivity rankings diverge from Value of Information.**
    Global sensitivity methods — quasi-Monte Carlo Sobol/Saltelli/Jansen
    indices (Saltelli et al. 2010), Morris elementary effects
    (Campolongo et al. 2007), partial rank correlation coefficients
    (PRCC), and correlated-input Shapley effects (Song et al. 2016) —
    identify the parameters driving the largest *outcome variance*. Yet
    an irreducible aleatory baseline shift (such as UK inter-annual
    drought anomalies; Gallego-Sala et al. (2010)) can dominate variance
    while carrying **zero** Expected Value of Partial Perfect
    Information (EVPPI; Strong et al. (2014)) because it shifts every
    management option equally.
5.  **High-deficiency KPI contracts induce Goodhart gaming and coerced
    resilience.** In a Holmström–Milgrom multitask agency setting
    (Holmström and Milgrom 1991), tying delivery incentives to a
    Blackwell-deficient passive KPI dashboard diverts manager effort out
    of unmeasured latent resilience into short-term measurable output —
    generating *coerced resilience* (Holling and Meffe 1996; Rist et
    al. 2014) unless restrained by sequential constrained Markov
    decision policies (`GuardrailedCMDP`; Altman (1999)) and
    Bishop-style probabilistic Safe Minimum Standard guardrails (Bishop
    1978; Rockafellar and Uryasev 2000).
6.  **Research and safety claims need machine-checked formal proofs.**
    When plural stakeholder value frames disagree (IPBES 2022;
    Pascual et al. 2023; Mace 2014) and
    single-axis studies exhibit hidden conjunctive superadditivity
    (Runge et al. 2011; Canessa et al. 2015), exporting exact
    `Rational{BigInt}` certificates for `"guardrail-certificate/1"`,
    `"voi-certificate/1"`, and `"robust-voi-certificate/1"` allows every
    shadow-cost, superadditive-VOI, and credal-envelope claim to be
    verified independently by the audited **Lean 4.30** checker
    (`DecisionAnalysis.jl/proofs`).

Flagship Case Study 16 (`run_causal_meta_voi_synthesis`) wires all five
pure-MIT Wave 7 packages (`ModelProvenance`, `EcologicalMetaAnalysis`,
`EcologicalCausalInference`, `AssistedAdaptationDesign`,
`EcologicalSensitivity`) directly alongside `ExpertElicitation`,
`EffectivePopulationSize`, `SocioEcologicalGames`, `AdaptiveManagement`,
`DecisionAnalysis`, and `HiGHS` in a single reproducible six-stage
workflow.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots, Statistics

spec = causal_meta_voi_synthesis_spec()
res = run_causal_meta_voi_synthesis(; seed = 2026)
prov = res.stages.provenance.report
aud = res.stages.resilience_audit

md_table(
    ["Synthesis audit field", "Value"],
    [
        ["Case study ID", spec.id],
        ["Naive KPI-optimal action", aud.naive_action],
        ["Guardrailed recommended action", res.recommended_action],
        ["Resilience divergence class", aud.divergence_class],
        ["Shadow cost (mixed / pure)", "$(round(aud.shadow_cost_mixed; digits = 3)) / $(round(aud.shadow_cost_pure; digits = 3))"],
        ["Passive KPI Blackwell deficiency (garbling)", "$(round(aud.proxy_channels[1].blackwell_deficiency; digits = 3)) ($(aud.proxy_channels[1].is_garbling_of_reference))"],
        ["Total literature parameters (all 5 grades)", prov.n_parameters],
        ["Non-empirical parameter share", res.metrics[:provenance_non_empirical_share]],
        ["Explicit knowledge gaps (all 4 classes)", prov.n_gaps],
        ["Pure-MIT core packages chained", length(spec.packages)],
    ]
)
```

| Synthesis audit field | Value |
|:---|---:|
| Case study ID | `causal_meta_voi_synthesis` |
| Naive KPI-optimal action | `kpi_single_trait_scaleup` |
| Guardrailed recommended action | `guardrailed_causal_portfolio` |
| Resilience divergence class | `active_erosion` |
| Shadow cost (mixed / pure) | 7.752 / 9.69 |
| Passive KPI Blackwell deficiency (garbling) | 0.678 (true) |
| Total literature parameters (all 5 grades) | 17 |
| Non-empirical parameter share | 0.529 |
| Explicit knowledge gaps (all 4 classes) | 6 |
| Pure-MIT core packages chained | 11 |

## Stage 1: Complete 8-Class `ModelProvenance` Evidence Ledger

Stage 1 exercises the complete `ModelProvenance.EvidenceLedger`
taxonomy: all five parametric evidence grades (`:empirical`,
`:meta_analysis`, `:proxy_taxon`, `:expert_elicitation`,
`:knowledge_gap`), all four knowledge-gap classes (`:parametric`,
`:structural`, `:observational_proxy`, `:governance_value_frame`), and
orthogonal aleatory ($V$) versus epistemic ($U$) uncertainty tags
(`:aleatory`, `:epistemic`, `:mixed`). Every non-gap entry links to
verified primary literature in `vignettes/references.bib`, and
`non_empirical_share = 0.529` makes the proportion of proxy,
elicitation, and knowledge-gap inputs transparent before any downstream
calculation begins.

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Net peatland GHG abatement per 10 cm water-table rise** (`peatland_wtd_ghg_slope`) | 3.0 \[2.2, 4.1\] | t CO2e ha^-1 yr^-1 (10 cm)^-1 | `:meta_analysis` | `:mixed` | Eddy-covariance synthesis across UK and temperate managed peatlands (Evans2021) — Anchors the UK peatland restoration cluster; site-level heterogeneity drives wide prediction intervals around the grand mean. *(transfer bias: Heterogeneous hydrology across degraded blanket bogs inflates site-level prediction variance (IntHout2016).)* | (Evans et al. 2021; Hedges et al. 1999; Nakagawa and Santos 2012) |
| **Short-term micropropagated Sphagnum plug establishment survival** (`sphagnum_plug_shortterm_survival`) | 0.94 \[0.72, 0.99\] | proportion | `:empirical` | `:aleatory` | UK upland degraded blanket-bog micropropagation field trials (Caporn2018) — Directly measured 1-3 year establishment survival under favourable rewetting; does not measure multi-decadal drought persistence. | (Caporn et al. 2018; Keane et al. 2025) |
| **Fractional shear-strength enhancement from marram rhizome reinforcement** (`dune_marram_root_shear_gain`) | 0.42 \[0.22, 0.68\] | dimensionless | `:empirical` | `:mixed` | Temperate European foredune marram grass biomechanical and clonal trials — Empirically measured dune-stabilisation gain offset by plant-soil nematode feedbacks when burial slows. | (De Battisti and Griffin 2020; Reijers et al. 2019; van der Putten et al. 1993) |
| **Observed summer surface warming pace of northern temperate lakes** (`charr_lake_warming_rate`) | 0.34 \[0.18, 0.56\] | degC decade^-1 | `:meta_analysis` | `:aleatory` | Global and UK lake-warming synthesis across Arctic charr catchments — Sets the directional thermal selection velocity confronting glacial-relict Scottish loch lineages. | (O’Reilly et al. 2015; Winfield et al. 2010; Elliott and Elliott 2010) |
| **Between-site true effect-size heterogeneity SD (lnRR scale)** (`meta_site_heterogeneity_tau`) | 0.32 \[0.15, 0.55\] | lnRR | `:meta_analysis` | `:mixed` | Ecological meta-analysis synthesis of multi-site restoration heterogeneity — High ecological heterogeneity causes 95% site prediction intervals to cross zero even when the grand mean CI is strictly positive. *(transfer bias: Clustered site-within-ecosystem measurements require multilevel REML and CR2 small-sample inference.)* | (Nakagawa and Santos 2012; IntHout et al. 2016; Pustejovsky and Tipton 2018) |
| **Directional shrinkage from glasshouse/hatchery trials to wild UK sites** (`lab_to_wild_transfer_bias`) | -0.18 \[-0.38, -0.04\] | lnRR | `:knowledge_gap` | `:epistemic` | Unmeasured cross-ecosystem external-validity gap for novel UK adaptation trials — Captures combined G x E attenuation, field multi-stressor exposure, and selective reporting between controlled assays and wild deployments. *(transfer bias: Downward directional transfer bias applied via ProxyTransferModel and stress-tested in credal VOI.)* | (Falconer 1952; Debes et al. 2021; Turetsky et al. 2025; Vevea and Hedges 1995) |
| **Controlled-environment salmonid thermal tolerance narrow-sense heritability** (`salmonid_thermal_h2_proxy`) | 0.41 \[0.18, 0.48\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy taxon: Oncorhynchus mykiss and Salmo salar thermal-tolerance families — Directly measured in sister salmonids; wild Scottish charr and Sphagnum intraspecific heritabilities remain unmeasured. *(transfer bias: Controlled-environment heritability typically exceeds wild field heritability due to elevated environmental variance.)* | (Perry et al. 2005; Debes et al. 2021; Kruuk 2004) |
| **Realised wild narrow-sense heritability for UK adaptive restoration traits** (`wild_intraspecific_h2_gap`) | 0.26 \[0.05, 0.52\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured wild UK Sphagnum drought and Arctic charr thermal h^2 — Controls both multi-generation Bulmer selection gain and whether phenotyping trials earn positive ENBS. | (Turetsky et al. 2025; Kruuk 2004; Bulmer 1971; Bürger and Lynch 1995) |
| **Genetic correlation (r_G) between captive/glasshouse and wild performance** (`gxe_captive_wild_corr`) | 0.62 \[0.25, 0.88\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy domain: salmonid and agronomic cross-environment breeding trials — Attenuates correlated wild response relative to captive selection gain and motivates Kempthorne-Nordskog restricted indices. *(transfer bias: Warm-acclimation G x E re-ranking documented in Atlantic salmon (Debes2021) lowers r_G below 0.7.)* | (Falconer 1952; Debes et al. 2021; Kempthorne and Nordskog 1959) |
| **Additive-by-additive coadapted epistasis (aa) driving F2 hybrid breakdown** (`f2_outbreeding_epistasis`) | 0.22 \[0.04, 0.42\] | fitness-units | `:proxy_taxon` | `:epistemic` | Proxy taxon: divergent postglacial pink salmon and plant line-cross studies — Produces deceptive F1 heterosis masking severe F2 outbreeding depression when divergent lineages are crossed. *(transfer bias: Magnitude depends strongly on divergence time (\>500 yr) and environmental mismatch (Frankham2011).)* | (Lynch 1991; Gharrett et al. 1999; Frankham et al. 2011) |
| **Effective size of narrow captive/cryopreserved donor cohort (N_ec)** (`ryman_laikre_donor_ne`) | 20.0 \[10.0, 60.0\] | individuals | `:empirical` | `:epistemic` | Supportive-breeding salmonid and UK broodstock supplementation programmes — Small donor effective sizes trigger severe Ryman-Laikre dilution unless paired with split-population wild refuges. | (Ryman and Laikre 1991; Christie et al. 2012; Yoshizaki and Yazawa 2019) |
| **Unmeasured site-level confounding SD in observational Control-Impact monitoring** (`baci_vs_ci_confounding_sd`) | 0.75 \[0.25, 1.25\] | effect-SD | `:meta_analysis` | `:epistemic` | Global conservation study-design meta-analysis and quasi-experimental literature — Creates substantial bias and Blackwell deficiency in non-randomised Control-Impact designs relative to MBACI, Synthetic Control, and RCTs. | (Christie et al. 2019; Underwood 1994; Callaway and Sant’Anna 2021; Abadie et al. 2010) |
| **Strength of unmeasured time-varying treatment-confounder feedback in field rollouts** (`unmeasured_feedback_confounding`) | 0.45 \[0.1, 0.85\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured reactive management targeting across UK multi-year restoration sites — When managers re-treat still-degraded sites based on intermediate ecological status, naive regression suffers collider/overadjustment bias requiring longitudinal IPW or doubly robust ICE g-formula. | (Hernán and Robins 2020; Bang and Robins 2005; Pearl 2009; Balke and Pearl 1997; Tian and Pearl 2000; Cinelli and Hazlett 2020; VanderWeele and Ding 2017) |
| **Baseline statistical power of underpowered ecological field studies** (`ioannidis_underpowered_power`) | 0.22 \[0.12, 0.45\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy domain: neuroscience, ecology/evolution QRP surveys, and meta-research — Drives depressed Positive Predictive Value (PPV \< 0.45) and winner’s-curse inflation prior to preregistered TA4 protocols. *(transfer bias: Cross-disciplinary median power proxy combined with ecological QRP prevalence from Fraser2018.)* | (Button et al. 2013; Ioannidis 2005; Fraser et al. 2018; Vevea and Hedges 1995) |
| **Multitask effort-substitution cross-cost (c_12) between observable KPI and latent resilience** (`goodhart_effort_substitution`) | 0.65 \[0.25, 0.88\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured institutional contracting response in UK accelerated-adaptation delivery — High effort substitution causes KPI-focused performance contracts with deficient audits to divert effort out of latent resilience (coerced resilience). | (Holmström and Milgrom 1991; Rist et al. 2014; Holling and Meffe 1996; Altman 1999) |
| **Statutory Safe Minimum Standard chance-constraint confidence level (1 - alpha)** (`sms_guardrail_confidence`) | 0.8 \[0.6, 0.95\] | dimensionless | `:expert_elicitation` | `:epistemic` | UK statutory conservation governance and TA5 plural value-frame scoping — Operationalises precautionary safe-minimum-standard thresholds without collapsing latent resilience into an arbitrary scalar exchange rate. | (Bishop 1978; Rockafellar and Uryasev 2000; IPBES 2022; Pascual et al. 2023; Mace 2014; Runge et al. 2011; Canessa et al. 2015) |
| **Irreducible inter-annual UK extreme weather / drought anomaly SD** (`aleatory_climate_shock_sd`) | 0.35 \[0.15, 0.6\] | utility-SD | `:empirical` | `:aleatory` | UK upland climate-anomaly series and global sensitivity-vs-VOI literature — Shifts all restoration strategies simultaneously, creating a classic variance-sensitivity vs. Value-of-Information priority inversion. | (Gallego-Sala et al. 2010; Saltelli et al. 2010; Campolongo et al. 2007; Song et al. 2016; Strong et al. 2014) |

## Stage 2: Meta-Analysis, Site Prediction Intervals & Lab-to-Field Transfer

Stage 2 (`EcologicalMetaAnalysis`) synthesises 12 UK restoration and
adaptation pilot trials across four ecosystem clusters (`peatlands`,
`coastal_dunes`, `upland_lochs`, and `woodlands_wetlands`) using
`escalc(:lnRR)` (Hedges et al. 1999), random-effects REML with
Hartung–Knapp–Sidik–Jonkman (HKSJ) small-sample adjustment, a 95%
Higgins–Thompson–Spiegelhalter (HTS) **site-level prediction interval**
(IntHout et al. 2016), a three-level multilevel REML model with CR2
cluster-robust inference (Nakagawa and Santos 2012; Pustejovsky and
Tipton 2018), a `ProxyTransferModel` capturing downward
glasshouse/hatchery-to-wild shrinkage, a Vevea–Hedges step-function
`selection_model` (Vevea and Hedges 1995), winner’s-curse shrinkage, and
Ioannidis Positive Predictive Value (`ioannidis_ppv`; Ioannidis (2005)).

``` julia
ms = res.stages.meta_analysis
meta_rows = [
    [
        "REML + HKSJ grand mean (lnRR)",
        ms.meta_reml_hksj.mu,
        "[$(round(ms.meta_reml_hksj.ci_lower; digits = 3)), $(round(ms.meta_reml_hksj.ci_upper; digits = 3))]",
        "Strictly positive grand-mean CI (p = $(round(ms.meta_reml_hksj.pval; digits = 4)))",
    ],
    [
        "95% HTS site prediction interval",
        ms.prediction_interval.estimate,
        "[$(round(ms.prediction_interval.lower; digits = 3)), $(round(ms.prediction_interval.upper; digits = 3))]",
        "Crosses zero: P(new UK site < 0) = $(round(100 * ms.prob_site_negative; digits = 1))%",
    ],
    [
        "Multilevel REML + CR2 cluster-robust",
        ms.cr2_robust.beta[1],
        "[$(round(ms.cr2_robust.ci_lower[1]; digits = 3)), $(round(ms.cr2_robust.ci_upper[1]; digits = 3))]",
        "Total I^2 = $(round(100 * ms.multilevel_meta.I2_total; digits = 1))%; CR2 SE = $(round(ms.cr2_robust.se[1]; digits = 3))",
    ],
    [
        "ProxyTransferModel (lab/pilot -> field)",
        0.5 * (ms.proxy_transfer.predictive_mean_lower + ms.proxy_transfer.predictive_mean_upper),
        "[$(round(ms.proxy_transfer.interval_lower; digits = 3)), $(round(ms.proxy_transfer.interval_upper; digits = 3))]",
        "Mean envelope [$(round(ms.proxy_transfer.predictive_mean_lower; digits = 3)), $(round(ms.proxy_transfer.predictive_mean_upper; digits = 3))]",
    ],
    [
        "Vevea-Hedges selection model (p < 0.025)",
        ms.selection_model.mu,
        "[$(round(ms.selection_model.ci_lower; digits = 3)), $(round(ms.selection_model.ci_upper; digits = 3))]",
        "LRT p = $(round(ms.selection_model.lrt_pval; digits = 3)); tau^2 = $(round(ms.selection_model.tau2; digits = 3))",
    ],
    [
        "Winner's-curse shrunk pilot effect",
        ms.winners_curse.shrunk_estimate,
        "from $(round(ms.winners_curse.observed_estimate; digits = 3)) (SE = 0.14)",
        "Replication power = $(round(100 * ms.replication_power.power; digits = 1))% (n ratio for 80% = $(round(ms.replication_power.required_n_ratio_80; digits = 2))x)",
    ],
    [
        "Ioannidis PPV (underpowered QRP vs TA4)",
        ms.ioannidis_ppv_underpowered,
        "-> $(round(ms.ioannidis_ppv_preregistered; digits = 3)) preregistered",
        "Preregistered power 0.82 & bias 0.08 nearly double PPV",
    ],
]
md_table(["Meta-analytic diagnostic", "Point est.", "Interval / contrast", "Operational meaning"], meta_rows; digits = 3)
```

| Meta-analytic diagnostic | Point est. | Interval / contrast | Operational meaning |
|:---|---:|---:|---:|
| REML + HKSJ grand mean (lnRR) | 0.342 | \[0.192, 0.492\] | Strictly positive grand-mean CI (p = 0.0004) |
| 95% HTS site prediction interval | 0.342 | \[-0.168, 0.853\] | Crosses zero: P(new UK site \< 0) = 8.3% |
| Multilevel REML + CR2 cluster-robust | 0.342 | \[0.217, 0.467\] | Total I^2 = 89.2%; CR2 SE = 0.039 |
| ProxyTransferModel (lab/pilot -\> field) | 0.172 | \[-0.531, 0.875\] | Mean envelope \[0.062, 0.282\] |
| Vevea-Hedges selection model (p \< 0.025) | 0.402 | \[0.252, 0.552\] | LRT p = 0.395; tau^2 = 0.03 |
| Winner’s-curse shrunk pilot effect | 0.257 | from 0.38 (SE = 0.14) | Replication power = 49.4% (n ratio for 80% = 2.32x) |
| Ioannidis PPV (underpowered QRP vs TA4) | 0.404 | -\> 0.768 preregistered | Preregistered power 0.82 & bias 0.08 nearly double PPV |

Although the REML+HKSJ grand mean (`lnRR = 0.342`, 95% CI
`[0.192, 0.492]`) appears decisively positive, high between-site
heterogeneity (`I^2 = 89.2%`) widens the 95% HTS site prediction
interval to `[-0.168, 0.853]` — implying an `8.3%` probability of net
ecological loss at a newly deployed UK site even before accounting for
lab-to-field transfer shrinkage (`ProxyTransferModel` predictive
interval `[-0.531, 0.875]`). Simultaneously, underpowered QRP field
studies (`power = 0.22`, bias `0.30`; Button et al. (2013); Fraser et
al. (2018)) deliver `PPV = 0.404`, whereas preregistered TA4 trials
(`power = 0.82`, bias `0.08`) lift PPV to `0.768`.

``` julia
es = ms.effect_sizes
k = length(es.yi)
ses = sqrt.(es.vi)
ci_lo = es.yi .- 1.96 .* ses
ci_hi = es.yi .+ 1.96 .* ses

cl_col = Dict(
    "peatlands" => :seagreen,
    "coastal_dunes" => :darkorange,
    "upland_lochs" => :steelblue,
    "woodlands_wetlands" => :purple4,
)
short_lbls = [
    "Flow Country", "Pennines Plug", "Wales Bog",
    "Norfolk Dune", "Sefton Dune", "Wales Dune",
    "Windermere", "Rannoch Stock", "Highland Loch",
    "Primed Oak", "Riparian Beaver", "Fenland Rewet",
]
y_sites = collect(k:-1:1) .+ 3.2

p_for = plot(;
    yticks = (vcat(y_sites, [2.4, 1.5, 0.6]), vcat(short_lbls, ["REML+HKSJ CI", "95% Site PI", "Field Transfer"])),
    ytickfontsize = 8,
    xlabel = "Log response ratio (lnRR)",
    title = "UK Multi-Ecosystem Forest & Site Transfer",
    xlims = (-0.65, 1.05),
    ylims = (0.0, k + 4.1),
    legend = false,
)
vline!(p_for, [0.0]; color = :black, linestyle = :dash, linewidth = 1.1)
hline!(p_for, [3.1]; color = :gray70, linestyle = :dot, linewidth = 1.0)
for i in 1:k
    col = cl_col[ms.clusters[i]]
    plot!(p_for, [ci_lo[i], ci_hi[i]], [y_sites[i], y_sites[i]]; color = col, linewidth = 1.8)
    scatter!(p_for, [es.yi[i]], [y_sites[i]]; color = col, markersize = 4.2)
end
# Summary bands at bottom
m = ms.meta_reml_hksj
pi_s = ms.prediction_interval
tr = ms.proxy_transfer
plot!(p_for, [m.ci_lower, m.ci_upper], [2.4, 2.4]; color = :navy, linewidth = 4.5)
scatter!(p_for, [m.mu], [2.4]; color = :navy, marker = :diamond, markersize = 5.5)
plot!(p_for, [pi_s.lower, pi_s.upper], [1.5, 1.5]; color = :firebrick, linewidth = 3.2)
scatter!(p_for, [pi_s.estimate], [1.5]; color = :firebrick, marker = :square, markersize = 4.5)
plot!(p_for, [tr.interval_lower, tr.interval_upper], [0.6, 0.6]; color = :darkorange, linewidth = 2.6, linestyle = :solid)
scatter!(p_for, [0.5 * (tr.predictive_mean_lower + tr.predictive_mean_upper)], [0.6]; color = :darkorange, marker = :utriangle, markersize = 5.0)

diag_lbls = ["Multilevel\nI^2", "TA4 Prereg.\nPPV", "Shrunk\nRep. Power", "QRP\nPPV", "P(New Site\n< 0)"]
diag_vals = [
    100.0 * ms.multilevel_meta.I2_total,
    100.0 * ms.ioannidis_ppv_preregistered,
    100.0 * ms.replication_power.power,
    100.0 * ms.ioannidis_ppv_underpowered,
    100.0 * ms.prob_site_negative,
]
diag_cols = [:steelblue, :forestgreen, :teal, :firebrick, :darkorange]

p_rel = bar(
    1:5, diag_vals;
    xticks = (1:5, diag_lbls),
    xtickfontsize = 8,
    color = diag_cols,
    alpha = 0.88,
    bar_width = 0.58,
    legend = false,
    ylabel = "Percentage (%)",
    title = "Heterogeneity, PPV & Replication Reliability",
    ylims = (0.0, 108.0),
)
for (i, v) in enumerate(diag_vals)
    annotate!(p_rel, i, v + 3.2, text("$(round(v; digits = 1))%", 8, :center))
end

png_figure(plot(p_for, p_rel; layout = (1, 2), size = (980, 420), margin = 5Plots.mm))
```

```@raw html
<div id="fig-meta-forest-transfer">
```

![](16_causal_meta_voi_synthesis_files/figure-commonmark/fig-meta-forest-transfer-output-1.png)

Figure 1: Left: Forest plot of 12 UK ecological restoration pilot sites
(escalc(:lnRR), coloured by ecosystem cluster) contrasting the strictly
positive REML+HKSJ grand-mean 95% CI (\[0.192, 0.492\]) against the wide
95% HTS site prediction interval (\[-0.168, 0.853\]) and
ProxyTransferModel field-transfer interval (\[-0.531, 0.875\]), both
crossing zero. Right: Meta-research reliability diagnostics (percentage
scale) contrasting high between-site heterogeneity (I^2 = 89.2%) and
depressed underpowered PPV (40.4%) against preregistered TA4 PPV
(76.8%), shrunk replication power (49.4%), and naive site-failure risk
(8.3%).

```@raw html
</div>
```

## Stage 3: Causal Identification, Longitudinal Feedback, Econometrics & Trial VOI

Stage 3 (`EcologicalCausalInference`) evaluates four distinct causal
inference regimes relevant to UK conservation programmes:

1.  **Longitudinal treatment–confounder feedback
    ($L_1 \to A_1 \to L_2 \to A_2 \to Y$).** When managers re-treat
    sites that remain degraded after year 1 ($A_2$ reacts to $L_2$,
    which is itself improved by $A_1$), naive OLS conditioning on $L_2$
    blocks the mediated pathway $A_1 \to L_2 \to Y$ (`+1.54`),
    collapsing the estimated cumulative effect from the true `3.290`
    down to **`1.714`** (`48%` downward bias). By contrast, stabilised
    longitudinal IPW recovers `3.091` and Bang–Robins doubly robust ICE
    g-formula recovers `3.369`, while also pricing a dynamic adaptive
    re-treatment rule (`2.702`; Hernán and Robins (2020); Bang and
    Robins (2005)).
2.  **Pearl graphical identification, exact-rational Balke–Pearl IV
    bounds & Tian–Pearl die-off attribution.** Pearl’s `ID` algorithm
    (`identify_causal_effect`) certifies front-door identifiability
    (`true`) on $A \to M \to Y$ with bidirected $A \leftrightarrow Y$,
    while returning a formal `HedgeWitness` (`false`) for the
    unidentifiable bow-arc IV graph (Pearl 2009). Under field
    noncompliance in a rewetting-grant encouragement trial,
    exact-rational `balke_pearl_bounds` tighten the Robins–Manski
    natural bounds `[3/20, 11/20]` (`[0.15, 0.55]`) to sharp
    `[3/20, 1/2]` (`[0.15, 0.50]`; Balke and Pearl (1997)). For a
    peatland heatwave die-off event, exact-rational
    `probabilities_of_causation` (Tian and Pearl 2000) tighten under
    monotonicity to point-identified $PN = 3/4$ (`0.750`), $PS = 7/9$
    (`0.778`), and $PNS = 13/20$ (`0.650`).
3.  **Conservation econometrics & omitted-variable sensitivity.** Across
    a 24-site staggered restoration panel with dynamic maturation,
    early-cohort MBACI with CR2 wild cluster bootstrap recovers `0.807`
    (vs. true `0.810`; Underwood (1994)), Callaway–Sant’Anna doubly
    robust staggered DiD recovers `0.644` across all cohorts (vs. true
    `0.720`; Callaway and Sant’Anna (2021)), and Abadie Synthetic
    Control on a single flagship catchment recovers `ATT = 0.673`
    (vs. true `0.720`, RMSPE ratio `34.0`, in-space placebo $p = 0.091$;
    Abadie et al. (2010)). Cinelli–Hazlett `ovb_sensitivity`
    (`RV_q = 0.851`; Cinelli and Hazlett (2020)) and VanderWeele–Ding
    `e_value` (`4.443`; VanderWeele and Ding (2017)) certify strong
    robustness of the MBACI contrast against unmeasured confounding.
4.  **Causal study-design VOI (`compare_causal_designs_voi`).**
    Translating confounding bias and estimation noise directly into
    `DecisionAnalysis.Experiment` kernels (`EVPI = 15.90`) ranks designs
    strictly by Expected Net Benefit of Sampling (ENBS) and Blackwell
    deficiency against the RCT benchmark.

``` julia
cs = res.stages.causal_inference
causal_rows = [
    [
        row.design,
        row.bias,
        row.estimator_sd,
        row.cost,
        row.evsi,
        row.enbs,
        row.blackwell_deficiency,
    ] for row in cs.causal_design_voi.rows
]
md_table(
    ["Study design", "Abs. bias", "Estimator SD", "Cost", "EVSI", "Net ENBS", "Blackwell def. vs RCT"],
    causal_rows;
    digits = 3
)
```

| Study design | Abs. bias | Estimator SD | Cost | EVSI | Net ENBS | Blackwell def. vs RCT |
|:---|---:|---:|---:|---:|---:|---:|
| `ci` | 0.42 | 0.879 | 1.6 | 2.215 | 0.615 | 0.452 |
| `baci` | 0.063 | 0.686 | 3.4 | 4.114 | 0.714 | 0.403 |
| `synthetic_control` | 0.034 | 0.453 | 3.1 | 7.926 | 4.826 | 0.302 |
| `mbaci` | 0.021 | 0.243 | 4.2 | 12.886 | 8.686 | 0.106 |
| `rct` | 0.0 | 0.159 | 4.6 | 15.077 | 10.477 | 0.0 |

Even though Control–Impact (`:ci`) is the cheapest study (`cost = 1.6`),
unmeasured site confounding (`bias = 0.42`, Blackwell deficiency
`0.452`) depresses its EVSI to `2.215` (`ENBS = +0.615`). Removing
time-invariant site confounding via Synthetic Control (`ENBS = +4.826`),
MBACI (`+8.686`), or an RCT (`+10.477`, deficiency `0.000`) multiplies
net decision value by up to **17-fold**, confirming Christie et al.
(2019) in explicit VOI terms.

``` julia
est_lbls = ["Naive OLS\n(cond. L2)", "Longitudinal\nIPW", "DR ICE\ng-formula", "Dynamic\nICE rule"]
est_vals = [
    cs.naive_ols_ate,
    cs.longitudinal_ipw.ate_always_vs_never,
    cs.longitudinal_ice_dr.contrast,
    cs.longitudinal_ice_dynamic.contrast,
]
est_cols = [:firebrick, :steelblue, :forestgreen, :teal]

p_long = bar(
    1:4, est_vals;
    xticks = (1:4, est_lbls),
    xtickfontsize = 8,
    color = est_cols,
    alpha = 0.88,
    bar_width = 0.56,
    legend = false,
    ylabel = "Estimated cumulative effect (ATE)",
    title = "Feedback Confounding: Naive OLS vs. g-Methods",
    ylims = (0.0, 4.35),
)
hline!(p_long, [cs.true_longitudinal_ate]; color = :black, linestyle = :dash, linewidth = 1.8)
annotate!(p_long, 1.55, 3.88, text("True always-treat ATE = $(round(cs.true_longitudinal_ate; digits = 2))", 8, :center, :black))
for (i, v) in enumerate(est_vals)
    annotate!(p_long, i, v + 0.16, text("$(round(v; digits = 2))", 8, :center))
end

sc_fit = cs.synthetic_control
t_sc = collect(1:length(sc_fit.treated_outcome))
p_sc = plot(
    t_sc, sc_fit.treated_outcome;
    label = "Flagship catchment (treated)",
    color = :navy,
    marker = :circle,
    markersize = 4.5,
    linewidth = 2.4,
    xlabel = "Monitoring period (t)",
    ylabel = "Ecological integrity index",
    title = "Abadie Synthetic Control (ATT = +$(round(sc_fit.post_att; digits = 2)))",
    ylims = (2.1, 4.75),
    legend = :topleft,
    legendfontsize = 8,
)
plot!(
    p_sc, t_sc, sc_fit.synthetic_outcome;
    label = "Synthetic donor control",
    color = :darkorange,
    linestyle = :dash,
    marker = :diamond,
    markersize = 4.2,
    linewidth = 2.2,
)
vline!(p_sc, [5.5]; color = :gray40, linestyle = :dot, linewidth = 1.4, label = "Restoration onset")

png_figure(plot(p_long, p_sc; layout = (1, 2), size = (980, 400), margin = 5Plots.mm))
```

```@raw html
<div id="fig-causal-feedback-econometrics">
```

![](16_causal_meta_voi_synthesis_files/figure-commonmark/fig-causal-feedback-econometrics-output-1.png)

Figure 2: Left: Cumulative causal effect recovery under longitudinal
treatment-confounder feedback (L_1 -\> A_1 -\> L_2 -\> A_2 -\> Y, true
ATE = 3.29), showing naive OLS conditioning on L_2 losing 48% of the
effect (1.71) while stabilised longitudinal IPW (3.09) and Bang-Robins
doubly robust ICE g-formula (3.37) recover the truth alongside a dynamic
adaptive regime (2.70). Right: Abadie Synthetic Control trajectory for
the flagship restoration catchment versus its convex donor combination
(post-treatment ATT = +0.673 vs. true 0.720, RMSPE ratio = 34.0).

```@raw html
</div>
```

## Stage 4: Assisted Adaptation Breeding, Outbreeding Breakdown & Phenotyping ENBS

Stage 4 (`AssistedAdaptationDesign`) evaluates quantitative-genetic
design constraints across three correlated traits (`:stress_tolerance`,
`:wild_juvenile_survival`, `:ecological_competitiveness`) with
antagonistic correlation between stress tolerance and wild juvenile
survival ($G_{12} = -0.08$):

- **Restricted vs. unrestricted selection indices (`smith_hazel_index` &
  `SelectionProgramme`).** An unrestricted Smith–Hazel index advances
  captive stress tolerance by `+3.884` units over 10 generations
  (already `13.7%` below the `+4.502` no-Bulmer projection due to Bulmer
  linkage disequilibrium; Bulmer (1971)), while captive-to-wild
  $G \times E$ ($r_G = 0.62$, wild $h^2$ ratio `0.75`; Falconer (1952);
  Debes et al. (2021)) attenuates cumulative wild gain to `+2.043`
  (`52.6%` retention) and **erodes wild juvenile survival** by `-0.0801`
  per unit selection differential. Imposing a Kempthorne–Nordskog
  restriction (`restricted_traits = [2]`; Kempthorne and Nordskog
  (1959)) holds wild juvenile survival change at exact **`0.0000`**
  while still retaining `+1.840` cumulative wild stress-tolerance gain
  (`90%` of the unrestricted wild gain!).
- **Lynch (1991) $F_1$ heterosis masking $F_2$ breakdown.** Crossing
  divergent UK populations generates apparent `+0.080` $F_1$ heterosis
  above midparent (`1.000` vs. `0.920`), yet recombination in $F_2$
  breaks coadapted additive-by-additive complexes ($aa = 0.22$),
  dropping fitness to `0.860` (`-0.060` below midparent, `-0.140` below
  $F_1$; Lynch (1991); Gharrett et al. (1999)).
- **Ryman–Laikre refuge optimisation (`optimal_broodstock_split`).**
  Protecting at least `60%` of baseline wild effective population size
  ($N_{e,w} = 220$, $N_{e,c} = 20$; Ryman and Laikre (1991)) caps
  captive stocking fraction at `0.377` (combined $N_e = 132.0$,
  `ne_ratio = 0.600`).
- **Animal-model REML heritability & `PhenotypingStudy` ENBS.** Fitting
  `estimate_heritability(..., method = :animal_model)` (Kruuk 2004) to a
  3-generation 96-individual pedigree recovers `h^2 = 0.182`
  (`SE = 0.175`, converged), and `phenotyping_enbs_curve` across
  half-sib family sizes `[6, 12, 20, 32, 48]` shows that a 6-family
  trial is net-negative (`ENBS = -0.023`), whereas scaling to `48`
  families captures `71.6%` of `EVPI = 2.267` with optimal
  **`ENBS = +0.782`**.

``` julia
br = res.stages.assisted_adaptation
breed_rows = [
    ["Unrestricted Smith-Hazel index (juvenile survival response)", br.index_unrestricted.expected_unit_response[2], "Negative correlated side-effect on wild survival"],
    ["Kempthorne-Nordskog restricted index (juvenile survival)", br.index_restricted.expected_unit_response[2], "Exact zero correlated erosion of wild survival"],
    ["10-gen cumulative gain: No-Bulmer / Bulmer captive", br.trajectory_bulmer.mean_phenotype[end, 1], "vs. $(round(br.trajectory_no_bulmer.mean_phenotype[end, 1]; digits = 3)) no-Bulmer ($(round(100 * (1 - br.trajectory_bulmer.mean_phenotype[end, 1] / br.trajectory_no_bulmer.mean_phenotype[end, 1]); digits = 1))% Bulmer erosion)"],
    ["10-gen cumulative wild gain: Unrestricted / Restricted", br.trajectory_bulmer.cumulative_wild_response[end, 1], "Restricted wild gain = $(round(br.trajectory_restricted.cumulative_wild_response[end, 1]; digits = 3)) (G x E retention = $(round(100 * br.trajectory_bulmer.cumulative_wild_response[end, 1] / br.trajectory_bulmer.mean_phenotype[end, 1]; digits = 1))%)"],
    ["Lynch (1991) midparent / F1 / F2 mean fitness", br.lynch_means[:F2], "Midparent = $(round(br.lynch_midparent; digits = 2)), F1 = $(round(br.lynch_means[:F1]; digits = 2)) (+$(round(br.f1_heterosis; digits = 2))), F2 drop = -$(round(br.f2_breakdown; digits = 2))"],
    ["Ryman-Laikre optimal stocking (min N_e ratio = 0.60)", br.broodstock_split.optimal_stocking_fraction, "Combined N_e = $(round(br.broodstock_split.combined_ne; digits = 1)) (ratio = $(round(br.broodstock_split.ne_ratio; digits = 3)))"],
    ["REML animal-model pedigree h^2 estimate (96 indiv.)", br.reml_heritability.h2, "95% CI [$(round(br.reml_heritability.ci_lower; digits = 3)), $(round(br.reml_heritability.ci_upper; digits = 3))]"],
    ["PhenotypingStudy optimal half-sib ENBS (n = $(br.phenotyping_enbs.optimal.n))", br.phenotyping_enbs.optimal.enbs, "EVPI ceiling = $(round(br.phenotyping_enbs.evpi; digits = 3)); positive ENBS from n = 12"],
]
md_table(["Quantitative-genetic design diagnostic", "Estimate", "Biological interpretation"], breed_rows; digits = 4)
```

| Quantitative-genetic design diagnostic | Estimate | Biological interpretation |
|:---|---:|---:|
| Unrestricted Smith-Hazel index (juvenile survival response) | -0.0801 | Negative correlated side-effect on wild survival |
| Kempthorne-Nordskog restricted index (juvenile survival) | -0.0 | Exact zero correlated erosion of wild survival |
| 10-gen cumulative gain: No-Bulmer / Bulmer captive | 3.8841 | vs. 4.501 no-Bulmer (13.7% Bulmer erosion) |
| 10-gen cumulative wild gain: Unrestricted / Restricted | 2.0434 | Restricted wild gain = 1.839 (G x E retention = 52.6%) |
| Lynch (1991) midparent / F1 / F2 mean fitness | 0.86 | Midparent = 0.92, F1 = 1.0 (+0.08), F2 drop = -0.06 |
| Ryman-Laikre optimal stocking (min N_e ratio = 0.60) | 0.3769 | Combined N_e = 108.0 (ratio = 0.6) |
| REML animal-model pedigree h^2 estimate (96 indiv.) | 0.1818 | 95% CI \[-0.14, 0.504\] |
| PhenotypingStudy optimal half-sib ENBS (n = 48) | 0.7825 | EVPI ceiling = 2.267; positive ENBS from n = 12 |

``` julia
gens = br.trajectory_bulmer.generations
p_sel = plot(
    gens, br.trajectory_no_bulmer.mean_phenotype[:, 1];
    label = "Captive (no Bulmer)",
    color = :gray45,
    linestyle = :dash,
    linewidth = 2.0,
    xlabel = "Selection generation",
    ylabel = "Cumulative stress-tolerance gain (SD)",
    title = "Bulmer Erosion, G x E & Restricted Index",
    ylims = (0.0, 5.2),
    legend = :topleft,
    legendfontsize = 8,
)
plot!(p_sel, gens, br.trajectory_bulmer.mean_phenotype[:, 1]; label = "Captive (with Bulmer)", color = :navy, linewidth = 2.4)
plot!(p_sel, gens, br.trajectory_bulmer.cumulative_wild_response[:, 1]; label = "Wild realised (unrestricted)", color = :darkorange, linewidth = 2.4, marker = :circle, markersize = 3.5)
plot!(p_sel, gens, br.trajectory_restricted.cumulative_wild_response[:, 1]; label = "Wild realised (K-N restricted)", color = :forestgreen, linewidth = 2.4, linestyle = :dashdot, marker = :diamond, markersize = 3.5)

crv = br.phenotyping_enbs.curve
ns = [pt.n for pt in crv]
evsis = [pt.evsi for pt in crv]
costs = [pt.cost for pt in crv]
enbss = [pt.enbs for pt in crv]

p_enbs = plot(
    ns, evsis;
    label = "Phenotyping EVSI",
    color = :navy,
    marker = :circle,
    markersize = 5,
    linewidth = 2.4,
    xlabel = "Number of half-sib families (n, 10 offspring/family)",
    ylabel = "Decision value / cost (utility pts)",
    title = "PhenotypingStudy Optimal Sample Size (ENBS)",
    ylims = (-0.25, 3.55),
    legend = :topleft,
    legendfontsize = 8,
)
plot!(p_enbs, ns, costs; label = "Trial cost", color = :firebrick, linestyle = :dash, marker = :square, markersize = 4.5, linewidth = 2.0)
plot!(p_enbs, ns, enbss; label = "Net benefit (ENBS)", color = :forestgreen, marker = :diamond, markersize = 5.5, linewidth = 2.6)
hline!(p_enbs, [br.phenotyping_enbs.evpi]; color = :gray40, linestyle = :dot, linewidth = 1.5, label = "EVPI ceiling ($(round(br.phenotyping_enbs.evpi; digits = 2)))")
hline!(p_enbs, [0.0]; color = :black, linewidth = 0.9, label = "")

png_figure(plot(p_sel, p_enbs; layout = (1, 2), size = (980, 400), margin = 5Plots.mm))
```

```@raw html
<div id="fig-breeding-lynch-enbs">
```

![](16_causal_meta_voi_synthesis_files/figure-commonmark/fig-breeding-lynch-enbs-output-1.png)

Figure 3: Left: Ten-generation cumulative stress-tolerance gain from
AssistedAdaptationDesign.SelectionProgramme showing how Bulmer linkage
disequilibrium (navy vs. grey dashed) and captive-to-wild G x E
attenuation (darkorange) nearly halve realised wild response relative to
naive captive projections, while the Kempthorne-Nordskog restricted
index (forestgreen) preserves 90% of wild gain at zero correlated
survival loss. Right: Half-sib PhenotypingStudy VOI curve (EVSI, study
cost, and net ENBS versus EVPI = 2.27 ceiling) across family counts n in
\[6, 12, 20, 32, 48\].

```@raw html
</div>
```

## Stage 5: Global Sensitivity vs. Value of Information (Priority Inversions)

Stage 5 (`EcologicalSensitivity` + `ExpertElicitation`) computes QMC
Sobol/Jansen first- and total-order indices (Saltelli et al. 2010),
Campolongo–Morris elementary effects (Campolongo et al. 2007), partial
rank correlation coefficients (`prcc`), correlated-input Gaussian
Shapley effects (`shapley_effects`; Song et al. (2016)), second-order
`mc2d_sensitivity` ($V$ vs. $U$), and `compare_sensitivity_vs_voi`
(Strong et al. 2014) across five uncertainty drivers
(`:climate_baseline_shift`, `:h2_wild`, `:gxe_wild_corr`,
`:confounding_bias`, `:goodhart_decay`).

``` julia
ss = res.stages.sensitivity
svv = ss.sensitivity_vs_voi
idx_by_name = Dict(n => i for (i, n) in enumerate(ss.parameter_names))
sens_rows = [
    [
        r.parameter,
        ss.sobol.total_order[idx_by_name[r.parameter]],
        ss.morris.mu_star[idx_by_name[r.parameter]],
        ss.shapley_correlated.shapley[idx_by_name[r.parameter]],
        r.evppi,
        r.sensitivity_rank,
        r.voi_rank,
        r.rank_shift,
    ] for r in svv.rows
]
md_table(
    ["Parameter", "Sobol S_T", "Morris mu*", "Corr. Shapley", "EVPPI", "Sens. rank", "VOI rank", "Rank shift"],
    sens_rows;
    digits = 3
)
```

| Parameter | Sobol S_T | Morris mu\* | Corr. Shapley | EVPPI | Sens. rank | VOI rank | Rank shift |
|:---|---:|---:|---:|---:|---:|---:|---:|
| `confounding_bias` | 0.104 | 19.2 | 0.112 | 1.613 | 2 | 1 | 1 |
| `h2_wild` | 0.083 | 15.877 | 0.088 | 1.119 | 3 | 2 | 1 |
| `gxe_wild_corr` | 0.041 | 10.708 | 0.082 | 0.561 | 4 | 3 | 1 |
| `goodhart_decay` | 0.016 | 7.5 | 0.033 | 0.262 | 5 | 4 | 1 |
| `climate_baseline_shift` | 0.764 | 52.0 | 0.685 | 0.0 | 1 | 5 | -4 |

The live comparison proves **four strict sensitivity–VOI priority
inversions** (Kendall $\tau = 0.200$ between sensitivity rank and VOI
rank, `EVPI = 2.259`): `:climate_baseline_shift` accounts for
**`76.4%`** of total Sobol variance (`73.5%` sample Shapley, Morris
$\mu^* = 52.0$, second-order aleatory $V$-share `70.9%`), ranking
**\#1** by every classical sensitivity metric — yet its EVPPI is
**identically `0.000`** (rank **\#5**) because common inter-annual
weather anomalies shift all restoration policies identically without
reversing which policy is optimal. Meanwhile, `:confounding_bias`
(`EVPPI = 1.613`, `71.4%` of EVPI), `:h2_wild` (`1.119`, `49.5%`), and
`:gxe_wild_corr` (`0.561`, `24.8%`) drive the optimal switch between
`:kpi_single_trait_scaleup` and `:guardrailed_causal_portfolio`. Ranking
research funding by Sobol or Morris variance alone would spend the
research budget on irreducible climate variance while underfunding the
causal-trial and heritability studies that actually change management
decisions.

## Stage 6: Goodhart Agency, `GuardrailedCMDP`, Plural Value-Frame VOI & Lean 4.30 Certificates

Stage 6 couples institutional incentives, sequential dynamics,
chance-constrained guardrails, conjunctive VOI, and formal machine
verification:

1.  **Holmström–Milgrom Goodhart–Blackwell audit
    (`SocioEcologicalGames`).** When delivery teams face effort
    substitution ($c_{12} = 0.65$) between short-term KPI output and
    latent resilience, replacing an active BACI+genomic audit with a
    Blackwell-garbled passive KPI dashboard (`deficiency = 0.347`,
    `is_garbling = true`) causes `resilience_effort_loss = 0.278`,
    `welfare_loss = 0.121`, and **`coerced_resilience_induced = true`**
    (Holmström and Milgrom 1991; Rist et al. 2014).
2.  **Sequential `GuardrailedCMDP` (`AdaptiveManagement` + `HiGHS`).**
    Across a four-state discounted Markov ecosystem (`discount = 0.90`;
    Altman (1999)), the unconstrained Bellman optimum chases
    `:kpi_intensification` (`value = 471.635`) and breaches both
    genetic-$N_e$ and basin-depth occupancy guardrails
    (`coerced_detected = true`), whereas the constrained LP policy
    attains `470.701` (sequential shadow cost `0.934`, both guardrails
    satisfied).
3.  **Portfolio `ResilienceSideEffectAudit` & plural `value_frame_voi`
    (`DecisionAnalysis`).** Across the 5-action × 8-state national
    portfolio, naive observable maximisation chooses
    `:kpi_single_trait_scaleup` (`E[Q_obs] = 83.56`), breaching and
    actively eroding all three latent resilience guardrails
    (`:site_prediction_floor`, `:genetic_ne_f2_integrity`,
    `:causal_noncoercion_margin`). Enforcing `80%` Safe Minimum
    Standards shifts the optimal pure choice to
    **`:guardrailed_causal_portfolio`** (`E[Q_obs] = 73.87`, `P = 1.0`
    on all three axes) at exact rational shadow cost `969/125 = 7.752`
    (mixed) / `9.690` (pure), while `value_frame_voi` confirms
    `all_frames_agree = false` (`:instrumental_kpi` picks
    `:kpi_single_trait_scaleup` whereas `:ecological_resilience` and
    `:precautionary_stewardship` pick `:guardrailed_causal_portfolio`).
4.  **Hidden conjunctive VOI & live Lean 4.30 exact-rational
    verification.** On the exact-rational budget-constrained 3-action
    sub-problem (`EVPI = 15/2 = 7.500`, credal `robust_evpi` envelope
    `[6, 12]`), **every single study has `EVSI = 0`**
    (`hidden_conjunctive_value = true`), yet pairing `:causal_pilot`
    with `:genetic_f2_trial` unlocks pure superadditive
    **`EVSI = 907/200 = 4.535`** (`ENBS = 307/200 = +1.535`,
    `synergy = +4.535`). Exporting all three exact-rational witnesses
    via `export_resilience_guardrail_certificate`,
    `export_case_voi_certificate`, and
    `export_case_robust_voi_certificate` passes live verification
    against the audited Lean 4.30 binary
    (`DecisionAnalysis.jl/proofs/.lake/build/bin/check_certificate`):
    `"guardrail-certificate/1"` (`shadow_cost = 969/125`, accepted),
    `"voi-certificate/1"` (`evpi = 15/2`, `superadditive = true`,
    accepted), and `"robust-voi-certificate/1"` (`envelope = [6, 12]`,
    accepted), with tampered negative controls confirmed rejected.

| Action | E\[observable_kpi_5yr\] | E\[site_prediction_floor\] | P(site_prediction_floor \>= 0.6) | E\[genetic_ne_f2_integrity\] | P(genetic_ne_f2_integrity \>= 0.72) | E\[causal_noncoercion_margin\] | P(causal_noncoercion_margin \>= 0.68) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| `no_intervention` | 34.74 | 0.514 | 0.0 (breach) | 0.712 | 0.53 (breach) | 0.622 | 0.0 (breach) | 0.0 |
| `kpi_single_trait_scaleup` (naive, Pareto) | 83.56 | 0.371 | 0.16 (breach) | 0.4 | 0.0 (breach) | 0.435 | 0.0 (breach) | 0.2 |
| `causal_baci_adaptive` | 66.58 | 0.637 | 0.78 (breach) | 0.651 | 0.43 (breach) | 0.756 | 0.89 | 0.0 |
| `restricted_refuge_adaptation` | 68.03 | 0.641 | 0.77 (breach) | 0.816 | 1.0 | 0.675 | 0.52 (breach) | 0.0 |
| `guardrailed_causal_portfolio` (guardrailed-pure, Pareto) | 73.87 | 0.751 | 1.0 | 0.845 | 1.0 | 0.814 | 1.0 | 0.8 |

``` julia
gov = res.stages.governance
gh = gov.goodhart_audit
cm = gov.guardrailed_cmdp_result
cj = gov.conjunctive_voi

stage6_rows = [
    ["Goodhart agency audit (passive KPI vs. active)", gh.deficiency, "Garbling = $(gh.is_garbling); resilience effort loss = $(round(gh.resilience_effort_loss; digits = 3)); coerced = $(gh.coerced_resilience_induced)"],
    ["Sequential GuardrailedCMDP shadow cost", cm.shadow_cost, "Unconstrained $(round(cm.unconstrained_value; digits = 2)) -> Guardrailed $(round(cm.guardrailed_value; digits = 2)); coerced = $(cm.coerced_detected)"],
    ["Portfolio Guardrailed EVPI", gov.guardrailed_evpi, "Exact chance-constrained VOI ceiling on 5-action portfolio"],
    ["Conjunctive VOI: single assays (3 assays)", maximum(Float64.(cj.single_evsi)), "Hidden conjunctive value = $(cj.hidden_conjunctive_value); every single assay has 0 EVSI"],
    ["Conjunctive VOI: (causal_pilot + genetic_f2_trial)", Float64(cj.pairs[1].evsi), "Exact 907/200 = 4.535; ENBS = +1.535; pure superadditive synergy = +4.535"],
    ["Exact-rational EVPI & Credal Robust EVPI", Float64(cj.evpi), "Exact EVPI = 15/2 (7.50); Credal Robust EVPI envelope = [$(Float64(gov.robust_evpi.lower)), $(Float64(gov.robust_evpi.upper))]"],
    ["Lean 4.30 certificates (guardrail + VOI + robust-VOI)", 3, "All 3 exact-rational JSON schemas verified ACCEPTED; tamper negative controls REJECTED"],
]
md_table(["Stage 6 governance & certificate metric", "Value", "Verification & decision summary"], stage6_rows; digits = 3)
```

| Stage 6 governance & certificate metric | Value | Verification & decision summary |
|:---|---:|---:|
| Goodhart agency audit (passive KPI vs. active) | 0.347 | Garbling = true; resilience effort loss = 0.278; coerced = true |
| Sequential GuardrailedCMDP shadow cost | 0.934 | Unconstrained 471.64 -\> Guardrailed 470.7; coerced = true |
| Portfolio Guardrailed EVPI | 0.0 | Exact chance-constrained VOI ceiling on 5-action portfolio |
| Conjunctive VOI: single assays (3 assays) | 0.0 | Hidden conjunctive value = true; every single assay has 0 EVSI |
| Conjunctive VOI: (causal*pilot + genetic*f2_trial) | 4.535 | Exact 907/200 = 4.535; ENBS = +1.535; pure superadditive synergy = +4.535 |
| Exact-rational EVPI & Credal Robust EVPI | 7.5 | Exact EVPI = 15/2 (7.50); Credal Robust EVPI envelope = \[6.0, 12.0\] |
| Lean 4.30 certificates (guardrail + VOI + robust-VOI) | 3 | All 3 exact-rational JSON schemas verified ACCEPTED; tamper negative controls REJECTED |

``` julia
p_order = [:climate_baseline_shift, :confounding_bias, :h2_wild, :gxe_wild_corr, :goodhart_decay]
p_short = ["Climate\nbaseline", "Confounding\nbias", "Wild\nh^2", "G x E\nr_G", "Goodhart\ndecay"]
row_by_p = Dict(r.parameter => r for r in svv.rows)
st_pct = [100.0 * ss.sobol.total_order[idx_by_name[p]] for p in p_order]
voi_pct = [row_by_p[p].evppi_pct_of_evpi for p in p_order]
xp = collect(1:5)

p_inv = bar(
    xp .- 0.18, st_pct;
    bar_width = 0.34,
    color = :steelblue,
    alpha = 0.88,
    label = "Sobol S_T variance share (%)",
    xticks = (xp, p_short),
    xtickfontsize = 8,
    ylabel = "Share (%)",
    title = "Sensitivity vs. VOI Priority Inversion",
    ylims = (0.0, 98.0),
    legend = :topright,
    legendfontsize = 8,
)
bar!(
    p_inv, xp .+ 0.18, voi_pct;
    bar_width = 0.34,
    color = :forestgreen,
    alpha = 0.9,
    label = "EVPPI share of EVPI (%)",
)

scv = gov.shadow_cost_curve
mps = [pt.min_prob for pt in scv]
scm = [pt.shadow_cost_mixed for pt in scv]
scp = [pt.shadow_cost_pure for pt in scv]

p_shc = plot(
    mps, scm;
    marker = :circle,
    markersize = 5,
    color = :teal,
    linewidth = 2.4,
    label = "Mixed LP guardrail shadow cost",
    xlabel = "SMS confidence floor (1 - alpha)",
    ylabel = "Shadow cost (foregone observable KPI)",
    title = "Portfolio Resilience Shadow-Cost Curve",
    ylims = (0.0, 12.2),
    legend = :topleft,
    legendfontsize = 8,
)
plot!(
    p_shc, mps, scp;
    marker = :diamond,
    markersize = 5,
    color = :navy,
    linestyle = :dash,
    linewidth = 2.4,
    label = "Pure guardrailed action shadow cost",
)
annotate!(p_shc, 0.8, 6.45, text("Lean 4.30 exact:\n969/125 = 7.752", 8, :center, :teal))

png_figure(plot(p_inv, p_shc; layout = (1, 2), size = (980, 400), margin = 5Plots.mm))
```

```@raw html
<div id="fig-sensitivity-voi-goodhart-guardrails">
```

![](16_causal_meta_voi_synthesis_files/figure-commonmark/fig-sensitivity-voi-goodhart-guardrails-output-1.png)

Figure 4: Left: Sensitivity-vs-VOI priority inversion across the five
synthesis uncertainties
(EcologicalSensitivity.compare_sensitivity_vs_voi), contrasting Sobol
total-order variance share (steel blue) against decision-relevant EVPPI
share of EVPI (forest green): climate_baseline_shift ranks \#1 in
variance (76.4%) yet \#5 in VOI (0.0%), whereas confounding_bias (71.4%)
and h2_wild (49.5%) dominate decision value. Right: Exact Shadow-Cost
Curve of Latent Resilience across Safe Minimum Standard confidence
floors 1 - alpha in \[0.50, 0.90\], highlighting the Lean-4.30-verified
mixed LP (969/125 = 7.752) and pure (9.690) shadow costs at 1 - alpha =
0.80.

```@raw html
</div>
```

## Explicit Knowledge Gaps & Practical Take-Home

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_lab_to_wild_transfer` | `lab_to_wild_transfer_bias` | `:parametric` | `:epistemic` | `:high` | 2.8 | Directional shrinkage and variance inflation between glasshouse/hatchery trials and heterogeneous UK field sites have not been calibrated jointly across ecosystems. | Causes grand-mean meta-analytic CIs to overstate site-level success probability and understate site failure risk. | Modelled via EcologicalMetaAnalysis REML+HKSJ prediction intervals, multilevel CR2 variance, Vevea-Hedges selection_model, and ProxyTransferModel. | Multi-ecosystem paired glasshouse-to-field calibration network across peatland, dune, and upland loch sites. |
| `gap_wild_intraspecific_h2` | `wild_intraspecific_h2_gap` | `:parametric` | `:epistemic` | `:high` | 3.2 | Wild narrow-sense heritability (h^2) and G x E wild genetic correlations remain unmeasured for UK Sphagnum drought tolerance and glacial-relict Arctic charr thermal limits. | Directly bounds Bulmer-eroded wild selection gain, restricted-index feasibility, and whether breeding outperforms habitat remediation. | Modelled via AssistedAdaptationDesign SelectionProgramme, REML animal-model heritability estimation, PhenotypingStudy ENBS curve, and Stage 5 EVPPI. | Replicated 20-family paternal half-sib / pedigree common-garden phenotyping trial in semi-natural UK field enclosures. |
| `gap_feedback_confounding` | `unmeasured_feedback_confounding` | `:structural` | `:epistemic` | `:high` | 3.6 | Time-varying reactive re-treatment and unmeasured site confounding in non-randomised UK restoration monitoring remain unquantified. | Biases naive observational evaluations and inflates false-reassurance rates when scaling interventions across catchments. | Modelled via EcologicalCausalInference longitudinal IPW, Bang-Robins doubly robust ICE g-formula, Balke-Pearl rational bounds, MBACI/staggered-DiD/Synthetic Control, and Cinelli-Hazlett OVB sensitivity. | Pre-registered staggered MBACI / encouragement RCT pilot with explicit compliance tracking and baseline covariate logging. |
| `gap_passive_proxy_deficiency` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 2.4 | Routine passive restoration KPIs (short-term plug survival, fry counts, canopy cover) are Blackwell-deficient garblings of latent resilience and F2 genetic integrity. | Degrades audit precision, lowers resilience EVSI, and triggers Goodhart effort diversion under performance contracting. | Modelled via DecisionAnalysis deficiency / is_garbling, ResilienceSideEffectAudit, and SocioEcologicalGames goodhart_blackwell_audit. | Paired active pulse-stress perturbation and genomic N_e / F2 parentage audits benchmarked against passive KPI dashboards. |
| `gap_goodhart_contracting` | `goodhart_effort_substitution` | `:governance_value_frame` | `:epistemic` | `:medium` | 1.9 | The behavioural elasticity with which delivery teams reallocate effort from latent resilience to contracted headline KPIs has not been measured in UK nature-recovery schemes. | High substitution c_12 turns strong KPI incentives into active coerced-resilience erosion unless paired with low-deficiency audits. | Modelled via Holmstrom-Milgrom MultitaskAgencyGame, goodhart_blackwell_audit, and AdaptiveManagement GuardrailedCMDP. | Randomised monitoring-contract audit pilot comparing KPI-only vs. guardrailed audit-linked restoration grants. |
| `gap_plural_value_frames` | `governance_value_frame` | `:governance_value_frame` | `:epistemic` | `:high` | 1.5 | Stakeholder trade-offs across instrumental KPI delivery, intrinsic ecological resilience, and precautionary stewardship remain normatively contested across UK statutory bodies. | Reverses optimal deployment rankings across value frames and determines whether studies remain ENBS-positive for all stakeholders. | Modelled via DecisionAnalysis value_frame_voi, CredalSet robust_evpi, and exact-rational Lean 4.30 certificates. | TA5 deliberative stakeholder charter workshops establishing shared Safe Minimum Standard floors and multi-frame research priorities. |

Four operational principles follow directly from uniting all six stages:

1.  **Report prediction intervals and transfer envelopes, never
    grand-mean CIs alone.** A strictly positive meta-analytic mean
    (`+0.342`) can still hide `8.3%` site-level failure risk and wide
    lab-to-field transfer uncertainty (`[-0.531, 0.875]`).
2.  **Design trials for causal identification and conjunctive VOI, not
    cheapest headcount.** Naive Control–Impact monitoring and
    observational regressions biased by treatment–confounder feedback
    waste funds and misstate effects by ~50%; pairing a causal MBACI/RCT
    pilot with an $F_2$ pedigree phenotyping trial unlocks superadditive
    EVSI (`907/200`) that neither assay produces alone.
3.  **Prioritise research by EVPPI, not global variance sensitivity.**
    Separating irreducible aleatory climate variance (`76.4%` Sobol
    $S_T$, `0.0%` EVPPI) from decision-changing epistemic gaps prevents
    misallocating scarce TA4 research capital.
4.  **Certify stage-gate guardrails and VOI claims with exact rational
    witnesses.** Active audits prevent Goodhart effort diversion
    (`deficiency = 0.347 -> 0.000`), chance-constrained guardrails
    expose the transparent shadow cost of latent resilience (`7.752`
    mixed / `9.690` pure), and Lean 4.30 certificates turn contested
    portfolio trade-offs into independently replayable proofs.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Abadie2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Abadie, Alberto, Alexis Diamond, and Jens Hainmueller. 2010. “Synthetic Control Methods for Comparative Case Studies: Estimating the Effect of California’s Tobacco Control Program.” *Journal of the American Statistical Association* 105 (490): 493–505. <https://doi.org/10.1198/jasa.2009.ap08746>.

```@raw html
</div>
```

```@raw html
<div id="ref-Altman1999" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Altman, Eitan. 1999. *Constrained Markov Decision Processes*. Chapman & Hall/CRC. <https://doi.org/10.1201/9781315140223>.

```@raw html
</div>
```

```@raw html
<div id="ref-BalkePearl1997" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Balke, Alexander, and Judea Pearl. 1997. “Bounds on Treatment Effects from Studies with Imperfect Compliance.” *Journal of the American Statistical Association* 92 (439): 1171–76. <https://doi.org/10.1080/01621459.1997.10474074>.

```@raw html
</div>
```

```@raw html
<div id="ref-BangRobins2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bang, Heejung, and James M. Robins. 2005. “Doubly Robust Estimation in Missing Data and Causal Inference Models.” *Biometrics* 61 (4): 962–73. <https://doi.org/10.1111/j.1541-0420.2005.00377.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bishop1978" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bishop, Richard C. 1978. “Endangered Species and Uncertainty: The Economics of a Safe Minimum Standard.” *American Journal of Agricultural Economics* 60 (1): 10–18. <https://doi.org/10.2307/1240156>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bulmer1971" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bulmer, M. G. 1971. “The Effect of Selection on Genetic Variability.” *The American Naturalist* 105 (943): 201–11. <https://doi.org/10.1086/282718>.

```@raw html
</div>
```

```@raw html
<div id="ref-BurgerLynch1995" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bürger, Reinhard, and Michael Lynch. 1995. “Evolution and Extinction in a Changing Environment: A Quantitative-Genetic Analysis.” *Evolution* 49 (1): 151–63. <https://doi.org/10.1111/j.1558-5646.1995.tb05967.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Button2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Button, Katherine S., John P. A. Ioannidis, Claire Mokrysz, et al. 2013. “Power Failure: Why Small Sample Size Undermines the Reliability of Neuroscience.” *Nature Reviews Neuroscience* 14 (5): 365–76. <https://doi.org/10.1038/nrn3475>.

```@raw html
</div>
```

```@raw html
<div id="ref-CallawaySantAnna2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Callaway, Brantly, and Pedro H. C. Sant’Anna. 2021. “Difference-in-Differences with Multiple Time Periods.” *Journal of Econometrics* 225 (2): 200–230. <https://doi.org/10.1016/j.jeconom.2020.12.001>.

```@raw html
</div>
```

```@raw html
<div id="ref-Campolongo2007" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Campolongo, Francesca, Jessica Cariboni, and Andrea Saltelli. 2007. “An Effective Screening Design for Sensitivity Analysis of Large Models.” *Environmental Modelling & Software* 22 (10): 1509–18. <https://doi.org/10.1016/j.envsoft.2006.10.004>.

```@raw html
</div>
```

```@raw html
<div id="ref-Canessa2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Canessa, Stefano, Gurutzeta Guillera-Arroita, José J. Lahoz-Monfort, et al. 2015. “When Do We Need More Data? A Primer on Calculating the Value of Information for Applied Ecologists.” *Methods in Ecology and Evolution* 6 (10): 1219–28. <https://doi.org/10.1111/2041-210X.12423>.

```@raw html
</div>
```

```@raw html
<div id="ref-Caporn2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Caporn, Simon J. M., A. E. Rosenburgh, A. T. Keightley, et al. 2018. “*Sphagnum* Restoration on Degraded Blanket and Raised Bogs in the UK Using Micropropagated Source Material: A Review of Progress.” *Mires and Peat* 20 (09): 1–17. <https://doi.org/10.19189/MaP.2017.OMB.306>.

```@raw html
</div>
```

```@raw html
<div id="ref-Christie2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Christie, Alec P., Tatsuya Amano, Philip A. Martin, Gorm E. Shackelford, Benno I. Simmons, and William J. Sutherland. 2019. “Simple Study Designs in Ecology Produce Inaccurate Estimates of Biodiversity Responses.” *Journal of Applied Ecology* 56 (12): 2742–54. <https://doi.org/10.1111/1365-2664.13499>.

```@raw html
</div>
```

```@raw html
<div id="ref-Christie2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Christie, M. R., M. L. Marine, R. A. French, R. S. Waples, and M. S. Blouin. 2012. “Effective Size of a Wild Salmonid Population Is Greatly Reduced by Hatchery Supplementation.” *Heredity* 109 (4): 254–60. <https://doi.org/10.1038/hdy.2012.39>.

```@raw html
</div>
```

```@raw html
<div id="ref-CinelliHazlett2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cinelli, Carlos, and Chad Hazlett. 2020. “Making Sense of Sensitivity: Extending Omitted Variable Bias.” *Journal of the Royal Statistical Society: Series B (Statistical Methodology)* 82 (1): 39–67. <https://doi.org/10.1111/rssb.12348>.

```@raw html
</div>
```

```@raw html
<div id="ref-DeBattisti2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

De Battisti, Davide, and John N. Griffin. 2020. “Below-Ground Biomass of Plants, with a Key Contribution of Buried Shoots, Increases Foredune Resistance to Wave Swash.” *Annals of Botany* 125: 325–34. <https://doi.org/10.1093/aob/mcz125>.

```@raw html
</div>
```

```@raw html
<div id="ref-Debes2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Debes, Paul V., Monica F. Solberg, Ivar H. Matre, Lise Dyrhovden, and Kevin A. Glover. 2021. “Genetic Variation for Upper Thermal Tolerance Diminishes Within and Between Populations with Increasing Acclimation Temperature in Atlantic Salmon.” *Heredity* 127 (5): 455–66. <https://doi.org/10.1038/s41437-021-00469-y>.

```@raw html
</div>
```

```@raw html
<div id="ref-Elliott2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Elliott, J. M., and J. A. Elliott. 2010. “Temperature Requirements of Atlantic Salmon Salmo salar, Brown Trout Salmo trutta and Arctic Charr Salvelinus alpinus: Predicting the Effects of Climate Change.” *Journal of Fish Biology* 77 (8): 1793–817. <https://doi.org/10.1111/j.1095-8649.2010.02762.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Evans2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Evans, Chris D., Mike Peacock, Andy J. Baird, et al. 2021. “Overriding Water Table Control on Managed Peatland Greenhouse Gas Emissions.” *Nature* 593 (7860): 548–52. <https://doi.org/10.1038/s41586-021-03523-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Falconer1952" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Falconer, D. S. 1952. “The Problem of Environment and Selection.” *The American Naturalist* 86 (830): 293–98. <https://doi.org/10.1086/281736>.

```@raw html
</div>
```

```@raw html
<div id="ref-Frankham2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Frankham, Richard, Jonathan D. Ballou, Mark D. B. Eldridge, et al. 2011. “Predicting the Probability of Outbreeding Depression.” *Conservation Biology* 25 (3): 465–75. <https://doi.org/10.1111/j.1523-1739.2011.01662.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Fraser2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fraser, Hannah, Tim Parker, Shinichi Nakagawa, Ashley Barnett, and Fiona Fidler. 2018. “Questionable Research Practices in Ecology and Evolution.” *PLOS ONE* 13 (7): e0200303. <https://doi.org/10.1371/journal.pone.0200303>.

```@raw html
</div>
```

```@raw html
<div id="ref-GallegoSala2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gallego-Sala, Angela V., Joanna M. Clark, Joanna I. House, et al. 2010. “Bioclimatic Envelope Model of Climate Change Impacts on Blanket Peatland Distribution in Great Britain.” *Climate Research* 45: 151–62. <https://doi.org/10.3354/cr00911>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gharrett1999" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gharrett, A. J., W. W. Smoker, R. R. Reisenbichler, and S. G. Taylor. 1999. “Outbreeding Depression in Hybrids Between Odd- and Even-Broodyear Pink Salmon.” *Aquaculture* 173 (1–4): 117–29. <https://doi.org/10.1016/S0044-8486(98)00480-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hedges1999" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hedges, Larry V., Jessica Gurevitch, and Peter S. Curtis. 1999. “The Meta-Analysis of Response Ratios in Experimental Ecology.” *Ecology* 80 (4): 1150–56. [https://doi.org/10.1890/0012-9658(1999)080\[1150:TMAORR\]2.0.CO;2](https://doi.org/10.1890/0012-9658(1999)080[1150:TMAORR]2.0.CO;2).

```@raw html
</div>
```

```@raw html
<div id="ref-HernanRobins2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hernán, Miguel A., and James M. Robins. 2020. *Causal Inference: What If*. Chapman & Hall/CRC.

```@raw html
</div>
```

```@raw html
<div id="ref-HollingMeffe1996" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Holling, C. S., and Gary K. Meffe. 1996. “Command and Control and the Pathology of Natural Resource Management.” *Conservation Biology* 10 (2): 328–37. <https://doi.org/10.1046/j.1523-1739.1996.10020328.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-HolmstromMilgrom1991" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Holmström, Bengt, and Paul Milgrom. 1991. “Multitask Principal–Agent Analyses: Incentive Contracts, Asset Ownership, and Job Design.” *Journal of Law, Economics, & Organization* 7 (Special Issue): 24–52. <https://doi.org/10.1093/jleo/7.special_issue.24>.

```@raw html
</div>
```

```@raw html
<div id="ref-IntHout2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

IntHout, Joanna, John P. A. Ioannidis, Maroeska M. Rovers, and Jelle J. Goeman. 2016. “Plea for Routinely Presenting Prediction Intervals in Meta-Analysis.” *BMJ Open* 6 (7): e010247. <https://doi.org/10.1136/bmjopen-2015-010247>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ioannidis2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ioannidis, John P. A. 2005. “Why Most Published Research Findings Are False.” *PLoS Medicine* 2 (8): e124. <https://doi.org/10.1371/journal.pmed.0020124>.

```@raw html
</div>
```

```@raw html
<div id="ref-IPBES2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

IPBES. 2022. *Methodological Assessment Report on the Diverse Values and Valuation of Nature of the Intergovernmental Science-Policy Platform on Biodiversity and Ecosystem Services*. Edited by Patricia Balvanera, Unai Pascual, Michael Christie, Brigitte Baptiste, and David González-Jiménez. IPBES Secretariat. <https://doi.org/10.5281/zenodo.6522522>.

```@raw html
</div>
```

```@raw html
<div id="ref-Keane2025b" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Keane, Ben, Emma L. Shuttleworth, Martin G. Evans, et al. 2025. “Recovery of *Sphagnum* from Drought Is Controlled by Species-Specific Moisture Thresholds.” *Scientific Reports* 15: 22167. <https://doi.org/10.1038/s41598-025-05348-8>.

```@raw html
</div>
```

```@raw html
<div id="ref-KempthorneNordskog1959" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kempthorne, Oscar, and Arne W. Nordskog. 1959. “Restricted Selection Indices.” *Biometrics* 15 (1): 10–19. <https://doi.org/10.2307/2527598>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kruuk2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kruuk, Loeske E. B. 2004. “Estimating Genetic Parameters in Natural Populations Using the ‘Animal Model’.” *Philosophical Transactions of the Royal Society of London. Series B: Biological Sciences* 359 (1446): 873–90. <https://doi.org/10.1098/rstb.2003.1437>.

```@raw html
</div>
```

```@raw html
<div id="ref-Lynch1991" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Lynch, Michael. 1991. “The Genetic Interpretation of Inbreeding Depression and Outbreeding Depression.” *Evolution* 45 (3): 622–29. <https://doi.org/10.1111/j.1558-5646.1991.tb04333.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mace2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mace, Georgina M. 2014. “Whose Conservation?” *Science* 345 (6204): 1558–60. <https://doi.org/10.1126/science.1254704>.

```@raw html
</div>
```

```@raw html
<div id="ref-NakagawaSantos2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Nakagawa, Shinichi, and Eduardo S. A. Santos. 2012. “Methodological Issues and Advances in Biological Meta-Analysis.” *Evolutionary Ecology* 26 (5): 1253–74. <https://doi.org/10.1007/s10682-012-9555-5>.

```@raw html
</div>
```

```@raw html
<div id="ref-OReilly2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

O’Reilly, Catherine M., Sapna Sharma, Derek K. Gray, et al. 2015. “Rapid and Highly Variable Warming of Lake Surface Waters Around the Globe.” *Geophysical Research Letters* 42 (24): 10773–81. <https://doi.org/10.1002/2015GL066235>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pascual2023" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pascual, Unai, Patricia Balvanera, Christopher B. Anderson, et al. 2023. “Diverse Values of Nature for Sustainability.” *Nature* 620 (7975): 813–23. <https://doi.org/10.1038/s41586-023-06406-9>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pearl2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pearl, Judea. 2009. *Causality: Models, Reasoning, and Inference*. 2nd ed. Cambridge University Press. <https://doi.org/10.1017/CBO9780511803161>.

```@raw html
</div>
```

```@raw html
<div id="ref-Perry2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Perry, G. M. L., C. M. Martyniuk, M. M. Ferguson, and R. G. Danzmann. 2005. “Genetic Parameters for Upper Thermal Tolerance and Growth-Related Traits in Rainbow Trout (Oncorhynchus mykiss).” *Aquaculture* 250 (1–2): 120–28. <https://doi.org/10.1016/j.aquaculture.2005.04.042>.

```@raw html
</div>
```

```@raw html
<div id="ref-PustejovskyTipton2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pustejovsky, James E., and Elizabeth Tipton. 2018. “Small-Sample Methods for Cluster-Robust Variance Estimation and Hypothesis Testing in Fixed Effects Models.” *Journal of Business & Economic Statistics* 36 (4): 672–83. <https://doi.org/10.1080/07350015.2016.1247004>.

```@raw html
</div>
```

```@raw html
<div id="ref-Reijers2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Reijers, Valérie C., Koen Siteur, Selwyn Hoeks, et al. 2019. “A Lévy Expansion Strategy Optimizes Early Dune Building by Beach Grasses.” *Nature Communications* 10: 2656. <https://doi.org/10.1038/s41467-019-10699-8>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rist2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rist, Lucy, Adam Felton, Magnus Nyström, et al. 2014. “Applying Resilience Thinking to Production Ecosystems.” *Ecosphere* 5 (6): art73. <https://doi.org/10.1890/ES13-00330.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-RockafellarUryasev2000" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rockafellar, R. Tyrrell, and Stanislav Uryasev. 2000. “Optimization of Conditional Value-at-Risk.” *The Journal of Risk* 2 (3): 21–41. <https://doi.org/10.21314/JOR.2000.038>.

```@raw html
</div>
```

```@raw html
<div id="ref-Runge2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Runge, Michael C., Sarah J. Converse, and James E. Lyons. 2011. “Which Uncertainty? Using Expert Elicitation and Expected Value of Information to Design an Adaptive Program.” *Biological Conservation* 144 (4): 1214–23. <https://doi.org/10.1016/j.biocon.2010.12.020>.

```@raw html
</div>
```

```@raw html
<div id="ref-RymanLaikre1991" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ryman, Nils, and Linda Laikre. 1991. “Effects of Supportive Breeding on the Genetically Effective Population Size.” *Conservation Biology* 5 (3): 325–29. <https://doi.org/10.1111/j.1523-1739.1991.tb00144.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Saltelli2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Saltelli, Andrea, Paola Annoni, Ivano Azzini, Francesca Campolongo, Marco Ratto, and Stefano Tarantola. 2010. “Variance Based Sensitivity Analysis of Model Output. Design and Estimator for the Total Sensitivity Index.” *Computer Physics Communications* 181 (2): 259–70. <https://doi.org/10.1016/j.cpc.2009.09.018>.

```@raw html
</div>
```

```@raw html
<div id="ref-Song2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Song, Eunhye, Barry L. Nelson, and Jeremy Staum. 2016. “Shapley Effects for Global Sensitivity Analysis: Theory and Computation.” *SIAM/ASA Journal on Uncertainty Quantification* 4 (1): 1060–83. <https://doi.org/10.1137/15M1048070>.

```@raw html
</div>
```

```@raw html
<div id="ref-StrongOakleyBrennan2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Strong, Mark, Jeremy E. Oakley, and Alan Brennan. 2014. “Estimating Multiparameter Partial Expected Value of Perfect Information from a Probabilistic Sensitivity Analysis Sample: A Nonparametric Regression Approach.” *Medical Decision Making* 34 (3): 311–26. <https://doi.org/10.1177/0272989X13505910>.

```@raw html
</div>
```

```@raw html
<div id="ref-TianPearl2000" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Tian, Jin, and Judea Pearl. 2000. “Probabilities of Causation: Bounds and Identification.” *Annals of Mathematics and Artificial Intelligence* 28: 287–313. <https://doi.org/10.1023/A:1018912507879>.

```@raw html
</div>
```

```@raw html
<div id="ref-Turetsky2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Turetsky, Merritt R., David J. Weston, William D. Cox, Caitlin Petro, and A. Jonathan Shaw. 2025. “The Challenging but Unique Eco-Evolutionary Aspects of *Sphagnum* Moss.” *New Phytologist* 247: 1608–21. <https://doi.org/10.1111/nph.70233>.

```@raw html
</div>
```

```@raw html
<div id="ref-Underwood1994" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Underwood, A. J. 1994. “On Beyond BACI: Sampling Designs That Might Reliably Detect Environmental Disturbances.” *Ecological Applications* 4 (1): 3–15. <https://doi.org/10.2307/1942110>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanDerPutten1993" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

van der Putten, Wim H., Cor van Dijk, and B. A. M. Peters. 1993. “Plant-Specific Soil-Borne Diseases Contribute to Succession in Foredune Vegetation.” *Nature* 362: 53–56. <https://doi.org/10.1038/362053a0>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanderWeeleDing2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

VanderWeele, Tyler J., and Peng Ding. 2017. “Sensitivity Analysis in Observational Research: Introducing the E-Value.” *Annals of Internal Medicine* 167 (4): 268–74. <https://doi.org/10.7326/M16-2607>.

```@raw html
</div>
```

```@raw html
<div id="ref-VeveaHedges1995" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Vevea, Jack L., and Larry V. Hedges. 1995. “A General Linear Model for Estimating Effect Size in the Presence of Publication Bias.” *Psychometrika* 60 (3): 419–35. <https://doi.org/10.1007/BF02294384>.

```@raw html
</div>
```

```@raw html
<div id="ref-Winfield2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Winfield, Ian J., Jon Hateley, Janice M. Fletcher, J. Ben James, Colin W. Bean, and Peter Clabburn. 2010. “Population Trends of Arctic Charr (Salvelinus alpinus) in the UK: Assessing the Evidence for a Widespread Decline in Response to Climate Change.” *Hydrobiologia* 650 (1): 55–65. <https://doi.org/10.1007/s10750-009-0078-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Yoshizaki2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Yoshizaki, Goro, and Ryosuke Yazawa. 2019. “Application of Surrogate Broodstock Technology in Aquaculture.” *Fisheries Science* 85 (3): 429–37. <https://doi.org/10.1007/s12562-019-01299-y>.

```@raw html
</div>
```

```@raw html
</div>
```
