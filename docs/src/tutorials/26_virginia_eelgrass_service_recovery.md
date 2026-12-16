# Virginia Coast Reserve Eelgrass Restoration: Clarity-Feedback Bistability and Ecosystem Service Recovery
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Clarity-Feedback Bistability and Marine Heatwave Fold
    Bifurcation](#clarity-feedback-bistability-and-marine-heatwave-fold-bifurcation)
  - [Longitudinal Causal Attribution, Cross-Bay Meta-Synthesis, and
    Adaptive
    POMDP](#longitudinal-causal-attribution-cross-bay-meta-synthesis-and-adaptive-pomdp)
  - [Sensitivity–VOI Priority Inversion and Restoration Decision
    Analysis](#sensitivityvoi-priority-inversion-and-restoration-decision-analysis)
- [Resilience Side-Effect Audit: Mapped Area vs Clarity Basin and Carbon
  Services](#resilience-side-effect-audit-mapped-area-vs-clarity-basin-and-carbon-services)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

The two-decade restoration of eelgrass (*Zostera marina*) in the
Virginia Coast Reserve (VCR)—spanning South, Cobb, Hog Island, and
Spider Crab Bays after the 1930s wasting-disease collapse—is among the
largest and best-documented marine habitat restorations worldwide (Orth
et al. 2020). Beginning in 1999, cumulative broadcast seeding of roughly
74.5 million seeds across only **213 ha** catalyzed positive
sediment-stabilization and water-clarity feedbacks (Scheffer et al.
2001, 2015) that spontaneously expanded restored meadows more than
16-fold to **3,612 ha** by 2018. Established canopies damp wave energy
and reduce suspended-sediment turbidity by roughly 46%, driving
accelerating sediment organic carbon (`0.36 t C ha^-1 yr^-1`) and
nitrogen (`0.032 t N ha^-1 yr^-1`) accumulation and supporting
multi-fold increases (`~4.2x`) in benthic invertebrate and finfish
biomass relative to bare flats (Orth et al. 2020).

Crucially, however, Orth et al. (2020) reveals four management and
inferential subtleties that simple hectare-counting dashboards miss:

1.  **Positive clarity-feedback bistability and marine heatwave tipping
    risk:** Because *Z. marina* in Virginia sits near its southern
    thermal margin, severe summer marine heatwaves (\>28–30 °C) can
    erode shoot density back toward the turbid-state fold bifurcation,
    where resuspension locks bare lagoons into a persistent degraded
    basin (Scheffer et al. 2001; Ashwin et al. 2012; Temmerman et al.
    2013).
2.  **Non-randomized longitudinal confounding:** VCR broadcast seeding
    was an operational management programme without randomized control
    bays, meaning concurrent regional water-quality or climatic
    improvements could inflate naive before/after attributions unless
    audited with multi-bay BACI contrasts and omitted-variable
    sensitivity bounds (Underwood 1994; Christie et al. 2019; Cinelli
    and Hazlett 2020; VanderWeele and Ding 2017).
3.  **Decoupling of mapped meadow area from mature ecosystem services:**
    Sediment carbon and nitrogen stocks exhibited a **~9-year maturation
    lag** after initial colonization (Orth et al. 2020), and cross-bay
    hydrodynamic exposure generated wide bay-to-bay variance (IntHout et
    al. 2016; Nakagawa and Santos 2012). Evaluating restoration purely
    on annual aerial meadow hectares creates a Blackwell-deficient proxy
    that hides thin, young, or heat-stressed meadows near the clarity
    tipping threshold.
4.  **Sequential adaptive seeding under partial observability:**
    Managers must decide annually whether to halt seeding, target
    sub-threshold patches, broadcast broadly, or gate seeding on
    water-clarity and benthic monitoring signals despite imperfect
    aerial observability (Runge et al. 2011; Canessa et al. 2015).

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit Case Study 26’s 13 literature
parameters (9 empirically measured VCR parameters, 2 meta-analytic
parameters, and 2 explicit `:knowledge_gap` parameters) paired with 4
structured `KnowledgeGap` records.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = virginia_eelgrass_service_recovery_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Virginia Coast Reserve parameters", prov.grade_counts[:empirical]],
        ["Meta-analytic parameters", prov.grade_counts[:meta_analysis]],
        ["Explicit :knowledge_gap parameters", prov.grade_counts[:knowledge_gap]],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                         | Count |
|:--------------------------------------------|------:|
| Total audited parameters                    |    13 |
| Empirical Virginia Coast Reserve parameters |     9 |
| Meta-analytic parameters                    |     2 |
| Explicit :knowledge_gap parameters          |     2 |
| Structured KnowledgeGap records             |     4 |

``` julia
print(evidence_table(spec; pandoc_citations = true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Initiation year of large-scale Zostera marina seed broadcasting in the Virginia Coast Reserve** (`restoration_start_year`) | 1999.0 \[1999.0, 2001.0\] | year | `:empirical` | `:epistemic` | Virginia Coast Reserve coastal lagoons (South Bay, Cobb Bay, Hog Island Bay, Spider Crab Bay) — Orth et al. (2020) document continuous broadcast seeding starting in 1999 (with large-scale expansion from 2001 onward). | (Orth et al. 2020) |
| **Restored Zostera marina meadow area achieved across VCR coastal bays** (`restored_meadow_area_ha`) | 3612.0 \[3200.0, 3900.0\] | ha | `:empirical` | `:aleatory` | Aerial mapping of restored Virginia Coast Reserve seagrass meadows — Orth et al. (2020) report expansion to 3,612 ha of restored eelgrass meadow by 2018 following natural recruitment beyond initial seeded plots. | (Orth et al. 2020) |
| **Cumulative directly seeded area triggering spontaneous landscape expansion** (`cumulative_seeded_area_ha`) | 213.0 \[180.0, 250.0\] | ha | `:empirical` | `:epistemic` | VCR broadcast seeding footprint (74.5 million seeds across ~213 ha) — Direct seed broadcasting over ~213 ha catalyzed a \>16-fold natural expansion to 3,612 ha once meadows crossed local sediment-stabilization thresholds (Orth et al. 2020). | (Orth et al. 2020) |
| **Fractional reduction in suspended-sediment turbidity inside established eelgrass meadows** (`turbidity_reduction_fraction`) | 0.46 \[0.28, 0.62\] | fraction | `:empirical` | `:mixed` | VCR water-quality monitoring inside restored meadows vs unvegetated bare bays — Dense eelgrass canopies baffle wave energy and stabilize bottom sediments, lowering turbidity and reinforcing light penetration via positive feedback (Orth et al. 2020; Scheffer et al. 2001). | (Orth et al. 2020; Scheffer et al. 2001) |
| **Mature restored eelgrass sediment organic carbon accumulation rate** (`sediment_carbon_accumulation_rate`) | 0.36 \[0.18, 0.62\] | t C ha^-1 yr^-1 | `:empirical` | `:mixed` | VCR South Bay chronosequence sediment cores (0-20 yr post-seeding) — Orth et al. (2020) measured accelerating blue-carbon storage in restored sediments once meadows matured past the ~9-year establishment phase. | (Orth et al. 2020) |
| **Mature restored eelgrass sediment nitrogen sequestration rate** (`sediment_nitrogen_accumulation_rate`) | 0.032 \[0.015, 0.058\] | t N ha^-1 yr^-1 | `:empirical` | `:mixed` | VCR sediment core nitrogen profiles across restored meadow age classes — Sediment nitrogen burial co-accumulated with organic carbon in mature eelgrass meadows, enhancing coastal nutrient retention (Orth et al. 2020). | (Orth et al. 2020) |
| **Multi-fold increase in invertebrate and finfish biomass in restored meadows vs bare flats** (`faunal_biomass_recovery_multiplier`) | 4.2 \[2.4, 7.5\] | fold-change | `:empirical` | `:aleatory` | VCR seine and benthic invertebrate surveys across restored vs unvegetated flats — Restored Zostera meadows supported multi-fold higher invertebrate and fish biomass and diversity than adjacent bare sediment flats (Orth et al. 2020). | (Orth et al. 2020) |
| **Time lag between initial meadow colonization and rapid sediment carbon/nitrogen sequestration** (`carbon_service_lag_years`) | 9.0 \[6.0, 12.0\] | years | `:empirical` | `:epistemic` | VCR chronosequence comparing aerial meadow area vs sediment C/N stocks — Orth et al. (2020) showed that sediment carbon and nitrogen pools remained modest during early colonization and surged roughly 9 years after seeding, decoupling area from service delivery. | (Orth et al. 2020) |
| **Critical relative seagrass cover threshold separating turbid-bare and clear-meadow basins** (`bistable_density_threshold`) | 0.28 \[0.16, 0.44\] | relative cover | `:meta_analysis` | `:epistemic` | Shallow coastal lagoon macrophyte–turbidity alternative stable state literature — Positive sediment-stabilization feedback creates a bistable Allee/clarity threshold below which resuspension traps lagoons in an unvegetated turbid state. | (Orth et al. 2020; Scheffer et al. 2001, 2015; Carpenter et al. 2001) |
| **Between-bay heterogeneity SD in log response ratio of restoration recovery** (`bay_trajectory_heterogeneity_tau`) | 0.28 \[0.12, 0.5\] | lnRR | `:meta_analysis` | `:mixed` | Cross-bay synthesis across South, Cobb, Hog Island, and Spider Crab Bays — Hydrodynamic exposure, fetch, and depth differences generate substantial cross-bay variability in meadow expansion speed and sediment carbon accumulation. | (Orth et al. 2020; IntHout et al. 2016; Nakagawa and Santos 2012) |
| **Relative annual operational cost index of seed harvesting and broadcast seeding per target block** (`seeding_effort_cost_index`) | 1.0 \[0.6, 1.6\] | cost index | `:empirical` | `:epistemic` | VCR mechanical/manual Zostera marina seed harvesting and broadcast programme — Broadcast seeding is dramatically cheaper per hectare than shoot transplantation, yet still competes with monitoring and heatwave-buffer budgets. | (Orth et al. 2020; Runge et al. 2011; Canessa et al. 2015) |
| **Fraction of longitudinal VCR recovery potentially attributable to concurrent regional water-quality or climate trends** (`unmeasured_water_quality_confounding`) | 0.22 \[0.04, 0.52\] | fraction | `:knowledge_gap` | `:epistemic` | Non-randomized longitudinal restoration outcome without randomized control bays (unmeasured) — Genuine causal-inference gap: VCR restoration was an operational management programme rather than a randomized trial, so unmeasured regional water-quality improvements or hydrodynamic shifts could confound naive pre/post attributions. | (Orth et al. 2020; Christie et al. 2019; Underwood 1994; Cinelli and Hazlett 2020) |
| **Future summer marine heatwave mortality pressure pushing Z. marina toward the turbid-state fold bifurcation** (`marine_heatwave_tipping_stress`) | 0.32 \[0.1, 0.65\] | stress index | `:knowledge_gap` | `:epistemic` | Mid-Atlantic summer \>28-30 degC thermal anomalies on restored VCR eelgrass (unmeasured future regime) — Genuine dynamical-resilience gap: Zostera marina sits near its southern thermal limit in Virginia; severe summer heatwaves can erode shoot density below the sediment-stabilization threshold and trigger hysteretic collapse. | (Orth et al. 2020; Scheffer et al. 2015; Ashwin et al. 2012; Temmerman et al. 2013) |

## Multi-Package Mechanistic Analysis

We execute `run_virginia_eelgrass_service_recovery(; seed = 2026)`,
coupling `DynamicalResilience`, `EcologicalCausalInference`,
`EcologicalMetaAnalysis`, `AdaptiveManagement`, `EcologicalSensitivity`,
`DecisionAnalysis`, and `audit_resilience_side_effects`.

``` julia
res = run_virginia_eelgrass_service_recovery(; seed = 2026)
dyn = res.stages.dynamical_resilience
cau = res.stages.causal_longitudinal
met = res.stages.meta_synthesis
adp = res.stages.adaptive_seeding
sens = res.stages.sensitivity
dec = res.stages.decision
aud = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / policy benchmark"],
    [
        ["Restored VCR meadow area (seeded -> total)", res.metrics[:restored_meadow_area_ha], "$(fmt(res.metrics[:seeded_to_restored_expansion_ratio]; digits=1))x expansion from 213 ha seeded (Orth 2020)"],
        ["Bistable clarity attractors (baseline)", res.metrics[:potential_n_attractors_baseline], "Alternative bare-turbid vs clear-meadow basins"],
        ["Clear-meadow barrier (baseline -> heatwave)", res.metrics[:potential_barrier_heatwave], "Shrinks from $(fmt(res.metrics[:potential_barrier_baseline]; digits=4)) to $(fmt(res.metrics[:potential_barrier_heatwave]; digits=4))"],
        ["Heatwave fold-bifurcation stress threshold", res.metrics[:fold_heatwave_stress_threshold], "Collapse of clear-water meadow branch"],
        ["Naive pre/post vs MBACI causal ATT", res.metrics[:causal_mbaci_att], "MBACI $(fmt(res.metrics[:causal_mbaci_att]; digits=3)) (SE $(fmt(res.metrics[:causal_mbaci_se]; digits=3))) vs naive $(fmt(res.metrics[:causal_naive_prepost_diff]; digits=3))"],
        ["Confounding robustness (OVB RV_q / E-value)", res.metrics[:causal_ovb_rv_q], "RV_q = $(fmt(res.metrics[:causal_ovb_rv_q]; digits=3)), E-value = $(fmt(res.metrics[:causal_e_value_point]; digits=2))"],
        ["Cross-bay REML+HKSJ grand mean (lnRR)", res.metrics[:meta_grand_mean_lnrr], "95% HTS PI [$(fmt(res.metrics[:meta_pi_lower]; digits=3)), $(fmt(res.metrics[:meta_pi_upper]; digits=3))], tau^2 = $(fmt(res.metrics[:meta_tau2]; digits=3))"],
        ["Adaptive seeding POMDP (QMDP / PBVI value)", res.metrics[:pomdp_pbvi_value], "QMDP = $(fmt(res.metrics[:pomdp_qmdp_value]; digits=1)), PBVI = $(fmt(res.metrics[:pomdp_pbvi_value]; digits=1)), action `$(adp.pbvi_action)`"],
        ["Sensitivity-VOI priority inversion", res.metrics[:sensitivity_has_priority_inversion], "Storm noise S1 = $(fmt(res.metrics[:sensitivity_sobol_s1_storm]; digits=3)) vs heatwave S_T = $(fmt(res.metrics[:sensitivity_sobol_st_heatwave]; digits=3))"],
        ["Recommended restoration strategy (MEU)", res.metrics[:expected_utility_recommended], "`$(res.recommended_action)` (+$(fmt(res.metrics[:expected_gain_over_baseline]; digits=2)) vs stop seeding)"],
    ];
    digits = 3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / policy benchmark |
|:---|---:|---:|
| Restored VCR meadow area (seeded -\> total) | 3612.0 | 17x expansion from 213 ha seeded (Orth 2020) |
| Bistable clarity attractors (baseline) | 2.0 | Alternative bare-turbid vs clear-meadow basins |
| Clear-meadow barrier (baseline -\> heatwave) | 0.031 | Shrinks from 0.0803 to 0.0307 |
| Heatwave fold-bifurcation stress threshold | 0.582 | Collapse of clear-water meadow branch |
| Naive pre/post vs MBACI causal ATT | 0.871 | MBACI 0.871 (SE 0.044) vs naive 1.133 |
| Confounding robustness (OVB RV_q / E-value) | 0.976 | RV_q = 0.976, E-value = 7.91 |
| Cross-bay REML+HKSJ grand mean (lnRR) | 0.613 | 95% HTS PI \[-0.134, 1.359\], tau^2 = 0.082 |
| Adaptive seeding POMDP (QMDP / PBVI value) | 427.453 | QMDP = 444.2, PBVI = 427.5, action `targeted_threshold_seeding` |
| Sensitivity-VOI priority inversion | 1.0 | Storm noise S1 = 0.937 vs heatwave S_T = 0.007 |
| Recommended restoration strategy (MEU) | 81.773 | `targeted_threshold_seeding` (+20.43 vs stop seeding) |

### Clarity-Feedback Bistability and Marine Heatwave Fold Bifurcation

In `DynamicalResilience`, the 1D seagrass–turbidity model captures the
positive sediment-stabilization feedback $S^2 / (S^2 + h^2)$ documented
across the VCR bays (Orth et al. 2020; Scheffer et al. 2001). Under
baseline thermal mortality ($m_{\text{heat}} = 0.14$), the exact
potential landscape $U(S)$ (`potential_1d`) exhibits **2 stable
attractors**—an unvegetated turbid bare state and a dense clear-water
meadow—protected by a Freidlin–Wentzell escape barrier of 0.0803
(Kramers escape time 1000000000 yr). Elevating summer marine heatwave
mortality to $m_{\text{heat}} = 0.34$ collapses the clear-meadow
potential barrier to **0.0307** (Kramers escape time 132942 yr), eroding
basin stability well before standing cover visually vanishes (Scheffer
et al. 2015; Menck et al. 2013). Natural-parameter continuation
(`resilience_along`) along heatwave mortality identifies a sharp **fold
bifurcation at $m_{\text{heat}} =$ 0.582**, beyond which the clear-water
meadow attractor disappears and lagoons tip hysteretically back to
turbid bare flats.

``` julia
pot_b = dyn.pot_base
pot_h = dyn.pot_heat
cont = dyn.cont_heat

p1 = plot(pot_b.x, pot_b.U;
          label = "Baseline (m_heat=0.14, dV=$(fmt(dyn.barrier_base; digits=3)))",
          color = "#0072B2", lw = 2.5,
          xlabel = "Relative eelgrass cover S", ylabel = "Potential U(S)",
          title = "Clarity-feedback potential landscape", legend = :topright)
plot!(p1, pot_h.x, pot_h.U;
      label = "Heatwave (m_heat=0.34, dV=$(fmt(dyn.barrier_heat; digits=3)))",
      color = "#D55E00", lw = 2.5)
scatter!(p1, [a.x for a in pot_b.attractors], [a.U for a in pot_b.attractors];
         color = "#0072B2", ms = 5.5, label = "Baseline attractors")
if !isempty(pot_b.saddles)
    scatter!(p1, [s.x for s in pot_b.saddles], [s.U for s in pot_b.saddles];
             color = "#E69F00", marker = :xcross, ms = 7, lw = 2.2,
             label = "Baseline saddle ($(fmt(pot_b.saddles[1].x; digits=2)))")
end

eq_s = [e[1] for e in cont.equilibrium]
stab_mask = cont.stable
p2 = plot(cont.parameter[stab_mask], eq_s[stab_mask];
          label = "Clear-water meadow branch", color = "#009E73", lw = 2.8,
          xlabel = "Marine heatwave mortality stress (m_heat)",
          ylabel = "Equilibrium eelgrass cover S*",
          title = "Fold bifurcation at m_heat = $(fmt(dyn.fold_heat_est; digits=3))",
          xlims = (0.04, 0.66), ylims = (0.0, 1.0), legend = :bottomleft)
vline!(p2, [dyn.fold_heat_est]; color = "#D55E00", ls = :dash, lw = 2.0,
       label = "Fold tipping point ($(fmt(dyn.fold_heat_est; digits=3)))")
hline!(p2, [parameter_value(spec, :bistable_density_threshold)];
       color = "#CC79A7", ls = :dot, lw = 1.8, label = "Clarity threshold (0.28)")

fig1 = plot(p1, p2; layout = (1, 2), size = (960, 400),
            left_margin = 6Plots.mm, right_margin = 4Plots.mm, bottom_margin = 7Plots.mm, top_margin = 3Plots.mm)
png_figure(fig1)
```

```@raw html
<div id="fig-vcr-bistability-fold">
```

<img
src="26_virginia_eelgrass_service_recovery_files/figure-commonmark/fig-vcr-bistability-fold-output-1.png"
data-fig-alt="Two-panel figure. Left panel shows two potential curves over relative eelgrass cover S from 0 to 1, where baseline has a deep clear-water meadow well and marine heatwave stress flattens the barrier dramatically. Right panel shows equilibrium eelgrass cover along heatwave stress decreasing smoothly until a vertical dashed fold bifurcation threshold where the upper clear-meadow branch terminates."
alt="Two-panel figure. Left panel shows two potential curves over relative eelgrass cover S from 0 to 1, where baseline has a deep clear-water meadow well and marine heatwave stress flattens the barrier dramatically. Right panel shows equilibrium eelgrass cover along heatwave stress decreasing smoothly until a vertical dashed fold bifurcation threshold where the upper clear-meadow branch terminates."
width="1920" height="800" />

Figure 1: Left: Exact 1D seagrass-turbidity potential landscapes U(S)
under baseline mortality (m_heat = 0.14, deep clear-meadow well) versus
marine heatwave stress (m_heat = 0.34, eroded escape barrier) from
DynamicalResilience.potential_1d. Right: Natural-parameter continuation
of the clear-water meadow equilibrium along heatwave mortality stress
(DynamicalResilience.resilience_along), showing the fold bifurcation
tipping point where the clear-water state collapses into the turbid bare
lagoon basin.

```@raw html
</div>
```

### Longitudinal Causal Attribution, Cross-Bay Meta-Synthesis, and Adaptive POMDP

Because VCR seeding proceeded without randomized control bays,
`EcologicalCausalInference` explicitly separates seeding effects from
concurrent regional water-quality improvement. Across the 12-subbasin ×
10-period longitudinal panel, naive before/after comparison on seeded
bays alone inflates the apparent service gain to 1.133, whereas two-way
fixed-effects `fit_mbaci` with CR2 wild cluster bootstrap isolates the
true seeding ATT at **0.871** (`SE =` 0.044; Underwood (1994); Christie
et al. (2019)). Omitted-variable sensitivity confirms substantial
robustness to residual confounding: Cinelli–Hazlett $RV_q =$ 0.976
(Cinelli and Hazlett 2020) and VanderWeele–Ding E-value = 7.91
(VanderWeele and Ding 2017).

Synthesizing habitat/clarity and lagged carbon/faunal trajectories
across South, Cobb, Hog Island, and Spider Crab Bays
(`EcologicalMetaAnalysis`; Hedges et al. (1999)) yields a strongly
positive REML+HKSJ grand mean of $\ln\mathrm{RR} =$ **0.613** (95% CI
\[0.361, 0.864\]). Yet cross-bay hydrodynamic and lag heterogeneity
($\tau^2 =$ 0.082) widens the 95% Higgins–Thompson–Spiegelhalter **site
prediction interval** to **\[-0.134, 1.359\]** (IntHout et al. 2016;
Nakagawa and Santos 2012), warning managers that new coastal bays cannot
be guaranteed South-Bay-scale carbon recovery from fixed low-density
prescriptions.

Under partial aerial observability (`AdaptiveManagement`), the
four-state sequential seeding POMDP (`:bare_turbid`,
`:patchy_subthreshold`, `:expanding_meadow`, `:mature_clear_meadow`)
quantifies the cost of confusing young aerial meadow area with mature
sediment-stabilized carbon meadows: QMDP optimistic value (444.2)
exceeds the finite-belief PBVI optimum (427.5, 12-year simulated
discounted return 338.6), with PBVI prescribing
**:targeted_threshold_seeding** from the initial mixed belief state.

### Sensitivity–VOI Priority Inversion and Restoration Decision Analysis

In `EcologicalSensitivity`, storm-driven inter-annual turbidity noise
dominates outcome variance ($S_1 =$ 0.937) yet triggers a strict
**sensitivity–VOI priority inversion** (`has_priority_inversion =` true,
Kendall $\tau =$ -0.333): epistemic uncertainty over marine heatwave
tipping stress ($S_T =$ 0.007), the bistable density threshold, and
longitudinal water-quality confounding govern which restoration policy
wins (Saltelli et al. 2010; Strong et al. 2014).

Across the 4-strategy × 8-state `DecisionAnalysis` table, strategies
separate cleanly by coastal service value versus short-term mapped-area
KPIs:

``` julia
pt_srv = dec.payoff_service
act_labels = [
    "Stop seeding (passive expansion)",
    "Targeted threshold seeding",
    "Broad annual seed broadcasting",
    "Adaptive clarity-gated seeding",
]
rows_dec = [
    [
        act_labels[i],
        dec.meu_res.scores[i],
        dec.gamma_res.scores[i],
        dec.regret_res.scores[i],
        aud.expected_observable_by_action[pt_srv.actions[i]],
    ] for i in eachindex(pt_srv.actions)
]
md_table(
    ["Restoration strategy", "MEU (services)", "Gamma-Maximin", "Minimax Regret", "Mapped-area KPI E[Q]"],
    rows_dec;
    digits = 2,
)
```

| Restoration strategy | MEU (services) | Gamma-Maximin | Minimax Regret | Mapped-area KPI E\[Q\] |
|:---|---:|---:|---:|---:|
| Stop seeding (passive expansion) | 61.35 | 55.53 | 39.52 | 86.68 |
| Targeted threshold seeding | 81.77 | 76.49 | 11.99 | 87.55 |
| Broad annual seed broadcasting | 74.32 | 68.77 | 16.33 | 93.6 |
| Adaptive clarity-gated seeding | 80.29 | 79.31 | 13.16 | 84.51 |

Under the baseline prior, **:targeted_threshold_seeding** achieves the
highest expected ecosystem-service utility (`MEU =` 81.77, gain over
stopping seeding =
`+{julia} fmt(res.metrics[:expected_gain_over_baseline]; digits=2)`).
Total $\mathrm{EVPI} =$ 3.64 (credal Gamma-Maximin robust EVPI = 2.72,
envelope \[1.9, 4.29\]), driven by
$\mathrm{EVPPI}_{\text{heatwave stress}} =$ 3.64,
$\mathrm{EVPPI}_{\text{bistable threshold}} =$ 0.6, and
$\mathrm{EVPPI}_{\text{WQ confounding}} =$ 0.07. Deploying integrated
water-clarity, bottom-thermal, and sediment-core monitoring delivers
$\mathrm{EVSI} =$ 2.84 and positive net benefit $\mathrm{ENBS} =$ 1.94
(Runge et al. 2011; Canessa et al. 2015).

``` julia
es = met.es_vcr
k = length(es.yi)
ses = sqrt.(es.vi)
ci_lo = es.yi .- 1.96 .* ses
ci_hi = es.yi .+ 1.96 .* ses
bay_short = [
    "South: Clarity", "Cobb: Clarity", "Hog Isl.: Clarity", "Spider C.: Clarity",
    "South: C/Fauna", "Cobb: C/Fauna", "Hog Isl.: C/Fauna", "Spider C.: C/Fauna",
]
y_pos = collect(k:-1:1) .+ 2.2

p1 = plot(;
    yticks = (vcat(y_pos, [1.4, 0.5]), vcat(bay_short, ["REML+HKSJ CI", "95% HTS PI"])),
    ytickfontsize = 8, xlabel = "Log response ratio (lnRR)",
    title = "Cross-bay & service heterogeneity",
    xlims = (-0.45, 1.45), ylims = (-0.1, k + 3.0), legend = false,
)
vline!(p1, [0.0]; color = "#333333", ls = :dash, lw = 1.1)
hline!(p1, [2.05]; color = "#999999", ls = :dot, lw = 1.0)
for i in 1:k
    col = i <= 4 ? "#0072B2" : "#009E73"
    plot!(p1, [ci_lo[i], ci_hi[i]], [y_pos[i], y_pos[i]]; color = col, lw = 2.0)
    scatter!(p1, [es.yi[i]], [y_pos[i]]; color = col, ms = 4.5)
end
plot!(p1, [met.meta_vcr.ci_lower, met.meta_vcr.ci_upper], [1.4, 1.4]; color = "#CC79A7", lw = 4.2)
scatter!(p1, [met.meta_vcr.mu], [1.4]; color = "#CC79A7", marker = :diamond, ms = 5.5)
plot!(p1, [met.pi_vcr.lower, met.pi_vcr.upper], [0.5, 0.5]; color = "#D55E00", lw = 3.0)
scatter!(p1, [met.pi_vcr.estimate], [0.5]; color = "#D55E00", marker = :square, ms = 4.8)

voi_labs = ["EVPI", "EVPPI\nheatwave", "EVPPI\nthreshold", "EVPPI\nWQ conf.", "EVSI\nclarity", "ENBS\nclarity", "Robust\nEVPI"]
voi_v = [
    voi[:evpi],
    voi[:evppi_heatwave_stress],
    voi[:evppi_bistable_threshold],
    voi[:evppi_water_quality_confounding],
    voi[:evsi_clarity_thermal_sediment],
    voi[:enbs_clarity_thermal_sediment],
    voi[:robust_evpi_gamma_maximin],
]
voi_c = ["#0072B2", "#D55E00", "#E69F00", "#CC79A7", "#009E73", "#56B4E9", "#0072B2"]
y_hi = maximum(voi_v) * 1.18 + 0.6
y_lo = min(0.0, minimum(voi_v) - 0.5)

p2 = bar(1:length(voi_v), voi_v;
         xticks = (1:length(voi_v), voi_labs), color = voi_c, legend = false,
         ylabel = "Decision value (utility units)",
         title = "Eelgrass VOI & clarity-array ENBS",
         ylims = (y_lo, y_hi), bar_width = 0.6, xtickfontsize = 8)
hline!(p2, [0.0]; color = "#333333", lw = 0.9)
for (i, v) in enumerate(voi_v)
    annotate!(p2, i, v + (v >= 0 ? 0.04 * y_hi : -0.05 * y_hi), text(fmt(v; digits = 2), 8, :center))
end

fig2 = plot(p1, p2; layout = (1, 2), size = (960, 410),
            left_margin = 6Plots.mm, right_margin = 4Plots.mm, bottom_margin = 8Plots.mm, top_margin = 3Plots.mm)
png_figure(fig2)
```

```@raw html
<div id="fig-vcr-meta-voi">
```

<img
src="26_virginia_eelgrass_service_recovery_files/figure-commonmark/fig-vcr-meta-voi-output-1.png"
data-fig-alt="Two-panel figure. Left panel is a forest plot of eight bay-service log response ratios with 95 percent confidence intervals plus bottom summary bars for REML plus HKSJ grand mean and a much wider 95 percent site prediction interval. Right panel is a bar chart showing EVPI, three EVPPI bars for heatwave stress, bistable threshold, and water-quality confounding, active monitoring EVSI and ENBS, and robust EVPI."
alt="Two-panel figure. Left panel is a forest plot of eight bay-service log response ratios with 95 percent confidence intervals plus bottom summary bars for REML plus HKSJ grand mean and a much wider 95 percent site prediction interval. Right panel is a bar chart showing EVPI, three EVPPI bars for heatwave stress, bistable threshold, and water-quality confounding, active monitoring EVSI and ENBS, and robust EVPI."
width="1920" height="820" />

Figure 2: Left: Cross-bay and multi-service forest plot (escalc(:lnRR))
across South, Cobb, Hog Island, and Spider Crab Bays separating
Habitat/Clarity from lagged Carbon/Fauna responses, contrasting the
narrow REML+HKSJ grand-mean 95% CI against the wide 95% HTS site
prediction interval. Right: Value-of-information decomposition over the
8-state restoration problem comparing EVPI, per-axis EVPPI, active
clarity/thermal/sediment-core EVSI and ENBS, and credal robust EVPI.

```@raw html
</div>
```

## Resilience Side-Effect Audit: Mapped Area vs Clarity Basin and Carbon Services

Optimizing the short-term observable aerial-mapping KPI
(`:mapped_area_kpi`) selects **:broad_annual_seed_broadcasting**
(`E[Q_area] =` 93.6), triggering **:guardrail_shortfall**
(`coerced_resilience_detected =` true) because maximizing mapped
hectares fails Safe Minimum Standard guardrails (Bishop 1978; Rist et
al. 2014) on latent `:clarity_basin_margin` (threshold `0.78`,
confidence `0.75`) and `:carbon_faunal_service_floor` (threshold `0.76`,
confidence `0.75`). Enforcing both guardrails shifts the optimal pure
strategy to **:targeted_threshold_seeding** at an explicit observable
area-KPI shadow cost of **3.26** (mixed) / **6.04** (pure).
Simultaneously, the proxy audit proves that passive annual aerial area
mapping (`:aerial_area_mapping_only`) is a **strict Blackwell garbling**
(`is_garbling_of_reference =` true, Blackwell deficiency $\delta =$
0.694) of integrated water-clarity, bottom-thermal, and benthic
sediment-core monitoring.

``` julia
println(resilience_audit_table(aud; digits = 3))
```

| Action | E\[mapped_area_kpi\] | E\[clarity_basin_margin\] | P(clarity_basin_margin \>= 0.78) | E\[carbon_faunal_service_floor\] | P(carbon_faunal_service_floor \>= 0.76) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `stop_seeding_passive_expansion` | 86.675 | 0.592 | 0.0 (breach) | 0.58 | 0.0 (breach) | 0.0 |
| `targeted_threshold_seeding` (guardrailed-pure, Pareto) | 87.554 | 0.919 | 1.0 | 0.875 | 0.921 | 0.539 |
| `broad_annual_seed_broadcasting` (naive, Pareto) | 93.597 | 0.919 | 1.0 | 0.773 | 0.55 (breach) | 0.461 |
| `adaptive_clarity_gated_seeding` (Pareto) | 84.513 | 0.96 | 1.0 | 0.95 | 1.0 | 0.0 |

## Explicit Knowledge Gaps

Four high- and medium-priority uncertainties govern long-term
persistence of restored VCR meadows and transferability of broadcast
seeding to new temperate coastal lagoons.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_longitudinal_confounding` | `unmeasured_water_quality_confounding` | `:structural` | `:epistemic` | `:high` | 2.0 | VCR eelgrass recovery is a non-randomized longitudinal management outcome where concurrent regional water-quality or climate shifts could confound pre/post attributions. | Over-attributing passive regional clarity improvements to broadcast seeding can misallocate future seeding effort into hydrodynamically unsuitable bays. | Longitudinal MBACI estimation paired with Cinelli-Hazlett ovb_sensitivity and VanderWeele-Ding e_value in EcologicalCausalInference.jl. | Multi-bay stratified BACI monitoring with paired unseeded hydrodynamic reference flats and continuous turbidity/nutrient logging. |
| `gap_heatwave_clarity_tipping` | `marine_heatwave_tipping_stress` | `:parametric` | `:epistemic` | `:high` | 2.4 | Exact marine-heatwave thermal mortality threshold that destroys the clear-water eelgrass attractor and triggers hysteretic collapse back to a turbid bare state is uncertain. | Stopping seeding prematurely leaves newly expanded meadows near the fold bifurcation vulnerable to irreversible post-heatwave turbidity lock-in. | 1D bistable seagrass-turbidity potential landscape (potential_1d) and fold continuation (resilience_along) in DynamicalResilience.jl coupled into DecisionAnalysis VOI. | Continuous bottom-water thermal/PAR sensor arrays paired with post-heatwave shoot-density and sediment-resuspension pulse-recovery transects. |
| `gap_area_vs_service_proxy_lag` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 1.9 | Annual aerial meadow-area mapping is a lagging, Blackwell-deficient proxy for mature sediment carbon sequestration, faunal biomass, and proximity to the clarity fold threshold. | Evaluating restoration solely on mapped hectares hides thin, young, or heat-stressed meadows that have not yet secured sediment carbon or clarity-basin stability. | Imperfect-observation POMDP in AdaptiveManagement.jl and Blackwell deficiency / garbling audit in audit_resilience_side_effects. | Integrated monitoring combining aerial mapping with benthic sediment-core C/N chronosequences, water-clarity sensors, and faunal seine surveys. |
| `gap_bay_transfer_heterogeneity` | `bay_trajectory_heterogeneity_tau` | `:parametric` | `:epistemic` | `:medium` | 2.1 | Substantial cross-bay heterogeneity in sediment-stabilization speed and carbon accumulation limits transferability of South Bay trajectories to untested coastal lagoons. | High prediction-interval width means new coastal bays may fail to cross the clarity threshold under fixed low-density seeding prescriptions. | REML + HKSJ meta-analysis and Higgins-Thompson-Spiegelhalter prediction interval in EcologicalMetaAnalysis.jl. | Cross-bay multi-lagoon pilot seeding blocks stratified by fetch, depth, and baseline suspended-sediment regime. |

## Reproducibility Boundary

To distinguish published empirical endpoints from new mechanistic and
decision-analytic extensions:

- **Directly grounded in Orth et al. (2020) (Virginia Coast Reserve
  empirical endpoints):** Restoration initiation year (`1999`),
  cumulative broadcast-seeded footprint (`~213 ha`, 74.5 million seeds),
  expanded restored meadow extent (`3,612 ha`, \>16-fold expansion),
  turbidity reduction inside meadows (`~46%`), mature sediment organic
  carbon (`0.36 t C ha^-1 yr^-1`) and nitrogen (`0.032 t N ha^-1 yr^-1`)
  accumulation rates, ~9-year carbon/nitrogen service maturation lag,
  multi-fold invertebrate and finfish biomass recovery (`~4.2x`), and
  the non-randomized longitudinal structure of the four-bay restoration
  programme.
- **Mechanistic and decision-analytic extensions introduced here:** The
  1D seagrass–turbidity ODE and fold continuation
  (`DynamicalResilience`), the simulated 12-subbasin × 10-year MBACI
  confounding benchmark, the 8-record cross-bay meta-analytic synthesis,
  the 4-state adaptive seeding POMDP, the Sobol-vs-VOI sensitivity
  comparison, the 4-strategy × 8-state payoff/guardrail tables, and the
  Blackwell garbling audit of aerial area mapping are stylized,
  reproducible extensions calibrated to Orth et al. (2020) rather than
  raw VCR monitoring data.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-Ashwin2012Tipping" class="csl-entry">
```

Ashwin, Peter, Sebastian Wieczorek, Renato Vitolo, and Peter Cox. 2012.
“Tipping Points in Open Systems: Bifurcation, Noise-Induced and
Rate-Dependent Examples in the Climate System.” *Philosophical
Transactions of the Royal Society A: Mathematical, Physical and
Engineering Sciences* 370 (1962): 1166–84.
<https://doi.org/10.1098/rsta.2011.0306>.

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
<div id="ref-Carpenter2001" class="csl-entry">
```

Carpenter, Stephen, Brian Walker, J. Marty Anderies, and Nick Abel.
2001. “From Metaphor to Measurement: Resilience of What to What?”
*Ecosystems* 4 (8): 765–81. <https://doi.org/10.1007/s10021-001-0045-9>.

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
<div id="ref-Menck2013BasinStability" class="csl-entry">
```

Menck, Peter J., Jobst Heitzig, Norbert Marwan, and Jürgen Kurths. 2013.
“How Basin Stability Complements the Linear-Stability Paradigm.” *Nature
Physics* 9 (2): 89–92. <https://doi.org/10.1038/nphys2516>.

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
<div id="ref-Orth2020" class="csl-entry">
```

Orth, Robert J., Jonathan S. Lefcheck, Karen S. McGlathery, et al. 2020.
“Restoration of Seagrass Habitat Leads to Rapid Recovery of Coastal
Ecosystem Services.” *Science Advances* 6 (41): eabc6434.
<https://doi.org/10.1126/sciadv.abc6434>.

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
<div id="ref-Scheffer2015" class="csl-entry">
```

Scheffer, Marten, Stephen R. Carpenter, Vasilis Dakos, and Egbert H. van
Nes. 2015. “Generic Indicators of Ecological Resilience: Inferring the
Chance of a Critical Transition.” *Annual Review of Ecology, Evolution,
and Systematics* 46: 145–67.
<https://doi.org/10.1146/annurev-ecolsys-112414-054242>.

```@raw html
</div>
```

```@raw html
<div id="ref-Scheffer2001" class="csl-entry">
```

Scheffer, Marten, Steve Carpenter, Jonathan A. Foley, Carl Folke, and
Brian Walker. 2001. “Catastrophic Shifts in Ecosystems.” *Nature* 413
(6856): 591–96. <https://doi.org/10.1038/35098000>.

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
<div id="ref-Temmerman2013" class="csl-entry">
```

Temmerman, Stijn, Patrick Meire, Tjeerd J. Bouma, Peter M. J. Herman,
Tom Ysebaert, and Huib J. De Vriend. 2013. “Ecosystem-Based Coastal
Defence in the Face of Global Change.” *Nature* 504 (7478): 79–83.
<https://doi.org/10.1038/nature12859>.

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
