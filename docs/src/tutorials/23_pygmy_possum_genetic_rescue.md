# Mount Buller Mountain Pygmy Possum (Burramys parvus) Genetic Rescue: Heterosis, F2 Recombination Risk, and Habitat Confounding Attribution
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Lynch Epistasis, Genotype-Stratified Demography, and 30-Year
    Extinction-Vortex
    PVA](#lynch-epistasis-genotype-stratified-demography-and-30-year-extinction-vortex-pva)
  - [Confounding Attribution, Sensitivity-vs-VOI Inversion, and
    F1-Census KPI
    Audit](#confounding-attribution-sensitivity-vs-voi-inversion-and-f1-census-kpi-audit)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

The critically endangered mountain pygmy possum (*Burramys parvus*)
population on Mount Buller, Victoria, Australia, experienced severe
demographic collapse and genetic erosion following ski-resort habitat
fragmentation, declining to an isolated bottleneck of roughly 20–38
adults with extreme loss of genetic diversity (Weeks et al. 2017). In
October 2011, conservation managers initiated male-mediated genetic
rescue by translocating **6 unrelated males** from Mount Higginbotham
(followed by a second cohort of 6 males in 2014). The immediate
biological response became a landmark mammalian demonstration of genetic
rescue: **F1 hybrid individuals achieved 2.60$\times$ higher relative
fitness than inbred Mount Buller residents in 2012**, hybrid females
exhibited markedly higher annual survival (`0.76` vs. `0.48`) and larger
pouch-young litters (`~3.6` young approaching the 4-teat marsupial
maximum), and total census abundance rebounded rapidly within five years
(Weeks et al. 2017; Whiteley et al. 2015).

Despite this dramatic short-term rebound, translating the Mount Buller
outcome into durable long-term management exposes three intertwined
quantitative-genetic and causal-inference challenges:

1.  **F1 heterosis versus F2 recombination breakdown:** Strong F1
    dominance heterosis can mask additive-by-additive epistatic
    breakdown (`aa`) once donor and resident genomes recombine in F2 and
    backcross generations (Lynch 1991; Frankham et al. 2011; Gharrett et
    al. 1999).
2.  **Ryman–Laikre dilution and local-allele swamping:** Repeated
    unmonitored pulses from a narrow donor cohort risk swamping locally
    adapted Mount Buller alpine microhabitat traits and depressing
    effective population size relative to the revised $N_e \ge 100$
    benchmark (Ryman and Laikre 1991; Frankham et al. 2014; Aitken and
    Whitlock 2013; Bell et al. 2025).
3.  **Confounding with concurrent habitat and predator management:**
    Because alpine boulder-field corridor restoration and fox/cat
    baiting coincided with male translocation, trapping-only census
    counts cannot cleanly separate genetic rescue from ecological threat
    abatement (Weeks et al. 2017; Christie et al. 2019; Underwood 1994).

Case Study 23 (`:pygmy_possum_genetic_rescue`, category `:published`)
integrates seven pure-MIT packages—`AssistedAdaptationDesign`,
`EffectivePopulationSize`, `MatrixProjectionModels`,
`PopulationViability`, `EcologicalCausalInference`,
`EcologicalSensitivity`, and `DecisionAnalysis`—plus
`audit_resilience_side_effects` to couple published Mount Buller
demography with multi-generation genetic and attribution risk.

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit Case Study 23’s empirical
literature ledger and explicit knowledge gaps.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = pygmy_possum_genetic_rescue_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Mount Buller parameters", get(prov.grade_counts, :empirical, 0)],
        ["Meta-analytic conservation-genetics parameters", get(prov.grade_counts, :meta_analysis, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                            | Count |
|:-----------------------------------------------|------:|
| Total audited parameters                       |    14 |
| Empirical Mount Buller parameters              |     7 |
| Meta-analytic conservation-genetics parameters |     3 |
| Explicit :knowledge_gap parameters             |     4 |
| Structured KnowledgeGap records                |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Number of Mount Higginbotham males translocated into Mount Buller in 2011** (`translocated_males_2011`) | 6.0 \[6.0, 12.0\] | males | `:empirical` | `:aleatory` | Mount Buller alpine boulder fields, Victoria, Australia (October 2011) — Six unrelated males from Mount Higginbotham were introduced in 2011 (with a second cohort of 6 males in 2014) to initiate male-mediated genetic rescue. | (Weeks et al. 2017) |
| **Relative fitness of F1 hybrids versus inbred Mount Buller residents in 2012** (`f1_relative_fitness_2012`) | 2.6 \[1.8, 3.4\] | fold | `:empirical` | `:mixed` | Mount Buller Burramys parvus pedigree & mark-recapture cohort (2012) — F1 hybrid individuals achieved 2.60x relative fitness over inbred residents in the 2012 breeding season, reflecting strong heterosis. | (Weeks et al. 2017; Whiteley et al. 2015) |
| **Pre-rescue Mount Buller adult census size during severe bottleneck** (`pre_rescue_adult_census`) | 28.0 \[20.0, 38.0\] | adults | `:empirical` | `:aleatory` | Mount Buller Burramys parvus trapping census (2006–2010) — Isolated population declined to roughly 20–38 adults with extreme loss of microsatellite heterozygosity prior to 2011 male translocation. | (Weeks et al. 2017) |
| **Post-rescue Mount Buller census size 5 years after translocation** (`post_rescue_adult_census_5yr`) | 150.0 \[110.0, 220.0\] | individuals | `:empirical` | `:mixed` | Mount Buller Burramys parvus mark-recapture monitoring (2015–2016) — Population size rebounded rapidly within five years of genetic rescue concurrent with boulder-field habitat and predator management. | (Weeks et al. 2017) |
| **Pre-rescue inbred resident female annual survival probability** (`inbred_female_annual_survival`) | 0.48 \[0.36, 0.6\] | yr^-1 | `:empirical` | `:mixed` | Mount Buller inbred resident Burramys parvus females — Depressed resident survival under severe inbreeding and alpine ski-resort disturbance prior to outcrossing. | (Weeks et al. 2017) |
| **F1 hybrid female annual survival probability post-rescue** (`hybrid_female_annual_survival`) | 0.76 \[0.64, 0.86\] | yr^-1 | `:empirical` | `:mixed` | Mount Buller F1 hybrid Burramys parvus females (2012–2016) — Hybrid females exhibited substantially higher annual survival and body condition than inbred residents. | (Weeks et al. 2017) |
| **Mean pouch-young litter size of hybrid females (maximum 4 teats)** (`hybrid_pouch_young_litter`) | 3.6 \[3.0, 4.0\] | young female^-1 | `:empirical` | `:aleatory` | Mount Buller Burramys parvus pouch inspections (2012–2016) — Hybrid females carried larger litters approaching the 4-teat marsupial pouch maximum relative to inbred residents. | (Weeks et al. 2017) |
| **Diploid lethal equivalents (2B) governing survival inbreeding depression** (`mammal_lethal_equivalents`) | 3.14 \[1.5, 6.0\] | lethal equivalents | `:meta_analysis` | `:mixed` | Wild vertebrate meta-analysis of inbreeding depression on juvenile survival — Parameterises survival inbreeding coupling inside PopulationViability extinction-vortex simulations. | (O’Grady et al. 2006; Whiteley et al. 2015) |
| **Effective-to-census population size ratio (Ne/Nc) for small alpine marsupials** (`mammal_ne_nc_ratio`) | 0.22 \[0.12, 0.35\] | dimensionless | `:meta_analysis` | `:mixed` | Vertebrate Ne/Nc synthesis and conservation-genetics benchmarks — Maps trapped census counts to effective population size across pre-rescue bottleneck and post-rescue expansion. | (Palstra and Fraser 2012; Frankham et al. 2014) |
| **Revised short-term conservation-genetics effective size floor (Ne \>= 100)** (`revised_minimum_viable_ne`) | 100.0 \[50.0, 100.0\] | individuals | `:meta_analysis` | `:epistemic` | Revised 100/1000 conservation genetics guideline — Anchors safe-minimum-standard genetic resilience guardrails for long-term avoidance of renewed inbreeding depression. | (Frankham et al. 2014; Bishop 1978; Rist et al. 2014) |
| **Additive-by-additive epistasis (aa) causing partial F2 hybrid fitness dip** (`f2_recombination_breakdown_aa`) | 0.14 \[0.0, 0.38\] | fitness-units | `:knowledge_gap` | `:epistemic` | Unmeasured multi-generation F2/F3 recombination trajectory at Mount Buller — F1 heterosis (2.60x) can mask modest or severe F2 recombination breakdown across divergent alpine ridges; directly shapes whether follow-up supplementation is safe. | (Weeks et al. 2017; Lynch 1991; Frankham et al. 2011; Gharrett et al. 1999) |
| **Share of observed census recovery attributable to concurrent habitat & predator control** (`habitat_predator_confounding_share`) | 0.35 \[0.1, 0.65\] | proportion | `:knowledge_gap` | `:epistemic` | Uncontrolled confounding between 2011–2016 male translocation, boulder-field restoration, and fox/cat control — Because boulder-field corridors and fox/cat baiting coincided with translocation, separating pure genetic rescue from habitat/predator recovery requires pedigree-backed causal inference. | (Weeks et al. 2017; Christie et al. 2019; Underwood 1994; Cinelli and Hazlett 2020; VanderWeele and Ding 2017) |
| **Fitness penalty from excessive donor introgression swamping local Mount Buller alleles** (`donor_swamping_local_cost`) | 0.12 \[0.02, 0.32\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured long-term genomic ancestry balance at Mount Buller — Excessive repeated translocation from a small donor cohort risks swamping unique Mount Buller adaptive variation and inducing Ryman–Laikre dilution. | (Weeks et al. 2017; Whiteley et al. 2015; Ryman and Laikre 1991; Bell et al. 2025; Aitken and Whitlock 2013) |
| **Realised Mount Buller effective population size (Ne) 10 years post-rescue** (`post_rescue_ne_10yr`) | 48.0 \[22.0, 85.0\] | individuals | `:knowledge_gap` | `:epistemic` | Unmeasured decadal equilibrium Ne following initial F1 demographic rebound — Even after rapid census growth, finite boulder-field carrying capacity and skewed male paternity can keep Ne below 100, governing follow-up gene-flow schedules. | (Weeks et al. 2017; Frankham et al. 2014; Ryman and Laikre 1991; Sgrò et al. 2011) |

## Multi-Package Mechanistic Analysis

We execute `run_pygmy_possum_genetic_rescue(seed=2026)` across all
analytical stages and summarize the live genetic, demographic,
viability, causal, and decision benchmarks.

``` julia
res = run_pygmy_possum_genetic_rescue(seed=2026)
scen = res.stages.scenario
gen = res.stages.genetics
dem = res.stages.demography
pva = res.stages.viability
caus = res.stages.causal
sens = res.stages.sensitivity
dec = res.stages.decision
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / decision benchmark"],
    [
        ["Lynch F1 / F2 relative fitness vs. P1", res.metrics[:lynch_f1_relative_fitness], "F1 2.60x target (Weeks2017); F2 = $(fmt(res.metrics[:lynch_f2_relative_fitness]; digits=2))x (drop $(fmt(res.metrics[:lynch_f2_drop_from_f1]; digits=3)))"],
        ["Bottleneck N_e (pre-rescue -> post-rescue)", res.metrics[:bottleneck_ne_post], "Up from $(fmt(res.metrics[:bottleneck_ne_pre]; digits=2)) pre-rescue (Ryman-Laikre at 25%: $(fmt(res.metrics[:ryman_laikre_ne_25pct]; digits=1)))"],
        ["Optimal donor split N_e retention ratio", res.metrics[:donor_split_ne_ratio], "Refuge frac = $(fmt(gen.donor_split.optimal_refuge_fraction; digits=2)), stocking = $(fmt(gen.donor_split.optimal_stocking_fraction; digits=2))"],
        ["Genotype stage MPM lambda (P1 / F1 / F2)", res.metrics[:lambda_f1], "Inbred $(fmt(res.metrics[:lambda_inbred]; digits=3)) -> F1 $(fmt(res.metrics[:lambda_f1]; digits=3)) -> F2 $(fmt(res.metrics[:lambda_f2]; digits=3))"],
        ["30-yr PVA quasi-extinction (inbred -> rescued)", res.metrics[:pva_rescued_ext_prob], "Down from $(fmt(100 * res.metrics[:pva_inbred_ext_prob]; digits=1))% inbred vortex (Delta F = $(fmt(res.metrics[:pva_inbreeding_reduction]; digits=3)))"],
        ["Pure genetic BACI log-fitness ATT", res.metrics[:baci_pure_genetic_att], "SE = $(fmt(caus.mbaci_genetic.se; digits=3)); OVB RV_q = $(fmt(res.metrics[:ovb_rv_q_genetic]; digits=3)); E-value = $(fmt(res.metrics[:e_value_genetic]; digits=2))"],
        ["Sensitivity-vs-VOI priority inversion", sens.sensitivity_vs_voi.has_priority_inversion, "Alpine snowpack noise #1 Sobol yet ~0 EVPPI"],
        ["Recommended strategy (MEU)", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); pedigree F2 EVSI = $(fmt(voi[:evsi_pedigree_f2]; digits=2))"],
        ["F1-census KPI audit divergence class", ra.divergence_class, "Naive $(ra.naive_action) breaches F2/persistence floors; guardrailed: $(ra.guardrailed_pure_action)"],
        ["Guardrail shadow cost (pure / mixed)", ra.shadow_cost_pure, "Mixed shadow cost = $(fmt(ra.shadow_cost_mixed; digits=2)); trapping Blackwell def. = $(fmt(res.metrics[:audit_trapping_deficiency]; digits=3))"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / decision benchmark |
|:---|---:|---:|
| Lynch F1 / F2 relative fitness vs. P1 | 2.6 | F1 2.60x target (Weeks2017); F2 = 1.83x (drop 0.524) |
| Bottleneck N_e (pre-rescue -\> post-rescue) | 12.237 | Up from 6.73 pre-rescue (Ryman-Laikre at 25%: 55.6) |
| Optimal donor split N_e retention ratio | 0.65 | Refuge frac = 0, stocking = 0.62 |
| Genotype stage MPM lambda (P1 / F1 / F2) | 1.337 | Inbred 0.773 -\> F1 1.337 -\> F2 1.224 |
| 30-yr PVA quasi-extinction (inbred -\> rescued) | 0.04 | Down from 100% inbred vortex (Delta F = 0.502) |
| Pure genetic BACI log-fitness ATT | 0.673 | SE = 0.039; OVB RV_q = 0.956; E-value = 25.13 |
| Sensitivity-vs-VOI priority inversion | yes | Alpine snowpack noise \#1 Sobol yet ~0 EVPPI |
| Recommended strategy (MEU) | `monitor_f2_fitness_then_supplement` | EVPI = 1.72; pedigree F2 EVSI = 1.22 |
| F1-census KPI audit divergence class | `guardrail_shortfall` | Naive single*pulse*male*translocation breaches F2/persistence floors; guardrailed: staged*donor*plus*habitat |
| Guardrail shadow cost (pure / mixed) | 13.0 | Mixed shadow cost = 11.08; trapping Blackwell def. = 0.708 |

### Lynch Epistasis, Genotype-Stratified Demography, and 30-Year Extinction-Vortex PVA

In Stage 1 (`AssistedAdaptationDesign` and `EffectivePopulationSize`;
Lynch (1991); Palstra and Fraser (2012); Ryman and Laikre (1991)),
calibrating `LynchEpistasisModel` to Mount Buller’s inbred resident
fitness (`P1 =` 0.68), outbred Mount Higginbotham donor fitness (`P2 =`
1.04), and observed F1 relative fitness (2.6$\times$) shows how baseline
epistatic recombination (`aa =` 0.14) lowers F2 relative fitness to
1.83$\times$ (0.524 fitness-unit drop from F1) while remaining well
above inbred residents. Concurrently, harmonic-mean bottleneck effective
size rebounds from 6.73 pre-rescue to 12.24 post-rescue, though finite
boulder-field carrying capacity still keeps $N_e$ below the Frankham et
al. (2014) short-term $N_e \ge 100$ benchmark. Balancing gene-flow gain
against local-allele swamping (`optimal_broodstock_split`) retains 65%
of wild $N_e$ (combined $N_e =$ 28.6).

In Stages 2–3 (`MatrixProjectionModels` and `PopulationViability`;
O’Grady et al. (2006)), the 3-stage female *Burramys parvus* matrix
model shifts from deterministic decline in inbred residents ($\lambda =$
0.773, $R_0 =$ 0.45) to rapid expansion in F1 hybrids ($\lambda =$
1.337, $R_0 =$ 2.93, generation time $T_g =$ 3.46 yr) and sustained
growth in F2 admixed cohorts ($\lambda =$ 1.224). Coupling `2B =` 3.14
diploid lethal equivalents into 30-year stochastic Beverton–Holt PVA
(`K = 240`, 100 replicates) shows an inbred extinction vortex with 100%
quasi-extinction probability ($N < 6$), whereas staged male-mediated
rescue (`6` males at years `1, 4, 10, 18`) cuts 30-year quasi-extinction
risk to 4% and reduces terminal inbreeding by 0.502.

``` julia
g_ord = Symbol[:P1, :P2, :F1, :F2, :BC1, :BC2]
g_lbl = ["P1\n(inbred)", "P2\n(donor)", "F1\nhybrid", "F2\nadmixed", "BC1\n(Buller)", "BC2\n(Higg.)"]
g_vals = [gen.lynch_means[g] for g in g_ord]
g_cols = ["#D55E00", "#56B4E9", "#009E73", "#0072B2", "#E69F00", "#CC79A7"]

p1 = bar(
    1:6, g_vals;
    xticks=(1:6, g_lbl),
    xtickfontsize=8,
    color=g_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Expected relative fitness (Lynch model)",
    title="A. F1 Heterosis (2.60x) vs. F2 Recombination",
    ylims=(0.0, maximum(g_vals) * 1.22),
)
for (i, v) in enumerate(g_vals)
    annotate!(p1, i, v + 0.06, text(fmt(v; digits=2), 8, :center))
end

vb = pva.vortex_inbred
rs = pva.rescue_staged
p2 = plot(
    vb.times, 100.0 .* vb.extinction_prob;
    label="Inbred vortex ($(fmt(100 * pva.inbred_extinction_prob; digits=1))%)",
    color="#D55E00",
    lw=2.5,
    xlabel="Years post-translocation",
    ylabel="Cumulative quasi-extinction risk (%)",
    title="B. 30-Yr Extinction Vortex vs. Genetic Rescue",
    ylims=(-2.0, 108.0),
    legend=:topleft,
)
plot!(
    p2, vb.times, 100.0 .* vb.baseline.extinction_prob;
    label="Inbred demography only ($(fmt(100 * vb.baseline.final_extinction_prob; digits=1))%)",
    color="#E69F00",
    ls=:dash,
    lw=2.0,
)
plot!(
    p2, rs.times, 100.0 .* rs.rescued.extinction_prob;
    label="Staged genetic rescue ($(fmt(100 * pva.rescued_extinction_prob; digits=1))%)",
    color="#009E73",
    lw=2.5,
)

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
<div id="fig-possum-lynch-pva">
```

<img
src="23_pygmy_possum_genetic_rescue_files/figure-commonmark/fig-possum-lynch-pva-output-1.png"
data-fig-alt="Two-panel chart. Left panel shows a bar plot of mean fitness across six genetic cross generations: inbred Mount Buller residents P1 lowest in vermilion, outbred donors P2 in sky blue, F1 hybrids peaking at 2.60 times P1 in teal, and F2, BC1, and BC2 retaining elevated intermediate fitness in blue and amber. Right panel plots 30-year cumulative quasi-extinction probability curves, with the inbred inbreeding vortex climbing steeply in vermilion above the dashed amber demography-only curve, while staged genetic rescue stays near zero in teal."
alt="Two-panel chart. Left panel shows a bar plot of mean fitness across six genetic cross generations: inbred Mount Buller residents P1 lowest in vermilion, outbred donors P2 in sky blue, F1 hybrids peaking at 2.60 times P1 in teal, and F2, BC1, and BC2 retaining elevated intermediate fitness in blue and amber. Right panel plots 30-year cumulative quasi-extinction probability curves, with the inbred inbreeding vortex climbing steeply in vermilion above the dashed amber demography-only curve, while staged genetic rescue stays near zero in teal."
width="1920" height="810" />

Figure 1: Left: Lynch (1991) cross-generation mean fitness profile
calibrated to Weeks et al. (2017), showing Mount Buller inbred residents
(P1), Mount Higginbotham donors (P2), strong F1 heterosis (2.60x P1),
partial F2 recombination dip, and backcrosses (BC1, BC2). Right: 30-year
stochastic PopulationViability quasi-extinction risk trajectories
contrasting the inbred Mount Buller inbreeding vortex (vermilion) and
demography-only baseline (amber dashed) against staged male-mediated
genetic rescue (teal).

```@raw html
</div>
```

### Confounding Attribution, Sensitivity-vs-VOI Inversion, and F1-Census KPI Audit

In Stage 4 (`EcologicalCausalInference`; Christie et al. (2019); Cinelli
and Hazlett (2020); VanderWeele and Ding (2017)), partitioning the
observed post-2011 rebound across boulder-field plots that received
concurrent habitat restoration and fox/cat control isolates a pure
genetic-rescue log-fitness lift of `+` 0.673 (`SE =` 0.039, OVB $RV_q =$
0.956, E-value 25.13). Comparing attribution trial designs
(`compare_causal_designs_voi`) quantifies why confounded Control–Impact
counts fail to resolve the genetic-versus-habitat split:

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
    ["Attribution study design", "Abs. bias", "Estimator SD", "Cost", "EVSI", "Net ENBS", "Blackwell def. vs RCT"],
    causal_rows;
    digits=3,
)
```

| Attribution study design | Abs. bias | Estimator SD | Cost | EVSI | Net ENBS | Blackwell def. vs RCT |
|:---|---:|---:|---:|---:|---:|---:|
| `ci` | 0.38 | 0.697 | 1.0 | 0.069 | -0.931 | 0.422 |
| `baci` | 0.057 | 0.565 | 2.2 | 0.245 | -1.955 | 0.392 |
| `mbaci` | 0.019 | 0.206 | 3.0 | 3.756 | 0.756 | 0.163 |
| `rct` | 0.0 | 0.126 | 4.0 | 6.232 | 2.232 | 0.0 |

In Stage 5 (`EcologicalSensitivity`; Saltelli et al. (2010); Campolongo
et al. (2007); Strong et al. (2014)), variance sensitivity versus VOI
exhibits a clear **priority inversion** (`has_priority_inversion =`
true, Kendall $\tau =$ 0.236): inter-annual alpine snowpack and Bogong
moth anomalies (`:alpine_snowpack_anomaly`) rank **\#1** in Sobol total
variance yet shift every management strategy identically and carry
near-zero EVPPI. Decision-relevant uncertainty resides in
`:f2_breakdown_cost`, `:habitat_confounding_share`, and
`:donor_swamping_penalty`.

In Stages 6–7 (`DecisionAnalysis` + `audit_resilience_side_effects`;
Runge et al. (2011); Canessa et al. (2015); Bishop (1978); Rist et al.
(2014); Sgrò et al. (2011)), maximizing expected long-term utility
across the 8 F2-breakdown $\times$ attribution $\times$ swamping states
selects **:monitor_f2_fitness_then_supplement** (`EVPI =` 1.72).
Auditing a naive 3-year F1 census-gain-per-dollar KPI
(`:short_term_f1_census_kpi`) against `75%` Safe Minimum Standards for
F2 genetic integrity (`:f2_genetic_integrity_floor`) and 30-year
persistence (`:pva_30yr_persistence_floor`) detects
**:guardrail_shortfall** (`coerced_resilience_detected =` true):
maximizing short-term F1 census return selects
:single_pulse_male_translocation, breaching both guardrails. Enforcing
the guardrails restores **:staged_donor_plus_habitat** at pure shadow
cost 13 (mixed 11.08), and trapping-only census counts are a strict
Blackwell garbling (`is_garbling =` true, deficiency 0.708) of
multi-generation SNP pedigree monitoring (`EVSI =` 0 vs. 1.22).

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[short_term_f1_census_kpi\] | E\[f2_genetic_integrity_floor\] | P(f2_genetic_integrity_floor \>= 0.72) | E\[pva_30yr_persistence_floor\] | P(pva_30yr_persistence_floor \>= 0.8) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `habitat_predator_only` | 50.7 | 0.409 | 0.0 (breach) | 0.551 | 0.0 (breach) | 0.0 |
| `single_pulse_male_translocation` (naive, Pareto) | 85.75 | 0.47 | 0.25 (breach) | 0.59 | 0.162 (breach) | 0.299 |
| `staged_donor_plus_habitat` (guardrailed-pure, Pareto) | 72.75 | 0.73 | 0.75 | 0.845 | 0.75 | 0.0 |
| `monitor_f2_fitness_then_supplement` (Pareto) | 69.95 | 0.865 | 1.0 | 0.92 | 1.0 | 0.701 |

``` julia
svv = sens.sensitivity_vs_voi
idx_p = Dict(n => i for (i, n) in enumerate(sens.parameter_names))
row_p = Dict(r.parameter => r for r in svv.rows)
p_ord = [
    :alpine_snowpack_anomaly,
    :f2_breakdown_cost,
    :habitat_confounding_share,
    :donor_swamping_penalty,
]
p_lbl = ["Snowpack\nanomaly", "F2\nbreakdown", "Habitat\nconfounding", "Donor\nswamping"]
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

voi_lbls = ["EVPI", "EVPPI\nF2", "EVPPI\nhabitat", "EVPPI\nswamp", "EVSI\ntrapping", "EVSI\npedigree"]
voi_vals = [
    voi[:evpi],
    voi[:evppi_f2_breakdown],
    voi[:evppi_habitat_confounding],
    voi[:evppi_donor_swamping],
    voi[:evsi_trapping_only],
    voi[:evsi_pedigree_f2],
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
    title="B. Genetic Rescue Monitoring VOI",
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
<div id="fig-possum-sensitivity-voi">
```

<img
src="23_pygmy_possum_genetic_rescue_files/figure-commonmark/fig-possum-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue against EVPPI percentage of EVPI in teal across alpine snowpack anomaly, F2 breakdown cost, habitat confounding share, and donor swamping penalty, showing snowpack anomaly dominates variance with near-zero EVPPI while F2 breakdown and habitat confounding dominate VOI. Right panel shows EVPI, three EVPPI bars, and EVSI bars demonstrating SNP pedigree F2 monitoring yields much higher VOI than trapping-only census counts."
alt="Two-panel bar chart. Left panel compares Sobol total-order variance share in blue against EVPPI percentage of EVPI in teal across alpine snowpack anomaly, F2 breakdown cost, habitat confounding share, and donor swamping penalty, showing snowpack anomaly dominates variance with near-zero EVPPI while F2 breakdown and habitat confounding dominate VOI. Right panel shows EVPI, three EVPPI bars, and EVSI bars demonstrating SNP pedigree F2 monitoring yields much higher VOI than trapping-only census counts."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across Mount
Buller genetic-rescue uncertainties
(EcologicalSensitivity.compare_sensitivity_vs_voi), contrasting Sobol
total-order variance share (blue) against EVPPI share of EVPI (teal).
Right: Decision-analytic VOI decomposition comparing EVPI, EVPPI by
epistemic axis (F2 breakdown, habitat/predator confounding, donor
swamping), and EVSI for trapping-only census counts versus SNP pedigree
F2 fitness monitoring.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured knowledge gaps govern F2 recombination stability, causal
attribution against habitat and predator management, local-allele
swamping thresholds, decadal $N_e$, and alpine snowpack/Bogong moth
coupling.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_f2_recombination_breakdown` | `f2_recombination_breakdown_aa` | `:parametric` | `:epistemic` | `:high` | 2.0 | Multi-generation F2 and backcross fitness relative to F1 heterosis (2.60x) remains uncertain as Mount Higginbotham alleles recombine in the Mount Buller genome. | Strong F2 breakdown would reverse the benefit of large unmonitored translocation pulses, favouring staged supplementation gated on F2 pedigree monitoring. | Modelled via AssistedAdaptationDesign LynchEpistasisModel, genotype-stratified MatrixProjectionModels, PopulationViability genetic-rescue PVA, and DecisionAnalysis EVPPI. | Multi-generation SNP parentage and mark-recapture fitness monitoring separating F1, F2, and backcross litter sizes and annual survival. |
| `gap_habitat_predator_confounding` | `habitat_predator_confounding_share` | `:parametric` | `:epistemic` | `:high` | 2.4 | Exact causal partitioning of Mount Buller census recovery between male-mediated genetic rescue versus concurrent boulder-field habitat restoration and fox/cat control is unmeasured. | Over-attributing census growth to genetics alone risks under-investing in ongoing predator and boulder-corridor maintenance; under-attributing risks withholding needed gene flow. | Evaluated via EcologicalCausalInference BACI, Cinelli–Hazlett OVB sensitivity, E-value, and causal study-design VOI comparing trapping-only vs. pedigree BACI. | Paired alpine boulder-field BACI monitoring contrasting habitat-plus-predator control sites with and without male translocation using individual genomic ancestry covariates. |
| `gap_donor_swamping_cost` | `donor_swamping_local_cost` | `:parametric` | `:epistemic` | `:medium` | 1.8 | Threshold donor introgression fraction at which Mount Higginbotham ancestry erodes locally adapted Mount Buller alpine microhabitat traits is unknown. | Bounds optimal donor pulse size and frequency via Ryman–Laikre and split-refuge trade-offs. | Modelled via AssistedAdaptationDesign optimal_broodstock_split and EffectivePopulationSize ryman_laikre_ne. | Whole-genome local-ancestry tracking across generations 2–6 paired with overwinter hibernation survival telemetry. |
| `gap_post_rescue_ne_trajectory` | `post_rescue_ne_10yr` | `:parametric` | `:epistemic` | `:high` | 1.5 | Whether post-rescue Mount Buller Ne stabilises near or well below the Frankham (2014) Ne \>= 50–100 resilience benchmark under skewed male mating success is unmeasured. | Determines whether a single 2011 male pulse suffices long-term or whether periodic monitored male supplementation is required to prevent renewed inbreeding. | Evaluated via EffectivePopulationSize bottleneck_ne trajectories and PopulationViability extinction-vortex PVA. | Ongoing linkage-disequilibrium and sibling-pedigree Ne estimation across consecutive alpine breeding seasons. |
| `gap_snowpack_bogong_moth_coupling` | `structural` | `:structural` | `:mixed` | `:high` | 2.6 | Interaction between declining Australian alpine snowpack depth, Bogong moth (Agrotis infusa) prey collapses, and rescued Burramys parvus demography is structurally unresolved. | Severe snowpack and moth crashes impose shared environmental variance across all genetic strategies, creating a sensitivity-vs-VOI inversion between climate noise and F2 fitness. | Captured via EcologicalSensitivity Sobol/Morris vs. VOI decomposition and environmental stochasticity in PopulationViability. | Integrated snow-depth, Bogong moth light-trap abundance, and possum hibernation survival monitoring across Australian alpine peaks. |

## Reproducibility Boundary

To preserve transparent evidence provenance, Case Study 23 explicitly
separates published Mount Buller empirical endpoints from new
mechanistic and decision-analytic extensions:

- **Published Empirical Endpoints (Weeks et al. 2017):** The 2011 male
  translocation pulse (6 Mount Higginbotham males, plus follow-up
  supplementation), 2.60$\times$ F1 hybrid relative fitness in 2012,
  elevated hybrid female survival (`0.76` vs. `0.48`) and pouch-young
  litter size (`~3.6`), severe pre-rescue adult census bottleneck (`~28`
  adults) followed by rapid 5-year census rebound (`~150`), and
  concurrent boulder-field habitat restoration and fox/cat predator
  control are anchored directly to the published Mount Buller record.
- **New Mechanistic & Decision-Analytic Extensions:** The Lynch
  epistatic F2 recombination parameterization
  (`AssistedAdaptationDesign`), Ryman–Laikre refuge split and bottleneck
  $N_e$ projections (`EffectivePopulationSize`), 3-stage
  genotype-stratified female MPMs (`MatrixProjectionModels`), 30-year
  stochastic extinction-vortex and genetic-rescue PVA
  (`PopulationViability`), simulated boulder-field MBACI attribution
  panel and causal design VOI (`EcologicalCausalInference`),
  Sobol-vs-EVPPI snowpack inversion (`EcologicalSensitivity`), and
  4-action $\times$ 8-state expected-utility /
  `audit_resilience_side_effects` model (`DecisionAnalysis`) are
  quantitative extensions built on top of those empirical endpoints to
  evaluate follow-up supplementation and pedigree monitoring. Parameters
  tagged `:knowledge_gap` (`:f2_recombination_breakdown_aa`,
  `:habitat_predator_confounding_share`, `:donor_swamping_local_cost`,
  `:post_rescue_ne_10yr`) represent unmeasured quantities priced via
  EVPPI and EVSI rather than treated as settled field facts.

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
<div id="ref-Bell2025" class="csl-entry">
```

Bell, Donovan A., Kellie J. Carim, Ryan P. Kovach, et al. 2025. “Genomic
Insights into Inbreeding and Adaptive Divergence of Trout Populations to
Inform Genetic Rescue.” *Evolutionary Applications* 18 (3): e70090.
<https://doi.org/10.1111/eva.70090>.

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
<div id="ref-Frankham2014" class="csl-entry">
```

Frankham, Richard, Corey J. A. Bradshaw, and Barry W. Brook. 2014.
“Genetics in Conservation Management: Revised Recommendations for the
50/500 Rules, Red List Criteria and Population Viability Analyses.”
*Biological Conservation* 170: 56–63.
<https://doi.org/10.1016/j.biocon.2013.12.036>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gharrett1999" class="csl-entry">
```

Gharrett, A. J., W. W. Smoker, R. R. Reisenbichler, and S. G. Taylor.
1999. “Outbreeding Depression in Hybrids Between Odd- and Even-Broodyear
Pink Salmon.” *Aquaculture* 173 (1–4): 117–29.
<https://doi.org/10.1016/S0044-8486(98)00480-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-Lynch1991" class="csl-entry">
```

Lynch, Michael. 1991. “The Genetic Interpretation of Inbreeding
Depression and Outbreeding Depression.” *Evolution* 45 (3): 622–29.
<https://doi.org/10.1111/j.1558-5646.1991.tb04333.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-OGrady2006" class="csl-entry">
```

O’Grady, Julian J., Barry W. Brook, David H. Reed, Jonathan D. Ballou,
David W. Tonkyn, and Richard Frankham. 2006. “Realistic Levels of
Inbreeding Depression Strongly Affect Extinction Risk in Wild
Populations.” *Biological Conservation* 133 (1): 42–51.
<https://doi.org/10.1016/j.biocon.2006.05.016>.

```@raw html
</div>
```

```@raw html
<div id="ref-PalstraFraser2012" class="csl-entry">
```

Palstra, Friso P., and Dylan J. Fraser. 2012. “Effective/Census
Population Size Ratio Estimation: A Compendium and Appraisal.” *Ecology
and Evolution* 2 (9): 2357–65. <https://doi.org/10.1002/ece3.329>.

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
<div id="ref-Sgro2011" class="csl-entry">
```

Sgrò, Carla M., Andrew J. Lowe, and Ary A. Hoffmann. 2011. “Building
Evolutionary Resilience for Conserving Biodiversity Under Climate
Change.” *Evolutionary Applications* 4 (2): 326–37.
<https://doi.org/10.1111/j.1752-4571.2010.00157.x>.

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
<div id="ref-Weeks2017" class="csl-entry">
```

Weeks, Andrew R., Dean Heinze, Louise Perrin, et al. 2017. “Genetic
Rescue Increases Fitness and Aids Rapid Recovery of an Endangered
Marsupial Population.” *Nature Communications* 8 (1): 1071.
<https://doi.org/10.1038/s41467-017-01182-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-Whiteley2015" class="csl-entry">
```

Whiteley, Andrew R., Sarah W. Fitzpatrick, W. Chris Funk, and David A.
Tallmon. 2015. “Genetic Rescue to the Rescue.” *Trends in Ecology &
Evolution* 30 (1): 42–49. <https://doi.org/10.1016/j.tree.2014.10.009>.

```@raw html
</div>
```

```@raw html
</div>
```
