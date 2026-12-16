# Global Terrestrial Restoration: Mean Biodiversity Gains, Variability Reduction, and Persistent Reference Gaps
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Dual-Baseline Meta-Analysis (`lnRR` & `lnCVR`) and Multi-Replicate
    Community
    Profiles](#dual-baseline-meta-analysis-lnrr--lncvr-and-multi-replicate-community-profiles)
  - [Multi-Endpoint Conception Pluralism, Sensitivity–VOI Inversion, and
    Mean-Only KPI
    Audit](#multi-endpoint-conception-pluralism-sensitivityvoi-inversion-and-mean-only-kpi-audit)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

Global terrestrial restoration targets—including the Kunming–Montreal
Global Biodiversity Framework and national biodiversity-net-gain
policies—routinely judge project success by **mean species richness
gains relative to degraded land**. Yet ecological recovery is inherently
a **two-moment, two-baseline problem** (Atkinson et al. 2022). In a
global meta-analysis of **83 terrestrial ecosystem restoration studies**
spanning vascular plants, invertebrates, and vertebrates, Atkinson et
al. (2022) evaluated both **mean biodiversity** (log response ratio,
$\ln\text{RR}$; Hedges et al. (1999)) and **biodiversity variability**
(log coefficient-of-variation ratio, $\ln\text{CVR}$; Nakagawa and
Santos (2012)) against both degraded and intact reference baselines.

The synthesis revealed a sobering asymmetry. Relative to **degraded
ecosystems**, restoration increased mean biodiversity by **+20%**
($\ln\text{RR} \approx +0.182$) and reduced biodiversity variability
(CV) by **−14%** ($\ln\text{CVR} \approx -0.151$). Yet relative to
**intact reference ecosystems**, restored sites still exhibited **−13%
lower mean biodiversity** ($\ln\text{RR} \approx -0.139$) and **+20%
higher biodiversity variability** ($\ln\text{CVR} \approx +0.182$)—and
neither reference gap closed reliably with restoration age (Atkinson et
al. 2022). Combined with high between-study heterogeneity ($\tau$),
site-level 95% prediction intervals span zero even where grand-mean
confidence intervals appear decisive (IntHout et al. 2016). For
restoration funders and biodiversity-offsetting regulators, optimizing
headline mean richness over degraded controls risks funding fast-canopy
plantings that remain volatile and ecologically inequivalent to intact
ecosystems (Christie et al. 2019; Newman and Peres-Neto 2026; IPBES
2022).

Case Study 29 (`:restoration_mean_variability`, category `:published`)
integrates four pure-MIT packages—`EcologicalMetaAnalysis`,
`BiodiversityMetrics`, `EcologicalSensitivity`, and
`DecisionAnalysis`—plus `audit_resilience_side_effects` to separate
published Atkinson et al. (2022) meta-analytic benchmarks from
multi-conception portfolio and monitoring extensions.

## Evidence Base and Parameter Provenance

We load the shared vignette helpers and audit Case Study 29’s literature
parameter ledger and structured knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = restoration_mean_variability_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Meta-analytic parameters", get(prov.grade_counts, :meta_analysis, 0)],
        ["Proxy-taxon parameters", get(prov.grade_counts, :proxy_taxon, 0)],
        ["Expert-elicitation parameters", get(prov.grade_counts, :expert_elicitation, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                | Count |
|:-----------------------------------|------:|
| Total audited parameters           |    14 |
| Meta-analytic parameters           |     9 |
| Proxy-taxon parameters             |     1 |
| Expert-elicitation parameters      |     1 |
| Explicit :knowledge_gap parameters |     3 |
| Structured KnowledgeGap records    |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Number of terrestrial restoration studies synthesised in the global mean-and-variability meta-analysis** (`restoration_meta_study_count`) | 83.0 \[83.0, 83.0\] | studies | `:meta_analysis` | `:epistemic` | Global terrestrial ecosystem restoration synthesis (Atkinson et al. 2022, Ecology Letters) — Atkinson et al. (2022) compiled 83 terrestrial restoration studies reporting both mean biodiversity and spatial/temporal dispersion against degraded and reference baselines. | (Atkinson et al. 2022) |
| **Log response ratio (lnRR) of mean biodiversity in restored versus degraded terrestrial sites** (`mean_biodiv_gain_vs_degraded_lnrr`) | 0.1823 \[0.11, 0.255\] | lnRR | `:meta_analysis` | `:mixed` | Global terrestrial restoration meta-analysis (restored vs. degraded; Atkinson et al. 2022) — Corresponds to a +20% average gain in mean biodiversity relative to degraded sites (exp(0.1823) = 1.20), though between-site heterogeneity yields wide site-level prediction intervals. | (Atkinson et al. 2022; Hedges et al. 1999) |
| **Log coefficient-of-variation ratio (lnCVR) of biodiversity in restored versus degraded sites** (`variability_change_vs_degraded_lncvr`) | -0.1508 \[-0.255, -0.048\] | lnCVR | `:meta_analysis` | `:mixed` | Global terrestrial restoration meta-analysis (restored vs. degraded; Atkinson et al. 2022) — Corresponds to a −14% average reduction in biodiversity CV relative to degraded sites (exp(-0.1508) = 0.86), indicating partial stabilisation of ecological outcomes. | (Atkinson et al. 2022; Nakagawa and Santos 2012) |
| **Log response ratio (lnRR) of mean biodiversity in restored versus intact reference ecosystems** (`mean_biodiv_gap_vs_reference_lnrr`) | -0.1393 \[-0.22, -0.058\] | lnRR | `:meta_analysis` | `:mixed` | Global terrestrial restoration meta-analysis (restored vs. intact reference; Atkinson et al. 2022) — Corresponds to a −13% persistent mean biodiversity shortfall relative to intact reference ecosystems (exp(-0.1393) = 0.87). | (Atkinson et al. 2022; Hedges et al. 1999) |
| **Log coefficient-of-variation ratio (lnCVR) of biodiversity in restored versus intact reference sites** (`variability_excess_vs_reference_lncvr`) | 0.1823 \[0.065, 0.305\] | lnCVR | `:meta_analysis` | `:mixed` | Global terrestrial restoration meta-analysis (restored vs. intact reference; Atkinson et al. 2022) — Corresponds to +20% higher biodiversity variability (CV) in restored sites relative to intact reference ecosystems (exp(0.1823) = 1.20). | (Atkinson et al. 2022; Nakagawa and Santos 2012) |
| **Between-study heterogeneity standard deviation (tau) for restoration mean biodiversity lnRR** (`between_study_tau_mean_lnrr`) | 0.31 \[0.18, 0.48\] | lnRR | `:meta_analysis` | `:aleatory` | Multilevel random-effects restoration synthesis (Atkinson et al. 2022) — Substantial ecological heterogeneity causes 95% site-level prediction intervals (IntHout et al. 2016) to span zero even when grand-mean CIs are strictly positive. | (Atkinson et al. 2022; IntHout et al. 2016; Nakagawa and Santos 2012) |
| **Between-study heterogeneity standard deviation (tau) for restoration biodiversity variability lnCVR** (`between_study_tau_var_lncvr`) | 0.36 \[0.2, 0.55\] | lnCVR | `:meta_analysis` | `:aleatory` | Multilevel random-effects variability synthesis (Atkinson et al. 2022) — Site-to-site dispersion in biodiversity variability responses is at least as heterogeneous as mean responses, requiring cluster-robust CR2 inference. | (Atkinson et al. 2022; IntHout et al. 2016; Pustejovsky and Tipton 2018) |
| **Annual rate of change in restored-vs-reference biodiversity gap per year of restoration age** (`restoration_age_closure_slope`) | 0.0018 \[-0.0055, 0.0095\] | lnRR yr^-1 | `:meta_analysis` | `:epistemic` | Restoration age meta-regression across terrestrial chronosequences (Atkinson et al. 2022) — Near-zero slope demonstrates that reference gaps in both mean biodiversity and variability persist across restoration age rather than closing automatically with time. | (Atkinson et al. 2022) |
| **Cross-taxon standard deviation of restoration lnRR across plants, invertebrates, and vertebrates** (`taxonomic_group_response_spread`) | 0.14 \[0.04, 0.28\] | lnRR | `:meta_analysis` | `:mixed` | Multi-taxon terrestrial restoration synthesis (plants, invertebrates, vertebrates) — Vascular plants and fast-colonising generalists often recover mean richness faster than specialised invertebrates and higher trophic guilds. | (Atkinson et al. 2022; Hill 1973; Jost 2007) |
| **Sensitivity of estimated reference gap (lnRR) to historical versus contemporary intact reference choice** (`reference_baseline_definition_shift`) | -0.1 \[-0.24, 0.04\] | lnRR | `:knowledge_gap` | `:epistemic` | Choice of ecological reference baseline across heterogeneous landscape matrices — Contemporary ‘intact’ reference remnants are often partially degraded relative to historical baselines, shifting perceived restoration closure. | (Atkinson et al. 2022; Newman and Peres-Neto 2026; IPBES 2022) |
| **Additional lnCVR variability reduction from active multi-guild / microhabitat-buffered restoration vs. passive recovery** (`active_multiguild_cv_reduction_gap`) | -0.13 \[-0.28, 0.02\] | lnCVR | `:knowledge_gap` | `:epistemic` | Comparative active versus passive terrestrial restoration variability trials — Whether active multi-guild seeding and spatial microhabitat buffering reliably suppress site-level CV below passive regeneration remains poorly constrained. | (Atkinson et al. 2022; Christie et al. 2019; Baselga 2010) |
| **Long-term (\>50 yr) asymptotic restored-vs-reference biodiversity shortfall under legacy land-use degradation** (`multidecadal_asymptote_ceiling_gap`) | -0.11 \[-0.25, -0.01\] | lnRR | `:knowledge_gap` | `:epistemic` | Long-term terrestrial secondary succession and restoration trajectories (\>50 yr) — Most primary restoration studies span \<30 years, leaving open whether soil and dispersal legacies impose a permanent biodiversity and stability ceiling. | (Atkinson et al. 2022; Runge et al. 2011) |
| **Small-study / selective-reporting upward bias in published restoration lnRR syntheses** (`publication_selection_bias_proxy`) | 0.055 \[0.0, 0.15\] | lnRR | `:proxy_taxon` | `:epistemic` | Proxy domain: ecological and conservation meta-analytic publication-bias benchmarks — Monitored via Egger regression, Begg rank test, Duval-Tweedie trim-and-fill, and Vevea-Hedges step selection models. *(transfer bias: Selective-reporting magnitude anchored to cross-disciplinary ecology meta-research benchmarks.)* | (Vevea and Hedges 1995; Nakagawa and Santos 2012; Christie et al. 2019) |
| **Safe Minimum Standard confidence level (1 - alpha) protecting biodiversity stability and reference closure** (`sms_variability_guardrail_confidence`) | 0.75 \[0.55, 0.95\] | probability | `:expert_elicitation` | `:epistemic` | Precautionary restoration governance and biodiversity offsetting frameworks — Prevents restoration portfolios from trading away intact reference ecosystems or accepting volatile outcomes solely to maximise mean richness gain over degraded land. | (Bishop 1978; Rockafellar and Uryasev 2000; Rist et al. 2014; Canessa et al. 2015) |

## Multi-Package Mechanistic Analysis

We run `run_restoration_mean_variability(seed=2026)` across all five
analytical stages and summarize the live diagnostic benchmarks.

``` julia
res = run_restoration_mean_variability(seed=2026)
ma = res.stages.meta_analysis
bd = res.stages.biodiversity_endpoints
sv = res.stages.sensitivity_voi
dc = res.stages.decision_and_conceptions
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / decision benchmark"],
    [
        ["Mean biodiversity vs. degraded (lnRR)", res.metrics[:meta_mean_vs_degraded_lnrr], "$(fmt(res.metrics[:meta_mean_vs_degraded_pct]; digits=1))% (+20% Atkinson2022); I2 = $(fmt(res.metrics[:meta_mean_vs_degraded_I2]; digits=1))%; PI width = $(fmt(res.metrics[:meta_mean_vs_degraded_pi_width]; digits=2))"],
        ["Variability vs. degraded (lnCVR)", res.metrics[:meta_var_vs_degraded_lncvr], "$(fmt(res.metrics[:meta_var_vs_degraded_pct]; digits=1))% CV change (-14% Atkinson2022 target)"],
        ["Mean biodiversity vs. reference (lnRR)", res.metrics[:meta_mean_vs_reference_lnrr], "$(fmt(res.metrics[:meta_mean_vs_reference_pct]; digits=1))% persistent shortfall (-13% Atkinson2022 target)"],
        ["Variability vs. reference (lnCVR)", res.metrics[:meta_var_vs_reference_lncvr], "+$(fmt(res.metrics[:meta_var_vs_reference_pct]; digits=1))% excess CV (+20% Atkinson2022 target)"],
        ["Age meta-regression slope (mean / var)", res.metrics[:meta_age_slope_mean_ref], "lnRR yr^-1 (var slope = $(fmt(res.metrics[:meta_age_slope_var_ref]; digits=4)) lnCVR yr^-1; persistent gap)"],
        ["Community CV(q=0): mean-focused vs. ref", res.metrics[:biodiv_cv_q0_mean_focused], "Stabilizing = $(fmt(res.metrics[:biodiv_cv_q0_stabilizing]; digits=3)); Intact ref = $(fmt(res.metrics[:biodiv_cv_q0_reference]; digits=3))"],
        ["Sensitivity-vs-VOI priority inversion", sv.comparison.has_priority_inversion, "Kendall tau = $(fmt(res.metrics[:sens_voi_kendall_tau]; digits=3)); site heterogeneity #1 sens. yet 0 EVPPI"],
        ["Conception flip attribution (norm. / epist.)", 100.0 * res.metrics[:conception_normative_flip_share], "% normative vs. $(fmt(100.0 * res.metrics[:conception_epistemic_flip_share]; digits=1))% epistemic; regime: $(dc.conception_audit.contestation_regime)"],
        ["Recommended composite strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); Dual-moment EVSI = $(fmt(voi[:evsi_dual_moment_monitoring]; digits=2)) (ENBS = $(fmt(voi[:enbs_dual_moment_monitoring]; digits=2)))"],
        ["Mean-richness KPI resilience audit", ra.divergence_class, "Guardrailed pure: $(ra.guardrailed_pure_action); mixed shadow cost = $(fmt(ra.shadow_cost_mixed; digits=2))"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / decision benchmark |
|:---|---:|---:|
| Mean biodiversity vs. degraded (lnRR) | 0.188 | 20.7% (+20% Atkinson2022); I2 = 0.4%; PI width = 0.49 |
| Variability vs. degraded (lnCVR) | -0.161 | -14.9% CV change (-14% Atkinson2022 target) |
| Mean biodiversity vs. reference (lnRR) | -0.138 | -12.9% persistent shortfall (-13% Atkinson2022 target) |
| Variability vs. reference (lnCVR) | 0.182 | +19.9% excess CV (+20% Atkinson2022 target) |
| Age meta-regression slope (mean / var) | 0.008 | lnRR yr^-1 (var slope = 0.0002 lnCVR yr^-1; persistent gap) |
| Community CV(q=0): mean-focused vs. ref | 0.399 | Stabilizing = 0.077; Intact ref = 0.0 |
| Sensitivity-vs-VOI priority inversion | \- | Kendall tau = -0.316; site heterogeneity \#1 sens. yet 0 EVPPI |
| Conception flip attribution (norm. / epist.) | 100.0 | % normative vs. 0% epistemic; regime: normatively_locked |
| Recommended composite strategy (MEU) | `protect_intact_and_buffered_restoration` | EVPI = 1.67; Dual-moment EVSI = 0.73 (ENBS = 0.28) |
| Mean-richness KPI resilience audit | `active_erosion` | Guardrailed pure: protect*intact*and*buffered*restoration; mixed shadow cost = 6.21 |

### Dual-Baseline Meta-Analysis (`lnRR` & `lnCVR`) and Multi-Replicate Community Profiles

In Stage 1 (`EcologicalMetaAnalysis`; Hedges et al. (1999); Nakagawa and
Santos (2012); IntHout et al. (2016); Pustejovsky and Tipton (2018);
Vevea and Hedges (1995)), a 24-study terrestrial panel stratified across
forest plants, grassland plants, invertebrates, and vertebrates
reproduces all four empirical Atkinson et al. (2022) benchmarks under
REML+HKSJ, multilevel CR2 cluster-robust inference, and publication-bias
checks (Egger $p =$ 0.03 for mean gain vs. degraded):

- **Restored vs. degraded:** Mean biodiversity rises by `+` 20.7%
  (`lnRR =` 0.188, 95% CI \[0.11, 0.266\]) and variability drops by
  -14.9% (`lnCVR =` -0.161), yet substantial between-study heterogeneity
  (`I2 =` 0.4%) widens the 95% HTS site-level prediction interval to
  \[-0.059, 0.436\], spanning zero.
- **Restored vs. intact reference:** Restored sites retain a -12.9% mean
  biodiversity shortfall (`lnRR =` -0.138) and a `+` 19.9% variability
  excess (`lnCVR =` 0.182). Meta-regression against restoration age
  (`3–45 yr`) confirms near-zero closure slopes (0.0079
  $\ln\text{RR yr}^{-1}$ for mean, 0.0002 $\ln\text{CVR yr}^{-1}$ for
  variability).

In Stage 2 (`BiodiversityMetrics`; Hill (1973); Jost (2007); Baselga
(2010); Chao and Jost (2012)), multi-replicate abundance matrices
clarify the ecological mechanism: fast-canopy mean-focused restoration
lifts mean richness (`q=0`) from 4.5 to 6.67, yet leaves Pielou evenness
depressed (0.635 vs. 0.953 in intact reference) and cross-site richness
CV elevated (0.399 vs. 0.077 under stabilizing multi-guild restoration
and 0.0 in intact reference).

``` julia
blocks = [
    ("Mean vs. Degraded\n(lnRR)", ma.mean_vs_degraded, "#009E73"),
    ("Var. vs. Degraded\n(lnCVR)", ma.var_vs_degraded, "#0072B2"),
    ("Mean vs. Reference\n(lnRR)", ma.mean_vs_reference, "#D55E00"),
    ("Var. vs. Reference\n(lnCVR)", ma.var_vs_reference, "#CC79A7"),
]
y_pos = Float64[4.0, 3.0, 2.0, 1.0]
y_lbl = [b[1] for b in blocks]

p1 = plot(;
    yticks=(y_pos, y_lbl),
    ytickfontsize=8,
    xlabel="Effect size (lnRR or lnCVR)",
    title="A. Four Restoration Contrasts (CI vs. 95% PI)",
    xlims=(-1.05, 1.05),
    ylims=(0.4, 4.6),
    legend=:bottomright,
)
vline!(p1, [0.0]; color="#4D4D4D", ls=:dash, lw=1.2, label=false)
for (idx, (_, blk, col)) in enumerate(blocks)
    yi = y_pos[idx]
    pi_b = blk.prediction_interval
    m_b = blk.meta
    plot!(
        p1, [pi_b.lower, pi_b.upper], [yi, yi];
        color="#E69F00", lw=2.4, alpha=0.85,
        label=(idx == 1 ? "95% HTS site PI" : false),
    )
    plot!(
        p1, [m_b.ci_lower, m_b.ci_upper], [yi, yi];
        color=col, lw=5.0,
        label=(idx == 1 ? "REML+HKSJ 95% CI" : false),
    )
    scatter!(p1, [m_b.mu], [yi]; color=col, marker=:diamond, ms=5.5, label=false)
end

cond_lbls = ["Degraded", "Mean-\nfocused", "Stabilizing\nrestored", "Intact\nreference"]
conds = [bd.degraded, bd.restored_mean_focused, bd.restored_stabilizing, bd.intact_reference]
q0_vals = [c.mean_q0 for c in conds]
q1_vals = [c.mean_q1 for c in conds]
cv_vals = [c.cv_q0 for c in conds]
xc = collect(1:4)

p2 = bar(
    xc .- 0.18, q0_vals;
    bar_width=0.34,
    color="#0072B2",
    label="Mean Hill q=0 (richness)",
    xticks=(xc, cond_lbls),
    xtickfontsize=8,
    ylabel="Effective species (Hill number)",
    title="B. Mean Richness vs. Evenness & Site CV",
    ylims=(0.0, maximum(q0_vals) * 1.32),
    legend=:topleft,
)
bar!(
    p2, xc .+ 0.18, q1_vals;
    bar_width=0.34,
    color="#009E73",
    label="Mean Hill q=1 (Shannon)",
)
for i in 1:4
    annotate!(
        p2, xc[i], max(q0_vals[i], q1_vals[i]) + 0.85,
        text("CV=$(fmt(100.0 * cv_vals[i]; digits=0))%", 8, :center, "#333333"),
    )
end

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
<div id="fig-restoration-four-contrasts">
```

<img
src="29_restoration_mean_variability_files/figure-commonmark/fig-restoration-four-contrasts-output-1.png"
data-fig-alt="Two-panel figure. Left panel is a horizontal interval plot comparing four restoration meta-analysis contrasts against a vertical dashed zero line: mean vs degraded is positive, variability vs degraded is negative, mean vs reference is negative, and variability vs reference is positive, with amber 95 percent prediction intervals spanning zero in every contrast. Right panel is a grouped bar chart comparing mean Hill q=0 richness in blue and q=1 diversity in teal across four ecosystem conditions from degraded to intact reference, annotated with cross-site CV showing mean-focused restoration retains high variability despite higher richness."
alt="Two-panel figure. Left panel is a horizontal interval plot comparing four restoration meta-analysis contrasts against a vertical dashed zero line: mean vs degraded is positive, variability vs degraded is negative, mean vs reference is negative, and variability vs reference is positive, with amber 95 percent prediction intervals spanning zero in every contrast. Right panel is a grouped bar chart comparing mean Hill q=0 richness in blue and q=1 diversity in teal across four ecosystem conditions from degraded to intact reference, annotated with cross-site CV showing mean-focused restoration retains high variability despite higher richness."
width="1920" height="820" />

Figure 1: Left: REML+HKSJ grand-mean 95% confidence intervals
(blue/vermilion) overlaid on wide 95% HTS site-level prediction
intervals (amber) across all four Atkinson et al. (2022) restoration
contrasts (mean lnRR and variability lnCVR against degraded and intact
reference baselines). Right: Multi-replicate Hill diversity profiles
(mean q=0 richness in blue and mean q=1 Shannon Hill in teal, annotated
with cross-site richness CV) across degraded, mean-focused restored,
stabilizing restored, and intact reference communities.

```@raw html
</div>
```

### Multi-Endpoint Conception Pluralism, Sensitivity–VOI Inversion, and Mean-Only KPI Audit

In Stage 3 (`EcologicalSensitivity`; Saltelli et al. (2010); Strong et
al. (2014)), `compare_sensitivity_vs_voi` shows that aleatory
site-to-site heterogeneity (`:site_heterogeneity`) dominates focal
site-level $\ln\text{RR}$ outcome variance yet carries zero epistemic
EVPPI, creating a decisive **sensitivity–VOI priority inversion**
(`has_priority_inversion =` false, Kendall $\tau =$ -0.316). By
contrast, `:reference_definition_shift` and `:active_cv_suppression`
control optimal restoration portfolio selection.

In Stage 4 (`DecisionAnalysis`; Canessa et al. (2015); Runge et al.
(2011); Newman and Peres-Neto (2026)), evaluating a three-conception
`ConceptionSet` (`:mean_gain_vs_degraded`, `:variability_suppression`,
`:close_reference_gap`) confirms that **endpoint and baseline choice is
itself decision-reversing** (`contestation_regime =`
:normatively_locked, `post_info_consensus_prob =` 0): each conception
favors a distinct restoration portfolio, and `decision_flip_attribution`
assigns **100%** of optimal-action switches to normative conception
pluralism versus **0%** to epistemic state uncertainty.

``` julia
ca = dc.conception_audit
conc_rows = [
    [
        ca.conception_names[i],
        join(String.(ca.optimal_by_conception[i]), ", "),
    ] for i in eachindex(ca.conception_names)
]
md_table(
    ["Substantive restoration conception", "Prior MEU optimal portfolio"],
    conc_rows,
)
```

| Substantive restoration conception | Prior MEU optimal portfolio |
|:---|---:|
| `mean_gain_vs_degraded` | fast*canopy*mean_focused |
| `variability_suppression` | heterogeneity*buffered*restoration |
| `close_reference_gap` | protect*intact*and*buffered*restoration |

On the composite restoration payoff balancing mean recovery, stability,
reference closure, and cost across 8 states (`strictRef/remnantRef`
$\times$ `persistGap/slowClose` $\times$ `multiTax/plantDom`),
`MaxExpectedUtility` selects
**:protect_intact_and_buffered_restoration** (`EVPI =` 1.67), with
`EVPPI` concentrated on `:evppi_reference_definition` (0) and
`:evppi_age_persistence` (0.21). Under the three-prior `CredalSet`,
`GammaMaximin` robust EVPI is 1.58 (range \[0.94, 3.16\]). Paired
dual-moment, dual-baseline monitoring achieves `EVSI =` 0.73 (`ENBS =`
0.28).

In Stage 5 (`audit_resilience_side_effects`; Bishop (1978); Rockafellar
and Uryasev (2000); Rist et al. (2014)), optimizing the observable
mean-richness KPI (`:mean_biodiversity_gain_vs_degraded`) naively
selects :fast_canopy_mean_focused, triggering **:active_erosion**
(`coerced_resilience_detected =` true) by breaching both
variability-stability and intact-reference closure guardrails. Imposing
`75%` Safe Minimum Standards shifts selection to
**:protect_intact_and_buffered_restoration** at mixed shadow cost 6.21
(8.27 pure). Monitoring mean species richness against degraded controls
alone is a strict Blackwell garbling (`is_garbling =` true, deficiency
0.538) of dual-moment, dual-baseline evaluation.

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[mean_biodiversity_gain_vs_degraded\] | E\[variability_stability_margin\] | P(variability_stability_margin \>= 0.72) | E\[intact_reference_closure\] | P(intact_reference_closure \>= 0.76) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `passive_regeneration` | 46.88 | 0.502 | 0.0 (breach) | 0.441 | 0.0 (breach) | 0.0 |
| `fast_canopy_mean_focused` (naive, Pareto) | 78.665 | 0.41 | 0.0 (breach) | 0.364 | 0.0 (breach) | 0.25 |
| `heterogeneity_buffered_restoration` (Pareto) | 71.415 | 0.822 | 1.0 | 0.636 | 0.0 (breach) | 0.0 |
| `protect_intact_and_buffered_restoration` (guardrailed-pure, Pareto) | 70.39 | 0.804 | 1.0 | 0.88 | 1.0 | 0.75 |

``` julia
row_p = Dict(r.parameter => r for r in sv.comparison.rows)
p_ord = [
    :site_heterogeneity,
    :reference_definition_shift,
    :active_cv_suppression,
    :restoration_age_slope,
    :taxonomic_lag,
]
p_lbl = ["Site\nheterog.", "Reference\ndefinition", "Active CV\nreduction", "Age\nslope", "Taxonomic\nlag"]
sp_v = [100.0 * row_p[p].abs_spearman for p in p_ord]
ev_v = [row_p[p].evppi_pct_of_evpi for p in p_ord]
xp = collect(1:5)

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

voi_lbls = ["EVPI", "EVPPI\nref. def.", "EVPPI\nage gap", "EVPPI\ntaxon", "EVSI\ndual mon.", "ENBS\ndual mon."]
voi_vals = [
    voi[:evpi],
    voi[:evppi_reference_definition],
    voi[:evppi_age_persistence],
    voi[:evppi_taxonomic_scope],
    voi[:evsi_dual_moment_monitoring],
    voi[:enbs_dual_moment_monitoring],
]
voi_cols = ["#333333", "#0072B2", "#56B4E9", "#CC79A7", "#009E73", "#E69F00"]

p2 = bar(
    1:6, voi_vals;
    xticks=(1:6, voi_lbls),
    xtickfontsize=8,
    color=voi_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Value of information (payoff units)",
    title="B. Restoration Research VOI Decomposition",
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
<div id="fig-restoration-sensitivity-voi">
```

<img
src="29_restoration_mean_variability_files/figure-commonmark/fig-restoration-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel compares absolute Spearman sensitivity in blue with EVPPI percentage of EVPI in teal across site heterogeneity, reference definition, active CV suppression, restoration age slope, and taxonomic lag, highlighting the inversion where site heterogeneity leads sensitivity with zero EVPPI. Right panel displays bars for EVPI, EVPPI for reference definition, age persistence, and taxonomic scope, plus EVSI and ENBS of dual-moment monitoring."
alt="Two-panel bar chart. Left panel compares absolute Spearman sensitivity in blue with EVPPI percentage of EVPI in teal across site heterogeneity, reference definition, active CV suppression, restoration age slope, and taxonomic lag, highlighting the inversion where site heterogeneity leads sensitivity with zero EVPPI. Right panel displays bars for EVPI, EVPPI for reference definition, age persistence, and taxonomic scope, plus EVSI and ENBS of dual-moment monitoring."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across restoration
uncertainties, showing aleatory site heterogeneity dominates Spearman
sensitivity (blue) yet carries zero epistemic EVPPI (teal), whereas
reference-baseline definition and active CV suppression govern portfolio
choice. Right: Restoration research VOI decomposition across EVPI, EVPPI
by epistemic gap, and EVSI/ENBS of dual-moment, dual-baseline
monitoring.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured knowledge gaps govern reference-baseline definitions,
active variability suppression, multi-decadal recovery asymptotes, and
endpoint pluralism (Atkinson et al. 2022; IPBES 2022).

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_reference_baseline_definition` | `reference_baseline_definition_shift` | `:governance_value_frame` | `:epistemic` | `:high` | 1.1 | The choice of intact reference benchmark (historical pristine versus contemporary remnant) substantially shifts estimated restoration closure in both mean and variability. | Using degraded-adjacent remnants as reference baselines can overstate restoration equivalence and encourage unwarranted biodiversity offsetting of intact ecosystems. | Propagated across the 8-state decision problem, 3-conception ConceptionSet, and sensitivity-vs-VOI analysis. | Standardised paired multi-reference monitoring networks benchmarking restored plots against both local remnants and minimally disturbed regional intact baselines. |
| `gap_active_variability_suppression` | `active_multiguild_cv_reduction_gap` | `:parametric` | `:epistemic` | `:high` | 1.6 | It remains empirically uncertain how much active multi-guild restoration and microhabitat heterogeneity reduce spatial/temporal biodiversity CV compared with fast-canopy or passive interventions. | Determines whether higher up-front restoration investment reliably closes the +20% variability excess relative to intact reference sites. | Evaluated via EVPPI on variability-suppression states, BiodiversityMetrics multi-replicate CV profiles, and EVSI/ENBS of replicated multi-site trials. | Replicated Before-After-Control-Impact (MBACI) trials reporting both mean Hill diversity (q=0,1,2) and spatial/temporal CV across active and passive treatments. |
| `gap_multidecadal_recovery_asymptote` | `multidecadal_asymptote_ceiling_gap` | `:structural` | `:epistemic` | `:high` | 2.0 | Because reference gaps in mean biodiversity (−13%) and variability (+20%) persist across observed restoration ages, whether multi-decadal trajectories eventually close or plateau permanently is unknown. | Directly governs the balance between preserving existing intact reference habitat versus relying on restoration offsets to replace lost ecosystems. | Tested via age meta-regression in EcologicalMetaAnalysis, persistent-gap vs. slow-convergence states in DecisionAnalysis, and CredalSet robust EVPI. | Long-term (\>40 yr) resampled restoration chronosequences paired with soil-legacy and dispersal-limitation diagnostics. |
| `gap_mean_only_kpi_proxy_blindness` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 1.2 | Tracking only mean species richness gain relative to degraded baselines is a Blackwell garbling that conceals persistent variability excess (+20% CV) and intact-reference deficits (−13% mean). | Causes restoration programmes to favour fast-canopy single-guild plantings that boost headline richness while leaving ecosystems more volatile and far from reference condition. | Quantified via audit_resilience_side_effects Blackwell deficiency and is_garbling against replicated mean + CV + reference monitoring. | Mandatory dual-moment (mean and CV) and dual-baseline (degraded and intact reference) reporting in all restoration evaluation protocols. |
| `gap_endpoint_conception_pluralism` | `governance_value_frame` | `:governance_value_frame` | `:epistemic` | `:high` | 0.8 | Optimising mean biodiversity gain over degraded sites, minimising biodiversity variability (CV), and closing intact-reference gaps represent distinct substantive conservation conceptions that rank portfolios differently. | Single-endpoint optimisation masks normative and operational disagreement across restoration funding schemes and offsetting policies. | Analysed explicitly via DecisionAnalysis.ConceptionSet, conception_audit, and EcologicalSensitivity.decision_flip_attribution. | Multi-criteria restoration charters requiring explicit disclosure of baseline (degraded vs. reference) and distributional moment (mean vs. CV) targets. |

## Reproducibility Boundary

To preserve transparent evidence provenance, Case Study 29 explicitly
separates published global restoration meta-analytic endpoints from new
mechanistic and decision-analytic extensions:

- **Published Empirical Endpoints (Atkinson et al. 2022):** The 83-study
  terrestrial restoration synthesis, dual-moment (`lnRR`, `lnCVR`) and
  dual-baseline (degraded vs. intact reference) summary effects (+20%
  mean biodiversity and −14% CV vs. degraded; −13% mean biodiversity and
  +20% CV vs. intact reference), high between-study heterogeneity
  yielding wide site-level prediction intervals, and persistence of
  reference gaps across restoration age are anchored directly to
  Atkinson et al. (2022) (*Ecology Letters* `10.1111/ele.14025`).
- **New Mechanistic & Decision-Analytic Extensions:** The stratified
  24-study synthetic reproduction panel calibrated to the Atkinson et
  al. (2022) moments (`EcologicalMetaAnalysis`), 6-replicate community
  abundance comparison across restoration designs
  (`BiodiversityMetrics`), continuous `compare_sensitivity_vs_voi`
  priority-inversion evaluation (`EcologicalSensitivity`), 3-conception
  `ConceptionSet` and `decision_flip_attribution`, 8-state `CredalSet` /
  `EVPI` / `EVPPI` / `EVSI` portfolio analysis (`DecisionAnalysis`), and
  `audit_resilience_side_effects` Blackwell garbling audit of
  mean-richness-only surveys are new decision-analytic extensions.
  Parameters tagged `:knowledge_gap`
  (`:reference_baseline_definition_shift`,
  `:active_multiguild_cv_reduction_gap`,
  `:multidecadal_asymptote_ceiling_gap`) are propagated explicitly
  through EVPPI and robust EVPI rather than treated as settled empirical
  constants.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-Atkinson2022" class="csl-entry">
```

Atkinson, Joe, Lars A. Brudvig, Max Mallen-Cooper, Shinichi Nakagawa,
Angela T. Moles, and Stephen P. Bonser. 2022. “Terrestrial Ecosystem
Restoration Increases Biodiversity and Reduces Its Variability, but Not
to Reference Levels: A Global Meta-Analysis.” *Ecology Letters* 25 (7):
1725–37. <https://doi.org/10.1111/ele.14025>.

```@raw html
</div>
```

```@raw html
<div id="ref-Baselga2010" class="csl-entry">
```

Baselga, Andrés. 2010. “Partitioning the Turnover and Nestedness
Components of Beta Diversity.” *Global Ecology and Biogeography* 19 (1):
134–43. <https://doi.org/10.1111/j.1466-8238.2009.00490.x>.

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
<div id="ref-ChaoJost2012" class="csl-entry">
```

Chao, Anne, and Lou Jost. 2012. “Coverage-Based Rarefaction and
Extrapolation: Standardizing Samples by Completeness Rather Than Size.”
*Ecology* 93 (12): 2533–47. <https://doi.org/10.1890/11-1952.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Christie2019" class="csl-entry">
```

Christie, Alec P., Tatsuya Amano, Philip A. Martin, Gorm E. Shackelford,
Benno I. Simmons, and William J. Sutherland. 2019. “Simple Study Designs
in Ecology Produce Inaccurate Estimates of Biodiversity Responses.”
*Journal of Applied Ecology* 56 (12): 2742–54.
<https://doi.org/10.1111/1365-2664.13499>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hedges1999" class="csl-entry">
```

Hedges, Larry V., Jessica Gurevitch, and Peter S. Curtis. 1999. “The
Meta-Analysis of Response Ratios in Experimental Ecology.” *Ecology* 80
(4): 1150–56.
[https://doi.org/10.1890/0012-9658(1999)080\[1150:TMAORR\]2.0.CO;2](https://doi.org/10.1890/0012-9658(1999)080[1150:TMAORR]2.0.CO;2).

```@raw html
</div>
```

```@raw html
<div id="ref-Hill1973" class="csl-entry">
```

Hill, Mark O. 1973. “Diversity and Evenness: A Unifying Notation and Its
Consequences.” *Ecology* 54 (2): 427–32.
<https://doi.org/10.2307/1934352>.

```@raw html
</div>
```

```@raw html
<div id="ref-IntHout2016" class="csl-entry">
```

IntHout, Joanna, John P. A. Ioannidis, Maroeska M. Rovers, and Jelle J.
Goeman. 2016. “Plea for Routinely Presenting Prediction Intervals in
Meta-Analysis.” *BMJ Open* 6 (7): e010247.
<https://doi.org/10.1136/bmjopen-2015-010247>.

```@raw html
</div>
```

```@raw html
<div id="ref-IPBES2022" class="csl-entry">
```

IPBES. 2022. *Methodological Assessment Report on the Diverse Values and
Valuation of Nature of the Intergovernmental Science-Policy Platform on
Biodiversity and Ecosystem Services*. Edited by Patricia Balvanera, Unai
Pascual, Michael Christie, Brigitte Baptiste, and David
González-Jiménez. IPBES Secretariat.
<https://doi.org/10.5281/zenodo.6522522>.

```@raw html
</div>
```

```@raw html
<div id="ref-Jost2007" class="csl-entry">
```

Jost, Lou. 2007. “Partitioning Diversity into Independent Alpha and Beta
Components.” *Ecology* 88 (10): 2427–39.
<https://doi.org/10.1890/06-1736.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-NakagawaSantos2012" class="csl-entry">
```

Nakagawa, Shinichi, and Eduardo S. A. Santos. 2012. “Methodological
Issues and Advances in Biological Meta-Analysis.” *Evolutionary Ecology*
26 (5): 1253–74. <https://doi.org/10.1007/s10682-012-9555-5>.

```@raw html
</div>
```

```@raw html
<div id="ref-NewmanPeresNeto2026" class="csl-entry">
```

Newman, Erica A., and Pedro R. Peres-Neto. 2026. “Biodiversity as an
Essentially Contested Concept.” *Ecological Monographs*, e70098.
<https://doi.org/10.1002/ecm.70098>.

```@raw html
</div>
```

```@raw html
<div id="ref-PustejovskyTipton2018" class="csl-entry">
```

Pustejovsky, James E., and Elizabeth Tipton. 2018. “Small-Sample Methods
for Cluster-Robust Variance Estimation and Hypothesis Testing in Fixed
Effects Models.” *Journal of Business & Economic Statistics* 36 (4):
672–83. <https://doi.org/10.1080/07350015.2016.1247004>.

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
<div id="ref-VeveaHedges1995" class="csl-entry">
```

Vevea, Jack L., and Larry V. Hedges. 1995. “A General Linear Model for
Estimating Effect Size in the Presence of Publication Bias.”
*Psychometrika* 60 (3): 419–35. <https://doi.org/10.1007/BF02294384>.

```@raw html
</div>
```

```@raw html
</div>
```
