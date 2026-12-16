# White-Nose Syndrome Probiotic Field Trial: Context Reversal, PIT-Tag Detection Bounds, and Trial VOI
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Exact Trial Reversal, PIT-Tag Detection Bounds, and
    Two-Microclimate
    Epidemiology](#exact-trial-reversal-pit-tag-detection-bounds-and-two-microclimate-epidemiology)
  - [Causal Trial-Design VOI, Sensitivity–VOI Inversion, and WNS
    Deployment
    Decision](#causal-trial-design-voi-sensitivityvoi-inversion-and-wns-deployment-decision)
- [Resilience Side-Effect Audit: Apparent PIT Returns vs Colony
  Viability and Roost
  Safety](#resilience-side-effect-audit-apparent-pit-returns-vs-colony-viability-and-roost-safety)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

White-nose syndrome (WNS), caused by the psychrophilic fungal pathogen
*Pseudogymnoascus destructans* (*Pd*), has caused catastrophic
overwinter mortality in North American hibernating bats, especially
little brown bats (*Myotis lucifugus*) (Fisher and Garner 2020).
Inspired by probiotic skin-microbiome bioaugmentation in amphibian
chytridiomycosis (Harris et al. 2009; Bletz et al. 2013; Woodhams et al.
2016), Hoyt et al. (2019) conducted a landmark randomized field trial
applying *Pseudomonas fluorescens* bacteria to hibernating *M.
lucifugus* inside a Wisconsin mine hibernaculum across a ~160-day winter
season.

The published survival counts in Hoyt et al. (2019) present one of
conservation biology’s sharpest real-world inferential puzzles—a stark
**treatment-context reversal** embedded inside a small-sample field
trial:

- **Free-flying PIT-tagged bats:** **6 of 13 (`46.2%`)**
  probiotic-treated bats returned at spring emergence versus **1 of 12
  (`8.3%`)** sham-treated controls—a dramatic apparent risk difference
  of **+37.8 percentage points**.
- **Caged bats in the same mine:** **4 of 15 (`26.7%`)**
  probiotic-treated bats survived versus **4 of 15 (`26.7%`)**
  controls—an exact **0.0 percentage-point** survival difference.

Scaling probiotic spraying across North American hibernacula on the
strength of the free-flying arm alone confronts four tightly coupled
uncertainties (Hoyt et al. 2019; Canessa et al. 2018):

1.  **Unresolved context-reversal mechanism and small-sample winner’s
    curse:** With only $n = 25$ free-flying bats, the +37.8 pp contrast
    could reflect genuine behavioural thermoregulation synergy blocked
    by cages—or small-sample volatility and magnitude inflation (Button
    et al. 2013; Ioannidis 2005).
2.  **Imperfect PIT-tag detection and permanent emigration:**
    Single-portal spring return rates conflate true overwinter survival
    ($\phi$) with portal antenna recapture probability ($p$) and
    emigration to alternate hibernacula (MacKenzie et al. 2002; DiRenzo
    et al. 2018; Guillera-Arroita and Lahoz-Monfort 2012). Differential
    emigration or imperfect colonization leaves the true causal ATE only
    partially identified (Balke and Pearl 1997; Pearl 2009).
3.  **Cross-hibernaculum thermal mismatch:** Because *Pd* thrives in
    cold caves (1–16 °C) while *P. fluorescens* performs better at
    warmer temperatures, single-mine trials cannot rule out thermal
    mismatch in colder roosts (Muletz-Wolz et al. 2017; Woodhams et al.
    2016).
4.  **Disturbance and skin-microbiome safety side-effects:** Premature
    broad mine spraying risks triggering energy-draining winter arousals
    or disrupting protective native microbiota (Bates et al. 2018; Rist
    et al. 2014; Bishop 1978).

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit Case Study 27’s 13 literature
parameters (7 empirically measured Hoyt et al. (2019) trial parameters,
1 small-trial power benchmark, 1 cost ratio proxy, and 4 explicit
`:knowledge_gap` parameters) alongside 4 structured `KnowledgeGap`
records.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = wns_probiotic_field_trial_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Hoyt (2019) / WNS parameters", prov.grade_counts[:empirical]],
        ["Meta-analytic power benchmarks", prov.grade_counts[:meta_analysis]],
        ["Proxy-taxon deployment cost parameters", prov.grade_counts[:proxy_taxon]],
        ["Explicit :knowledge_gap parameters", prov.grade_counts[:knowledge_gap]],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                    | Count |
|:---------------------------------------|------:|
| Total audited parameters               |    13 |
| Empirical Hoyt (2019) / WNS parameters |     7 |
| Meta-analytic power benchmarks         |     1 |
| Proxy-taxon deployment cost parameters |     1 |
| Explicit :knowledge_gap parameters     |     4 |
| Structured KnowledgeGap records        |     4 |

``` julia
print(evidence_table(spec; pandoc_citations = true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Apparent overwinter survival fraction of free-flying Myotis lucifugus treated with P. fluorescens (6/13)** (`free_flying_treated_survival`) | 0.4615 \[0.192, 0.749\] | proportion | `:empirical` | `:aleatory` | Free-flying PIT-tagged Myotis lucifugus in Wisconsin hibernaculum trial (n = 13) — Hoyt et al. (2019) recorded 6 of 13 (46.2%, exact binomial 95% CI \[19.2%, 74.9%\]) free-flying probiotic-treated bats surviving to spring emergence. | (Hoyt et al. 2019) |
| **Apparent overwinter survival fraction of free-flying sham-treated control Myotis lucifugus (1/12)** (`free_flying_control_survival`) | 0.08333 \[0.002, 0.385\] | proportion | `:empirical` | `:aleatory` | Free-flying PIT-tagged Myotis lucifugus control arm (n = 12) — Hoyt et al. (2019) recorded 1 of 12 (8.3%, exact binomial 95% CI \[0.2%, 38.5%\]) free-flying control bats returning at spring emergence. | (Hoyt et al. 2019) |
| **Overwinter survival fraction of caged Myotis lucifugus treated with P. fluorescens (4/15)** (`caged_treated_survival`) | 0.2667 \[0.078, 0.551\] | proportion | `:empirical` | `:aleatory` | Caged Myotis lucifugus probiotic treatment arm in Wisconsin mine (n = 15) — Hoyt et al. (2019) recorded 4 of 15 (26.7%, exact binomial 95% CI \[7.8%, 55.1%\]) caged probiotic-treated bats surviving overwinter. | (Hoyt et al. 2019) |
| **Overwinter survival fraction of caged sham-treated control Myotis lucifugus (4/15)** (`caged_control_survival`) | 0.2667 \[0.078, 0.551\] | proportion | `:empirical` | `:aleatory` | Caged Myotis lucifugus control arm in Wisconsin mine (n = 15) — Hoyt et al. (2019) recorded 4 of 15 (26.7%) caged control bats surviving overwinter, showing zero survival difference in caged bats in contrast to free-flying bats. | (Hoyt et al. 2019) |
| **Length of winter hibernation period during the Wisconsin WNS probiotic trial** (`hibernation_duration_days`) | 160.0 \[120.0, 200.0\] | days | `:empirical` | `:aleatory` | Upper Midwest Myotis lucifugus hibernation season — Overwinter WNS progression spans roughly 4-6.5 months of torpor and periodic arousals between autumn treatment and spring emergence (Hoyt et al. 2019). | (Hoyt et al. 2019) |
| **Typical winter roost temperature in WNS-affected Myotis lucifugus hibernacula** (`hibernaculum_temp_c`) | 7.0 \[3.0, 12.0\] | degC | `:empirical` | `:mixed` | North American temperate mine/cave hibernacula — Hibernaculum microclimate (temperature and humidity) jointly governs Pseudogymnoascus destructans fungal growth and Pseudomonas fluorescens persistence. | (Hoyt et al. 2019; Fisher and Garner 2020) |
| **Fractional reduction in Pd fungal load achieved by P. fluorescens skin colonization** (`probiotic_fungal_load_reduction`) | 0.52 \[0.15, 0.85\] | fraction | `:empirical` | `:mixed` | Myotis lucifugus wing swabs and wildlife antifungal probiotic benchmarks — Hoyt et al. (2019) found probiotic application reduced WNS disease severity/fungal loads early in hibernation, though persistence and survival linkage varied sharply by context. | (Hoyt et al. 2019; Bletz et al. 2013; Woodhams et al. 2016) |
| **Statistical power of a single-mine ~25-bat randomized stratum to detect moderate survival gains** (`small_trial_baseline_power`) | 0.34 \[0.15, 0.62\] | power | `:meta_analysis` | `:epistemic` | Small-sample ecological field RCT power and winner’s-curse benchmarks — With n = 13 treated and n = 12 control free-flying bats, statistically significant contrasts remain vulnerable to wide CIs and winner’s-curse magnitude inflation (Button et al. 2013). | (Hoyt et al. 2019; Button et al. 2013; Ioannidis 2005) |
| **Operational and biosafety cost multiplier of premature broad mine deployment vs targeted roost treatment** (`broad_deployment_cost_multiplier`) | 3.2 \[1.8, 5.5\] | cost ratio | `:proxy_taxon` | `:epistemic` | Wildlife fungal-disease field bioaugmentation programme cost benchmarks — Broad multi-mine deployment before confirming replication and microclimate match carries high logistical and disturbance costs relative to a confirmatory multi-mine RCT. | (Hoyt et al. 2019; Canessa et al. 2018; Runge et al. 2011) |
| **Per-occasion PIT-tag antenna recapture/detection probability of surviving free-flying bats** (`pit_tag_detection_prob`) | 0.72 \[0.42, 0.94\] | probability | `:knowledge_gap` | `:epistemic` | Free-flying PIT-tagged Myotis lucifugus exiting mine portals (incomplete detection/emigration) — Genuine observational gap: apparent spring return confounds true overwinter survival with site fidelity and PIT-antenna detection probability; differential emigration between treated and control bats can bias apparent survival. | (Hoyt et al. 2019; MacKenzie et al. 2002; DiRenzo et al. 2018; Guillera-Arroita and Lahoz-Monfort 2012) |
| **True causal treatment-by-context survival interaction separating free-flying (+37.8 pp) and caged (0.0 pp) strata** (`free_vs_caged_context_interaction`) | 0.378 \[-0.08, 0.68\] | survival diff | `:knowledge_gap` | `:epistemic` | Mechanism of free-flying vs caged treatment reversal in Hoyt et al. (2019) (unmeasured) — Genuine structural gap: whether the +37.8 pp free-flying vs 0.0 pp caged divergence reflects real behavioural thermoregulation/microclimate choice blocked by cages, or small-sample noise plus emigration bias, remains unresolved. | (Hoyt et al. 2019; Pearl 2009; Hernán and Robins 2020) |
| **Between-hibernaculum heterogeneity SD in probiotic survival efficacy across roost microclimates** (`multi_mine_microclimate_heterogeneity`) | 0.3 \[0.1, 0.58\] | effect SD | `:knowledge_gap` | `:epistemic` | Untested North American hibernacula varying in temperature and vapour pressure deficit (unmeasured) — Genuine external-validity gap: single-mine trials cannot identify cross-mine temperature/humidity mismatch between psychrophilic Pd and Pseudomonas fluorescens (analogous to amphibian probiotic thermal mismatch, Muletz-Wolz et al. 2017). | (Hoyt et al. 2019; Muletz-Wolz et al. 2017; Woodhams et al. 2016; Christie et al. 2019) |
| **Probability that broad probiotic spraying induces non-target skin-microbiome disruption or costly winter arousals** (`roost_disturbance_microbiome_risk`) | 0.16 \[0.02, 0.42\] | probability | `:knowledge_gap` | `:epistemic` | Hibernating Myotis roosts under repeated handling or broad spray deployment (unmeasured) — Genuine ecological-safety gap: repeated handling and aerosolized bioaugmentation during deep torpor risk depleting fat reserves and perturbing protective commensal skin bacteria. | (Hoyt et al. 2019; Bates et al. 2018; Bletz et al. 2013; Rist et al. 2014) |

## Multi-Package Mechanistic Analysis

We execute `run_wns_probiotic_field_trial(; seed = 2026)`, uniting
`EcologicalMonitoring`, `EcologicalCausalInference`,
`WildlifeEpidemiology`, `EcologicalSensitivity`, `DecisionAnalysis`, and
`audit_resilience_side_effects`.

``` julia
res = run_wns_probiotic_field_trial(; seed = 2026)
mon = res.stages.monitoring
cau = res.stages.causal_trial
epi = res.stages.epidemiology
sens = res.stages.sensitivity
dec = res.stages.decision
aud = res.stages.resilience_audit
voi = res.voi_summary
tc = res.stages.scenario.trial_counts

md_table(
    ["Mechanistic / empirical diagnostic", "Live estimate", "Empirical / inferential benchmark"],
    [
        ["Free-flying apparent survival (treated vs ctrl)", res.metrics[:hoyt_free_rd], "$(tc.free_treated_surv)/$(tc.free_treated_n) ($(fmt(100*res.metrics[:hoyt_free_treated_surv]; digits=1))%) vs $(tc.free_control_surv)/$(tc.free_control_n) ($(fmt(100*res.metrics[:hoyt_free_control_surv]; digits=1))%) (Hoyt 2019)"],
        ["Caged apparent survival (treated vs ctrl)", res.metrics[:hoyt_caged_rd], "$(tc.caged_treated_surv)/$(tc.caged_treated_n) ($(fmt(100*res.metrics[:hoyt_caged_treated_surv]; digits=1))%) vs $(tc.caged_control_surv)/$(tc.caged_control_n) ($(fmt(100*res.metrics[:hoyt_caged_control_surv]; digits=1))%) (zero diff.)"],
        ["Observed free-vs-caged context interaction", res.metrics[:hoyt_context_interaction], "+$(fmt(100*res.metrics[:hoyt_context_interaction]; digits=1)) pp treatment-context reversal"],
        ["CJS PIT-tag survival phi (treated / control)", res.metrics[:cjs_treated_phi_hat], "Treated $(fmt(res.metrics[:cjs_treated_phi_hat]; digits=3)) vs control $(fmt(res.metrics[:cjs_control_phi_hat]; digits=3)) (p_hat = $(fmt(res.metrics[:cjs_treated_p_hat]; digits=3)))"],
        ["PIT monitoring mutual info (single -> dual)", res.metrics[:mi_dual_pit_bits], "$(fmt(res.metrics[:mi_single_pit_bits]; digits=3)) -> $(fmt(res.metrics[:mi_dual_pit_bits]; digits=3)) bits"],
        ["Pooled 55-bat AIPW ATE", res.metrics[:causal_aipw_pooled_ate], "SE = $(fmt(cau.aipw_pooled.se; digits=3)) adjusting for free vs caged"],
        ["Manski worst-case free-flying ATE bounds", res.metrics[:causal_manski_free_ate_lo], "[$(fmt(res.metrics[:causal_manski_free_ate_lo]; digits=3)), $(fmt(res.metrics[:causal_manski_free_ate_hi]; digits=3))] (crosses zero)"],
        ["Exact Balke-Pearl colonization ATE bounds", res.metrics[:causal_bp_ate_lo], "[$(fmt(res.metrics[:causal_bp_ate_lo]; digits=3)), $(fmt(res.metrics[:causal_bp_ate_hi]; digits=3))] (tighter partial ID)"],
        ["WNS NGM R_0 (control -> caged -> free)", res.metrics[:epi_r0_free_probiotic], "$(fmt(res.metrics[:epi_r0_control]; digits=2)) -> $(fmt(res.metrics[:epi_r0_caged_probiotic]; digits=2)) -> $(fmt(res.metrics[:epi_r0_free_probiotic]; digits=2))"],
        ["160-d cohort survival (ctrl / caged / free)", res.metrics[:epi_surv_free_probiotic], "$(fmt(100*res.metrics[:epi_surv_control]; digits=1))% / $(fmt(100*res.metrics[:epi_surv_caged_probiotic]; digits=1))% / $(fmt(100*res.metrics[:epi_surv_free_probiotic]; digits=1))% (mod. $(fmt(100*res.metrics[:epi_surv_free_mod_roost]; digits=1))% vs cool $(fmt(100*res.metrics[:epi_surv_free_cool_roost]; digits=1))%)"],
    ];
    digits = 3,
)
```

| Mechanistic / empirical diagnostic | Live estimate | Empirical / inferential benchmark |
|:---|---:|---:|
| Free-flying apparent survival (treated vs ctrl) | 0.378 | 6/13 (46.2%) vs 1/12 (8.3%) (Hoyt 2019) |
| Caged apparent survival (treated vs ctrl) | 0.0 | 4/15 (26.7%) vs 4/15 (26.7%) (zero diff.) |
| Observed free-vs-caged context interaction | 0.378 | +37.8 pp treatment-context reversal |
| CJS PIT-tag survival phi (treated / control) | 0.606 | Treated 0.606 vs control 0.273 (p_hat = 0.729) |
| PIT monitoring mutual info (single -\> dual) | 0.975 | 0.361 -\> 0.975 bits |
| Pooled 55-bat AIPW ATE | 0.172 | SE = 0.118 adjusting for free vs caged |
| Manski worst-case free-flying ATE bounds | -0.32 | \[-0.32, 0.68\] (crosses zero) |
| Exact Balke-Pearl colonization ATE bounds | 0.301 | \[0.301, 0.686\] (tighter partial ID) |
| WNS NGM R_0 (control -\> caged -\> free) | 44.697 | 74.24 -\> 42.9 -\> 44.7 |
| 160-d cohort survival (ctrl / caged / free) | 0.52 | 25.3% / 23.7% / 52% (mod. 62.9% vs cool 41.2%) |

### Exact Trial Reversal, PIT-Tag Detection Bounds, and Two-Microclimate Epidemiology

In `EcologicalMonitoring`, Cormack–Jolly–Seber (`fit_cjs`)
capture–recapture modeling separates true overwinter survival
($\hat{\phi}_{\text{treated}} =$ 0.606, $\hat{\phi}_{\text{control}} =$
0.273) from portal antenna detection ($\hat{p} =$ 0.729). Propagating
the empirical PIT-tag detection interval $[0.42, 0.94]$ across Hoyt et
al. (2019)’s exact free-flying returns widens detection-adjusted true
survival to **\[49.1%, 100%\]** for treated bats and **\[8.9%, 19.8%\]**
for controls. Upgrading from a single portal antenna (0.361 bits) to
dual-antenna plus acoustic emergence monitoring boosts Shannon mutual
information to **0.975 bits** (MacKenzie et al. 2002; DiRenzo et al.
2018).

In `EcologicalCausalInference`, adjusting across all 55 bats
(`fit_aipw`) yields a pooled ATE of 0.172 (`SE =` 0.118), masking the
**`+{julia} fmt(100.0 * res.metrics[:hoyt_context_interaction]; digits=1)`
pp** interaction between free-flying and caged bats. Worst-case
`manski_bounds` for free-flying attrition/emigration span **\[-0.32,
0.68\]** (wide across zero), while exact-rational `balke_pearl_bounds`
(Balke and Pearl 1997) accounting for imperfect mid-winter skin
colonization tighten the partial-identification interval to **\[0.301,
0.686\]**.

In `WildlifeEpidemiology`, the two-microclimate (`cool_humid_roost` at 5
°C vs `moderate_roost` at 9 °C) plus persistent cave-substrate *Pd*
reservoir `MultiHostEnvModel` reproduces the mechanistic interaction: at
the baseline 7 °C roost temperature, `thermal_mismatch` yields probiotic
relative performance 0.325 (Muletz-Wolz et al. 2017). While free-flying
probiotic treatment cuts next-generation $R_0$ from 74.24 to 44.7 and
raises 160-day overwinter survival from 25.3% to 52% (62.9% in moderate
roosts vs 41.2% in cool humid roosts), caging stress and handling
mortality compress caged survival down to 23.7% ($R_0 =$ 42.9).

``` julia
bar_labs = ["Free-flying\nTreated\n(6/13)", "Free-flying\nControl\n(1/12)", "Caged\nTreated\n(4/15)", "Caged\nControl\n(4/15)"]
surv_pct = 100.0 .* [
    res.metrics[:hoyt_free_treated_surv],
    res.metrics[:hoyt_free_control_surv],
    res.metrics[:hoyt_caged_treated_surv],
    res.metrics[:hoyt_caged_control_surv],
]
bar_cols = ["#0072B2", "#D55E00", "#56B4E9", "#E69F00"]

p1 = bar(1:4, surv_pct;
         xticks = (1:4, bar_labs), color = bar_cols, legend = false,
         ylabel = "Overwinter survival (%)", title = "Hoyt (2019) context reversal & PIT range",
         ylims = (0, 112), bar_width = 0.56, xtickfontsize = 8)
# Overlay PIT-tag detection-adjusted true survival range on free-flying arms
plot!(p1, [1.0, 1.0], 100.0 .* [res.metrics[:detection_adj_free_tr_lo], res.metrics[:detection_adj_free_tr_hi]];
      color = "#009E73", lw = 3.2, marker = :hline, ms = 7)
plot!(p1, [2.0, 2.0], 100.0 .* [res.metrics[:detection_adj_free_ct_lo], res.metrics[:detection_adj_free_ct_hi]];
      color = "#009E73", lw = 3.2, marker = :hline, ms = 7)
for (i, v) in enumerate(surv_pct)
    annotate!(p1, i, v + 4.0, text("$(fmt(v; digits=1))%", 8, :center))
end
annotate!(p1, 2.55, 96.0, text("Green bars: PIT-adjusted\ntrue survival (p in [0.42,0.94])", 8, :left))

t_ctrl = epi.sim_ctrl.times
s_ctrl = 100.0 .* vec(sum(epi.sim_ctrl.total_population; dims = 2)) ./ 240.0
s_cage = 100.0 .* vec(sum(epi.sim_caged.total_population; dims = 2)) ./ 240.0
s_mod = 100.0 .* epi.sim_free.total_population[:, 2] ./ 120.0
s_cool = 100.0 .* epi.sim_free.total_population[:, 1] ./ 120.0

p2 = plot(t_ctrl, s_mod;
          label = "Free probiotic: moderate roost (9 C)", color = "#009E73", lw = 2.5,
          xlabel = "Hibernation day", ylabel = "Surviving cohort (%)",
          title = "Two-microclimate Pd epidemiology (160 d)",
          ylims = (0, 105), legend = :bottomleft)
plot!(p2, t_ctrl, s_cool;
      label = "Free probiotic: cool roost (5 C)", color = "#0072B2", lw = 2.4, ls = :dash)
plot!(p2, t_ctrl, s_cage;
      label = "Caged probiotic (stress + handling)", color = "#E69F00", lw = 2.3, ls = :dashdot)
plot!(p2, t_ctrl, s_ctrl;
      label = "Untreated control", color = "#D55E00", lw = 2.4)

fig1 = plot(p1, p2; layout = (1, 2), size = (960, 400),
            left_margin = 6Plots.mm, right_margin = 4Plots.mm, bottom_margin = 8Plots.mm, top_margin = 3Plots.mm)
png_figure(fig1)
```

```@raw html
<div id="fig-wns-reversal-epi">
```

<img
src="27_wns_probiotic_field_trial_files/figure-commonmark/fig-wns-reversal-epi-output-1.png"
data-fig-alt="Two-panel figure. Left panel shows four bars of empirical survival from Hoyt 2019 where free-flying treated is 46.2 percent, free-flying control is 8.3 percent, and both caged arms are 26.7 percent, with vertical detection-adjusted ranges above the free-flying bars. Right panel shows 160-day winter survival curves declining fastest in untreated control and caged probiotic cohorts and remaining highest in free-flying moderate-roost bats."
alt="Two-panel figure. Left panel shows four bars of empirical survival from Hoyt 2019 where free-flying treated is 46.2 percent, free-flying control is 8.3 percent, and both caged arms are 26.7 percent, with vertical detection-adjusted ranges above the free-flying bars. Right panel shows 160-day winter survival curves declining fastest in untreated control and caged probiotic cohorts and remaining highest in free-flying moderate-roost bats."
width="1920" height="800" />

Figure 1: Left: Exact Hoyt et al. (2019) apparent overwinter survival in
free-flying (6/13 treated vs 1/12 control) and caged (4/15 vs 4/15)
Myotis lucifugus strata, overlaid with PIT-tag detection-adjusted true
survival intervals (p_det in \[0.42, 0.94\]) on the free-flying arms.
Right: 160-day MultiHostEnvModel winter cohort survival trajectories
(WildlifeEpidemiology) contrasting untreated control, caged probiotic,
and free-flying probiotic cohorts split between moderate (9 degC) and
cool humid (5 degC) roost microclimates.

```@raw html
</div>
```

### Causal Trial-Design VOI, Sensitivity–VOI Inversion, and WNS Deployment Decision

Before scaling bioaugmentation,
`EcologicalCausalInference.compare_causal_designs_voi` prices four
candidate follow-up study designs (`:ci`, `:baci`, `:mbaci`, `:rct`;
trial `EVPI =` 12.92), explicitly accounting for unmeasured site
confounding bias and estimator noise (Christie et al. 2019):

``` julia
trial_rows = [
    [
        r.design,
        r.bias,
        r.estimator_sd,
        r.cost,
        r.evsi,
        r.enbs,
        r.blackwell_deficiency,
    ] for r in cau.causal_trial_voi.rows
]
md_table(
    ["Trial design", "Conf. bias", "Est. SD", "Cost", "EVSI", "Net ENBS", "Blackwell def. vs RCT"],
    trial_rows;
    digits = 3,
)
```

| Trial design | Conf. bias | Est. SD | Cost |  EVSI | Net ENBS | Blackwell def. vs RCT |
|:-------------|-----------:|--------:|-----:|------:|---------:|----------------------:|
| `ci`         |       0.18 |   0.359 |  1.0 | 0.689 |   -0.311 |                 0.224 |
| `baci`       |      0.027 |   0.423 |  2.2 | 0.348 |   -1.852 |                 0.246 |
| `mbaci`      |      0.009 |   0.155 |  3.0 | 5.212 |    2.212 |                 0.034 |
| `rct`        |        0.0 |    0.14 |  3.4 | 5.974 |    2.574 |                   0.0 |

In `EcologicalSensitivity`, winter severity noise
(`:winter_severity_noise`) drives large survival variance ($S_1 =$
0.518) yet produces a strict **sensitivity–VOI priority inversion**
(`has_priority_inversion =` true, Kendall $\tau =$ -0.183) because
epistemic uncertainty over true free-flying context efficacy ($S_T =$
0.442), PIT-tag detection bias, and cross-mine microclimate
heterogeneity drive the deployment switch (Saltelli et al. 2010; Strong
et al. 2014).

Across the 4-strategy × 8-state `DecisionAnalysis` table crossing true
context benefit, PIT-tag emigration bias, and roost microclimate match:

``` julia
pt_via = dec.payoff_viability
act_labels = [
    "No probiotic intervention",
    "Immediate broad mine deployment",
    "Targeted free-flying roost treatment",
    "Multi-mine blinded RCT first",
]
rows_dec = [
    [
        act_labels[i],
        dec.meu_res.scores[i],
        dec.gamma_res.scores[i],
        dec.regret_res.scores[i],
        aud.expected_observable_by_action[pt_via.actions[i]],
    ] for i in eachindex(pt_via.actions)
]
md_table(
    ["WNS management option", "MEU (viability)", "Gamma-Maximin", "Minimax Regret", "Apparent PIT KPI E[Q]"],
    rows_dec;
    digits = 2,
)
```

| WNS management option | MEU (viability) | Gamma-Maximin | Minimax Regret | Apparent PIT KPI E\[Q\] |
|:---|---:|---:|---:|---:|
| No probiotic intervention | 48.56 | 48.56 | 39.62 | 32 |
| Immediate broad mine deployment | 32.73 | 17.53 | 46.84 | 79.14 |
| Targeted free-flying roost treatment | 48.21 | 38.93 | 18.3 | 72.72 |
| Multi-mine blinded RCT first | 53.55 | 48.54 | 13.52 | 57.97 |

Under the baseline prior, **:multi_mine_blinded_rct_first** maximizes
expected colony viability (`MEU =` 53.55, gain over no intervention =
`+{julia} fmt(res.metrics[:expected_gain_over_baseline]; digits=2)`).
Total $\mathrm{EVPI} =$ 3.68 (credal Gamma-Maximin robust EVPI = 3.08,
envelope \[3.08, 6.22\]), dominated by
$\mathrm{EVPPI}_{\text{context effect}} =$ 1.61, followed by
$\mathrm{EVPPI}_{\text{microclimate}} =$ 0.11 and
$\mathrm{EVPPI}_{\text{PIT bias}} =$ 0. Running a multi-mine blinded RCT
with dual-antenna PIT recapture and microclimate loggers delivers
$\mathrm{EVSI} =$ 2.06 and substantial positive net benefit
$\mathrm{ENBS} =$ **0.46** (Runge et al. 2011; Canessa et al. 2015,
2018).

``` julia
trows = cau.causal_trial_voi.rows
d_labs = [uppercase(String(r.design)) for r in trows]
x_d = collect(1:length(trows))
w_d = 0.26
evsi_d = [r.evsi for r in trows]
cost_d = [r.cost for r in trows]
enbs_d = [r.enbs for r in trows]

p1 = bar(x_d .- w_d, evsi_d; bar_width = w_d, label = "EVSI",
         color = "#0072B2", xticks = (x_d, d_labs), ylabel = "Decision value / cost",
         title = "Causal trial-design VOI (CI vs RCT)",
         ylims = (min(0.0, minimum(enbs_d) - 0.5), maximum(evsi_d) * 1.2 + 0.5), legend = :topleft)
bar!(p1, x_d, cost_d; bar_width = w_d, label = "Study cost", color = "#D55E00")
bar!(p1, x_d .+ w_d, enbs_d; bar_width = w_d, label = "Net ENBS", color = "#009E73")
hline!(p1, [0.0]; color = "#333333", lw = 0.9, label = "")

voi_labs = ["EVPI", "EVPPI\ncontext", "EVPPI\nPIT bias", "EVPPI\nclimate", "EVSI\nRCT", "ENBS\nRCT", "Robust\nEVPI"]
voi_v = [
    voi[:evpi],
    voi[:evppi_context_effect],
    voi[:evppi_pit_detection_bias],
    voi[:evppi_microclimate_match],
    voi[:evsi_multi_mine_rct],
    voi[:enbs_multi_mine_rct],
    voi[:robust_evpi_gamma_maximin],
]
voi_c = ["#0072B2", "#D55E00", "#E69F00", "#CC79A7", "#009E73", "#56B4E9", "#0072B2"]
y_hi = maximum(voi_v) * 1.18 + 0.6
y_lo = min(0.0, minimum(voi_v) - 0.5)

p2 = bar(1:length(voi_v), voi_v;
         xticks = (1:length(voi_v), voi_labs), color = voi_c, legend = false,
         ylabel = "Decision value (utility units)",
         title = "WNS deployment VOI & multi-mine RCT ENBS",
         ylims = (y_lo, y_hi), bar_width = 0.6, xtickfontsize = 8)
hline!(p2, [0.0]; color = "#333333", lw = 0.9)
for (i, v) in enumerate(voi_v)
    annotate!(p2, i, v + (v >= 0 ? 0.04 * y_hi : -0.05 * y_hi), text(fmt(v; digits = 2), 8, :center))
end

fig2 = plot(p1, p2; layout = (1, 2), size = (960, 400),
            left_margin = 6Plots.mm, right_margin = 4Plots.mm, bottom_margin = 8Plots.mm, top_margin = 3Plots.mm)
png_figure(fig2)
```

```@raw html
<div id="fig-wns-trial-voi">
```

<img
src="27_wns_probiotic_field_trial_files/figure-commonmark/fig-wns-trial-voi-output-1.png"
data-fig-alt="Two-panel figure. Left panel shows grouped bars of EVSI, study cost, and net ENBS across CI, BACI, MBACI, and RCT designs, with blinded RCT delivering the highest net benefit despite higher cost. Right panel shows bars for EVPI, three EVPPI axes dominated by context reversal, multi-mine RCT EVSI and ENBS, and robust EVPI."
alt="Two-panel figure. Left panel shows grouped bars of EVSI, study cost, and net ENBS across CI, BACI, MBACI, and RCT designs, with blinded RCT delivering the highest net benefit despite higher cost. Right panel shows bars for EVPI, three EVPPI axes dominated by context reversal, multi-mine RCT EVSI and ENBS, and robust EVPI."
width="1920" height="800" />

Figure 2: Left: Causal study-design VOI comparing Control-Impact (CI),
BACI, MBACI, and a multi-mine blinded RCT on EVSI, study cost, and net
ENBS (EcologicalCausalInference.compare_causal_designs_voi). Right:
Value-of-information decomposition over the 8-state WNS deployment
problem (DecisionAnalysis), showing EVPI, per-axis EVPPI (context
reversal, PIT-tag detection bias, microclimate match), multi-mine RCT
EVSI and ENBS, and credal Gamma-Maximin robust EVPI.

```@raw html
</div>
```

## Resilience Side-Effect Audit: Apparent PIT Returns vs Colony Viability and Roost Safety

Maximizing naive apparent single-portal PIT-tag return counts
(`:apparent_pit_return_kpi`) selects
**:immediate_broad_mine_deployment** (`E[Q_pit] =` 79.14), triggering
**:active_erosion** (`coerced_resilience_detected =` true) because
premature broad spraying violates Safe Minimum Standard guardrails
(Bishop 1978; Rist et al. 2014) on latent
`:true_colony_overwinter_viability` (threshold `0.72`, confidence
`0.75`) and `:roost_microbiome_and_arousal_safety` (threshold `0.80`,
confidence `0.75`). Enforcing both guardrails shifts the optimal pure
choice to **:multi_mine_blinded_rct_first** at an explicit apparent-KPI
shadow cost of **14.98** (mixed) / **21.17** (pure). Furthermore, the
proxy audit certifies that single-portal PIT-tag return counts
(`:single_antenna_pit_proxy`) are a **strict Blackwell garbling**
(`is_garbling_of_reference =` true, Blackwell deficiency $\delta =$
0.703) of a multi-mine blinded RCT with dual-antenna CJS PIT recapture.

``` julia
println(resilience_audit_table(aud; digits = 3))
```

| Action | E\[apparent_pit_return_kpi\] | E\[true_colony_overwinter_viability\] | P(true_colony_overwinter_viability \>= 0.72) | E\[roost_microbiome_and_arousal_safety\] | P(roost_microbiome_and_arousal_safety \>= 0.8) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `no_probiotic_intervention` | 32.0 | 0.42 | 0.0 (breach) | 0.88 | 1.0 | 0.0 |
| `immediate_broad_mine_deployment` (naive, Pareto) | 79.14 | 0.488 | 0.225 (breach) | 0.564 | 0.0 (breach) | 0.222 |
| `targeted_free_flying_roost_treatment` (Pareto) | 72.722 | 0.645 | 0.225 (breach) | 0.797 | 0.725 (breach) | 0.1 |
| `multi_mine_blinded_rct_first` (guardrailed-pure, Pareto) | 57.968 | 0.795 | 1.0 | 0.901 | 1.0 | 0.677 |

## Explicit Knowledge Gaps

Four high- and medium-priority uncertainties govern whether *P.
fluorescens* bioaugmentation should move from pilot trials to
landscape-scale WNS deployment.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_free_vs_caged_mechanism` | `free_vs_caged_context_interaction` | `:structural` | `:epistemic` | `:high` | 1.6 | The mechanism behind the stark free-flying (6/13 vs 1/12) versus caged (4/15 vs 4/15) treatment-effect reversal in Hoyt et al. (2019) is unresolved. | If the free-flying gain is largely small-sample noise or differential roost emigration rather than genuine thermoregulatory synergy, immediate broad deployment wastes conservation funds and disturbs bats. | Stratified causal contrast, Balke-Pearl and Manski partial-identification bounds in EcologicalCausalInference.jl, plus DecisionAnalysis EVPPI/EVSI. | Multi-mine blinded randomized controlled trial with paired microclimate loggers and pre-registered sample size powered for \>= 0.80 power. |
| `gap_pit_detection_and_emigration` | `pit_tag_detection_prob` | `:observational_proxy` | `:epistemic` | `:high` | 1.2 | Single-portal PIT-tag return rates conflate true overwinter survival with recapture probability and permanent emigration to alternate hibernacula. | Differential emigration or imperfect antenna detection can create large apparent survival gaps even when true survival difference is modest or zero. | Multi-occasion Cormack-Jolly-Seber capture-recapture fitting (fit_cjs), detection-adjusted bounds, and ObservationChannel mutual information in EcologicalMonitoring.jl. | Dual-antenna portal arrays paired with acoustic/thermal emergence monitoring and regional hibernaculum recapture networks. |
| `gap_multi_mine_microclimate` | `multi_mine_microclimate_heterogeneity` | `:parametric` | `:epistemic` | `:high` | 2.0 | Single-mine testing does not identify how hibernaculum temperature and humidity heterogeneity modulate P. fluorescens vs Pd competition across mines. | Thermal mismatch in cold caves can neutralize probiotic protection where Pd persists on cave substrates, reversing broad-deployment net utility. | Two-microclimate MultiHostEnvModel and thermal_mismatch analysis in WildlifeEpidemiology.jl coupled into DecisionAnalysis credal VOI. | Stratified multi-mine probiotic trial spanning cold (3-5 degC) and moderate (7-10 degC) hibernacula with longitudinal wing-swab qPCR. |
| `gap_roost_microbiome_and_arousal` | `roost_disturbance_microbiome_risk` | `:structural` | `:epistemic` | `:medium` | 1.1 | Non-target disturbance to hibernating bat arousal energy budgets and native skin/cave microbiota under broad probiotic deployment is unmeasured. | Unverified large-scale spraying could actively erode colony overwinter viability relative to no intervention if disturbance costs exceed realized probiotic benefit. | Explicit arousal/microbiome safety guardrail in audit_resilience_side_effects contrasting naive apparent-return maximization against latent colony safety. | Pre-deployment non-invasive arousal-monitoring and 16S skin-microbiome safety surveillance within the multi-mine blinded RCT. |

## Reproducibility Boundary

To separate directly published empirical endpoints from new inferential
and decision-analytic extensions:

- **Directly grounded in Hoyt et al. (2019) (Wisconsin WNS probiotic
  trial endpoints):** Exact randomized trial survival counts (`6/13`
  free-flying treated, `1/12` free-flying control, `4/15` caged treated,
  `4/15` caged control), the resulting `+37.8 pp` free-flying vs
  `0.0 pp` caged context reversal, ~160-day overwinter hibernation
  period, temperate hibernaculum temperature range, and qualitative
  reductions in early-winter *Pd* fungal load.
- **Mechanistic and decision-analytic extensions introduced here:** The
  simulated multi-occasion CJS recapture cohorts and dual-antenna
  channel mutual information, the exact-rational Balke–Pearl compliance
  table, the 4-design `compare_causal_designs_voi` trial comparison, the
  two-microclimate *Pd*–probiotic `MultiHostEnvModel` and
  thermal-mismatch curves, the Sobol-vs-VOI priority inversion analysis,
  the 4-option × 8-state WNS deployment payoff/guardrail tables, and the
  Blackwell garbling audit of single-antenna PIT counts are reproducible
  extensions calibrated to Hoyt et al. (2019) rather than uncollected
  multi-mine trial datasets.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-BalkePearl1997" class="csl-entry">
```

Balke, Alexander, and Judea Pearl. 1997. “Bounds on Treatment Effects
from Studies with Imperfect Compliance.” *Journal of the American
Statistical Association* 92 (439): 1171–76.
<https://doi.org/10.1080/01621459.1997.10474074>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bates2018" class="csl-entry">
```

Bates, Kieran A., Frances C. Clare, Simon O’Hanlon, et al. 2018.
“Amphibian Chytridiomycosis Outbreak Dynamics Are Linked with Host Skin
Bacterial Community Structure.” *Nature Communications* 9: 693.
<https://doi.org/10.1038/s41467-018-02967-w>.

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
<div id="ref-Bletz2013" class="csl-entry">
```

Bletz, Molly C., Andrew H. Loudon, Matthew H. Becker, et al. 2013.
“Mitigating Amphibian Chytridiomycosis with Bioaugmentation:
Characteristics of Effective Probiotics and Strategies for Their
Selection and Use.” *Ecology Letters* 16 (6): 807–20.
<https://doi.org/10.1111/ele.12099>.

```@raw html
</div>
```

```@raw html
<div id="ref-Button2013" class="csl-entry">
```

Button, Katherine S., John P. A. Ioannidis, Claire Mokrysz, et al. 2013.
“Power Failure: Why Small Sample Size Undermines the Reliability of
Neuroscience.” *Nature Reviews Neuroscience* 14 (5): 365–76.
<https://doi.org/10.1038/nrn3475>.

```@raw html
</div>
```

```@raw html
<div id="ref-Canessa2018" class="csl-entry">
```

Canessa, Stefano, Claudio Bozzuto, Evan H. Campbell Grant, et al. 2018.
“Decision-Making for Mitigating Wildlife Diseases: From Theory to
Practice for an Emerging Fungal Pathogen of Amphibians.” *Journal of
Applied Ecology* 55 (4): 1987–96.
<https://doi.org/10.1111/1365-2664.13089>.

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
<div id="ref-DiRenzo2018" class="csl-entry">
```

DiRenzo, Graziella V., Evan H. Campbell Grant, Ana V. Longo, Christian
Che-Castaldo, Kelly R. Zamudio, and Karen R. Lips. 2018. “Imperfect
Pathogen Detection from Non-Invasive Skin Swabs Biases Disease
Inference.” *Methods in Ecology and Evolution* 9 (2): 380–89.
<https://doi.org/10.1111/2041-210X.12868>.

```@raw html
</div>
```

```@raw html
<div id="ref-Fisher2020" class="csl-entry">
```

Fisher, Matthew C., and Trenton W. J. Garner. 2020. “Chytrid Fungi and
Global Amphibian Declines.” *Nature Reviews Microbiology* 18 (6):
332–43. <https://doi.org/10.1038/s41579-020-0335-x>.

```@raw html
</div>
```

```@raw html
<div id="ref-GuilleraArroita2012" class="csl-entry">
```

Guillera-Arroita, Gurutzeta, and José J. Lahoz-Monfort. 2012. “Designing
Studies to Detect Differences in Species Occupancy: Power Analysis Under
Imperfect Detection.” *Methods in Ecology and Evolution* 3 (5): 860–69.
<https://doi.org/10.1111/j.2041-210X.2012.00225.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Harris2009" class="csl-entry">
```

Harris, Reid N., Robert M. Brucker, Jenifer B. Walke, et al. 2009. “Skin
Microbes on Frogs Prevent Morbidity and Mortality Caused by a Lethal
Skin Fungus.” *The ISME Journal* 3 (7): 818–24.
<https://doi.org/10.1038/ismej.2009.27>.

```@raw html
</div>
```

```@raw html
<div id="ref-HernanRobins2020" class="csl-entry">
```

Hernán, Miguel A., and James M. Robins. 2020. *Causal Inference: What
If*. Chapman & Hall/CRC.

```@raw html
</div>
```

```@raw html
<div id="ref-Hoyt2019" class="csl-entry">
```

Hoyt, Joseph R., Kate E. Langwig, J. Paul White, et al. 2019. “Field
Trial of a Probiotic Bacteria to Protect Bats from White-Nose Syndrome.”
*Scientific Reports* 9 (1): 9158.
<https://doi.org/10.1038/s41598-019-45453-z>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ioannidis2005" class="csl-entry">
```

Ioannidis, John P. A. 2005. “Why Most Published Research Findings Are
False.” *PLoS Medicine* 2 (8): e124.
<https://doi.org/10.1371/journal.pmed.0020124>.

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
<div id="ref-MuletzWolz2017" class="csl-entry">
```

Muletz-Wolz, Carly R., Jose G. Almario, Samuel E. Barnett, et al. 2017.
“Inhibition of Fungal Pathogens Across Genotypes and Temperatures by
Amphibian Skin Bacteria.” *Frontiers in Microbiology* 8: 1551.
<https://doi.org/10.3389/fmicb.2017.01551>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pearl2009" class="csl-entry">
```

Pearl, Judea. 2009. *Causality: Models, Reasoning, and Inference*. 2nd
ed. Cambridge University Press.
<https://doi.org/10.1017/CBO9780511803161>.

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
<div id="ref-Woodhams2016" class="csl-entry">
```

Woodhams, Douglas C., Molly Bletz, Jordan Kueneman, and Valerie
McKenzie. 2016. “Managing Amphibian Disease with Skin Microbiota.”
*Trends in Microbiology* 24 (3): 161–64.
<https://doi.org/10.1016/j.tim.2015.12.010>.

```@raw html
</div>
```

```@raw html
</div>
```
