# Puget Sound Qualitative Watershed Network: Multi-Subsystem Press Responses, Realization Dependence, and Coordinated Management
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Signed Feedback Architecture, QPress Community Matrices, and
    Threshold Realization
    Dependence](#signed-feedback-architecture-qpress-community-matrices-and-threshold-realization-dependence)
  - [`(V, U, C)` Realization Attribution, Watershed Portfolio VOI, and
    Local-KPI Resilience
    Audit](#v-u-c-realization-attribution-watershed-portfolio-voi-and-local-kpi-resilience-audit)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

Ecosystem-based management of coupled land–sea watersheds requires
coordinating interventions across jurisdictional boundaries despite
incomplete quantitative parameterization. In Puget Sound, Washington,
U.S.A., Magel and Francis (2022) constructed a literature- and
expert-informed **qualitative social-ecological watershed network**
comprising **33 state nodes and 143 directed signed links** spanning
four interacting subsystems—**rural land use**, **urban
development/stormwater**, **freshwater riparian/stream habitats**, and
**estuarine ecosystems**—to evaluate five Vital Sign recovery
objectives: marine water quality, eelgrass (*Zostera marina*),
shellfish, Pacific salmon, and human wellbeing.

Using QPress-style Monte Carlo sampling of locally stable signed
community matrices (Levins 1974; Magel and Francis 2022), Magel and
Francis (2022) showed that **coordinated moderate urban and rural
management** simultaneously improves far more Puget Sound recovery
objectives than narrow single-realm urban or rural actions alone. Yet
qualitative signed digraphs introduce two fundamental methodological
tensions. First, unmeasured link magnitudes and opposing
social-ecological couplings (such as nearshore shoreline-armoring
restrictions affecting private property and ecosystem wellbeing in
opposite directions) create genuine sign indeterminacy (Özesmi and
Özesmi 2004; Baez and Chaudhuri 2025; IPBES 2022;
Pascual et al. 2023). Second, linear
community-matrix press responses ($-J^{-1}p$) assume smooth local
proportionality around an interior equilibrium (Gross and Feudel 2006;
Neubert and Caswell 1997; Arnoldi et al. 2016), whereas real estuarine
nursery and salmon life-cycle bottlenecks often behave as **nonlinear
AND-gated thresholds** (Wittmann et al. 2009; Gaucherel et al. 2021).
Keeping linear press-response realizations strictly distinct from
thresholded Boolean/ODE realizations reveals pronounced **realization
dependence** (Newman and Peres-Neto 2026).

Case Study 30 (`:puget_sound_qualitative_watershed`, category
`:published`) integrates seven pure-MIT packages—`CausalLoopDiagrams`,
`CommunityMatrices`, `DynamicalResilience`, `ResilienceCore`,
`LogicalEcologicalNetworks`, `EcologicalSensitivity`, and
`DecisionAnalysis`—plus `audit_resilience_side_effects` to couple
qualitative loop analysis with thresholded dynamical realizations and
watershed portfolio decision-making.

## Evidence Base and Parameter Provenance

We load the shared vignette helpers and audit Case Study 30’s literature
parameter ledger and structured knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = puget_sound_qualitative_watershed_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical architecture parameters", get(prov.grade_counts, :empirical, 0)],
        ["Expert-elicitation parameters", get(prov.grade_counts, :expert_elicitation, 0)],
        ["Proxy-taxon parameters", get(prov.grade_counts, :proxy_taxon, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                | Count |
|:-----------------------------------|------:|
| Total audited parameters           |    14 |
| Empirical architecture parameters  |     4 |
| Expert-elicitation parameters      |     5 |
| Proxy-taxon parameters             |     1 |
| Explicit :knowledge_gap parameters |     4 |
| Structured KnowledgeGap records    |     6 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Total social-ecological state nodes in the full Puget Sound qualitative watershed model** (`puget_network_node_count`) | 33.0 \[33.0, 33.0\] | nodes | `:empirical` | `:epistemic` | Puget Sound qualitative watershed network (Magel & Francis 2022, Frontiers in Marine Science) — Full literature- and expert-informed network spans 33 nodes across rural, urban, freshwater, and estuarine social-ecological subsystems. | (Magel and Francis 2022) |
| **Total directed signed interactions in the full Puget Sound qualitative watershed model** (`puget_network_link_count`) | 143.0 \[143.0, 143.0\] | signed links | `:empirical` | `:epistemic` | Puget Sound qualitative watershed network (Magel & Francis 2022) — 143 directed positive and negative links connect land-use drivers, hydrology, nearshore habitats, marine biota, and human wellbeing. | (Magel and Francis 2022) |
| **Number of coupled social-ecological watershed subsystems in the Puget Sound architecture** (`puget_subsystem_count`) | 4.0 \[4.0, 4.0\] | subsystems | `:empirical` | `:epistemic` | Puget Sound watershed-to-estuary system (rural, urban, freshwater, estuarine) — Couples rural land use, urban development/stormwater, freshwater riparian/stream systems, and estuarine recovery objectives. | (Magel and Francis 2022) |
| **Number of focal Puget Sound Vital Sign recovery objectives tracked across press scenarios** (`puget_recovery_objective_count`) | 5.0 \[4.0, 6.0\] | objectives | `:empirical` | `:epistemic` | Puget Sound recovery objectives (salmon, eelgrass, shellfish, marine water quality, human wellbeing) — Magel & Francis (2022) evaluated simultaneous favorable responses across multiple marine ecological and human-wellbeing objectives. | (Magel and Francis 2022) |
| **Baseline negative self-limitation diagonal weight enforced on community-matrix nodes** (`puget_self_limitation_diagonal`) | -1.0 \[-1.5, -0.5\] | dimensionless | `:expert_elicitation` | `:epistemic` | QPress qualitative loop-analysis stability convention — Negative diagonal self-damping represents density dependence and external buffering required for local Lyapunov stability in qualitative community matrices. | (Magel and Francis 2022; Levins 1974) |
| **Upper magnitude bound for uniform Monte Carlo sampling of signed off-diagonal link weights** (`puget_offdiagonal_weight_bound`) | 0.55 \[0.25, 1.0\] | dimensionless | `:expert_elicitation` | `:epistemic` | QPress Monte Carlo interaction-strength ensemble sampling — Retains only locally stable community matrices (max Re(lambda) \< 0) when evaluating linear press responses -J^-1 \* p. | (Magel and Francis 2022; Levins 1974; Gross and Feudel 2006) |
| **Sustained press magnitude of moderate urban stormwater and shoreline-restoration interventions** (`puget_urban_press_magnitude`) | 0.6 \[0.3, 1.0\] | press units | `:expert_elicitation` | `:mixed` | Puget Sound moderate urban-management press scenario — Represents sustained reductions in urban stormwater pollution and shoreline armoring across urbanised nearshore catchments. | (Magel and Francis 2022) |
| **Sustained press magnitude of moderate rural forest, riparian, and agricultural-runoff interventions** (`puget_rural_press_magnitude`) | 0.6 \[0.3, 1.0\] | press units | `:expert_elicitation` | `:mixed` | Puget Sound moderate rural-management press scenario — Represents sustained rural forest conservation, riparian restoration, and agricultural nutrient-runoff abatement. | (Magel and Francis 2022) |
| **Uncalibrated link-magnitude uncertainty width across the signed watershed interaction matrix** (`puget_link_weight_uncertainty_spread`) | 0.45 \[0.15, 0.9\] | weight width | `:knowledge_gap` | `:epistemic` | Qualitative watershed network without empirical per-capita Jacobian calibration — Qualitative sign models specify interaction directions but leave relative link magnitudes unmeasured, creating sign ambiguity where opposing feedback paths compete. | (Magel and Francis 2022; Levins 1974; Gross and Feudel 2006) |
| **Strength of nearshore eelgrass (Zostera marina) and water-quality coupling to juvenile salmon survival** (`puget_estuarine_eelgrass_salmon_coupling`) | 0.52 \[0.15, 0.9\] | dimensionless | `:knowledge_gap` | `:epistemic` | Puget Sound estuarine eelgrass-salmon nursery coupling — Determines how strongly estuarine habitat restoration translates into juvenile Chinook/coho salmon recovery relative to freshwater riparian gains. | (Magel and Francis 2022; Arnoldi et al. 2016; Neubert and Caswell 1997) |
| **Hill cooperativity steepness governing thresholded estuarine/salmon recovery ODE realizations** (`puget_nonlinear_threshold_steepness`) | 4.0 \[1.5, 8.0\] | Hill exponent | `:knowledge_gap` | `:epistemic` | Unmeasured nonlinear threshold curvature contrasting Boolean/HillCube ODEs with linear press models — Linear community-matrix press responses assume smooth local proportionality, whereas steep ecological thresholds (AND-gated freshwater + marine habitat) induce basin-switching and hysteresis. | (Wittmann et al. 2009; Gaucherel et al. 2021; Newman and Peres-Neto 2026) |
| **Outcome variance share driven by structural realization choice (linear QPress vs. thresholded Boolean/ODE)** (`puget_realization_divergence_share`) | 0.3 \[0.1, 0.6\] | variance fraction | `:knowledge_gap` | `:epistemic` | Structural realization dependence across qualitative ecological modelling formalisms — Quantified explicitly via EcologicalSensitivity.vuc_decomposition C-axis and DecisionAnalysis.ConceptionSet across linear press-response and thresholded ODE realizations. | (Magel and Francis 2022; Wittmann et al. 2009; Newman and Peres-Neto 2026; Owen 2014) |
| **Net signed coupling between nearshore development restrictions and near-term human wellbeing** (`puget_human_wellbeing_link_indeterminacy`) | 0.0 \[-0.75, 0.75\] | net polarity weight | `:proxy_taxon` | `:epistemic` | Proxy domain: participatory coastal social-ecological FCM and plural wellbeing literature — Retained explicitly as INDETERMINATE in the CausalLoopDiagrams Polarity rig because short-term regulatory compliance costs and long-term cultural/shellfish/salmon benefits pull in opposite directions. *(transfer bias: Social-ecological wellbeing polarity heterogeneity anchored to coastal participatory FCM syntheses.)* | (Magel and Francis 2022; Özesmi and Özesmi 2004; IPBES 2022; Pascual et al. 2023) |
| **Safe Minimum Standard confidence level (1 - alpha) protecting cross-realm objective breadth and basin security** (`puget_sms_objective_guardrail_prob`) | 0.75 \[0.55, 0.95\] | probability | `:expert_elicitation` | `:epistemic` | Ecosystem-based watershed recovery governance guardrails — Prevents cheaper single-jurisdiction interventions from being chosen when they leave estuarine recovery objectives stagnant or trapped below ecological thresholds. | (Bishop 1978; Rockafellar and Uryasev 2000; Rist et al. 2014; Runge et al. 2011) |

## Multi-Package Mechanistic Analysis

We run `run_puget_sound_qualitative_watershed(seed=2026)` across all six
analytical stages and summarize the live diagnostic benchmarks.

``` julia
res = run_puget_sound_qualitative_watershed(seed=2026)
cld_st = res.stages.watershed_cld
qp = res.stages.qpress_community_matrices
thr = res.stages.threshold_realization_contrast
vuc_st = res.stages.sensitivity_vuc
dec = res.stages.decision
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / decision benchmark"],
    [
        ["Core aggregated CLD topology", "$(Int(res.metrics[:cld_n_nodes])) nodes, $(Int(res.metrics[:cld_n_links])) links", "Loops: $(Int(res.metrics[:cld_n_loops])) ($(Int(res.metrics[:cld_n_reinforcing_loops])) reinforcing, $(Int(res.metrics[:cld_n_balancing_loops])) balancing); $(Int(res.metrics[:cld_n_indeterminate_links])) INDETERMINATE link"],
        ["QPress stable acceptance fraction", res.metrics[:qpress_stability_acceptance], "$(qp.n_stable)/$(qp.n_draws) stable draws; mean resilience = $(fmt(res.metrics[:qpress_mean_resilience]; digits=3)), reactivity = $(fmt(res.metrics[:qpress_mean_reactivity]; digits=3))"],
        ["Mean favorable objectives (coord. vs. urban)", res.metrics[:qpress_favorable_objectives_coordinated], "out of 5 (vs. urban $(fmt(res.metrics[:qpress_favorable_objectives_urban]; digits=2)), rural $(fmt(res.metrics[:qpress_favorable_objectives_rural]; digits=2)), status quo $(fmt(res.metrics[:qpress_favorable_objectives_status_quo]; digits=2)))"],
        ["All-5 objectives favorable prob. (coord.)", res.metrics[:qpress_all5_favorable_prob_coordinated], "Simultaneous multi-objective win across marine & wellbeing Vital Signs"],
        ["Realization divergence on urban Salmon", res.metrics[:realization_salmon_divergence], "Linear QPress prob = $(fmt(res.metrics[:qpress_salmon_prob_urban]; digits=3)) vs. HillCube ODE = $(fmt(res.metrics[:threshold_ode_salmon_urban]; digits=3))"],
        ["HillCube basin stability (coord. vs. urban)", res.metrics[:threshold_basin_stability_coordinated], "Urban-only basin stability = $(fmt(res.metrics[:threshold_basin_stability_urban]; digits=3)); local recovery rate = $(fmt(res.metrics[:threshold_local_recovery_rate_coordinated]; digits=3))"],
        ["(V, U, C) Shapley shares (%)", "$(fmt(100.0 * res.metrics[:vuc_shapley_v]; digits=1)) / $(fmt(100.0 * res.metrics[:vuc_shapley_u]; digits=1)) / $(fmt(100.0 * res.metrics[:vuc_shapley_c]; digits=1))", "Aleatory marine (V) / Link weights (U) / Realization choice (C)"],
        ["Recommended strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); Integrated EVSI = $(fmt(voi[:evsi_integrated_monitoring]; digits=2)) (ENBS = $(fmt(voi[:enbs_integrated_monitoring]; digits=2)))"],
        ["Local KPI resilience audit class", ra.divergence_class, "Guardrailed pure: $(ra.guardrailed_pure_action); mixed shadow cost = $(fmt(ra.shadow_cost_mixed; digits=2))"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / decision benchmark |
|:---|---:|---:|
| Core aggregated CLD topology | 12 nodes, 27 links | Loops: 29 (29 reinforcing, 0 balancing); 1 INDETERMINATE link |
| QPress stable acceptance fraction | 1.0 | 300/300 stable draws; mean resilience = 0.315, reactivity = -0.177 |
| Mean favorable objectives (coord. vs. urban) | 4.99 | out of 5 (vs. urban 4.65, rural 1.95, status quo 0) |
| All-5 objectives favorable prob. (coord.) | 0.99 | Simultaneous multi-objective win across marine & wellbeing Vital Signs |
| Realization divergence on urban Salmon | 0.797 | Linear QPress prob = 0.797 vs. HillCube ODE = 0.0 |
| HillCube basin stability (coord. vs. urban) | 1.0 | Urban-only basin stability = 0.542; local recovery rate = 0.357 |
| (V, U, C) Shapley shares (%) | 7.1 / 6.8 / 86.1 | Aleatory marine (V) / Link weights (U) / Realization choice (C) |
| Recommended strategy (MEU) | `coordinated_urban_rural` | EVPI = 2.99; Integrated EVSI = 0.86 (ENBS = 0.46) |
| Local KPI resilience audit class | `guardrail_shortfall` | Guardrailed pure: coordinated*urban*rural; mixed shadow cost = 5.43 |

### Signed Feedback Architecture, QPress Community Matrices, and Threshold Realization Dependence

In Stage 1 (`CausalLoopDiagrams`; Baez and Chaudhuri (2025)), the
12-node, 27-link core representation of the 33-node, 143-link Magel and
Francis (2022) Puget Sound watershed architecture preserves 1 explicit
`INDETERMINATE` social-ecological link
(`ShorelineArmoring -> HumanWellbeing`) inside the exact `Polarity` sign
rig, enumerates 29 feedback loops (29 reinforcing, 0 balancing), and
evaluates quasi-sign stability (`fraction =` 0.002).

In Stage 2 (`CommunityMatrices` + `ResilienceCore`; Levins (1974);
Neubert and Caswell (1997); Arnoldi et al. (2016); Arnoldi et al.
(2018)), Monte Carlo QPress sampling draws 300 interaction matrices
conditioned on local Lyapunov stability (300 stable matrices retained,
acceptance 1.0, mean asymptotic resilience 0.315, mean reactivity
-0.177). Evaluating linear press responses $-J^{-1}p$ across all five
Puget Sound recovery objectives reproduces the central management result
of Magel and Francis (2022): **`:coordinated_urban_rural`** improves
**4.99 / 5** objectives on average (with 99% probability of lifting all
five simultaneously), decisively outperforming `:moderate_urban_only`
(4.65 / 5), `:moderate_rural_only` (1.95 / 5), and `:status_quo` (0 /
5).

In Stage 3 (`LogicalEcologicalNetworks`; Wittmann et al. (2009);
Gaucherel et al. (2021)), a companion thresholded Boolean and
`NormalizedHillCube` / `BooleCube` ODE realization of the estuarine
recovery subnetwork (`FreshwaterQuality`, `MarineWaterQuality`,
`Eelgrass`, `Shellfish`, `Salmon`) tests **realization dependence** when
juvenile salmon recovery requires *both* intact rural freshwater quality
and urban nearshore eelgrass (`AND`-gated coupling). Starting from a
degraded estuary, single-realm `:moderate_urban_only` yields partial
favorable salmon response under smooth linear QPress (0.797), yet
**collapses to 0.0** in the thresholded `NormalizedHillCube` ODE
(`salmon_reachable =` false, realization gap 0.797). Only
**`:coordinated_urban_rural`** unlocks the recovered salmon attractor
(`terminal Salmon =` 0.998, `full_recovery_reachable =` true, pulse
basin stability 1.0 vs. 0.542 for urban-only).

``` julia
objs = [:MarineWaterQuality, :Eelgrass, :Shellfish, :Salmon, :HumanWellbeing]
obj_lbls = ["Marine\nWQ", "Eelgrass", "Shellfish", "Salmon", "Human\nwellbeing"]
xo = collect(1:5)
p_urb = [100.0 * qp.favorable_prob_by_action[:moderate_urban_only][o] for o in objs]
p_rur = [100.0 * qp.favorable_prob_by_action[:moderate_rural_only][o] for o in objs]
p_crd = [100.0 * qp.favorable_prob_by_action[:coordinated_urban_rural][o] for o in objs]

p1 = bar(
    xo .- 0.25, p_urb;
    bar_width=0.23,
    color="#56B4E9",
    label="Urban only",
    xticks=(xo, obj_lbls),
    xtickfontsize=8,
    ylabel="Favorable QPress response (%)",
    title="A. QPress Multi-Objective Press Responses",
    ylims=(0.0, 118.0),
    legend=:topleft,
)
bar!(p1, xo, p_rur; bar_width=0.23, color="#E69F00", label="Rural only")
bar!(p1, xo .+ 0.25, p_crd; bar_width=0.23, color="#009E73", label="Coordinated urban+rural")

xr = collect(1:2)
r_lbls = ["Moderate\nurban only", "Coordinated\nurban + rural"]
lin_s = [100.0 * res.metrics[:qpress_salmon_prob_urban], 100.0 * res.metrics[:qpress_salmon_prob_coordinated]]
ode_s = [100.0 * res.metrics[:threshold_ode_salmon_urban], 100.0 * res.metrics[:threshold_ode_salmon_coordinated]]
bas_s = [100.0 * res.metrics[:threshold_basin_stability_urban], 100.0 * res.metrics[:threshold_basin_stability_coordinated]]

p2 = bar(
    xr .- 0.24, lin_s;
    bar_width=0.22,
    color="#0072B2",
    label="Linear QPress Salmon prob.",
    xticks=(xr, r_lbls),
    xtickfontsize=9,
    ylabel="Recovery / stability (%)",
    title="B. Linear QPress vs. Thresholded ODE",
    ylims=(0.0, 122.0),
    legend=:topleft,
)
bar!(p2, xr, ode_s; bar_width=0.22, color="#D55E00", label="HillCube ODE terminal Salmon")
bar!(p2, xr .+ 0.24, bas_s; bar_width=0.22, color="#009E73", label="HillCube pulse basin stability")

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
<div id="fig-puget-qpress-realization">
```

<img
src="30_puget_sound_qualitative_watershed_files/figure-commonmark/fig-puget-qpress-realization-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel compares QPress favorable-response probabilities across Marine Water Quality, Eelgrass, Shellfish, Salmon, and Human Wellbeing for urban-only in sky blue, rural-only in amber, and coordinated urban plus rural management in teal, with coordinated management achieving the highest probabilities on all five objectives. Right panel contrasts urban-only versus coordinated management across linear QPress Salmon probability in blue, thresholded HillCube ODE Salmon recovery in vermilion, and HillCube basin stability in teal, highlighting a sharp collapse for urban-only under nonlinear threshold dynamics."
alt="Two-panel bar chart. Left panel compares QPress favorable-response probabilities across Marine Water Quality, Eelgrass, Shellfish, Salmon, and Human Wellbeing for urban-only in sky blue, rural-only in amber, and coordinated urban plus rural management in teal, with coordinated management achieving the highest probabilities on all five objectives. Right panel contrasts urban-only versus coordinated management across linear QPress Salmon probability in blue, thresholded HillCube ODE Salmon recovery in vermilion, and HillCube basin stability in teal, highlighting a sharp collapse for urban-only under nonlinear threshold dynamics."
width="1920" height="820" />

Figure 1: Left: QPress Monte Carlo favorable-response probabilities
across all five Puget Sound Vital Sign recovery objectives under
moderate urban-only (sky blue), moderate rural-only (amber), and
coordinated urban+rural (teal) press perturbations. Right:
Realization-dependence contrast between linear QPress Salmon favorable
probability (blue), thresholded NormalizedHillCube ODE terminal Salmon
level (vermilion), and HillCube pulse basin stability (teal),
demonstrating that single-realm urban-only action fails to escape the
degraded basin under nonlinear AND-gated thresholds.

```@raw html
</div>
```

### `(V, U, C)` Realization Attribution, Watershed Portfolio VOI, and Local-KPI Resilience Audit

In Stage 4 (`EcologicalSensitivity`; Owen (2014); Newman and Peres-Neto
(2026)), exact 3-axis functional ANOVA Shapley decomposition
(`vuc_decomposition`) over the balanced
`4 (V: marine hydroclimate anomaly) × 4 (U: link-weight regime) × 3 (C: linear_qpress, boole_cube_ode, normalized_hill_ode)`
tensor quantifies why single-realm predictions diverge:

``` julia
vuc = vuc_st.vuc_result
vuc_rows = [
    ["Aleatory marine variability (V)", vuc.first_order.V, vuc.total_effect.V, vuc.shapley.V, "Irreducible inter-annual oceanographic anomaly"],
    ["Epistemic link weights (U)", vuc.first_order.U, vuc.total_effect.U, vuc.shapley.U, "Data-reducible via watershed-to-estuary flux surveys"],
    ["Realization choice (C)", vuc.first_order.C, vuc.total_effect.C, vuc.shapley.C, "Structural formalism: linear QPress vs. threshold ODE"],
]
md_table(
    ["(V, U, C) uncertainty axis", "First-order S_i", "Total S_Ti", "Shapley share", "Management implication"],
    vuc_rows;
    digits=3,
)
```

| (V, U, C) uncertainty axis | First-order S_i | Total S_Ti | Shapley share | Management implication |
|:---|---:|---:|---:|---:|
| Aleatory marine variability (V) | 0.068 | 0.075 | 0.071 | Irreducible inter-annual oceanographic anomaly |
| Epistemic link weights (U) | 0.065 | 0.073 | 0.068 | Data-reducible via watershed-to-estuary flux surveys |
| Realization choice (C) | 0.858 | 0.865 | 0.861 | Structural formalism: linear QPress vs. threshold ODE |

Structural realization choice **`C` accounts for 86.1%** of exact
Shapley variance (`aleatory V =` 7.1%, `epistemic link weights U =`
6.8%).

In Stage 5 (`DecisionAnalysis`; Canessa et al. (2015); Runge et al.
(2011)), maximizing expected watershed recovery utility across 8 states
(`strongCoup/weakCoup` $\times$ `linearDyn/threshDyn` $\times$
`wbSynergy/wbTradeoff`) selects **:coordinated_urban_rural** (`MEU =`
94.07). Across the three-prior `CredalSet`, `GammaMaximin` robust EVPI
is 4.24 (range \[1.77, 4.24\]). Resolving uncertainty yields `EVPI =`
2.99, led by `:evppi_structural_realization` (2.79), whereas
`:evppi_link_weight_coupling` (0) and `:evppi_wellbeing_polarity` (0)
contribute less individually unless paired with threshold diagnostics.
Integrated rural–urban–freshwater–estuarine Vital Signs monitoring
delivers `EVSI =` 0.86 and positive net benefit `ENBS =` 0.46. On the
representational `ConceptionSet` (`:linear_qpress`
vs. `:threshold_ode`), `conception_audit` confirms **:consensus_now**
agreement structure (`post_info_consensus_prob =` 1).

In Stage 6 (`audit_resilience_side_effects`; Bishop (1978); Rockafellar
and Uryasev (2000); Rist et al. (2014)), optimizing narrow local
jurisdiction cost-efficiency (`:local_jurisdiction_cost_efficiency`)
naively selects :moderate_urban_only, triggering
**:guardrail_shortfall** (`coerced_resilience_detected =` true) by
breaching both cross-realm objective breadth and nonlinear threshold
basin-security guardrails. Enforcing `75%` Safe Minimum Standards
restores **:coordinated_urban_rural** at mixed shadow cost 5.43 (7.24
pure). Monitoring freshwater water-quality compliance alone is a strict
Blackwell garbling (`is_garbling =` true, deficiency 0.528) of
integrated watershed-to-estuary monitoring.

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[local_jurisdiction_cost_efficiency\] | E\[cross_realm_objective_breadth\] | P(cross_realm_objective_breadth \>= 0.72) | E\[threshold_basin_security\] | P(threshold_basin_security \>= 0.75) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `status_quo` | 48.0 | 0.05 | 0.0 (breach) | 0.12 | 0.0 (breach) | 0.0 |
| `moderate_urban_only` (naive, Pareto) | 79.04 | 0.598 | 0.5 (breach) | 0.581 | 0.0 (breach) | 0.25 |
| `moderate_rural_only` | 74.2 | 0.396 | 0.0 (breach) | 0.42 | 0.0 (breach) | 0.0 |
| `coordinated_urban_rural` (guardrailed-pure, Pareto) | 71.8 | 0.977 | 1.0 | 0.95 | 1.0 | 0.75 |

``` julia
xv = collect(1:3)
v_lbls = ["Aleatory\nmarine (V)", "Link\nweights (U)", "Realization\nchoice (C)"]
s1_v = 100.0 .* [vuc.first_order.V, vuc.first_order.U, vuc.first_order.C]
sh_v = 100.0 .* [vuc.shapley.V, vuc.shapley.U, vuc.shapley.C]
st_v = 100.0 .* [vuc.total_effect.V, vuc.total_effect.U, vuc.total_effect.C]

p1 = bar(
    xv .- 0.24, s1_v;
    bar_width=0.22,
    color="#56B4E9",
    label="First-order S_i",
    xticks=(xv, v_lbls),
    xtickfontsize=8,
    ylabel="Variance share (%)",
    title="A. (V, U, C) Realization Decomposition",
    ylims=(0.0, max(maximum(st_v), maximum(sh_v)) * 1.28),
    legend=:topleft,
)
bar!(p1, xv, sh_v; bar_width=0.22, color="#0072B2", label="Exact Shapley")
bar!(p1, xv .+ 0.24, st_v; bar_width=0.22, color="#E69F00", label="Total effect S_Ti")

voi_lbls = ["EVPI", "EVPPI\ncoupling", "EVPPI\nrealiz.", "EVPPI\nwellbeing", "EVSI\ninteg.", "ENBS\ninteg."]
voi_vals = [
    voi[:evpi],
    voi[:evppi_link_weight_coupling],
    voi[:evppi_structural_realization],
    voi[:evppi_wellbeing_polarity],
    voi[:evsi_integrated_monitoring],
    voi[:enbs_integrated_monitoring],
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
    title="B. Watershed Research VOI Decomposition",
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
<div id="fig-puget-vuc-voi">
```

<img
src="30_puget_sound_qualitative_watershed_files/figure-commonmark/fig-puget-vuc-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel displays grouped bars for first-order S_i in sky blue, exact Shapley share in blue, and total effect S_Ti in amber across aleatory marine variability V, epistemic link weights U, and realization choice C, showing realization choice C accounts for a major share of outcome spread. Right panel shows vertical bars for EVPI, EVPPI for link-weight coupling, structural realization, and wellbeing polarity, plus EVSI and ENBS of integrated watershed-to-estuary monitoring."
alt="Two-panel bar chart. Left panel displays grouped bars for first-order S_i in sky blue, exact Shapley share in blue, and total effect S_Ti in amber across aleatory marine variability V, epistemic link weights U, and realization choice C, showing realization choice C accounts for a major share of outcome spread. Right panel shows vertical bars for EVPI, EVPPI for link-weight coupling, structural realization, and wellbeing polarity, plus EVSI and ENBS of integrated watershed-to-estuary monitoring."
width="1920" height="800" />

Figure 2: Left: Exact three-axis (V, U, C) functional ANOVA
decomposition of single-realm urban-only recovery variance across
aleatory marine variability (V), epistemic link weights (U), and
structural realization choice (C: linear QPress vs. BooleCube
vs. NormalizedHillCube), plotting first-order S_i (sky blue), exact
Shapley share (blue), and total effect S_Ti (amber). Right: Puget Sound
watershed research VOI decomposition across EVPI, per-gap EVPPI, and
EVSI/ENBS of integrated watershed-to-estuary Vital Signs monitoring.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Six structured knowledge gaps govern uncalibrated interaction
magnitudes, estuarine threshold steepness, realization dependence, and
plural human-wellbeing trade-offs (Magel and Francis 2022; IPBES 2022;
Pascual et al. 2023).

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_link_weight_magnitudes` | `puget_link_weight_uncertainty_spread` | `:parametric` | `:epistemic` | `:high` | 1.8 | Relative interaction magnitudes across the 143 signed Puget Sound watershed links are unmeasured, leaving sign responses uncertain whenever reinforcing and balancing pathways oppose. | Can reduce directional determinacy on marine water quality, shellfish, and human wellbeing under partial single-realm interventions. | Propagated via QPress Monte Carlo stable community-matrix sampling, press_sign_determinacy, and the epistemic U-axis of vuc_decomposition. | Empirical watershed-to-estuary flux monitoring and targeted structural-equation calibration of high-leverage freshwater-marine links. |
| `gap_estuarine_feedback_strength` | `puget_estuarine_eelgrass_salmon_coupling` | `:parametric` | `:epistemic` | `:high` | 1.7 | The quantitative strength of nearshore eelgrass, marine water quality, and juvenile salmon nursery feedbacks remains uncertain across Puget Sound sub-basins. | Determines whether urban nearshore restoration alone suffices to lift salmon populations or must be paired with rural freshwater riparian recovery. | Evaluated via link-weight regime states in DecisionAnalysis, EVPPI, and press-response probability envelopes. | Paired nearshore eelgrass mapping, acoustic juvenile-salmon survival telemetry, and estuary water-quality monitoring. |
| `gap_nonlinear_threshold_steepness` | `puget_nonlinear_threshold_steepness` | `:parametric` | `:epistemic` | `:high` | 1.6 | The Hill cooperativity steepness and threshold sharpness of Puget Sound estuarine eelgrass and juvenile salmon recovery curves are unmeasured. | Steeper thresholds widen the divergence between smooth linear press-response predictions and nonlinear basin-switching dynamics under single-realm interventions. | Propagated through NormalizedHillCube versus BooleCube ODE simulations and local_recovery_rate / pulse_basin_stability diagnostics. | Empirical dose-response and habitat-threshold surveys linking nearshore eelgrass density and freshwater flow to juvenile salmon outmigration survival. |
| `gap_linear_press_vs_threshold_realization` | `puget_realization_divergence_share` | `:structural` | `:epistemic` | `:high` | 1.5 | Linear local press-perturbation community matrices (-J^-1 p) assume smooth interior equilibria, whereas thresholded Boolean/HillCube ODE realizations introduce nonlinear AND-gating and regime shifts. | Under linear press response, single-realm actions yield partial proportional gains; under thresholded Boolean/ODE dynamics, single-realm action can fail entirely to escape the degraded basin. | Explicitly contrasted between CommunityMatrices QPress ensembles and LogicalEcologicalNetworks Boolean/HillCube ODE realizations, quantified by vuc_decomposition (C-axis) and ConceptionSet. | Empirical threshold-detection studies across degraded-to-recovered Puget Sound estuaries comparing linear stress-response against tipping-point dynamics. |
| `gap_single_realm_kpi_proxy_blindness` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 1.4 | Monitoring only freshwater water-quality compliance metrics is a Blackwell garbling that misses cross-realm estuarine eelgrass, shellfish, and threshold salmon responses. | Makes narrower single-jurisdiction interventions appear cost-effective on local metrics while failing ecosystem-wide Puget Sound recovery objectives. | Quantified via audit_resilience_side_effects Blackwell deficiency and is_garbling against integrated watershed-to-estuary monitoring. | Coordinated multi-realm Vital Signs monitoring integrating upland hydrology, nearshore eelgrass/shellfish beds, and salmon survival. |
| `gap_human_wellbeing_tradeoff_frame` | `puget_human_wellbeing_link_indeterminacy` | `:governance_value_frame` | `:epistemic` | `:medium` | 1.0 | Stakeholders disagree on how near-term urban/rural land-use compliance costs weigh against long-term salmon, shellfish, and cultural wellbeing benefits. | Induces sign indeterminacy on HumanWellbeing links and shifts optimal management rankings across value frames. | Preserved as INDETERMINATE in the CausalLoopDiagram Polarity rig and propagated through wellbeing-coupling states and CredalSet robust EVPI. | Participatory multi-stakeholder and Tribal co-management elicitation of Puget Sound human-wellbeing indicators and acceptable trade-offs. |

## Reproducibility Boundary

To preserve transparent evidence provenance, Case Study 30 explicitly
separates published Puget Sound qualitative watershed findings from new
dynamical and decision-analytic extensions:

- **Published Empirical & Network Endpoints (Magel and Francis 2022):**
  The four-subsystem Puget Sound watershed architecture (33 nodes, 143
  signed links across rural, urban, freshwater, and estuarine realms),
  five focal recovery objectives (marine water quality, eelgrass,
  shellfish, salmon, human wellbeing), QPress-style stable
  community-matrix press perturbation methodology, and key finding that
  coordinated urban and rural interventions outperform single-realm
  interventions across simultaneous recovery objectives are anchored
  directly to Magel and Francis (2022) (*Frontiers in Marine Science*
  `10.3389/fmars.2022.1012019`).
- **New Mechanistic & Decision-Analytic Extensions:** The aggregated
  12-node, 27-link `CausalLoopDiagrams` core network with explicit
  `INDETERMINATE` social-ecological polarity, `CommunityMatrices` /
  `ResilienceCore` asymptotic resilience and reactivity profiling,
  companion `LogicalEcologicalNetworks` AND-gated Boolean and
  `NormalizedHillCube` / `BooleCube` ODE threshold contrast with pulse
  basin stability, exact `(V, U, C)` Shapley realization decomposition
  (`EcologicalSensitivity`), 8-state `CredalSet` / `ConceptionSet` /
  `EVPI` / `EVPPI` / `EVSI` evaluation (`DecisionAnalysis`), and
  `audit_resilience_side_effects` Blackwell garbling audit of
  freshwater-only monitoring are new extensions built atop the published
  qualitative architecture. Parameters tagged `:knowledge_gap`
  (`:puget_link_weight_uncertainty_spread`,
  `:puget_estuarine_eelgrass_salmon_coupling`,
  `:puget_nonlinear_threshold_steepness`,
  `:puget_realization_divergence_share`) represent uncalibrated
  structural quantities explicitly priced via EVPPI and `(V, U, C)`
  attribution.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-Arnoldi2018Recovery" class="csl-entry">
```

Arnoldi, Jean-François, Azenor Bideault, Michel Loreau, and Bart
Haegeman. 2018. “How Ecosystems Recover from Pulse Perturbations: A
Theory of Short- to Long-Term Responses.” *Journal of Theoretical
Biology* 436: 79–92. <https://doi.org/10.1016/j.jtbi.2017.10.003>.

```@raw html
</div>
```

```@raw html
<div id="ref-Arnoldi2016" class="csl-entry">
```

Arnoldi, Jean-François, Michel Loreau, and Bart Haegeman. 2016.
“Resilience, Reactivity and Variability: A Mathematical Comparison of
Ecological Stability Measures.” *Journal of Theoretical Biology* 389:
47–59. <https://doi.org/10.1016/j.jtbi.2015.10.012>.

```@raw html
</div>
```

```@raw html
<div id="ref-BaezChaudhuri2025" class="csl-entry">
```

Baez, John C., and Adittya Chaudhuri. 2025. *Graphs With Polarities*.
<https://doi.org/10.48550/arXiv.2506.23375>.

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
<div id="ref-Gaucherel2021ConservationDiscreteEvents" class="csl-entry">
```

Gaucherel, Cédric, C. Carpentier, I. R. Geijzendorffer, C. Noûs, and
Franck Pommereau. 2021. “Discrete-Event Models for Conservation
Assessment of Integrated Ecosystems.” *Ecological Informatics* 61:
101205. <https://doi.org/10.1016/j.ecoinf.2020.101205>.

```@raw html
</div>
```

```@raw html
<div id="ref-GrossFeudel2006GeneralizedModels" class="csl-entry">
```

Gross, Thilo, and Ulrike Feudel. 2006. “Generalized Models as a
Universal Approach to the Analysis of Nonlinear Dynamical Systems.”
*Physical Review E* 73 (1): 016205.
<https://doi.org/10.1103/PhysRevE.73.016205>.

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
<div id="ref-Levins1974QualitativeAnalysis" class="csl-entry">
```

Levins, Richard. 1974. “Discussion Paper: The Qualitative Analysis of
Partially Specified Systems.” *Annals of the New York Academy of
Sciences* 231 (1): 123–38.
<https://doi.org/10.1111/j.1749-6632.1974.tb20562.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-MagelFrancis2022" class="csl-entry">
```

Magel, Caitlin L., and Tessa B. Francis. 2022. “Evaluating
Ecosystem-Based Management Alternatives for the Puget Sound, U.S.A.
Social-Ecological System Using Qualitative Watershed Models.” *Frontiers
in Marine Science* 9: 1012019.
<https://doi.org/10.3389/fmars.2022.1012019>.

```@raw html
</div>
```

```@raw html
<div id="ref-NeubertCaswell1997" class="csl-entry">
```

Neubert, Michael G., and Hal Caswell. 1997. “Alternatives to Resilience
for Measuring the Responses of Ecological Systems to Perturbations.”
*Ecology* 78 (3): 653–65.
[https://doi.org/10.1890/0012-9658(1997)078\[0653:ATRFMT\]2.0.CO;2](https://doi.org/10.1890/0012-9658(1997)078[0653:ATRFMT]2.0.CO;2).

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
<div id="ref-Owen2014" class="csl-entry">
```

Owen, Art B. 2014. “Sobol’ Indices and Shapley Value.” *SIAM/ASA Journal
on Uncertainty Quantification* 2 (1): 245–51.
<https://doi.org/10.1137/130936233>.

```@raw html
</div>
```

```@raw html
<div id="ref-OzesmiOzesmi2004EcologicalFCM" class="csl-entry">
```

Özesmi, Uygar, and Stacy L. Özesmi. 2004. “Ecological Models Based on
People’s Knowledge: A Multi-Step Fuzzy Cognitive Mapping Approach.”
*Ecological Modelling* 176 (1–2): 43–64.
<https://doi.org/10.1016/j.ecolmodel.2003.10.027>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pascual2023" class="csl-entry">
```

Pascual, Unai, Patricia Balvanera, Christopher B.
Anderson, et al. 2023. “Diverse Values of Nature for
Sustainability.” *Nature* 620 (7975): 813–23.
<https://doi.org/10.1038/s41586-023-06406-9>.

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
<div id="ref-Wittmann2009TransformingBoolean" class="csl-entry">
```

Wittmann, Dominik M., Jan Krumsiek, Julio Saez-Rodriguez, Douglas A.
Lauffenburger, Steffen Klamt, and Fabian J. Theis. 2009. “Transforming
Boolean Models to Continuous Models: Methodology and Application to
T-Cell Receptor Signaling.” *BMC Systems Biology* 3: 98.
<https://doi.org/10.1186/1752-0509-3-98>.

```@raw html
</div>
```

```@raw html
</div>
```
