# Engineering the Bumblebee Gut Microbiome Against Neonicotinoids
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [12-Week Symbiont Persistence, Competitive Displacement, and Floral
    Spillover](#12-week-symbiont-persistence-competitive-displacement-and-floral-spillover)
  - [Colony Demography, Stochastic PVA, and Wildflower–Pollinator
    Network
    Co-Benefits](#colony-demography-stochastic-pva-and-wildflowerpollinator-network-co-benefits)
- [Explicit Knowledge Gaps, Expert Elicitation, Ambiguity, and Value of
  Information](#explicit-knowledge-gaps-expert-elicitation-ambiguity-and-value-of-information)
  - [Structured Multi-Expert Elicitation and Deep
    Ambiguity](#structured-multi-expert-elicitation-and-deep-ambiguity)
  - [Value-of-Information Gating: Pharmacokinetics Before Field
    Trials](#value-of-information-gating-pharmacokinetics-before-field-trials)
- [References](#references)

## Ecological Context and Management Problem

Field-realistic exposure to systemic neonicotinoid insecticides severely
impairs temperate European populations of the buff-tailed bumblebee
(*Bombus terrestris*) and co-occurring wild pollinators (Goulson et al.
2015; Botías et al. 2021). In UK semi-field trials, colonies exposed to
field-realistic nectar and pollen concentrations of imidacloprid (0.7–6
ppb) suffered an 85% reduction in new queen production (Whitehorn et al.
2012), while chronic exposure at 10 ppb impaired pollen foraging,
elevated worker mortality, and increased colony failure (Gill et al.
2012). Across European arable landscapes, clothianidin seed treatments
depressed *B. terrestris* colony growth and reproduction in Sweden
(Rundlöf et al. 2015), nest neonicotinoid residues negatively predicted
reproductive output across the UK, Germany, and Hungary (Woodcock et al.
2017), and exposure of spring founding queens to 2.4 ppb thiamethoxam
reduced colony initiation by 26%, substantially elevating modelled
population extinction probability (Baron et al. 2017). Although
bumblebees possess endogenous cytochrome P450 (CYP9Q) enzymes capable of
selectively metabolising certain neonicotinoids such as thiacloprid,
nitro-substituted compounds including imidacloprid, clothianidin, and
thiamethoxam remain acutely neurotoxic to bumblebee nicotinic
acetylcholine receptors (Manjon et al.
2018).

Because bumblebees harbour a socially transmitted, host-specific core
gut microbiota—dominated in the hindgut ileum by the betaproteobacterium
*Snodgrassella alvi* alongside *Gilliamella* species (Kwong and Moran
2016)—that confers protection against the trypanosomatid parasite
*Crithidia bombi* (Koch and Schmid-Hempel 2011) yet is itself vulnerable
to agrochemical dysbiosis (Motta et al. 2018; Rothman et al. 2019, 2020;
Hotchkiss et al. 2022), researchers have proposed paratransgenesis:
engineering *S. alvi* to express heterologous pesticide-degrading
enzymes inside living bee guts. Synthetic-biology toolkits have
demonstrated *S. alvi* engineering for RNAi antiviral immunity and gut
biosensing in caged honeybees (*Apis mellifera*) over 5–15 day windows
(Leonard et al. 2018, 2020; Chhun et al. 2024, 2026), with recent
chromosomal integration methods markedly improving stability over
high-copy plasmids (Lariviere et al. 2024). Separately, free-living soil
bacteria and white-rot fungi possess verified neonicotinoid-degrading
pathways, including *Ensifer adhaerens* TMX-23 nitrile
hydratase/nitroreductase (Zhou et al. 2013), *Pseudomonas putida*
hydroxylation and nitroreduction (Lu et al. 2016), *Rhodococcus* sp.
BCH2 (Phugare and Jadhav 2015), and *Phanerochaete chrysosporium*
CYP5037B3/CYP5147A3 (Mori et al. 2021).

> **Critical Scientific Integrity Caveat:** **No published
> laboratory-to-field or semi-field trial has yet demonstrated an
> engineered *Snodgrassella alvi* (or *Gilliamella*) strain degrading
> neonicotinoids inside living *Bombus terrestris* colonies.** Existing
> *S. alvi* demonstrations (Leonard et al. 2018, 2020; Lariviere et al.
> 2024; Chhun et al. 2024, 2026) have operated primarily in caged *Apis
> mellifera* over 5–15 days targeting RNAi immunity or biosensing rather
> than xenobiotic detoxification, whereas *S. alvi* colonises the
> hindgut ileum *downstream* of midgut absorption into the haemolymph
> (Kwong and Moran 2016). Every parameter governing in-vivo
> neonicotinoid clearance, 12-week colony construct retention,
> overwintering queen diapause carryover, competitive fitness penalty,
> shared-flower horizontal spillover (Kraus et al. 2009), and
> intermediate metabolite toxicity is therefore explicitly tagged
> `:knowledge_gap` and analysed through structured multi-expert
> elicitation (Cooke 1991), credal ambiguity, Ben-Haim info-gap
> robustness (Ben-Haim 2006), and value-of-information gating rather
> than assumed as established performance.

This case study evaluates hypothetical engineered *S. alvi*
paratransgenesis against three benchmark strategies—`:no_intervention`,
`:native_probiotic_supplement`, and landscape
`:neonic_phaseout_floral_buffer`—while foregrounding ARIA TA5 biosafety,
horizontal spillover containment, and regulatory social licence
(Pascual et al. 2023; Redford et al. 2013).

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit the 15-parameter provenance
ledger. Notice that 4 parameters are explicitly tagged `:proxy_taxon`
(transferred from caged *Apis mellifera* assays) and 6 are tagged
`:knowledge_gap`.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = bumblebee_microbiome_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Bombus terrestris parameters", prov.grade_counts[:empirical]],
        ["Proxy-taxon parameters (Apis mellifera lab assays)", prov.grade_counts[:proxy_taxon]],
        ["Explicit :knowledge_gap parameters", prov.grade_counts[:knowledge_gap]],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                                | Count |
|:---------------------------------------------------|------:|
| Total audited parameters                           |    15 |
| Empirical Bombus terrestris parameters             |     5 |
| Proxy-taxon parameters (Apis mellifera lab assays) |     4 |
| Explicit :knowledge_gap parameters                 |     6 |
| Structured KnowledgeGap records                    |     7 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Proportional reduction in B. terrestris queen production under imidacloprid** (`imidacloprid_queen_reduction`) | 0.85 \[0.7, 0.95\] | proportion | `:empirical` | Bombus terrestris (UK semi-field experiment) — 85% reduction in new queen production following field-realistic imidacloprid exposure prior to field placement. | (Whitehorn et al. 2012) |
| **Field-realistic nectar and pollen imidacloprid concentration** (`imidacloprid_field_conc_ppb`) | 6.0 \[0.7, 10.0\] | ppb (ug/kg) | `:empirical` | Bombus terrestris European agroecosystem exposures — 0.7-6 ppb nectar/pollen in Whitehorn2012 and 10 ppb chronic sucrose in Gill2012 impairing foraging and raising colony failure. | (Whitehorn et al. 2012; Gill et al. 2012) |
| **Reduction in B. terrestris queen colony initiation under thiamethoxam** (`thiamethoxam_colony_init_reduction`) | 0.26 \[0.15, 0.4\] | proportion | `:empirical` | Bombus terrestris spring queens (UK) — 2.4 ppb thiamethoxam reduced proportion of queens laying eggs to initiate colonies by 26%, elevating extinction risk. | (Baron et al. 2017) |
| **Field-realistic spring queen thiamethoxam exposure** (`thiamethoxam_field_conc_ppb`) | 2.4 \[1.0, 5.0\] | ppb (ug/kg) | `:empirical` | UK, Swedish, German, and Hungarian oilseed-rape agroecosystems — 2.4 ppb tested in Baron2017; nest neonicotinoid residues negatively correlated with queen production across three European countries. | (Baron et al. 2017; Woodcock et al. 2017; Rundlöf et al. 2015) |
| **Annual temperate B. terrestris colony active duration** (`colony_active_duration_wk`) | 12.0 \[10.0, 16.0\] | weeks | `:empirical` | Temperate European Bombus terrestris — Annual eusocial colony cycle from spring founding through worker build-up to late-summer gyne/male production before diapause. | (Whitehorn et al. 2012; Rundlöf et al. 2015; Botías et al. 2021) |
| **Demonstrated engineered S. alvi functional persistence in caged bees** (`proxy_salvi_dsrna_persistence_d`) | 15.0 \[5.0, 15.0\] | days | `:proxy_taxon` | Apis mellifera caged laboratory assays (proxy for Bombus) — Engineered S. alvi maintained continuous dsRNA expression for \>=15 d in caged honeybees (5 d colonisation in Leonard2018); not a xenobiotic assay. | (Leonard et al. 2020, 2018) |
| **Host survival improvement from engineered S. alvi (antiviral proof of concept)** (`proxy_salvi_dwv_survival_gain`) | 0.365 \[0.2, 0.5\] | proportion | `:proxy_taxon` | Apis mellifera caged DWV challenge (proxy for paratransgenic efficacy) — Increased day-10 survival by 36.5% under viral challenge; not a neonicotinoid detoxification measurement. | (Leonard et al. 2020) |
| **High-copy plasmid retention in S. alvi after 7 days in vivo** (`proxy_highcopy_plasmid_ret_7d`) | 0.28 \[0.0, 0.28\] | proportion | `:proxy_taxon` | Apis mellifera biosensor assay (proxy for Bombus) — High-copy pBBR1 plasmids dropped to median 28% at 7 d and 0% by 14 d due to metabolic burden; low-copy or chromosomal integrations are far more stable. | (Chhun et al. 2024, 2026; Lariviere et al. 2024) |
| **Vulnerability of core S. alvi to agrochemical dysbiosis** (`proxy_microbiome_pesticide_sensitivity`) | 0.5 \[0.15, 0.8\] | proportion | `:proxy_taxon` | Apis mellifera and Bombus spp. gut microbiota studies — Glyphosate depletes S. alvi via class I EPSPS; selenate and imidacloprid perturb Bombus gut communities while intact microbiota protects against Crithidia bombi. | (Motta et al. 2018; Rothman et al. 2019, 2020; Hotchkiss et al. 2022; Koch and Schmid-Hempel 2011) |
| **In-vivo neonicotinoid clearance fraction by engineered S. alvi before neurotoxicity** (`in_vivo_neonic_clearance_frac`) | 0.35 \[0.0, 0.8\] | proportion | `:knowledge_gap` | Unmeasured in living Bombus terrestris (soil/fungal enzyme pathways only) — S. alvi colonises the hindgut ileum downstream of midgut absorption into haemolymph; in-vivo clearance kinetics before nAChR binding are unmeasured. | (Zhou et al. 2013; Lu et al. 2016; Phugare and Jadhav 2015; Mori et al. 2021; Kwong and Moran 2016) |
| **Engineered construct retention across full 12-week B. terrestris colony cycle** (`colony_construct_retention_12wk`) | 0.4 \[0.05, 0.9\] | proportion | `:knowledge_gap` | Unmeasured across a 12-week bumblebee colony cycle — Only 5-15 day caged A. mellifera trials exist; 12-week chromosomal stability and nestmate faecal transmission across worker cohorts remain untested. | (Chhun et al. 2024; Lariviere et al. 2024; Koch and Schmid-Hempel 2011) |
| **Vertical persistence of engineered S. alvi through overwintering queen diapause** (`queen_diapause_transmission_prob`) | 0.2 \[0.0, 0.7\] | probability | `:knowledge_gap` | Unmeasured in overwintering Bombus terrestris queens — Determines whether paratransgenesis persists across generations or requires costly annual re-inoculation, and sets environmental reversibility. | (Kwong and Moran 2016; Koch and Schmid-Hempel 2011) |
| **Competitive fitness penalty of heterologous enzyme expression in S. alvi** (`engineered_symbiont_fitness_cost`) | 0.25 \[0.05, 0.6\] | proportion | `:knowledge_gap` | Unmeasured for heterologous neonicotinoid-degrading payloads — High-copy expression burden eliminated engineered S. alvi within 14 d in Chhun2024; cofactor demand in microaerophilic gut biofilms may allow wild-type takeover. | (Chhun et al. 2024; Lariviere et al. 2024) |
| **Probability of engineered S. alvi or construct spillover via shared flowers** (`floral_horizontal_spillover_prob`) | 0.1 \[0.001, 0.4\] | probability | `:knowledge_gap` | Unmeasured in field pollinator networks — Despite Apis-vs-Bombus host specificity, landscape bumblebee foraging and faecal deposition on shared flowers could transfer strains to sympatric wild Bombus. | (Kwong and Moran 2016; Kraus et al. 2009; Goulson et al. 2015) |
| **Relative toxicity of microbial breakdown metabolites vs parent neonicotinoid** (`metabolite_residual_toxicity_ratio`) | 0.3 \[0.05, 1.2\] | dimensionless | `:knowledge_gap` | Unmeasured in Bombus terrestris — Critical caveat: thiamethoxam metabolises via bee-toxic clothianidin, and partial nitroreduction intermediates can retain or amplify nAChR toxicity (\>1.0). | (Manjon et al. 2018; Zhou et al. 2013; Lu et al. 2016; Phugare and Jadhav 2015) |

## Multi-Package Mechanistic Analysis

We execute `run_bumblebee_microbiome(seed=2026)`, integrating
`WildlifeEpidemiology`, `MatrixProjectionModels`, `PopulationViability`,
`BipartiteEcologicalNetworks`, `ExpertElicitation`, and
`DecisionAnalysis`.

``` julia
res = run_bumblebee_microbiome(seed=2026)

actions = [:no_intervention, :neonic_phaseout_floral_buffer,
           :native_probiotic_supplement, :engineered_salvi_paratransgenesis]
action_labels = ["No intervention", "Neonic phase-out + floral",
                 "Native probiotic", "Engineered S. alvi"]

evals = res.stages.demography.action_evals
pvas = res.stages.demography.pva_results

rows_bee = [
    [
        lbl,
        evals[a].exposure_mult,
        evals[a].lam_annual,
        pvas[a].final_extinction_prob,
        evals[a].b_terrestris_eq,
        evals[a].non_target_poll_eq,
        evals[a].plant_eq,
        evals[a].payoff,
    ]
    for (a, lbl) in zip(actions, action_labels)
]

md_table(
    ["Action", "Eff. neonic mult.", "Annual lambda", "20-yr PVA ext. prob.", "B. terrestris eq.", "Non-target poll. eq.", "Wildflower eq.", "Baseline payoff"],
    rows_bee;
    digits=3,
)
```

| Action | Eff. neonic mult. | Annual lambda | 20-yr PVA ext. prob. | B. terrestris eq. | Non-target poll. eq. | Wildflower eq. | Baseline payoff |
|:---|---:|---:|---:|---:|---:|---:|---:|
| No intervention | 1.0 | 0.198 | 1.0 | 0.392 | 0.273 | 0.563 | 21.566 |
| Neonic phase-out + floral | 0.24 | 2.888 | 0.0 | 0.827 | 0.604 | 0.792 | 47.063 |
| Native probiotic | 0.8 | 0.578 | 1.0 | 0.519 | 0.277 | 0.577 | 32.47 |
| Engineered S. alvi | 0.902 | 0.346 | 1.0 | 0.437 | 0.265 | 0.565 | 16.668 |

### 12-Week Symbiont Persistence, Competitive Displacement, and Floral Spillover

The 84-day `WildlifeEpidemiology` `MultiHostEnvModel` contrasts
high-copy plasmid expression (`pBBR1`, calibrated to Chhun et al. 2024)
against chromosomal integration (Lariviere et al. 2024) across a full
12-week temperate *B. terrestris* colony cycle, coupled with
shared-flower environmental transmission to sympatric wild *Bombus*.
Consistent with Chhun et al. (2024), high-copy `pBBR1` carriage
collapses rapidly from $90\%$ to $21.2\%$ by day 7 and $5.6\%$ by day
14—vanishing long before late-summer queen production. Chromosomal
integration improves persistence substantially, yet under a baseline
$25\%$ heterologous expression fitness penalty it still decays to
$12.7\%$ by week 12, while generating a $2.2\%$ peak horizontal
spillover prevalence in sympatric wild *Bombus* via shared flowers. The
accompanying `CoinfectionModel` confirms competitive disadvantage
against native gut symbionts ($R_{0,\text{eng}} = 1.65$ vs
$R_{0,\text{wild}} = 5.67$).

``` julia
sym_p = res.stages.symbiont.plasmid.sim
sym_c = res.stages.symbiont.chromosomal.sim

prev_p = sym_p.I[:, 1] ./ max.(sym_p.total_population[:, 1], 1e-9)
prev_c = sym_c.I[:, 1] ./ max.(sym_c.total_population[:, 1], 1e-9)
spill_c = sym_c.I[:, 2] ./ max.(sym_c.total_population[:, 2], 1e-9)
spill_p = sym_p.I[:, 2] ./ max.(sym_p.total_population[:, 2], 1e-9)

p1 = plot(sym_p.times, 100 .* prev_p;
          label="High-copy pBBR1 plasmid", color="#D55E00", lw=2.5,
          xlabel="Colony cycle (days)", ylabel="Engineered S. alvi carriage (%)",
          title="12-week construct retention in B. terrestris", legend=:topright,
          ylims=(-2, 98))
plot!(p1, sym_c.times, 100 .* prev_c;
      label="Chromosomal integration", color="#0072B2", lw=2.5)
vline!(p1, [7.0, 14.0]; color="#666666", ls=:dot, lw=1.3, label="Days 7 & 14 (Chhun 2024)")
annotate!(p1, 24.0, 52.0, text("pBBR1 day 7: $(fmt(100 * res.metrics[:pbbr1_day7_retention]; digits=1))%\nday 14: $(fmt(100 * res.metrics[:pbbr1_day14_retention]; digits=1))%", 8, :left))

p2 = plot(sym_c.times, 100 .* spill_c;
          label="Chromosomal spillover (peak $(fmt(100 * res.metrics[:sympatric_spillover_peak]; digits=2))%)",
          color="#CC79A7", lw=2.5, xlabel="Colony cycle (days)",
          ylabel="Sympatric wild Bombus prevalence (%)",
          title="Shared-flower horizontal spillover", legend=:topright,
          ylims=(-0.06, 2.90))
plot!(p2, sym_p.times, 100 .* spill_p;
      label="pBBR1 plasmid spillover", color="#E69F00", lw=2.2, ls=:dash)

fig1 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=7Plots.mm, top_margin=3Plots.mm)
png_figure(fig1)
```

![](06_bumblebee_microbiome_neonics_files/figure-commonmark/cell-5-output-1.png)

### Colony Demography, Stochastic PVA, and Wildflower–Pollinator Network Co-Benefits

At the baseline knowledge-gap midpoint ($35\%$ in-vivo clearance, $40\%$
12-week retention, $30\%$ metabolite toxicity), paratransgenesis
achieves an effective exposure multiplier of only $0.902$—raising annual
population growth from $\lambda_{\mathrm{annual}} = 0.198$
(`:no_intervention`) to $0.346$, still far below replacement
($\lambda = 1$) and resulting in $100\%$ 20-year quasi-extinction across
stochastic PVA replicates. By contrast, `:neonic_phaseout_floral_buffer`
slashes effective exposure to $0.240$ and elevates floral resources,
yielding $\lambda_{\mathrm{annual}} = 2.888$ and $0\%$ 20-year
quasi-extinction.

The `BipartiteEcologicalNetworks` analysis of a six-plant,
five-pollinator temperate arable network (connectance $0.733$,
$\mathrm{NODF} = 88.0$, $\mathrm{WNODF} = 72.3$, specialisation
$H_2' = 0.131$) exposes a structural asymmetry: paratransgenesis is
inherently single-taxon, lifting only *B. terrestris* while slightly
depressing sympatric *B. pascuorum* and *B. lapidarius* via floral
spillover (non-target pollinator equilibrium $0.265$). Landscape
neonicotinoid phase-out with floral margins restores the entire
pollination guild—lifting *B. terrestris* to $0.827$, non-target wild
pollinators to $0.604$, and wildflower equilibrium density to $0.792$.

``` julia
short_act = ["None", "Phase-out\n+ floral", "Native\nprobiotic", "Engineered\nS. alvi"]
x_a = collect(1:4)
lam_vals = [evals[a].lam_annual for a in actions]
ext_vals = [pvas[a].final_extinction_prob for a in actions]

p1 = bar(x_a, lam_vals;
         xticks=(x_a, short_act), color=["#4D4D4D", "#009E73", "#56B4E9", "#CC79A7"],
         legend=false, ylabel="Annual population growth (lambda)",
         title="Colony growth & 20-yr PVA extinction", ylims=(0, 3.65), bar_width=0.58)
hline!(p1, [1.0]; color=:black, ls=:dash, lw=1.4)
for (i, (lv, ev)) in enumerate(zip(lam_vals, ext_vals))
    annotate!(p1, i, lv + 0.28, text("λ=$(fmt(lv; digits=2))\nP(ext)=$(fmt(100*ev; digits=0))%", 8, :center))
end

w_b = 0.25
bt_eqs = [evals[a].b_terrestris_eq for a in actions]
nt_eqs = [evals[a].non_target_poll_eq for a in actions]
pl_eqs = [evals[a].plant_eq for a in actions]

p2 = bar(x_a .- w_b, bt_eqs; bar_width=w_b, label="B. terrestris", color="#0072B2",
         xticks=(x_a, short_act), ylabel="Mutualistic equilibrium density",
         title="Whole-guild vs single-species pollination rescue", ylims=(0, 1.15),
         legend=:topright)
bar!(p2, x_a, nt_eqs; bar_width=w_b, label="Non-target pollinators", color="#009E73")
bar!(p2, x_a .+ w_b, pl_eqs; bar_width=w_b, label="Wildflower guild", color="#E69F00")

fig2 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=8Plots.mm, top_margin=3Plots.mm)
png_figure(fig2)
```

![](06_bumblebee_microbiome_neonics_files/figure-commonmark/cell-6-output-1.png)

## Explicit Knowledge Gaps, Expert Elicitation, Ambiguity, and Value of Information

Because no living-colony neonicotinoid biodegradation trial exists,
seven explicit knowledge gaps govern whether paratransgenesis is
biologically viable or socially licensable.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `bee_in_vivo_detox_kinetics` | `in_vivo_neonic_clearance_frac` | `high` | Whether heterologous neonicotinoid-degrading enzymes expressed in hindgut-resident S. alvi detoxify imidacloprid, clothianidin, or thiamethoxam rapidly enough before midgut absorption causes neurotoxicity in B. terrestris. | If midgut uptake precedes hindgut degradation, engineered S. alvi yields zero colony protection despite in-vitro enzyme activity; dominates EVPI over downstream choices. | ExpertElicitation multi-expert LinearPool + CredalSet contrasting midgut-bypass vs hindgut-clearance beliefs, EVPPI, and EVSI for caged pharmacokinetic assays. | LC-MS/MS time-course quantification of parent neonicotinoid and metabolites in midgut, hindgut, haemolymph, and brain of B. terrestris workers colonised with engineered vs wild-type S. alvi. |
| `bee_colony_cycle_retention` | `colony_construct_retention_12wk` | `high` | Chromosomal stability and social transmission fidelity of engineered S. alvi across a full 12-week B. terrestris colony lifecycle under competitive native gut microbiota. | Rapid construct loss (as in 14-day pBBR1 loss in Chhun2024) collapses colony protection prior to late-season queen production, favouring pesticide phase-out instead. | WildlifeEpidemiology 84-day MultiHostEnvModel contrasting pBBR1 plasmid decay vs chromosomal retention, plus EVPPI and microcolony EVSI. | Longitudinal 12-week noninvasive faecal qPCR and amplicon tracking in contained B. terrestris colonies founded with chromosomally engineered S. alvi. |
| `bee_queen_diapause_carryover` | `queen_diapause_transmission_prob` | `high` | Survival of engineered S. alvi through 4-6 month overwintering B. terrestris queen diapause and vertical inoculation of first-brood spring workers. | Governs multi-year cost-effectiveness (annual re-inoculation vs self-sustaining) and environmental persistence / reversibility for biosafety regulators. | Multi-year Bombus demographic MPM and stochastic PVA coupling diapause carryover probability to recurring inoculation cost. | Controlled artificial-hibernation trials tracking engineered S. alvi CFU titres and genetic integrity in pre-diapause, post-diapause, and post-founding B. terrestris queens. |
| `bee_symbiont_fitness_cost` | `engineered_symbiont_fitness_cost` | `high` | Competitive fitness penalty in S. alvi and host metabolic/immune cost imposed by constitutive or inducible heterologous P450, nitroreductase, or nitrile hydratase expression. | High expression burden causes competitive displacement by wild-type S. alvi and can weaken native microbiome protection against Crithidia bombi. | WildlifeEpidemiology CoinfectionModel competition between engineered and wild-type S. alvi coupled to 12-week retention decay. | In-vivo co-colonisation competition assays (engineered vs barcoded wild-type S. alvi) in germ-free and conventional B. terrestris with and without C. bombi challenge. |
| `bee_floral_spillover_containment` | `floral_horizontal_spillover_prob` | `high` | Rate of horizontal transmission of engineered S. alvi or mobile genetic elements via shared flowers to sympatric wild Bombus species, Apis mellifera, and solitary bees. | Uncontained horizontal spread triggers severe precautionary penalties and may disqualify open-field deployment unless auxotrophic/kill-switch containment is proven. | BipartiteEcologicalNetworks wildflower-pollinator ODE plus MultiHostEnvModel floral reservoir W and GammaMaximin precautionary evaluation. | Enclosed flight-cage shared-flower transmission experiments pairing inoculated B. terrestris with sympatric B. pascuorum, B. lapidarius, and A. mellifera. |
| `bee_metabolite_toxicity` | `metabolite_residual_toxicity_ratio` | `medium` | Toxicity of intermediate microbial transformation products (such as clothianidin from thiamethoxam or desnitro/olefin imidacloprid derivatives) to Bombus nAChRs. | Incomplete degradation pathways could convert thiamethoxam into equally or more persistent bee-toxic clothianidin, causing net harm (\>1.0 toxicity ratio). | Explicit uncertainty axis spanning \[0.15, 1.05\] in the 16-state decision problem and EVPPI/EVSI safety-gate screening. | Acute and chronic oral LD50 and sublethal proboscis-extension and foraging assays on B. terrestris using purified microbial degradation intermediates identified by LC-HRMS. |
| `bee_regulatory_social_licence` | `structural` | `high` | Regulatory pathway (GMO vs live microbial product), liability, and public, beekeeper, and farmer acceptability of releasing engineered gut bacteria into wild bumblebees versus neonicotinoid restriction. | Regulatory or social veto can render open-field paratransgenesis infeasible regardless of laboratory efficacy, leaving landscape pesticide phase-out and floral strips dominant. | CredalSet contrasting synthetic-biology vs precautionary regulatory priors, EAdmissible overlap, and Ben-Haim info-gap robustness. | Early regulatory pre-submission scoping (EFSA / UK Defra-ACRE) paired with structured stakeholder deliberation among beekeepers, conservation NGOs, and arable growers. |

All seven gaps interact sequentially to form strict go/no-go gates:

- **In-vivo detoxification kinetics (`bee_in_vivo_detox_kinetics`):**
  *S. alvi* resides in the hindgut ileum (Kwong and Moran 2016); if
  midgut absorption into the haemolymph precedes hindgut cleavage,
  in-vitro enzyme activity yields negligible neuroprotection.
- **12-week colony retention (`bee_colony_cycle_retention`) and symbiont
  fitness cost (`bee_symbiont_fitness_cost`):** Metabolic burden from
  heterologous P450/nitroreductase expression accelerates displacement
  by native *S. alvi* (Chhun et al. 2024; Lariviere et al. 2024) and
  risks compromising *Crithidia bombi* defence (Koch and Schmid-Hempel
  2011).
- **Overwintering queen diapause carryover
  (`bee_queen_diapause_carryover`):** Controls both recurring annual
  inoculation costs and environmental reversibility.
- **Floral horizontal spillover (`bee_floral_spillover_containment`) and
  intermediate metabolite toxicity (`bee_metabolite_toxicity`):**
  Shared-flower transmission to sympatric wild *Bombus* (Kraus et
  al. 2009) triggers severe biosafety penalties, while incomplete
  thiamethoxam transformation can yield persistent, bee-toxic
  clothianidin \[residual toxicity ratio $> 1.0$; Zhou et al. (2013);
  Manjon et al. (2018)\].
- **Regulatory social licence (`bee_regulatory_social_licence`):** GMO
  environmental release rules and stakeholder opposition
  (Pascual et al. 2023; Redford et al. 2013)
  can foreclose field deployment irrespective of laboratory efficacy.

### Structured Multi-Expert Elicitation and Deep Ambiguity

Using `ExpertElicitation`, we fit Beta quantile judgements for in-vivo
neonicotinoid clearance across three distinct disciplines: an optimistic
synthetic biologist (median $0.66$), a moderate bee microbiologist
(median $0.35$), and a cautious ecotoxicologist sceptical that hindgut
*S. alvi* can intercept midgut-absorbed insecticides (median $0.12$).
Variance decomposition of the weighted `LinearPool` (mean $0.370$)
reveals that **$64.3\%$ of total uncertainty is between-expert
structural disagreement** (`disagreement_fraction = 0.643`, mean
off-diagonal Jensen–Shannon divergence $0.344$).

Propagating the three expert priors into a 16-state `DecisionAnalysis`
credal set (crossing in-vivo clearance, 12-week chromosomal retention,
metabolite toxicity, and floral spillover) yields a stark divergence
between disciplinary views and robust decision rules:

``` julia
dec = res.stages.decision
voi = res.voi_summary
pt = dec.problem.payoff
pts = dec.credal_problem.belief.points
eu_syn = pt.Q * pts[1]
eu_mic = pt.Q * pts[2]
eu_tox = pt.Q * pts[3]

rows_dec = [
    [
        lbl,
        eu_syn[i],
        eu_mic[i],
        eu_tox[i],
        dec.meu.scores[i],
        dec.gamma_maximin.scores[i],
        dec.minimax_regret.scores[i],
        dec.info_gap.robustness[i],
    ]
    for (i, lbl) in enumerate(action_labels)
]

md_table(
    ["Action", "EU (SynBio)", "EU (Micro.)", "EU (Ecotox.)", "Pooled MEU", "Gamma-Maximin", "Minimax Regret", "Info-Gap alpha"],
    rows_dec;
    digits=2,
)
```

| Action | EU (SynBio) | EU (Micro.) | EU (Ecotox.) | Pooled MEU | Gamma-Maximin | Minimax Regret | Info-Gap alpha |
|:---|---:|---:|---:|---:|---:|---:|---:|
| No intervention | 21.57 | 21.57 | 21.57 | 21.57 | 21.57 | 48.68 | 0 |
| Neonic phase-out + floral | 47.06 | 47.06 | 47.06 | 47.06 | 47.06 | 23.18 | 1 |
| Native probiotic | 32.47 | 32.47 | 32.47 | 32.47 | 32.47 | 37.78 | 0 |
| Engineered S. alvi | 55.99 | 25.42 | 7.16 | 28.2 | 7.16 | 50.08 | 0 |

Only the optimistic synthetic biologist’s prior prefers
`:engineered_salvi_paratransgenesis` ($55.99$ vs $47.06$ for phase-out),
making both strategies E-admissible (`n_eadmissible_actions = 2`). Under
every pooled or risk-aware criterion—Max Expected Utility ($47.06$ vs
$28.20$), Credal $\Gamma$-Maximin ($47.06$ vs $7.16$), Minimax Regret
($23.18$ vs $50.08$), and Ben-Haim Info-Gap robustness at $90\%$ of
nominal MEU \[$\hat{\alpha} = 1.00$ vs $0.00$; Ben-Haim
(2006)\]—**`:neonic_phaseout_floral_buffer` dominates unambiguously**.

### Value-of-Information Gating: Pharmacokinetics Before Field Trials

Overall EVPI is $6.82$ payoff units, with credal robust EVPI spanning
$[0.20, 13.72]$ across the expert panel. Critically, univariate EVPPI is
positive *only* for **in-vivo clearance** ($0.89$), while 12-week
retention, metabolite toxicity, and floral spillover individually show
near-zero univariate EVPPI ($\approx 0.00$): proving stable retention or
containment cannot rescue paratransgenesis unless midgut bypass is ruled
out first. Accordingly, a **caged LC-MS/MS haemolymph pharmacokinetics
and metabolite screen** delivers $\mathrm{EVSI} = 1.26$, whereas a
**12-week contained microcolony faecal qPCR retention trial** yields
$\mathrm{EVSI} \approx 0.00$ (and robust worst-case EVSI across all
three experts is $0.00$ because under the ecotoxicologist’s prior,
phase-out remains preferred even after positive lab signals). This
establishes a strict research-triage gate: invest in contained
pharmacokinetic clearance assays before spending resources on
long-duration colony retention or regulatory release dossiers.

``` julia
elic = res.stages.elicitation
xs = range(0.005, 0.845; length=250)
pdf_fn = EcologicalCaseStudies.Distributions.pdf

p1 = plot(xs, [pdf_fn(elic.fits.synbio.distribution, x) for x in xs];
          label="Synthetic biologist (med. 0.66)", color="#0072B2", lw=2.3,
          xlabel="In-vivo neonicotinoid clearance fraction", ylabel="Probability density",
          title="Multi-expert elicitation (64.3% between-expert var.)", legend=:topright)
plot!(p1, xs, [pdf_fn(elic.fits.microbiologist.distribution, x) for x in xs];
      label="Bee microbiologist (med. 0.35)", color="#009E73", lw=2.3)
plot!(p1, xs, [pdf_fn(elic.fits.ecotoxicologist.distribution, x) for x in xs];
      label="Ecotoxicologist (med. 0.12)", color="#D55E00", lw=2.3)
plot!(p1, xs, [pdf_fn(elic.clearance_pool, x) for x in xs];
      label="LinearPool mixture", color="#222222", lw=2.6, ls=:dash)

voi_labs = ["EVPI\n(pooled)", "Robust\nEVPI (max)", "EVPPI\nclearance", "EVSI\ncaged PK", "EVSI\n12-wk ret."]
voi_v = [voi[:evpi], voi[:robust_evpi_upper], voi[:evppi_in_vivo_clearance],
         voi[:evsi_caged_pk_assay], max(0.0, voi[:evsi_12wk_retention])]
voi_c = ["#333333", "#666666", "#0072B2", "#009E73", "#D55E00"]

p2 = bar(1:length(voi_v), voi_v;
         xticks=(1:length(voi_v), voi_labs), color=voi_c, legend=false,
         ylabel="Value of information (payoff units)",
         title="VOI research gate: PK assay vs 12-wk retention",
         ylims=(0, 15.6), bar_width=0.58, xtickfontsize=8)
for (i, v) in enumerate(voi_v)
    annotate!(p2, i, v + 0.45, text(string(round(v; digits=2)), 8, :center))
end

fig3 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=8Plots.mm, top_margin=3Plots.mm)
png_figure(fig3)
```

![](06_bumblebee_microbiome_neonics_files/figure-commonmark/cell-9-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Baron2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baron, Gemma L., Vincent A. A. Jansen, Mark J. F. Brown, and Nigel E. Raine. 2017. “Pesticide Reduces Bumblebee Colony Initiation and Increases Probability of Population Extinction.” *Nature Ecology & Evolution* 1 (9): 1308–16. <https://doi.org/10.1038/s41559-017-0260-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-BenHaim2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ben-Haim, Yakov. 2006. *Info-Gap Decision Theory: Decisions Under Severe Uncertainty*. 2nd ed. Academic Press. <https://doi.org/10.1016/B978-0-12-373552-2.X5000-0>.

```@raw html
</div>
```

```@raw html
<div id="ref-Botias2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Botías, Cristina, Julia C. Jones, Tobias Pamminger, Ignasi Bartomeus, William O. H. Hughes, and Dave Goulson. 2021. “Multiple Stressors Interact to Impair the Performance of Bumblebee Bombus terrestris Colonies.” *Journal of Animal Ecology* 90 (2): 415–31. <https://doi.org/10.1111/1365-2656.13375>.

```@raw html
</div>
```

```@raw html
<div id="ref-Chhun2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Chhun, Audam, Silvia Moriano-Gutierrez, Florian Zoppi, Amélie Cabirol, Philipp Engel, and Yolanda Schaerli. 2024. “An Engineered Bacterial Symbiont Allows Noninvasive Biosensing of the Honey Bee Gut Environment.” *PLOS Biology* 22 (3): e3002523. <https://doi.org/10.1371/journal.pbio.3002523>.

```@raw html
</div>
```

```@raw html
<div id="ref-Chhun2026" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Chhun, Audam, Alex Quinn, Ana Isabel Pérez-Lorente, et al. 2026. “An Engineered Bacterial Symbiont Maps Micron-Scale Sugar Gradients in the Honeybee Gut.” *PLOS Biology* 24 (9): e3003997. <https://doi.org/10.1371/journal.pbio.3003997>.

```@raw html
</div>
```

```@raw html
<div id="ref-Cooke1991" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cooke, Roger M. 1991. *Experts in Uncertainty: Opinion and Subjective Probability in Science*. Oxford University Press.

```@raw html
</div>
```

```@raw html
<div id="ref-Gill2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gill, Richard J., Oscar Ramos-Rodriguez, and Nigel E. Raine. 2012. “Combined Pesticide Exposure Severely Affects Individual- and Colony-Level Traits in Bees.” *Nature* 491: 105–8. <https://doi.org/10.1038/nature11585>.

```@raw html
</div>
```

```@raw html
<div id="ref-Goulson2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Goulson, Dave, Elizabeth Nicholls, Cristina Botías, and Ellen L. Rotheray. 2015. “Bee Declines Driven by Combined Stress from Parasites, Pesticides, and Lack of Flowers.” *Science* 347 (6229): 1255957. <https://doi.org/10.1126/science.1255957>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hotchkiss2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hotchkiss, Michelle Z., Alexandre J. Poulain, and Jessica R. K. Forrest. 2022. “Pesticide-Induced Disturbances of Bee Gut Microbiotas.” *FEMS Microbiology Reviews* 46 (2): fuab056. <https://doi.org/10.1093/femsre/fuab056>.

```@raw html
</div>
```

```@raw html
<div id="ref-Koch2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Koch, Hauke, and Paul Schmid-Hempel. 2011. “Socially Transmitted Gut Microbiota Protect Bumble Bees Against an Intestinal Parasite.” *Proceedings of the National Academy of Sciences* 108 (48): 19288–92. <https://doi.org/10.1073/pnas.1110474108>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kraus2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kraus, F. B., S. Wolf, and R. F. A. Moritz. 2009. “Male Flight Distance and Population Substructure in the Bumblebee Bombus terrestris.” *Journal of Animal Ecology* 78 (1): 247–52. <https://doi.org/10.1111/j.1365-2656.2008.01479.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kwong2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kwong, Waldan K., and Nancy A. Moran. 2016. “Gut Microbial Communities of Social Bees.” *Nature Reviews Microbiology* 14 (6): 374–84. <https://doi.org/10.1038/nrmicro.2016.43>.

```@raw html
</div>
```

```@raw html
<div id="ref-Lariviere2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Lariviere, Patrick J., A. H. M. Zuberi Ashraf, Lucio Navarro-Escalante, et al. 2024. “One-Step Genome Engineering in Bee Gut Bacterial Symbionts.” *mBio* 15 (9): e01392–24. <https://doi.org/10.1128/mbio.01392-24>.

```@raw html
</div>
```

```@raw html
<div id="ref-Leonard2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Leonard, Sean P., Jiri Perutka, J. Elijah Powell, et al. 2018. “Genetic Engineering of Bee Gut Microbiome Bacteria with a Toolkit for Modular Assembly of Broad-Host-Range Plasmids.” *ACS Synthetic Biology* 7 (5): 1279–90. <https://doi.org/10.1021/acssynbio.7b00399>.

```@raw html
</div>
```

```@raw html
<div id="ref-Leonard2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Leonard, Sean P., J. Elijah Powell, Jiri Perutka, et al. 2020. “Engineered Symbionts Activate Honey Bee Immunity and Limit Pathogens.” *Science* 367 (6477): 573–76. <https://doi.org/10.1126/science.aax9039>.

```@raw html
</div>
```

```@raw html
<div id="ref-Lu2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Lu, T. Q., S. Y. Mao, S. L. Sun, W. L. Yang, F. Ge, and Y. J. Dai. 2016. “Regulation of Hydroxylation and Nitroreduction Pathways During Metabolism of the Neonicotinoid Insecticide Imidacloprid by Pseudomonas putida.” *Journal of Agricultural and Food Chemistry* 64 (24): 4866–75. <https://doi.org/10.1021/acs.jafc.6b01376>.

```@raw html
</div>
```

```@raw html
<div id="ref-Manjon2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Manjon, Cristina, Bartlomiej J. Troczka, Marion Zaworra, et al. 2018. “Unravelling the Molecular Determinants of Bee Sensitivity to Neonicotinoid Insecticides.” *Current Biology* 28 (7): 1137–43. <https://doi.org/10.1016/j.cub.2018.02.045>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mori2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mori, Toshio, Haruka Ohno, Hirofumi Ichinose, Hirokazu Kawagishi, and Hirofumi Hirai. 2021. “White-Rot Fungus Phanerochaete chrysosporium Metabolizes Chloropyridinyl-Type Neonicotinoid Insecticides by an N-Dealkylation Reaction Catalyzed by Two Cytochrome P450s.” *Journal of Hazardous Materials* 402: 123831. <https://doi.org/10.1016/j.jhazmat.2020.123831>.

```@raw html
</div>
```

```@raw html
<div id="ref-Motta2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Motta, Erick V. S., Kasie Raymann, and Nancy A. Moran. 2018. “Glyphosate Perturbs the Gut Microbiota of Honey Bees.” *Proceedings of the National Academy of Sciences* 115 (41): 10305–10. <https://doi.org/10.1073/pnas.1803880115>.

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
<div id="ref-Phugare2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Phugare, Sachin S., and Jyoti P. Jadhav. 2015. “Biodegradation of Acetamiprid by Isolated Bacterial Strain Rhodococcus Sp. BCH2 and Toxicological Analysis of Its Metabolites in Silkworm (Bombyx mori).” *CLEAN – Soil, Air, Water* 43 (2): 296–304. <https://doi.org/10.1002/clen.201200563>.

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
<div id="ref-Rothman2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rothman, Jason A., Laura Leger, Peter Graystock, Kaleigh A. Russell, and Quinn S. McFrederick. 2019. “The Bumble Bee Microbiome Increases Survival of Bees Exposed to Selenate Toxicity.” *Environmental Microbiology* 21 (9): 3417–29. <https://doi.org/10.1111/1462-2920.14641>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rothman2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rothman, Jason A., Kaleigh A. Russell, Laura Leger, Quinn S. McFrederick, and Peter Graystock. 2020. “The Direct and Indirect Effects of Environmental Toxicants on the Health of Bumblebees and Their Microbiomes.” *Proceedings of the Royal Society B: Biological Sciences* 287 (1937): 20200980. <https://doi.org/10.1098/rspb.2020.0980>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rundlof2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rundlöf, Maj, Georg K. S. Andersson, Riccardo Bommarco, et al. 2015. “Seed Coating with a Neonicotinoid Insecticide Negatively Affects Wild Bees.” *Nature* 521 (7550): 77–80. <https://doi.org/10.1038/nature14420>.

```@raw html
</div>
```

```@raw html
<div id="ref-Whitehorn2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Whitehorn, Penelope R., Stephanie O’Connor, Felix L. Wäckers, and Dave Goulson. 2012. “Neonicotinoid Pesticide Reduces Bumble Bee Colony Growth and Queen Production.” *Science* 336 (6079): 351–52. <https://doi.org/10.1126/science.1215025>.

```@raw html
</div>
```

```@raw html
<div id="ref-Woodcock2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Woodcock, B. A., J. M. Bullock, R. F. Shore, et al. 2017. “Country-Specific Effects of Neonicotinoid Pesticides on Honey Bees and Wild Bees.” *Science* 356 (6345): 1393–95. <https://doi.org/10.1126/science.aaa1190>.

```@raw html
</div>
```

```@raw html
<div id="ref-Zhou2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Zhou, Guang-Can, Ying Wang, Shan Zhai, et al. 2013. “Biodegradation of the Neonicotinoid Insecticide Thiamethoxam by the Nitrogen-Fixing and Plant-Growth-Promoting Rhizobacterium Ensifer adhaerens Strain TMX-23.” *Applied Microbiology and Biotechnology* 97: 4065–74. <https://doi.org/10.1007/s00253-012-4638-3>.

```@raw html
</div>
```

```@raw html
</div>
```
