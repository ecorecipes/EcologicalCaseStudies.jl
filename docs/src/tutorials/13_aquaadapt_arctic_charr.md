# Arctic Charr (Salvelinus alpinus) Thermal Adaptation & Surrogate Broodstock
Simon Frost

- [Ecological Context & Management
  Problem](#ecological-context--management-problem)
- [Evidence Base & Parameter
  Provenance](#evidence-base--parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Stage 1: Age-Structured Charr Demography & Thermal–Oxygen Habitat
    Squeeze](#stage-1-age-structured-charr-demography--thermaloxygen-habitat-squeeze)
  - [Stage 2: Ryman–Laikre $N_e$ Collapse & Moving-Optimum Evolutionary
    Rescue](#stage-2-rymanlaikre-n_e-collapse--moving-optimum-evolutionary-rescue)
  - [Stage 3: Stochastic Genetic-Rescue PVA vs F2 Outbreeding
    Breakdown](#stage-3-stochastic-genetic-rescue-pva-vs-f2-outbreeding-breakdown)
  - [Stage 4: Three-Level eDNA Loch Monitoring
    Design](#stage-4-three-level-edna-loch-monitoring-design)
  - [Stage 5: Multi-Action Decision Analysis & Optional Extension
    Hooks](#stage-5-multi-action-decision-analysis--optional-extension-hooks)
- [Explicit Knowledge Gaps, Sensitivity & Value of
  Information](#explicit-knowledge-gaps-sensitivity--value-of-information)
  - [Stage 6: IDEA Expert Workshop, PERT/Metalog Fitting, & 2D Monte
    Carlo (`mc2d`) Epistemic
    EVPPI](#stage-6-idea-expert-workshop-pertmetalog-fitting--2d-monte-carlo-mc2d-epistemic-evppi)
  - [Wave 7 Diagnostics: Conjunctive VOI, Guardrailed EVPI, Priority
    Inversions & Breeding
    Audit](#wave-7-diagnostics-conjunctive-voi-guardrailed-evpi-priority-inversions--breeding-audit)
- [References](#references)

## Ecological Context & Management Problem

Glacial-relict lacustrine Arctic charr (*Salvelinus alpinus*) represent
one of the most climate-exposed cold-water freshwater vertebrates in
Britain and Ireland. Reworking and mechanistically upgrading the ARIA
**AquaAdapt** case studies from `AcceleratedAdaptation.jl` (vignettes
`05_aquaadapt_donor_selection` and `17_lineage_return`), this vignette
couples age-structured demography, exact supportive-breeding population
genetics, moving-optimum evolutionary rescue, stochastic genetic-rescue
viability analysis, environmental DNA (eDNA) surveillance design, and
multi-criteria value-of-information (VOI) decision analysis across
Scottish and northern UK oligotrophic lochs.

Four empirical features define the conservation dilemma:

1.  **The narrowest thermal polygon of British salmonids, compounded by
    hypolimnetic oxygen squeeze.** Across *Salmo salar*, *Salmo trutta*,
    and *Salvelinus alpinus*, Arctic charr possess the lowest upper
    thermal limits and narrowest tolerance polygon (Elliott and Elliott
    2010; Baroudy and Elliott 1994b). Eggs are the most vulnerable
    stage, incubating optimally at $4$–$8\,^\circ\text{C}$ with steep
    mortality above $8\,^\circ\text{C}$ (Elliott and Elliott 2010;
    Baroudy and Elliott 1994a), while Windermere juveniles exhibit 7-day
    upper incipient lethal temperatures ($LT_{50}$) of
    $18.7$–$21.6\,^\circ\text{C}$, ultimate upper lethal limits
    ($T_{UL}$) of $23.3$–$26.6\,^\circ\text{C}$, and high-ration growth
    optima of $14.0$–$17.2\,^\circ\text{C}$ (Baroudy and Elliott 1994b;
    Elliott and Elliott 2010). Across Britain and Ireland, Maitland et
    al. (2007) catalogued 258 natural Scottish charr lochs (at least 12
    extinct, 4.65%), 4 of 12 English lakes extinct, and roughly 30% of
    74 historical Irish populations lost; post-1990, 10 of 11 monitored
    UK populations declined alongside global summer lake surface warming
    averaging $0.34\,^\circ\text{C}\,\text{decade}^{-1}$ (Winfield et
    al. 2010; O’Reilly et al. 2015).
    Crucially, Windermere hydroacoustics showed that hypolimnetic
    dissolved oxygen fell by
    $0.03$–$0.04\,\text{mg}\,\text{L}^{-1}\,\text{yr}^{-1}$ between 1969
    and 2004, with charr actively avoiding bottom water below
    $2.3$–$3.1\,\text{mg}\,\text{L}^{-1}$ (Jones et al. 2008; Winfield
    et al. 2008) — compressing the cold profundal refuge simultaneously
    from below via eutrophication and from above via epilimnetic
    warming, while reduced ice cover alters competitive balance with
    brown trout (*Salmo trutta*) (Ulvan et al. 2011).
2.  **Slow wild life history, postglacial ecomorph diversity, and
    unmeasured wild heritability.** Wild UK females mature late — around
    6+ years in Windermere (mean spawning ages ~8 yr for autumn spawners
    and ~9 yr for spring spawners), producing 425–544 eggs per
    $100\,\text{g}$ body mass (Frost 1965; Baroudy and Elliott 1994a;
    Klemetsen et al. 2003) — and ~10,000 years of postglacial isolation
    has generated genetically distinct loch lineages and sympatric
    trophic morphs such as the three functional morphs in Loch Rannoch
    (Klemetsen 2010; Bryce et al. 2016). Although thermal-tolerance QTL
    homologies with rainbow trout are conserved in *S. alpinus*
    (Somorjai et al. 2003), narrow-sense heritability ($h^2$) has
    **never been measured in wild Scottish glacial-relict lochs**.
    Salmonid proxy studies illustrate both opportunity and constraint:
    rainbow trout (*Oncorhynchus mykiss*) show $h^2 = 0.407$–$0.477$
    (Perry et al. 2005) and respond to sustained thermal selection (Chen
    et al. 2015), and Atlantic salmon (*Salmo salar*) family variation
    in $\text{CT}_{\max}$ covaries with hypoxia tolerance and cardiac
    morphology (Anttila et al. 2013); yet warm acclimation diminishes
    $h^2$ and causes genotype-by-environment (G×E) re-ranking in *S.
    salar* (Debes et al. 2021), and Chinook salmon (*O. tshawytscha*)
    lack additive genetic variance at the cardiac arrhythmic ceiling
    (Muñoz et al. 2015). Genomic prediction (Meuwissen et al. 2001;
    Houston et al. 2020) must therefore be balanced against preserving
    standing evolutionary potential (Sgrò et al. 2011).
3.  **Surrogate broodstock generation-time compression.** Xenogeneic
    primordial germ-cell and spermatogonial transplantation into sterile
    triploid salmonid hosts enables cryopreserved donor germ cells (~45%
    post-thaw viability; nearly half of sterile recipients maturing with
    100% donor-derived gametes) to produce pure donor progeny (Takeuchi
    et al. 2004; Okutsu et al. 2007; Lee et al. 2013; Yoshizaki and
    Yazawa 2019). Using fast-maturing brook trout (*Salvelinus
    fontinalis*) (Hutchings 1993) as surrogate hosts could compress the
    ~6-year wild charr breeding cycle by roughly fourfold, yet maternal
    yolk-provisioning effects and first-year wild fry survival remain
    completely untested in oligotrophic Scottish lochs.
4.  **Ryman–Laikre $N_e$ collapse and F2 outbreeding depression upon
    lineage return.** Returning captive-propagated offspring to an
    extant loch invokes the exact Ryman and Laikre (1991) trade-off:
    $$\frac{1}{N_e} = \frac{x^2}{N_c} + \frac{(1 - x)^2}{N_w},$$ where
    excessive hatchery reproductive share $x$ from a small donor
    effective size $N_c \ll N_w$ sharply collapses combined effective
    population size — as observed empirically in Hood River steelhead
    (*O. mykiss*), where supplementation cut combined $N_e$ by ~66%
    despite doubling adult spawners (Christie et al. 2012).
    Simultaneously, while assisted gene flow and genetic rescue can
    alleviate inbreeding depression when donor and recipient
    environments match (Aitken and Whitlock 2013; Whiteley et al. 2015;
    Bell et al. 2025), crossing lineages isolated for $>500$ years
    across divergent habitats carries severe F2 hybrid breakdown risk
    (Frankham et al. 2011), exemplified by odd- × even-broodyear pink
    salmon (*O. gorbuscha*) whose F2 returns collapsed to 0.21%
    (Gharrett et al. 1999).

To test these coupled trade-offs quantitatively,
`EcologicalCaseStudies.jl` chains `MatrixProjectionModels`,
`EffectivePopulationSize`, `EcologicalInterfaces`,
`PopulationViability`, `EcologicalMonitoring`, and `DecisionAnalysis`,
alongside optional weak-dependency extensions for `QTLSim.jl`
(`couple_qtlsim_genetics`) and `CategoricalEcology.jl`
(`certify_case_study`).

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = aquaadapt_charr_spec()
res = run_aquaadapt_charr(; seed=2026)
prov = verify_provenance(spec)

md_table(["Audit field", "Value"],
         [["Case study ID", spec.id],
          ["Recommended management action", res.recommended_action],
          ["Total literature parameters", prov.n_parameters],
          ["Empirical / meta-analysis / proxy / gap",
           "$(prov.grade_counts[:empirical]) / $(prov.grade_counts[:meta_analysis]) / $(prov.grade_counts[:proxy_taxon]) / $(prov.grade_counts[:knowledge_gap])"],
          ["Explicit knowledge gaps", prov.n_gaps],
          ["Core packages chained", join(string.(spec.packages), ", ")],
          ["Optional extension hooks", join(string.(spec.optional_extensions), ", ")]])
```

| Audit field | Value |
|:---|---:|
| Case study ID | `aquaadapt_charr` |
| Recommended management action | `integrated_remediation_and_split_surrogate` |
| Total literature parameters | 18 |
| Empirical / meta-analysis / proxy / gap | 6 / 3 / 5 / 4 |
| Explicit knowledge gaps | 5 |
| Core packages chained | EffectivePopulationSize, EcologicalInterfaces, MatrixProjectionModels, PopulationViability, EcologicalMonitoring, DecisionAnalysis |
| Optional extension hooks | QTLSim, CategoricalEcology |

## Evidence Base & Parameter Provenance

All 18 parameters entering Case Study 13 are explicitly
provenance-graded: 6 `:empirical` measurements directly from UK/European
*S. alpinus*, 3 `:meta_analysis` syntheses, 5 `:proxy_taxon` transfers
from related salmonids (explicitly flagged so their taxonomic transfer
is never mistaken for wild Scottish charr data), and 4 `:knowledge_gap`
parameters paired with formal `KnowledgeGap` entries below.

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Optimal egg incubation temperature** (`egg_optimal_temp`) | 7.0 \[4.0, 8.0\] | degC | `:meta_analysis` | `:epistemic` | Salvelinus alpinus (UK and European synthesis) — Eggs have the lowest thermal tolerance of all life stages; mortality escalates steeply above 8 degC. | (Elliott and Elliott 2010; Baroudy and Elliott 1994a) |
| **7-day upper incipient lethal temperature (LT50)** (`juvenile_uilt_7d`) | 21.5 \[18.7, 21.6\] | degC | `:empirical` | `:epistemic` | Salvelinus alpinus (Windermere, UK; alevins, fry, parr) — Fry and parr 7-day LT50 is 21.5-21.6 degC; cold-acclimated alevins drop as low as 18.7 degC. | (Baroudy and Elliott 1994b; Elliott and Elliott 2010) |
| **Ultimate upper lethal temperature (T_UL)** (`juvenile_ultimate_lethal_temp`) | 26.6 \[23.3, 26.6\] | degC | `:empirical` | `:epistemic` | Salvelinus alpinus (Windermere, UK; warm-acclimated juveniles) — Acute upper limit reaching 26.6 +/- 0.4 degC under upper acclimation; narrowest thermal polygon of British salmonids. | (Baroudy and Elliott 1994b; Elliott and Elliott 2010) |
| **Juvenile somatic growth optimum temperature** (`juvenile_growth_opt_temp`) | 15.5 \[14.0, 17.2\] | degC | `:meta_analysis` | `:epistemic` | Salvelinus alpinus (high-ration juvenile review) — Somatic growth peaks at 14.0-17.2 degC under maximal ration; feeding and growth are suppressed above 21-22 degC. | (Elliott and Elliott 2010) |
| **Hypolimnetic dissolved oxygen avoidance threshold** (`hypoxic_avoidance_do`) | 2.7 \[2.3, 3.1\] | mg L^-1 | `:empirical` | `:epistemic` | Salvelinus alpinus (Windermere north and south basins, UK) — Charr vertically avoid hypolimnetic water below 2.3-3.1 mg L^-1 DO; Windermere bottom DO declined 0.03-0.04 mg L^-1 yr^-1 (1969-2004). | (Jones et al. 2008; Winfield et al. 2008) |
| **Summer lake surface warming trend** (`lake_surface_warming_rate`) | 0.34 \[0.15, 0.6\] | degC decade^-1 | `:meta_analysis` | `:epistemic` | Global synthesis of 235 lakes (1985-2009) and UK charr lakes — Global mean summer lake surface warming is 0.34 degC decade^-1; 10 of 11 monitored UK charr populations declined post-1990. | (O’Reilly et al. 2015; Winfield et al. 2010) |
| **Historical extirpation fraction of natural lochs** (`scottish_loch_extirpation_fraction`) | 0.0465 \[0.0465, 0.3\] | dimensionless | `:empirical` | `:epistemic` | Salvelinus alpinus across Britain and Ireland — At least 12 of 258 (4.65%) natural Scottish lochs are extinct; roughly 30% of 74 historical Irish populations and 4 of 12 English lakes are extinct. | (Maitland et al. 2007; Winfield et al. 2010) |
| **Wild UK female age at first maturity** (`charr_female_age_maturity`) | 6.0 \[4.0, 8.0\] | yr | `:empirical` | `:epistemic` | Salvelinus alpinus (Windermere, UK and European review) — Windermere males mature around 5 yr and females at 6 yr or older (mean spawning female age roughly 8 yr autumn / 9 yr spring). | (Frost 1965; Klemetsen et al. 2003) |
| **Female relative fecundity** (`charr_relative_fecundity`) | 485.0 \[425.0, 544.0\] | eggs (100 g)^-1 | `:empirical` | `:epistemic` | Salvelinus alpinus (Windermere autumn and spring spawners) — 425 eggs per 100 g for autumn spawners versus 544 eggs per 100 g for spring spawners; absolute clutch spans 500-2000+ eggs across morphs. | (Frost 1965; Baroudy and Elliott 1994a; Klemetsen et al. 2003) |
| **Salmonid proxy narrow-sense heritability (h^2) of upper thermal tolerance** (`salmonid_ctmax_h2_proxy`) | 0.41 \[0.1, 0.48\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy taxa: Oncorhynchus mykiss, Salmo salar, Oncorhynchus tshawytscha (QTL homology in Salvelinus alpinus) — Oncorhynchus mykiss h^2 = 0.407-0.477 (Perry2005); Salmo salar h^2 diminishes and re-ranks under warm acclimation (Debes2021); O. tshawytscha cardiac arrhythmic ceiling shows zero V_A (Munoz2015). | (Perry et al. 2005; Debes et al. 2021; Anttila et al. 2013; Muñoz et al. 2015; Chen et al. 2015; Somorjai et al. 2003) |
| **Surrogate broodstock host generation time** (`surrogate_host_generation_time`) | 1.5 \[1.0, 2.0\] | yr | `:proxy_taxon` | `:epistemic` | Proxy taxon: brook trout (Salvelinus fontinalis) and aquaculture surrogate hosts — Fast-maturing salmonid hosts compress breeding cycles 3-5x relative to wild S. alpinus (5-6 yr); exact S. alpinus to S. fontinalis maturation schedule in UK hatcheries is unvalidated. | (Hutchings 1993; Yoshizaki and Yazawa 2019) |
| **Post-thaw germ-cell survival and sterile host maturation yield** (`cryo_germ_cell_viability`) | 0.45 \[0.25, 0.5\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy taxa: Oncorhynchus mykiss spermatogonia in triploid O. masou and O. mykiss — Approximately 45% spermatogonial survival post-freezing (Okutsu2007); nearly half of sterile triploid recipients mature producing 100% donor-derived gametes (Lee2013). | (Okutsu et al. 2007; Lee et al. 2013; Takeuchi et al. 2004; Yoshizaki and Yazawa 2019) |
| **Empirical fractional N_e reduction from hatchery supplementation** (`supportive_breeding_ne_reduction_proxy`) | 0.66 \[0.3, 0.8\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy taxon: Hood River steelhead (Oncorhynchus mykiss) — Hatchery supplementation reduced combined wild-plus-hatchery N_e by roughly 66% despite doubling total spawners (Christie2012); governed mechanistically by RymanLaikre1991. | (Ryman and Laikre 1991; Christie et al. 2012) |
| **Relative F2 hybrid survival under divergent-lineage crossing** (`f2_outbreeding_survival_ratio_proxy`) | 0.5 \[0.05, 1.0\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy taxa: Oncorhynchus gorbuscha (odd/even broodyears) and inland trout — Severe F2 breakdown (0.21% return) in divergent O. gorbuscha (Gharrett1999); Frankham2011 flags \>500 yr isolation across distinct habitats as high risk, contrasted with rescue in closely matched inbred trout (Bell2025). | (Gharrett et al. 1999; Frankham et al. 2011; Bell et al. 2025; Whiteley et al. 2015) |
| **Realised within-loch h^2 of thermal tolerance in wild Scottish S. alpinus under warm acclimation** (`wild_charr_loch_h2_ctmax`) | 0.25 \[0.0, 0.48\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured in wild Scottish glacial-relict Salvelinus alpinus lochs — Exploratory scoping range bounded by zero cardiac arrhythmic V_A (Munoz2015) and cool-acclimated O. mykiss (Perry2005); paired with :gap_wild_charr_h2. | (Somorjai et al. 2003; Debes et al. 2021; Muñoz et al. 2015; Meuwissen et al. 2001; Houston et al. 2020) |
| **F1/F2 fitness cost of crossing divergent Scottish S. alpinus lochs or sympatric ecomorphs** (`inter_loch_f2_outbreeding_cost`) | 0.2 \[-0.15, 0.7\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured across Scottish glacial-relict Salvelinus alpinus lochs — Negative lower bound represents heterosis or genetic rescue; positive upper bound represents F2 outbreeding breakdown disrupting local ecomorph adaptation; paired with :gap_inter_loch_outbreeding. | (Frankham et al. 2011; Gharrett et al. 1999; Bryce et al. 2016; Klemetsen 2010; Bell et al. 2025) |
| **Relative wild first-year survival of brook-trout-surrogate-derived S. alpinus fry** (`surrogate_fry_wild_survival_ratio`) | 0.4 \[0.05, 0.85\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured for S. alpinus gametes produced by S. fontinalis hosts in oligotrophic lochs — Heterospecific egg provisioning, yolk composition, epigenetic marks, and absence of natural redd imprinting have never been field-tested; paired with :gap_surrogate_fry_wild_survival. | (Okutsu et al. 2007; Lee et al. 2013; Yoshizaki and Yazawa 2019; Baroudy and Elliott 1994a) |
| **Realised hatchery-derived reproductive contribution x in extant lochs** (`charr_ryman_laikre_stocking_prop`) | 0.25 \[0.05, 0.75\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured for supportive stocking of Scottish Salvelinus alpinus lochs — Governs the simultaneous trade-off between thermal trait introgression and Ryman-Laikre N_e collapse; paired with :gap_ryman_laikre_vs_thermal_rescue. | (Ryman and Laikre 1991; Christie et al. 2012; Aitken and Whitlock 2013; Sgrò et al. 2011; Ulvan et al. 2011) |

## Multi-Package Mechanistic Analysis

We walk through the five live mechanistic stages returned by
`run_aquaadapt_charr(; seed=2026)`, with baseline focal loch census size
$N_0 = 900$, wild effective size $N_{e,w} = 180.0$, 40 physical donors
yielding post-cryopreservation donor effective size $N_{e,c} = 18.0$,
40-year cumulative warming $+1.36\,^\circ\text{C}$
($0.34\,^\circ\text{C}\,\text{decade}^{-1}$), and baseline profundal
hypoxia severity `0.45`.

### Stage 1: Age-Structured Charr Demography & Thermal–Oxygen Habitat Squeeze

`MatrixProjectionModels` builds a 9-age-class Leslie matrix calibrated
to Windermere/Scottish loch female life history (maturity at age 6,
relative fecundity $485\,\text{eggs}\,(100\,\text{g})^{-1}$). Under cool
oxic conditions, the population grows robustly ($\lambda = 1.111$, net
reproductive rate $R_0 = 2.109$, cohort generation time
$T_g = 6.16\,\text{yr}$, overlapping-generation demographic
$N_e = 212.8$, $N_e / N_c = 0.236$), with elasticity concentrated in
juvenile survival (`0.568`) and adult survival (`0.290`) over fecundity
(`0.142`).

``` julia
dem = res.stages.demography
demo_rows = [
    ["Cool oxic baseline (+0.00 degC, hypoxia 0.00)", dem.lambda_cool,
     "Persistently growing; `R_0` = $(round(dem.r0_cool; digits=2)), `T_g` = $(round(dem.generation_time; digits=2)) yr"],
    ["Warm + oxic (+1.36 degC, hypoxia 0.00)", dem.lambda_warm_oxic,
     "Egg incubation stress alone pushes lambda < 1"],
    ["Warm + hypoxic squeeze (+1.36 degC, hypoxia 0.45)", dem.lambda_warm_hypoxic,
     "Rapid decline; 40-yr deterministic N falls 900 -> $(round(dem.final_deterministic_n_squeeze; digits=1))"],
    ["Catchment P-remediation only (+1.36 degC, hypoxia 0.045)", dem.lambda_remediated,
     "Oxygen restored, yet warming alone keeps lambda < 1"],
    ["Integrated remediation + thermal adaptation (+0.95 degC shift)", dem.lambda_rescued,
     "Joint thermal and oxygen rescue restores lambda > 1"],
]

md_table(["Demographic regime", "Asymptotic lambda", "Ecological diagnosis"],
         demo_rows; digits=3)
```

| Demographic regime | Asymptotic lambda | Ecological diagnosis |
|:---|---:|---:|
| Cool oxic baseline (+0.00 degC, hypoxia 0.00) | 1.111 | Persistently growing; `R_0` = 2.11, `T_g` = 6.16 yr |
| Warm + oxic (+1.36 degC, hypoxia 0.00) | 0.963 | Egg incubation stress alone pushes lambda \< 1 |
| Warm + hypoxic squeeze (+1.36 degC, hypoxia 0.45) | 0.897 | Rapid decline; 40-yr deterministic N falls 900 -\> 10.0 |
| Catchment P-remediation only (+1.36 degC, hypoxia 0.045) | 0.956 | Oxygen restored, yet warming alone keeps lambda \< 1 |
| Integrated remediation + thermal adaptation (+0.95 degC shift) | 1.06 | Joint thermal and oxygen rescue restores lambda \> 1 |

A crucial management conclusion emerges immediately: **neither stressor
can be ignored**. Forty years of warming alone pushes $\lambda$ down to
`0.963`, profundal hypoxia drives it further to `0.897` (collapsing
deterministic abundance from `900` to `10.0` fish), and catchment
phosphorus mitigation alone still leaves $\lambda = 0.956 < 1$. Positive
long-term growth ($\lambda = 1.060$) is recovered only when profundal
oxygen remediation is coupled with a $+0.95\,^\circ\text{C}$ shift in
thermal tolerance.

### Stage 2: Ryman–Laikre $N_e$ Collapse & Moving-Optimum Evolutionary Rescue

`Stage 2` evaluates the twin population-genetic constraints of AquaAdapt
using `EffectivePopulationSize` and `EcologicalInterfaces`:

1.  **Ryman–Laikre supportive-breeding $N_e$ reduction.** With wild
    $N_{e,w} = 180.0$ and post-cryopreservation surrogate donor
    $N_{e,c} = 18.0$, the exact neutrality threshold above which
    supportive breeding causes net $N_e$ loss is
    $x^* = 2 N_c / (N_c + N_w) = 0.182$ (`18.2%` reproductive
    contribution). At baseline stocking ($x = 0.25$), combined $N_e$
    falls by `15.8%` to `151.6`; under heavy extant-loch supplementation
    ($x = 0.55$), combined $N_e$ collapses by `69.0%` to `55.8` —
    closely echoing the empirical ~66% Hood River steelhead collapse
    (Christie et al. 2012). Across six charr generations (~37–40 years),
    `EffectivePopulationSize.bottleneck_ne` shows that split-loch refuge
    banking maintains an exact multi-generation bottleneck $N_e$ of
    `168.2` (`98.2%` cumulative heterozygosity retention), compared with
    `103.5` (`97.1%`) under status-quo decline and only `63.5` (`95.4%`)
    under heavy single-loch supplementation.
2.  **Moving-optimum critical speed versus warming pace.** At
    $T_g = 6.16\,\text{yr}\,\text{gen}^{-1}$, summer lake warming of
    $0.34\,^\circ\text{C}\,\text{decade}^{-1}$ translates into a
    per-generation optimum shift of `0.209` phenotypic standard
    deviations per generation. Sweeping narrow-sense heritability
    $h^2 \in [0, 0.48]$ reveals critical evolutionary tracking speeds
    $c_{\text{crit}}$ of `0.010` at low warm-acclimated $h^2 = 0.05$,
    `0.048` at scoping wild $h^2 = 0.25$, `0.078` at the optimistic
    rainbow-trout proxy $h^2 = 0.41$ (Perry et al. 2005), and `0.092`
    even at $h^2 = 0.48$. **Every single critical speed falls well short
    of the empirical $0.209$ warming rate** — demonstrating
    mechanistically why slow-maturing wild UK charr cannot rely on
    unaided in-situ evolutionary rescue and require either surrogate
    host generation-time compression (`4.11×` via 1.5-yr brook trout
    hosts; Yoshizaki and Yazawa (2019); Hutchings (1993)) or cool-refuge
    relocation.

``` julia
gen = res.stages.genetics
sc = res.stages.scenario

# Left panel: exact Ryman-Laikre curve
p_rl = plot(gen.stocking_grid, gen.ryman_laikre_ne_curve;
            xlabel="Hatchery reproductive share (x)",
            ylabel="Combined effective population size (N_e)",
            title="Ryman-Laikre Supportive-Breeding N_e Collapse",
            color=:navy, linewidth=2.6, ylims=(0, 268), legend=:top,
            legend_columns=2, legendfontsize=7, label="Combined N_e(x)")
hline!(p_rl, [sc.wild_ne]; color=:gray40, linestyle=:dash, linewidth=1.6,
       label="Wild N_{e,w} = 180")
vline!(p_rl, [gen.ryman_laikre_neutral_x]; color=:goldenrod, linestyle=:dot,
       linewidth=2.0, label="Neutrality x* = 0.182")
scatter!(p_rl, [sc.stocking_prop, 0.55],
         [gen.ryman_laikre_ne_baseline, gen.ryman_laikre_ne_heavy];
         color=[:darkorange, :firebrick], markersize=6,
         label="x = 0.25 & x = 0.55")
annotate!(p_rl, sc.stocking_prop + 0.04, gen.ryman_laikre_ne_baseline + 8,
          text("N_e = 151.6\n(-15.8%)", 8, :left, :darkorange))
annotate!(p_rl, 0.55 + 0.03, gen.ryman_laikre_ne_heavy + 16,
          text("N_e = 55.8\n(-69.0%)", 8, :left, :firebrick))

# Right panel: moving-optimum critical speed c_crit vs h^2
p_evo = plot(gen.h2_sweep, gen.c_crit_sweep;
             xlabel="Thermal-tolerance narrow-sense heritability (h^2)",
             ylabel="Critical tracking speed (phenotypic SD / gen)",
             title="In-Situ Evolutionary Rescue Ceiling vs Warming",
             color=:teal, marker=:circle, markersize=4.5, linewidth=2.5,
             ylims=(0.0, 0.25), legend=:left, legendfontsize=8,
             label="Critical speed c_crit(h^2)")
hline!(p_evo, [gen.warming_speed_per_gen]; color=:firebrick, linestyle=:dash,
       linewidth=2.2, label="UK lake warming (0.209 / gen)")
scatter!(p_evo, [0.05, sc.h2_wild, sc.h2_proxy],
         [gen.critical_speed_low.value, gen.critical_speed_wild.value,
          gen.critical_speed_proxy.value];
         color=[:firebrick, :darkorange, :navy], marker=:diamond, markersize=6,
         label="Low (0.05), wild (0.25), proxy (0.41)")
annotate!(p_evo, 0.24, 0.175,
          text("Unaided evolution cannot\ntrack warming (gap > 2.6x)\n-> surrogate 4.11x compression",
               8, :center, :firebrick))

p1 = plot(p_rl, p_evo; layout=(1, 2), size=(960, 400), margin=5Plots.mm)
png_figure(p1)
```

```@raw html
<div id="fig-ryman-laikre-evolution">
```

![](13_aquaadapt_arctic_charr_files/figure-commonmark/fig-ryman-laikre-evolution-output-1.png)

Figure 1: Left: Exact Ryman-Laikre combined effective population size
N_e(x) versus hatchery reproductive share x for N\_{e,w} = 180 and
cryopreserved donor N\_{e,c} = 18, highlighting the neutrality threshold
x\* = 0.182 and the 69.0% N_e collapse under heavy extant-loch stocking
(x = 0.55). Right: Lande/EffectivePopulationSize moving-optimum critical
tracking speed c_crit across narrow-sense heritability h^2 in \[0,
0.48\], remaining strictly below the empirical UK per-generation warming
pace (0.209 SD/gen) even at the optimistic salmonid proxy h^2 = 0.41.

```@raw html
</div>
```

### Stage 3: Stochastic Genetic-Rescue PVA vs F2 Outbreeding Breakdown

To capture demographic and environmental stochasticity alongside
inbreeding accumulation (`lethal_equivalents_survival = 3.14`, initial
$F = 0.05$), `PopulationViability.simulate_genetic_rescue` projects 120
Beverton–Holt replicates over 40 years (carrying capacity $K = 1200$,
quasi-extinction threshold `40`, periodic stocked pulses discounted by
`surrogate_fry_survival = 0.40` from 120 fry to `48` surviving
juveniles) across three genetic compatibility regimes: benign
matched-donor rescue (`outbreeding_penalty = 0.0`), moderate F2 penalty
(`0.20`), and severe F2 outbreeding breakdown (`0.65` under hypoxic
squeeze).

``` julia
pva = res.stages.pva
pva_rows = [
    ["Baseline warm + hypoxic squeeze (no stocking)",
     pva.severe_f2_breakdown.baseline_extinction_prob,
     pva.severe_f2_breakdown.baseline.median_abundance[end],
     NaN, NaN],
    ["Benign matched-donor rescue (F2 penalty = 0.00)",
     pva.benign_rescue.rescued_extinction_prob,
     pva.benign_rescue.rescued.median_abundance[end],
     pva.benign_rescue.mean_inbreeding_rescued[end],
     pva.benign_rescue.mean_ne_rescued[end]],
    ["Moderate F2 outbreeding cost (F2 penalty = 0.20)",
     pva.moderate_f2_rescue.rescued_extinction_prob,
     pva.moderate_f2_rescue.rescued.median_abundance[end],
     pva.moderate_f2_rescue.mean_inbreeding_rescued[end],
     pva.moderate_f2_rescue.mean_ne_rescued[end]],
    ["Severe F2 hybrid breakdown (F2 penalty = 0.65, hypoxic)",
     pva.severe_f2_breakdown.rescued_extinction_prob,
     pva.severe_f2_breakdown.rescued.median_abundance[end],
     pva.severe_f2_breakdown.mean_inbreeding_rescued[end],
     pva.severe_f2_breakdown.mean_ne_rescued[end]],
]

md_table(["Stochastic 40-yr PVA scenario", "P(quasi-ext.)", "Median final N",
          "Final mean F", "Final mean N_e"],
         pva_rows; digits=3)
```

| Stochastic 40-yr PVA scenario | P(quasi-ext.) | Median final N | Final mean F | Final mean N_e |
|:---|---:|---:|---:|---:|
| Baseline warm + hypoxic squeeze (no stocking) | 1.0 | 0.0 | NaN | NaN |
| Benign matched-donor rescue (F2 penalty = 0.00) | 0.017 | 218.5 | 0.035 | 44.453 |
| Moderate F2 outbreeding cost (F2 penalty = 0.20) | 0.042 | 164.5 | 0.039 | 35.505 |
| Severe F2 hybrid breakdown (F2 penalty = 0.65, hypoxic) | 1.0 | 0.0 | 0.34 | 1.213 |

Without intervention, the focal loch faces certain 40-year
quasi-extinction (`P = 1.000`, median final abundance `0.0`).
Matched-donor thermal rescue paired with oxygen mitigation cuts
quasi-extinction risk to `0.017` (`1.7%`, median final abundance
`218.5`, final $F = 0.035$), and moderate F2 outbreeding cost (`0.20`)
raises risk modestly to `0.042` (`164.5` fish). Under severe F2 hybrid
breakdown (`0.65`) in a hypoxic loch, however, stocking fails completely
(`P = 1.000`, final $F = 0.340$, $N_e = 1.2$), mirroring the
catastrophic F2 collapse documented in divergent pink salmon lineages
(Gharrett et al. 1999).

``` julia
# Left panel: lambda across 5 demographic regimes
lam_labels = ["Cool\nbaseline", "Warm\n+ oxic", "Warm +\nhypoxic", "P-remed.\nonly", "Integrated\nrescue"]
lam_vals = [dem.lambda_cool, dem.lambda_warm_oxic, dem.lambda_warm_hypoxic,
            dem.lambda_remediated, dem.lambda_rescued]
lam_cols = [:steelblue, :darkorange, :firebrick, :goldenrod, :forestgreen]

p_lam = bar(1:5, lam_vals; xticks=(1:5, lam_labels), xtickfontsize=8,
            color=lam_cols, alpha=0.88, bar_width=0.62, legend=false,
            ylabel="Asymptotic population growth rate (lambda)",
            title="Thermal-Oxygen Habitat Squeeze Demography",
            ylims=(0.82, 1.18))
hline!(p_lam, [1.0]; color=:black, linestyle=:dash, linewidth=1.8)
for (i, v) in enumerate(lam_vals)
    annotate!(p_lam, i, v + 0.014, text(string(round(v; digits=3)), 8, :center))
end

# Right panel: 40-year stochastic PVA median abundance trajectories
t_pva = pva.benign_rescue.times
p_pva = plot(; xlabel="Year", ylabel="Median abundance (total fish)",
             title="40-Yr Genetic-Rescue PVA vs F2 Breakdown",
             ylims=(-20, 960), legend=:topright, legendfontsize=8)
plot!(p_pva, t_pva, pva.severe_f2_breakdown.baseline.median_abundance;
      label="Baseline squeeze (P_ext=1.00)", color=:gray35, linestyle=:dash, linewidth=2.2)
plot!(p_pva, t_pva, pva.benign_rescue.rescued.median_abundance;
      label="Benign matched rescue (P_ext=0.02)", color=:forestgreen, linewidth=2.6)
plot!(p_pva, t_pva, pva.moderate_f2_rescue.rescued.median_abundance;
      label="Moderate F2 cost 0.20 (P_ext=0.04)", color=:navy, linewidth=2.2)
plot!(p_pva, t_pva, pva.severe_f2_breakdown.rescued.median_abundance;
      label="Severe F2 breakdown 0.65 (P_ext=1.00)", color=:firebrick, linestyle=:dot, linewidth=2.4)
hline!(p_pva, [40.0]; color=:firebrick, linestyle=:dashdot, linewidth=1.2,
       label="Quasi-extinction threshold (40)")

p2 = plot(p_lam, p_pva; layout=(1, 2), size=(960, 400), margin=5Plots.mm)
png_figure(p2)
```

```@raw html
<div id="fig-demography-pva">
```

![](13_aquaadapt_arctic_charr_files/figure-commonmark/fig-demography-pva-output-1.png)

Figure 2: Left: Asymptotic growth rate (lambda) of the 9-age-class
Scottish/Windermere Arctic charr Leslie matrix across thermal and
hypoxic regimes, showing that only integrated oxygen remediation plus
thermal adaptation restores lambda \> 1. Right: 40-year stochastic
PopulationViability median abundance trajectories (120 Beverton-Holt
replicates, K = 1200) comparing baseline habitat squeeze against benign
matched rescue, moderate F2 outbreeding cost (0.20), and severe F2
hybrid breakdown (0.65).

```@raw html
</div>
```

### Stage 4: Three-Level eDNA Loch Monitoring Design

Before selecting donor or recipient Scottish lochs — particularly to
verify whether a candidate cool-refuge loch is genuinely extirpated —
`EcologicalMonitoring.optimal_edna_design` optimises sites ($S$), water
samples per site ($J$), and qPCR replicates ($K$) within a `400.0`-unit
survey budget (prior occupancy $\psi = 0.72$, sample availability
$\theta = 0.65$, qPCR detection $p = 0.80$, false-positive rate `0.01`).

``` julia
mon = res.stages.monitoring
ed = mon.edna_design

md_table(["eDNA surveillance diagnostic", "Optimal value"],
         [["Optimal allocation (S lochs, J samples, K qPCRs)",
           "S = $(ed.S), J = $(ed.J), K = $(ed.K)"],
          ["Total survey cost (budget = 400.0)", ed.total_cost],
          ["Expected occupancy SE", ed.expected_se],
          ["Single-sample detection probability", ed.p_sample],
          ["Site-level detection probability", ed.p_site],
          ["Shannon mutual information (bits)", mon.edna_mutual_information_bits],
          ["Posterior P(occupied | 0 detections)", mon.p_occupied_given_zero_detections]];
         digits=3)
```

| eDNA surveillance diagnostic                     |        Optimal value |
|:-------------------------------------------------|---------------------:|
| Optimal allocation (S lochs, J samples, K qPCRs) | S = 10, J = 3, K = 2 |
| Total survey cost (budget = 400.0)               |                390.0 |
| Expected occupancy SE                            |                0.161 |
| Single-sample detection probability              |                0.624 |
| Site-level detection probability                 |                0.947 |
| Shannon mutual information (bits)                |                0.612 |
| Posterior P(occupied                             |        0 detections) |

Allocating `S = 10` lochs × `J = 3` water samples × `K = 2` qPCR
replicates (cost `390.0`) achieves `94.7%` site-level detection (`0.612`
bits of Shannon mutual information), pulling posterior occupancy
probability down from `0.720` to `0.121` upon zero detections —
confirming that adding water samples outperforms multiplying PCR
replicates on the same bottle.

### Stage 5: Multi-Action Decision Analysis & Optional Extension Hooks

`Stage 5` evaluates five conservation strategies across eight joint
uncertainty states crossing wild thermal heritability (`high_h2 = 0.41`
vs `low_h2 = 0.06`), inter-loch genetic compatibility
(`benign_f2 = -0.05` vs `severe_f2 = 0.55`), and the binding habitat
stressor (`warming_limited` vs `hypoxia_limited`). Payoffs combine
40-year persistence, Ryman–Laikre heterozygosity retention, and capital
cost into a 0–100 conservation resilience index.

``` julia
dec = res.stages.decision
dec_rows = [
    [dec.payoff.actions[i],
     dec.meu.scores[i],
     dec.minimax_regret.scores[i],
     dec.cvar25.scores[i],
     dec.gamma_maximin.scores[i],
     dec.info_gap.robustness[i],
     minimum(dec.payoff.Q[i, :]),
     maximum(dec.payoff.Q[i, :])]
    for i in eachindex(dec.payoff.actions)
]

md_table(["Management action", "MEU", "Max regret", "CVaR(25%)",
          "Gamma-Maximin", "Info-gap", "Min state", "Max state"],
         dec_rows; digits=2)
```

| Management action | MEU | Max regret | CVaR(25%) | Gamma-Maximin | Info-gap | Min state | Max state |
|:---|---:|---:|---:|---:|---:|---:|---:|
| `no_intervention` | 15 | 67.62 | 4.28 | 10.71 | 0 | 4.28 | 25.71 |
| `habitat_phosphorus_remediation` | 28.25 | 45.99 | 25.91 | 27.32 | 0 | 25.91 | 30.59 |
| `single_loch_surrogate_extant` | 13.16 | 75.83 | -5.78 | 5.37 | 0 | -6.96 | 69.13 |
| `split_loch_refuge_banking` | 63.9 | 6.4 | 54.22 | 61.27 | 1 | 54.22 | 71.89 |
| `integrated_remediation_and_split_surrogate` | 66.97 | 0 | 59.99 | 64.86 | 1 | 59.47 | 72.97 |

The decision table delivers an unambiguous structural result:
**`:integrated_remediation_and_split_surrogate` strictly dominates every
other action across all 8 states** (`59.47` to `72.97`) and all 4
vertices of the credal set (`64.86` to `69.60`), topping
MaxExpectedUtility (`66.97`), MinimaxRegret (`0.00`), CVaR(25%)
(`59.99`), Gamma-Maximin (`64.86`), and Info-Gap robustness (`1.00` at
utility floor `50.0`). By contrast, `:single_loch_surrogate_extant`
exhibits the lowest expected utility (`13.16`), the worst tail risk
(`CVaR = -5.78`), and an extreme `76.1`-point swing (`-6.96` in
`:low_h2_severe_hypox` up to `+69.13` in `:high_h2_benign_warm`) because
releasing surrogate fish directly into an unremediated extant loch
simultaneously exposes the native population to Ryman–Laikre $N_e$
collapse, F2 outbreeding breakdown, and profundal deoxygenation.

Two optional weak-dependency extensions further deepen this case study
when loaded in a local Julia environment:

- **`QTLSim.jl` (`couple_qtlsim_genetics(res)`)**: couples a live
  diploid multi-locus moving-optimum `QTLSim.World` simulation to
  RR-BLUP genomic prediction (`fit_genomic_model`, `predict_gebv`,
  `prediction_accuracy`), exact Hungarian bipartite minimum-kinship
  captive broodstock pairing (`minimum_kinship_pairing`), and
  individual-based `QTLSim` + `PopulationViability` genetic rescue.
- **`CategoricalEcology.jl` (`certify_case_study(res)`)**: exports exact
  rational, Lean-4-compatible `"bottleneck-ne-bound/1"` certificates
  verifying exact `BottleneckRetentionMonoid` compositionality over the
  split-loch $N_e$ trajectory and checks Loewner-order covariance drift
  monotonicity via `DirectionalAdaptiveFunctor`.

## Explicit Knowledge Gaps, Sensitivity & Value of Information

`aquaadapt_charr_spec()` formally registers all five unresolved
empirical and structural knowledge gaps governing UK Arctic charr
thermal adaptation.

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_wild_charr_h2` | `wild_charr_loch_h2_ctmax` | `:parametric` | `:epistemic` | `:high` | — | Narrow-sense heritability (h^2), GxE re-ranking under warm acclimation, and cardiac arrhythmic ceilings have never been measured within wild Scottish glacial-relict S. alpinus loch populations. | If warm-acclimated h^2 approaches zero or cardiac T_arr lacks additive genetic variance, phenotypic donor selection captures environmental noise rather than heritable tolerance and fails to avert extirpation. | Continuous sensitivity sweep over h^2 in \[0, 0.48\] coupled to EffectivePopulationSize moving-optimum critical speeds and DecisionAnalysis EVPI/EVSI of common-garden thermal-assay screening. | Multi-loch half-sib common-garden rearing of Scottish S. alpinus families across cool (6-10 degC) and warm (16-18 degC) acclimation treatments with cardiac f_Hmax / T_arr, CT_max, and genomic relationship matrix estimation. |
| `gap_inter_loch_outbreeding` | `inter_loch_f2_outbreeding_cost` | `:parametric` | `:epistemic` | `:high` | — | Net fitness impact (F2 outbreeding depression versus heterosis) of translocating or crossing postglacially isolated Scottish loch lineages or sympatric ecomorphs is unmeasured. | Outbreeding breakdown can depress survival and disrupt local spawning phenology or trophic morph niches faster than warming alone, reversing the ranking between within-loch banking and inter-loch assisted gene flow. | Competing genetic-compatibility hypotheses spanning \[-0.15, 0.70\] fitness penalty inside stage-structured PopulationViability genetic-rescue PVA and DecisionAnalysis EVPI/EVSI. | Contained F1 and F2 reciprocal-cross common-garden survival, growth, and developmental-asymmetry trials between candidate Scottish donor and recipient loch pairs paired with whole-genome F_ST and adaptive-locus divergence profiling. |
| `gap_surrogate_fry_wild_survival` | `surrogate_fry_wild_survival_ratio` | `:parametric` | `:epistemic` | `:high` | — | Post-release survival, maternal yolk-provisioning compatibility, developmental timing, and spawning-ground homing of S. alpinus fry generated via S. fontinalis surrogate mothers are unknown in oligotrophic lochs. | Low wild fry survival forces massive stocking scales to achieve establishment, triggering severe Ryman-Laikre genetic swamping or programme failure despite high hatchery output. | Multiplicative viability discount in \[0.05, 0.85\] applied to stocked juvenile recruitment in the stage-structured Leslie/PVA model and sensitivity analysis. | Paired PIT-tagged and parentage-assigned release trials comparing surrogate-derived versus conspecific-broodstock S. alpinus fry in enclosed mesocosms and small paired test lochs over two winters. |
| `gap_ryman_laikre_vs_thermal_rescue` | `charr_ryman_laikre_stocking_prop` | `:parametric` | `:epistemic` | `:high` | — | Optimal and realised hatchery reproductive contribution x balancing thermal evolutionary rescue against Ryman-Laikre N_e reduction and loss of standing adaptive diversity in extant lochs has not been empirically parameterised for charr. | Over-stocking an extant loch collapses combined N_e and swamps native alleles; under-stocking fails to shift population mean thermal tolerance fast enough to track lake warming. | Exact Ryman-Laikre N_e(x, N_c, N_w) sweep coupled with EffectivePopulationSize bottleneck retention and multi-strategy comparison (extant stocking versus split-loch refuge banking). | Pedigree-tracked pilot supplementation monitoring effective number of breeders (N_b), genetic introgression fraction x, and cohort thermal survival over 1-2 generations using SNP parentage panels. |
| `gap_hypoxia_vs_temperature_binding` | `structural` | `:structural` | `:epistemic` | `:medium` | — | Across Scotland’s 258 charr lochs, it is unknown which populations are primarily constrained by catchment-driven hypolimnetic hypoxia versus direct epilimnetic warming, and whether selecting for CT_max co-improves hypoxia tolerance in S. alpinus. | Deploying thermally adapted broodstock into a loch whose profundal refuge is collapsing from nutrient-driven deoxygenation fails unless paired with catchment phosphorus mitigation. | Competing structural stressor regimes (warming-limited versus hypoxia-limited habitat squeeze) evaluated inside MatrixProjectionModels, PopulationViability, and DecisionAnalysis EVPPI/EVSI. | Synoptic late-summer vertical temperature, dissolved oxygen, eDNA, and hydroacoustic profiling across priority Scottish charr lochs combined with bivariate genetic correlation assays of CT_max and critical oxygen tension (P_crit). |

Inspecting the live VOI diagnostics reveals a striking **conjunctive
information threshold** connecting all five gaps:

1.  **Full 5-action problem (`EVPI = 0.000`).** When managers have the
    capital to deploy `:integrated_remediation_and_split_surrogate`, all
    three single-gap EVPPIs and noisy-assay EVSIs equal `0.000` (giving
    negative net benefits equal to assay cost: `-1.5`, `-2.0`, and
    `-0.8`). Because split-loch refuge banking decoupled from catchment
    phosphorus remediation hedges against low wild $h^2$, severe F2
    breakdown, *and* hypoxia dominance simultaneously, no research trial
    can reverse the optimal choice.
2.  **Budget-constrained 3-action problem (`EVPI = 4.335`) — strict
    superadditivity of information.** When split-loch capital is
    unavailable and managers must choose among `:no_intervention`,
    `:habitat_phosphorus_remediation` (MEU `28.25`), and
    `:single_loch_surrogate_extant` (MEU `13.16`),
    `:single_loch_surrogate_extant` beats habitat remediation **only**
    in the single conjunctive state `:high_h2_benign_warm` (`69.13` vs
    `30.59`). As verified live below, resolving *any one* gap alone
    (`:gap_wild_charr_h2`, `:gap_inter_loch_outbreeding`, or
    `:gap_hypoxia_vs_temperature_binding`) yields **zero EVPPI and zero
    EVSI** because the remaining two unresolved hazards keep habitat
    remediation optimal! Positive EVSI emerges only when assays are
    combined in pairs (`h^2 + DO`: `0.578`; `h^2 + F2`: `1.182`;
    `F2 + DO`: `1.521`) or as a full 3-assay bundle (`EVSI = 2.345`
    against combined cost `4.3`, still leaving `ENBS = -1.955`).
3.  **Remaining operational gaps (`:gap_surrogate_fry_wild_survival` and
    `:gap_ryman_laikre_vs_thermal_rescue`).** Both govern the
    operational feasibility of establishing cool-refuge populations
    without over-harvesting wild broodstock: low surrogate-fry survival
    (`[0.05, 0.85]`) inflates required stocking pulses, which pushes
    extant-loch stocking share $x$ above $x^* = 0.182$ and accelerates
    Ryman–Laikre diversity erosion — making enclosed mesocosm survival
    trials and SNP parentage monitoring essential prerequisites for
    AquaAdapt field deployment.

``` julia
# Left panel: Credal & state-wise decision robustness across 5 actions
act_short = ["No\ninterv.", "P-remed.\nonly", "Single-loch\nsurrogate",
             "Split-loch\nrefuge", "Integrated\nremed.+split"]
x_a = collect(1:5)
q_min = [minimum(dec.payoff.Q[i, :]) for i in 1:5]
q_max = [maximum(dec.payoff.Q[i, :]) for i in 1:5]

p_dec = plot(; xticks=(x_a, act_short), xtickfontsize=8,
             ylabel="Conservation resilience utility (0-100)",
             title="Credal & State-Wise Decision Robustness",
             ylims=(-14, 112), legend=:top, legend_columns=2, legendfontsize=7)
for i in 1:5
    plot!(p_dec, [i, i], [q_min[i], q_max[i]]; color=:gray70, linewidth=5, alpha=0.65,
          label=(i == 1 ? "8-state min-max span" : ""))
end
scatter!(p_dec, x_a .- 0.12, dec.meu.scores; color=:navy, marker=:circle,
         markersize=6, label="MEU (baseline prior)")
scatter!(p_dec, x_a, dec.gamma_maximin.scores; color=:teal, marker=:diamond,
         markersize=6, label="Gamma-Maximin (credal)")
scatter!(p_dec, x_a .+ 0.12, dec.cvar25.scores; color=:firebrick, marker=:utriangle,
         markersize=6, label="CVaR(25%) tail score")
hline!(p_dec, [50.0]; color=:forestgreen, linestyle=:dash, linewidth=1.4,
       label="Info-gap floor (50)")

# Right panel: Conjunctive superadditivity of VOI under budget constraint
DA = EcologicalCaseStudies.DecisionAnalysis
sub_pay = DA.PayoffTable(dec.payoff.actions[1:3], dec.payoff.states, dec.payoff.Q[1:3, :])
dp_sub = DA.DecisionProblem(sub_pay, dec.belief; baseline=:no_intervention)
L1 = dec.exp_thermal_assay.likelihood
L2 = dec.exp_f2_trial.likelihood
L3 = dec.exp_do_survey.likelihood

function _pair_evsi(La, Lb)
    Lp = Matrix{Float64}(undef, 4, 8)
    ii = 1
    for a in 1:2, b in 1:2
        for s in 1:8
            Lp[ii, s] = La[a, s] * Lb[b, s]
        end
        ii += 1
    end
    return max(0.0, Float64(DA.evsi(dp_sub, DA.Experiment(Lp; signals=[:p1, :p2, :p3, :p4],
                                                          states=dec.payoff.states, cost=0.0))))
end

L_joint = Matrix{Float64}(undef, 8, 8)
let idx = 1
    for i in 1:2, j in 1:2, k in 1:2
        for s in 1:8
            L_joint[idx, s] = L1[i, s] * L2[j, s] * L3[k, s]
        end
        idx += 1
    end
end
evpi_sub = max(0.0, Float64(DA.evpi(dp_sub)))
evsi_joint = max(0.0, Float64(DA.evsi(dp_sub, DA.Experiment(L_joint;
                                                            signals=[Symbol("s", i) for i in 1:8],
                                                            states=dec.payoff.states, cost=4.3))))
voi_names = ["Full 5-act\nEVPI", "3-act\n1-assay\n(any)", "3-act\nh2+DO",
             "3-act\nh2+F2", "3-act\nF2+DO", "3-act\nall 3", "3-act\nEVPI"]
voi_y = [res.voi_summary[:evpi_total], 0.0, _pair_evsi(L1, L3), _pair_evsi(L1, L2),
         _pair_evsi(L2, L3), evsi_joint, evpi_sub]
voi_c = [:gray55, :gray70, :steelblue, :steelblue, :steelblue, :navy, :forestgreen]

p_voi = bar(1:7, voi_y; xticks=(1:7, voi_names), xtickfontsize=8,
            color=voi_c, alpha=0.88, bar_width=0.62, legend=false,
            ylabel="Value of information (utility points)",
            title="Conjunctive VOI Across Interacting Gaps",
            ylims=(-0.15, 5.15))
for (i, v) in enumerate(voi_y)
    annotate!(p_voi, i, v + 0.18, text(string(round(v; digits=2)), 8, :center))
end

p3 = plot(p_dec, p_voi; layout=(1, 2), size=(960, 400), margin=5Plots.mm)
png_figure(p3)
```

```@raw html
<div id="fig-decision-voi">
```

![](13_aquaadapt_arctic_charr_files/figure-commonmark/fig-decision-voi-output-1.png)

Figure 3: Left: Multi-criteria decision robustness across the five
Arctic charr management actions, showing MEU, tail CVaR(25%),
Gamma-Maximin across the 4-vertex credal set, and the full min-to-max
state utility span across all 8 joint uncertainty states. Right:
Conjunctive Value of Information comparing full-problem EVPI (0.00,
dominated by integrated split-loch hedging) against the
budget-constrained 3-action sub-problem where single-gap assays have
zero EVSI while pairwise and joint 3-assay bundles unlock superadditive
EVSI.

```@raw html
</div>
```

### Stage 6: IDEA Expert Workshop, PERT/Metalog Fitting, & 2D Monte Carlo (`mc2d`) Epistemic EVPPI

To separate **irreducible inter-annual lake variability ($V$)**
(heatwave warming anomalies and correlated hypolimnetic oxygen squeeze)
from **reducible scientific epistemic uncertainty ($U$)** across
AquaAdapt’s three biological knowledge gaps (`:wild_h2_ctmax`,
`:f2_outbreeding_penalty`, and `:surrogate_fry_survival`), Stage 6
chains `ExpertElicitation.jl`’s structured two-round **IDEA** workshop
(`ElicitationWorkshop`, `facilitator_feedback_report`,
`score_idea_panel` across 4 UK charr empirical calibration seeds),
quantile-anchored `PERT` and Keelin `Metalog` fitting
(`fit_pert_quantiles`, `fit_metalog`), Iman–Conover correlated
two-dimensional Monte Carlo (`mc_stoc`, `cor_nodes`, `mc_apply`,
`MCModel`, `mc_prob`, `tornado_variability`, `tornado_uncertainty`), and
direct `mc_to_sample_belief` epistemic VOI in `DecisionAnalysis.jl`:

``` julia
em = res.stages.elicitation_mc2d

mc2d_rows = [
    ["Cooke-weighted R2 wild CTmax h^2 (median)", em.h2_cooke_median,
     "Bounded PERT & feasible Metalog ($(em.metalog_h2_feasible))"],
    ["Cooke-weighted R2 F2 outbreeding penalty (median)", em.outb_cooke_median,
     "Bounded PERT & feasible Metalog ($(em.metalog_outb_feasible))"],
    ["Cooke-weighted R2 surrogate fry wild survival (median)", em.fry_cooke_median,
     "Bounded PERT on [0.05, 0.90]"],
    ["P(persist < 0.50 | single-loch stocking) [95% U CI]",
     em.prob_low_single.median,
     "[$(round(em.prob_low_single.lower; digits=3)), $(round(em.prob_low_single.upper; digits=3))] across inter-annual V"],
    ["P(persist < 0.50 | integrated + split refuge) [95% U CI]",
     em.prob_low_integrated.median,
     "[$(round(em.prob_low_integrated.lower; digits=3)), $(round(em.prob_low_integrated.upper; digits=3))] across inter-annual V"],
    ["Continuous epistemic EVPI (3-action sub-problem)", em.evpi_sub,
     "SE = $(round(em.evpi_sub_se; digits=3)) via SampleAverage()"],
    ["Epistemic EVPPI: wild CTmax h^2 (SplineRegression)", em.evppi_h2,
     "Dominant reducible research priority ($(round(100 * em.evppi_h2 / max(em.evpi_sub, 1e-9); digits=1))% of EVPI)"],
]

md_table(["IDEA / 2D-MC (mc2d) Diagnostic", "Estimate", "Interpretation"],
         mc2d_rows; digits=3)
```

| IDEA / 2D-MC (mc2d) Diagnostic | Estimate | Interpretation |
|:---|---:|---:|
| Cooke-weighted R2 wild CTmax h^2 (median) | 0.216 | Bounded PERT & feasible Metalog (true) |
| Cooke-weighted R2 F2 outbreeding penalty (median) | 0.265 | Bounded PERT & feasible Metalog (true) |
| Cooke-weighted R2 surrogate fry wild survival (median) | 0.438 | Bounded PERT on \[0.05, 0.90\] |
| P(persist \< 0.50 | single-loch stocking) \[95% U CI\] | 0.858 |
| P(persist \< 0.50 | integrated + split refuge) \[95% U CI\] | 0.0 |
| Continuous epistemic EVPI (3-action sub-problem) | 0.646 | SE = 0.187 via SampleAverage() |
| Epistemic EVPPI: wild CTmax h^2 (SplineRegression) | 0.381 | Dominant reducible research priority (59.0% of EVPI) |

``` julia
tv = em.tornado_variability
tu = em.tornado_uncertainty
n_v = length(tv.inputs)
n_u = length(tu.inputs)
y_u = collect(1:n_u)
y_v = collect((n_u + 1.6):1.0:(n_u + 0.6 + n_v))
y_all = vcat(y_u, y_v)
lbl_all = vcat([String(tu.inputs[i]) for i in reverse(1:n_u)],
               [String(tv.inputs[i]) for i in reverse(1:n_v)])

p_tor = plot(; xlabel="Spearman rank correlation with single-loch utility",
             yticks=(y_all, lbl_all), xlims=(-1.05, 1.05),
             ylims=(0.3, maximum(y_v) + 0.9),
             legend=:topright, legendfontsize=8,
             title="Decoupled 2D-MC Tornado (V vs. U)")
vline!(p_tor, [0.0]; color=:black, linewidth=1.0, label="")
hline!(p_tor, [n_u + 0.8]; color=:gray65, linestyle=:dash, linewidth=1.0, label="")
bar!(p_tor, y_v, [tv.median[i] for i in reverse(1:n_v)];
     orientation=:h, bar_width=0.55, color=:teal, alpha=0.88, label="Aleatory V")
for (k, idx) in enumerate(reverse(1:n_v))
    plot!(p_tor, [tv.lower[idx], tv.upper[idx]], [y_v[k], y_v[k]];
          color=:black, linewidth=1.6, label="")
end
bar!(p_tor, y_u, [tu.correlations[i, 1] for i in reverse(1:n_u)];
     orientation=:h, bar_width=0.55, color=:crimson, alpha=0.85, label="Epistemic U")

u_names = ["Wild CTmax\nh^2", "F2 outbreed.\npenalty", "Surrogate\nfry surv.", "Full 3-act\nEVPI"]
u_vals = [em.evppi_h2, em.evppi_outb, em.evppi_fry, em.evpi_sub]
p_evppi = bar(1:4, u_vals; xticks=(1:4, u_names), xtickfontsize=8,
              color=[:navy, :steelblue, :steelblue, :forestgreen],
              alpha=0.88, bar_width=0.58, legend=false,
              ylabel="Continuous epistemic VOI (utility pts)",
              title="mc2d Epistemic EVPPI vs. EVPI Ceiling",
              ylims=(0.0, max(0.85, 1.25 * em.evpi_sub)))
for (i, v) in enumerate(u_vals)
    annotate!(p_evppi, i, v + 0.03, text(string(round(v; digits=3)), 8, :center))
end

p4 = plot(p_tor, p_evppi; layout=(1, 2), size=(960, 390), margin=5Plots.mm)
png_figure(p4)
```

```@raw html
<div id="fig-idea-mc2d-tornado">
```

![](13_aquaadapt_arctic_charr_files/figure-commonmark/fig-idea-mc2d-tornado-output-1.png)

Figure 4: Left: Decoupled second-order Monte Carlo sensitivity
(ExpertElicitation.tornado_variability vs. tornado_uncertainty) on
single-loch surrogate utility, separating irreducible inter-annual
climate/hypoxia variability (V, teal, with 95% epistemic whiskers) from
reducible biological uncertainty (U, crimson). Right: Continuous
epistemic EVPPI (SplineRegression on mc_to_sample_belief) versus the
SampleAverage EVPI ceiling across AquaAdapt’s three empirical knowledge
gaps.

```@raw html
</div>
```

### Wave 7 Diagnostics: Conjunctive VOI, Guardrailed EVPI, Priority Inversions & Breeding Audit

`run_aquaadapt_charr` and the promoted pure-MIT
`AssistedAdaptationDesign.jl` core audit (`case_breeding_design_audit`)
tie AquaAdapt’s demography, quantitative genetics, and VOI into four
Wave 7 diagnostics:

- **Formal conjunctive VOI screening (`conjunctive_voi_screen`):** On
  the budget-constrained 3-action sub-problem (`EVPI = 4.335`),
  `hidden_conjunctive_value = true` certifies mathematically that
  **every single assay has `EVSI = 0.000`**, whereas pairwise
  (`0.578`–`1.521`) and three-assay (`2.345`) bundles unlock pure
  superadditive synergy (`max_synergy = +2.345`).
- **Guardrailed EVPI (`guardrailed_evpi`):** Under the two-axis latent
  resilience guardrails in `res.stages.resilience_audit` (Ryman–Laikre
  genetic retention and evolutionary-rescue margin), chance-constrained
  `guardrailed_evpi = 0.374` bounds residual research value once coerced
  single-loch stocking is ruled out.
- **Sensitivity–VOI priority inversions (`mc_sensitivity_vs_voi`):**
  Across inter-annual climate/hypoxia variability ($V$) and biological
  uncertainty ($U$), `mc_sensitivity_vs_voi` flags **`2` strict
  aleatory-vs-epistemic inversions**: `:summer_warm` (`-0.932`, rank
  `#1`) and `:hypoxia` (`-0.816`, rank `#2`) dominate outcome variance
  with zero EVPPI, whereas reducible wild thermal heritability
  `:h2_wild` ranks `#3` in sensitivity yet **`#1` in VOI**
  (`EVPPI = 0.381`, `59.0%` of `EVPI = 0.646`).
- **Quantitative-genetic breeding & refuge audit
  (`case_breeding_design_audit`):** Propagating AquaAdapt’s
  `SelectionProgramme` over 10 generations with Bulmer variance erosion
  (`14.5%` loss) and hatchery-to-wild $G \times E$ attenuation (`50.8%`
  retention) lowers cumulative captive gain (`4.381`) to `2.224`
  realised wild units, while Ryman–Laikre `optimal_broodstock_split`
  caps stocking at `0.406` to hold `ne_ratio = 0.500` (`N_e = 90.0`).

``` julia
cj13 = res.stages.decision.conjunctive_voi
ge13 = res.stages.decision.guardrailed_evpi
sv13 = res.stages.elicitation_mc2d.sensitivity_vs_voi
ba13 = case_breeding_design_audit(res)

w7_rows13 = [
    ["3-action conjunctive VOI (single max vs. 3-assay bundle)",
     "$(round(maximum(cj13.single_evsi); digits = 3)) -> $(round(cj13.triples[1].evsi; digits = 3))",
     "hidden_conjunctive_value = $(cj13.hidden_conjunctive_value); max synergy = +$(round(cj13.max_synergy; digits = 3)) vs EVPI = $(round(cj13.evpi; digits = 3))"],
    ["Guardrailed EVPI (resilience-audited problem)", ge13,
     "Residual VOI ceiling after enforcing Ryman-Laikre & evo-rescue SMS floors"],
    ["mc2d sensitivity-vs-VOI inversions", length(sv13.priority_inversions),
     "Aleatory summer_warm & hypoxia rank #1-#2 (EVPPI = 0); epistemic h2_wild ranks #1 VOI (EVPPI = 0.381)"],
    ["10-gen SelectionProgramme (captive -> wild gain)",
     "$(round(ba13.cumulative_captive_gain; digits = 3)) -> $(round(ba13.cumulative_wild_gain; digits = 3))",
     "G x E retention = $(round(100 * ba13.gxe_retention_ratio; digits = 1))%; Bulmer erosion = $(round(100 * ba13.bulmer_erosion_fraction; digits = 1))%; opt stocking = $(round(ba13.optimal_stocking_fraction; digits = 3))"],
]
md_table(["Wave 7 diagnostic (AquaAdapt)", "Estimate", "Operational takeaway"], w7_rows13; digits = 3)
```

| Wave 7 diagnostic (AquaAdapt) | Estimate | Operational takeaway |
|:---|---:|---:|
| 3-action conjunctive VOI (single max vs. 3-assay bundle) | 0.0 -\> 2.345 | hidden*conjunctive*value = true; max synergy = +2.345 vs EVPI = 4.335 |
| Guardrailed EVPI (resilience-audited problem) | 0.374 | Residual VOI ceiling after enforcing Ryman-Laikre & evo-rescue SMS floors |
| mc2d sensitivity-vs-VOI inversions | 2 | Aleatory summer*warm & hypoxia rank \#1-#2 (EVPPI = 0); epistemic h2*wild ranks \#1 VOI (EVPPI = 0.381) |
| 10-gen SelectionProgramme (captive -\> wild gain) | 4.381 -\> 2.224 | G x E retention = 50.8%; Bulmer erosion = 14.5%; opt stocking = 0.406 |

In summary, AquaAdapt’s mechanistic synthesis demonstrates that
**protecting Scotland’s glacial-relict Arctic charr requires decoupling
ecological and genetic risks**: remediating catchment phosphorus and
hypolimnetic oxygen in extant lochs while routing cryopreserved,
surrogate-accelerated thermal lineages into eDNA-verified cool or
extirpated refuge lochs avoids both the Ryman–Laikre $N_e$ trap and F2
hybrid breakdown, delivering a self-sustaining, non-coerced strategy
(`P = 1.0` on both latent resilience guardrails and `0.0%` probability
of low persistence across second-order climate variability) that
strictly dominates across every plausible biological hypothesis and
prior belief.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-AitkenWhitlock2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Aitken, Sally N., and Michael C. Whitlock. 2013. “Assisted Gene Flow to Facilitate Local Adaptation to Climate Change.” *Annual Review of Ecology, Evolution, and Systematics* 44: 367–88. <https://doi.org/10.1146/annurev-ecolsys-110512-135747>.

```@raw html
</div>
```

```@raw html
<div id="ref-Anttila2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Anttila, Katja, Rashpal S. Dhillon, Elizabeth G. Boulding, et al. 2013. “Variation in Temperature Tolerance Among Families of Atlantic Salmon (Salmo salar) Is Associated with Hypoxia Tolerance, Ventricle Size and Myoglobin Level.” *Journal of Experimental Biology* 216 (7): 1183–90. <https://doi.org/10.1242/jeb.080556>.

```@raw html
</div>
```

```@raw html
<div id="ref-Baroudy1994b" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baroudy, E., and J. M. Elliott. 1994a. “Racial Differences in Eggs and Juveniles of Windermere Charr, Salvelinus alpinus.” *Journal of Fish Biology* 45 (3): 407–15. <https://doi.org/10.1111/j.1095-8649.1994.tb01323.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Baroudy1994a" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baroudy, E., and J. M. Elliott. 1994b. “The Critical Thermal Limits for Juvenile Arctic Charr Salvelinus alpinus.” *Journal of Fish Biology* 45 (6): 1041–53. <https://doi.org/10.1111/j.1095-8649.1994.tb01071.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bell2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bell, Donovan A., Kellie J. Carim, Ryan P. Kovach, et al. 2025. “Genomic Insights into Inbreeding and Adaptive Divergence of Trout Populations to Inform Genetic Rescue.” *Evolutionary Applications* 18 (3): e70090. <https://doi.org/10.1111/eva.70090>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bryce2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bryce, Carolyn, Alicia Fraser, Rune Knudsen, Ron Greer, and Colin Adams. 2016. “Divergent Functional Traits in Three Sympatric Arctic Charr Salvelinus alpinus Morphs Are Not Coupled with the Age of the Lineage Divergence.” *Hydrobiologia* 783 (1): 177–89. <https://doi.org/10.1007/s10750-016-2964-7>.

```@raw html
</div>
```

```@raw html
<div id="ref-Chen2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Chen, Zhongqi, Michael Snow, Craig S. Lawrence, et al. 2015. “Selection for Upper Thermal Tolerance in Rainbow Trout (Oncorhynchus mykiss Walbaum).” *Journal of Experimental Biology* 218 (5): 803–12. <https://doi.org/10.1242/jeb.113993>.

```@raw html
</div>
```

```@raw html
<div id="ref-Christie2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Christie, M. R., M. L. Marine, R. A. French, R. S. Waples, and M. S. Blouin. 2012. “Effective Size of a Wild Salmonid Population Is Greatly Reduced by Hatchery Supplementation.” *Heredity* 109 (4): 254–60. <https://doi.org/10.1038/hdy.2012.39>.

```@raw html
</div>
```

```@raw html
<div id="ref-Debes2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Debes, Paul V., Monica F. Solberg, Ivar H. Matre, Lise Dyrhovden, and Kevin A. Glover. 2021. “Genetic Variation for Upper Thermal Tolerance Diminishes Within and Between Populations with Increasing Acclimation Temperature in Atlantic Salmon.” *Heredity* 127 (5): 455–66. <https://doi.org/10.1038/s41437-021-00469-y>.

```@raw html
</div>
```

```@raw html
<div id="ref-Elliott2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Elliott, J. M., and J. A. Elliott. 2010. “Temperature Requirements of Atlantic Salmon Salmo salar, Brown Trout Salmo trutta and Arctic Charr Salvelinus alpinus: Predicting the Effects of Climate Change.” *Journal of Fish Biology* 77 (8): 1793–817. <https://doi.org/10.1111/j.1095-8649.2010.02762.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Frankham2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Frankham, Richard, Jonathan D. Ballou, Mark D. B. Eldridge, et al. 2011. “Predicting the Probability of Outbreeding Depression.” *Conservation Biology* 25 (3): 465–75. <https://doi.org/10.1111/j.1523-1739.2011.01662.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Frost1965" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Frost, Winifred E. 1965. “Breeding Habits of Windermere Charr, Salvelinus willughbii (Günther), and Their Bearing on Speciation of These Fish.” *Proceedings of the Royal Society of London. Series B, Biological Sciences* 163 (991): 232–84. <https://doi.org/10.1098/rspb.1965.0070>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gharrett1999" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gharrett, A. J., W. W. Smoker, R. R. Reisenbichler, and S. G. Taylor. 1999. “Outbreeding Depression in Hybrids Between Odd- and Even-Broodyear Pink Salmon.” *Aquaculture* 173 (1–4): 117–29. <https://doi.org/10.1016/S0044-8486(98)00480-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-Houston2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Houston, Ross D., Tim P. Bean, Daniel J. Macqueen, et al. 2020. “Harnessing Genomics to Fast-Track Genetic Improvement in Aquaculture.” *Nature Reviews Genetics* 21 (7): 389–409. <https://doi.org/10.1038/s41576-020-0227-y>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hutchings1993" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hutchings, Jeffrey A. 1993. “Adaptive Life Histories Effected by Age-Specific Survival and Growth Rate.” *Ecology* 74 (3): 673–84. <https://doi.org/10.2307/1940795>.

```@raw html
</div>
```

```@raw html
<div id="ref-Jones2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Jones, Ian D., Ian J. Winfield, and Fiona Carse. 2008. “Assessment of Long-Term Changes in Habitat Availability for Arctic Charr (Salvelinus alpinus) in a Temperate Lake Using Oxygen Profiles and Hydroacoustic Surveys.” *Freshwater Biology* 53 (2): 393–402. <https://doi.org/10.1111/j.1365-2427.2007.01902.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Klemetsen2003" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Klemetsen, A., P.-A. Amundsen, J. B. Dempson, et al. 2003. “Atlantic Salmon Salmo salar L., Brown Trout Salmo trutta L. And Arctic Charr Salvelinus alpinus (L.): A Review of Aspects of Their Life Histories.” *Ecology of Freshwater Fish* 12 (1): 1–59. <https://doi.org/10.1034/j.1600-0633.2003.00010.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Klemetsen2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Klemetsen, Anders. 2010. “The Charr Problem Revisited: Exceptional Phenotypic Plasticity Promotes Ecological Speciation in Postglacial Lakes.” *Freshwater Reviews* 3 (1): 49–74. <https://doi.org/10.1608/FRJ-3.1.3>.

```@raw html
</div>
```

```@raw html
<div id="ref-Lee2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Lee, Seungki, Yoshiko Iwasaki, Shinya Shikina, and Goro Yoshizaki. 2013. “Generation of Functional Eggs and Sperm from Cryopreserved Whole Testes.” *Proceedings of the National Academy of Sciences* 110 (5): 1640–45. <https://doi.org/10.1073/pnas.1218468110>.

```@raw html
</div>
```

```@raw html
<div id="ref-Maitland2007" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Maitland, Peter S., Ian J. Winfield, Ian D. McCarthy, and F. Igoe. 2007. “The Status of Arctic Charr Salvelinus alpinus in Britain and Ireland.” *Ecology of Freshwater Fish* 16 (1): 6–19. <https://doi.org/10.1111/j.1600-0633.2006.00167.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Meuwissen2001" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Meuwissen, T. H. E., B. J. Hayes, and M. E. Goddard. 2001. “Prediction of Total Genetic Value Using Genome-Wide Dense Marker Maps.” *Genetics* 157 (4): 1819–29. <https://doi.org/10.1093/genetics/157.4.1819>.

```@raw html
</div>
```

```@raw html
<div id="ref-Munoz2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Muñoz, Nicolas J., Anthony P. Farrell, John W. Heath, and Bryan D. Neff. 2015. “Adaptive Potential of a Pacific Salmon Challenged by Climate Change.” *Nature Climate Change* 5 (2): 163–66. <https://doi.org/10.1038/nclimate2473>.

```@raw html
</div>
```

```@raw html
<div id="ref-OReilly2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

O’Reilly, Catherine M., Sapna Sharma, Derek K. Gray, et al. 2015. “Rapid and Highly Variable Warming of Lake Surface Waters Around the Globe.” *Geophysical Research Letters* 42 (24): 10773–81. <https://doi.org/10.1002/2015GL066235>.

```@raw html
</div>
```

```@raw html
<div id="ref-Okutsu2007" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Okutsu, Tomoyuki, Shinya Shikina, Megumi Kanno, Yutaka Takeuchi, and Goro Yoshizaki. 2007. “Production of Trout Offspring from Triploid Salmon Parents.” *Science* 317 (5844): 1517. <https://doi.org/10.1126/science.1145626>.

```@raw html
</div>
```

```@raw html
<div id="ref-Perry2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Perry, G. M. L., C. M. Martyniuk, M. M. Ferguson, and R. G. Danzmann. 2005. “Genetic Parameters for Upper Thermal Tolerance and Growth-Related Traits in Rainbow Trout (Oncorhynchus mykiss).” *Aquaculture* 250 (1–2): 120–28. <https://doi.org/10.1016/j.aquaculture.2005.04.042>.

```@raw html
</div>
```

```@raw html
<div id="ref-RymanLaikre1991" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ryman, Nils, and Linda Laikre. 1991. “Effects of Supportive Breeding on the Genetically Effective Population Size.” *Conservation Biology* 5 (3): 325–29. <https://doi.org/10.1111/j.1523-1739.1991.tb00144.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Sgro2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Sgrò, Carla M., Andrew J. Lowe, and Ary A. Hoffmann. 2011. “Building Evolutionary Resilience for Conserving Biodiversity Under Climate Change.” *Evolutionary Applications* 4 (2): 326–37. <https://doi.org/10.1111/j.1752-4571.2010.00157.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Somorjai2003" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Somorjai, I. M. L., R. G. Danzmann, and M. M. Ferguson. 2003. “Distribution of Temperature Tolerance Quantitative Trait Loci in Arctic Charr (Salvelinus alpinus) and Inferred Homologies in Rainbow Trout (Oncorhynchus mykiss).” *Genetics* 165 (3): 1443–56. <https://doi.org/10.1093/genetics/165.3.1443>.

```@raw html
</div>
```

```@raw html
<div id="ref-Takeuchi2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Takeuchi, Yutaka, Goro Yoshizaki, and Toshio Takeuchi. 2004. “Biotechnology: Surrogate Broodstock Produces Salmonids.” *Nature* 430 (7000): 629–30. <https://doi.org/10.1038/430629a>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ulvan2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ulvan, Eva M., Anders G. Finstad, Ola Ugedal, and Ole Kristian Berg. 2011. “Direct and Indirect Climatic Drivers of Biotic Interactions: Ice-Cover and Carbon Runoff Shaping Arctic Char Salvelinus alpinus and Brown Trout Salmo trutta Competitive Asymmetries.” *Oecologia* 168 (1): 277–87. <https://doi.org/10.1007/s00442-011-2074-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Whiteley2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Whiteley, Andrew R., Sarah W. Fitzpatrick, W. Chris Funk, and David A. Tallmon. 2015. “Genetic Rescue to the Rescue.” *Trends in Ecology & Evolution* 30 (1): 42–49. <https://doi.org/10.1016/j.tree.2014.10.009>.

```@raw html
</div>
```

```@raw html
<div id="ref-Winfield2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Winfield, Ian J., Janice M. Fletcher, and J. Ben James. 2008. “The Arctic Charr (Salvelinus alpinus) Populations of Windermere, U.K.: Population Trends Associated with Eutrophication, Climate Change and Increased Abundance of Roach (Rutilus rutilus).” *Environmental Biology of Fishes* 83 (1): 25–35. <https://doi.org/10.1007/s10641-007-9235-4>.

```@raw html
</div>
```

```@raw html
<div id="ref-Winfield2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Winfield, Ian J., Jon Hateley, Janice M. Fletcher, J. Ben James, Colin W. Bean, and Peter Clabburn. 2010. “Population Trends of Arctic Charr (Salvelinus alpinus) in the UK: Assessing the Evidence for a Widespread Decline in Response to Climate Change.” *Hydrobiologia* 650 (1): 55–65. <https://doi.org/10.1007/s10750-009-0078-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Yoshizaki2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Yoshizaki, Goro, and Ryosuke Yazawa. 2019. “Application of Surrogate Broodstock Technology in Aquaculture.” *Fisheries Science* 85 (3): 429–37. <https://doi.org/10.1007/s12562-019-01299-y>.

```@raw html
</div>
```

```@raw html
</div>
```
