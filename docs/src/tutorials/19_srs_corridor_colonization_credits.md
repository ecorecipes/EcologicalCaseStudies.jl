# Savannah River Site 18-Year Corridor Colonization Credits: Connectivity, Detection, and Horizon Myopia
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Connectivity Graphs, Multi-Season Turnover, and 10-Block
    Meta-Analysis](#connectivity-graphs-multi-season-turnover-and-10-block-meta-analysis)
  - [Replicated MBACI Robustness, Sensitivity-vs-VOI Inversion, and
    Horizon Myopia
    Audit](#replicated-mbaci-robustness-sensitivity-vs-voi-inversion-and-horizon-myopia-audit)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

The Savannah River Site (SRS) corridor experiment in South Carolina,
USA, is the longest-running, best-replicated landscape-scale test of
habitat connectivity in ecology (Damschen et al. 2006, 2019). Across
**10 replicated experimental landscapes** (5-patch blocks carved from
mature pine plantation matrix, each pairing a 1.0 ha central patch with
connected peripheral patches via $150\text{ m} \times 25\text{ m}$
open-savanna corridors alongside area- and edge-controlled isolated
winged and rectangular patches), annual floristic censuses overturned
two persistent doubts about ecological corridors. First, connectivity
steadily increased native plant diversity: across 18 years, connected
patches experienced a **+5% higher annual native plant colonization
rate** and a **2% lower annual extinction rate**, compounding to **~14%
higher native plant species richness** by year 18 with no evidence of
asymptoting (Damschen et al. 2019). Second, corridors did **not**
trigger an exotic or invasive plant surge relative to isolated controls
(Damschen et al. 2006, 2019).

For conservation managers, the SRS result exposes a pervasive
institutional trap: **short-horizon evaluation myopia**. Because
colonization credits accumulate slowly through compounding demographic
turnover rather than appearing immediately after corridor construction,
standard 3-to-5-year conservation grant evaluations miss the majority of
long-run biodiversity returns while bearing the full upfront
land-clearing and stewardship cost. Simultaneously, rare understory
herbs are subject to imperfect single-visit detection (MacKenzie et al.
2002), block-to-block edaphic and fire heterogeneity creates
cross-landscape variance (Nakagawa and Santos 2012; IntHout et al. 2016;
Atkinson et al. 2022), and transferring SRS findings from managed pine
plantations into hostile agricultural or peri-urban matrices remains an
empirical open question (Saura and Pascual-Hortal 2007).

Case Study 19 (`:srs_corridor_colonization_credits`, category
`:published`) integrates six pure-MIT packages—`LandscapeConnectivity`,
`EcologicalMonitoring`, `EcologicalMetaAnalysis`,
`EcologicalCausalInference`, `EcologicalSensitivity`, and
`DecisionAnalysis`—plus `audit_resilience_side_effects` to separate
published SRS empirical dynamics from multi-decadal decision-analytic
extensions.

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit Case Study 19’s literature
parameter ledger and structured knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = srs_corridor_colonization_credits_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical SRS parameters", get(prov.grade_counts, :empirical, 0)],
        ["Meta-analytic parameters", get(prov.grade_counts, :meta_analysis, 0)],
        ["Proxy-taxon parameters", get(prov.grade_counts, :proxy_taxon, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                | Count |
|:-----------------------------------|------:|
| Total audited parameters           |    14 |
| Empirical SRS parameters           |     9 |
| Meta-analytic parameters           |     1 |
| Proxy-taxon parameters             |     1 |
| Explicit :knowledge_gap parameters |     3 |
| Structured KnowledgeGap records    |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Replicated SRS experimental landscapes (blocks)** (`srs_replicated_landscapes`) | 10.0 \[8.0, 10.0\] | landscapes | `:empirical` | `:aleatory` | Savannah River Site, South Carolina, USA (2000-2018) — 10 replicated longleaf-pine experimental landscapes (8 original blocks plus 2 added blocks) monitored over 18 years. | (Damschen et al. 2019, 2006) |
| **Experimental habitat patches per replicated landscape block** (`srs_patches_per_block`) | 5.0 \[5.0, 5.0\] | patches block^-1 | `:empirical` | `:aleatory` | Savannah River Site 5-patch experimental block design — Each block contains 1 central patch and 4 peripheral patches comparing connected corridors against isolated rectangular and winged controls. | (Damschen et al. 2019, 2006) |
| **Published longitudinal duration of SRS plant diversity surveys** (`srs_experiment_duration_yr`) | 18.0 \[5.0, 18.0\] | yr | `:empirical` | `:aleatory` | Savannah River Site annual plant surveys (2000-2018) — 5-year synthesis in Damschen2006 expanded to 18 years in Damschen2019, revealing persistent non-asymptotic diversity accrual. | (Damschen et al. 2019, 2006) |
| **Corridor length connecting central and peripheral patches** (`srs_corridor_length_m`) | 150.0 \[150.0, 150.0\] | m | `:empirical` | `:aleatory` | Savannah River Site open-savanna corridor geometry — 150 m long open-habitat corridors cut through mature pine plantation matrix between 1 ha central and peripheral patches. | (Damschen et al. 2006, 2019) |
| **Corridor width connecting central and peripheral patches** (`srs_corridor_width_m`) | 25.0 \[25.0, 25.0\] | m | `:empirical` | `:aleatory` | Savannah River Site open-savanna corridor geometry — 25 m wide corridors matched in area and edge-to-area ratio by isolated winged and rectangular control patches. | (Damschen et al. 2006, 2019) |
| **Relative increase in annual plant colonization rate in connected patches** (`srs_colonization_rate_gain`) | 0.05 \[0.02, 0.08\] | proportion yr^-1 | `:empirical` | `:mixed` | Savannah River Site 18-year plant turnover dataset (Damschen2019) — Connected patches exhibited a 5% higher annual native plant colonization rate than isolated patches across 18 years. | (Damschen et al. 2019) |
| **Relative change in annual plant extinction rate in connected patches** (`srs_extinction_rate_change`) | -0.02 \[-0.04, -0.005\] | proportion yr^-1 | `:empirical` | `:mixed` | Savannah River Site 18-year plant turnover dataset (Damschen2019) — Connected patches experienced a 2% lower annual native plant extinction rate, compounding colonization credits over time. | (Damschen et al. 2019) |
| **Proportional native plant species richness gain in connected patches at year 18** (`srs_richness_gain_18yr`) | 0.14 \[0.1, 0.18\] | proportion | `:empirical` | `:mixed` | Savannah River Site 18-year native plant richness contrast (Damschen2019) — Connected patches supported ~14% more native plant species than isolated patches by year 18 with no sign of asymptoting. | (Damschen et al. 2019) |
| **Net exotic/non-native plant richness surge in connected vs. isolated patches** (`srs_exotic_richness_surge`) | 0.0 \[-0.03, 0.03\] | proportion | `:empirical` | `:aleatory` | Savannah River Site exotic plant richness surveys (Damschen2006, Damschen2019) — Corridors did not promote exotic or invasive plant invasions relative to isolated patches across both 5-yr and 18-yr analyses. | (Damschen et al. 2006, 2019) |
| **Single-visit floristic survey detection probability for uncommon understory species** (`srs_detection_prob_baseline`) | 0.78 \[0.6, 0.92\] | probability | `:proxy_taxon` | `:epistemic` | Multi-season occupancy survey literature applied to understory plant censuses — Imperfect single-visit detection inflates apparent annual turnover unless accounted for via multi-visit dynamic occupancy models. *(transfer bias: Rare herbaceous species in burned savannas exhibit lower single-visit detectability than canopy perennials.)* | (MacKenzie et al. 2002; Damschen et al. 2019) |
| **Between-landscape heterogeneity SD (lnRR scale) across replicated blocks** (`srs_block_heterogeneity_tau`) | 0.055 \[0.02, 0.14\] | lnRR | `:meta_analysis` | `:mixed` | Block-level landscape replication and global terrestrial restoration heterogeneity — Captures landscape-to-landscape variation in soil moisture, prescribed fire history, and local species pool across the 10 SRS blocks. | (Damschen et al. 2019; Nakagawa and Santos 2012; IntHout et al. 2016; Atkinson et al. 2022) |
| **Unobserved time horizon until corridor colonization credits asymptote** (`srs_asymptote_horizon_yr`) | 32.0 \[18.0, 60.0\] | yr | `:knowledge_gap` | `:epistemic` | Unobserved multi-decadal trajectory beyond the 18-year SRS time series — Damschen2019 found no asymptote in richness divergence through year 18; whether accrual saturates at year 20 or year 50 remains unknown. | (Damschen et al. 2019; Atkinson et al. 2022) |
| **Fractional reduction in corridor benefit when transferred to hostile urban/cropland matrices** (`srs_matrix_permeability_decay`) | 0.35 \[0.1, 0.7\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured external-validity transfer outside managed pine plantation matrices — SRS corridors sit within managed pine timberland; corridor efficacy in intensive agricultural or suburban matrices remains uncertain. *(transfer bias: Hostile matrices may increase edge mortality inside 25 m corridors while simultaneously raising the relative value of connectivity.)* | (Damschen et al. 2019; Saura and Pascual-Hortal 2007) |
| **Fraction of 18-year native richness gain missed by 3-year monitoring evaluations** (`srs_short_horizon_evaluation_bias`) | 0.62 \[0.35, 0.82\] | proportion | `:knowledge_gap` | `:epistemic` | Temporal-lag evaluation myopia in short-term conservation grant cycles — Because colonization credits accrue cumulatively (+5% colonization, -2% extinction per yr), 3-yr evaluations severely underestimate long-run corridor benefits. | (Damschen et al. 2019, 2006; Christie et al. 2019) |

## Multi-Package Mechanistic Analysis

We run `run_srs_corridor_colonization_credits(seed=2026)` across all six
analytical stages and summarize the live diagnostic benchmarks.

``` julia
res = run_srs_corridor_colonization_credits(seed=2026)
scen = res.stages.scenario
conn = res.stages.connectivity
mon = res.stages.monitoring
meta = res.stages.meta_analysis
caus = res.stages.causal_inference
sens = res.stages.sensitivity
dec = res.stages.decision
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / decision benchmark"],
    [
        ["Landscape PC (isolated -> connected)", res.metrics[:pc_connected], "Lift +$(fmt(res.metrics[:pc_corridor_lift]; digits=4)) over isolated $(fmt(res.metrics[:pc_isolated]; digits=4)) (IIC $(fmt(res.metrics[:iic_isolated]; digits=4)) -> $(fmt(res.metrics[:iic_connected]; digits=4)))"],
        ["Dynamic occupancy colonization (iso / conn)", res.metrics[:dyn_occ_gamma_connected], "Connected vs. isolated $(fmt(res.metrics[:dyn_occ_gamma_isolated]; digits=3)) (+5% Damschen2019 target)"],
        ["Dynamic occupancy extinction (iso / conn)", res.metrics[:dyn_occ_eps_connected], "Connected vs. isolated $(fmt(res.metrics[:dyn_occ_eps_isolated]; digits=3)) (-2% Damschen2019 target)"],
        ["Richness accrual (year 3 vs. year 18)", res.metrics[:richness_gain_horizon], "$(fmt(100 * res.metrics[:richness_gain_horizon]; digits=1))% at yr $(scen.horizon_years) vs. only $(fmt(100 * res.metrics[:richness_gain_3yr]; digits=1))% at yr 3"],
        ["Survey mutual info (1-visit vs. 3-visit)", res.metrics[:mi_3visit_bits], "bits (vs. $(fmt(res.metrics[:mi_1visit_bits]; digits=3)) bits single-visit)"],
        ["10-block REML+HKSJ richness gain (%)", 100.0 * res.metrics[:meta_pct_richness_gain], "95% CI [$(fmt(100 * meta.pct_richness_gain_ci[1]; digits=1))%, $(fmt(100 * meta.pct_richness_gain_ci[2]; digits=1))%]; lnRR = $(fmt(res.metrics[:meta_lnrr_estimate]; digits=3))"],
        ["Replicated 10-block MBACI richness lift", res.metrics[:causal_mbaci_estimate], "SE = $(fmt(res.metrics[:causal_mbaci_se]; digits=2)); OVB RV_q = $(fmt(res.metrics[:causal_ovb_rv]; digits=3)); E-value = $(fmt(res.metrics[:causal_e_value]; digits=2))"],
        ["Sensitivity-vs-VOI priority inversion", sens.sensitivity_vs_voi.has_priority_inversion, "Fire/climate noise #1 Sobol yet ~0 EVPPI"],
        ["Recommended strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); long-horizon EVSI = $(fmt(voi[:evsi_long_turnover]; digits=2))"],
        ["3-yr KPI audit divergence class", ra.divergence_class, "Guardrailed pure: $(ra.guardrailed_pure_action); mixed shadow cost = $(fmt(ra.shadow_cost_mixed; digits=2))"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / decision benchmark |
|:---|---:|---:|
| Landscape PC (isolated -\> connected) | 0.011 | Lift +0.0032 over isolated 0.0081 (IIC 0.0066 -\> 0.0102) |
| Dynamic occupancy colonization (iso / conn) | 0.235 | Connected vs. isolated 0.21 (+5% Damschen2019 target) |
| Dynamic occupancy extinction (iso / conn) | 0.119 | Connected vs. isolated 0.122 (-2% Damschen2019 target) |
| Richness accrual (year 3 vs. year 18) | 0.052 | 5.2% at yr 18 vs. only 2.9% at yr 3 |
| Survey mutual info (1-visit vs. 3-visit) | 0.888 | bits (vs. 0.523 bits single-visit) |
| 10-block REML+HKSJ richness gain (%) | 13.758 | 95% CI \[10.8%, 16.8%\]; lnRR = 0.129 |
| Replicated 10-block MBACI richness lift | 11.862 | SE = 0.74; OVB RV_q = 0.938; E-value = 8.82 |
| Sensitivity-vs-VOI priority inversion | yes | Fire/climate noise \#1 Sobol yet ~0 EVPPI |
| Recommended strategy (MEU) | `corridor_plus_long_horizon_monitoring` | EVPI = 2.92; long-horizon EVSI = 1.62 |
| 3-yr KPI audit divergence class | `guardrail_shortfall` | Guardrailed pure: corridor*plus*long*horizon*monitoring; mixed shadow cost = 10.68 |

### Connectivity Graphs, Multi-Season Turnover, and 10-Block Meta-Analysis

In Stage 1 (`LandscapeConnectivity`; Saura and Pascual-Hortal (2007)),
cutting $150\text{ m} \times 25\text{ m}$ open corridors between the
central patch and peripheral patches raises the Probability of
Connectivity (`PC`) from 0.0081 to 0.0113 (`+` 0.0032 lift) and
increases the Integral Index of Connectivity (`IIC`) from 0.0066 to
0.0102. Under hostile agricultural or suburban matrix transfer
(`matrix_permeability_decay =` 0.35), effective `PC` attenuates to
0.0094. Patch-importance decomposition (`patch_importance_dpc`)
identifies the central hub patch as carrying the highest connector share
(`dPC =` 37.1%, `dPC_connector =` 4.7%).

In Stage 2 (`EcologicalMonitoring`; MacKenzie et al. (2002)),
multi-season dynamic occupancy (`fit_dynamic_occupancy`) recovers the
empirical turnover signature under imperfect detection ($p =$ 0.78):
higher annual colonization in connected patches (0.235 vs. 0.21) paired
with lower annual extinction (0.119 vs. 0.122). Compounding these subtle
annual rates generates only a 2.9% native richness advantage by year 3,
yet expands to 5.2% by year 18. Upgrading from a single-visit floristic
walkover to a 3-visit survey raises Shannon mutual information from
0.523 to 0.888 bits.

In Stage 3 (`EcologicalMetaAnalysis`; Hedges et al. (1999); Nakagawa and
Santos (2012); IntHout et al. (2016)), random-effects REML with
Hartung–Knapp–Sidik–Jonkman adjustment across all 10 replicated SRS
blocks estimates a grand log response ratio of 0.129 (`+` 13.8% native
species richness, 95% CI \[10.8%, 16.8%\]), with a strictly positive 95%
HTS block-level prediction interval of \[0.068, 0.19\] on the
$\ln\text{RR}$ scale.

``` julia
yrs = collect(0:scen.horizon_years)
p1 = plot(
    yrs, 100.0 .* mon.psi_connected_trajectory;
    label="Connected corridor patches",
    color="#009E73",
    lw=2.5,
    marker=:circle,
    ms=3.5,
    xlabel="Years since corridor creation",
    ylabel="Mean native species occupancy (%)",
    title="A. Compounding Colonization Credits (18 yr)",
    ylims=(40.0, 74.0),
    legend=:topleft,
)
plot!(
    p1, yrs, 100.0 .* mon.psi_isolated_trajectory;
    label="Isolated control patches",
    color="#D55E00",
    lw=2.5,
    ls=:dash,
    marker=:square,
    ms=3.5,
)
vline!(p1, [3.0]; color="#4D4D4D", ls=:dot, lw=1.6, label="3-yr grant check (+$(fmt(100 * mon.rel_richness_gain_3yr; digits=1))%)")
annotate!(
    p1, 14.2, 66.5,
    text("Yr $(scen.horizon_years): +$(fmt(100 * mon.rel_richness_gain_horizon; digits=1))%\nrel. richness", 8, :center, "#009E73"),
)

es = meta.effect_sizes
k = length(es.yi)
ses = sqrt.(es.vi)
ci_lo = es.yi .- 1.96 .* ses
ci_hi = es.yi .+ 1.96 .* ses
y_blk = collect(k:-1:1) .+ 2.4
blk_lbls = ["Block $(i)" for i in 1:k]

p2 = plot(;
    yticks=(vcat(y_blk, [1.5, 0.6]), vcat(blk_lbls, ["REML+HKSJ CI", "95% HTS PI"])),
    ytickfontsize=8,
    xlabel="Log response ratio (lnRR, connected vs. isolated)",
    title="B. 10-Block SRS Meta-Analysis (+$(fmt(100 * meta.pct_richness_gain_est; digits=1))%)",
    xlims=(-0.03, 0.30),
    ylims=(0.0, k + 3.2),
    legend=false,
)
vline!(p2, [0.0]; color="#4D4D4D", ls=:dash, lw=1.2)
hline!(p2, [2.1]; color="#999999", ls=:dot, lw=1.0)
for i in 1:k
    plot!(p2, [ci_lo[i], ci_hi[i]], [y_blk[i], y_blk[i]]; color="#56B4E9", lw=1.8)
    scatter!(p2, [es.yi[i]], [y_blk[i]]; color="#0072B2", ms=4.0)
end
m_re = meta.meta_reml_hksj
pi_re = meta.prediction_interval
plot!(p2, [m_re.ci_lower, m_re.ci_upper], [1.5, 1.5]; color="#0072B2", lw=4.2)
scatter!(p2, [m_re.mu], [1.5]; color="#0072B2", marker=:diamond, ms=5.5)
plot!(p2, [pi_re.lower, pi_re.upper], [0.6, 0.6]; color="#E69F00", lw=3.2)
scatter!(p2, [pi_re.estimate], [0.6]; color="#E69F00", marker=:square, ms=4.5)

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
<div id="fig-srs-connectivity-trajectory">
```

<img
src="19_srs_corridor_colonization_credits_files/figure-commonmark/fig-srs-connectivity-trajectory-output-1.png"
data-fig-alt="Two-panel figure. Left panel shows line trajectories from year 0 to year 18 for connected patches in teal rising above isolated patches in vermilion, with a vertical dotted marker at year 3 illustrating early-horizon evaluation myopia. Right panel displays a forest plot of log response ratios across 10 Savannah River Site blocks, all positive, along with the blue REML+HKSJ grand mean interval and amber 95 percent prediction interval."
alt="Two-panel figure. Left panel shows line trajectories from year 0 to year 18 for connected patches in teal rising above isolated patches in vermilion, with a vertical dotted marker at year 3 illustrating early-horizon evaluation myopia. Right panel displays a forest plot of log response ratios across 10 Savannah River Site blocks, all positive, along with the blue REML+HKSJ grand mean interval and amber 95 percent prediction interval."
width="1920" height="820" />

Figure 1: Left: Compounding 18-year native plant occupancy trajectories
for connected versus isolated SRS patches driven by +5% colonization and
-2% extinction turnover, highlighting how 3-year grant evaluations
capture only a small fraction of 18-year colonization credits. Right:
Forest plot of 10 replicated SRS landscape blocks (escalc(:lnRR)) with
the REML+HKSJ grand-mean 95% CI and 95% HTS site prediction interval.

```@raw html
</div>
```

### Replicated MBACI Robustness, Sensitivity-vs-VOI Inversion, and Horizon Myopia Audit

In Stage 4 (`EcologicalCausalInference`), the replicated 10-block MBACI
panel with CR2 cluster-robust standard errors and wild cluster bootstrap
recovers a highly robust native richness treatment effect of `+` 11.86
species (`SE =` 0.74). Both Cinelli–Hazlett omitted-variable sensitivity
\[$RV_q =$ 0.938; Cinelli and Hazlett (2020)\] and the VanderWeele–Ding
E-value \[8.82; VanderWeele and Ding (2017)\] confirm that an unmeasured
confounder would have to be implausibly strong to overturn the
experimental corridor effect. Across observational and experimental
study designs (`compare_causal_designs_voi`; Christie et al. (2019)),
unconfounded MBACI and RCT designs dominate observational Control–Impact
monitoring on Expected Net Benefit of Sampling (ENBS):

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
    ["Causal design", "Abs. bias", "Estimator SD", "Cost", "EVSI", "Net ENBS", "Blackwell def. vs RCT"],
    causal_rows;
    digits=3,
)
```

| Causal design | Abs. bias | Estimator SD | Cost | EVSI | Net ENBS | Blackwell def. vs RCT |
|:---|---:|---:|---:|---:|---:|---:|
| `ci` | 0.06 | 0.1 | 0.8 | 3.829 | 3.029 | 0.411 |
| `baci` | 0.009 | 0.109 | 1.8 | 3.491 | 1.691 | 0.424 |
| `mbaci` | 0.003 | 0.037 | 2.6 | 9.226 | 6.626 | 0.168 |
| `rct` | 0.0 | 0.022 | 3.5 | 11.297 | 7.797 | 0.0 |

In Stage 5 (`EcologicalSensitivity`; Saltelli et al. (2010); Strong et
al. (2014)), comparing quasi-Monte Carlo Sobol total-order sensitivity
against decision-analytic EVPPI exposes a classic **sensitivity–VOI
priority inversion** (`has_priority_inversion =` true, Kendall $\tau =$
-0.333): inter-annual prescribed-fire and climate noise
(`:prescribed_fire_climate_noise`) ranks **\#1** in Sobol total variance
because it fluctuates strongly across years, yet shifts connected and
isolated patches equally and therefore carries near-zero EVPPI.
Conversely, `:evaluation_horizon_yr`, `:credit_hazard_persistence`, and
`:matrix_permeability` drive the optimal switch between maintaining
isolated patches and investing in corridors.

In Stage 6 (`DecisionAnalysis` + `audit_resilience_side_effects`;
Canessa et al. (2015); Runge et al. (2011); Bishop (1978)), maximizing
the 18-year expected utility selects
**:corridor_plus_long_horizon_monitoring** (`EVPI =` 2.92). Crucially,
auditing a short-horizon 3-year KPI (`:short_horizon_3yr_kpi`) against
18-year colonization-credit and connectivity persistence guardrails
(`resilience_audit`) detects **:guardrail_shortfall**
(`coerced_resilience_detected =` true): optimizing the myopic 3-year KPI
selects :status_quo_isolated to avoid upfront corridor costs, breaching
both long-run biodiversity guardrails. Enforcing `75%` Safe Minimum
Standards restores **:corridor_plus_long_horizon_monitoring** at mixed
shadow cost 10.68 (13.64 pure). Moreover, a 3-year richness survey is a
strict Blackwell garbling (`is_garbling =` true, deficiency 0.573) of
multi-decade turnover monitoring (`EVSI =` 0 vs. 1.62).

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[short_horizon_3yr_kpi\] | E\[native_colonization_credit_margin\] | P(native_colonization_credit_margin \>= 0.68) | E\[connectivity_persistence_margin\] | P(connectivity_persistence_margin \>= 0.7) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `status_quo_isolated` (naive, Pareto) | 44.0 | 0.48 | 0.0 (breach) | 0.42 | 0.0 (breach) | 0.217 |
| `short_horizon_monitoring_only` (Pareto) | 43.391 | 0.5 | 0.0 (breach) | 0.44 | 0.0 (breach) | 0.0 |
| `immediate_corridor_creation` (Pareto) | 32.068 | 0.753 | 0.719 (breach) | 0.812 | 1.0 | 0.0 |
| `corridor_plus_long_horizon_monitoring` (guardrailed-pure, Pareto) | 30.356 | 0.833 | 0.958 | 0.861 | 1.0 | 0.783 |

``` julia
svv = sens.sensitivity_vs_voi
idx_p = Dict(n => i for (i, n) in enumerate(sens.parameter_names))
row_p = Dict(r.parameter => r for r in svv.rows)
p_ord = [
    :prescribed_fire_climate_noise,
    :evaluation_horizon_yr,
    :credit_hazard_persistence,
    :matrix_permeability,
]
p_lbl = ["Fire/climate\nnoise", "Evaluation\nhorizon", "Credit\npersistence", "Matrix\npermeability"]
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

voi_lbls = ["EVPI", "EVPPI\ncredit", "EVPPI\nmatrix", "EVPPI\nexotic", "EVSI\n3-yr", "EVSI\nlong-term"]
voi_vals = [
    voi[:evpi],
    voi[:evppi_credit_persistence],
    voi[:evppi_matrix_hostility],
    voi[:evppi_exotic_risk],
    voi[:evsi_short_3yr],
    voi[:evsi_long_turnover],
]
voi_cols = ["#333333", "#0072B2", "#56B4E9", "#CC79A7", "#D55E00", "#009E73"]

p2 = bar(
    1:6, voi_vals;
    xticks=(1:6, voi_lbls),
    xtickfontsize=8,
    color=voi_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Value of information (payoff units)",
    title="B. Corridor Research VOI Decomposition",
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
<div id="fig-srs-sensitivity-voi">
```

<img
src="19_srs_corridor_colonization_credits_files/figure-commonmark/fig-srs-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue with EVPPI percentage of EVPI in teal across fire/climate noise, evaluation horizon, credit persistence, and matrix permeability, showing fire/climate noise dominates variance yet has minimal VOI. Right panel displays EVPI, EVPPI components for credit persistence, matrix hostility, and exotic risk, and EVSI for 3-year versus multi-decade monitoring."
alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue with EVPPI percentage of EVPI in teal across fire/climate noise, evaluation horizon, credit persistence, and matrix permeability, showing fire/climate noise dominates variance yet has minimal VOI. Right panel displays EVPI, EVPPI components for credit persistence, matrix hostility, and exotic risk, and EVSI for 3-year versus multi-decade monitoring."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across SRS
uncertainties (EcologicalSensitivity.compare_sensitivity_vs_voi),
contrasting Sobol total-order variance share (blue) against EVPPI share
of EVPI (teal). Right: Finite-state decision VOI decomposition across
EVPI, EVPPI by uncertainty axis, and EVSI for a 3-year short survey
versus multi-decade turnover monitoring.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured knowledge gaps govern the multi-decadal extrapolation
and cross-landscape transfer of the Savannah River Site experiment.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_colonization_credit_asymptote` | `srs_asymptote_horizon_yr` | `:structural` | `:epistemic` | `:high` | 1.8 | Whether SRS corridor colonization credits plateau soon after year 18 or continue accumulating over 30-60 years under declining vs. constant colonization hazards. | Directly determines the multi-decadal net present biodiversity value of upfront corridor creation relative to short-horizon alternatives. | Modelled via EcologicalSensitivity horizon-vs-hazard Sobol/PRCC/VOI comparison and DecisionAnalysis EVPPI on credit-persistence states. | Continued multi-decadal annual floristic censusing of all 10 SRS blocks beyond year 20 coupled with functional-trait dispersal curves. |
| `gap_matrix_context_transfer` | `srs_matrix_permeability_decay` | `:parametric` | `:epistemic` | `:high` | 3.2 | External validity of 150 m x 25 m SRS savanna corridors when scaled to intensive agricultural, grazing, or peri-urban matrices. | High matrix hostility can alter both edge-mediated extinction inside corridors and relative colonization lift over isolated fragments. | Modelled via LandscapeConnectivity resistance scenarios, EcologicalMetaAnalysis block prediction intervals, and matrix-hostility decision states. | Replicated cross-landscape corridor MBACI experiments spanning timber, pasture, and arable matrices with standardized width-to-length ratios. |
| `gap_imperfect_detection_turnover` | `srs_detection_prob_baseline` | `:observational_proxy` | `:epistemic` | `:medium` | 1.1 | Influence of imperfect annual plant detection on naive colonization (+5%) and extinction (-2%) turnover rate estimates for rare understory species. | Unmodeled false absences inflate apparent extinction and re-colonization rates, biasing early-stage corridor effect estimates. | Modelled via EcologicalMonitoring multi-season dynamic occupancy (fit_dynamic_occupancy) and single- vs. multi-visit Shannon mutual information. | Double-observer multi-visit seasonal floristic surveys within SRS connected and isolated patches to separate detection from true turnover. |
| `gap_short_horizon_funding_myopia` | `srs_short_horizon_evaluation_bias` | `:governance_value_frame` | `:epistemic` | `:high` | 2.0 | Institutional mismatch between 3-5 year conservation funding evaluations and multi-decadal colonization-credit accrual. | Short-horizon KPI optimization systematically under-invests in habitat corridors because upfront costs occur immediately while diversity gains compound slowly. | Modelled via audit_resilience_side_effects contrasting 3-year observable KPI against 18-year latent colonization-credit guardrails and Blackwell deficiency. | Long-term statutory monitoring endowments and multi-decade BACI corridor evaluation charters decoupled from 3-year grant cycles. |
| `gap_corridor_exotic_dispersal_risk` | `srs_exotic_richness_surge` | `:structural` | `:mixed` | `:medium` | 1.5 | Whether the zero exotic-plant invasion surge documented across 18 years at SRS holds in landscapes with intense non-native propagule pressure. | If corridors facilitate invasive plants in heavily disturbed matrices, net native biodiversity payoffs could be partially offset. | Modelled via DecisionAnalysis exotic-pressure state axis and EVPPI decomposition. | Paired native and exotic propagule-pressure monitoring along corridor edges and interiors across anthropogenic disturbance gradients. |

## Reproducibility Boundary

To preserve transparent evidence provenance, Case Study 19 explicitly
separates published Savannah River Site empirical endpoints from new
decision-analytic and monitoring extensions:

- **Published Empirical Endpoints (Damschen et al. 2006, 2019):** The
  10-landscape, 5-patch experimental block geometry
  ($150\text{ m} \times 25\text{ m}$ open-savanna corridors vs. area-
  and edge-controlled winged and rectangular controls), 18-year annual
  longitudinal duration, +5% annual native colonization gain, -2% annual
  native extinction reduction, ~+14% cumulative native species richness
  advantage with no observed asymptote through year 18, and zero exotic
  plant invasion surge are anchored directly to the published SRS
  empirical record.
- **New Mechanistic & Decision-Analytic Extensions:** The
  graph-theoretic `PC`/`IIC`/`dPC` hostile-matrix resistance transfer
  (`LandscapeConnectivity`), synthetic 3-visit dynamic occupancy
  simulation (`EcologicalMonitoring`), simulated 10-block MBACI and
  causal design VOI comparison (`EcologicalCausalInference`),
  Sobol-vs-EVPPI horizon-myopia sensitivity analysis
  (`EcologicalSensitivity`), and 8-state expected-utility /
  chance-constrained `audit_resilience_side_effects` evaluation
  (`DecisionAnalysis`) are stylized quantitative extensions built on top
  of those empirical rates to test funding-horizon myopia and
  external-validity uncertainty. Parameters tagged `:knowledge_gap`
  (`:srs_asymptote_horizon_yr`, `:srs_matrix_permeability_decay`,
  `:srs_short_horizon_evaluation_bias`) represent unmeasured quantities
  whose decision impact is explicitly priced via EVPPI and EVSI rather
  than treated as settled field facts.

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
<div id="ref-Damschen2019" class="csl-entry">
```

Damschen, Ellen I., Lars A. Brudvig, Melissa A. Burt, et al. 2019.
“Ongoing Accumulation of Plant Diversity Through Habitat Connectivity in
an 18-Year Experiment.” *Science* 365 (6460): 1478–80.
<https://doi.org/10.1126/science.aax8992>.

```@raw html
</div>
```

```@raw html
<div id="ref-Damschen2006" class="csl-entry">
```

Damschen, Ellen I., Nick M. Haddad, John L. Orrock, Joshua J. Tewksbury,
and Douglas J. Levey. 2006. “Corridors Increase Plant Species Richness
at Large Scales.” *Science* 313 (5791): 1284–86.
<https://doi.org/10.1126/science.1130098>.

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
<div id="ref-NakagawaSantos2012" class="csl-entry">
```

Nakagawa, Shinichi, and Eduardo S. A. Santos. 2012. “Methodological
Issues and Advances in Biological Meta-Analysis.” *Evolutionary Ecology*
26 (5): 1253–74. <https://doi.org/10.1007/s10682-012-9555-5>.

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
