# Ash Dieback (Hymenoscyphus fraxineus) Multi-Scale Management
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Fungal Epidemiology, Saprotroph Feedback, and Woodland
    Demography](#fungal-epidemiology-saprotroph-feedback-and-woodland-demography)
  - [Quantitative Genetics, Fast-Flowering Bottlenecks, and Stochastic
    PVA](#quantitative-genetics-fast-flowering-bottlenecks-and-stochastic-pva)
  - [Optional Stand-Scale Coupling with
    `AshDieback.jl`](#optional-stand-scale-coupling-with-ashdiebackjl)
- [Explicit Knowledge Gaps, Plural Value Frames, and Value of
  Information](#explicit-knowledge-gaps-plural-value-frames-and-value-of-information)
  - [ARIA TA5 Plural Value Frames and Social
    Choice](#aria-ta5-plural-value-frames-and-social-choice)
  - [Uncertainty, Credal Ambiguity, and Value of
    Information](#uncertainty-credal-ambiguity-and-value-of-information)
- [References](#references)

## Ecological Context and Management Problem

European ash (*Fraxinus excelsior*) is a keystone canopy tree of British
and continental European woodlands whose persistence is threatened by
the invasive ascomycete *Hymenoscyphus fraxineus* (Gross et al. 2014;
Combes et al. 2024). Across continental Europe, meta-analyses record up
to 69–70% epidemic mortality in semi-natural woodlands, 82% in naturally
regenerated saplings, and 85% in plantations, with an annual symptomatic
adult mortality hazard centred near $0.04\text{ yr}^{-1}$ (Coker et al.
2019; Fritsch et al. 2026). In Great Britain alone, the 100-year
economic cost of ash dieback—spanning safety felling, lost timber, and
ecosystem-service degradation—is estimated at £14.8 billion (£7.6
billion front-loaded in the first decade), with proactive replanting
offsetting roughly £2.5 billion (Hill et al. 2019). The biodiversity
stakes are equally acute: 955 UK species across fungi, bryophytes,
lichens, and invertebrates are associated with ash, of which 44 are
strictly obligate (11 fungi, 29 invertebrates, 4 lichens) and a further
62 are highly associated (Mitchell et al. 2014).

At the landscape scale, national forest-health surveillance in France
documents rapid wind-borne ascospore dispersal
($D \approx 18.51\text{ km}^2\text{ yr}^{-1}$) moderated by a summer
thermal cut-off above roughly 21.5 July–August days exceeding
$28\,^\circ\mathrm{C}$ (Fritsch et al. 2026; Marçais et al. 2023).
Crucially, however, wild *F. excelsior* populations harbour standing
polygenic tolerance: roughly 1–5% of trees display robust crown
resistance, with narrow-sense heritability $h^2 = 0.40\text{--}0.49$
across European progeny trials (Pliūra et al. 2011; Harper et al. 2016).
Whole-genome association studies across 3,149 SNPs achieve 67%
cross-validated health prediction accuracy overall and exceed 90%
accuracy for identifying the top 20% genomic estimated breeding values
(GEBVs) (Stocks et al. 2019). In Marden Park Wood, UK, whole-genome
sequencing of 580 trees demonstrated rapid contemporary natural
selection consistent with approximately 31% single-generation juvenile
elimination (Metheringham et al. 2025), although heavy deer browsing and
ground-flora competition frequently suppress natural seedling
recruitment (Turczański et al. 2021).

Against this backdrop, the UK Advanced Research and Invention Agency
(ARIA) Accelerated Adaptation programme investigates four complementary
threads spanning biotechnology and pluralistic governance:

1.  **Exogenous dsRNA vaccination (spray-induced gene silencing,
    SIGS):** Foliar or litter-applied dsRNA targeting fungal virulence
    effectors (Wang et al. 2016; Koch et al. 2016; Dalakouras et al.
    2020). While regulatory soil-fate assays on agricultural proxy dsRNA
    report rapid microbial decay
    \[$\mathrm{DT}_{50} = 14\text{--}29\text{ h}$; Dubelman et al.
    (2014); Parker et al. (2019)\], active in-planta persistence in
    woody canopies is uptake-limited and unmeasured (Qiao et al. 2021).
    Equally critical, off-target silencing of rachis saprotrophs and
    harmless native *H. albidus* (Cross et al. 2017; Kosawang et al.
    2023; Roberts et al. 2015) can slow litter breakdown and
    inadvertently prolong *H. fraxineus* apothecial sporulation (Laubray
    et al. 2024).
2.  **Accelerated adaptation via reversible fast-flowering breeding:**
    Inducible or segregating early-flowering transgenes compress tree
    generation times from ~15 years to ~2.5 years, yielding GM-free
    tolerant segregants (Weigel and Nilsson 1995; Peña et al. 2001;
    Flachowsky et al. 2011), but tissue-culture recalcitrance in *F.
    excelsior* (Capuana et al. 2007) risks compressing the effective
    parental breeding pool ($N_e$).
3.  **Standing mature-tree RNA-vaccination grafts / ribozyme devices:**
    Protecting veteran wild trees directly rather than waiting decades
    for planted saplings to form mature bark and deadwood microhabitats
    required by the 44 obligate ash species (Mitchell et al. 2014;
    Combes et al. 2024).
4.  **ARIA TA5 plural value-frame governance:** Woodland owners,
    forestry agencies, conservation biologists, and local communities
    assign sharply divergent weights to timber/canopy economics,
    obligate biodiversity preservation, and relational or precautionary
    objections to molecular interventions in wild forests
    (Pascual et al. 2023; Redford et al.
    2013).

The core pipeline in `EcologicalCaseStudies.jl` is pure MIT-licensed and
couples `WildlifeEpidemiology`, `MatrixProjectionModels`,
`ResilienceCore`, `EffectivePopulationSize`, `PopulationViability`,
`BiodiversityMetrics`, `SocioEcologicalGames`, and `DecisionAnalysis`.
Users who also install the CeCILL v2.1-licensed `AshDieback.jl`
simulator can additionally invoke the optional weak-dependency extension
`couple_ash_dieback_simulator` (living strictly in
`ext/EcologicalCaseStudiesAshDiebackExt.jl`) to drop live spatial
stand-scale *H. fraxineus* epidemic trajectories into the same decision
framework.

## Evidence Base and Parameter Provenance

We first initialise the plotting environment and inspect the audited
parameter ledger for Case Study 05. Every empirical, meta-analytic,
proxy-taxon, and unmeasured knowledge-gap parameter carries explicit
bounds and primary citations.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = ash_dieback_spec()
prov = verify_provenance(spec)
md_table(
    ["Metric", "Value"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical / meta-analysis parameters", prov.grade_counts[:empirical] + prov.grade_counts[:meta_analysis]],
        ["Proxy-taxon parameters (soil dsRNA DT50)", prov.grade_counts[:proxy_taxon]],
        ["Explicit :knowledge_gap parameters", prov.grade_counts[:knowledge_gap]],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Metric                                   | Value |
|:-----------------------------------------|------:|
| Total audited parameters                 |    17 |
| Empirical / meta-analysis parameters     |    11 |
| Proxy-taxon parameters (soil dsRNA DT50) |     1 |
| Explicit :knowledge_gap parameters       |     5 |
| Structured KnowledgeGap records          |     7 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **UK 100-year economic cost of ash dieback** (`uk_100yr_cost_gbp_bn`) | 14.8 \[12.3, 15.0\] | GBP billion | `:empirical` | Great Britain Fraxinus excelsior woodlands and trees outside woodland — Hill et al. (2019) estimate £14.8 bn over 100 yr (~£15 bn headline; £7.6 bn in first 10 yr); lower bound £12.3 bn reflects £2.5 bn replanting mitigation. | (Hill et al. 2019) |
| **UK ash-associated species richness** (`ash_associated_species`) | 955.0 \[953.0, 955.0\] | species | `:meta_analysis` | Great Britain ash-associated biota — 953 species in initial JNCC synthesis updated to 955 ash-associated fungi, bryophytes, lichens, and invertebrates. | (Mitchell et al. 2014) |
| **UK obligate and highly ash-dependent species** (`ash_obligate_species`) | 44.0 \[44.0, 106.0\] | species | `:meta_analysis` | Great Britain ash-associated biota — 44 strictly obligate species (11 fungi, 29 invertebrates, 4 lichens); upper bound 106 adds 62 highly associated species. | (Mitchell et al. 2014) |
| **Recorded epidemic mortality across European stands** (`european_max_mortality`) | 0.7 \[0.69, 0.85\] | proportion | `:meta_analysis` | Continental Europe Fraxinus excelsior stands — Up to 69-70% maximum mortality in semi-natural woodlands, 82% in naturally regenerated saplings, and 85% in plantations. | (Coker et al. 2019) |
| **Annual mortality hazard of symptomatic adult ash** (`annual_symptomatic_mortality`) | 0.04 \[0.02, 0.1\] | yr^-1 | `:meta_analysis` | European Fraxinus excelsior survival synthesis — Central symptomatic adult mortality hazard 0.04 yr^-1 spanning \[0.02, 0.10\] yr^-1 across European stands. | (Coker et al. 2019; Fritsch et al. 2026) |
| **Narrow-sense heritability of dieback resistance** (`resistance_heritability`) | 0.45 \[0.4, 0.49\] | dimensionless | `:empirical` | Lithuanian progeny trials (24 European populations) and UK GWAS trials — h^2 = 0.40-0.49 +/- 0.03 for crown damage; polygenic architecture across 3,149 GWAS SNPs. | (Pliūra et al. 2011; Stocks et al. 2019; Harper et al. 2016) |
| **Standing frequency of strongly tolerant wild trees** (`native_tolerant_fraction`) | 0.03 \[0.01, 0.05\] | proportion | `:empirical` | European and UK wild ash stands — Approximately 1-5% of wild F. excelsior trees display robust tolerance under severe infection pressure. | (Pliūra et al. 2011; Stocks et al. 2019) |
| **Genomic prediction accuracy for tree health** (`gebv_prediction_accuracy`) | 0.67 \[0.67, 0.9\] | proportion | `:empirical` | UK ash GWAS trials (1,250 pooled + 150 validation trees) — 67% cross-validated accuracy with 10,000 SNPs; \>90% accuracy for top 20% GEBVs from 200 SNPs. | (Stocks et al. 2019) |
| **Single-generation juvenile elimination by natural selection** (`wild_juvenile_selection_loss`) | 0.31 \[0.25, 0.4\] | proportion | `:empirical` | Marden Park Wood, UK (580 WGS trees: 128 adults, 452 juveniles) — Documented upward polygenic GEBV shift consistent with ~31% juvenile elimination. | (Metheringham et al. 2025) |
| **Landscape spore diffusion coefficient (D)** (`spore_diffusion_coeff`) | 18.51 \[10.0, 30.0\] | km^2 yr^-1 | `:empirical` | Mainland France national forest health survey (2008-2019) — PEOC MLE D = 18.51 km^2 yr^-1 with overdispersion refit uncertainty across \[10, 30\]. | (Fritsch et al. 2026; Gross et al. 2014) |
| **Summer heat threshold halting symptom progression** (`summer_heat_cutoff_days`) | 21.5 \[20.0, 23.0\] | days yr^-1 | `:empirical` | France July-August days \> 28 C — Above ~21.5 hot days per summer, new symptom progression halts; pathogen reproduction and host damage have distinct thermal niches. | (Fritsch et al. 2026; Marçais et al. 2023) |
| **Environmental half-life (DT50) of applied dsRNA in soil** (`dsrna_soil_dt50_days`) | 0.8 \[0.6, 1.2\] | days | `:proxy_taxon` | US agricultural soils (DvSnf7 dsRNA proxy transferred to woodland ash litter) — DT50 = 14-29 h (0.58-1.21 d), DT90 \< 35 h in silt loam, loamy sand, and clay loam; clay/organic adsorption slows microbial decay. | (Dubelman et al. 2014; Parker et al. 2019) |
| **Duration of active in-planta dsRNA silencing in F. excelsior** (`dsrna_in_planta_duration_yr`) | 0.25 \[0.04, 1.0\] | yr | `:knowledge_gap` | Unmeasured in field F. excelsior canopies — Exogenous SIGS persistence in herbaceous crops is days to weeks and uptake-limited, decoupling efficacy duration from soil DT50 assays. | (Qiao et al. 2021; Dalakouras et al. 2020; Dubelman et al. 2014) |
| **Fractional suppression of ash-litter saprotroph guild by dsRNA** (`nontarget_saprotroph_suppression`) | 0.15 \[0.0, 0.5\] | proportion | `:knowledge_gap` | Unmeasured in woodland field spray trials — Off-target silencing of rachis saprotrophs and native H. albidus slows litter breakdown and can inadvertently preserve H. fraxineus apothecial substrate. | (Cross et al. 2017; Kosawang et al. 2023; Laubray et al. 2024; Roberts et al. 2015) |
| **Relative field susceptibility of bred tolerant ash stock** (`tolerant_stock_rel_susceptibility`) | 0.2 \[0.05, 0.5\] | dimensionless | `:knowledge_gap` | Unmeasured over multi-decade stand rotations — UK tolerant ash remains at archive/seed-orchard stage; multi-decade field durability against pathogen evolution is unmeasured. | (Stocks et al. 2019; Metheringham et al. 2025; Combes et al. 2024) |
| **Long-term natural ash regeneration rate under dieback and browsing** (`natural_regeneration_rate`) | 0.03 \[0.01, 0.1\] | yr^-1 | `:knowledge_gap` | Unmeasured over multi-decade epidemic stand dynamics — Deer browsing and soil competition strongly suppress short-term recruitment; long-term stand-scale rate can reverse vaccine vs planting rankings. | (Turczański et al. 2021; Combes et al. 2024) |
| **Protective efficacy of RNA-vaccination grafts in mature wild ash** (`rna_graft_field_efficacy`) | 0.6 \[0.1, 0.9\] | proportion | `:knowledge_gap` | Unmeasured ARIA TA1 concept in standing mature F. excelsior — Systemic phloem translocation, multi-year stability, and lesion suppression in mature wild trees lack field measurements. | (Wang et al. 2016; Koch et al. 2016; Combes et al. 2024) |

## Multi-Package Mechanistic Analysis

We run the end-to-end deterministic and stochastic pipeline with
`seed=2026` across six management portfolios: `:no_intervention`,
`:litter_removal`, `:dsrna_spray`, `:tolerant_replanting`,
`:fast_flowering_breeding`, and `:mature_tree_ribozyme_graft`.

``` julia
res = run_ash_dieback(seed=2026)

actions = [:no_intervention, :litter_removal, :dsrna_spray,
           :tolerant_replanting, :fast_flowering_breeding, :mature_tree_ribozyme_graft]
action_labels = ["No intervention", "Litter removal", "dsRNA spray",
                 "Tolerant replanting", "Fast-flowering", "Ribozyme graft"]

evals = res.stages.demography.action_evals
rows_mech = [
    [
        lbl,
        evals[a].r0,
        evals[a].lambda,
        evals[a].canopy_retention,
        evals[a].recovery_debt,
        evals[a].bii,
        evals[a].obligate_intactness,
        evals[a].saprotroph_intactness,
        evals[a].payoff,
    ]
    for (a, lbl) in zip(actions, action_labels)
]

md_table(
    ["Action", "R0", "lambda", "50-yr canopy ret.", "Recovery debt", "BII", "Obligate intact.", "Saprotroph intact.", "Baseline payoff"],
    rows_mech;
    digits=3,
)
```

| Action | R0 | lambda | 50-yr canopy ret. | Recovery debt | BII | Obligate intact. | Saprotroph intact. | Baseline payoff |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| No intervention | 4.037 | 0.954 | 0.083 | 324.881 | 0.629 | 0.214 | 0.96 | 42.005 |
| Litter removal | 1.805 | 0.962 | 0.155 | 265.113 | 0.629 | 0.256 | 0.72 | 35.487 |
| dsRNA spray | 3.362 | 0.974 | 0.262 | 223.58 | 0.689 | 0.472 | 0.85 | 49.915 |
| Tolerant replanting | 3.061 | 0.968 | 0.198 | 253.088 | 0.671 | 0.254 | 0.96 | 41.75 |
| Fast-flowering | 2.28 | 0.98 | 0.382 | 177.564 | 0.737 | 0.308 | 0.96 | 49.901 |
| Ribozyme graft | 1.789 | 0.978 | 0.336 | 188.273 | 0.733 | 0.625 | 0.96 | 59.684 |

### Fungal Epidemiology, Saprotroph Feedback, and Woodland Demography

Under `:no_intervention`, the coupled environmental-reservoir fungal
transmission model yields an epidemic reproduction number $R_0 = 4.037$,
depressing the 4-stage *F. excelsior* woodland matrix projection model
to $\lambda = 0.954$, leaving only $8.3\%$ of initial mature canopy
after 50 years (normalised recovery debt $324.9$; asymptotic resilience
$0.147$), and eroding obligate ash-species intactness to $0.214$
(Biodiversity Intactness Index $\mathrm{BII} = 0.629$).

Crucially, `WildlifeEpidemiology` reveals a counter-intuitive ecological
feedback for foliar/litter dsRNA spraying: when off-target saprotroph
suppression is zero, dsRNA reduces $R_0$ from $4.037$ to $3.077$;
however, if off-target silencing suppresses ash-rachis decomposers by
$45\%$ (Cross et al. 2017; Kosawang et al. 2023; Laubray et al. 2024),
retarded litter breakdown lengthens apothecial persistence and drives
$R_0$ up to $4.166$—*exceeding* the unmanaged baseline! By contrast,
`:mature_tree_ribozyme_graft` lowers $R_0$ to $1.789$ while sparing
litter saprotrophs ($0.960$ intactness) and preserving veteran canopy
microhabitats (obligate intactness $0.625$, $\mathrm{BII} = 0.733$).
Next-generation `:fast_flowering_breeding` achieves the highest 50-year
total canopy retention ($0.382$, $\lambda = 0.981$, recovery debt
$177.6$) and highest overall BII ($0.737$), yet cannot bridge the
multi-decade veteran-habitat gap for strictly obligate species (obligate
intactness $0.308$).

``` julia
palette_ash = ["#4D4D4D", "#E69F00", "#CC79A7", "#56B4E9", "#009E73", "#0072B2"]

p1 = plot(; xlabel="Years", ylabel="Effective mature canopy (stems)",
          title="50-year woodland canopy trajectories", legend=:topright)
for (idx, (a, lbl)) in enumerate(zip(actions, action_labels))
    sol = evals[a].mpm_solution
    mature = [u[3] + 0.55 * u[4] for u in sol.u]
    plot!(p1, sol.t, mature; label=lbl, color=palette_ash[idx], lw=2.3)
end

r0_cats = ["No\ninterv.", "dsRNA\n(0% harm)", "dsRNA\n(15%)", "dsRNA\n(45% harm)", "Ribozyme\ngraft"]
r0_vals = [res.metrics[:baseline_r0], res.metrics[:spray_clean_r0],
           evals[:dsrna_spray].r0, res.metrics[:spray_saprotroph_harm_r0],
           evals[:mature_tree_ribozyme_graft].r0]
r0_cols = ["#4D4D4D", "#009E73", "#CC79A7", "#D55E00", "#0072B2"]

p2 = bar(1:length(r0_vals), r0_vals;
         xticks=(1:length(r0_vals), r0_cats), color=r0_cols, legend=false,
         ylabel="Environmental-reservoir R0",
         title="Off-target saprotroph feedback on R0",
         ylims=(0, 4.8), bar_width=0.60, xtickfontsize=8)
hline!(p2, [res.metrics[:baseline_r0]]; color="#4D4D4D", ls=:dash, lw=1.5)
for (i, v) in enumerate(r0_vals)
    annotate!(p2, i, v + 0.16, text(string(round(v; digits=2)), 8, :center))
end

fig1 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=8Plots.mm, top_margin=3Plots.mm)
png_figure(fig1)
```

![](05_ash_dieback_interventions_files/figure-commonmark/cell-5-output-1.png)

### Quantitative Genetics, Fast-Flowering Bottlenecks, and Stochastic PVA

Using `EffectivePopulationSize` and `PopulationViability`, we quantify
the genetic trade-off between rapid generation cycling and parental
diversity. With $h^2 = 0.45$ (Pliūra et al. 2011; Stocks et al. 2019)
and a slight negative genetic covariance ($-0.06$) with stem vigour, the
multivariate Lande response per generation is $\Delta z_1 = 0.187$
(evolvability $0.399$). However, if tissue-culture recalcitrance
(Capuana et al. 2007) restricts reversible fast-flowering cycles
\[2.5-year generation time; Flachowsky et al. (2011)\] to a narrow
regenerable parental pool ($N_e$ sequence $[14, 14, 16, 18, 22, 28]$),
exact bottleneck effective size drops to $N_e = 17.5$ with 15-year
heterozygosity retention of $84.1\%$, compared with $N_e = 57.6$
($97.4\%$ retention) under conventional wide-pool breeding (15-year
generation time).

In the coupled `EcoEvoMovingOptimumModel`, unassisted wild selection
lags behind pathogen-driven mortality and collapses to $N_{50} = 0.059$
stems, whereas assisted polygenic gene flow sustains $N_{50} = 58.8$
stems. Across 120 stochastic 50-year PVA replicates (quasi-extinction
threshold 150 stems), extinction probability falls from $100\%$ under
`:no_intervention` and $73.3\%$ under baseline `:dsrna_spray` to
$42.5\%$ under `:mature_tree_ribozyme_graft` and $22.5\%$ under
`:fast_flowering_breeding`.

``` julia
gen = res.stages.genetics

p1 = plot(gen.ecoevo_wild.t, gen.ecoevo_wild.N;
          label="Wild selection only (N50 = $(fmt(gen.ecoevo_wild.final_abundance; digits=2)))",
          color="#D55E00", lw=2.4, xlabel="Years", ylabel="Woodland abundance (stems)",
          title="Eco-evolutionary moving-optimum rescue", legend=:topright)
plot!(p1, gen.ecoevo_assisted.t, gen.ecoevo_assisted.N;
      label="Assisted gene flow (N50 = $(fmt(gen.ecoevo_assisted.final_abundance; digits=1)))",
      color="#009E73", lw=2.4)

pva_order = [(:no_intervention, "No intervention", "#4D4D4D"),
             (:dsrna_spray, "dsRNA spray", "#CC79A7"),
             (:mature_tree_ribozyme_graft, "Ribozyme graft", "#0072B2"),
             (:fast_flowering_breeding, "Fast-flowering", "#009E73")]
p2 = plot(; xlabel="Years", ylabel="Cumulative quasi-extinction prob.",
          title="50-year stochastic PVA (threshold = 150 stems)",
          ylims=(-0.03, 1.06), legend=:topleft)
for (a, lbl, col) in pva_order
    pr = gen.pva_results[a]
    plot!(p2, pr.times, pr.extinction_prob;
          label="$lbl ($(fmt(100 * pr.final_extinction_prob; digits=1))%)",
          color=col, lw=2.4)
end

fig2 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=7Plots.mm, top_margin=3Plots.mm)
png_figure(fig2)
```

![](05_ash_dieback_interventions_files/figure-commonmark/cell-6-output-1.png)

### Optional Stand-Scale Coupling with `AshDieback.jl`

When the CeCILL v2.1 `AshDieback.jl` package is loaded alongside
`EcologicalCaseStudies.jl`, the extension
`EcologicalCaseStudiesAshDiebackExt` exposes
`couple_ash_dieback_simulator` to integrate a spatially explicit quadrat
epidemic model (`AshDieback.HostProblem` and
`AshDieback.ManagedHostProblem` combining `Vaccinate`, `PlantStock`, and
`ReduceLitter`):

``` julia
using AshDieback
stand_sim = couple_ash_dieback_simulator(res; vaccine_efficacy=0.65, plant_rate=0.06, litter_reduction=0.35)
```

Keeping this interface strictly inside `[weakdeps]` preserves MIT
licence compatibility across the core decision-analytic repository while
enabling direct spatial validation against the French national PEOC
dataset (Fritsch et al. 2026).

## Explicit Knowledge Gaps, Plural Value Frames, and Value of Information

Five parameters and two structural uncertainties remain unmeasured in
field British woodlands. We print the full structured knowledge-gap
register before evaluating how normative value disagreement and
empirical uncertainty govern policy rankings.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `ash_dsrna_in_planta_decay` | `dsrna_in_planta_duration_yr` | `high` | Persistence of active RNAi silencing in mature F. excelsior foliage and shoots versus rapid soil microbial degradation (DT50 ~ 14-29 h). | Sets re-application frequency, programme cost, and whether vaccination beats tolerant planting; soil persistence dossiers are uninformative about in-planta efficacy duration. | EVPI/EVSI contrasting regulatory soil-DT50 assay against field in-planta persistence assay over an 8-state mechanistic decision problem. | Time-series qPCR / sRNA sequencing and H. fraxineus lesion-challenge bioassays across 1-12 months post-application in sapling and mature ash canopies. |
| `ash_nontarget_litter_feedback` | `nontarget_saprotroph_suppression` | `high` | Realised field off-target silencing of ash-litter saprotrophs and harmless native H. albidus after woodland dsRNA sprays. | Damaging litter decomposers slows rachis turnover, extending H. fraxineus apothecial persistence and feeding back positively onto next-season inoculum. | Coupled environmental-reservoir MultiHostEnvModel reducing env_decay under saprotroph suppression, plus BiodiversityMetrics intactness penalty and EVPPI. | Replicated woodland microplot spray trials combining ITS2 fungal metabarcoding of rachis succession, mass-loss litterbags, and apothecial counts. |
| `ash_tolerant_stock_field_durability` | `tolerant_stock_rel_susceptibility` | `high` | Multi-decade field survival, durable polygenic resistance against pathogen evolution, and nursery supply rate of genomic-selected vs fast-flowered ash stock. | Determines the crossover decade where tolerant replanting overtakes standing-tree vaccination, and whether tissue-culture recalcitrance delays supply by \>10 yr. | Coupled MPM, EcoEvoMovingOptimumModel, and breeding-cycle bottleneck comparison contrasting conventional and fast-flowering timelines. | Multi-site provenance and progeny field trials tracking crown health, stem collar lesions, and pathogen isolate virulence across 10+ years. |
| `ash_longterm_regeneration` | `natural_regeneration_rate` | `high` | Long-term natural regeneration rate of F. excelsior in dieback-affected woodlands under deer browsing and canopy-gap competition. | High natural regeneration accelerates endogenous polygenic rescue and can shift optimal allocation from replanting toward protecting existing seed-bearing mature trees. | MPM stage fecundity/recruitment parameterisation and stochastic PVA persistence across natural regeneration rates. | Repeat permanent-plot seedling and sapling recruitment censuses paired with deer exclosures across British woodland soil and canopy-gap gradients. |
| `ash_rna_graft_mature_trees` | `rna_graft_field_efficacy` | `high` | Systemic phloem transport, multi-year stability, and dieback-protection efficacy of RNA-vaccination grafts or standing-tree RNA devices in mature wild F. excelsior. | Only standing-tree interventions can safeguard veteran trees hosting the 44 obligate ash species before canopy collapse; failure reverts protection to slow next-generation replacement. | Explicit uncertainty axis in the 8-state decision problem, EVPPI ranking, and credal-set sensitivity against dsRNA spray and tolerant breeding. | Contained greenhouse grafting trials on mature F. excelsior scions tracking systemic sRNA titres, vascular spread, and challenge-inoculation lesion progression across dormancy cycles. |
| `ash_fast_flowering_segregant_bottleneck` | `structural` | `medium` | Genotype-by-regenerability trade-off and residual linkage drag or T-DNA screening false negatives in reversible fast-flowering ash breeding cycles. | Selecting parents for tissue-culture regenerability rather than genomic breeding value erodes genetic gain per cycle and compresses breeding-cycle Ne. | EffectivePopulationSize bottleneck_ne and bottleneck_calendar_retention comparing conventional wide-pool breeding against fast-flowering compressed cycles. | Parallel transformation and somatic-embryogenesis regeneration screen across GEBV-ranked ash genotypes paired with whole-genome T-DNA junction sequencing verification. |
| `ash_plural_value_frames` | `structural` | `high` | Normative disagreement across woodland stakeholders (ARIA TA5) weighting instrumental timber/safety costs, obligate biodiversity preservation, and relational/naturalness objections to molecular interventions. | Preference weights alone reverse optimal policies between dsRNA spraying, RNA grafts, conventional selective breeding, and assisted natural regeneration even with fixed ecological parameters. | SocioEcologicalGames PROMETHEE II under three plural value frames plus Condorcet and Schulze social-choice aggregation across stakeholder profiles. | Structured deliberative multicriteria value elicitation (Q-methodology and discrete choice experiments) across UK woodland owners, forestry agencies, conservation NGOs, and local communities. |

Every one of these seven gaps directly shapes policy selection:

- **In-planta dsRNA persistence (`ash_dsrna_in_planta_decay`):** Sets
  spray re-application frequency and programme cost; soil
  $\mathrm{DT}_{50}$ dossiers (Dubelman et al. 2014) cannot proxy active
  woody-canopy RNA silencing (Qiao et al. 2021).
- **Off-target litter saprotroph feedback
  (`ash_nontarget_litter_feedback`):** Suppressing rachis decomposers
  and *H. albidus* (Cross et al. 2017; Kosawang et al. 2023; Laubray et
  al. 2024) elevates $R_0$ above the no-intervention baseline and
  penalises social acceptability.
- **Tolerant-stock durability (`ash_tolerant_stock_field_durability`)
  and natural regeneration (`ash_longterm_regeneration`):** Control both
  multi-decade resistance durability against pathogen evolution and
  whether endogenous polygenic rescue (Metheringham et al. 2025;
  Turczański et al. 2021) reduces the marginal value of planting.
- **Standing mature-tree RNA grafts (`ash_rna_graft_mature_trees`):**
  Only standing-tree protection safeguards veteran ash trees supporting
  the 44 obligate species (Mitchell et al. 2014) during the decades
  before bred saplings mature.
- **Fast-flowering regenerability bottleneck
  (`ash_fast_flowering_segregant_bottleneck`):** Tissue-culture
  selection (Capuana et al. 2007) drops breeding $N_e$ from $57.6$ to
  $17.5$, risking linkage drag and erosion of genetic gain.
- **ARIA TA5 plural value frames (`ash_plural_value_frames`):**
  Normative weighting across forestry economics, obligate biodiversity,
  and naturalness/precautionary values (Pascual et
  al. 2023; Redford et al. 2013) flips optimal rankings even with
  fixed ecological parameters.

### ARIA TA5 Plural Value Frames and Social Choice

Using `SocioEcologicalGames`, we evaluate PROMETHEE II net outranking
flows ($\phi_{\mathrm{net}}$) across four criteria (canopy retention,
obligate biodiversity, saprotroph safety, and cost-adjusted social
acceptability) under three stakeholder frames, then aggregate via
Condorcet and Schulze social-choice rules.

``` julia
gov = res.stages.governance
dec = res.stages.decision
voi = res.voi_summary

rows_gov = [
    [
        lbl,
        gov.promethee_forestry.phi_net[i],
        gov.promethee_biodiversity.phi_net[i],
        gov.promethee_precautionary.phi_net[i],
        dec.meu.scores[i],
        dec.minimax_regret.scores[i],
        dec.gamma_maximin.scores[i],
    ]
    for (i, lbl) in enumerate(action_labels)
]

md_table(
    ["Action", "PROM. Forestry", "PROM. Biodiv.", "PROM. Precaut.", "MEU", "Minimax Regret", "Credal Gamma-Maximin"],
    rows_gov;
    digits=3,
)
```

| Action | PROM. Forestry | PROM. Biodiv. | PROM. Precaut. | MEU | Minimax Regret | Credal Gamma-Maximin |
|:---|---:|---:|---:|---:|---:|---:|
| No intervention | -0.316 | -0.266 | 0.021 | 42.005 | 29.031 | 42.005 |
| Litter removal | -0.223 | -0.314 | -0.203 | 35.487 | 35.549 | 35.487 |
| dsRNA spray | -0.027 | 0.113 | -0.206 | 40.835 | 52.14 | 26.599 |
| Tolerant replanting | 0.007 | -0.094 | 0.222 | 41.75 | 29.286 | 41.75 |
| Fast-flowering | 0.327 | 0.077 | 0.142 | 49.901 | 21.136 | 49.901 |
| Ribozyme graft | 0.231 | 0.484 | 0.024 | 56.363 | 30.317 | 47.83 |

Even holding ecological parameters fixed, preference weights reverse the
top-ranked policy across all three ARIA TA5 frames:

- **Forestry / instrumental frame:** `:fast_flowering_breeding` leads
  ($\phi_{\mathrm{net}} = +0.327$), followed by
  `:mature_tree_ribozyme_graft` ($+0.231$).
- **Biodiversity / intrinsic frame:** `:mature_tree_ribozyme_graft`
  dominates ($\phi_{\mathrm{net}} = +0.484$), followed by `:dsrna_spray`
  ($+0.113$), because standing veteran canopies drive obligate species
  survival.
- **Precautionary / relational frame:** `:tolerant_replanting` leads
  ($\phi_{\mathrm{net}} = +0.222$), followed by
  `:fast_flowering_breeding` ($+0.142$), while `:dsrna_spray` falls to
  last place ($-0.206$).

Under weighted pairwise aggregation, `:fast_flowering_breeding` is both
the Condorcet winner and the Schulze first-ranked compromise
(`[fast_flowering_breeding, mature_tree_ribozyme_graft, tolerant_replanting, dsrna_spray, no_intervention, litter_removal]`).

### Uncertainty, Credal Ambiguity, and Value of Information

Across the 8-state joint uncertainty table crossing in-planta dsRNA
duration, saprotroph suppression, and RNA-graft efficacy, Max Expected
Utility selects `:mature_tree_ribozyme_graft` ($56.36$ vs $49.90$ for
`:fast_flowering_breeding`), whereas both **Minimax Regret** ($21.14$ vs
$30.32$) and **Credal $\Gamma$-Maximin** across baseline,
biotech-optimistic, and precautionary priors ($49.90$ vs $47.83$) flip
to `:fast_flowering_breeding`. The E-admissible set comprises exactly
`{:fast_flowering_breeding, :mature_tree_ribozyme_graft}`.

Value-of-information analysis (Canessa et al. 2015) sharpens research
prioritisation. Overall EVPI is $6.90$ payoff units (credal robust EVPI
$[5.44, 7.70]$), driven primarily by mature-tree RNA-graft efficacy
($\mathrm{EVPPI} = 4.13$) and in-planta dsRNA longevity
($\mathrm{EVPPI} = 3.06$), whereas saprotroph harm alone has near-zero
univariate EVPPI ($\approx 0.00$) because `:dsrna_spray` is already
dominated unless in-planta persistence is also long. Comparing candidate
empirical studies yields a decisive regulatory lesson: a standard
agricultural **soil $\mathrm{DT}_{50}$ assay** (Dubelman et al. 2014)
achieves $\mathrm{EVSI} \approx 0.00$, whereas a **field in-planta sRNA
longevity plus rachis litterbag metabarcoding trial** delivers
$\mathrm{EVSI} = 1.13$, and a **contained greenhouse mature-scion
RNA-graft challenge trial** achieves the highest $\mathrm{EVSI} = 2.36$.

``` julia
x_idx = collect(1:length(actions))
w_bar = 0.25

p1 = bar(x_idx .- w_bar, gov.promethee_forestry.phi_net;
         bar_width=w_bar, label="Forestry frame", color="#009E73",
         xticks=(x_idx, ["None", "Litter", "dsRNA", "Replant", "Fast-flw", "Graft"]),
         ylabel="PROMETHEE II net flow", title="ARIA TA5 plural value-frame reversal",
         ylims=(-0.40, 0.58), legend=:topleft)
bar!(p1, x_idx, gov.promethee_biodiversity.phi_net;
     bar_width=w_bar, label="Biodiversity frame", color="#0072B2")
bar!(p1, x_idx .+ w_bar, gov.promethee_precautionary.phi_net;
     bar_width=w_bar, label="Precautionary frame", color="#E69F00")
hline!(p1, [0.0]; color=:black, lw=1.0, label="")

voi_labels = ["EVPI", "EVPPI\ngraft", "EVPPI\nin-planta", "EVSI\ngraft", "EVSI\nin-planta", "EVSI\nsoil DT50"]
voi_vals = [voi[:evpi], voi[:evppi_rna_graft_efficacy], voi[:evppi_in_planta_duration],
            voi[:evsi_graft_trial], voi[:evsi_inplanta_litter], max(0.0, voi[:evsi_soil_dt50])]
voi_cols = ["#333333", "#0072B2", "#0072B2", "#009E73", "#009E73", "#D55E00"]

p2 = bar(1:length(voi_vals), voi_vals;
         xticks=(1:length(voi_vals), voi_labels), color=voi_cols, legend=false,
         ylabel="Value of information (payoff units)",
         title="EVPI, EVPPI, and EVSI: field assays vs soil DT50",
         ylims=(0, 8.2), bar_width=0.60, xtickfontsize=8)
for (i, v) in enumerate(voi_vals)
    annotate!(p2, i, v + 0.25, text(string(round(v; digits=2)), 8, :center))
end

fig3 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=8Plots.mm, top_margin=3Plots.mm)
png_figure(fig3)
```

![](05_ash_dieback_interventions_files/figure-commonmark/cell-9-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Canessa2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Canessa, Stefano, Gurutzeta Guillera-Arroita, José J. Lahoz-Monfort, et al. 2015. “When Do We Need More Data? A Primer on Calculating the Value of Information for Applied Ecologists.” *Methods in Ecology and Evolution* 6 (10): 1219–28. <https://doi.org/10.1111/2041-210X.12423>.

```@raw html
</div>
```

```@raw html
<div id="ref-Capuana2007" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Capuana, M., G. Petrini, A. Di Marco, and R. Giannini. 2007. “Plant Regeneration of Common Ash (Fraxinus excelsior L.) by Somatic Embryogenesis.” *In Vitro Cellular & Developmental Biology - Plant* 43 (2): 101–10. <https://doi.org/10.1007/s11627-007-9030-0>.

```@raw html
</div>
```

```@raw html
<div id="ref-Coker2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Coker, Tim L. R., Jiřı́ Rozsypálek, Anne Edwards, Tony P. Harwood, Louise Butfoy, and Richard J. A. Buggs. 2019. “Estimating Mortality Rates of European Ash (Fraxinus excelsior) Under the Ash Dieback (Hymenoscyphus fraxineus) Epidemic.” *Plants, People, Planet* 1 (1): 48–58. <https://doi.org/10.1002/ppp3.11>.

```@raw html
</div>
```

```@raw html
<div id="ref-Combes2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Combes, Matt, Joan Webber, and Lynne Boddy. 2024. “Current Understanding and Future Prospects for Ash Dieback Disease with a Focus on Britain.” *Forestry* 97 (5): 678–91. <https://doi.org/10.1093/forestry/cpae040>.

```@raw html
</div>
```

```@raw html
<div id="ref-Cross2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cross, Hugh, Jørn Henrik Sønstebø, Nina E. Nagy, et al. 2017. “Fungal Diversity and Seasonal Succession in Ash Leaves Infected by the Invasive Ascomycete Hymenoscyphus fraxineus.” *New Phytologist* 213 (3): 1405–17. <https://doi.org/10.1111/nph.14204>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dalakouras2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dalakouras, Athanasios, Michael Wassenegger, Elena Dadami, Ioannis Ganopoulos, Maria L. Pappas, and Kalliope Papadopoulou. 2020. “Genetically Modified Organism-Free RNA Interference: Exogenous Application of RNA Molecules in Plants.” *Plant Physiology* 182 (1): 38–50. <https://doi.org/10.1104/pp.19.00570>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dubelman2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dubelman, Samuel, Joshua Fischer, Fatima Zapata, et al. 2014. “Environmental Fate of Double-Stranded RNA in Agricultural Soils.” *PLoS ONE* 9 (3): e93155. <https://doi.org/10.1371/journal.pone.0093155>.

```@raw html
</div>
```

```@raw html
<div id="ref-Flachowsky2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Flachowsky, Henryk, Pierre-Marie Le Roux, Andreas Peil, Andrea Patocchi, Klaus Richter, and Magda-Viola Hanke. 2011. “Application of a High-Speed Breeding Technology to Apple (Malus $\times$ domestica) Based on Transgenic Early Flowering Plants and Marker-Assisted Selection.” *New Phytologist* 192 (2): 364–77. <https://doi.org/10.1111/j.1469-8137.2011.03813.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Fritsch2026" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fritsch, Coralie, Marie Grosdidier, Anne Gégout-Petit, and Benoı̂t Marçais. 2026. “Mechanistic-Statistical Model for the Expansion of Ash Dieback.” *Theoretical Population Biology* 171: 1–21. <https://doi.org/10.1016/j.tpb.2026.06.006>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gross2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gross, Andrin, Ottmar Holdenrieder, Marco Pautasso, Valentin Queloz, and Thomas Niklaus Sieber. 2014. “Hymenoscyphus pseudoalbidus, the Causal Agent of European Ash Dieback.” *Molecular Plant Pathology* 15 (1): 5–21. <https://doi.org/10.1111/mpp.12073>.

```@raw html
</div>
```

```@raw html
<div id="ref-Harper2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Harper, Andrea L., Lea Vig McKinney, Lene Rostgaard Nielsen, et al. 2016. “Molecular Markers for Tolerance of European Ash (Fraxinus excelsior) to Dieback Disease Identified Using Associative Transcriptomics.” *Scientific Reports* 6: 19335. <https://doi.org/10.1038/srep19335>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hill2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hill, Louise, Glyn Jones, Nick Atkinson, Andy Hector, Gabriel Hemery, and Nick Brown. 2019. “The £15 Billion Cost of Ash Dieback in Britain.” *Current Biology* 29 (9): R315–16. <https://doi.org/10.1016/j.cub.2019.03.033>.

```@raw html
</div>
```

```@raw html
<div id="ref-Koch2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Koch, Aline, Dagmar Biedenkopf, Alexandra Furch, et al. 2016. “An RNAi-Based Control of Fusarium graminearum Infections Through Spraying of Long dsRNAs Involves a Plant Passage and Is Controlled by the Fungal Silencing Machinery.” *PLOS Pathogens* 12 (10): e1005901. <https://doi.org/10.1371/journal.ppat.1005901>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kosawang2023" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kosawang, Chatchai, Isabella Børja, Maria-Luz Herrero, et al. 2023. “Fungal Succession in Decomposing Ash Leaves Colonized by the Ash Dieback Pathogen Hymenoscyphus fraxineus or Its Harmless Relative Hymenoscyphus albidus.” *Frontiers in Microbiology* 14: 1154344. <https://doi.org/10.3389/fmicb.2023.1154344>.

```@raw html
</div>
```

```@raw html
<div id="ref-Laubray2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Laubray, Simon, Marc Buée, and Benoı̂t Marçais. 2024. “Hymenoscyphus fraxineus Persistence in the Ash Litter.” *Plant Pathology* 73 (7): 1937–46. <https://doi.org/10.1111/ppa.13948>.

```@raw html
</div>
```

```@raw html
<div id="ref-Marcais2023" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Marçais, Benoı̂t, Arnaud Giraudel, and Claude Husson. 2023. “Ability of the Ash Dieback Pathogen to Reproduce and to Induce Damage on Its Host Are Controlled by Different Environmental Parameters.” *PLOS Pathogens* 19 (4): e1010558. <https://doi.org/10.1371/journal.ppat.1010558>.

```@raw html
</div>
```

```@raw html
<div id="ref-Metheringham2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Metheringham, Carey L., William J. Plumb, William R. M. Flynn, et al. 2025. “Rapid Polygenic Adaptation in a Wild Population of Ash Trees Under a Novel Fungal Epidemic.” *Science* 388 (6754): 1422–25. <https://doi.org/10.1126/science.adp2990>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mitchell2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mitchell, R. J., J. K. Beaton, P. E. Bellamy, et al. 2014. “Ash Dieback in the UK: A Review of the Ecological and Conservation Implications and Potential Management Options.” *Biological Conservation* 175: 95–109. <https://doi.org/10.1016/j.biocon.2014.04.019>.

```@raw html
</div>
```

```@raw html
<div id="ref-Parker2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Parker, Kimberly M., Verónica Barragán Borrero, Daniël M. van Leeuwen, Mark A. Lever, Bogdan Mateescu, and Michael Sander. 2019. “Environmental Fate of RNA Interference Pesticides: Adsorption and Degradation of Double-Stranded RNA Molecules in Agricultural Soils.” *Environmental Science & Technology* 53 (6): 3027–36. <https://doi.org/10.1021/acs.est.8b05576>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pascual2023" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pascual, Unai, Patricia Balvanera, Christopher B. Anderson, et al. 2023. “Diverse Values of Nature for Sustainability.” *Nature* 620 (7975): 813–23. <https://doi.org/10.1038/s41586-023-06406-9>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pena2001" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Peña, Leandro, Mar Martı́n-Trillo, José Juárez, José A. Pina, Luis Navarro, and José M. Martı́nez-Zapater. 2001. “Constitutive Expression of Arabidopsis LEAFY or APETALA1 Genes in Citrus Reduces Their Generation Time.” *Nature Biotechnology* 19 (3): 263–67. <https://doi.org/10.1038/85719>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pliura2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pliūra, Alfas, Vaidotas Lygis, Vytautas Suchockas, and Edmundas Bartkevičius. 2011. “Performance of Twenty-Four European Fraxinus excelsior Populations in Three Lithuanian Progeny Trials with a Special Emphasis on Resistance to Chalara fraxinea.” *Baltic Forestry* 17 (1): 17–34.

```@raw html
</div>
```

```@raw html
<div id="ref-Qiao2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Qiao, Lulu, Chi Lan, Luca Capriotti, et al. 2021. “Spray-Induced Gene Silencing for Disease Control Is Dependent on the Efficiency of Pathogen RNA Uptake.” *Plant Biotechnology Journal* 19 (9): 1756–68. <https://doi.org/10.1111/pbi.13589>.

```@raw html
</div>
```

```@raw html
<div id="ref-Redford2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Redford, Kent H., William Adams, and Georgina M. Mace. 2013. “Synthetic Biology and Conservation of Nature: Wicked Problems and Wicked Solutions.” *PLoS Biology* 11 (4): e1001530. <https://doi.org/10.1371/journal.pbio.1001530>.

```@raw html
</div>
```

```@raw html
<div id="ref-Roberts2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Roberts, Andrew F., Yann Devos, Godwin N. Y. Lemgo, and Xuguo Zhou. 2015. “Biosafety Research for Non-Target Organism Risk Assessment of RNAi-Based GE Plants.” *Frontiers in Plant Science* 6: 958. <https://doi.org/10.3389/fpls.2015.00958>.

```@raw html
</div>
```

```@raw html
<div id="ref-Stocks2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Stocks, Jonathan J., Carey L. Metheringham, William J. Plumb, et al. 2019. “Genomic Basis of European Ash Tree Resistance to Ash Dieback Fungus.” *Nature Ecology & Evolution* 3 (12): 1686–96. <https://doi.org/10.1038/s41559-019-1036-6>.

```@raw html
</div>
```

```@raw html
<div id="ref-Turczanski2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Turczański, Krzysztof, Marcin K. Dyderski, and Paweł Rutkowski. 2021. “Ash Dieback, Soil and Deer Browsing Influence Natural Regeneration of European Ash (Fraxinus excelsior L.).” *Science of the Total Environment* 752: 141787. <https://doi.org/10.1016/j.scitotenv.2020.141787>.

```@raw html
</div>
```

```@raw html
<div id="ref-Wang2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Wang, Ming, Arne Weiberg, Feng-Mao Lin, Bart P. H. J. Thomma, Hsien-Da Huang, and Hailing Jin. 2016. “Bidirectional Cross-Kingdom RNAi and Fungal Uptake of External RNAs Confer Plant Protection.” *Nature Plants* 2 (10): 16151. <https://doi.org/10.1038/nplants.2016.151>.

```@raw html
</div>
```

```@raw html
<div id="ref-WeigelNilsson1995" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Weigel, Detlef, and Ove Nilsson. 1995. “A Developmental Switch Sufficient for Flower Initiation in Diverse Plants.” *Nature* 377 (6549): 495–500. <https://doi.org/10.1038/377495a0>.

```@raw html
</div>
```

```@raw html
</div>
```
