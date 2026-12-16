# Elwha River Two-Dam Removal and Riparian Vegetation Recovery: Dendritic Connectivity, Sediment-Pulse Mediation, and Landform-Targeted Restoration
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Dendritic River Reconnection, Reach-Specific BACI, and
    Opposite-Sign Landform
    Meta-Analysis](#dendritic-river-reconnection-reach-specific-baci-and-opposite-sign-landform-meta-analysis)
  - [Sensitivity-vs-VOI Inversion, Adaptive Restoration VOI, and
    Short-Term Cover-KPI
    Audit](#sensitivity-vs-voi-inversion-adaptive-restoration-voi-and-short-term-cover-kpi-audit)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

The decommissioning of the 32 m Elwha Dam (rkm 7.9, removed 2011–2012)
and the 64 m Glines Canyon Dam (rkm 21.6, removed 2011–2014) on
Washington’s Olympic Peninsula represents the largest dam removal in
North American history. Across twelve years of permanent USGS vegetation
and environmental plot monitoring (2005–2017), Brown et al. (2022)
documented both the scale of pre-removal degradation and a striking
geomorphic mediation of downstream riparian plant recovery. Prior to dam
removal, **native riparian plant species richness below the dams was 41%
lower** than in unimpounded upstream Olympic National Park reference
reaches. Six years after removal began, restored longitudinal hydrochory
and freshly deposited floodplain alluvium drove a **~31% increase in
native riparian species richness between the two dams**. Yet the massive
downstream sediment pulse simultaneously **reduced native riparian
richness in heavily aggraded lowest-reach settings** below the former
Elwha Dam through deep sediment burial and mobile-bar instability (Brown
et al. 2022).

This opposite-sign landform response exposes two operational traps for
large-scale river restoration managers:

1.  **River-wide pooling masks local degradation:** Aggregating
    permanent plots across reaches and landforms into a single
    watershed-wide mean hides the sharp sign reversal between recovering
    middle-reach floodplains and buried lowest-reach bars, inflating
    between-stratum heterogeneity and pushing prediction intervals
    across zero (Atkinson et al. 2022; Nakagawa and Santos 2012; IntHout
    et al. 2016; Pustejovsky and Tipton 2018).
2.  **Short-term green-up KPI coercion:** Evaluating restoration success
    by rapid 3-year total stem cover or coarse aerial green-up rewards
    uniform river-wide broadcast seeding, which suffers heavy scour and
    burial washout under prolonged bedload reworking while failing to
    contain non-native ruderal colonisation on freshly exposed alluvium
    (Holling and Meffe 1996; Rist et al. 2014; Bishop 1978).

Case Study 22 (`:elwha_riparian_dam_removal`, category `:published`)
integrates five pure-MIT packages—`LandscapeConnectivity`,
`EcologicalCausalInference`, `EcologicalMetaAnalysis`,
`EcologicalSensitivity`, and `DecisionAnalysis`—plus
`audit_resilience_side_effects` to couple published Elwha empirical
contrasts with sediment-aware adaptive restoration decisions.

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit Case Study 22’s literature
parameter ledger and structured knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = elwha_riparian_dam_removal_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Elwha River parameters", get(prov.grade_counts, :empirical, 0)],
        ["Meta-analytic synthesis parameters", get(prov.grade_counts, :meta_analysis, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                | Count |
|:-----------------------------------|------:|
| Total audited parameters           |    14 |
| Empirical Elwha River parameters   |     7 |
| Meta-analytic synthesis parameters |     3 |
| Explicit :knowledge_gap parameters |     4 |
| Structured KnowledgeGap records    |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Pre-removal native riparian plant richness deficit below dams vs. upstream reference** (`pre_dam_native_richness_deficit`) | 0.41 \[0.32, 0.5\] | proportion | `:empirical` | `:mixed` | Elwha River, Washington, USA (USGS pre-removal surveys 2005–2010) — Native riparian species richness below Elwha and Glines Canyon Dams was 41% lower than upstream unimpounded reference reaches prior to dam removal. | (Brown et al. 2022) |
| **Relative native riparian richness increase between dams 6 years after removal began** (`between_dam_richness_gain_6yr`) | 0.31 \[0.2, 0.42\] | proportion | `:empirical` | `:mixed` | Elwha River middle reach between Glines Canyon and Elwha Dams (2011–2017) — Six years after dam removal commenced, native riparian plant richness in the reach between the two dams increased by approximately 31%. | (Brown et al. 2022) |
| **Location of lower Elwha Dam upstream from river mouth** (`elwha_dam_rkm`) | 7.9 \[7.5, 8.2\] | rkm | `:empirical` | `:aleatory` | Lower Elwha River, Olympic Peninsula, Washington, USA — Elwha Dam (32 m high) blocked longitudinal propagule, water, and sediment transport at river kilometre 7.9 until removal (2011–2012). | (Brown et al. 2022) |
| **Location of upper Glines Canyon Dam upstream from river mouth** (`glines_canyon_dam_rkm`) | 21.6 \[21.0, 22.0\] | rkm | `:empirical` | `:aleatory` | Middle Elwha River, Olympic National Park, Washington, USA — Glines Canyon Dam (64 m high) impounded Lake Mills at river kilometre 21.6 until phased removal completed in August 2014. | (Brown et al. 2022) |
| **USGS Elwha River vegetation and environmental survey duration** (`usgs_survey_span_yr`) | 12.0 \[10.0, 13.0\] | yr | `:empirical` | `:aleatory` | Elwha River permanent riparian plots (2005–2017) — Twelve-year pre- and post-removal monitoring across upstream reference, between-dam, and lowest-reach landforms. | (Brown et al. 2022) |
| **Native richness log response ratio (lnRR) on newly deposited floodplain landforms** (`floodplain_sediment_lnrr`) | 0.27 \[0.14, 0.4\] | lnRR | `:empirical` | `:mixed` | Elwha River newly deposited floodplains (2011–2017) — Restored hydrochory and fine/mixed sediment deposition stimulated native plant establishment (~+31% richness, ln(1.31) ≈ 0.27) on newly deposited floodplains. | (Brown et al. 2022; Hedges et al. 1999) |
| **Native richness log response ratio (lnRR) in heavily aggraded lowest-reach settings** (`lowest_reach_sediment_lnrr`) | -0.22 \[-0.38, -0.06\] | lnRR | `:empirical` | `:mixed` | Elwha River lowest reach below former Elwha Dam (2011–2017) — Severe sediment pulse burial and bar instability reduced native riparian richness in certain lowest-reach landforms, reversing the sign of the floodplain response. | (Brown et al. 2022; Hedges et al. 1999) |
| **Between-stratum restoration effect heterogeneity SD (lnRR scale)** (`restoration_site_heterogeneity_tau`) | 0.28 \[0.14, 0.48\] | lnRR | `:meta_analysis` | `:mixed` | Global terrestrial restoration meta-analysis and ecological synthesis standards — High spatial and geomorphic heterogeneity causes pooled grand means to mask negative local strata, widening 95% prediction intervals across zero. | (Atkinson et al. 2022; Nakagawa and Santos 2012; IntHout et al. 2016; Pustejovsky and Tipton 2018) |
| **Fractional confounding reduction achieved by replicated BACI vs. post-only survey** (`baci_causal_accuracy_gain`) | 0.65 \[0.4, 0.85\] | dimensionless | `:meta_analysis` | `:epistemic` | Global conservation study-design meta-analysis and OVB sensitivity literature — Upstream-reference BACI contrasts substantially reduce bias relative to Control-Impact or After-only monitoring, though landform-level sediment confounding persists. | (Christie et al. 2019; Underwood 1994; Cinelli and Hazlett 2020; VanderWeele and Ding 2017) |
| **Safe Minimum Standard confidence floor (1 - alpha) for native riparian resilience** (`sms_riparian_guardrail_confidence`) | 0.75 \[0.6, 0.9\] | dimensionless | `:meta_analysis` | `:epistemic` | Precautionary conservation governance and resilience-guardrail framework — Sets the chance-constraint probability floor preventing short-term uniform cover gains from masking lowest-reach native richness loss or non-native takeover. | (Bishop 1978; Holling and Meffe 1996; Rist et al. 2014; Runge et al. 2011; Canessa et al. 2015) |
| **Duration of elevated bedload instability and fine-sediment reworking post-removal** (`sediment_pulse_persistence_yr`) | 8.0 \[4.0, 18.0\] | yr | `:knowledge_gap` | `:epistemic` | Unmeasured multi-decadal geomorphic relaxation of the lower Elwha River — Controls whether newly deposited bars stabilise rapidly for native colonisation or undergo repeated scour/burial that washes out uniform seeding. | (Brown et al. 2022; Atkinson et al. 2022) |
| **Rate at which buried lowest-reach bars recover toward upstream reference richness** (`lowest_reach_burial_reversal_rate`) | 0.35 \[0.08, 0.72\] | proportion decade^-1 | `:knowledge_gap` | `:epistemic` | Unmeasured \>6-year trajectory in aggraded lowest-reach Elwha River settings — Determines whether initial lowest-reach richness losses self-correct passively or require targeted post-pulse native planting. | (Brown et al. 2022; Atkinson et al. 2022) |
| **Probability that bare sediment surfaces shift to persistent non-native dominance** (`nonnative_colonization_risk`) | 0.32 \[0.1, 0.65\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured long-term competitive trajectory of invasive species on Elwha alluvium — Freshly exposed sediment surfaces favour both native pioneer species and non-native ruderals; persistent invasion threatens long-term canopy composition. | (Brown et al. 2022; Atkinson et al. 2022) |
| **Incremental native richness and survival gain from targeted floodplain seeding** (`revegetation_seeding_survival_gain`) | 0.24 \[0.05, 0.5\] | proportion | `:knowledge_gap` | `:epistemic` | Unmeasured operational efficacy of reach-targeted vs. uniform riparian seeding — Active seeding accelerates native canopy closure on stable floodplains but risks high washout cost when broadcast uniformly across mobile lowest-reach bars. | (Brown et al. 2022; Atkinson et al. 2022; Saltelli et al. 2010; Strong et al. 2014) |

## Multi-Package Mechanistic Analysis

We run `run_elwha_riparian_dam_removal(seed=2026)` across all five
analytical stages and inspect the live mechanistic and decision-analytic
diagnostics.

``` julia
res = run_elwha_riparian_dam_removal(seed=2026)
scen = res.stages.scenario
conn = res.stages.connectivity
caus = res.stages.causal
meta = res.stages.meta_analysis
sens = res.stages.sensitivity
dec = res.stages.decision
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / decision benchmark"],
    [
        ["Diadromous DCI (pre -> post two-dam)", res.metrics[:dci_diadromous_post], "Up from $(fmt(res.metrics[:dci_diadromous_pre]; digits=3)) pre-dam (single Elwha removed: $(fmt(conn.dci_diadromous_single_removed; digits=3)))"],
        ["Potamodromous DCI (pre -> post two-dam)", res.metrics[:dci_potamodromous_post], "Up from $(fmt(res.metrics[:dci_potamodromous_pre]; digits=3)) across 54.0 km dendritic network"],
        ["Between-dam BACI log richness ATT", res.metrics[:baci_between_dam_att], "SE = $(fmt(caus.mbaci_between_dam.se; digits=3)); OVB RV_q = $(fmt(res.metrics[:ovb_rv_q_between_dam]; digits=3)); E-value = $(fmt(res.metrics[:e_value_between_dam]; digits=2))"],
        ["Lowest-reach BACI log richness ATT", res.metrics[:baci_lowest_reach_att], "SE = $(fmt(caus.mbaci_lowest_reach.se; digits=3)) (opposite-sign sediment burial dip)"],
        ["Pooled downstream BACI log ATT", res.metrics[:baci_pooled_att], "SE = $(fmt(caus.mbaci_pooled.se; digits=3)) (masks floodplain vs. lowest-reach sign reversal)"],
        ["River-wide REML+HKSJ lnRR (95% HTS PI)", res.metrics[:meta_riverwide_lnrr], "95% HTS PI [$(fmt(res.metrics[:meta_riverwide_pi_lower]; digits=3)), $(fmt(res.metrics[:meta_riverwide_pi_upper]; digits=3))] crosses zero"],
        ["Subgroup lnRR (floodplain vs. lowest reach)", res.metrics[:meta_landform_sign_gap], "Floodplain $(fmt(res.metrics[:meta_floodplain_lnrr]; digits=3)) vs. lowest reach $(fmt(res.metrics[:meta_lowest_reach_lnrr]; digits=3))"],
        ["Sensitivity-vs-VOI priority inversion", sens.sensitivity_vs_voi.has_priority_inversion, "Inter-annual flood anomaly #1 Sobol yet ~0 EVPPI"],
        ["Recommended strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); landform BACI EVSI = $(fmt(voi[:evsi_landform_baci]; digits=2))"],
        ["Cover-KPI audit divergence class", ra.divergence_class, "Naive $(ra.naive_action) breaches guardrails; guardrailed pure: $(ra.guardrailed_pure_action)"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / decision benchmark |
|:---|---:|---:|
| Diadromous DCI (pre -\> post two-dam) | 91.741 | Up from 14.449 pre-dam (single Elwha removed: 40.311) |
| Potamodromous DCI (pre -\> post two-dam) | 94.235 | Up from 41.69 across 54.0 km dendritic network |
| Between-dam BACI log richness ATT | 0.299 | SE = 0.032; OVB RV_q = 0.879; E-value = 10.41 |
| Lowest-reach BACI log richness ATT | -0.273 | SE = 0.034 (opposite-sign sediment burial dip) |
| Pooled downstream BACI log ATT | 0.032 | SE = 0.073 (masks floodplain vs. lowest-reach sign reversal) |
| River-wide REML+HKSJ lnRR (95% HTS PI) | 0.043 | 95% HTS PI \[-0.52, 0.606\] crosses zero |
| Subgroup lnRR (floodplain vs. lowest reach) | 0.489 | Floodplain 0.275 vs. lowest reach -0.214 |
| Sensitivity-vs-VOI priority inversion | yes | Inter-annual flood anomaly \#1 Sobol yet ~0 EVPPI |
| Recommended strategy (MEU) | `adaptive_sediment_monitored_restoration` | EVPI = 2.46; landform BACI EVSI = 1.78 |
| Cover-KPI audit divergence class | `active_erosion` | Naive uniform*riverwide*seeding breaches guardrails; guardrailed pure: adaptive*sediment*monitored_restoration |

### Dendritic River Reconnection, Reach-Specific BACI, and Opposite-Sign Landform Meta-Analysis

In Stage 1 (`LandscapeConnectivity`; Saura and Pascual-Hortal (2007)),
modelling the 8-reach, 54.0 km Elwha River dendritic network shows how
removing only the lower Elwha Dam (rkm 7.9) lifts diadromous dendritic
connectivity (`DCI_D`) from 14.449 to 40.311, whereas full two-dam
removal including Glines Canyon Dam (rkm 21.6) restores `DCI_D` to
91.741 (`+` 77.292 gain) and raises potamodromous connectivity (`DCI_P`)
from 41.69 to 94.235.

In Stage 2 (`EcologicalCausalInference`; Underwood (1994); Christie et
al. (2019)), reach-stratified CR2-robust MBACI regressions referencing
the unimpounded upstream Olympic National Park plots reproduce the
divergent empirical post-removal responses (Brown et al. 2022).
Between-dam floodplains exhibit a strongly positive log-richness
treatment effect (`ATT = +` 0.299, `SE =` 0.032), confirmed robust
against unmeasured confounding by Cinelli–Hazlett sensitivity \[$RV_q =$
0.879; Cinelli and Hazlett (2020)\] and the VanderWeele–Ding E-value
\[10.41; VanderWeele and Ding (2017)\]. In stark contrast, aggraded
lowest-reach bars exhibit a negative treatment effect (`ATT =` -0.273,
`SE =` 0.034). Naively pooling all downstream plots collapses the
estimated effect to 0.032 (`SE =` 0.073), obscuring both the
middle-reach recovery and the lowest-reach burial loss.

In Stage 3 (`EcologicalMetaAnalysis`; Hedges et al. (1999); Nakagawa and
Santos (2012); IntHout et al. (2016); Pustejovsky and Tipton (2018)),
synthesizing all 10 reach-by-landform strata under random-effects
REML+HKSJ yields a near-zero river-wide grand mean (`lnRR =` 0.043, 95%
CI \[-0.129, 0.215\]) and a wide 95% HTS prediction interval spanning
both signs (\[-0.52, 0.606\]). Stratifying by geomorphic landform
resolves the apparent null into a 0.489 $\ln\text{RR}$ gap between newly
deposited floodplains (`lnRR = +` 0.275) and heavily aggraded
lowest-reach bars (`lnRR =` -0.214).

``` julia
dci_lbls = ["Pre-dam\n(DCI_D)", "Elwha out\n(DCI_D)", "Two dams\nout (DCI_D)", "Pre-dam\n(DCI_P)", "Two dams\nout (DCI_P)"]
dci_vals = [
    conn.dci_diadromous_pre,
    conn.dci_diadromous_single_removed,
    conn.dci_diadromous_post,
    conn.dci_potamodromous_pre,
    conn.dci_potamodromous_post,
]
dci_cols = ["#D55E00", "#E69F00", "#0072B2", "#CC79A7", "#009E73"]

p1 = bar(
    1:5, dci_vals;
    xticks=(1:5, dci_lbls),
    xtickfontsize=8,
    color=dci_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Dendritic Connectivity Index (0-1)",
    title="A. Elwha Two-Dam Removal Connectivity",
    ylims=(0.0, 1.16),
)
for (i, v) in enumerate(dci_vals)
    annotate!(p1, i, v + 0.04, text(fmt(v; digits=3), 8, :center))
end

es = meta.effect_sizes
k = length(es.yi)
ses = sqrt.(es.vi)
ci_lo = es.yi .- 1.96 .* ses
ci_hi = es.yi .+ 1.96 .* ses
y_st = collect(k:-1:1) .+ 2.4
st_lbls = [
    "Mid FP Upper", "Mid FP Central", "Mid FP Lower", "Mid Side Bar",
    "Mid Terrace Up", "Mid Terrace Lo",
    "Low Margin", "Low Bar Upper", "Low Bar Mid", "Low Delta Bar",
]
cl_col = Dict(
    "floodplain" => "#009E73",
    "terrace" => "#56B4E9",
    "lowest_reach_burial" => "#D55E00",
)

p2 = plot(;
    yticks=(vcat(y_st, [1.5, 0.6]), vcat(st_lbls, ["Pooled REML CI", "95% HTS PI"])),
    ytickfontsize=7,
    xlabel="Native richness lnRR (post vs. pre removal)",
    title="B. Opposite-Sign Landform Meta-Analysis",
    xlims=(-0.65, 0.72),
    ylims=(0.0, k + 3.2),
    legend=false,
)
vline!(p2, [0.0]; color="#4D4D4D", ls=:dash, lw=1.2)
hline!(p2, [2.1]; color="#999999", ls=:dot, lw=1.0)
for i in 1:k
    c = cl_col[meta.landform_clusters[i]]
    plot!(p2, [ci_lo[i], ci_hi[i]], [y_st[i], y_st[i]]; color=c, lw=1.8)
    scatter!(p2, [es.yi[i]], [y_st[i]]; color=c, ms=4.0)
end
m_rw = meta.meta_riverwide
pi_rw = meta.prediction_interval
plot!(p2, [m_rw.ci_lower, m_rw.ci_upper], [1.5, 1.5]; color="#0072B2", lw=4.2)
scatter!(p2, [m_rw.mu], [1.5]; color="#0072B2", marker=:diamond, ms=5.5)
plot!(p2, [pi_rw.lower, pi_rw.upper], [0.6, 0.6]; color="#E69F00", lw=3.2)
scatter!(p2, [pi_rw.estimate], [0.6]; color="#E69F00", marker=:square, ms=4.5)

fig1 = plot(
    p1, p2;
    layout=(1, 2),
    size=(960, 420),
    left_margin=7Plots.mm,
    right_margin=4Plots.mm,
    bottom_margin=8Plots.mm,
    top_margin=3Plots.mm,
)
png_figure(fig1)
```

```@raw html
<div id="fig-elwha-connectivity-meta">
```

<img
src="22_elwha_riparian_dam_removal_files/figure-commonmark/fig-elwha-connectivity-meta-output-1.png"
data-fig-alt="Two-panel chart. Left panel shows bars of dendritic connectivity rising sharply from pre-removal to single-dam removal and near-unity after two-dam removal for both diadromous (blue) and potamodromous (teal) connectivity. Right panel displays a forest plot across 10 Elwha River strata with four positive floodplain effects in teal, two near-zero terrace effects in sky blue, and four negative lowest-reach burial effects in vermilion, above a near-zero river-wide REML+HKSJ grand mean in blue and a wide amber 95 percent prediction interval spanning negative to positive values."
alt="Two-panel chart. Left panel shows bars of dendritic connectivity rising sharply from pre-removal to single-dam removal and near-unity after two-dam removal for both diadromous (blue) and potamodromous (teal) connectivity. Right panel displays a forest plot across 10 Elwha River strata with four positive floodplain effects in teal, two near-zero terrace effects in sky blue, and four negative lowest-reach burial effects in vermilion, above a near-zero river-wide REML+HKSJ grand mean in blue and a wide amber 95 percent prediction interval spanning negative to positive values."
width="1920" height="840" />

Figure 1: Left: Dendritic Connectivity Index (DCI) restoration across
the 54.0 km Elwha River network from two intact dams through single
Elwha Dam removal to full two-dam decommissioning
(LandscapeConnectivity). Right: Forest plot of 10 reach-by-landform
riparian richness strata (escalc(:lnRR)) showing positive floodplain
recovery (teal), modest terrace change (sky blue), and negative
lowest-reach sediment-burial dips (vermilion), contrasted with the
near-zero river-wide REML+HKSJ mean (blue diamond) and sign-crossing 95%
HTS prediction interval (amber).

```@raw html
</div>
```

### Sensitivity-vs-VOI Inversion, Adaptive Restoration VOI, and Short-Term Cover-KPI Audit

In Stage 4 (`EcologicalSensitivity`; Saltelli et al. (2010); Campolongo
et al. (2007); Strong et al. (2014)), contrasting Sobol total-order
variance against EVPPI exposes a sharp **sensitivity–VOI priority
inversion** (`has_priority_inversion =` true, Kendall $\tau =$ 0.236).
Inter-annual winter flood anomalies (`:interannual_flood_anomaly`) rank
**\#1** in variance because they shift riparian recruitment up or down
uniformly across strategies, yet carry near-zero EVPPI.
Decision-switching value concentrates instead on
`:sediment_pulse_severity`, `:revegetation_seeding_gain`, and
`:nonnative_colonization`.

In Stage 5 (`DecisionAnalysis`; Runge et al. (2011); Canessa et al.
(2015)), maximizing comprehensive long-run riparian utility across the 8
sediment $\times$ invasion $\times$ seeding states selects
**:adaptive_sediment_monitored_restoration** (`EVPI =` 2.46). Resolving
sediment-pulse duration (`EVPPI =` 2.33) and non-native invasion
pressure (`EVPPI =` 0) drives the value of landform-stratified sediment
and richness BACI monitoring (`EVSI =` 1.78), which strongly outperforms
passive river-wide aerial cover surveys (`EVSI =` 0).

In Stage 6 (`audit_resilience_side_effects`; Bishop (1978); Holling and
Meffe (1996); Rist et al. (2014)), auditing a short-term 3-year total
vegetation cover KPI (`:short_term_cover_kpi`) against `75%` Safe
Minimum Standards for lowest-reach native richness retention
(`:lowest_reach_native_richness_floor`) and native dominance
(`:native_vs_nonnative_dominance`) classifies the divergence as
**:active_erosion** (`coerced_resilience_detected =` true). Optimizing
the naive green-up KPI picks :uniform_riverwide_seeding, breaching both
resilience guardrails; enforcing the guardrails shifts the pure policy
to **:adaptive_sediment_monitored_restoration** at pure shadow cost
10.08 (mixed 7.56). Passive river-wide aerial cover monitoring is
confirmed as a strict Blackwell garbling (`is_garbling =` true,
deficiency 0.699) of landform-stratified BACI monitoring.

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[short_term_cover_kpi\] | E\[lowest_reach_native_richness_floor\] | P(lowest_reach_native_richness_floor \>= 0.68) | E\[native_vs_nonnative_dominance\] | P(native_vs_nonnative_dominance \>= 0.74) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `no_active_riparian_action` | 51.714 | 0.513 | 0.232 (breach) | 0.603 | 0.232 (breach) | 0.0 |
| `uniform_riverwide_seeding` (naive, Pareto) | 81.557 | 0.334 | 0.0 (breach) | 0.437 | 0.0 (breach) | 0.25 |
| `reach_targeted_floodplain_seeding` (Pareto) | 72.975 | 0.62 | 0.232 (breach) | 0.693 | 0.5 (breach) | 0.0 |
| `adaptive_sediment_monitored_restoration` (guardrailed-pure, Pareto) | 71.475 | 0.798 | 1.0 | 0.839 | 1.0 | 0.75 |

``` julia
svv = sens.sensitivity_vs_voi
idx_p = Dict(n => i for (i, n) in enumerate(sens.parameter_names))
row_p = Dict(r.parameter => r for r in svv.rows)
p_ord = [
    :interannual_flood_anomaly,
    :sediment_pulse_severity,
    :revegetation_seeding_gain,
    :nonnative_colonization,
]
p_lbl = ["Flood\nanomaly", "Sediment\npulse", "Seeding\ngain", "Non-native\ninvasion"]
st_v = [100.0 * sens.sobol.total_order[idx_p[p]] for p in p_ord]
ev_v = [row_p[p].evppi_pct_of_evpi for p in p_ord]
xp = collect(1:4)

p1 = bar(
    xp .- 0.18, st_v;
    bar_width=0.34,
    color="#0072B2",
    label="Sobol S_T variance (%)",
    xticks=(xp, p_lbl),
    xtickfontsize=8,
    ylabel="Share (%)",
    title="A. Sensitivity vs. VOI Priority Inversion",
    ylims=(0.0, max(maximum(st_v), maximum(ev_v)) * 1.25),
    legend=:topright,
)
bar!(
    p1, xp .+ 0.18, ev_v;
    bar_width=0.34,
    color="#009E73",
    label="EVPPI share of EVPI (%)",
)

voi_lbls = ["EVPI", "EVPPI\nsediment", "EVPPI\ninvasion", "EVPPI\nseeding", "EVSI\naerial", "EVSI\nlandform BACI"]
voi_vals = [
    voi[:evpi],
    voi[:evppi_sediment_pulse],
    voi[:evppi_nonnative_invasion],
    voi[:evppi_seeding_efficacy],
    voi[:evsi_aerial_cover],
    voi[:evsi_landform_baci],
]
voi_cols = ["#333333", "#0072B2", "#CC79A7", "#56B4E9", "#D55E00", "#009E73"]

p2 = bar(
    1:6, voi_vals;
    xticks=(1:6, voi_lbls),
    xtickfontsize=7,
    color=voi_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Value of information (payoff units)",
    title="B. Riparian Monitoring VOI Decomposition",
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
<div id="fig-elwha-sensitivity-voi">
```

<img
src="22_elwha_riparian_dam_removal_files/figure-commonmark/fig-elwha-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue with EVPPI share of EVPI in teal across interannual flood anomaly, sediment pulse severity, seeding survival gain, and non-native colonization, showing flood variance dominates Sobol sensitivity yet has near-zero EVPPI while sediment pulse severity dominates VOI. Right panel displays EVPI, EVPPI bars for sediment pulse, non-native invasion, and seeding efficacy, and EVSI bars showing landform-stratified BACI far exceeding passive aerial cover surveys."
alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue with EVPPI share of EVPI in teal across interannual flood anomaly, sediment pulse severity, seeding survival gain, and non-native colonization, showing flood variance dominates Sobol sensitivity yet has near-zero EVPPI while sediment pulse severity dominates VOI. Right panel displays EVPI, EVPPI bars for sediment pulse, non-native invasion, and seeding efficacy, and EVSI bars showing landform-stratified BACI far exceeding passive aerial cover surveys."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across Elwha
riparian restoration uncertainties
(EcologicalSensitivity.compare_sensitivity_vs_voi), contrasting Sobol
total-order variance share (blue) against EVPPI share of EVPI (teal).
Right: Finite-state decision VOI decomposition across EVPI, EVPPI by
uncertainty axis, and EVSI contrasting passive river-wide aerial cover
surveys against landform-stratified BACI monitoring.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured knowledge gaps govern multi-decadal geomorphic
relaxation, lowest-reach reversal, non-native dynamics, and landform
monitoring design along the Elwha River.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_sediment_pulse_persistence` | `sediment_pulse_persistence_yr` | `:parametric` | `:epistemic` | `:high` | 2.2 | Multi-decadal duration of sediment-pulse transport, bar reworking, and channel incision after two-dam removal remains uncertain beyond the 6-year USGS survey window. | If sediment instability persists beyond 8–10 years, uniform river-wide seeding suffers severe washout losses relative to adaptive sediment-monitored restoration. | Parameterised as a binary/continuous regime axis inside DecisionAnalysis EVPI/EVPPI and EcologicalSensitivity Sobol/VOI decomposition. | Repeated LiDAR bathymetry and monumented cross-section elevation monitoring paired with permanent riparian richness plots through years 7–20 post-removal. |
| `gap_lowest_reach_reversal` | `lowest_reach_burial_reversal_rate` | `:parametric` | `:epistemic` | `:high` | 1.8 | Whether negative native-richness responses in heavily aggraded lowest-reach settings reverse spontaneously or persist as a degraded bar state is unmeasured. | Persistent lowest-reach deficits require reach-specific follow-up planting once bedload flux declines, rather than assuming between-dam gains generalise downstream. | Explicitly separated from between-dam floodplains in EcologicalCausalInference BACI and EcologicalMetaAnalysis subgroup REML models. | Landform-stratified BACI resurveys contrasting stable middle-reach floodplains against aggraded lowest-reach bars with sediment-depth covariates. |
| `gap_nonnative_colonization` | `nonnative_colonization_risk` | `:parametric` | `:epistemic` | `:high` | 1.6 | Long-term persistence versus shade-out of non-native plant species colonising newly deposited Elwha River alluvium remains unquantified. | High non-native persistence breaches native-dominance resilience guardrails under passive or poorly timed restoration, favouring monitored adaptive control. | Tracked as a state axis in DecisionAnalysis and as the :native_vs_nonnative_dominance guardrail in audit_resilience_side_effects. | Paired native/non-native cover and recruitment monitoring along elevation and sediment-texture transects with selective weeding trials. |
| `gap_seeding_survival_gain` | `revegetation_seeding_survival_gain` | `:parametric` | `:epistemic` | `:medium` | 1.5 | Net survival and diversity gain of active native seeding over natural hydrochory across contrasting geomorphic surfaces is not experimentally resolved. | Determines whether active planting cost is justified on stabilised floodplains or outperformed by passive dispersal plus targeted invasive control. | Evaluated across EcologicalSensitivity PRCC/Sobol and DecisionAnalysis EVPPI/EVSI contrasting uniform vs. reach-targeted and adaptive seeding. | Replicated split-plot native seeding versus natural-hydrochory exclosures stratified across floodplain, terrace, and lowest-reach bar landforms. |
| `gap_landform_aggregation_masking` | `structural` | `:structural` | `:epistemic` | `:high` | 2.0 | Pooling riparian vegetation plots into a single river-wide average obscures opposite-sign responses driven by sediment-pulse mediation across floodplains versus lowest-reach settings. | Managers relying on a single pooled river-wide recovery metric or coarse aerial cover proxy misallocate seeding effort and overlook lowest-reach richness erosion. | Demonstrated via EcologicalMetaAnalysis REML+HKSJ prediction intervals and multilevel CR2 variance alongside Blackwell-deficiency auditing of aerial cover vs. landform BACI. | Hierarchical landform-by-reach monitoring designs reporting reach-specific BACI contrasts and sediment-depth interaction terms rather than river-wide aggregates. |

## Reproducibility Boundary

To preserve transparent evidence provenance, Case Study 22 explicitly
separates published Elwha River empirical endpoints from new mechanistic
and decision-analytic extensions:

- **Published Empirical Endpoints (Brown et al. 2022):** The dam
  locations (Elwha Dam at rkm 7.9, Glines Canyon Dam at rkm 21.6),
  12-year USGS monitoring span (2005–2017), 41% pre-removal native
  riparian richness deficit below the dams relative to upstream
  reference reaches, ~31% between-dam native richness recovery six years
  post-removal, and opposite-sign sediment-pulse mediation (increasing
  native richness on newly deposited floodplains while reducing richness
  in heavily aggraded lowest-reach settings) are anchored directly to
  the published empirical record.
- **New Mechanistic & Decision-Analytic Extensions:** The 8-reach
  dendritic `RiverNetwork` DCI progression (`LandscapeConnectivity`),
  synthetic reach-stratified CR2 MBACI and OVB confounding simulations
  (`EcologicalCausalInference`), 10-stratum REML+HKSJ and multilevel
  landform meta-analysis (`EcologicalMetaAnalysis`), Sobol-vs-EVPPI
  priority-inversion evaluation (`EcologicalSensitivity`), and 4-action
  $\times$ 8-state expected-utility / chance-constrained
  `audit_resilience_side_effects` model (`DecisionAnalysis`) are
  stylized quantitative extensions constructed atop those empirical
  contrasts to evaluate adaptive seeding and monitoring trade-offs.
  Parameters tagged `:knowledge_gap` (`:sediment_pulse_persistence_yr`,
  `:lowest_reach_burial_reversal_rate`, `:nonnative_colonization_risk`,
  `:revegetation_seeding_survival_gain`) represent unmeasured
  multi-decadal quantities whose decision relevance is priced explicitly
  through EVPPI and EVSI rather than treated as settled field facts.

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
<div id="ref-Bishop1978" class="csl-entry">
```

Bishop, Richard C. 1978. “Endangered Species and Uncertainty: The
Economics of a Safe Minimum Standard.” *American Journal of Agricultural
Economics* 60 (1): 10–18. <https://doi.org/10.2307/1240156>.

```@raw html
</div>
```

```@raw html
<div id="ref-Brown2022" class="csl-entry">
```

Brown, Rebecca L., Cody C. Thomas, Erin S. Cubley, Aaron J. Clausen, and
Patrick B. Shafroth. 2022. “Does Large Dam Removal Restore Downstream
Riparian Vegetation Diversity? Testing Predictions on the Elwha River,
Washington, USA.” *Ecological Applications* 32 (6): e2591.
<https://doi.org/10.1002/eap.2591>.

```@raw html
</div>
```

```@raw html
<div id="ref-Campolongo2007" class="csl-entry">
```

Campolongo, Francesca, Jessica Cariboni, and Andrea Saltelli. 2007. “An
Effective Screening Design for Sensitivity Analysis of Large Models.”
*Environmental Modelling & Software* 22 (10): 1509–18.
<https://doi.org/10.1016/j.envsoft.2006.10.004>.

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
<div id="ref-CinelliHazlett2020" class="csl-entry">
```

Cinelli, Carlos, and Chad Hazlett. 2020. “Making Sense of Sensitivity:
Extending Omitted Variable Bias.” *Journal of the Royal Statistical
Society: Series B (Statistical Methodology)* 82 (1): 39–67.
<https://doi.org/10.1111/rssb.12348>.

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
<div id="ref-HollingMeffe1996" class="csl-entry">
```

Holling, C. S., and Gary K. Meffe. 1996. “Command and Control and the
Pathology of Natural Resource Management.” *Conservation Biology* 10
(2): 328–37. <https://doi.org/10.1046/j.1523-1739.1996.10020328.x>.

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
<div id="ref-NakagawaSantos2012" class="csl-entry">
```

Nakagawa, Shinichi, and Eduardo S. A. Santos. 2012. “Methodological
Issues and Advances in Biological Meta-Analysis.” *Evolutionary Ecology*
26 (5): 1253–74. <https://doi.org/10.1007/s10682-012-9555-5>.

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
<div id="ref-SauraPascualHortal2007" class="csl-entry">
```

Saura, Santiago, and Lucía Pascual-Hortal. 2007. “A New Habitat
Availability Index to Integrate Connectivity in Landscape Conservation
Planning: Comparison with Existing Indices and Application to a Case
Study.” *Landscape and Urban Planning* 83 (2–3): 91–103.
<https://doi.org/10.1016/j.landurbplan.2007.03.005>.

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
<div id="ref-Underwood1994" class="csl-entry">
```

Underwood, A. J. 1994. “On Beyond BACI: Sampling Designs That Might
Reliably Detect Environmental Disturbances.” *Ecological Applications* 4
(1): 3–15. <https://doi.org/10.2307/1942110>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanderWeeleDing2017" class="csl-entry">
```

VanderWeele, Tyler J., and Peng Ding. 2017. “Sensitivity Analysis in
Observational Research: Introducing the E-Value.” *Annals of Internal
Medicine* 167 (4): 268–74. <https://doi.org/10.7326/M16-2607>.

```@raw html
</div>
```

```@raw html
</div>
```
