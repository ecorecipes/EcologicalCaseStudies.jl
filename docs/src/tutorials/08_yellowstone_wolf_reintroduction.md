# Yellowstone Grey Wolf (Canis lupus) Reintroduction: Genetics, Hysteresis, and Coexistence
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Founder Bottleneck Genetics, NRM Connectivity, and
    Extinction-Vortex
    PVA](#founder-bottleneck-genetics-nrm-connectivity-and-extinction-vortex-pva)
  - [Multi-Prey Food Web and Competing Linear Cascade vs Hydrological
    Hysteresis](#multi-prey-food-web-and-competing-linear-cascade-vs-hydrological-hysteresis)
- [Explicit Knowledge Gaps, Stackelberg Coexistence, and Value of
  Information](#explicit-knowledge-gaps-stackelberg-coexistence-and-value-of-information)
  - [Agency–Rancher Stackelberg Coexistence
    Game](#agencyrancher-stackelberg-coexistence-game)
  - [Multi-Model Structural Decision Analysis and Value of
    Information](#multi-model-structural-decision-analysis-and-value-of-information)
- [References](#references)

## Ecological Context and Management Problem

The 1995–1996 reintroduction of grey wolves (*Canis lupus*) to
Yellowstone National Park (YNP)—founded by 31 Canadian wolves \[14 in
1995 and 17 in 1996, supplemented by 10 orphaned Montana Sawtooth Pack
pups; Bangs and Fritts (1996); Smith et al. (2003)\]—is the world’s
best-documented 30-year empirical testbed for conservation genetics,
multi-prey trophic dynamics, ecological hysteresis, and
carnivore–livestock coexistence (Smith et al. 2020). Following release,
YNP wolves expanded rapidly to a peak of 174 individuals in 2003 before
equilibrating near 95–110 wolves as Northern Range winter elk (*Cervus
canadensis*) declined from pre-reintroduction counts of roughly 19,000
(Smith et al. 2003; MacNulty et al. 2020).

Genetically, the Yellowstone pedigree overturned pessimistic
expectations of rapid founder inbreeding collapse. Over 1995–2004,
strong inbreeding avoidance, male-biased dispersal, and subordinate
breeding sustained a pedigree effective-to-census ratio
$N_e / N_g = 0.26\text{--}0.33$ \[baseline $0.29$;
vonHoldt et al. (2008)\], while federal
Endangered Species Act (ESA) protection maintained at least 5.4
genetically effective migrants per generation across the three Northern
Rocky Mountains (NRM) recovery areas \[Greater Yellowstone, Central
Idaho, and Northwest Montana; vonHoldt et
al. (2010)\]. Across 25 years, 7 generations, 152 nuclear
families, and 329 litters, **over 87% of founder genomes persisted**,
with breeders exhibiting significantly lower runs of homozygosity
($F_{\mathrm{ROH}}$) and greater longevity than non-breeders
(vonHoldt et al. 2024). Today, however,
liberalised wolf hunting and trapping along Montana, Wyoming, and Idaho
boundaries outside park borders threatens to sever NRM gene flow (Smith
et al. 2020; vonHoldt et al. 2024).

Ecologically, Yellowstone’s famous trophic cascade is far more contested
and mechanistically informative than popular accounts suggest. Early
observational studies attributed localised woody-plant recovery to a
rapid top-down trophic cascade driven by elk density reduction and a
behaviourally mediated “landscape of fear” (Ripple and Beschta 2004,
2012). Subsequent landscape-level tests in quaking aspen (*Populus
tremuloides*) found weak or absent behavioural fear cascades (Kauffman
et al. 2010), while long-term multi-prey observations revealed shifting
predator-prey coupling: cooperative hunting peaks at 2–6 wolves for elk
versus 9–13 wolves for bison (*Bison bison*), with elk three times
easier to capture, yet expanding bison herds increasingly buffer packs
while substituting grazing and trampling pressure (MacNulty et al. 2014;
MacNulty et al. 2020). Most decisively, 10- and 20-year experimental
manipulations along Northern Range riparian streams demonstrated
**alternative stable states and incised-stream hydrological hysteresis**
(Marshall et al. 2013; Hobbs et al. 2024): seven decades without wolves
and beavers incised stream channels below willow rooting water tables,
locking riparian corridors in an elk-grassland state where browsing
reduction alone failed to lift willows (*Salix* spp.) past the
$\sim 2.0\text{ m}$ browse-escape height until water tables were raised
by beaver-dam analogues (BDAs).

Finally, wolf recovery generates asymmetric socio-ecological costs
outside park boundaries. Direct livestock depredations across Idaho,
Montana, and Wyoming averaged USD 11,076 $\text{yr}^{-1}$ over 1987–2003
and rose linearly with wolf abundance, with surplus sheep killing
disproportionately amplifying conflict (Muhly and Musiani 2009). Because
ex-post financial compensation alone rarely builds rancher tolerance or
resolves verification disputes (Nyhus et al. 2005), policy hinges on
whether wildlife agencies commit to proactive non-lethal coexistence
deterrence (range riders, fladry, carcass composting) alongside corridor
protection and watershed restoration.

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit Case Study 08’s 14 parameters (10
empirically measured Yellowstone/NRM parameters and 4 explicit knowledge
gaps).

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = yellowstone_wolves_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Yellowstone / NRM parameters", prov.grade_counts[:empirical]],
        ["Proxy-taxon parameters", prov.grade_counts[:proxy_taxon]],
        ["Explicit :knowledge_gap parameters", prov.grade_counts[:knowledge_gap]],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                    | Count |
|:---------------------------------------|------:|
| Total audited parameters               |    14 |
| Empirical Yellowstone / NRM parameters |    10 |
| Proxy-taxon parameters                 |     0 |
| Explicit :knowledge_gap parameters     |     4 |
| Structured KnowledgeGap records        |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Reintroduced grey wolf founders (1995-1996)** (`canadian_founders_total`) | 31.0 \[31.0, 41.0\] | wolves | `:empirical` | Yellowstone National Park (1995-1996 translocations) — 14 Canadian wolves in 1995 + 17 in 1996 = 31 Canadian founders; upper bound 41 includes 10 orphaned Sawtooth Pack pups from Montana. | (Bangs and Fritts 1996; Smith et al. 2003; vonHoldt et al. 2008) |
| **Peak post-reintroduction YNP wolf census size** (`ynp_peak_wolf_count`) | 174.0 \[95.0, 174.0\] | wolves | `:empirical` | Yellowstone National Park wolf census — Peaked at 174 wolves in 2003 during expansion before equilibrating near 95-110 wolves as Northern Range elk declined. | (Smith et al. 2003; Smith et al. 2020) |
| **Pre-reintroduction Northern Range winter elk count** (`northern_elk_pre_wolf`) | 19000.0 \[15000.0, 19000.0\] | elk | `:empirical` | Northern Yellowstone winter range (1994 baseline) — Historical pre-wolf peak ~19,000 elk prior to combined wolf, grizzly, cougar, and human-harvest declines. | (Smith et al. 2003; MacNulty et al. 2020; Ripple and Beschta 2012) |
| **Pedigree effective-to-census population size ratio (Ne/Ng)** (`pedigree_ne_nc_ratio`) | 0.29 \[0.26, 0.33\] | dimensionless | `:empirical` | Yellowstone wolf pedigree (1995-2004; 200 wolves) — Ne/Ng = 0.29 (1995), 0.26 (2000), 0.33 (2004), sustained by inbreeding avoidance, male-biased dispersal, and subordinate breeding. | (vonHoldt et al. 2008) |
| **Minimum genetically effective migrants per generation (NRM)** (`nrm_effective_migrants_gen`) | 5.4 \[2.0, 8.0\] | migrants gen^-1 | `:empirical` | Northern Rocky Mountains (Greater Yellowstone, Central Idaho, NW Montana; 1995-2004) — Minimum 5.4 genetically effective migrants per generation documented across the three recovery areas during ESA protection. | (vonHoldt et al. 2010) |
| **Pedigree founder-genome persistence after 25 years** (`founder_genome_retention_25yr`) | 0.87 \[0.85, 0.9\] | proportion | `:empirical` | Yellowstone National Park (25 yr, 7 generations, 152 nuclear families, 329 litters) — \>87% of founder genomes persisted, aided by two Montana immigrants; breeders exhibit lower F_ROH and longer lifespan. | (vonHoldt et al. 2024) |
| **Optimal cooperative wolf pack size hunting bison** (`bison_opt_hunting_pack`) | 11.0 \[9.0, 13.0\] | wolves | `:empirical` | Yellowstone National Park predatory observations — Bison capture success plateaus near 9-13 wolves; elk are on average 3x easier to capture than bison. | (MacNulty et al. 2014) |
| **Optimal cooperative wolf pack size hunting elk** (`elk_opt_hunting_pack`) | 4.0 \[2.0, 6.0\] | wolves | `:empirical` | Yellowstone National Park predatory observations — Elk capture success plateaus at 2-6 wolves, beyond which individual hunting effort declines (free-riding). | (MacNulty et al. 2014) |
| **Critical riparian willow height escaping winter elk browsing** (`willow_escape_height_m`) | 2.0 \[1.8, 2.5\] | m | `:empirical` | Northern Yellowstone riparian exclosure and dam-analogue experiments (10-20 yr) — Browsing reduction alone failed to lift willows past ~2 m on incised streams without restoring water tables via beaver-dam analogues. | (Marshall et al. 2013; Hobbs et al. 2024) |
| **Mean regional direct livestock depredation cost (1987-2003)** (`nwu_annual_depredation_usd`) | 11080.0 \[5000.0, 25000.0\] | USD yr^-1 | `:empirical` | Northwestern USA (Idaho, Montana, Wyoming; 1987-2003) — Direct livestock losses averaged USD 11,076.49/yr and scaled linearly with wolf recovery; surplus sheep killing amplifies conflict. | (Muhly and Musiani 2009; Nyhus et al. 2005) |
| **Relative strength of behaviourally mediated landscape of fear vs density predation** (`behavioral_cascade_weight`) | 0.25 \[0.0, 0.7\] | dimensionless | `:knowledge_gap` | Unresolved trophic-cascade debate across Northern Yellowstone — RippleBeschta2004/2012 invoke behavioural fear cascades, whereas Kauffman2010 and Hobbs2024 find weak/absent behavioural cascades relative to density and hydrology. | (Ripple and Beschta 2004, 2012; Kauffman et al. 2010; Hobbs et al. 2024) |
| **Hydrological hysteresis barrier locking incised streams in grassland state** (`riparian_hysteresis_barrier`) | 0.65 \[0.2, 0.95\] | dimensionless | `:knowledge_gap` | Unresolved multi-decadal reversibility on Northern Range streams — Marshall2013 and Hobbs2024 establish alternative elk-grassland vs willow-beaver stable states; probability of spontaneous beaver recolonisation remains uncertain. | (Marshall et al. 2013; Hobbs et al. 2024) |
| **Future effective migration rate into YNP under adjacent state wolf hunting** (`matrix_harvest_gene_flow`) | 1.5 \[0.2, 5.4\] | migrants gen^-1 | `:knowledge_gap` | Unmeasured post-2020 equilibrium across Montana, Wyoming, and Idaho boundaries — Post-delisting liberalised state hunting/trapping quotas may sharply depress the 5.4 migrants/gen documented during 1995-2004. | (vonHoldt et al. 2010, 2024; Smith et al. 2020) |
| **Strength of wolf prey-switching to bison and bison maintenance of grassland state** (`bison_switching_grazing_feedback`) | 0.35 \[0.1, 0.75\] | dimensionless | `:knowledge_gap` | Active multi-prey shift as Northern Range elk declined and bison expanded — Larger packs increasingly hunt bison, while expanding bison grazing/trampling may sustain the alternative grassland state. | (MacNulty et al. 2014; MacNulty et al. 2020; Hobbs et al. 2024) |

## Multi-Package Mechanistic Analysis

We execute `run_yellowstone_wolves(seed=2026)`, integrating
`EffectivePopulationSize`, `PopulationViability`, `FoodWebDynamics`,
`CommunityMatrices`, `ResilienceCore`, `DynamicalResilience`,
`SocioEcologicalGames`, and `DecisionAnalysis`.

``` julia
res = run_yellowstone_wolves(seed=2026)

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / policy benchmark"],
    [
        ["7-generation founder bottleneck exact Ne", res.metrics[:founder_7gen_exact_ne], "Proportional Ne/Ng = 0.29 (vonHoldt 2008)"],
        ["7-generation heterozygosity retention", res.metrics[:founder_7gen_retention], "86.3% matches empirical >87% (vonHoldt 2024)"],
        ["NRM F_ST under ESA connectivity (5.4 mig/gen)", res.metrics[:nrm_esa_fst], "Panmictic NRM metapopulation (vonHoldt 2010)"],
        ["NRM F_ST under boundary harvest (0.4 mig/gen)", res.metrics[:nrm_harvest_fst], "16x rise in genetic differentiation"],
        ["40-yr PVA extinction (protected, with inbreeding)", res.metrics[:pva_protected_ext_prob], "8.3% vs 0.0% without inbreeding"],
        ["40-yr PVA extinction (boundary harvest + vortex)", res.metrics[:pva_harvest_ext_prob], "90.8% vortex collapse (final F = 0.676)"],
        ["Wolf -> willow indirect GLV press sensitivity", res.metrics[:glv_wolf_to_willow_press], "Positive net trophic cascade in linearised web"],
        ["25-yr willow height: linear cascade (wolf only)", res.metrics[:willow_25yr_linear_wolf_only], "Escapes 2.0 m threshold (Ripple-Beschta)"],
        ["25-yr willow height: incised hysteresis (wolf only)", res.metrics[:willow_25yr_hysteresis_wolf_only], "Trapped at 0.28 m grassland state (Hobbs 2024)"],
        ["25-yr willow height: hysteresis + BDA lift (0.80)", res.metrics[:willow_25yr_hysteresis_wolf_plus_bda], "Escapes to 3.03 m willow-beaver wetland"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / policy benchmark |
|:---|---:|---:|
| 7-generation founder bottleneck exact Ne | 23.914 | Proportional Ne/Ng = 0.29 (vonHoldt 2008) |
| 7-generation heterozygosity retention | 0.863 | 86.3% matches empirical \>87% (vonHoldt 2024) |
| NRM F_ST under ESA connectivity (5.4 mig/gen) | 0.011 | Panmictic NRM metapopulation (vonHoldt 2010) |
| NRM F_ST under boundary harvest (0.4 mig/gen) | 0.178 | 16x rise in genetic differentiation |
| 40-yr PVA extinction (protected, with inbreeding) | 0.083 | 8.3% vs 0.0% without inbreeding |
| 40-yr PVA extinction (boundary harvest + vortex) | 0.908 | 90.8% vortex collapse (final F = 0.676) |
| Wolf -\> willow indirect GLV press sensitivity | 1.258 | Positive net trophic cascade in linearised web |
| 25-yr willow height: linear cascade (wolf only) | 2.32 | Escapes 2.0 m threshold (Ripple-Beschta) |
| 25-yr willow height: incised hysteresis (wolf only) | 0.278 | Trapped at 0.28 m grassland state (Hobbs 2024) |
| 25-yr willow height: hysteresis + BDA lift (0.80) | 3.026 | Escapes to 3.03 m willow-beaver wetland |

### Founder Bottleneck Genetics, NRM Connectivity, and Extinction-Vortex PVA

Using `EffectivePopulationSize`, the empirical 7-generation YNP census
trajectory ($[31, 98, 174, 136, 108, 99, 105]$ at 3.6 years per
generation) paired with $N_e / N_g = 0.29$
(vonHoldt et al. 2008) yields an exact
bottleneck effective size of $N_e = 23.9$ and a cumulative
heterozygosity retention of $86.3\%$—closely matching the empirical
$>87\%$ founder-genome retention documented after 25 years
(vonHoldt et al. 2024). In the 3-deme NRM
`StructuredPopulationSpec` (GYA, Central Idaho, NW Montana), reducing
effective immigration into Yellowstone from ESA-era levels
\[$5.4\text{ gen}^{-1}$; vonHoldt et al.
(2010)\] to heavy boundary-harvest levels ($0.4\text{ gen}^{-1}$) raises
genetic differentiation $F_{\mathrm{ST}}$ more than sixteen-fold, from
$0.011$ to $0.178$.

The pack-structured `PopulationViability` extinction-vortex analysis
(3.14 lethal equivalents acting on pup survival) underscores why
corridor connectivity is decisive: under park-scale protection, 40-year
quasi-extinction remains low ($8.3\%$ with inbreeding vs $0\%$ without).
Under heavy boundary harvest, however, genetic-demographic feedback
converts a $0\%$ baseline demographic risk into a **$90.8\%$
extinction-vortex collapse** (final mean inbreeding $F = 0.676$).
Periodic genetic rescue (4 migrants every 4 years) reverses that
collapse, cutting harvest-zone extinction from $95.8\%$ to $4.2\%$ and
reducing mean inbreeding by $0.546$.

``` julia
gen = res.stages.genetics
via = res.stages.viability

gens = collect(1:length(gen.ynp_census_7gen))
p1 = plot(gens, gen.ynp_census_7gen;
          label="YNP census (Nc)", color="#0072B2", lw=2.4, marker=:circle,
          xlabel="Generation (1995-2020, 3.6 yr/gen)", ylabel="Wolves (Nc and Ne)",
          title="7-gen founder bottleneck (ret. $(fmt(100*res.metrics[:founder_7gen_retention]; digits=1))%)",
          ylims=(0, 238), legend=:topright)
plot!(p1, gens, gen.ynp_ne_series;
      label="Effective size (Ne, exact = $(fmt(res.metrics[:founder_7gen_exact_ne]; digits=1)))",
      color="#009E73", lw=2.4, marker=:square)
annotate!(p1, 4.15, 70.0, text("NRM F_ST:\nESA (5.4/gen): $(fmt(res.metrics[:nrm_esa_fst]; digits=3))\nHarvest (0.4/gen): $(fmt(res.metrics[:nrm_harvest_fst]; digits=3))", 8, :left))

p2 = plot(via.vortex_protected.times, 100 .* via.vortex_protected.extinction_prob;
          label="Protected + vortex ($(fmt(100*via.vortex_protected.final_extinction_prob; digits=1))%)",
          color="#0072B2", lw=2.4, xlabel="Years", ylabel="Quasi-extinction probability (%)",
          title="Extinction vortex & genetic rescue",
          ylims=(-3, 108), legend=:topleft)
plot!(p2, via.vortex_harvest.times, 100 .* via.vortex_harvest.extinction_prob;
      label="Boundary harvest + vortex ($(fmt(100*via.vortex_harvest.final_extinction_prob; digits=1))%)",
      color="#D55E00", lw=2.5)
plot!(p2, via.genetic_rescue.times, 100 .* via.genetic_rescue.rescued.extinction_prob;
      label="Harvest + genetic rescue ($(fmt(100*via.genetic_rescue.rescued_extinction_prob; digits=1))%)",
      color="#009E73", lw=2.4, ls=:dash)

fig1 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, right_margin=4Plots.mm, bottom_margin=7Plots.mm, top_margin=3Plots.mm)
png_figure(fig1)
```

![](08_yellowstone_wolf_reintroduction_files/figure-commonmark/cell-5-output-1.png)

### Multi-Prey Food Web and Competing Linear Cascade vs Hydrological Hysteresis

In the 4-guild Yellowstone food web (`Salix` willows, elk, bison,
wolves; wolf trophic level $3.0$, ATN asymptotic resilience $0.039$),
the `CommunityMatrices` press-sensitivity matrix captures the asymmetric
multi-prey predation described by MacNulty et al. (2014): sustained wolf
pressure strongly depresses elk ($-2.376$), barely suppresses bison
($-0.114$), and exerts a positive indirect press sensitivity on riparian
willows ($+1.258$).

Yet linear food-web sensitivity misses the physical watershed lock-in
documented by Marshall et al. (2013) and Hobbs et al. (2024). Using
`DynamicalResilience`, we contrast the monostable linear cascade model
(Ripple and Beschta 2004, 2012) against the bistable incised-stream
hydrological-hysteresis model:

- **Under wolf reintroduction alone on an incised stream
  ($\text{BDA lift} = 0$):** The 1D potential landscape $U(W)$ exhibits
  **two stable attractors**—an incised, heavily browsed grassland well
  at $W = 0.278\text{ m}$ and a willow–beaver wetland well at
  $W = 2.457\text{ m}$—separated by an unstable saddle at
  $W = 0.719\text{ m}$ (potential barrier $0.0136$, Kramers
  noise-induced escape time $62.8\text{ yr}$). Starting from
  $W_0 = 0.35\text{ m}$, 25-year willow height stays trapped at
  $0.278\text{ m}$, whereas the linear Ripple–Beschta model predicts
  rapid escape to $2.320\text{ m}$.
- **Under natural-parameter continuation (`resilience_along`) along BDA
  hydrological lift ($0 \to 1$):** Raising incised water tables via
  beaver-dam analogues destroys the lower grassland attractor at a
  **fold bifurcation at $\text{BDA lift} = 0.1625$**. At
  $\text{BDA lift} = 0.80$, the potential becomes monostable ($1$
  attractor) and riparian willows recover rapidly to $3.026\text{ m}$,
  well above the $2.0\text{ m}$ winter browse-escape height (Marshall et
  al. 2013; Hobbs et al. 2024).

``` julia
hys = res.stages.hysteresis
pot_w = hys.potential_wolf_incised
pot_b = hys.potential_wolf_bda
cont = hys.bda_continuation

p1 = plot(pot_w.x, pot_w.U;
          label="Wolf only (incised: 2 attractors)", color="#D55E00", lw=2.5,
          xlabel="Riparian willow height W (m)", ylabel="Potential U(W)",
          title="Incised-stream potential landscape (Hobbs 2024)", legend=:topright)
plot!(p1, pot_b.x, pot_b.U;
      label="Wolf + BDA lift 0.80 (1 attractor)", color="#009E73", lw=2.5)
scatter!(p1, [a.x for a in pot_w.attractors], [a.U for a in pot_w.attractors];
         color="#D55E00", ms=6, label="Wolf-only attractors")
scatter!(p1, [s.x for s in pot_w.saddles], [s.U for s in pot_w.saddles];
         color="#D55E00", marker=:xcross, ms=7, lw=2, label="Saddle (0.72 m)")
vline!(p1, [2.0]; color="#4D4D4D", ls=:dot, lw=1.5, label="2.0 m escape height")

eq_w = [e[1] for e in cont.equilibrium]
stab_mask = cont.stable
# Compute the upper willow-beaver wetland stable branch across BDA lift in [0, 1]
hyst_b = res.stages.scenario.riparian_hysteresis_barrier
upper_w = Float64[]
for bda in cont.parameter
    c_lock = 0.22 * 0.55 + 0.72 * hyst_b * (1.0 - bda) + 0.22
    w = 3.0
    for _ in 1:400
        w = max(0.0, w + 0.05 * (0.08 + 1.05 * w * (1.0 - w / 3.4) - c_lock * w^2 / (0.1024 + w^2)))
    end
    push!(upper_w, w)
end

p2 = plot(cont.parameter[stab_mask], eq_w[stab_mask];
          label="Incised grassland branch", color="#D55E00", lw=2.8,
          xlabel="BDA hydrological restoration lift", ylabel="Equilibrium willow height (m)",
          title="Fold bifurcation at BDA lift = $(fmt(hys.fold_bda_threshold; digits=4))",
          xlims=(-0.02, 1.02), ylims=(0, 3.45), legend=:bottomright)
plot!(p2, cont.parameter, upper_w;
      label="Willow-beaver wetland branch", color="#009E73", lw=2.8)
vline!(p2, [hys.fold_bda_threshold]; color="#0072B2", ls=:dash, lw=2.0,
       label="Fold tipping point (0.1625)")
hline!(p2, [2.0]; color="#4D4D4D", ls=:dot, lw=1.5, label="2.0 m browse-escape threshold")

fig2 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=7Plots.mm, top_margin=3Plots.mm)
png_figure(fig2)
```

![](08_yellowstone_wolf_reintroduction_files/figure-commonmark/cell-6-output-1.png)

## Explicit Knowledge Gaps, Stackelberg Coexistence, and Value of Information

Five high- and medium-priority uncertainties govern long-term
Yellowstone wolf stewardship and the transferability of Yellowstone’s
lessons to new carnivore reintroductions.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `wolf_fear_vs_density_cascade` | `behavioral_cascade_weight` | `high` | Relative causal contribution of behaviourally mediated landscape of fear versus density-mediated elk reduction and multi-predator/climate drivers to woody plant recovery. | Determines whether maintaining wolf presence alone suffices to trigger rapid riparian recovery or whether deep ungulate density drops plus hydrological action are required. | Competing structural hypotheses (linear Ripple-Beschta vs bistable Hobbs-Marshall) evaluated via DecisionAnalysis evmi and EVPPI. | Paired GPS-collar predation-risk maps, elk fine-scale foraging telemetry, and replicated aspen and willow demography across wolf-density and snow-depth gradients. |
| `wolf_riparian_hysteresis` | `riparian_hysteresis_barrier` | `high` | Degree of irreversibility (hysteresis) of incised-stream elk-grassland states and minimum beaver-dam analogue effort needed to flip Northern Range watersheds back to willow-beaver wetlands. | If hysteresis locks incised channels below willow rooting water tables, wolf reintroduction alone cannot lift willows past 2 m — shifting optimal investment to concurrent hydrological restoration. | DynamicalResilience 1D potential landscape (potential_1d), fold-bifurcation continuation (resilience_along), and Kramers escape times across barrier strengths. | Watershed-scale BACI deployment of beaver-dam analogues and translocated beavers tracking piezometric water tables, willow height past 2 m, and channel aggradation over 10-20 years. |
| `wolf_boundary_harvest_connectivity` | `matrix_harvest_gene_flow` | `high` | Long-term genetically effective gene flow (Ne\*m) into Yellowstone National Park across hunted and trapped state management zones in Montana, Wyoming, and Idaho. | Sharp drops in effective migrants (Ne\*m \< 1 gen^-1) raise F_ST and accelerate autozygosity (F_ROH), eroding 25-year founder-genome retention and increasing extinction-vortex risk. | EffectivePopulationSize 3-deme StructuredPopulationSpec (metapopulation_ne) and PopulationViability extinction_vortex_pva + genetic_rescue comparison. | Continuous whole-genome pedigree monitoring of YNP packs paired with cross-boundary dispersal telemetry and genetic assignment of harvested wolves in adjacent management units. |
| `wolf_bison_prey_switching` | `bison_switching_grazing_feedback` | `medium` | Long-term coupling between cooperative wolf pack size, bison hunting efficiency, and bison grazing/trampling maintenance of the alternative grassland state. | Expanding bison herds buffer wolf packs against elk declines while substituting for elk browsing/trampling to keep riparian sites below willow escape height. | 4-species FoodWebDynamics ATN and CommunityMatrices wolf-elk-bison-willow press-sensitivity matrix plus bison-feedback scenario axis. | Longitudinal pack-size-stratified winter kill-rate monitoring combined with bison-vs-elk selective exclosure trials along Northern Range streams. |
| `wolf_compensation_tolerance_gap` | `structural` | `high` | Whether ex-post livestock depredation compensation improves rancher tolerance and reduces retaliatory harvest pressure relative to proactive non-lethal coexistence deterrence. | Pure ex-post compensation fails to address surplus sheep-killing trauma and verification disputes, creating socio-ecological conflict that feeds back into state boundary harvest quotas. | SocioEcologicalGames StackelbergGame (HiGHS Strong Stackelberg Equilibrium) and BimatrixGame pure Nash analysis comparing compensation vs non-lethal coexistence subsidies. | Quasi-experimental evaluation of ranch-level non-lethal coexistence programmes versus compensation payouts measuring verified depredations and tolerance across Greater Yellowstone counties. |

All five gaps carry immediate management implications:

- **Fear versus density cascade (`wolf_fear_vs_density_cascade`) and
  riparian hysteresis (`wolf_riparian_hysteresis`):** Jointly define the
  structural policy split between Ripple and Beschta (2004) / Ripple and
  Beschta (2012) and Marshall et al. (2013) / Hobbs et al.
  (2024)—determining whether wolf reintroduction alone restores riparian
  woodlands or requires concurrent hydrological restoration.
- **Boundary-harvest gene flow (`wolf_boundary_harvest_connectivity`):**
  Determines whether YNP sustains the $>87\%$ founder-genome retention
  of its first 25 years (vonHoldt et
  al. 2024) or slides toward isolation
  ($F_{\mathrm{ST}} = 0.178$) and inbreeding depression.
- **Bison prey-switching and grazing feedback
  (`wolf_bison_prey_switching`):** Expanding bison populations (MacNulty
  et al. 2014; MacNulty et al. 2020) may substitute for elk browsing and
  trampling to keep riparian sites below the $2.0\text{ m}$ willow
  threshold (Hobbs et al. 2024).
- **Compensation versus non-lethal coexistence
  (`wolf_compensation_tolerance_gap`):** Governs rancher political
  backlash and boundary harvest pressure (Muhly and Musiani 2009; Nyhus
  et al. 2005).

### Agency–Rancher Stackelberg Coexistence Game

We model boundary governance using
`SocioEcologicalGames.StackelbergGame` (solved to exact Strong
Stackelberg Equilibrium via `HiGHS`) and `BimatrixGame`. When the
wildlife agency offers only `:ex_post_compensation` (Nyhus et al. 2005)
or a `:boundary_harvest_buffer`, ranchers’ best response is
`:political_harvest_lobby` (rancher payoffs $64$ and $66$, restricting
agency payoffs to $38$ and $46$). By credibly committing to proactive
`:nonlethal_coexistence_subsidy` (range riders, fladry, and carcass
management), the agency flips ranchers’ unique best response to
`:cooperate_tolerance`—yielding both the Strong Stackelberg Equilibrium
and the unique pure Nash equilibrium at agency payoff $84.0$, rancher
payoff $76.0$, and joint welfare $160.0$.

### Multi-Model Structural Decision Analysis and Value of Information

Across the 8-state decision table crossing competing cascade models
(linear Ripple–Beschta at prior weight $0.40$ vs Hobbs–Marshall
hydrological hysteresis at $0.60$), NRM gene-flow regime, and bison
grazing feedback, optimal strategy flips completely across the two
ecological hypotheses:

``` julia
dec = res.stages.decision
voi = res.voi_summary
pt = dec.problem.payoff
st = pt.states

action_labels = ["Wolf protection only", "Boundary harvest + comp.",
                 "Non-lethal + corridors", "Wolf + BDA hydrology"]

rows_d8 = []
for (i, (a, lbl)) in enumerate(zip(pt.actions, action_labels))
    lin_vals = [pt.Q[i, j] for j in eachindex(st) if startswith(String(st[j]), "linear")]
    hys_vals = [pt.Q[i, j] for j in eachindex(st) if startswith(String(st[j]), "hyst")]
    push!(rows_d8, [lbl, sum(lin_vals)/length(lin_vals), sum(hys_vals)/length(hys_vals),
                    dec.meu.scores[i], dec.minimax_regret.scores[i]])
end

md_table(
    ["Management strategy", "Mean payoff (Linear cascade)", "Mean payoff (Hysteresis)", "MEU (60/40 prior)", "Minimax Regret"],
    rows_d8;
    digits=2,
)
```

| Management strategy | Mean payoff (Linear cascade) | Mean payoff (Hysteresis) | MEU (60/40 prior) | Minimax Regret |
|:---|---:|---:|---:|---:|
| Wolf protection only | 53.92 | 8.77 | 26.66 | 59.94 |
| Boundary harvest + comp. | 31.35 | 4.87 | 15.17 | 65.07 |
| Non-lethal + corridors | 55.55 | 9.4 | 27.83 | 57.96 |
| Wolf + BDA hydrology | 38.04 | 67.21 | 55.51 | 17.51 |

Under the linear Ripple–Beschta hypothesis,
`:nonlethal_corridor_protection` leads ($55.55$ vs $38.04$ for BDA
restoration, avoiding unnecessary engineering costs). Under
Hobbs–Marshall hydrological hysteresis,
`:wolf_plus_bda_hydrological_restoration` dominates overwhelmingly
($67.21$ vs $9.40$). Under the 60/40 post-Hobbs (2024) prior,
`:wolf_plus_bda_hydrological_restoration` wins both **Max Expected
Utility** ($55.51$) and **Minimax Regret** ($17.51$).

The resulting value-of-information decomposition (Canessa et al. 2015)
is razor-sharp: total $\mathrm{EVPI} = 7.00$, structural **EVMI**
contrasting linear cascade vs hydrological hysteresis equals $7.00$, and
$\mathrm{EVPPI}_{\text{cascade vs hysteresis}} = 7.00$, while gene flow
and bison feedback alone have $\mathrm{EVPPI} = 0.00$. In other words,
**100% of the decision-relevant value of information lies in testing
whether incised-stream hydrology blocks willow escape**. Consequently, a
**BACI piezometer and beaver-dam analogue pilot** delivers
$\mathrm{EVSI} = 2.83$, whereas additional **winter wolf-density and
bison-kill surveys** yield $\mathrm{EVSI} = 0.00$ for the riparian
investment decision.

``` julia
lin_means = [r[2] for r in rows_d8]
hys_means = [r[3] for r in rows_d8]
x_a = collect(1:4)
w_a = 0.34
short_a = ["Wolf\nonly", "Harvest +\ncomp.", "Non-lethal\ncorridors", "Wolf +\nBDA hydro."]

p1 = bar(x_a .- w_a/2, lin_means; bar_width=w_a, label="Linear cascade (Ripple-Beschta)",
         color="#56B4E9", xticks=(x_a, short_a), ylabel="Mean strategy payoff",
         title="Structural policy crossover across hypotheses", ylims=(0, 78), legend=:topleft)
bar!(p1, x_a .+ w_a/2, hys_means; bar_width=w_a, label="Hydrological hysteresis (Hobbs 2024)",
     color="#009E73")
for i in 1:4
    annotate!(p1, x_a[i] - w_a/2, lin_means[i] + 2.2, text(fmt(lin_means[i]; digits=1), 8, :center))
    annotate!(p1, x_a[i] + w_a/2, hys_means[i] + 2.2, text(fmt(hys_means[i]; digits=1), 8, :center))
end

voi_labs = ["EVPI", "EVMI\nlin. vs hyst.", "EVPPI\ngene flow", "EVSI\nBDA pilot", "EVSI\nwolf census"]
voi_v = [voi[:evpi], voi[:evmi_cascade_vs_hysteresis], max(0.0, voi[:evppi_gene_flow]),
         voi[:evsi_hydro_pilot], voi[:evsi_wolf_census]]
voi_c = ["#333333", "#0072B2", "#999999", "#009E73", "#D55E00"]

p2 = bar(1:length(voi_v), voi_v;
         xticks=(1:length(voi_v), voi_labs), color=voi_c, legend=false,
         ylabel="Value of information (payoff units)",
         title="VOI: hydrological BDA pilot vs wolf census",
         ylims=(0, 8.2), bar_width=0.58, xtickfontsize=8)
for (i, v) in enumerate(voi_v)
    annotate!(p2, i, v + 0.26, text(string(round(v; digits=2)), 8, :center))
end

fig3 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=8Plots.mm, top_margin=3Plots.mm)
png_figure(fig3)
```

![](08_yellowstone_wolf_reintroduction_files/figure-commonmark/cell-9-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-BangsFritts1996" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bangs, Edward E., and Steven H. Fritts. 1996. “Reintroducing the Gray Wolf to Central Idaho and Yellowstone National Park.” *Wildlife Society Bulletin* 24 (3): 402–13.

```@raw html
</div>
```

```@raw html
<div id="ref-Canessa2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Canessa, Stefano, Gurutzeta Guillera-Arroita, José J. Lahoz-Monfort, et al. 2015. “When Do We Need More Data? A Primer on Calculating the Value of Information for Applied Ecologists.” *Methods in Ecology and Evolution* 6 (10): 1219–28. <https://doi.org/10.1111/2041-210X.12423>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hobbs2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hobbs, N. Thompson, Danielle B. Johnston, Kristin N. Marshall, Evan C. Wolf, and David J. Cooper. 2024. “Does Restoring Apex Predators to Food Webs Restore Ecosystems? Large Carnivores in Yellowstone as a Model System.” *Ecological Monographs* 94 (2): e1598. <https://doi.org/10.1002/ecm.1598>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kauffman2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kauffman, Matthew J., Jedediah F. Brodie, and Erik S. Jules. 2010. “Are Wolves Saving Yellowstone’s Aspen? A Landscape-Level Test of a Behaviorally Mediated Trophic Cascade.” *Ecology* 91 (9): 2742–55. <https://doi.org/10.1890/09-1949.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-MacNulty2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

MacNulty, D. R., D. R. Stahler, T. Wyman, et al. 2020. “Population Dynamics of Northern Yellowstone Elk After Wolf Reintroduction.” In *Yellowstone Wolves: Science and Discovery in the World’s First National Park*, edited by Douglas W. Smith, Daniel R. Stahler, and Daniel R. MacNulty. University of Chicago Press. <https://doi.org/10.7208/chicago/9780226728483.001.0001>.

```@raw html
</div>
```

```@raw html
<div id="ref-MacNulty2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

MacNulty, Daniel R., Aimee Tallian, Daniel R. Stahler, and Douglas W. Smith. 2014. “Influence of Group Size on the Success of Wolves Hunting Bison.” *PLoS ONE* 9 (11): e112884. <https://doi.org/10.1371/journal.pone.0112884>.

```@raw html
</div>
```

```@raw html
<div id="ref-Marshall2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Marshall, Kristin N., N. Thompson Hobbs, and David J. Cooper. 2013. “Stream Hydrology Limits Recovery of Riparian Ecosystems After Wolf Reintroduction.” *Proceedings of the Royal Society B: Biological Sciences* 280 (1756): 20122977. <https://doi.org/10.1098/rspb.2012.2977>.

```@raw html
</div>
```

```@raw html
<div id="ref-MuhlyMusiani2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Muhly, Tyler B., and Marco Musiani. 2009. “Livestock Depredation by Wolves and the Ranching Economy in the Northwestern U.S.” *Ecological Economics* 68 (8–9): 2439–50. <https://doi.org/10.1016/j.ecolecon.2009.04.008>.

```@raw html
</div>
```

```@raw html
<div id="ref-Nyhus2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Nyhus, Philip J., Steven A. Osofsky, Paul Ferraro, Francine Madden, and Hank Fischer. 2005. “Bearing the Costs of Human–Wildlife Conflict: The Challenges of Compensation Schemes.” In *People and Wildlife: Conflict or Coexistence?*, edited by Rosie Woodroffe, Simon Thirgood, and Alan Rabinowitz. Conservation Biology 9. Cambridge University Press. <https://doi.org/10.1017/CBO9780511614774.008>.

```@raw html
</div>
```

```@raw html
<div id="ref-RippleBeschta2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ripple, William J., and Robert L. Beschta. 2004. “Wolves and the Ecology of Fear: Can Predation Risk Structure Ecosystems?” *BioScience* 54 (8): 755–66. [https://doi.org/10.1641/0006-3568(2004)054\[0755:WATEOF\]2.0.CO;2](https://doi.org/10.1641/0006-3568(2004)054[0755:WATEOF]2.0.CO;2).

```@raw html
</div>
```

```@raw html
<div id="ref-RippleBeschta2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ripple, William J., and Robert L. Beschta. 2012. “Trophic Cascades in Yellowstone: The First 15 Years After Wolf Reintroduction.” *Biological Conservation* 145 (1): 205–13. <https://doi.org/10.1016/j.biocon.2011.11.005>.

```@raw html
</div>
```

```@raw html
<div id="ref-Smith2003" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Smith, Douglas W., Rolf O. Peterson, and Douglas B. Houston. 2003. “Yellowstone After Wolves.” *BioScience* 53 (4): 330–40. [https://doi.org/10.1641/0006-3568(2003)053\[0330:YAW\]2.0.CO;2](https://doi.org/10.1641/0006-3568(2003)053[0330:YAW]2.0.CO;2).

```@raw html
</div>
```

```@raw html
<div id="ref-Smith2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Smith, Douglas W., Daniel R. Stahler, and Daniel R. MacNulty, eds. 2020. *Yellowstone Wolves: Science and Discovery in the World’s First National Park*. University of Chicago Press. <https://doi.org/10.7208/chicago/9780226728483.001.0001>.

```@raw html
</div>
```

```@raw html
<div id="ref-vonHoldt2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

vonHoldt, Bridgett M., Alexandra L. DeCandia, Kira A. Cassidy, et al. 2024. “Patterns of Reproduction and Autozygosity Distinguish the Breeding from Nonbreeding Gray Wolves of Yellowstone National Park.” *Journal of Heredity* 115 (4): 327–38. <https://doi.org/10.1093/jhered/esad062>.

```@raw html
</div>
```

```@raw html
<div id="ref-vonHoldt2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

vonHoldt, Bridgett M., Daniel R. Stahler, Edward E. Bangs, et al. 2010. “A Novel Assessment of Population Structure and Gene Flow in Grey Wolf Populations of the Northern Rocky Mountains of the United States.” *Molecular Ecology* 19 (20): 4412–27. <https://doi.org/10.1111/j.1365-294X.2010.04769.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-vonHoldt2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

vonHoldt, Bridgett M., Daniel R. Stahler, Douglas W. Smith, Dent A. Earl, John P. Pollinger, and Robert K. Wayne. 2008. “The Genealogy and Genetic Viability of Reintroduced Yellowstone Grey Wolves.” *Molecular Ecology* 17 (1): 252–74. <https://doi.org/10.1111/j.1365-294X.2007.03468.x>.

```@raw html
</div>
```

```@raw html
</div>
```
