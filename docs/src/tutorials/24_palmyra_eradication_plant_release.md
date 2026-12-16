# Palmyra Atoll Invasive Rat Eradication and Non-Native Cocos Release: Empirical Ecological Side-Effects and Resilience Guardrail Auditing
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Native versus Non-Native Seedling Release and Empirical
    Active-Erosion
    Audit](#native-versus-non-native-seedling-release-and-empirical-active-erosion-audit)
  - [Sensitivity-vs-VOI Priority Inversion and Canopy-Competition
    Research
    Value](#sensitivity-vs-voi-priority-inversion-and-canopy-competition-research-value)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

In June 2011, conservation managers completed an island-wide aerial
eradication of invasive black rats (*Rattus rattus*) across the ~250 ha
of emergent islets on Palmyra Atoll National Wildlife Refuge in the
Central Pacific (Wolf et al. 2018). Five years post-eradication,
permanent vegetation transect resurveys documented a dramatic native
forest recruitment rebound: **5 of 6 focal native tree species
(83.3%)**, led by *Pisonia grandis*, exhibited large increases in
seedling density (`~5.2x` aggregate gain). Yet release from rat seed and
seedling predation simultaneously triggered a **13-fold surge in
non-native coconut palm (*Cocos nucifera*) seedling recruitment** (Wolf
et al. 2018).

The Palmyra Atoll outcome is a flagship empirical demonstration of an
**ecological side-effect inside a single, successful conservation
intervention** (Atkinson et al. 2022; Holling and Meffe 1996; Rist et
al. 2014). Because dense *Cocos nucifera* monocultures shade out native
saplings and exclude colonial seabirds whose guano sustains
nutrient-rich *Pisonia grandis* forest soils, evaluating eradication
strictly on a 5-year native-seedling recruitment KPI creates an **active
resilience erosion** trap: `:rat_eradication_only` maximizes immediate
native seedling counts per dollar while actively degrading non-native
canopy containment below even the `:no_eradication` baseline (where rats
suppressed *Cocos* recruitment alongside native trees). Furthermore,
because Palmyra was a whole-atoll eradication lacking an unmanipulated
twin atoll, attributing seedling surges cleanly requires auditing
robustness to Pacific ENSO rainfall shifts and released land-crab
granivory (Christie et al. 2019; Underwood 1994; Cinelli and Hazlett
2020; VanderWeele and Ding 2017).

Case Study 24 (`:palmyra_eradication_plant_release`, category
`:published`) integrates `EcologicalCausalInference`,
`EcologicalSensitivity`, `DecisionAnalysis`, and
`audit_resilience_side_effects` to quantify both the empirical *Cocos*
release side-effect and the exact decision value of pairing rat
eradication with coconut control and canopy-competition trials.

## Evidence Base and Parameter Provenance

We load the vignette helpers and inspect Case Study 24’s audited
evidence ledger and explicit knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = palmyra_eradication_plant_release_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Palmyra Atoll parameters", get(prov.grade_counts, :empirical, 0)],
        ["Meta-analytic governance parameters", get(prov.grade_counts, :meta_analysis, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                 | Count |
|:------------------------------------|------:|
| Total audited parameters            |    13 |
| Empirical Palmyra Atoll parameters  |     7 |
| Meta-analytic governance parameters |     2 |
| Explicit :knowledge_gap parameters  |     4 |
| Structured KnowledgeGap records     |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Year of aerial invasive black rat (Rattus rattus) eradication on Palmyra Atoll** (`eradication_year`) | 2011.0 \[2011.0, 2011.0\] | year | `:empirical` | `:aleatory` | Palmyra Atoll National Wildlife Refuge, Central Pacific (June 2011) — Whole-atoll aerial brodifacoum baiting eradicated invasive black rats across all islets in 2011. | (Wolf et al. 2018) |
| **Post-eradication monitoring lag for seedling recruitment resurveys** (`post_eradication_survey_lag_yr`) | 5.0 \[4.0, 6.0\] | yr | `:empirical` | `:aleatory` | Palmyra Atoll permanent vegetation transects (2011–2016) — Permanent vegetation transects were resurveyed five years post-eradication to quantify woody seedling recruitment responses. | (Wolf et al. 2018) |
| **Fraction of monitored native tree species showing strong seedling recruitment gains** (`native_species_gaining_fraction`) | 0.833 \[0.667, 1.0\] | proportion | `:empirical` | `:mixed` | Palmyra Atoll native forest assemblage (6 focal native tree species) — Five of six native tree species (83.3%), including Pisonia grandis, increased markedly in seedling recruitment after rat eradication. | (Wolf et al. 2018) |
| **Aggregate native tree seedling recruitment increase five years post-eradication** (`native_seedling_gain_fold`) | 5.2 \[2.5, 11.0\] | fold | `:empirical` | `:mixed` | Palmyra Atoll permanent forest transects (2004–2016) — Multi-species native seedling densities rose sharply across released tree taxa, led by dramatic Pisonia grandis recruitment. | (Wolf et al. 2018) |
| **Non-native Cocos nucifera seedling recruitment surge five years post-eradication** (`coconut_seedling_surge_fold`) | 13.0 \[8.0, 19.0\] | fold | `:empirical` | `:mixed` | Palmyra Atoll Cocos nucifera seedling transects (2011 vs. 2016) — Release from rat seed/seedling predation triggered a 13-fold surge in non-native coconut palm seedling recruitment—an observed ecological side-effect. | (Wolf et al. 2018) |
| **Total terrestrial islet land area managed on Palmyra Atoll** (`atoll_terrestrial_area_ha`) | 250.0 \[230.0, 275.0\] | ha | `:empirical` | `:aleatory` | Palmyra Atoll National Wildlife Refuge (~25 emergent islets) — Sets operational scale for follow-up coconut palm removal and native canopy restoration across islets. | (Wolf et al. 2018) |
| **Realised probability of complete island-wide Rattus rattus eradication** (`rat_eradication_success_prob`) | 0.98 \[0.9, 1.0\] | dimensionless | `:empirical` | `:aleatory` | Palmyra Atoll post-eradication biosecurity confirmation (2011–2016) — Eradication eliminated rats completely across the atoll, shifting management risk from eradication failure to secondary non-native plant release. | (Wolf et al. 2018) |
| **Cross-system heterogeneity SD of restoration community responses** (`restoration_side_effect_heterogeneity`) | 0.3 \[0.15, 0.5\] | lnRR | `:meta_analysis` | `:mixed` | Global terrestrial restoration meta-analysis and study-design literature — Ecosystem interventions frequently generate uneven community recovery and unintended secondary responses when baseline species assemblages include non-native competitors. | (Atkinson et al. 2022; Christie et al. 2019; Underwood 1994) |
| **Safe Minimum Standard confidence floor (1 - alpha) for non-native canopy containment** (`sms_native_canopy_confidence`) | 0.75 \[0.6, 0.9\] | dimensionless | `:meta_analysis` | `:epistemic` | Precautionary conservation governance and coerced-resilience audit framework — Requires rat eradication policies to protect native Pisonia forest canopy and seabird nesting habitat against Cocos nucifera monoculture takeover. | (Bishop 1978; Holling and Meffe 1996; Rist et al. 2014; Runge et al. 2011; Canessa et al. 2015) |
| **Long-term survival of released Cocos nucifera seedlings into canopy adults** (`coconut_seedling_to_canopy_survival`) | 0.28 \[0.08, 0.55\] | proportion | `:knowledge_gap` | `:epistemic` | Unmeasured 15–30 year transition from 13-fold seedling surge to adult palm canopy — Governs whether the observed 5-year coconut seedling surge self-thins harmlessly or converts native Pisonia forest into coconut monoculture. | (Wolf et al. 2018) |
| **Long-term survival of released Pisonia grandis seedlings into canopy trees** (`pisonia_seedling_to_canopy_survival`) | 0.22 \[0.06, 0.45\] | proportion | `:knowledge_gap` | `:epistemic` | Unmeasured post-eradication sapling-to-canopy recruitment of native Pisonia grandis — Seedling abundance counts at year 5 do not guarantee adult canopy recruitment if shaded by faster-establishing coconut palms. | (Wolf et al. 2018; Atkinson et al. 2022) |
| **Competitive suppression of native canopy recruitment by dense Cocos nucifera stands** (`coconut_competition_suppression`) | 0.48 \[0.15, 0.8\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured long-term shading and seabird-guano feedback under Cocos expansion — Dense coconut monocultures exclude colonial seabirds and shade native seedlings, creating an ecological side-effect that drives the value of paired coconut control. | (Wolf et al. 2018; Atkinson et al. 2022; Saltelli et al. 2010; Strong et al. 2014) |
| **Confounding magnitude of ENSO rainfall anomalies and land-crab granivory on pre/post counts** (`rainfall_landcrab_confounding_bias`) | 0.3 \[0.08, 0.6\] | lnRR | `:knowledge_gap` | `:epistemic` | Uncontrolled inter-annual Pacific precipitation and crab-release dynamics (2004–2016) — Because Palmyra is a whole-atoll eradication without an unmanipulated twin atoll, ENSO rainfall shifts and released land crabs could partially confound raw pre/post count ratios. | (Wolf et al. 2018; Christie et al. 2019; Cinelli and Hazlett 2020; VanderWeele and Ding 2017) |

## Multi-Package Mechanistic Analysis

We execute `run_palmyra_eradication_plant_release(seed=2026)` across all
four analytical stages and summarize the live empirical, sensitivity,
decision, and resilience-audit diagnostics.

``` julia
res = run_palmyra_eradication_plant_release(seed=2026)
scen = res.stages.scenario
caus = res.stages.causal
sens = res.stages.sensitivity
dec = res.stages.decision
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / decision benchmark"],
    [
        ["Native tree seedling surge (5-yr fold)", res.metrics[:estimated_native_fold], "Log ATT = $(fmt(res.metrics[:baci_native_log_att]; digits=3)) (SE = $(fmt(caus.mbaci_native.se; digits=3)); Wolf2018 5/6 native spp.)"],
        ["Non-native Cocos seedling surge (5-yr fold)", res.metrics[:estimated_cocos_fold], "Log ATT = $(fmt(res.metrics[:baci_cocos_log_att]; digits=3)) (SE = $(fmt(caus.mbaci_cocos.se; digits=3)); 13x Wolf2018 target)"],
        ["Confounding robustness (Cocos RV_q / E-value)", res.metrics[:ovb_rv_q_cocos], "Cocos E-value = $(fmt(res.metrics[:e_value_cocos]; digits=2)); Native RV_q = $(fmt(res.metrics[:ovb_rv_q_native]; digits=3)), E-value = $(fmt(res.metrics[:e_value_native]; digits=2))"],
        ["Sensitivity-vs-VOI priority inversion", sens.sensitivity_vs_voi.has_priority_inversion, "ENSO rainfall variability #1 Sobol yet ~0 EVPPI"],
        ["Recommended strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); paired canopy trial EVSI = $(fmt(voi[:evsi_paired_canopy_trial]; digits=2))"],
        ["5-yr native-KPI audit divergence class", ra.divergence_class, "Active erosion detected = $(ra.baseline_erosion_detected); naive action: $(ra.naive_action)"],
        ["Naive Cocos containment side-effect", res.metrics[:audit_naive_cocos_side_effect], "Degrades Cocos containment below :no_eradication baseline"],
        ["Guardrailed pure strategy & shadow cost", ra.guardrailed_pure_action, "Pure shadow cost = $(fmt(ra.shadow_cost_pure; digits=2)); mixed = $(fmt(ra.shadow_cost_mixed; digits=2))"],
        ["Native-only transect Blackwell deficiency", res.metrics[:audit_native_proxy_deficiency], "Strict garbling = $(ra.proxy_channels[1].is_garbling_of_reference) vs. paired canopy trial"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / decision benchmark |
|:---|---:|---:|
| Native tree seedling surge (5-yr fold) | 5.24 | Log ATT = 1.656 (SE = 0.071; Wolf2018 5/6 native spp.) |
| Non-native Cocos seedling surge (5-yr fold) | 12.908 | Log ATT = 2.558 (SE = 0.068; 13x Wolf2018 target) |
| Confounding robustness (Cocos RV_q / E-value) | 0.989 | Cocos E-value = 352.2; Native RV_q = 0.972, E-value = 56.46 |
| Sensitivity-vs-VOI priority inversion | yes | ENSO rainfall variability \#1 Sobol yet ~0 EVPPI |
| Recommended strategy (MEU) | `adaptive_eradication_with_canopy_monitoring` | EVPI = 2.11; paired canopy trial EVSI = 0.47 |
| 5-yr native-KPI audit divergence class | `active_erosion` | Active erosion detected = true; naive action: rat*eradication*only |
| Naive Cocos containment side-effect | -0.152 | Degrades Cocos containment below :no_eradication baseline |
| Guardrailed pure strategy & shadow cost | `adaptive_eradication_with_canopy_monitoring` | Pure shadow cost = 8.77; mixed = 5.53 |
| Native-only transect Blackwell deficiency | 0.717 | Strict garbling = true vs. paired canopy trial |

### Native versus Non-Native Seedling Release and Empirical Active-Erosion Audit

In Stage 1 (`EcologicalCausalInference`; Underwood (1994); Christie et
al. (2019); Cinelli and Hazlett (2020); VanderWeele and Ding (2017)),
multi-islet CR2-robust MBACI transect panels referencing shared Pacific
ENSO precipitation trends recover both empirical recruitment signatures
of Wolf et al. (2018): a 5.24$\times$ increase in native tree seedlings
(`log ATT = +` 1.656, `SE =` 0.071, OVB $RV_q =$ 0.972, E-value 56.46)
paired with an even larger 12.91$\times$ surge in non-native *Cocos
nucifera* seedlings (`log ATT = +` 2.558, `SE =` 0.068, OVB $RV_q =$
0.989, E-value 352.2). Both signals are far too strong to be explained
away by plausible ENSO rainfall or land-crab confounding alone.

In Stages 3–4 (`DecisionAnalysis` and `audit_resilience_side_effects`;
Bishop (1978); Holling and Meffe (1996); Rist et al. (2014)), evaluating
all four atoll policies across 8 states crossing *Cocos* canopy
takeover, *Pisonia* canopy recruitment, and crab/drought stress selects
**:adaptive_eradication_with_canopy_monitoring** under comprehensive
expected utility. Crucially, auditing a narrow 5-year native-seedling
recruitment KPI (`:native_5yr_seedling_kpi`) against `75%` Safe Minimum
Standards for non-native *Cocos* containment
(`:coconut_release_containment`) and 25-year *Pisonia* canopy
persistence (`:native_pisonia_canopy_persistence`) diagnoses
**:active_erosion** (`baseline_erosion_detected =` true). Maximizing
native seedling recruitment alone chooses :rat_eradication_only, which
actively degrades *Cocos* containment by -0.152 relative to
`:no_eradication`. Enforcing the resilience guardrails resolves the
breach by shifting the pure policy to
**:adaptive_eradication_with_canopy_monitoring** at pure shadow cost
8.77 (mixed 5.53).

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[native_5yr_seedling_kpi\] | E\[coconut_release_containment\] | P(coconut_release_containment \>= 0.72) | E\[native_pisonia_canopy_persistence\] | P(native_pisonia_canopy_persistence \>= 0.72) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `no_eradication` | 23.8 | 0.604 | 0.0 (breach) | 0.372 | 0.0 (breach) | 0.0 |
| `rat_eradication_only` (naive, Pareto) | 92.108 | 0.452 | 0.4 (breach) | 0.579 | 0.323 (breach) | 0.369 |
| `rat_eradication_plus_coconut_removal` (Pareto) | 80.808 | 0.882 | 1.0 | 0.851 | 1.0 | 0.0 |
| `adaptive_eradication_with_canopy_monitoring` (guardrailed-pure, Pareto) | 83.34 | 0.846 | 1.0 | 0.875 | 1.0 | 0.631 |

``` julia
f_nat = caus.estimated_native_fold
f_nat_lo = exp(caus.mbaci_native.estimate - 1.96 * caus.mbaci_native.se)
f_nat_hi = exp(caus.mbaci_native.estimate + 1.96 * caus.mbaci_native.se)
f_coc = caus.estimated_cocos_fold
f_coc_lo = exp(caus.mbaci_cocos.estimate - 1.96 * caus.mbaci_cocos.se)
f_coc_hi = exp(caus.mbaci_cocos.estimate + 1.96 * caus.mbaci_cocos.se)

p1 = bar(
    [1, 2], [f_nat, f_coc];
    yerror=([f_nat - f_nat_lo, f_coc - f_coc_lo], [f_nat_hi - f_nat, f_coc_hi - f_coc]),
    xticks=([1, 2], ["Native trees\n(5/6 spp.)", "Non-native\nCocos nucifera"]),
    xtickfontsize=9,
    color=["#009E73", "#D55E00"],
    bar_width=0.52,
    legend=false,
    ylabel="5-yr post-eradication seedling surge (fold)",
    title="A. Native Gain vs. 13x Cocos Release",
    ylims=(0.0, max(f_coc_hi * 1.18, 18.0)),
)
hline!(p1, [1.0]; color="#4D4D4D", ls=:dash, lw=1.2)
annotate!(p1, 1, f_nat_hi + 0.9, text("$(fmt(f_nat; digits=1))x", 8, :center, "#009E73"))
annotate!(p1, 2, f_coc_hi + 0.9, text("$(fmt(f_coc; digits=1))x", 8, :center, "#D55E00"))

act_lbls = ["No\neradication", "Rat erad.\nonly (naive)", "Rat erad. +\nCocos removal", "Adaptive +\ncanopy mon."]
meu_s = collect(Float64, dec.meu.scores)
act_cols = ["#4D4D4D", "#D55E00", "#0072B2", "#009E73"]

p2 = bar(
    1:4, meu_s;
    xticks=(1:4, act_lbls),
    xtickfontsize=8,
    color=act_cols,
    bar_width=0.56,
    legend=false,
    ylabel="Expected long-term utility (MEU)",
    title="B. Strategy Utility & Active-Erosion Trap",
    ylims=(0.0, maximum(meu_s) * 1.24),
)
for (i, v) in enumerate(meu_s)
    annotate!(p2, i, v + 0.04 * maximum(meu_s), text(fmt(v; digits=1), 8, :center))
end

fig1 = plot(
    p1, p2;
    layout=(1, 2),
    size=(960, 405),
    left_margin=6Plots.mm,
    right_margin=4Plots.mm,
    bottom_margin=8Plots.mm,
    top_margin=3Plots.mm,
)
png_figure(fig1)
```

```@raw html
<div id="fig-palmyra-release-audit">
```

<img
src="24_palmyra_eradication_plant_release_files/figure-commonmark/fig-palmyra-release-audit-output-1.png"
data-fig-alt="Two-panel chart. Left panel displays point estimates with 95 percent error bars on a fold-change axis showing native tree seedlings rising roughly five-fold in teal while non-native Cocos nucifera surges roughly thirteen-fold in vermilion above the dashed baseline at 1x. Right panel displays expected long-term utility bars for four Palmyra strategies: no eradication lowest in dark gray, rat eradication only intermediate in vermilion with an active erosion label, paired coconut removal higher in blue, and adaptive eradication with canopy monitoring highest in teal."
alt="Two-panel chart. Left panel displays point estimates with 95 percent error bars on a fold-change axis showing native tree seedlings rising roughly five-fold in teal while non-native Cocos nucifera surges roughly thirteen-fold in vermilion above the dashed baseline at 1x. Right panel displays expected long-term utility bars for four Palmyra strategies: no eradication lowest in dark gray, rat eradication only intermediate in vermilion with an active erosion label, paired coconut removal higher in blue, and adaptive eradication with canopy monitoring highest in teal."
width="1920" height="810" />

Figure 1: Left: Five-year post-eradication seedling recruitment
fold-change (95% CR2 MBACI CI) contrasting the ~5.2x native tree surge
(teal; 5 of 6 native species including Pisonia grandis) against the
empirical 13-fold non-native Cocos nucifera release (vermilion; Wolf et
al. 2018). Right: Expected comprehensive long-term ecological utility
across the four Palmyra Atoll management strategies, highlighting how
rat-eradication-only (naive 5-yr KPI winner causing active Cocos
erosion) is outperformed by adaptive canopy-monitored and paired
coconut-removal strategies.

```@raw html
</div>
```

### Sensitivity-vs-VOI Priority Inversion and Canopy-Competition Research Value

In Stage 2 (`EcologicalSensitivity`; Saltelli et al. (2010); Campolongo
et al. (2007); Strong et al. (2014)), contrasting Sobol total-order
variance against EVPPI exposes a strong **sensitivity–VOI priority
inversion** (`has_priority_inversion =` true, Kendall $\tau =$ 0.0).
Pacific ENSO rainfall variability (`:enso_rainfall_variability`)
dominates total variance (`S_1 =` 0.778) because precipitation drives
seedling pulses uniformly across strategies, yet contributes virtually
zero EVPPI. Decision-switching value concentrates instead on
`:coconut_competition_suppression` and `:coconut_canopy_survival`, which
determine whether the 13-fold seedling surge converts native *Pisonia*
forest into a persistent coconut monoculture.

Accordingly, in `DecisionAnalysis` (Runge et al. (2011); Canessa et al.
(2015)), resolving *Cocos* takeover risk accounts for nearly all of the
finite-state EVPI (`EVPPI =` 2.11 out of `EVPI =` 2.11). Crucially,
monitoring 5-year native-only seedling transects is a strict Blackwell
garbling (`is_garbling =` true, deficiency 0.717) of a paired
*Cocos*-competition and *Pisonia* canopy-recruitment trial, recovering
far less decision value (`EVSI =` 0 vs. 0.47).

``` julia
svv = sens.sensitivity_vs_voi
idx_p = Dict(n => i for (i, n) in enumerate(sens.parameter_names))
row_p = Dict(r.parameter => r for r in svv.rows)
p_ord = [
    :enso_rainfall_variability,
    :coconut_competition_suppression,
    :coconut_canopy_survival,
    :pisonia_canopy_survival,
]
p_lbl = ["ENSO\nrainfall", "Cocos\ncompetition", "Cocos\ncanopy surv.", "Pisonia\ncanopy surv."]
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

voi_lbls = ["EVPI", "EVPPI\nCocos", "EVPPI\nPisonia", "EVPPI\ncrab/rain", "EVSI\nnative-only", "EVSI\ncanopy trial"]
voi_vals = [
    voi[:evpi],
    voi[:evppi_cocos_takeover],
    voi[:evppi_pisonia_canopy],
    voi[:evppi_crab_rainfall],
    voi[:evsi_native_transect_only],
    voi[:evsi_paired_canopy_trial],
]
voi_cols = ["#333333", "#0072B2", "#56B4E9", "#CC79A7", "#D55E00", "#009E73"]

p2 = bar(
    1:6, voi_vals;
    xticks=(1:6, voi_lbls),
    xtickfontsize=7,
    color=voi_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Value of information (payoff units)",
    title="B. Canopy-Competition VOI Decomposition",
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
<div id="fig-palmyra-sensitivity-voi">
```

<img
src="24_palmyra_eradication_plant_release_files/figure-commonmark/fig-palmyra-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue with EVPPI share of EVPI in teal across ENSO rainfall variability, Cocos competition suppression, Cocos canopy survival, and Pisonia canopy survival, showing ENSO rainfall dominates variance with near-zero EVPPI while Cocos competition and canopy survival dominate VOI. Right panel displays EVPI, EVPPI bars dominated by Cocos takeover, and EVSI bars showing paired canopy trials vastly outperform native-only seedling transects."
alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue with EVPPI share of EVPI in teal across ENSO rainfall variability, Cocos competition suppression, Cocos canopy survival, and Pisonia canopy survival, showing ENSO rainfall dominates variance with near-zero EVPPI while Cocos competition and canopy survival dominate VOI. Right panel displays EVPI, EVPPI bars dominated by Cocos takeover, and EVSI bars showing paired canopy trials vastly outperform native-only seedling transects."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across Palmyra
Atoll uncertainties (EcologicalSensitivity.compare_sensitivity_vs_voi),
contrasting Sobol total-order variance share (blue) against EVPPI share
of EVPI (teal). Right: Finite-state VOI decomposition comparing EVPI,
EVPPI across Cocos takeover, Pisonia canopy recruitment, and
crab/rainfall regimes, and EVSI for native-only seedling transects
versus paired Cocos-canopy competition trials.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured knowledge gaps govern long-term seedling-to-canopy
recruitment, competitive *Cocos* suppression, rainfall and land-crab
confounding, and observational proxy sufficiency on Palmyra Atoll.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_coconut_canopy_transition` | `coconut_seedling_to_canopy_survival` | `:parametric` | `:epistemic` | `:high` | 1.9 | Whether the observed 13-fold Cocos nucifera seedling surge five years after rat eradication recruits into a persistent monoculture canopy over 15–30 years is unmeasured. | High seedling-to-canopy survival makes rat-eradication-only actively harmful to native canopy integrity, mandating paired coconut removal. | Represented as a primary state axis in DecisionAnalysis EVPI/EVPPI and EcologicalSensitivity Sobol/VOI decomposition. | Tagged Cocos nucifera seedling-to-sapling survival cohorts across open and closed-canopy islets over 10–15 years. |
| `gap_pisonia_canopy_survival` | `pisonia_seedling_to_canopy_survival` | `:parametric` | `:epistemic` | `:high` | 1.7 | Transition rates of newly recruited native Pisonia grandis seedlings into mature canopy trees under competing palms and land-crab herbivory are unknown. | Low native canopy transition discounts the long-term payoff of eradication unless native saplings are actively released from coconut shading. | Parameterised inside DecisionAnalysis state space and EcologicalSensitivity PRCC/Sobol analysis. | Longitudinal height-growth and survival monitoring of marked Pisonia grandis seedlings across paired coconut-cleared vs. uncleared plots. |
| `gap_coconut_competition` | `coconut_competition_suppression` | `:parametric` | `:epistemic` | `:high` | 2.1 | Strength of competitive shading and seabird-nutrient feedback by which expanding Cocos nucifera suppresses native forest recovery is unquantified. | Directly determines the shadow cost of naive rat-eradication-only and drives top EVPPI for canopy-competition trials. | Modelled as the primary decision-switching sensitivity axis in EcologicalSensitivity and the :coconut_release_containment guardrail in audit_resilience_side_effects. | Paired coconut-removal exclosure experiments measuring light transmittance, native sapling growth, and seabird roosting density. |
| `gap_rainfall_landcrab_confounding` | `rainfall_landcrab_confounding_bias` | `:parametric` | `:epistemic` | `:medium` | 1.4 | Relative contribution of ENSO precipitation variability and post-eradication land-crab release to observed 2011–2016 seedling surges cannot be isolated without control transects. | Strong confounding could distort projected native vs. coconut recruitment ratios across dry versus wet Pacific climate phases. | Audited via EcologicalCausalInference BACI contrasts, Cinelli–Hazlett OVB sensitivity (rv_q), and VanderWeele–Ding E-values. | Crab-exclusion cages paired with rain-gauge covariates across islets spanning canopy and soil-moisture gradients. |
| `gap_seedling_count_vs_canopy_proxy` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 1.6 | Five-year native seedling density counts are a Blackwell-deficient proxy for 25-year native forest resilience when non-native Cocos nucifera release is excluded from the headline KPI. | Naive optimisation on native seedling recruitment selects :rat_eradication_only, triggering an active non-native coconut-release guardrail breach. | Quantified explicitly via audit_resilience_side_effects (active erosion detection, shadow cost, and Blackwell deficiency of native-only transects vs. paired canopy monitoring). | Dual-species canopy recruitment and non-native palm basal-area monitoring mandated alongside native seedling counts in island eradication protocols. |

## Reproducibility Boundary

To preserve transparent evidence provenance, Case Study 24 explicitly
separates published Palmyra Atoll empirical endpoints from new
mechanistic and decision-analytic extensions:

- **Published Empirical Endpoints (Wolf et al. 2018):** The 2011
  island-wide *Rattus rattus* eradication across ~250 ha of emergent
  islets, 5-year permanent transect resurvey lag, strong seedling
  recruitment increases across 5 of 6 focal native tree species
  (including *Pisonia grandis*, ~5.2$\times$ aggregate gain), and the
  concurrent **13-fold** seedling recruitment surge of non-native *Cocos
  nucifera* are anchored directly to the published Palmyra Atoll
  empirical record.
- **New Mechanistic & Decision-Analytic Extensions:** The simulated
  multi-islet CR2 MBACI transect contrasts and ENSO/land-crab OVB
  sensitivity analysis (`EcologicalCausalInference`), Sobol-vs-EVPPI
  priority-inversion evaluation (`EcologicalSensitivity`), 4-action
  $\times$ 8-state expected-utility and EVPI/EVPPI/EVSI model
  (`DecisionAnalysis`), and chance-constrained `:active_erosion`
  guardrail audit contrasting native-only transects against paired
  *Cocos*-canopy competition trials (`audit_resilience_side_effects`)
  are quantitative extensions built atop those empirical 5-year
  recruitment contrasts to price long-term canopy conversion risk.
  Parameters tagged `:knowledge_gap`
  (`:coconut_seedling_to_canopy_survival`,
  `:pisonia_seedling_to_canopy_survival`,
  `:coconut_competition_suppression`,
  `:rainfall_landcrab_confounding_bias`) represent unmeasured 15–30 year
  transitions priced explicitly via EVPPI and EVSI rather than treated
  as settled field facts.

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
<div id="ref-HollingMeffe1996" class="csl-entry">
```

Holling, C. S., and Gary K. Meffe. 1996. “Command and Control and the
Pathology of Natural Resource Management.” *Conservation Biology* 10
(2): 328–37. <https://doi.org/10.1046/j.1523-1739.1996.10020328.x>.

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
<div id="ref-Wolf2018" class="csl-entry">
```

Wolf, Coral A., Hillary S. Young, Kelly M. Zilliacus, et al. 2018.
“Invasive Rat Eradication Strongly Impacts Plant Recruitment on a
Tropical Atoll.” *PLOS ONE* 13 (7): e0200743.
<https://doi.org/10.1371/journal.pone.0200743>.

```@raw html
</div>
```

```@raw html
</div>
```
