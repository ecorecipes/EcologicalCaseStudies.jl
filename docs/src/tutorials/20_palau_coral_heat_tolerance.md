# Palau Acropora digitifera Coral Heat Tolerance: Empirical Assay Variation vs. Assisted Selection Uncertainty
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Observed Assay Variation vs. Quantitative-Genetic Attenuation and
    Refuge
    Design](#observed-assay-variation-vs-quantitative-genetic-attenuation-and-refuge-design)
  - [Outplant Field Validation, Sensitivity-vs-VOI Inversion, and
    Tank-KPI
    Coercion](#outplant-field-validation-sensitivity-vs-voi-inversion-and-tank-kpi-coercion)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

Escalating marine heatwaves threaten the persistence of tropical
reef-building corals, motivating intense interest in assisted evolution
and selective breeding of naturally heat-tolerant wild colonies. On
outer reef slopes of Palau, Humanes et al. (2022) conducted a
standardized **30-day experimental heatwave assay** across wild
*Acropora digitifera* colonies, demonstrating substantial
within-population phenotypic variation in bleaching resistance: the
**most heat-tolerant 10% of colonies required approximately twice the
cumulative heat dosage (Degree Heating Weeks, DHW) to bleach** compared
with the least-tolerant 10% (`10.8` vs. `5.4` °C-weeks around a median
of `8.0` °C-weeks). Under moderate climate warming trajectories,
realizing top-decile thermal tolerance across a reef population could
delay annual severe bleaching by roughly one to two decades (Humanes et
al. 2022; Bürger and Lynch 1995).

Yet Humanes et al. (2022) explicitly caution against conflating
**observed within-population assay variation** with guaranteed
multi-generational reef rescue. Four unresolved quantitative-genetic and
ecological uncertainties stand between a 30-day tank assay and
operational reef restoration:

1.  **Realized wild narrow-sense heritability ($h^2$):** Tank assay
    phenotypes combine host additive genetic effects, Symbiodiniaceae
    communities, and colony microhabitat acclimation (Kruuk 2004); low
    host $h^2$ sharply shrinks multi-generational genetic gain.
2.  **Bulmer variance erosion and assay-to-reef $G \times E$ transfer
    ($r_G$):** Intense top-10% truncation selection erodes additive
    genetic variance via gametic-phase disequilibrium (Bulmer 1971),
    while acute 30-day tank assays exclude interacting wild stressors
    such as high UV irradiance, storms, and coral disease (Falconer
    1952; Aitken and Whitlock 2013).
3.  **Antagonistic life-history trade-offs:** Selecting strictly on
    acute bleaching resistance can drive correlated declines in
    reproductive fecundity, calcification, or disease resistance unless
    constrained via a Kempthorne–Nordskog restricted selection index
    (Kempthorne and Nordskog 1959).
4.  **Ryman–Laikre genetic diversity dilution:** Propagating outplants
    exclusively from a narrow top-10% broodstock ($N_{e,c} \approx 18$
    against wild $N_{e,w} \approx 240$) erodes reef-wide effective
    population size unless buffered by diverse donor pools and wild
    refuge splits (Ryman and Laikre 1991; Frankham et al. 2011; Christie
    et al. 2012).

Case Study 20 (`:palau_coral_heat_tolerance`, category `:published`)
couples `AssistedAdaptationDesign`, `EcologicalCausalInference`,
`EcologicalSensitivity`, `DecisionAnalysis`, and
`audit_resilience_side_effects` to separate the empirical Palau assay
distribution cleanly from conditional breeding projections and research
Value of Information.

## Evidence Base and Parameter Provenance

We load the vignette helpers and inspect Case Study 20’s audited
evidence ledger, distinguishing directly measured Palau assay metrics
from proxy parameters and explicit knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = palau_coral_heat_tolerance_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Palau assay parameters", get(prov.grade_counts, :empirical, 0)],
        ["Meta-analytic / CMIP trend parameters", get(prov.grade_counts, :meta_analysis, 0)],
        ["Proxy-taxon parameters", get(prov.grade_counts, :proxy_taxon, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                   | Count |
|:--------------------------------------|------:|
| Total audited parameters              |    13 |
| Empirical Palau assay parameters      |     7 |
| Meta-analytic / CMIP trend parameters |     1 |
| Proxy-taxon parameters                |     2 |
| Explicit :knowledge_gap parameters    |     3 |
| Structured KnowledgeGap records       |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Duration of Palau experimental coral heatwave assay** (`palau_assay_duration_days`) | 30.0 \[28.0, 35.0\] | days | `:empirical` | `:aleatory` | Palau outer-reef Acropora digitifera controlled tank heatwave assay (Humanes2022) — Standardized 30-day ramped experimental heat stress exposing wild coral colony fragments to accumulating Degree Heating Weeks (DHW). | (Humanes et al. 2022) |
| **Heat-dosage (DHW) ratio required to bleach top-10% vs. bottom-10% wild colonies** (`palau_top10_vs_bottom10_dhw_ratio`) | 2.0 \[1.8, 2.3\] | dimensionless | `:empirical` | `:aleatory` | Palau Acropora digitifera within-population assay tolerance distribution (Humanes2022) — The most heat-tolerant 10% of wild colonies required approximately twice the cumulative heat dosage (DHW) to bleach compared with the least-tolerant 10%. | (Humanes et al. 2022) |
| **Observed assay bleaching heat dosage for least heat-tolerant 10% of colonies** (`palau_bottom10_dhw_threshold`) | 5.4 \[4.2, 6.5\] | degC-weeks | `:empirical` | `:aleatory` | Palau Acropora digitifera 30-day experimental heatwave assay (Humanes2022) — Lower decile of wild phenotypic bleaching thresholds measured in controlled tank assays. | (Humanes et al. 2022) |
| **Observed median assay bleaching heat dosage across wild colonies** (`palau_median_dhw_threshold`) | 8.0 \[7.0, 9.2\] | degC-weeks | `:empirical` | `:aleatory` | Palau Acropora digitifera 30-day experimental heatwave assay (Humanes2022) — Population median cumulative heat exposure required to induce severe bleaching in wild colonies. | (Humanes et al. 2022) |
| **Observed assay bleaching heat dosage for most heat-tolerant 10% of colonies** (`palau_top10_dhw_threshold`) | 10.8 \[9.5, 12.5\] | degC-weeks | `:empirical` | `:aleatory` | Palau Acropora digitifera 30-day experimental heatwave assay (Humanes2022) — Upper decile of wild phenotypic tolerance (~2x the bottom-10% dosage), representing candidate extreme selective-breeding donors. | (Humanes et al. 2022) |
| **Observed within-population phenotypic SD of DHW bleaching tolerance** (`palau_assay_phenotypic_sd_dhw`) | 1.75 \[1.3, 2.3\] | degC-weeks | `:empirical` | `:mixed` | Palau Acropora digitifera 30-day assay phenotypic dispersion (Humanes2022) — Captures total phenotypic variance combining host genetics, Symbiodiniaceae community, and colony microhabitat history. | (Humanes et al. 2022) |
| **Scenario-projected delay in annual severe bleaching if top-decile tolerance is realized** (`palau_projected_bleaching_delay_yr`) | 15.0 \[8.0, 22.0\] | yr | `:proxy_taxon` | `:mixed` | Scenario projection from Palau CMIP warming pathways conditional on heritable response — Conditional projection (not directly measured in field): depends strongly on climate emissions scenario and realized additive genetic response. *(transfer bias: Scenario bleaching delay vanishes rapidly if realized wild heritability or G x E field transfer is low.)* | (Humanes et al. 2022; Bürger and Lynch 1995) |
| **Local wild Acropora digitifera effective population size (N_e)** (`palau_wild_donor_pool_ne`) | 240.0 \[120.0, 400.0\] | colonies | `:proxy_taxon` | `:epistemic` | Reef-scale broadcast-spawning coral effective population size proxy — Baseline wild genetic reservoir buffering against Ryman-Laikre supportive-breeding dilution. | (Humanes et al. 2022; Ryman and Laikre 1991; Frankham et al. 2011) |
| **Effective size of narrow top-10% selected coral broodstock cohort (N_ec)** (`palau_top10_broodstock_ne`) | 18.0 \[10.0, 35.0\] | colonies | `:empirical` | `:epistemic` | Intense top-decile donor truncation in coral assisted-breeding designs — Restricting outplant propagation strictly to the top 10% of assayed colonies narrows broodstock N_ec and elevates Ryman-Laikre erosion risk. | (Humanes et al. 2022; Ryman and Laikre 1991; Christie et al. 2012) |
| **Realized wild narrow-sense heritability (h^2) of A. digitifera heat tolerance** (`palau_coral_heat_h2_gap`) | 0.28 \[0.05, 0.55\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured host additive heritability in wild Palau A. digitifera populations — Assay phenotypic differences conflate host genetics, symbiont strains, and acclimation; Humanes2022 explicitly highlight heritability as an open requirement. | (Humanes et al. 2022; Kruuk 2004; Bulmer 1971) |
| **Genetic correlation (r_G) between 30-day tank heatwave assay and natural reef survival** (`palau_assay_to_reef_gxe_corr`) | 0.58 \[0.2, 0.85\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured assay-to-reef G x E field-transfer correlation — Tank assays isolate thermal dosage over 30 days, whereas natural reef heatwaves co-occur with UV irradiance, storms, and disease. *(transfer bias: Low r_G sharply attenuates correlated field response even under high tank selection intensity.)* | (Humanes et al. 2022; Falconer 1952; Aitken and Whitlock 2013) |
| **Genetic correlation between acute heat tolerance and coral reproductive fecundity/growth** (`palau_tolerance_fecundity_tradeoff`) | -0.22 \[-0.5, 0.05\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured life-history trade-off under intense thermal truncation selection — Negative genetic covariance with fecundity, calcification, or disease resistance can undermine net reef persistence unless constrained via restricted indices. | (Humanes et al. 2022; Kempthorne and Nordskog 1959) |
| **Projected reef thermal stress intensification rate across SSP2-4.5 to SSP5-8.5** (`palau_climate_dhw_trend_decade`) | 2.2 \[1.2, 3.6\] | degC-weeks decade^-1 | `:meta_analysis` | `:aleatory` | Downscaled tropical Pacific CMIP climate projections for Palau outer reefs — Sets the pace of background warming against which assisted heat-tolerance gain buys finite adaptive time. | (Humanes et al. 2022; Bürger and Lynch 1995) |

## Multi-Package Mechanistic Analysis

We execute `run_palau_coral_heat_tolerance(seed=2026)` across five
analytical stages—assay distribution vs. conditional climate delay,
quantitative-genetic breeding (`AssistedAdaptationDesign`), outplant
field validation (`EcologicalCausalInference`), sensitivity-vs-VOI
priority inversion (`EcologicalSensitivity`), and multi-criteria
decision analysis with resilience guardrails (`DecisionAnalysis`).

``` julia
res = run_palau_coral_heat_tolerance(seed=2026)
scen = res.stages.scenario
assay = res.stages.assay_distribution
br = res.stages.assisted_adaptation
caus = res.stages.causal_inference
sens = res.stages.sensitivity
dec = res.stages.decision
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / quantitative-genetic context"],
    [
        ["Observed top-10% / bottom-10% DHW ratio", res.metrics[:observed_top10_bottom10_dhw_ratio], "Measured 30-day tank assay ($(fmt(assay.observed_top10_dhw; digits=1)) vs. $(fmt(assay.observed_bottom10_dhw; digits=1)) DHW; Humanes2022)"],
        ["Conditional 1-gen wild DHW gain (h^2 * r_G * S)", res.metrics[:conditional_1gen_field_dhw_gain], "vs. observed top-10% differential $(fmt(assay.observed_top10_selection_diff_dhw; digits=2)) DHW"],
        ["Projected bleaching delay (SSP2-4.5 / SSP5-8.5)", res.metrics[:projected_delay_yr_ssp245], "yr under SSP2-4.5 vs. $(fmt(res.metrics[:projected_delay_yr_ssp585]; digits=1)) yr under SSP5-8.5 (naive unattenuated: $(fmt(assay.naive_unattenuated_delay_yr; digits=1)) yr)"],
        ["5-gen wild thermal gain (Naive / Top-10% / Diverse)", res.metrics[:wild_thermal_gain_top10], "SD vs. naive $(fmt(res.metrics[:wild_thermal_gain_naive]; digits=2)) and diverse restricted $(fmt(res.metrics[:wild_thermal_gain_diverse]; digits=2))"],
        ["5-gen correlated fecundity change (Top-10% / Diverse)", res.metrics[:fecundity_response_top10], "Unrestricted erosion vs. exact $(fmt(res.metrics[:fecundity_response_diverse]; digits=4)) under K-N restriction"],
        ["Ryman-Laikre optimal refuge / stocking split", res.metrics[:optimal_refuge_fraction], "Refuge frac., stocking $(fmt(res.metrics[:optimal_stocking_fraction]; digits=2)), retained N_e ratio = $(fmt(res.metrics[:optimal_split_ne_ratio]; digits=3))"],
        ["Outplant MBACI field survival lift", res.metrics[:causal_outplant_mbaci_est], "SE = $(fmt(res.metrics[:causal_outplant_mbaci_se]; digits=3)); OVB RV_q = $(fmt(res.metrics[:causal_ovb_rv]; digits=3)); E-value = $(fmt(res.metrics[:causal_e_value]; digits=2))"],
        ["Sensitivity-vs-VOI priority inversion", sens.sensitivity_vs_voi.has_priority_inversion, "Climate trend #1 Sobol variance yet ~0 local EVPPI"],
        ["Recommended strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); pilot EVSI = $(fmt(voi[:evsi_h2_outplant_pilot]; digits=2)) vs. tank $(fmt(voi[:evsi_tank_only]; digits=2))"],
        ["Tank-KPI audit divergence class", ra.divergence_class, "Naive $(ra.naive_action) erodes N_e; guardrailed pure: $(ra.guardrailed_pure_action)"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / quantitative-genetic context |
|:---|---:|---:|
| Observed top-10% / bottom-10% DHW ratio | 2.0 | Measured 30-day tank assay (10.8 vs. 5.4 DHW; Humanes2022) |
| Conditional 1-gen wild DHW gain (h^2 \* r_G \* S) | 0.455 | vs. observed top-10% differential 2.8 DHW |
| Projected bleaching delay (SSP2-4.5 / SSP5-8.5) | 2.756 | yr under SSP2-4.5 vs. 1.4 yr under SSP5-8.5 (naive unattenuated: 17 yr) |
| 5-gen wild thermal gain (Naive / Top-10% / Diverse) | 1.04 | SD vs. naive 2.26 and diverse restricted 0.7 |
| 5-gen correlated fecundity change (Top-10% / Diverse) | -0.108 | Unrestricted erosion vs. exact 0.0 under K-N restriction |
| Ryman-Laikre optimal refuge / stocking split | 0.0 | Refuge frac., stocking 0.28, retained N_e ratio = 0.65 |
| Outplant MBACI field survival lift | 0.114 | SE = 0.039; OVB RV_q = 0.531; E-value = 2.75 |
| Sensitivity-vs-VOI priority inversion | yes | Climate trend \#1 Sobol variance yet ~0 local EVPPI |
| Recommended strategy (MEU) | `heritability_pilot_then_propagate` | EVPI = 3.7; pilot EVSI = 2.04 vs. tank 0 |
| Tank-KPI audit divergence class | `active_erosion` | Naive extreme*top10*donor*propagation erodes N*e; guardrailed pure: diverse*guardrailed*donor_mix |

### Observed Assay Variation vs. Quantitative-Genetic Attenuation and Refuge Design

Stage 1 isolates the empirical Palau assay distribution (`bottom10 =`
5.4, `median =` 8, `top10 =` 10.8 °C-weeks; ratio 2$\times$) from
conditional bleaching-delay projections. Ignoring heritability and
$G \times E$ attenuation implies a naive single-generation delay of 17
years under moderate warming; accounting for baseline unmeasured $h^2 =$
0.28 and assay-to-reef $r_G =$ 0.58 shrinks conditional first-generation
field gain to 0.45 DHW (2.8 yr delay under SSP2-4.5 and 1.4 yr under
SSP5-8.5).

Stage 2 (`AssistedAdaptationDesign`) simulates 5 generations across
three traits (`:heat_tolerance`, `:reproductive_fecundity`,
`:disease_growth_vigour`) with antagonistic genetic correlation
$r_{G,\text{fec}} =$ -0.22:

- **Naive assay optimism (`bulmer = false`, $r_G = 1$):** Projects `+`
  2.26 SD cumulative wild thermal gain over 5 generations.
- **Extreme top-10% donor truncation (`ne = 18`, Bulmer +
  $G \times E$):** Realistic linkage-disequilibrium erosion
  (Bulmer 1971) and assay-to-reef $G \times E$ attenuation
  (Falconer 1952) cut realized wild thermal gain to `+` 1.04 SD (46.1%
  of the naive projection) while driving a correlated **decline in
  reproductive fecundity of -0.108 SD**.
- **Diverse guardrailed donor mix (`30%` truncation, `ne = 65`,
  Kempthorne–Nordskog restricted index):** Constraining fecundity
  (`restricted_traits = [2]`; Kempthorne and Nordskog (1959)) holds
  correlated wild fecundity change at exact **0.0 SD** while still
  delivering `+` 0.7 SD cumulative wild thermal tolerance gain.
- **Ryman–Laikre refuge optimization (`optimal_broodstock_split`):**
  Preserving at least `65%` of wild $N_e$ ($N_{e,w} =$ 240, $N_{e,c} =$
  18; Ryman and Laikre (1991)) yields an optimal wild refuge fraction of
  0 and stocking fraction 0.28 (combined $N_e =$ 156, ratio 0.65).

``` julia
gens = br.trajectory_top10.generations
p1 = plot(
    gens, br.trajectory_naive.cumulative_wild_response[:, 1];
    label="Naive assay optimism (no Bulmer, r_G=1)",
    color="#56B4E9",
    ls=:dash,
    lw=2.3,
    marker=:circle,
    ms=4.0,
    xlabel="Selection generation",
    ylabel="Cumulative wild heat-tolerance gain (SD)",
    title="A. Bulmer & G x E Attenuation of Thermal Gain",
    ylims=(-0.05, maximum(br.trajectory_naive.cumulative_wild_response[:, 1]) * 1.18),
    legend=:topleft,
)
plot!(
    p1, gens, br.trajectory_top10.cumulative_wild_response[:, 1];
    label="Extreme top-10% (Bulmer + G x E)",
    color="#D55E00",
    lw=2.5,
    marker=:square,
    ms=4.0,
)
plot!(
    p1, gens, br.trajectory_diverse.cumulative_wild_response[:, 1];
    label="Diverse K-N restricted mix (30%, Ne=65)",
    color="#009E73",
    lw=2.5,
    marker=:diamond,
    ms=4.2,
)

fec_top10 = br.trajectory_top10.cumulative_wild_response[:, 2]
fec_div = br.trajectory_diverse.cumulative_wild_response[:, 2]
p2 = plot(
    gens, fec_top10;
    label="Extreme top-10% (unrestricted)",
    color="#D55E00",
    lw=2.5,
    marker=:square,
    ms=4.0,
    xlabel="Selection generation",
    ylabel="Correlated wild fecundity change (SD)",
    title="B. Antagonistic Fecundity Trade-Off & K-N Floor",
    ylims=(minimum(fec_top10) * 1.25, 0.12),
    legend=:bottomleft,
)
plot!(
    p2, gens, fec_div;
    label="Diverse K-N restricted (exact 0.000 loss)",
    color="#009E73",
    lw=2.5,
    marker=:diamond,
    ms=4.2,
)
hline!(p2, [0.0]; color="#4D4D4D", ls=:dot, lw=1.4, label="")

fig1 = plot(
    p1, p2;
    layout=(1, 2),
    size=(960, 400),
    left_margin=6Plots.mm,
    right_margin=4Plots.mm,
    bottom_margin=7Plots.mm,
    top_margin=3Plots.mm,
)
png_figure(fig1)
```

```@raw html
<div id="fig-palau-assay-selection">
```

<img
src="20_palau_coral_heat_tolerance_files/figure-commonmark/fig-palau-assay-selection-output-1.png"
data-fig-alt="Two-panel line chart across 5 coral generations. Left panel shows cumulative wild thermal tolerance gain highest for the naive dashed sky-blue curve, sharply attenuated for extreme top-10 percent selection in vermilion, and moderate for the diverse restricted mix in teal. Right panel shows cumulative wild fecundity response falling steeply negative under unrestricted top-10 percent selection in vermilion while remaining flat at zero under the diverse Kempthorne-Nordskog restricted mix in teal."
alt="Two-panel line chart across 5 coral generations. Left panel shows cumulative wild thermal tolerance gain highest for the naive dashed sky-blue curve, sharply attenuated for extreme top-10 percent selection in vermilion, and moderate for the diverse restricted mix in teal. Right panel shows cumulative wild fecundity response falling steeply negative under unrestricted top-10 percent selection in vermilion while remaining flat at zero under the diverse Kempthorne-Nordskog restricted mix in teal."
width="1920" height="800" />

Figure 1: Left: Five-generation cumulative wild heat-tolerance gain
under AssistedAdaptationDesign.SelectionProgramme contrasting naive
assay optimism (sky blue dashed) against extreme top-10% truncation with
Bulmer erosion and G x E decay (vermilion) and a Kempthorne-Nordskog
restricted diverse donor mix (teal). Right: Correlated wild reproductive
fecundity response across generations, exposing severe fecundity erosion
under unrestricted top-10% selection versus exact zero-loss protection
under the restricted index.

```@raw html
</div>
```

### Outplant Field Validation, Sensitivity-vs-VOI Inversion, and Tank-KPI Coercion

In Stage 3 (`EcologicalCausalInference`), a simulated 16-reef outplant
MBACI validation across pre- and post-bleaching seasons estimates a
field survival lift of `+` 0.114 (`SE =` 0.039, OVB $RV_q =$ 0.531,
E-value 2.75; Cinelli and Hazlett (2020); VanderWeele and Ding (2017)).
Comparing causal field validation designs (`compare_causal_designs_voi`;
Christie et al. (2019)) demonstrates why confounded Control–Impact
monitoring fails to validate assay-to-reef transport:

``` julia
causal_rows = [
    [
        row.design,
        row.bias,
        row.estimator_sd,
        row.cost,
        row.evsi,
        row.enbs,
        row.blackwell_deficiency,
    ] for row in caus.causal_design_voi.rows
]
md_table(
    ["Outplant validation design", "Abs. bias", "Estimator SD", "Cost", "EVSI", "Net ENBS", "Blackwell def. vs RCT"],
    causal_rows;
    digits=3,
)
```

| Outplant validation design | Abs. bias | Estimator SD | Cost | EVSI | Net ENBS | Blackwell def. vs RCT |
|:---|---:|---:|---:|---:|---:|---:|
| `ci` | 0.18 | 0.257 | 1.0 | 1.592 | 0.592 | 0.384 |
| `baci` | 0.027 | 0.256 | 2.2 | 1.611 | -0.589 | 0.383 |
| `mbaci` | 0.009 | 0.085 | 3.0 | 8.253 | 5.253 | 0.089 |
| `rct` | 0.0 | 0.065 | 3.8 | 9.633 | 5.833 | 0.0 |

In Stage 4 (`EcologicalSensitivity`; Saltelli et al. (2010); Strong et
al. (2014)), global variance sensitivity versus decision VOI uncovers a
stark **priority inversion** (`has_priority_inversion =` true, Kendall
$\tau =$ -0.667): the global climate emissions trajectory
(`:climate_warming_scenario`) dominates total Sobol outcome variance
across all reef options, yet carries near-zero local Value of
Information because Palau reef managers cannot locally choose global
emissions pathways and warming lowers baseline survival across every
intervention. By contrast, `:realized_heritability_h2`,
`:assay_reef_gxe_corr`, and `:fecundity_tradeoff_mag` drive whether
selective propagation outperforms passive reef protection or a staged
heritability pilot.

In Stage 5 (`DecisionAnalysis` + `audit_resilience_side_effects`;
Canessa et al. (2015); Runge et al. (2011); Bishop (1978)), maximizing
expected utility over the 8-state `(heritability, G x E, trade-off)`
problem recommends **:heritability_pilot_then_propagate** (`EVPI =`
3.7). Critically, auditing an observable nursery/tank bleaching KPI
(`:tank_bleaching_resistance_kpi`) against latent Ryman–Laikre $N_e$
retention and wild fecundity guardrails detects **active resilience
erosion (:active_erosion)**: naive tank-KPI maximization selects
:extreme_top10_donor_propagation, actively eroding reef genetic
diversity below baseline, whereas enforcing Safe Minimum Standards
selects **:diverse_guardrailed_donor_mix** (mixed shadow cost 11.75,
pure 13.52). Furthermore, repeating acute tank assays alone is a strict
Blackwell garbling (`is_garbling =` true, deficiency 0.577) yielding
only `EVSI =` 0, compared with `EVSI =` 2.04 for a joint multi-family
heritability cross and field outplant pilot.

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[tank_bleaching_resistance_kpi\] | E\[reef_genetic_diversity_ne\] | P(reef_genetic_diversity_ne \>= 0.72) | E\[wild_fecundity_field_persistence\] | P(wild_fecundity_field_persistence \>= 0.72) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `passive_reef_protection` (Pareto) | 40.0 | 0.92 | 1.0 | 0.72 | 1.0 | 0.0 |
| `extreme_top10_donor_propagation` (naive, Pareto) | 80.554 | 0.44 | 0.0 (breach) | 0.502 | 0.0 (breach) | 0.13 |
| `diverse_guardrailed_donor_mix` (guardrailed-pure, Pareto) | 67.036 | 0.84 | 1.0 | 0.765 | 0.862 | 0.87 |
| `heritability_pilot_then_propagate` (Pareto) | 60.53 | 0.88 | 1.0 | 0.81 | 1.0 | 0.0 |

``` julia
svv = sens.sensitivity_vs_voi
idx_p = Dict(n => i for (i, n) in enumerate(sens.parameter_names))
row_p = Dict(r.parameter => r for r in svv.rows)
p_ord = [
    :climate_warming_scenario,
    :realized_heritability_h2,
    :assay_reef_gxe_corr,
    :fecundity_tradeoff_mag,
]
p_lbl = ["Climate\nwarming", "Realized\nh^2", "Assay-reef\nG x E", "Fecundity\ntrade-off"]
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
    title="A. Climate Variance vs. Local Decision VOI",
    ylims=(0.0, max(maximum(st_v), maximum(ev_v)) * 1.25),
    legend=:topright,
)
bar!(
    p1, xp .+ 0.18, ev_v;
    bar_width=0.34,
    color="#009E73",
    label="EVPPI share of EVPI (%)",
)

voi_lbls = ["EVPI", "EVPPI\nh^2", "EVPPI\nG x E", "EVPPI\ntrade-off", "EVSI\ntank only", "EVSI\nh^2+field"]
voi_vals = [
    voi[:evpi],
    voi[:evppi_heritability],
    voi[:evppi_gxe_transfer],
    voi[:evppi_fecundity_tradeoff],
    voi[:evsi_tank_only],
    voi[:evsi_h2_outplant_pilot],
]
voi_cols = ["#333333", "#0072B2", "#56B4E9", "#E69F00", "#D55E00", "#009E73"]

p2 = bar(
    1:6, voi_vals;
    xticks=(1:6, voi_lbls),
    xtickfontsize=8,
    color=voi_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Value of information (payoff units)",
    title="B. Research VOI: Tank Assay vs. Field Pilot",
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
<div id="fig-palau-sensitivity-voi">
```

<img
src="20_palau_coral_heat_tolerance_files/figure-commonmark/fig-palau-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel contrasts blue Sobol total-order variance shares against teal EVPPI percentages across climate warming scenario, realized heritability, assay-to-reef G by E correlation, and fecundity trade-off magnitude, illustrating a priority inversion where climate dominates variance but not local VOI. Right panel shows EVPI, EVPPI bars for heritability, G by E transfer, and fecundity trade-off, and EVSI bars showing the heritability plus outplant pilot greatly exceeds repeated tank assays."
alt="Two-panel bar chart. Left panel contrasts blue Sobol total-order variance shares against teal EVPPI percentages across climate warming scenario, realized heritability, assay-to-reef G by E correlation, and fecundity trade-off magnitude, illustrating a priority inversion where climate dominates variance but not local VOI. Right panel shows EVPI, EVPPI bars for heritability, G by E transfer, and fecundity trade-off, and EVSI bars showing the heritability plus outplant pilot greatly exceeds repeated tank assays."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across Palau coral
uncertainties (EcologicalSensitivity.compare_sensitivity_vs_voi),
showing global climate warming dominating Sobol variance (blue) while
local heritability, assay-to-reef G x E, and fecundity trade-offs drive
EVPPI (teal). Right: Decision VOI decomposition comparing EVPI,
single-axis EVPPIs, repeated tank assays (EVSI tank only), and a
multi-family heritability plus field outplant pilot.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured knowledge gaps define the empirical evidence frontier
separating Palau tank assays from safe reef-scale assisted evolution.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_coral_realized_heritability` | `palau_coral_heat_h2_gap` | `:parametric` | `:epistemic` | `:high` | 3.0 | Realized narrow-sense host heritability (h^2) of heat tolerance in Palau Acropora digitifera has not yet been resolved independently of Symbiodiniaceae and microhabitat history. | If phenotypic variation in the 30-day assay is largely non-heritable or plastic, intensive selective propagation yields little multi-generational warming delay. | Modelled via AssistedAdaptationDesign SelectionProgramme (Bulmer erosion) and DecisionAnalysis EVPPI on heritability states. | Multi-family reciprocal larval crosses of high- and low-tolerance Palau colonies reared in common-garden nurseries and assayed at sexual maturity. |
| `gap_assay_to_field_transport` | `palau_assay_to_reef_gxe_corr` | `:structural` | `:epistemic` | `:high` | 3.4 | External validity and G x E genetic correlation between 30-day acute tank heatwave assays and multi-month natural bleaching mortality on wild Palau reefs. | Weak assay-to-field transport causes tank-selected donors to underperform during real marine heatwaves while incurring propagation and genetic-diversity costs. | Modelled via AssistedAdaptationDesign r_G_wild decay, EcologicalCausalInference MBACI outplant validation & trial VOI, and DecisionAnalysis EVPPI. | Replicated outplanting of assayed parent genotypes and offspring across outer-reef thermal gradients monitored through natural marine heatwaves. |
| `gap_reproductive_growth_tradeoffs` | `palau_tolerance_fecundity_tradeoff` | `:parametric` | `:epistemic` | `:high` | 2.6 | Magnitude of antagonistic genetic correlations between acute heat tolerance and coral calcification, gamete fecundity, and disease susceptibility. | Unrestricted top-10% selection can drive correlated decline in reproductive output and structural reef accretion unless constrained by a restricted index. | Modelled via AssistedAdaptationDesign Kempthorne-Nordskog restricted_traits index and ResilienceSideEffectAudit fecundity persistence guardrail. | Multi-trait quantitative genetic tracking of spawning fecundity, linear extension, and white-syndrome prevalence in heat-selected vs. control cohorts. |
| `gap_top10_genetic_bottleneck` | `palau_top10_broodstock_ne` | `:structural` | `:epistemic` | `:high` | 2.2 | Long-term Ryman-Laikre effective population size dilution when outplanting progeny from a narrow top-10% donor subset onto wild reefs. | Extreme broodstock narrowing sacrifices standing genetic variation needed for disease resistance and non-thermal stressors. | Modelled via AssistedAdaptationDesign optimal_broodstock_split refuge optimization and reef_genetic_diversity_ne chance guardrail. | Genomic parentage and N_e monitoring of supplemented reef plots compared against paired un-supplemented wild refuge sectors. |
| `gap_climate_emissions_pathway` | `palau_climate_dhw_trend_decade` | `:governance_value_frame` | `:mixed` | `:medium` | 1.2 | Dependence of coral bleaching-delay projections on global greenhouse-gas emissions trajectories beyond local reef management control. | Background warming dominates total reef outcome variance across all interventions yet has low local Value of Information compared with heritability and G x E transfer. | Modelled via EcologicalSensitivity Sobol/PRCC vs. compare_sensitivity_vs_voi priority-inversion diagnostics. | Coupling local assisted-adaptation decision triggers to regional downscaled DHW trajectories and global mitigation milestones. |

## Reproducibility Boundary

Case Study 20 enforces an explicit boundary between what Humanes et al.
(2022) measured directly in Palau and what is modeled here as
prospective decision analysis:

- **Published Empirical Endpoints (Humanes et al. 2022):** The
  standardized 30-day experimental heatwave assay on wild Palau
  *Acropora digitifera* colonies, the ~2$\times$ cumulative DHW ratio
  between the most heat-tolerant 10% and least heat-tolerant 10% of
  colonies (`10.8` vs. `5.4` °C-weeks around an `8.0` °C-week median,
  phenotypic SD `1.75` °C-weeks), and the explicit identification of
  heritability, $G \times E$ field transfer, and life-history trade-offs
  as unresolved prerequisites are drawn directly from Humanes et al.
  (2022).
- **New Mechanistic & Decision-Analytic Extensions:** The 3-trait
  genetic variance–covariance matrix ($G$, $P$), 5-generation
  `SelectionProgramme` Bulmer/restricted-index trajectories,
  Ryman–Laikre `optimal_broodstock_split` refuge curve
  (`AssistedAdaptationDesign`), simulated 16-site outplant MBACI and
  causal trial VOI (`EcologicalCausalInference`), Sobol-vs-EVPPI
  sensitivity analysis (`EcologicalSensitivity`), and 8-state
  expected-utility / `audit_resilience_side_effects` tank-KPI coercion
  audit (`DecisionAnalysis`) are new quantitative decision-analytic
  extensions. All unmeasured biological quantities
  (`:palau_coral_heat_h2_gap`, `:palau_assay_to_reef_gxe_corr`,
  `:palau_tolerance_fecundity_tradeoff`) are flagged `:knowledge_gap`
  and treated explicitly as decision-relevant uncertainty axes rather
  than assumed constants.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-AitkenWhitlock2013" class="csl-entry">
```

Aitken, Sally N., and Michael C. Whitlock. 2013. “Assisted Gene Flow to
Facilitate Local Adaptation to Climate Change.” *Annual Review of
Ecology, Evolution, and Systematics* 44: 367–88.
<https://doi.org/10.1146/annurev-ecolsys-110512-135747>.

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
<div id="ref-Bulmer1971" class="csl-entry">
```

Bulmer, M. G. 1971. “The Effect of Selection on Genetic Variability.”
*The American Naturalist* 105 (943): 201–11.
<https://doi.org/10.1086/282718>.

```@raw html
</div>
```

```@raw html
<div id="ref-BurgerLynch1995" class="csl-entry">
```

Bürger, Reinhard, and Michael Lynch. 1995. “Evolution and Extinction in
a Changing Environment: A Quantitative-Genetic Analysis.” *Evolution* 49
(1): 151–63. <https://doi.org/10.1111/j.1558-5646.1995.tb05967.x>.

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
<div id="ref-Christie2012" class="csl-entry">
```

Christie, M. R., M. L. Marine, R. A. French, R. S. Waples, and M. S.
Blouin. 2012. “Effective Size of a Wild Salmonid Population Is Greatly
Reduced by Hatchery Supplementation.” *Heredity* 109 (4): 254–60.
<https://doi.org/10.1038/hdy.2012.39>.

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
<div id="ref-Falconer1952" class="csl-entry">
```

Falconer, D. S. 1952. “The Problem of Environment and Selection.” *The
American Naturalist* 86 (830): 293–98. <https://doi.org/10.1086/281736>.

```@raw html
</div>
```

```@raw html
<div id="ref-Frankham2011" class="csl-entry">
```

Frankham, Richard, Jonathan D. Ballou, Mark D. B. Eldridge, et al. 2011.
“Predicting the Probability of Outbreeding Depression.” *Conservation
Biology* 25 (3): 465–75.
<https://doi.org/10.1111/j.1523-1739.2011.01662.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Humanes2022" class="csl-entry">
```

Humanes, Adriana, Liam Lachs, Elizabeth A. Beauchamp, et al. 2022.
“Within-Population Variability in Coral Heat Tolerance Indicates Climate
Adaptation Potential.” *Proceedings of the Royal Society B: Biological
Sciences* 289 (1981): 20220872.
<https://doi.org/10.1098/rspb.2022.0872>.

```@raw html
</div>
```

```@raw html
<div id="ref-KempthorneNordskog1959" class="csl-entry">
```

Kempthorne, Oscar, and Arne W. Nordskog. 1959. “Restricted Selection
Indices.” *Biometrics* 15 (1): 10–19. <https://doi.org/10.2307/2527598>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kruuk2004" class="csl-entry">
```

Kruuk, Loeske E. B. 2004. “Estimating Genetic Parameters in Natural
Populations Using the ‘Animal Model’.” *Philosophical Transactions of
the Royal Society of London. Series B: Biological Sciences* 359 (1446):
873–90. <https://doi.org/10.1098/rstb.2003.1437>.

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
<div id="ref-RymanLaikre1991" class="csl-entry">
```

Ryman, Nils, and Linda Laikre. 1991. “Effects of Supportive Breeding on
the Genetically Effective Population Size.” *Conservation Biology* 5
(3): 325–29. <https://doi.org/10.1111/j.1523-1739.1991.tb00144.x>.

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
