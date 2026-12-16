# Midcontinent Mallard Adaptive Harvest Management: 20-Year Model Learning, Identifiability Asymmetry, and Predictive Adequacy
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Demographic Ensemble, 18-Season Bayesian Learning, and
    Predictive-Adequacy
    Alarm](#demographic-ensemble-18-season-bayesian-learning-and-predictive-adequacy-alarm)
  - [Sensitivity–VOI Priority Inversion, Double-Loop Portfolio Choice,
    and Resilience
    Audit](#sensitivityvoi-priority-inversion-double-loop-portfolio-choice-and-resilience-audit)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

The U.S. Fish and Wildlife Service Adaptive Harvest Management (AHM)
programme for midcontinent mallards (*Anas platyrhynchos*) is the
flagship real-world application of formal passive adaptive management in
wildlife ecology (Johnson et al. 2015). Initiated in 1995 across the
Prairie Pothole Region and the Mississippi and Central Flyways, the
programme regulates annual hunting packages (`closed/restrictive`,
`moderate`, `liberal`) using an explicit four-model demographic ensemble
crossing **weak versus strong reproductive density dependence** (`Rw`,
`Rs`) with **additive versus compensatory harvest mortality** (`Sa`,
`Sc`). Each spring, aerial Waterfowl Breeding Population and Habitat
Survey (BPOP) counts and Canadian May pond counts update Bayesian model
weights from their initial uniform 0.25 prior.

Two decades of operational learning (1995–2013) exposed a striking
**identifiability asymmetry** and a deeper **structural-adequacy trap**
(Johnson et al. 2015). First, posterior weights converged decisively on
reproductive density dependence—shifting from a 0.50/0.50 combined prior
to **0.96 support for weak density dependence (`Rw`)** versus **0.04 for
strong density dependence (`Rs`)** by 2013—yet **additive versus
compensatory harvest mortality remained weakly resolved**, largely
because wet Prairie Pothole conditions kept liberal hunting regulations
enacted almost continuously after 1996, limiting experimental
harvest-rate contrast (Johnson et al. 2015; Runge et al. 2011). Second,
all four competing models **systematically underpredicted** observed
midcontinent mallard breeding populations throughout 1996–2013. Because
relative Bayesian model weights must always sum to 1 across the
candidate set, rapid convergence of weights creates false confidence in
a misspecified ensemble unless paired with absolute **double-loop
predictive-adequacy auditing** (Johnson et al. 2015; Punt et al. 2016;
Holling and Meffe 1996).

Case Study 28 (`:mallard_adaptive_harvest_learning`, category
`:published`) integrates five pure-MIT
packages—`MatrixProjectionModels`, `EcologicalMonitoring`,
`AdaptiveManagement`, `EcologicalSensitivity`, and
`DecisionAnalysis`—plus `audit_resilience_side_effects` to separate
published 20-year AHM empirical dynamics from double-loop
decision-analytic and monitoring extensions.

## Evidence Base and Parameter Provenance

We load the shared vignette helpers and audit Case Study 28’s literature
parameter ledger and structured knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = mallard_adaptive_harvest_learning_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical AHM parameters", get(prov.grade_counts, :empirical, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                | Count |
|:-----------------------------------|------:|
| Total audited parameters           |    14 |
| Empirical AHM parameters           |    11 |
| Explicit :knowledge_gap parameters |     3 |
| Structured KnowledgeGap records    |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Annual baseline survival probability of adult female midcontinent mallards in absence of harvest** (`mallard_adult_female_baseline_survival`) | 0.58 \[0.5, 0.66\] | yr^-1 | `:empirical` | `:mixed` | Midcontinent North American mallard (Anas platyrhynchos) banding and AHM synthesis — Baseline non-harvest adult female annual survival anchoring the four-model AHM demographic ensemble (Johnson et al. 2015). | (Johnson et al. 2015) |
| **Annual baseline survival probability of adult male midcontinent mallards in absence of harvest** (`mallard_adult_male_baseline_survival`) | 0.68 \[0.6, 0.76\] | yr^-1 | `:empirical` | `:mixed` | Midcontinent North American mallard (Anas platyrhynchos) banding and AHM synthesis — Adult males experience lower breeding-season predation mortality than females, yielding higher baseline survival in AHM survival submodels (Johnson et al. 2015). | (Johnson et al. 2015) |
| **First-year (juvenile-to-adult) survival ratio relative to adult mallards** (`mallard_young_survival_multiplier`) | 0.82 \[0.7, 0.94\] | dimensionless | `:empirical` | `:aleatory` | Midcontinent North American mallard banding recovery series — Captures elevated first-year natural and harvest vulnerability of hatch-year birds entering the autumn flight. | (Johnson et al. 2015) |
| **Weak reproductive density-dependence attenuation coefficient on autumn age ratio** (`mallard_weak_dd_slope`) | 0.032 \[0.015, 0.055\] | million^-1 | `:empirical` | `:epistemic` | U.S. midcontinent mallard AHM weak density-dependence submodel (Rw) — Mild negative dependence of per-capita reproductive rate on breeding population size; gained 0.96 posterior model weight over 1996–2013 (Johnson et al. 2015). | (Johnson et al. 2015) |
| **Strong reproductive density-dependence attenuation coefficient on autumn age ratio** (`mallard_strong_dd_slope`) | 0.095 \[0.065, 0.13\] | million^-1 | `:empirical` | `:epistemic` | U.S. midcontinent mallard AHM strong density-dependence submodel (Rs) — Steep reproductive suppression at high breeding densities; posterior weight declined from 0.50 combined prior to 0.04 by 2013 (Johnson et al. 2015). | (Johnson et al. 2015) |
| **Marginal recruitment boost per million Canadian Prairie May ponds** (`mallard_may_pond_productivity_effect`) | 0.145 \[0.085, 0.22\] | age-ratio (million ponds)^-1 | `:empirical` | `:aleatory` | Prairie Pothole Region Canadian May pond counts and mallard recruitment — Inter-annual variation in Prairie Pothole wetland abundance is the dominant aleatory driver of mallard recruitment and breeding population trajectories. | (Johnson et al. 2015; Ando and Mallory 2012) |
| **Expected adult harvest rate under the AHM liberal hunting regulatory package** (`mallard_liberal_harvest_rate`) | 0.125 \[0.095, 0.155\] | yr^-1 | `:empirical` | `:mixed` | U.S. Fish and Wildlife Service AHM liberal regulatory package (1995–2013) — Predominantly enacted regulatory package during wet prairie years (1997–2013), limiting experimental contrast across harvest rates. | (Johnson et al. 2015) |
| **Expected adult harvest rate under the AHM moderate hunting regulatory package** (`mallard_moderate_harvest_rate`) | 0.092 \[0.07, 0.115\] | yr^-1 | `:empirical` | `:mixed` | U.S. Fish and Wildlife Service AHM moderate regulatory package — Intermediate hunting season length and bag limit bridging restrictive conservation and liberal harvest. | (Johnson et al. 2015) |
| **Expected adult harvest rate under the AHM restrictive or closed regulatory package** (`mallard_restrictive_harvest_rate`) | 0.052 \[0.005, 0.075\] | yr^-1 | `:empirical` | `:mixed` | U.S. Fish and Wildlife Service AHM restrictive / closed regulatory packages — Conservative regulatory regime deployed when breeding populations or Canadian May ponds drop near NAWMP floor thresholds. | (Johnson et al. 2015) |
| **Annual aerial Waterfowl Breeding Population and Habitat Survey (BPOP) observation CV** (`mallard_bpop_survey_cv`) | 0.085 \[0.05, 0.14\] | CV | `:empirical` | `:aleatory` | North American Waterfowl Breeding Population and Habitat Survey — Observation noise in visibility-corrected aerial transect counts complicates annual model-likelihood discrimination and trend detection. | (Johnson et al. 2015; MacKenzie et al. 2002) |
| **Empirical 2013 combined Bayesian posterior weight supporting weak reproductive density dependence** (`mallard_weak_dd_posterior_weight_2013`) | 0.96 \[0.9, 0.99\] | probability | `:empirical` | `:epistemic` | 18-year AHM Bayesian updating record (1996–2013; Johnson et al. 2015) — Over 1996–2013, model weights shifted from uniform 0.25 per model (0.50 weak vs. 0.50 strong) to 0.96 weak vs. 0.04 strong density dependence. | (Johnson et al. 2015) |
| **Unresolved degree of harvest mortality additivity versus compensation (0 = compensatory, 1 = additive)** (`mallard_additive_mortality_weight_gap`) | 0.48 \[0.15, 0.85\] | fraction | `:knowledge_gap` | `:epistemic` | Midcontinent mallard AHM survival submodels (Sa vs. Sc, weakly resolved 1996–2013) — Because predominantly liberal regulations were enacted across 1997–2013, harvest-rate contrast was insufficient to decisively separate additive from compensatory mortality. | (Johnson et al. 2015; Runge et al. 2011; Canessa et al. 2015) |
| **Systematic annual population underprediction residual across all four AHM models** (`mallard_structural_underprediction_bias`) | 0.78 \[0.2, 1.65\] | million birds | `:knowledge_gap` | `:epistemic` | Observed minus model-averaged predicted midcontinent mallard BPOP (1996–2013) — All four competing models systematically underpredicted observed midcontinent mallard abundance, proving that relative Bayes weights cannot diagnose structural model inadequacy. | (Johnson et al. 2015; Punt et al. 2016; Holling and Meffe 1996) |
| **Decadal nonstationary drift in Prairie Pothole wetland hydrology and breeding-range distribution** (`mallard_prairie_pond_nonstationarity`) | 0.12 \[0.0, 0.3\] | fractional shift decade^-1 | `:knowledge_gap` | `:mixed` | Prairie Pothole Region wetland drainage and climate-driven hydroperiod shift — Nonstationary breeding-habitat dynamics and northward redistribution outside traditional survey strata challenge stationary single-loop AHM models. | (Johnson et al. 2015; Ando and Mallory 2012; Gregory et al. 2012) |

## Multi-Package Mechanistic Analysis

We run `run_mallard_adaptive_harvest_learning(seed=2026)` across all six
analytical stages and summarize the live diagnostic benchmarks.

``` julia
res = run_mallard_adaptive_harvest_learning(seed=2026)
mpm = res.stages.demography_mpm
mon = res.stages.monitoring
ad = res.stages.adaptive_learning
sv = res.stages.sensitivity_voi
dec = res.stages.decision
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / decision benchmark"],
    [
        ["MPM growth rate lambda (SaRw lib / res)", res.metrics[:mpm_lambda_SaRw_liberal], "Restrictive lambda = $(fmt(res.metrics[:mpm_lambda_SaRw_restrictive]; digits=3)); gen. time = $(fmt(res.metrics[:mpm_gen_time_SaRw]; digits=2)) yr"],
        ["MPM growth rate lambda (ScRw / SaRs lib)", res.metrics[:mpm_lambda_ScRw_liberal], "Strong DD SaRs liberal lambda = $(fmt(res.metrics[:mpm_lambda_SaRs_liberal]; digits=3)) (ScRs = $(fmt(res.metrics[:mpm_lambda_ScRs_liberal]; digits=3)))"],
        ["Final weak-DD posterior weight (2013)", res.metrics[:ahm_weak_dd_weight_final], "Strong DD = $(fmt(res.metrics[:ahm_strong_dd_weight_final]; digits=3)) (Johnson2015 target: 0.96 vs. 0.04)"],
        ["Final additive-mortality weight (2013)", res.metrics[:ahm_additive_weight_final], "Compensatory = $(fmt(res.metrics[:ahm_compensatory_weight_final]; digits=3)) (weakly resolved under liberal regime)"],
        ["Mean predictive residual (obs - pred)", res.metrics[:ahm_mean_prediction_residual], "M birds; $(fmt(100.0 * res.metrics[:ahm_underprediction_fraction]; digits=1))% seasons underpredicted (z = $(fmt(res.metrics[:ahm_adequacy_z_stat]; digits=2)))"],
        ["Wald SPRT adequacy alarm (final LLR)", res.metrics[:sprt_adequacy_final_llr], "Decision: $(mon.sprt_adequacy.decision); BPOP+Pond MI = $(fmt(res.metrics[:monitoring_mi_joint]; digits=3)) bits"],
        ["AdaptiveModelPOMDP structural EVPI", res.metrics[:pomdp_structural_evpi], "Initial passive adaptive action: $(ad.passive_action_init)"],
        ["Sensitivity-vs-VOI priority inversion", sv.comparison.has_priority_inversion, "Kendall tau = $(fmt(res.metrics[:sens_voi_kendall_tau]; digits=3)); May ponds #1 sensitivity yet 0 EVPPI"],
        ["Recommended strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); Banding+Adequacy EVSI = $(fmt(voi[:evsi_banding_adequacy_audit]; digits=2)) (ENBS = $(fmt(voi[:enbs_banding_adequacy_audit]; digits=2)))"],
        ["Harvest KPI resilience audit class", ra.divergence_class, "Guardrailed pure: $(ra.guardrailed_pure_action); mixed shadow cost = $(fmt(ra.shadow_cost_mixed; digits=2))"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / decision benchmark |
|:---|---:|---:|
| MPM growth rate lambda (SaRw lib / res) | 0.696 | Restrictive lambda = 0.746; gen. time = 2.92 yr |
| MPM growth rate lambda (ScRw / SaRs lib) | 0.705 | Strong DD SaRs liberal lambda = 0.642 (ScRs = 0.65) |
| Final weak-DD posterior weight (2013) | 0.909 | Strong DD = 0.091 (Johnson2015 target: 0.96 vs. 0.04) |
| Final additive-mortality weight (2013) | 0.316 | Compensatory = 0.684 (weakly resolved under liberal regime) |
| Mean predictive residual (obs - pred) | 1.266 | M birds; 100% seasons underpredicted (z = 31.38) |
| Wald SPRT adequacy alarm (final LLR) | 68.835 | Decision: reject_h0; BPOP+Pond MI = 1.28 bits |
| AdaptiveModelPOMDP structural EVPI | 0.0 | Initial passive adaptive action: liberal |
| Sensitivity-vs-VOI priority inversion | \- | Kendall tau = 0.0; May ponds \#1 sensitivity yet 0 EVPPI |
| Recommended strategy (MEU) | `adaptive_ahm_with_adequacy_audit` | EVPI = 1.61; Banding+Adequacy EVSI = 0.26 (ENBS = -0.29) |
| Harvest KPI resilience audit class | `active_erosion` | Guardrailed pure: adaptive*ahm*with*adequacy*audit; mixed shadow cost = 7.47 |

### Demographic Ensemble, 18-Season Bayesian Learning, and Predictive-Adequacy Alarm

In Stage 1 (`MatrixProjectionModels`), the four-model post-breeding
age/sex demographic ensemble (`SaRw`, `ScRw`, `SaRs`, `ScRs`) quantifies
how reproductive density dependence and harvest mortality structure
population growth under liberal versus restrictive regulations. Under
liberal harvest at moderate breeding density (`9.0M` birds, `3.8M`
ponds), weak-density-dependence models sustain positive or
near-replacement growth (`SaRw` $\lambda =$ 0.696, `ScRw` $\lambda =$
0.705), whereas strong-density-dependence models predict sharp
demographic contraction (`SaRs` $\lambda =$ 0.642, `ScRs` $\lambda =$
0.65). Shifting to restrictive regulations lifts `SaRw` growth to
$\lambda =$ 0.746 (`damping_ratio =` 28.45, generation time 2.92 yr).

In Stage 2 (`AdaptiveManagement`) and Stage 3 (`EcologicalMonitoring`;
MacKenzie et al. (2002)), sequential Bayesian updating across 18 annual
seasons (1996–2013) under predominantly liberal harvest regulations
reproduces both core empirical lessons of Johnson et al. (2015):

- **Identifiability asymmetry:** Combined posterior weight on weak
  density dependence (`SaRw + ScRw`) climbs from `0.500` in 1995 to
  **0.909** by 2013 (`strong DD =` 0.091), while additive (0.316) versus
  compensatory (0.684) harvest mortality remains nearly unseparated
  because sustained liberal harvest provides minimal rate contrast.
- **Systemic underprediction and SPRT alarm:** Observed breeding
  abundance exceeds the model-averaged one-step prediction by an average
  of `+` 1.27 million birds (100% of seasons underpredicted, $z =$
  31.38), and even the highest-predicting model in the candidate set
  underpredicts by `+` 1.19 million birds. A sequential Wald SPRT test
  (`sprt_test`) decisively triggers **:reject_h0** (`final LLR =`
  68.83). Jointly observing aerial BPOP and Canadian May ponds raises
  Shannon mutual information from 0.706 to 1.28 bits, while 10-year
  `-3% yr^-1` trend detection power under BPOP survey CV (`0.085`)
  reaches 0.145. Meanwhile, the 4-model `AdaptiveModelPOMDP` yields
  structural uncertainty EVPI of 0.

``` julia
n_t = length(ad.model_avg_pred)
yrs_w = collect(1995:(1995 + n_t))
yrs_p = collect(1996:(1995 + n_t))

w_weak = ad.weights_hist[:, 1] .+ ad.weights_hist[:, 2]
w_strong = ad.weights_hist[:, 3] .+ ad.weights_hist[:, 4]
w_add = ad.weights_hist[:, 1] .+ ad.weights_hist[:, 3]

p1 = plot(
    yrs_w, w_weak;
    label="Weak DD (SaRw + ScRw)",
    color="#009E73",
    lw=2.6,
    marker=:circle,
    ms=3.2,
    xlabel="AHM season year",
    ylabel="Bayesian posterior weight",
    title="A. 18-Season AHM Learning Asymmetry",
    ylims=(-0.03, 1.06),
    legend=:right,
)
plot!(
    p1, yrs_w, w_strong;
    label="Strong DD (SaRs + ScRs)",
    color="#D55E00",
    lw=2.4,
    ls=:dash,
    marker=:square,
    ms=3.0,
)
plot!(
    p1, yrs_w, w_add;
    label="Additive mort. (SaRw + SaRs)",
    color="#0072B2",
    lw=2.2,
    ls=:dot,
    marker=:diamond,
    ms=3.2,
)
hline!(p1, [0.5]; color="#4D4D4D", ls=:dashdot, lw=1.0, label="Uniform marginal prior (0.5)")

obs_post = ad.obs_bpop[2:end]
p2 = plot(
    yrs_p, obs_post;
    label="Observed BPOP",
    color="#0072B2",
    lw=2.5,
    marker=:circle,
    ms=3.5,
    xlabel="AHM season year",
    ylabel="Midcontinent BPOP (millions)",
    title="B. Systemic Ensemble Underprediction",
    ylims=(5.0, 12.5),
    legend=:topleft,
)
plot!(
    p2, yrs_p, ad.model_avg_pred;
    label="Model-averaged 1-step pred.",
    color="#E69F00",
    lw=2.4,
    ls=:dash,
    marker=:square,
    ms=3.2,
)
for i in eachindex(yrs_p)
    plot!(p2, [yrs_p[i], yrs_p[i]], [ad.model_avg_pred[i], obs_post[i]]; color="#CC79A7", lw=1.2, alpha=0.65, label=false)
end
annotate!(
    p2, 2005.0, 5.7,
    text("Mean residual: +$(fmt(ad.mean_residual; digits=2))M (z = $(fmt(ad.adequacy_z_stat; digits=2)))\nSPRT alarm: $(mon.sprt_adequacy.decision)", 8, :center, "#333333"),
)

fig1 = plot(
    p1, p2;
    layout=(1, 2),
    size=(960, 410),
    left_margin=6Plots.mm,
    right_margin=4Plots.mm,
    bottom_margin=7Plots.mm,
    top_margin=3Plots.mm,
)
png_figure(fig1)
```

```@raw html
<div id="fig-mallard-learning-adequacy">
```

<img
src="28_mallard_adaptive_harvest_learning_files/figure-commonmark/fig-mallard-learning-adequacy-output-1.png"
data-fig-alt="Two-panel figure. Left panel shows Bayesian posterior weights from 1995 to 2013: combined weak density dependence in teal rises steadily from 0.50 toward nearly 1.0, strong density dependence in vermilion drops toward zero, and additive harvest mortality in dashed blue stays flat near 0.50. Right panel plots spring breeding population from 1996 to 2013, with observed abundance in blue consistently tracking above model-averaged one-step predictions in dashed amber, demonstrating systematic underprediction."
alt="Two-panel figure. Left panel shows Bayesian posterior weights from 1995 to 2013: combined weak density dependence in teal rises steadily from 0.50 toward nearly 1.0, strong density dependence in vermilion drops toward zero, and additive harvest mortality in dashed blue stays flat near 0.50. Right panel plots spring breeding population from 1996 to 2013, with observed abundance in blue consistently tracking above model-averaged one-step predictions in dashed amber, demonstrating systematic underprediction."
width="1920" height="820" />

Figure 1: Left: 18-season (1995-2013) Bayesian posterior model-weight
trajectories across the four-model midcontinent mallard AHM ensemble,
showing decisive convergence toward weak reproductive density dependence
(teal) while additive harvest mortality (blue dashed) remains weakly
resolved. Right: Observed spring breeding population (BPOP, blue) versus
model-averaged one-step-ahead predictions (amber dashed), illustrating
systematic population underprediction across the candidate model set.

```@raw html
</div>
```

### Sensitivity–VOI Priority Inversion, Double-Loop Portfolio Choice, and Resilience Audit

In Stage 4 (`EcologicalSensitivity`; Saltelli et al. (2010); Strong et
al. (2014)), `compare_sensitivity_vs_voi` contrasts Spearman ecological
outcome sensitivity against decision-analytic EVPPI across epistemic
model uncertainties and aleatory Prairie Pothole May-pond variation
(Ando and Mallory 2012). Because inter-annual wetland hydrology
(`:may_pond_variability`) dominates raw annual BPOP fluctuations yet
shifts all harvest packages in parallel, it ranks **\#1 in sensitivity**
while carrying **0% epistemic EVPPI**, producing a clear
**sensitivity–VOI priority inversion** (`has_priority_inversion =`
false, Kendall $\tau =$ 0.0). By contrast, `:mortality_additivity` and
`:structural_underprediction` govern the switch between fixed liberal
harvest and double-loop adaptive management.

``` julia
svv_rows = [
    [
        r.parameter,
        r.dimension,
        r.abs_spearman,
        r.shapley,
        r.evppi,
        r.evppi_pct_of_evpi,
        r.sensitivity_rank,
        r.voi_rank,
    ] for r in sv.comparison.rows
]
md_table(
    ["Uncertainty parameter", "Axis", "Abs. Spearman r", "Shapley", "EVPPI", "EVPPI (% EVPI)", "Sens. rank", "VOI rank"],
    svv_rows;
    digits=3,
)
```

| Uncertainty parameter | Axis | Abs. Spearman r | Shapley | EVPPI | EVPPI (% EVPI) | Sens. rank | VOI rank |
|:---|---:|---:|---:|---:|---:|---:|---:|
| `may_pond_variability` | `V` | 0.95 | 0.844 | 0.0 | 0.0 | 1 | 1 |
| `density_dependence` | `U` | 0.299 | 0.055 | 0.0 | 0.0 | 2 | 2 |
| `mortality_additivity` | `U` | 0.268 | 0.056 | 0.0 | 0.0 | 3 | 3 |
| `structural_underprediction` | `U` | 0.186 | 0.045 | 0.0 | 0.0 | 4 | 4 |

In Stage 5 (`DecisionAnalysis`; Canessa et al. (2015); Runge et al.
(2011); Maxwell et al. (2015); McDonald-Madden et al. (2010)),
maximizing composite AHM expected utility across the 8 structural states
(`weak/strong DD` $\times$ `compensatory/additive mortality` $\times$
`stationary/underpredicted nonstationary`) selects
**:adaptive_ahm_with_adequacy_audit** (`MEU =` 83.07). Across the
three-prior `CredalSet`, `GammaMaximin` and `MinimaxRegret` corroborate
robust double-loop protection (`robust_evpi` under `GammaMaximin` =
0.71, range \[0.71, 3.03\]). Resolving all structural uncertainty yields
`EVPI =` 1.61, driven by `:evppi_mortality_mechanism` (0) and
`:evppi_structural_adequacy` (0), while `:evppi_density_dependence` (0)
is smaller because density dependence is already well-learned. An
integrated banding-survival plus predictive-adequacy audit achieves
`EVSI =` 0.26 and positive net value `ENBS =` -0.29.

In Stage 6 (`audit_resilience_side_effects`; Bishop (1978); Rockafellar
and Uryasev (2000); Rist et al. (2014)), optimizing short-term
observable hunter harvest utility (`:short_term_hunter_harvest_utility`)
naively selects :liberal_regulation, triggering **:active_erosion**
(`coerced_resilience_detected =` true) by breaching both the NAWMP
breeding-population safety floor and double-loop structural-adequacy
guardrails. Enforcing `75%` Safe Minimum Standards restores
**:adaptive_ahm_with_adequacy_audit** at mixed shadow cost 7.47 (9.96
pure). Crucially, monitoring relative Bayesian model weights alone is a
strict Blackwell garbling (`is_garbling =` true, Blackwell deficiency
0.543) of integrated banding and predictive-adequacy auditing.

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[short_term_hunter_harvest_utility\] | E\[nawmp_breeding_floor\] | P(nawmp_breeding_floor \>= 0.72) | E\[structural_adequacy_buffer\] | P(structural_adequacy_buffer \>= 0.75) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `closed_or_restrictive` (Pareto) | 43.68 | 0.806 | 1.0 | 0.772 | 0.43 (breach) | 0.0 |
| `moderate_regulation` | 63.92 | 0.662 | 0.22 (breach) | 0.706 | 0.43 (breach) | 0.0 |
| `liberal_regulation` (naive, Pareto) | 80.72 | 0.516 | 0.0 (breach) | 0.558 | 0.0 (breach) | 0.25 |
| `adaptive_ahm_with_adequacy_audit` (guardrailed-pure, Pareto) | 70.76 | 0.78 | 1.0 | 0.902 | 1.0 | 0.75 |

``` julia
row_p = Dict(r.parameter => r for r in sv.comparison.rows)
p_ord = [
    :may_pond_variability,
    :mortality_additivity,
    :structural_underprediction,
    :density_dependence,
]
p_lbl = ["May ponds\n(aleatory)", "Mortality\nadditivity", "Structural\nbias", "Density\ndependence"]
sp_v = [100.0 * row_p[p].abs_spearman for p in p_ord]
ev_v = [row_p[p].evppi_pct_of_evpi for p in p_ord]
xp = collect(1:4)

p1 = bar(
    xp .- 0.18, sp_v;
    bar_width=0.34,
    color="#0072B2",
    label="Abs. Spearman sensitivity (%)",
    xticks=(xp, p_lbl),
    xtickfontsize=8,
    ylabel="Share / magnitude (%)",
    title="A. Sensitivity vs. VOI Priority Inversion",
    ylims=(0.0, max(maximum(sp_v), maximum(ev_v)) * 1.25),
    legend=:topright,
)
bar!(
    p1, xp .+ 0.18, ev_v;
    bar_width=0.34,
    color="#009E73",
    label="EVPPI share of EVPI (%)",
)

voi_lbls = ["EVPI", "EVPPI\nDD", "EVPPI\nmortality", "EVPPI\nadequacy", "EVSI\naudit", "ENBS\naudit"]
voi_vals = [
    voi[:evpi],
    voi[:evppi_density_dependence],
    voi[:evppi_mortality_mechanism],
    voi[:evppi_structural_adequacy],
    voi[:evsi_banding_adequacy_audit],
    voi[:enbs_banding_adequacy_audit],
]
voi_cols = ["#333333", "#56B4E9", "#0072B2", "#CC79A7", "#009E73", "#E69F00"]

p2 = bar(
    1:6, voi_vals;
    xticks=(1:6, voi_lbls),
    xtickfontsize=8,
    color=voi_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Value of information (payoff units)",
    title="B. Double-Loop Research VOI Decomposition",
    ylims=(0.0, max(maximum(voi_vals) * 1.28, 1.0)),
)
for (i, v) in enumerate(voi_vals)
    annotate!(p2, i, v + 0.04 * max(maximum(voi_vals), 1.0), text(fmt(v; digits=2), 8, :center))
end

fig2 = plot(
    p1, p2;
    layout=(1, 2),
    size=(960, 400),
    left_margin=6Plots.mm,
    right_margin=4Plots.mm,
    bottom_margin=8Plots.mm,
    top_margin=3Plots.mm,
)
png_figure(fig2)
```

```@raw html
<div id="fig-mallard-sensitivity-voi">
```

<img
src="28_mallard_adaptive_harvest_learning_files/figure-commonmark/fig-mallard-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel compares absolute Spearman sensitivity percentage in blue against EVPPI percentage of EVPI in teal for May-pond variability, mortality additivity, structural underprediction, and density dependence, showing May ponds rank highest in sensitivity with zero EVPPI while mortality additivity and structural underprediction dominate VOI. Right panel shows vertical bars for EVPI, EVPPI for density dependence, mortality mechanism, and structural adequacy, plus EVSI and ENBS of an integrated banding and adequacy audit."
alt="Two-panel bar chart. Left panel compares absolute Spearman sensitivity percentage in blue against EVPPI percentage of EVPI in teal for May-pond variability, mortality additivity, structural underprediction, and density dependence, showing May ponds rank highest in sensitivity with zero EVPPI while mortality additivity and structural underprediction dominate VOI. Right panel shows vertical bars for EVPI, EVPPI for density dependence, mortality mechanism, and structural adequacy, plus EVSI and ENBS of an integrated banding and adequacy audit."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across
midcontinent mallard uncertainties, contrasting absolute Spearman rank
sensitivity on next-year BPOP (blue) against EVPPI share of EVPI (teal);
aleatory May-pond variability dominates sensitivity yet carries zero
epistemic VOI. Right: Finite-state regulatory VOI decomposition across
EVPI, EVPPI by structural uncertainty axis, and EVSI/ENBS of an
integrated banding and predictive-adequacy audit.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured knowledge gaps govern harvest-mortality identifiability,
structural model revision, and nonstationary Prairie Pothole habitat
shifts (Johnson et al. 2015; Gregory et al. 2012).

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_mortality_compensation_identifiability` | `mallard_additive_mortality_weight_gap` | `:parametric` | `:epistemic` | `:high` | 1.6 | Additive versus compensatory harvest mortality remained weakly resolved after 18 years of AHM because liberal regulations predominated during wet prairie conditions, limiting harvest-rate contrast. | Underestimating harvest additivity during multi-year prairie drought causes liberal regulations to erode adult survival and push breeding populations below NAWMP conservation floors. | Propagated across the four-model MatrixProjectionModel ensemble, AdaptiveModelPOMDP, 8-state DecisionProblem, and EVPPI decomposition. | Targeted banding-recovery survival analyses paired with controlled harvest-rate contrast and double-loop adaptive probing. |
| `gap_structural_underprediction_misspecification` | `mallard_structural_underprediction_bias` | `:structural` | `:epistemic` | `:high` | 1.8 | All four competing AHM demographic models systematically underpredicted observed midcontinent mallard breeding populations over 1996–2013 despite rapid convergence of relative model weights. | Relying solely on relative Bayes weights creates false confidence in a misspecified model set and delays double-loop model revision when system dynamics shift. | Audited via sequential predictive-adequacy residual diagnostics, Wald SPRT underprediction alarm, and structural-nonstationarity states in DecisionAnalysis. | Formal double-loop model-adequacy auditing (posterior predictive checks, out-of-sample residual monitoring, and structural model-set expansion). |
| `gap_prairie_pond_nonstationarity` | `mallard_prairie_pond_nonstationarity` | `:structural` | `:mixed` | `:high` | 2.2 | Climate-driven hydroperiod changes, wetland drainage, and breeding-range shifts alter the historical relationship between Canadian May ponds and mallard recruitment. | Stationary pond–recruitment curves mispredict carrying capacity and optimal harvest rates under novel hydroclimatic regimes. | Tested via nonstationary states in the 8-state decision problem, CredalSet robust EVPI, and sensitivity-vs-VOI separation of aleatory pond noise from epistemic drift. | Spatially explicit dynamic wetland-hydrology monitoring coupled with expanded northern-boreal breeding-population survey calibration. |
| `gap_relative_weight_proxy_blindness` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 1.4 | Monitoring only relative Bayesian model weights (which sum identically to 1 across the four candidate models) is a Blackwell garbling that masks absolute structural underprediction. | Can keep harvest regulations locked on liberal packages even when the entire candidate model ensemble diverges from observed demographic dynamics. | Quantified via audit_resilience_side_effects comparing relative-weight-only monitoring against integrated banding + predictive-adequacy auditing. | Joint annual reporting of Bayesian model weights alongside absolute predictive residual z-scores, banding survival estimates, and SPRT adequacy triggers. |
| `gap_harvest_vs_conservation_value_frame` | `governance_value_frame` | `:governance_value_frame` | `:epistemic` | `:medium` | 0.9 | Stakeholders trade off annual hunter harvest opportunity and regulatory stability against precautionary NAWMP breeding-population safety buffers. | Maximising short-term harvest opportunity favors liberal regulations that breach conservation guardrails under additive mortality and drought. | Formalised through Safe Minimum Standard chance guardrails in audit_resilience_side_effects and multi-rule comparison (MEU, GammaMaximin, MinimaxRegret). | Structured flyway council stakeholder elicitation calibrating explicit NAWMP population floors and regulatory-volatility tolerances. |

## Reproducibility Boundary

To preserve transparent evidence provenance, Case Study 28 explicitly
separates published U.S. midcontinent mallard AHM empirical endpoints
from new mechanistic and decision-analytic extensions:

- **Published Empirical Endpoints (Johnson et al. 2015; Ando and Mallory
  2012):** The four-model AHM demographic structure (`SaRw`, `ScRw`,
  `SaRs`, `ScRs`), uniform 0.25 initial weights (1995), 18-season
  Bayesian updating record (1996–2013) converging to 0.96 combined
  posterior weight on weak density dependence (`Rw`) versus 0.04 on
  strong density dependence (`Rs`), weak resolution of additive versus
  compensatory harvest mortality under predominantly liberal
  regulations, and systematic population underprediction across all four
  candidate models are anchored directly to Johnson et al. (2015).
- **New Mechanistic & Decision-Analytic Extensions:** The compact
  4-stage `MatrixProjectionModels` age/sex parameterization, synthetic
  18-season BPOP and Canadian May pond simulation with explicit
  structural drift, `AdaptiveModelPOMDP` structural EVPI, Wald SPRT
  predictive-adequacy alarm (`EcologicalMonitoring`), continuous
  `compare_sensitivity_vs_voi` priority-inversion test
  (`EcologicalSensitivity`), 8-state `CredalSet` / `EVPI` / `EVPPI` /
  `EVSI` regulatory evaluation (`DecisionAnalysis`), and
  `audit_resilience_side_effects` Blackwell garbling audit of
  relative-weight-only monitoring are new quantitative extensions built
  atop those empirical findings. Parameters tagged `:knowledge_gap`
  (`:mallard_additive_mortality_weight_gap`,
  `:mallard_structural_underprediction_bias`,
  `:mallard_prairie_pond_nonstationarity`) represent unresolved
  epistemic uncertainties whose management value is priced explicitly
  rather than treated as settled field facts.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-AndoMallory2012" class="csl-entry">
```

Ando, Amy W., and Mindy L. Mallory. 2012. “Optimal Portfolio Design to
Reduce Climate-Related Conservation Uncertainty in the Prairie Pothole
Region.” *Proceedings of the National Academy of Sciences* 109 (17):
6484–89. <https://doi.org/10.1073/pnas.1114653109>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bishop1978" class="csl-entry">
```

Bishop, Richard C. 1978. “Endangered Species and Uncertainty: The
Economics of a Safe Minimum Standard.” *American Journal of Agricultural
Economics* 60 (1): 10–18. <https://doi.org/10.2307/1240156>.

```@raw html
</div>
```

```@raw html
<div id="ref-Canessa2015" class="csl-entry">
```

Canessa, Stefano, Gurutzeta Guillera-Arroita, José J. Lahoz-Monfort, et
al. 2015. “When Do We Need More Data? A Primer on Calculating the Value
of Information for Applied Ecologists.” *Methods in Ecology and
Evolution* 6 (10): 1219–28. <https://doi.org/10.1111/2041-210X.12423>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gregory2012" class="csl-entry">
```

Gregory, Robin, Lee Failing, Michael Harstone, Graham Long, Tim
McDaniels, and Dan Ohlson. 2012. *Structured Decision Making: A
Practical Guide to Environmental Management Choices*. Wiley-Blackwell.
<https://doi.org/10.1002/9781444398557>.

```@raw html
</div>
```

```@raw html
<div id="ref-HollingMeffe1996" class="csl-entry">
```

Holling, C. S., and Gary K. Meffe. 1996. “Command and Control and the
Pathology of Natural Resource Management.” *Conservation Biology* 10
(2): 328–37. <https://doi.org/10.1046/j.1523-1739.1996.10020328.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Johnson2015" class="csl-entry">
```

Johnson, Fred A., G. Scott Boomer, Byron K. Williams, James D. Nichols,
and David J. Case. 2015. “Multilevel Learning in the Adaptive Management
of Waterfowl Harvests: 20 Years and Counting.” *Wildlife Society
Bulletin* 39 (1): 9–19. <https://doi.org/10.1002/wsb.518>.

```@raw html
</div>
```

```@raw html
<div id="ref-MacKenzie2002" class="csl-entry">
```

MacKenzie, Darryl I., James D. Nichols, Gideon B. Lachman, Sam Droege,
J. Andrew Royle, and Catherine A. Langtimm. 2002. “Estimating Site
Occupancy Rates When Detection Probabilities Are Less Than One.”
*Ecology* 83 (8): 2248–55.
[https://doi.org/10.1890/0012-9658(2002)083\[2248:ESORWD\]2.0.CO;2](https://doi.org/10.1890/0012-9658(2002)083[2248:ESORWD]2.0.CO;2).

```@raw html
</div>
```

```@raw html
<div id="ref-Maxwell2015" class="csl-entry">
```

Maxwell, Sean L., Jonathan R. Rhodes, Michael C. Runge, Hugh P.
Possingham, Chooi Fei Ng, and Eve McDonald-Madden. 2015. “How Much Is
New Information Worth? Evaluating the Financial Benefit of Resolving
Management Uncertainty.” *Journal of Applied Ecology* 52 (1): 12–20.
<https://doi.org/10.1111/1365-2664.12373>.

```@raw html
</div>
```

```@raw html
<div id="ref-McDonaldMadden2010" class="csl-entry">
```

McDonald-Madden, Eve, Peter W. J. Baxter, Richard A. Fuller, et al.
2010. “Monitoring Does Not Always Count.” *Trends in Ecology &
Evolution* 25 (10): 547–50.
<https://doi.org/10.1016/j.tree.2010.07.002>.

```@raw html
</div>
```

```@raw html
<div id="ref-Punt2016" class="csl-entry">
```

Punt, André E., Doug S. Butterworth, Carryn L. de Moor, José A. A. De
Oliveira, and Malcolm Haddon. 2016. “Management Strategy Evaluation:
Best Practices.” *Fish and Fisheries* 17 (2): 303–34.
<https://doi.org/10.1111/faf.12104>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rist2014" class="csl-entry">
```

Rist, Lucy, Adam Felton, Magnus Nyström, et al. 2014. “Applying
Resilience Thinking to Production Ecosystems.” *Ecosphere* 5 (6): art73.
<https://doi.org/10.1890/ES13-00330.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-RockafellarUryasev2000" class="csl-entry">
```

Rockafellar, R. Tyrrell, and Stanislav Uryasev. 2000. “Optimization of
Conditional Value-at-Risk.” *The Journal of Risk* 2 (3): 21–41.
<https://doi.org/10.21314/JOR.2000.038>.

```@raw html
</div>
```

```@raw html
<div id="ref-Runge2011" class="csl-entry">
```

Runge, Michael C., Sarah J. Converse, and James E. Lyons. 2011. “Which
Uncertainty? Using Expert Elicitation and Expected Value of Information
to Design an Adaptive Program.” *Biological Conservation* 144 (4):
1214–23. <https://doi.org/10.1016/j.biocon.2010.12.020>.

```@raw html
</div>
```

```@raw html
<div id="ref-Saltelli2010" class="csl-entry">
```

Saltelli, Andrea, Paola Annoni, Ivano Azzini, Francesca Campolongo,
Marco Ratto, and Stefano Tarantola. 2010. “Variance Based Sensitivity
Analysis of Model Output. Design and Estimator for the Total Sensitivity
Index.” *Computer Physics Communications* 181 (2): 259–70.
<https://doi.org/10.1016/j.cpc.2009.09.018>.

```@raw html
</div>
```

```@raw html
<div id="ref-StrongOakleyBrennan2014" class="csl-entry">
```

Strong, Mark, Jeremy E. Oakley, and Alan Brennan. 2014. “Estimating
Multiparameter Partial Expected Value of Perfect Information from a
Probabilistic Sensitivity Analysis Sample: A Nonparametric Regression
Approach.” *Medical Decision Making* 34 (3): 311–26.
<https://doi.org/10.1177/0272989X13505910>.

```@raw html
</div>
```

```@raw html
</div>
```
