# UK Eurasian Beaver Reintroduction: Catchment Hydrology, Salmonid Connectivity, Founder Genetics, and PES Governance
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Stages 1 and 2: Catchment Hydrology and Dendritic Salmonid
    Connectivity](#stages-1-and-2-catchment-hydrology-and-dendritic-salmonid-connectivity)
  - [Stages 3 to 6: Founder Genetics, Wetland Biodiversity, Spatial
    Prioritisation, and PES
    Governance](#stages-3-to-6-founder-genetics-wetland-biodiversity-spatial-prioritisation-and-pes-governance)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
- [References](#references)

## Ecological Context and Management Problem

After an absence of roughly four centuries, the Eurasian beaver (*Castor
fiber*) has returned to British river catchments through a sequence of
landmark trials and statutory milestones. The Scottish Beaver Trial
(SBT) at Knapdale Forest, Argyll (2009–2014) constituted Britain’s first
licensed mammal reintroduction, releasing 16 individuals (four family
groups) sourced from Telemark, Norway (Gaywood 2018; Senn et al. 2014).
Early monitoring documented vigorous vegetative coppicing of riparian
willow (*Salix* spp.) and aspen (*Populus tremula*) following beaver
felling (Jones et al. 2009), laying the ecological groundwork for formal
native-species recognition in Scotland in November 2016 (Gaywood 2018).
In parallel, an unlicensed population in the Tay and Forth catchments —
descended primarily from mixed Bavarian stock — expanded rapidly from
114 territories in 2017–2018 to 251 territories (approximately 954
individuals at the standard multiplier of 3.8 beavers per territory,
with mean territory length $\approx 3.0\text{ km}$) by 2020–2021
(Campbell-Palmer et al. 2016, 2021). Genetic surveillance, however,
revealed a narrow founder signature: 82% of genotyped Tayside beavers
($n = 34$) were related at or above the first-cousin level, prompting
subsequent studbook-guided reinforcement of Knapdale (Senn et al. 2014;
Campbell-Palmer et al. 2020).

In England, the River Otter Beaver Trial (ROBT, Devon, 2015–2020)
followed two founding family groups of Bavarian lineage as they expanded
to 13–15 territories across a $594\text{ km}$ catchment network (Brazier
et al. 2020; Campbell-Palmer et al. 2020). Dam construction remained
strongly confined to headwaters and minor tributaries: 28 dams impounded
$1.9\text{ km}$ (0.3%) of total watercourse length (Brazier et al. 2020,
2021). Hydrological monitoring at an enclosed 13-dam Devon headwater
site and across four English BACI catchments demonstrated substantial
attenuation of small-to-medium storm events: peak discharge fell by
$30 \pm 19\%$ at the Devon site and by up to 47–60% at Budleigh Brook
and paired UK sites, total stormflow declined by $34 \pm 9\%$, and
rainfall-to-peak lag times lengthened by $29 \pm 21\%$ (Puttock et al.
2017, 2021). Pond cascades trapped $101.53 \pm 16.24\text{ t}$ of
agricultural sediment ($71.40 \pm 39.65\text{ kg m}^{-2}$), storing
$15.90 \pm 2.50\text{ t C}$ and $0.91 \pm 0.15\text{ t N}$ while
lowering downstream suspended sediment and nutrient loads (Puttock et
al. 2017, 2018). Across a 12-year chronosequence in Perthshire, beaver
wetland engineering increased plot-level plant species richness by 46%
and site-scale richness by 148%, while enhancing aquatic
macroinvertebrate gamma diversity and detrital retention (Law et al.
2016, 2017; Stringer and Gaywood 2016). Within the River Otter, beaver
dam pools held 37% higher fish abundance than comparable un-dammed
control reaches (Brazier et al. 2020).

On 28 February 2025, Natural England and Defra published England’s
statutory **A69 wild-release licensing framework** (*Beavers: criteria
for wild release*), requiring at least three unrelated GB-born founder
families (to exclude mainland-European *Echinococcus multilocularis*),
Beaver Trust studbook coordination, catchment-scale conflict mitigation,
and a minimum 10-year management plan (Natural England and Department
for Environment, Food and Rural Affairs 2025). Yet licensing decisions
remain contested across four coupled ecological and socio-economic
trade-offs:

1.  **Extreme-flood scaling**: whether headwater dam cascades
    meaningfully attenuate rare 1-in-100-year catchment floods once pond
    storage saturates (Puttock et al. 2021; Brazier et al. 2021);
2.  **Migratory salmonid connectivity**: whether dense multi-dam
    cascades impede upstream spawning migrations of Atlantic salmon
    (*Salmo salar*) and sea trout (*Salmo trutta*) during dry, low-flow
    autumns (Kemp et al. 2012; Brazier et al. 2020);
3.  **Lowland agricultural drainage conflict**: how per-territory
    crop-flooding and drainage-disruption costs scale against Payments
    for Ecosystem Services (PES) tariffs needed to secure farmer
    coexistence (Auster et al. 2021; Campbell-Palmer et al. 2016); and
4.  **Founder admixture genetics**: how multi-generation effective
    population size ($N_e$) and inbreeding evolve when admixing
    Norwegian (Knapdale) and Bavarian (Tayside/Otter) stock under
    GB-born sourcing constraints (Senn et al. 2014; Campbell-Palmer et
    al. 2020; Natural England and Department for Environment, Food and
    Rural Affairs 2025).

This vignette executes the seven-stage multi-package analysis of Case
Study 09 (`run_uk_beavers`) across `LandscapeDisturbance`,
`LandscapeConnectivity`, `EffectivePopulationSize`,
`PopulationViability`, `BiodiversityMetrics`, `ConservationPlanning`
(with `HiGHS`), `SocioEcologicalGames`, and `DecisionAnalysis`,
explicitly pricing these four knowledge gaps via Value of Information.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots, Statistics

spec = uk_beavers_spec()
prov = verify_provenance(spec)
res = run_uk_beavers(seed=2026)
```

## Evidence Base and Parameter Provenance

All 18 parameters entering `uk_beavers_spec()` pass fail-closed
provenance verification (`verify_provenance(spec)`): 13 are grounded
directly in primary UK empirical field studies (`:empirical`), one
encodes Natural England’s statutory A69 licensing floor
(`:expert_elicitation`), and four are explicitly declared as unmeasured
`:knowledge_gap` parameters paired with `KnowledgeGap` records below.

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Peak storm discharge reduction (small-medium storms)** (`peak_flow_attenuation_small_med`) | 0.3 \[0.11, 0.49\] | fraction | `:empirical` | Devon enclosed site (13 dams) and Budleigh Brook, River Otter — Mean peak discharge reduced by 30 +/- 19% at Devon 13-dam site (Puttock2017); Budleigh Brook BACI showed 47% overall and 57% for \>Q5 events, up to ~60% across 4 UK sites (Puttock2021). | (Puttock et al. 2017, 2021; Brazier et al. 2020) |
| **Total storm discharge reduction across dam cascade** (`total_stormflow_reduction`) | 0.34 \[0.25, 0.43\] | fraction | `:empirical` | Devon 13-dam enclosed headwater site — Mean 34 +/- 9% reduction in total stormflow volume across monitored storm events. | (Puttock et al. 2017) |
| **Peak rainfall-to-peak discharge lag time increase** (`hydrograph_lag_increase`) | 0.29 \[0.08, 0.5\] | fraction | `:empirical` | Devon 13-dam site and 4 English monitored catchments — Mean 29 +/- 21% increase in rainfall-to-peak lag time (Puttock2017); consistent lengthening across \>1,000 storm events (Puttock2021). | (Puttock et al. 2017, 2021) |
| **Areal sediment trapped in beaver pond cascade** (`pond_sediment_storage_areal`) | 71.4 \[31.75, 111.0\] | kg m^-2 | `:empirical` | Devon 13-pond wetland (agricultural grassland catchment) — Total 101.53 +/- 16.24 t sediment stored across 13 ponds (normalised mean 71.40 +/- 39.65 kg m^-2); \>70% originated from upstream intensively managed grassland. | (Puttock et al. 2018, 2017) |
| **Cumulative organic carbon stored in 13-pond cascade** (`pond_carbon_storage_total`) | 15.9 \[13.4, 18.4\] | t C | `:empirical` | Devon 13-pond beaver wetland — 15.90 +/- 2.50 t C (mean 14.74% total C concentration in pond sediments). | (Puttock et al. 2018) |
| **Cumulative nitrogen stored in 13-pond cascade** (`pond_nitrogen_storage_total`) | 0.91 \[0.76, 1.06\] | t N | `:empirical` | Devon 13-pond beaver wetland — 0.91 +/- 0.15 t N (~910 kg N; mean 0.87% total N in pond sediments). | (Puttock et al. 2018) |
| **Plot-level wetland plant species richness increase (12 yr)** (`wetland_plant_richness_gain`) | 0.46 \[0.2, 1.48\] | fraction | `:empirical` | Bamff Estate, Perthshire, Scotland (12 yr beaver engineering) — Mean plot plant species richness increased by 46% after 12 years; upper bound reflects cumulative site-scale species richness gain of 148% (Law2017); macroinvertebrate gamma diversity also increased (Law2016). | (Law et al. 2017, 2016; Stringer and Gaywood 2016) |
| **Local fish abundance increase in beaver dam pools** (`fish_abundance_pool_gain`) | 0.37 \[0.0, 0.5\] | fraction | `:empirical` | River Otter Beaver Trial, Devon (brown trout / stream fish) — Beaver pools held 37% more fish than comparable un-dammed control reaches (Brazier2020); range spans neutral or negative local effects in meta-synthesis (Kemp2012). | (Brazier et al. 2020; Kemp et al. 2012) |
| **Fraction of catchment watercourse length impounded by dams** (`robt_dam_network_fraction`) | 0.003 \[0.001, 0.01\] | fraction | `:empirical` | River Otter catchment, Devon (594 km total watercourses) — 28 dams impounded 1.9 km (0.3%) of the 594 km network in Oct 2019, confined to headwaters and minor tributaries rather than the main stem. | (Brazier et al. 2020, 2021) |
| **Mean linear watercourse length per active beaver territory** (`territory_length_mean`) | 3.0 \[1.1, 6.8\] | km | `:empirical` | Tayside and Forth catchments, Scotland — Mean ~3 km of water’s edge (published range 1.1-6.8 km depending on density and riparian habitat quality; CampbellPalmer2021). | (Campbell-Palmer et al. 2021, 2016) |
| **Mean individuals per active territory** (`mean_family_group_size`) | 3.8 \[3.0, 6.6\] | individuals territory^-1 | `:empirical` | Tayside, Scotland (2020-2021 survey) — Standard survey multiplier 3.8 (251 territories x 3.8 = 954 beavers); observational Tayside studies recorded 5.0 +/- 1.6 (up to 6.6). | (Campbell-Palmer et al. 2021, 2016) |
| **Initial Knapdale Scottish Beaver Trial founder release size** (`knapdale_founder_count`) | 16.0 \[12.0, 20.0\] | individuals | `:empirical` | Knapdale Forest, Argyll (2009-2010 releases from Telemark, Norway) — 16 Norwegian beavers (4 family groups) released in 2009-2010; narrow founder base later genetically reinforced with Tayside stock (CampbellPalmer2020); willow and aspen showed vigorous coppice regrowth (Jones2009). | (Gaywood 2018; Senn et al. 2014; Jones et al. 2009) |
| **Fraction of Tayside sample related at \>= first-cousin level** (`tayside_relatedness_fraction`) | 0.82 \[0.65, 0.95\] | fraction | `:empirical` | Tayside population (n = 34 genotyped) — 82% of sampled Tayside beavers were at least as closely related as first cousins, evidencing narrow Bavarian founder stock. | (Campbell-Palmer et al. 2020; Senn et al. 2014) |
| **Statutory minimum unrelated founder families for English A69 licence** (`ne_wild_release_min_families`) | 3.0 \[3.0, 6.0\] | families | `:expert_elicitation` | England A69 wild-release licensing framework (Feb 2025) — Regulatory floor of \>= 3 unrelated GB-born families and \>= 10-year management plan (NaturalEngland2025). | (Natural England and Department for Environment, Food and Rural Affairs 2025) |
| **Catchment-scale peak flow attenuation during extreme 1-in-100-year floods** (`extreme_flood_attenuation_100yr`) | 0.05 \[0.0, 0.25\] | fraction | `:knowledge_gap` | UK river catchments (unmeasured at extreme return period and main-stem scale) — Empirical UK monitoring covers headwater/tributary cascades over 1-5 yr windows (Puttock2021), not full-catchment 1-in-100-year events where storage saturates and dams may overtop or breach. Scoping prior interval only. | (Puttock et al. 2021; Brazier et al. 2021) |
| **Net upstream/downstream passage probability of migratory salmonids across dense multi-dam cascades** (`migratory_salmonid_cascade_passage`) | 0.75 \[0.3, 0.98\] | probability | `:knowledge_gap` | UK salmonid rivers (Salmo salar, Salmo trutta) — Individual sea trout were filmed leaping single ROBT dams at high flow (Brazier2020), but cumulative passage across multi-dam cascades under low autumn flows remains unquantified in UK rivers (Kemp2012). Scoping prior interval only. | (Kemp et al. 2012; Brazier et al. 2020, 2021) |
| **Annual agricultural drainage/flooding conflict and mitigation cost per lowland territory vs PES rate** (`ag_drainage_conflict_cost_per_terr`) | 1200.0 \[200.0, 5000.0\] | GBP territory^-1 yr^-1 | `:knowledge_gap` | Lowland UK arable and improved grassland catchments (Tay, Otter, prospective English releases) — Qualitative conflict drivers and mitigation tools (flow devices, buffer strips, licensed removal) are documented (Auster2021; CampbellPalmer2016), but standardised per-territory damage costs and break-even PES tariffs are absent. Scoping prior interval only. | (Auster et al. 2021; Brazier et al. 2020; Natural England and Department for Environment, Food and Rural Affairs 2025) |
| **Effective-to-census size ratio (Ne/Nc) under multi-catchment Norwegian x Bavarian admixture** (`uk_admixed_ne_trajectory_ratio`) | 0.25 \[0.08, 0.5\] | dimensionless | `:knowledge_gap` | Admixed GB beaver metapopulation — SNP surveys document historic European bottlenecks (Senn2014) and high Tayside relatedness (CampbellPalmer2020), but multi-generation Ne trajectories and outbreeding vs heterosis effects across GB catchments remain unmeasured. Scoping prior interval only. | (Senn et al. 2014; Campbell-Palmer et al. 2020; Natural England and Department for Environment, Food and Rural Affairs 2025) |

## Multi-Package Mechanistic Analysis

### Stages 1 and 2: Catchment Hydrology and Dendritic Salmonid Connectivity

In Stage 1 (`LandscapeDisturbance`), a depression-filled synthetic UK
upland-to-lowland digital elevation model ($18 \times 18$ cells at
$150\text{ m}$ resolution, mean topographic wetness index
$\text{TWI} = 9.15$) is routed via D8 flow accumulation to delineate
headwater and tributary streams. Spatially distributed SCS Curve Number
runoff (upland pasture $\text{CN} = 74$, lowland arable
$\text{CN} = 82$) is evaluated under a $42\text{ mm}$ small-to-medium
storm and a $120\text{ mm}$ extreme 1-in-100-year event, coupling
riparian CN buffering with the empirical Puttock dam-cascade attenuation
(Puttock et al. 2017, 2021) and Green–Ampt soil infiltration. Under the
$42\text{ mm}$ storm, peak discharge declines from
$16.33\text{ m}^3\text{ s}^{-1}$ to $10.71\text{ m}^3\text{ s}^{-1}$ (a
**34.4% peak attenuation**), and 3-hour Green–Ampt surface runoff at
$16\text{ mm h}^{-1}$ drops from $13.48\text{ mm}$ on compacted
grassland to $0.0\text{ mm}$ on beaver wetland soil. Under the
$120\text{ mm}$ extreme event, however, storage saturation limits
realised peak attenuation to **8.4%** ($128.08$ to
$117.27\text{ m}^3\text{ s}^{-1}$).

In Stage 2 (`LandscapeConnectivity`), a nine-reach, $45.0\text{ km}$
dendritic catchment places beaver dams on four upland headwaters and two
mid-tributary junctions while leaving the main-stem outlet un-dammed,
matching ROBT headwater confinement (Brazier et al. 2020). Diadromous
dendritic connectivity ($\text{DCI}_d$) drops from $95.75$ (open river)
to $85.73$ under baseline cascade passage ($p_{\text{pass}} = 0.75$) and
plunges to $62.74$ under a dry-autumn low-flow scenario
($p_{\text{pass}} = 0.30$; Kemp et al. (2012)). Exact barrier
prioritisation within a £10k budget selects the two mid-tributary
junctions (`:dam_mid_w` and `:dam_mid_e`, total cost £9.4k), lifting
baseline $\text{DCI}_d$ to $88.44$ and potamodromous connectivity
($\text{DCI}_p$) from $78.87$ to $82.31$.

| Hydrological or connectivity indicator | Baseline / Open | Beaver (unmitigated) | Beaver + mitigation |
|:---|---:|---:|---:|
| Small-medium storm peak flow (42 mm, m^3/s) | 16.33 | 10.71 | 10.71 |
| Extreme storm peak flow (120 mm, m^3/s) | 128.08 | 117.27 | 117.27 |
| Green-Ampt 3 h cumulative runoff (mm) | 13.48 | 0 | 0 |
| Diadromous connectivity DCI_d (baseline p = 0.75) | 95.75 | 85.73 | 88.44 |
| Diadromous connectivity DCI_d (dry autumn p = 0.30) | 95.75 | 62.74 | 76.16 |
| Potamodromous connectivity DCI_p (baseline) | \- | 78.87 | 82.31 |

``` julia
storm_labels = ["42 mm\n(small-med)", "120 mm\n(extreme)"]
att_pct = [100.0 * hydro.peak_attenuation_small, 100.0 * hydro.peak_attenuation_extreme]
p1 = bar(1:2, att_pct; xticks=(1:2, storm_labels),
         color=[:steelblue, :firebrick], alpha=0.85, legend=false,
         ylabel="Realised peak flow attenuation (%)",
         title="Storm-Scale Attenuation Saturation",
         ylim=(0, 44), bar_width=0.55)
annotate!(p1, 1, att_pct[1] + 2.2, text("34.4%", 9, :center))
annotate!(p1, 2, att_pct[2] + 2.2, text("8.4%", 9, :center))

p_grid = collect(0.30:0.10:0.90)
dci_dam = Float64[]
dci_mit = Float64[]
for pp in p_grid
    rr = run_uk_beavers(seed=2026, n_pva_reps=30, salmonid_passage_override=pp)
    push!(dci_dam, rr.metrics[:dci_d_dammed])
    push!(dci_mit, rr.metrics[:dci_d_mitigated])
end
p2 = plot(p_grid, dci_dam; label="Unmitigated dam cascade", color=:darkorange,
          marker=:circle, markersize=4, lw=2.2,
          xlabel="Cascade salmonid passage probability",
          ylabel="Diadromous DCI_d (0-100)",
          title="Salmonid Connectivity Trade-off",
          ylim=(58, 100), legend=:bottomright)
plot!(p2, p_grid, dci_mit; label="Targeted bypass (GBP 9.4k)", color=:seagreen,
      marker=:square, markersize=4, lw=2.2)
hline!(p2, [conn.dci_d_open]; label="Open river reference", color=:grey40, ls=:dash, lw=1.5)

fig1 = plot(p1, p2; layout=(1, 2), size=(820, 360),
            bottom_margin=6Plots.mm, left_margin=5Plots.mm, right_margin=4Plots.mm)
png_figure(fig1)
```

```@raw html
<div id="fig-hydrology-connectivity">
```

![](09_uk_beaver_reintroduction_files/figure-commonmark/fig-hydrology-connectivity-output-1.png)

Figure 1: Catchment hydrological attenuation across storm magnitudes
(left) and salmonid dendritic connectivity (DCI_d) across the unmeasured
cascade passage probability gradient with and without £10k mid-tributary
bypass/notching mitigation (right).

```@raw html
</div>
```

### Stages 3 to 6: Founder Genetics, Wetland Biodiversity, Spatial Prioritisation, and PES Governance

In Stage 3 (`EffectivePopulationSize` and `PopulationViability`),
pedigree analysis contrasts a narrow two-family bottleneck against an
A69-compliant four-family admixed release (Natural England and
Department for Environment, Food and Rural Affairs 2025; Senn et al.
2014). By generation 3, mean pedigree inbreeding drops fifteen-fold from
$F = 0.375$ (mean kinship $0.156$) under a narrow bottleneck to
$F = 0.025$ (mean kinship $0.058$) under A69 admixture, while
harmonic-mean bottleneck effective size more than doubles from
$N_e = 12.70$ to $30.50$. Across a three-catchment Great Britain
metapopulation (Knapdale, Tayside, and an English A69 site), studbook
exchange synchronises allele frequencies relative to near-isolation
(eigenvalue metapopulation $N_e = 70.09$ versus $125.35$ isolated —
illustrating the classical trade-off whereby isolation preserves
divergent drift alleles globally at the expense of severe local
inbreeding). Crucially, in the 40-year coupled eco-evolutionary PVA
(Beverton–Holt carrying capacity $K = 140$, weak Allee threshold $4$,
juvenile inbreeding load $B = 3.2$ lethal equivalents),
narrow-bottleneck populations suffer **93.2% quasi-extinction** (mean
final abundance $2.87$, final inbreeding $F = 0.886$). Scheduled
studbook assisted gene flow (six unrelated adult migrants at years 4,
12, and 22, even with a 3% outbreeding penalty) collapses
quasi-extinction to **0.8%** ($\Delta P_{\text{ext}} = -0.924$, mean
final abundance $27.70$, final inbreeding $F = 0.393$).

In Stage 4 (`BiodiversityMetrics`), contrasting six channelised
agricultural control reaches against 12-year beaver wetland mosaics (Law
et al. 2016, 2017) raises mean plot-level richness ($q = 0$ $\alpha$)
from $7.00$ to $12.83$ taxa ($+83.3\%$), regional richness ($\gamma$,
$q = 0$) from $9$ to $16$ taxa, Shannon effective gamma diversity
($q = 1$) from $5.60$ to $12.37$, and Sørensen multisite beta diversity
from $0.283$ to $0.348$ (turnover $0.238$, nestedness $0.110$).

In Stage 5 (`ConservationPlanning` + `HiGHS`), directed river
connectivity weights from the mitigated network feed into a
minimum-shortfall MILP over all nine reaches under a £14k PES budget.
The exact solver enrols **five reaches** (`:headwater_nw`,
`:headwater_ne`, `:headwater_sw`, `:headwater_se`, and `:mid_west`) at
total cost £8.2k with **zero feature shortfall**, completely avoiding
high-conflict lowland arable reaches (`:lowland_arable_w`,
`:lowland_arable_e`, and `:main_stem_outlet` all carry Ferrier
irreplaceability $0.0$, whereas the four upland headwaters carry
irreplaceability $0.615$–$0.861$).

In Stage 6 (`SocioEcologicalGames`), an asymmetric-information
Ferraro-style PES screening menu separates upland grazing (low conflict
cost) from lowland arable (high conflict cost) landowners around the
baseline conflict cost of £1,200 $\text{territory}^{-1}\text{ yr}^{-1}$,
achieving regulator welfare of £5.83k (information rent to low-cost
landowners £0.53k). In the two-player bimatrix game between a lowland
landowner (`:coexist_buffer` vs `:drain_remove`) and catchment agency
(`:pes_mitigation` vs `:enforce_only`), two pure Nash equilibria emerge:
a Pareto-superior cooperative equilibrium
`(:coexist_buffer, :pes_mitigation)` yielding payoffs $(0.54, 4.12)$
(total welfare £4.66k), and a destructive conflict trap
`(:drain_remove, :enforce_only)` yielding $(-0.42, 1.40)$ (welfare
£0.98k). Asymmetric Nash bargaining (weights $0.45 / 0.55$) resolves the
surplus at $(2.60, 3.90)$ (Nash product $2.545$).

``` julia
agf = res.stages.genetics.assisted_gene_flow
p1 = plot(agf.baseline.times, agf.baseline.mean_abundance;
          label="Narrow bottleneck (P_ext = 93.2%)", color=:firebrick, lw=2.3,
          xlabel="Years post-release", ylabel="Mean catchment abundance (N)",
          title="Coupled Eco-Evo PVA & Gene Flow", legend=:topright,
          legendfontsize=8, ylim=(0, 64))
plot!(p1, agf.rescued.times, agf.rescued.mean_abundance;
      label="A69 + studbook AGF (P_ext = 0.8%)", color=:navy, lw=2.3)
vline!(p1, agf.migrant_times; label="Studbook pulses", color=:grey50, ls=:dot, lw=1.4)

pl = res.stages.planning
rnames = String.(pl.problem.unit_names)
irrep_scores = pl.irreplaceability.scores
sel_mask = pl.solution.selected .> 0.5
bar_cols = [s ? :seagreen : :lightgrey for s in sel_mask]
p2 = bar(1:length(rnames), irrep_scores;
         orientation=:h, yticks=(1:length(rnames), rnames),
         color=bar_cols, alpha=0.88, legend=false,
         xlabel="Ferrier irreplaceability score",
         title="HiGHS Reach Enrolment",
         xlim=(0, 1.0))

fig2 = plot(p1, p2; layout=(1, 2), size=(860, 380),
            bottom_margin=6Plots.mm, left_margin=6Plots.mm, right_margin=5Plots.mm)
png_figure(fig2)
```

```@raw html
<div id="fig-genetics-planning">
```

![](09_uk_beaver_reintroduction_files/figure-commonmark/fig-genetics-planning-output-1.png)

Figure 2: Coupled 40-year eco-evolutionary PVA comparing narrow founder
collapse against A69 studbook assisted gene flow pulses at years 4, 12,
and 22 (left), and Ferrier irreplaceability across the nine catchment
reaches coloured by HiGHS MILP enrolment (right).

```@raw html
</div>
```

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Every unmeasured focal-system uncertainty in Case Study 09 is tracked
explicitly in the knowledge-gap ledger below and propagated into an
8-state decision problem crossing extreme-flood attenuation
(`:ext_low = 0.01`, `:ext_high = 0.22`), migratory salmonid cascade
passage (`:fish_impeded = 0.35`, `:fish_passable = 0.92`), and lowland
agricultural drainage conflict cost (`:cost_low = £450`,
`:cost_high = £3,800` $\text{territory}^{-1}\text{ yr}^{-1}$).

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `beaver_extreme_flood_scale` | `extreme_flood_attenuation_100yr` | `high` | Catchment-scale flood peak attenuation by beaver dam networks during extreme (1-in-100-year) storm events is empirically unmeasured in the UK (Puttock2021; Brazier2021). | Over-crediting beaver natural flood management for extreme floods risks under-investing in complementary flood defences and eroding public trust after extreme flood damage. | Credal interval \[0.0, 0.25\] with storm-return-period decay function and EVPI/EVPPI on extreme-event NFM valuation. | Instrumented catchment-scale hydrological observatories across contrasting soils coupled with hydrodynamic flood-routing validation during \>1-in-20-yr storm events. |
| `beaver_salmonid_cascade` | `migratory_salmonid_cascade_passage` | `high` | Long-term cumulative passage success of Atlantic salmon (Salmo salar) and sea trout (Salmo trutta) across dense multi-dam cascades under low-flow autumn migration windows is unquantified (Kemp2012; Brazier2020). | If dense dam cascades impede spawner access to headwater redds during dry autumns, fisheries stakeholders may oppose A69 wild-release licences or demand widespread dam removal. | Dendritic Connectivity Index (DCI_d / DCI_p) across multi-dam passability scenarios \[0.30, 0.98\] and EVSI for PIT-tag telemetry. | Multi-year PIT-tag and acoustic telemetry tracking of migrating adult and smolt salmonids across dammed vs paired control UK tributaries across wet and dry autumns. |
| `beaver_pes_conflict_economics` | `ag_drainage_conflict_cost_per_terr` | `high` | Verified per-territory costs of lowland agricultural drainage disruption and the PES compensation rates needed to secure farmer acceptance are not established (Auster2021; NaturalEngland2025). | Underfunded mitigation triggers unauthorised lethal control or breakdown of catchment governance; over-subsidy exhausts conservation budgets. | Two-type adverse-selection PES contract screening menu, conflict bimatrix game, and VOI over conflict-cost interval \[200, 5000\] GBP/territory/yr. | Longitudinal farm-scale economic audit of beaver mitigation costs (beaver deceivers, riparian buffer strips, crop-loss payouts) paired with discrete choice experiments across Defra ELMS / Countryside Stewardship pilots. |
| `beaver_genetic_ne_admixture` | `uk_admixed_ne_trajectory_ratio` | `medium` | Long-term Ne trajectories, kinship drift, and fitness consequences of admixing Norwegian (Knapdale) and Bavarian (Tayside/Otter) lineages under the GB-born A69 sourcing rule are unknown (Senn2014; CampbellPalmer2020; NaturalEngland2025). | Serial founder bottlenecks (82% first-cousin relatedness in Tayside) could depress juvenile survival or adaptive potential unless studbook-guided translocations maintain Ne. | Pedigree kinship, bottleneck Ne, metapopulation Ne, and coupled EcoEvoPVAModel with assisted gene flow across founder-family counts (2-6 families). | Multi-generation SNP-panel genomic monitoring (Beaver Trust studbook) tracking Ne, F_ROH, and reproductive success across reinforced vs isolated English and Scottish catchments. |

Four structural findings emerge from Stage 7 (`DecisionAnalysis`):

1.  **Divergence across decision criteria under deep uncertainty**:
    Under baseline expected utility (`MaxExpectedUtility`),
    **`:licensed_release_pes_genetics`** is optimal (£12.44k
    $\text{yr}^{-1}$), outperforming `:licensed_release_buffer_pes`
    (£11.73k), unmitigated `:licensed_wild_release` (£3.91k),
    `:no_intervention` (£0.00k), and `:unmanaged_dispersal`
    (£$-31.60\text{k}$, severely penalised by inbreeding collapse,
    fish-barrier losses, and unmitigated agricultural conflict). Under
    both `MinimaxRegret` (worst-case regret £5.93k vs £7.19k) and credal
    `GammaMaximin` (worst-case expected utility £1.63k vs £1.03k across
    pessimistic, baseline, and optimistic belief vertices),
    **`:licensed_release_buffer_pes`** overtakes ongoing studbook
    supplementation by avoiding £5.1k $\text{yr}^{-1}$ in ongoing
    translocation outlays when extreme-flood dividends fail to
    materialise. Both actions remain in the `EAdmissible` set.
2.  **Extreme-flood attenuation (`beaver_extreme_flood_scale`) drives
    single-factor EVPPI**: Total Expected Value of Perfect Information
    is $\text{EVPI} = \text{£}2.71\text{k yr}^{-1}$ (credal
    `robust_evpi` $\in [\text{£}2.04\text{k}, \text{£}3.71\text{k}]$).
    Resolving extreme-flood attenuation alone carries
    $\text{EVPPI} = \text{£}0.88\text{k yr}^{-1}$, because confirming
    strong extreme-event NFM justifies the extra studbook investment to
    guarantee near-100% dam-network persistence.
3.  **Why single-factor salmonid (`beaver_salmonid_cascade`) and
    conflict-cost (`beaver_pes_conflict_economics`) EVPPIs equal zero,
    yet joint telemetry + economic auditing has positive EVSI**: Because
    `:licensed_release_pes_genetics` already includes fish-passage
    notching and riparian PES buffers, resolving *either* salmonid
    passability *or* agricultural conflict cost in isolation never
    induces a switch away from mitigation ($\text{EVPPI} = 0.0$ for each
    separately). Resolving *both simultaneously* reveals states
    (`:fish_passable` and `:cost_low`) where cheaper unmitigated
    `:licensed_wild_release` suffices — giving a positive joint PIT-tag
    telemetry + farm-audit $\text{EVSI} = \text{£}0.50\text{k yr}^{-1}$.
    At an annualised single-catchment monitoring cost of £1.20k
    $\text{yr}^{-1}$, however,
    $\text{ENBS} = -\text{£}0.70\text{k yr}^{-1}$, indicating that
    telemetry and farm audits should be co-funded across a
    multi-catchment national evidence programme rather than borne by one
    catchment licence.
4.  **Founder admixture genetics (`beaver_genetic_ne_admixture`)**:
    While high baseline A69 viability (three or more unrelated founder
    families) buffers initial establishment, the 92.4-percentage-point
    reduction in 40-year quasi-extinction achieved by periodic gene flow
    underscores why Beaver Trust studbook SNP tracking remains essential
    whenever catchment carrying capacity is modest.

| Management action | MEU (£k/yr) | Max Regret (£k/yr) | Gamma-Maximin (£k/yr) | E-Admissible |
|:---|---:|---:|---:|---:|
| `no_intervention` | 0 | 40.18 | 0 | \- |
| `unmanaged_dispersal` | -31.6 | 86.04 | -49.25 | \- |
| `licensed_wild_release` | 3.91 | 31.46 | -14.79 | \- |
| `licensed_release_buffer_pes` | 11.73 | 5.93 | 1.63 | yes |
| `licensed_release_pes_genetics` | 12.44 | 7.19 | 1.03 | yes |

``` julia
voi = res.voi_summary
voi_labels = ["ENBS (telemetry+audit)", "EVSI (telemetry+audit)", "EVPPI (conflict cost)",
              "EVPPI (salmonid)", "EVPPI (100-yr flood)", "Robust EVPI (upper)",
              "Robust EVPI (lower)", "Total EVPI"]
voi_vals = [voi[:enbs_telemetry_audit], voi[:evsi_telemetry_audit], voi[:evppi_conflict_cost],
            voi[:evppi_salmonid_passage], voi[:evppi_extreme_flood], voi[:robust_evpi_upper],
            voi[:robust_evpi_lower], voi[:evpi]]
voi_cols = [:firebrick, :seagreen, :grey60, :grey60, :darkorange, :steelblue, :steelblue, :navy]

p1 = bar(1:length(voi_labels), voi_vals;
         orientation=:h, yticks=(1:length(voi_labels), voi_labels),
         color=voi_cols, alpha=0.88, legend=false,
         xlabel="Value of Information (GBP k / yr)",
         title="VOI Across Knowledge Gaps",
         xlim=(-1.2, 4.3))
vline!(p1, [0.0]; color=:black, lw=1.0)

cost_grid = [200.0, 600.0, 1200.0, 2000.0, 3000.0, 4000.0, 5000.0]
pes_welf = Float64[]
n_sel = Int[]
for cc in cost_grid
    rc = run_uk_beavers(seed=2026, n_pva_reps=30, conflict_cost_override=cc)
    push!(pes_welf, rc.metrics[:pes_regulator_welfare])
    push!(n_sel, Int(rc.metrics[:planned_reaches_selected]))
end
p2 = plot(cost_grid ./ 1000.0, pes_welf;
          label="PES regulator welfare (GBP k)", color=:purple4,
          marker=:diamond, markersize=5, lw=2.3,
          xlabel="Agricultural conflict cost (GBP k / territory / yr)",
          ylabel="Regulator PES welfare (GBP k)",
          title="PES Sensitivity to Conflict Cost",
          legend=:topright)
vline!(p2, [1.2]; label="Baseline (GBP 1.2k)", color=:grey45, ls=:dash, lw=1.5)

fig3 = plot(p1, p2; layout=(1, 2), size=(880, 380),
            bottom_margin=6Plots.mm, left_margin=6Plots.mm, right_margin=5Plots.mm)
png_figure(fig3)
```

```@raw html
<div id="fig-decision-voi">
```

![](09_uk_beaver_reintroduction_files/figure-commonmark/fig-decision-voi-output-1.png)

Figure 3: Value of Information decomposition across the UK beaver
knowledge gaps including the credal robust EVPI interval (left), and
counterfactual erosion of PES regulator welfare across the unmeasured
agricultural conflict-cost interval \[200, 5000\] GBP/territory/yr
(right).

```@raw html
</div>
```

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Auster2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Auster, Roger E., Stewart W. Barr, and Richard E. Brazier. 2021. “Improving Engagement in Managing Reintroduction Conflicts: Learning from Beaver Reintroduction.” *Journal of Environmental Planning and Management* 64 (10): 1713–34. <https://doi.org/10.1080/09640568.2020.1837089>.

```@raw html
</div>
```

```@raw html
<div id="ref-Brazier2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Brazier, Richard E., Mark Elliott, Emily Andison, et al. 2020. *River Otter Beaver Trial: Science and Evidence Report*. University of Exeter.

```@raw html
</div>
```

```@raw html
<div id="ref-Brazier2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Brazier, Richard E., Alan Puttock, Hugh A. Graham, Roger E. Auster, Kye H. Davies, and Chryssa M. L. Brown. 2021. “Beaver: Nature’s Ecosystem Engineers.” *WIREs Water* 8 (1): e1494. <https://doi.org/10.1002/wat2.1494>.

```@raw html
</div>
```

```@raw html
<div id="ref-CampbellPalmer2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Campbell-Palmer, Róisín, Derek Gow, Ruairidh Campbell, et al. 2016. *The Eurasian Beaver Handbook: Ecology and Management of *Castor Fiber**. Pelagic Publishing.

```@raw html
</div>
```

```@raw html
<div id="ref-CampbellPalmer2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Campbell-Palmer, Róisín, Alan Puttock, Robert N. Needham, K. Wilson, Hugh A. Graham, and Richard E. Brazier. 2021. *Survey of the Tayside Area Beaver Population 2020–2021*. NatureScot Research Report 1274. NatureScot.

```@raw html
</div>
```

```@raw html
<div id="ref-CampbellPalmer2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Campbell-Palmer, Róisín, Helen Senn, Simon Girling, et al. 2020. “Beaver Genetic Surveillance in Britain.” *Global Ecology and Conservation* 24: e01275. <https://doi.org/10.1016/j.gecco.2020.e01275>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gaywood2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gaywood, Martin J. 2018. “Reintroducing the Eurasian Beaver *Castor Fiber* to Scotland.” *Mammal Review* 48 (1): 48–61. <https://doi.org/10.1111/mam.12113>.

```@raw html
</div>
```

```@raw html
<div id="ref-Jones2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Jones, Katie, David Gilvear, Nigel Willby, and Martin Gaywood. 2009. “Willow (*Salix* Spp.) and Aspen (*Populus Tremula*) Regrowth After Felling by the Eurasian Beaver (*Castor Fiber*): Implications for Riparian Woodland Conservation in Scotland.” *Aquatic Conservation: Marine and Freshwater Ecosystems* 19 (1): 75–87. <https://doi.org/10.1002/aqc.981>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kemp2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kemp, Paul S., Thomas A. Worthington, Terence E. L. Langford, Angus R. J. Tree, and Martin J. Gaywood. 2012. “Qualitative and Quantitative Effects of Reintroduced Beavers on Stream Fish.” *Fish and Fisheries* 13 (2): 158–81. <https://doi.org/10.1111/j.1467-2979.2011.00421.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Law2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Law, Alan, Martin J. Gaywood, Kevin C. Jones, Peter Ramsay, and Nigel J. Willby. 2017. “Using Ecosystem Engineers as Tools in Habitat Restoration and Rewilding: Beaver and Wetlands.” *Science of the Total Environment* 605–606: 1021–30. <https://doi.org/10.1016/j.scitotenv.2017.06.173>.

```@raw html
</div>
```

```@raw html
<div id="ref-Law2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Law, Alan, Fiona McLean, and Nigel J. Willby. 2016. “Habitat Engineering by Beaver Benefits Aquatic Biodiversity and Ecosystem Processes in Agricultural Streams.” *Freshwater Biology* 61 (4): 486–99. <https://doi.org/10.1111/fwb.12721>.

```@raw html
</div>
```

```@raw html
<div id="ref-NaturalEngland2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Natural England, and Department for Environment, Food and Rural Affairs. 2025. *Beavers: Criteria for Wild Release (A69 Wild-Release Licensing Framework)*. UK Government Statutory Guidance, GOV.UK (published 28 February 2025). <https://www.gov.uk/guidance/beavers-criteria-for-wild-release>.

```@raw html
</div>
```

```@raw html
<div id="ref-Puttock2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Puttock, Alan, Hugh A. Graham, Josie Ashe, David J. Luscombe, and Richard E. Brazier. 2021. “Beaver Dams Attenuate Flow: A Multi-Site Study.” *Hydrological Processes* 35 (2): e14017. <https://doi.org/10.1002/hyp.14017>.

```@raw html
</div>
```

```@raw html
<div id="ref-Puttock2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Puttock, Alan, Hugh A. Graham, Donna Carless, and Richard E. Brazier. 2018. “Sediment and Nutrient Storage in a Beaver Engineered Wetland.” *Earth Surface Processes and Landforms* 43 (11): 2358–70. <https://doi.org/10.1002/esp.4398>.

```@raw html
</div>
```

```@raw html
<div id="ref-Puttock2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Puttock, Alan, Hugh A. Graham, Andrew M. Cunliffe, Mark Elliott, and Richard E. Brazier. 2017. “Eurasian Beaver Activity Increases Water Storage, Attenuates Flow and Mitigates Diffuse Pollution from Intensively-Managed Grasslands.” *Science of the Total Environment* 576: 430–43. <https://doi.org/10.1016/j.scitotenv.2016.10.137>.

```@raw html
</div>
```

```@raw html
<div id="ref-Senn2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Senn, Helen, Rob Ogden, Christiane Frosch, et al. 2014. “Nuclear and Mitochondrial Genetic Structure in the Eurasian Beaver (*Castor Fiber*) – Implications for Future Reintroductions.” *Evolutionary Applications* 7 (6): 645–62. <https://doi.org/10.1111/eva.12162>.

```@raw html
</div>
```

```@raw html
<div id="ref-StringerGaywood2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Stringer, Andrew P., and Martin J. Gaywood. 2016. “The Impacts of Beavers *Castor* Spp. On Biodiversity and the Ecological Basis for Their Reintroduction to Scotland, UK.” *Mammal Review* 46 (4): 270–83. <https://doi.org/10.1111/mam.12068>.

```@raw html
</div>
```

```@raw html
</div>
```
