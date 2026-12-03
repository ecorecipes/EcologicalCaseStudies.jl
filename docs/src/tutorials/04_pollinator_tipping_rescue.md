# Pollinator-Network Tipping, Viral Spillover, Haplodiploid Extinction Vortices and Evolutionary Rescue
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Mutualistic Network Topology, Hysteretic Tipping, and DWV–DIP
    Co-Infection](#mutualistic-network-topology-hysteretic-tipping-and-dwvdip-co-infection)
  - [Haplodiploid CSD Vortex, ARIA HLA Evolutionary Rescue, and
    Objective
    Inversion](#haplodiploid-csd-vortex-aria-hla-evolutionary-rescue-and-objective-inversion)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
- [References](#references)

## Ecological Context and Management Problem

Temperate agricultural plant–pollinator communities across the United
Kingdom and Western Europe face compounding pressures from floral
habitat loss, agrochemical exposure, and emerging viral spillover
(Goulson et al. 2015; Botías et al. 2021). Empirical mutualistic webs
are typically strongly nested (Bastolla et al. 2009), an architecture
that confers apparent tolerance to random species removals under static
topology (Memmott et al. 2004) while simultaneously generating abrupt,
community-wide fold-bifurcation collapses with severe recovery
hysteresis once press pollinator mortality exceeds a critical tipping
threshold (Lever et al. 2014; Rohr et al. 2014).

Wild bumblebees (*Bombus* spp.) sit at the centre of three interacting
decline mechanisms:

1.  **Agrochemical and multi-stressor colony impairment.**
    Field-realistic exposure to neonicotinoids such as thiamethoxam
    reduces *Bombus terrestris* queen colony initiation by $26\%$ (Baron
    et al. 2017), interacting synergistically with floral dearth and
    parasite burden (Goulson et al. 2015; Botías et al. 2021).
2.  **Viral spillover from managed *Apis mellifera*.** Across 26 Great
    Britain field sites, Fürst et al. (2014) documented $36\%$ Deformed
    Wing Virus (DWV) prevalence in managed honeybees (*A. mellifera*)
    and $11\%$ prevalence in sympatric wild *Bombus*, with experimental
    oral DWV inoculation shortening *B. terrestris* worker lifespan by
    $6\,\mathrm{days}$ in a 21-day assay (with higher virulence
    documented for emerging DWV-B relative to DWV-A; McMahon et al.
    (2016); Wilfert et al. (2016)). While field correlations link wild
    bumblebee DWV prevalence to nearby apiaries and shared floral
    foraging (Fürst et al. 2014; Manley et al. 2015, 2019; Alger et al.
    2019), a reverse-genetic inoculation study by Gusachenko et
    al. (2020) found no efficient oral acquisition from shared flowers
    in healthy *B. terrestris*, leaving the dominant spillover route a
    genuine structural dispute.
3.  **Haplodiploid complementary-sex-determination (CSD) extinction
    vortices.** Fragmented UK bumblebees such as the shrill carder bee
    (*Bombus sylvarum*) exhibit critically low effective population
    sizes of $N_e = 21\text{--}72$ (Ellis et al. 2006), while male
    flight ranges of $2.6\text{--}9.9\,\mathrm{km}$ govern regional gene
    flow (Kraus et al. 2009). Because bees are haplodiploid with
    single-locus CSD, declining $N_e$ directly elevates matched matings
    that produce sterile diploid males, accelerating demographic
    collapse via the diploid-male extinction vortex (Zayed and Packer
    2005; Zayed 2009) and constraining quantitative-genetic evolutionary
    rescue when environmental shifts outpace the critical rate
    $k_c \approx 0.10\text{--}0.20$ phenotypic standard deviations per
    generation (Gomulkiewicz and Holt 1995; Bürger and Lynch 1995).

Against this backdrop, two prospective **ARIA TA1** research programmes
are investigating contained biological resilience technologies alongside
landscape restoration:

- The **ARIA TA1 HLA consortium** (*HIVE* and *LEAP*, led by Mark Hanson
  at Exeter, Luke Alphey at York, and Bartek Troczka at Exeter) is
  investigating antimicrobial-peptide immune variants (Hanson and
  Lemaitre 2020) and P450 (`CYP9Q3`/`CYP9Q4`, which drive
  $>1{,}000$-fold neonicotinoid sensitivity differences;
  Manjon et al. (2018)) or sodium-channel
  insecticide-resistance alleles — approaches whose field viability
  hinges on unmeasured per-generation selective fitness costs in
  stressor-free years (Kliot and Ghanim 2012).
- The **ARIA TA1 viral resilience project** (led by Marco Archetti at
  Penn State, Mark Brown at Cambridge, and Eugene Ryabov at the James
  Hutton Institute) is designing transmissible defective interfering
  particles (DIPs) to suppress DWV replication (Vignuzzi and López 2019;
  Rast et al. 2016; Nuismer and Bull 2020; Chaturvedi et al. 2021) — an
  intervention where wild horizontal carriage is simultaneously the
  efficacy mechanism and a biosafety containment hazard.

Both ARIA programmes operate strictly under laboratory and contained
flight-arena protocols with **no environmental release**. Furthermore,
managed *A. mellifera* act simultaneously as a DWV reservoir and as a
partial crop pollinator that cannot fully substitute for wild *Bombus*
on deep corollas or cool, wet days (Goulson et al. 2015). In this
vignette we run the six-package Case Study 04 benchmark
(`BipartiteEcologicalNetworks.jl`, `WildlifeEpidemiology.jl`,
`EffectivePopulationSize.jl`, `PopulationViability.jl`,
`DynamicalResilience.jl`, and `DecisionAnalysis.jl`) to quantify
hysteretic network tipping, DWV–DIP co-infection dynamics, haplodiploid
evolutionary rescue, dual-objective Pareto trade-offs between wild
*Bombus* persistence and agricultural pollination service, and the value
of contained pre-release screening.

## Evidence Base and Parameter Provenance

All 13 parameters in `pollinator_tipping_spec()` are verified against
primary studies, meta-analyses, or explicit `:knowledge_gap` scoping
intervals.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = pollinator_tipping_spec()
prov = verify_provenance(spec)
md_table(["Provenance metric", "Value"],
         [["Case study identifier", spec.id],
          ["ARIA programme linkages", "ARIA TA1 HLA (HIVE/LEAP) & Archetti DWV DIPs (contained R&D)"],
          ["Registered parameters", prov.n_parameters],
          ["Empirical parameters", prov.grade_counts[:empirical]],
          ["Meta-analysis parameters", prov.grade_counts[:meta_analysis]],
          ["Explicit knowledge-gap parameters", prov.grade_counts[:knowledge_gap]],
          ["Documented knowledge gaps (incl. structural)", prov.n_gaps]];
         digits=0)
```

| Provenance metric | Value |
|:---|---:|
| Case study identifier | `pollinator_tipping` |
| ARIA programme linkages | ARIA TA1 HLA (HIVE/LEAP) & Archetti DWV DIPs (contained R&D) |
| Registered parameters | 13 |
| Empirical parameters | 6 |
| Meta-analysis parameters | 3 |
| Explicit knowledge-gap parameters | 4 |
| Documented knowledge gaps (incl. structural) | 5 |

``` julia
println(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Holling type-II mutualistic saturation handling time (h)** (`mutualism_handling_time`) | 0.25 \[0.1, 0.4\] | time units | `:meta_analysis` | Empirical plant-pollinator mutualistic networks — Lever et al. (2014) benchmark handling time H = 0.25 in the saturating Bastolla et al. (2009) ODE framework; range 0.10-0.40 spans standard BipartiteEcologicalNetworks.jl calibrations. | (Bastolla et al. 2009; Lever et al. 2014) |
| **Degree-strength mutualistic trade-off exponent (delta)** (`mutualism_degree_tradeoff`) | 0.5 \[0.0, 1.0\] | dimensionless | `:meta_analysis` | Global empirical plant-pollinator networks — Rohr, Saavedra & Bascompte (2014) scale per-link mutualism as gamma_0 W_ij / k_i^delta, with delta = 0.5 separating weak (\<0.5) and strong (\>0.5) generalism-strength trade-off regimes governing feasibility domains. | (Rohr et al. 2014) |
| **Field prevalence of Deformed Wing Virus (DWV) in managed UK honeybees** (`dwv_prevalence_apis_uk`) | 0.36 \[0.2, 0.65\] | fraction | `:empirical` | Managed Apis mellifera across 26 Great Britain sites — Furst et al. (2014) measured 36% DWV prevalence in UK A. mellifera; prevalence reaches higher levels in Varroa-infested apiaries dominated by virulent DWV-B (Wilfert et al. 2016; Manley et al. 2019). | (Fürst et al. 2014; Wilfert et al. 2016; Manley et al. 2019) |
| **Field prevalence of DWV in sympatric wild UK bumblebees** (`dwv_prevalence_bombus_uk`) | 0.11 \[0.03, 0.25\] | fraction | `:empirical` | Wild Bombus spp. across 26 Great Britain sites — Furst et al. (2014) recorded 11% DWV prevalence in wild British bumblebees, positively linked to local Apis prevalence (also supported near apiaries by Alger et al. 2019 and Manley et al. 2019). | (Fürst et al. 2014; Alger et al. 2019; Manley et al. 2019, 2015) |
| **Reduction in mean Bombus terrestris worker survival following DWV infection** (`dwv_bombus_longevity_loss`) | 6.0 \[3.0, 9.0\] | days | `:empirical` | Bombus terrestris experimental DWV inoculation (21-day assay) — Furst et al. (2014) found oral DWV infection reduced mean B. terrestris worker lifespan by 6 days over a 21-day trial; range spans genotype virulence differences between DWV-A and elevated-virulence DWV-B (McMahon et al. 2016). | (Fürst et al. 2014; McMahon et al. 2016) |
| **Fractional reduction in Bombus queen colony initiation under field-realistic neonicotinoid exposure** (`neonicotinoid_initiation_reduction`) | 0.26 \[0.1, 0.45\] | fraction | `:empirical` | Bombus terrestris queens exposed to field-realistic thiamethoxam — Baron et al. (2017) measured a 26% reduction in queen egg-laying / colony initiation under field-realistic thiamethoxam, interacting synergistically with parasite and floral-dearth stressors (Goulson et al. 2015; Botias et al. 2021). | (Baron et al. 2017; Goulson et al. 2015; Botías et al. 2021) |
| **Effective population size (N_e) of a threatened bumblebee in fragmented UK landscapes** (`bombus_fragmented_ne`) | 45.0 \[21.0, 72.0\] | individuals | `:empirical` | Shrill carder bee (Bombus sylvarum), UK fragmented populations — Ellis et al. (2006) estimated critically low N_e = 21-72 across fragmented UK B. sylvarum populations, exposing haplodiploid populations with single-locus complementary sex determination to sterile diploid male production and the diploid-male extinction vortex (Zayed & Packer 2005; Zayed 2009). | (Ellis et al. 2006; Zayed 2009; Zayed and Packer 2005) |
| **Male dispersal distance setting genetic neighbourhood and allele spread scale** (`bombus_male_flight_range`) | 6.2 \[2.6, 9.9\] | km | `:empirical` | Bombus terrestris male flight distances — Kraus et al. (2009) measured male B. terrestris flight distances of 2.6-9.9 km, exceeding worker foraging ranges and setting the spatial scale of gene flow and non-target introgression for engineered alleles. | (Kraus et al. 2009) |
| **Critical rate of continuous environmental shift for quantitative-genetic evolutionary tracking (k_c)** (`evo_rescue_critical_rate`) | 0.1 \[0.05, 0.2\] | phenotypic SD/gen | `:meta_analysis` | Quantitative-genetic moving-optimum evolutionary rescue theory — Burger & Lynch (1995) showed populations generally fail to track continuous phenotypic-optimum shifts exceeding ~0.10-0.20 phenotypic standard deviations per generation; abrupt shifts also require staying above critical demographic size N_c (Gomulkiewicz & Holt 1995). | (Bürger and Lynch 1995; Gomulkiewicz and Holt 1995) |
| **Untreated nestmate carriage fraction of transmissible defective interfering particles (DIPs) in wild Bombus** (`dip_wild_transmission_persistence`) | 0.35 \[0.05, 0.9\] | fraction | `:knowledge_gap` | Wild Bombus colonies (unmeasured — no published bee DIP study) — Genuine empirical gap: DIP proof-of-concept comes from non-bee viral systems (e.g., SARS-CoV-2 TIPs, Chaturvedi et al. 2021); ARIA TA1 targets \>=90% untreated nestmate carriage and \>=10x titre drop in contained arenas, but in-wild transmission/persistence is unknown. Scoping interval. | (Vignuzzi and López 2019; Chaturvedi et al. 2021; Rast et al. 2016; Nuismer and Bull 2020) |
| **Per-passage probability of DWV recombination, escape, or virulence escalation under DIP selection** (`dip_virulence_evolution_risk`) | 0.1 \[0.0, 0.35\] | probability/passage | `:knowledge_gap` | DWV-DIP co-replication in Bombus and sympatric bees (unmeasured) — Genuine biosafety/evolutionary gap: although Rast et al. (2016) argue conflicting selection pressures constrain viral escape in theory, empirical passage-chain recombination and virulence-shift probabilities in bee RNA viruses remain unmeasured. Scoping interval. | (Rast et al. 2016; Vignuzzi and López 2019; Nuismer and Bull 2020) |
| **Per-generation baseline fitness cost (s) of engineered immune or insecticide-resistance alleles in stressor-free years** (`engineered_allele_fitness_cost`) | 0.12 \[0.02, 0.35\] | selective cost | `:knowledge_gap` | Wild Bombus carrying HIVE AMP or LEAP P450/sodium-channel edits (unmeasured) — Genuine empirical gap: Manjon et al. (2018) showed \>1,000-fold P450 (CYP9Q3/CYP9Q4) sensitivity differences across neonicotinoids, and Kliot & Ghanim (2012) / Hanson & Lemaitre (2020) document widespread resistance and AMP trade-offs in other insects, but per-generation colony fitness cost in wild Bombus is unmeasured. Scoping interval. | (Kliot and Ghanim 2012; Hanson and Lemaitre 2020; Manjon et al. 2018) |
| **Fraction of lost plant-pollinator links successfully rewired as specialist/generalist partners decline** (`network_rewiring_rate`) | 0.2 \[0.0, 0.6\] | fraction | `:knowledge_gap` | Temperate plant-pollinator communities approaching tipping points (unmeasured) — Genuine community-ecology gap: static topology models predict linear tolerance to random loss (Memmott et al. 2004) but abrupt hysteretic collapse under press mortality (Lever et al. 2014); real-world behavioural rewiring rates near fold bifurcations remain empirically unquantified. Scoping interval. | (Memmott et al. 2004; Lever et al. 2014; Rohr et al. 2014) |

Two methodological caveats frame interpretation. First, mutualistic ODE
parameters ($h = 0.25$, $\delta = 0.50$, $\gamma_0 = 0.72$; Bastolla et
al. (2009); Rohr et al. (2014); Lever et al. (2014)) are dimensionless
phenomenological couplings linked explicitly to empirical *Bombus*
mortality rates (`6-day` DWV longevity loss and `26%` neonicotinoid
initiation loss) inside the downstream epidemiological and demographic
modules. Second, standard diploid $N_e$ equations overstate bumblebee
genetic viability; we therefore compute exact haplodiploid
$N_e = 9 N_f N_m / (4 N_f + 2 N_m)$ (Zayed and Packer 2005) and
propagate single-locus CSD sterile diploid-male production directly into
the moving-optimum population viability model.

## Multi-Package Mechanistic Analysis

We execute the deterministic seeded pipeline
`run_pollinator_tipping(seed=2026)` across all five integrated stages.

``` julia
res = run_pollinator_tipping(seed=2026)
m = res.metrics
st = res.stages
println("Recommended strategy (Wild Bombus MEU): ", res.recommended_action)
println("Recommended strategy (Pollination Service MEU): ",
        st.decision.meu_service.chosen[1])
```

    Recommended strategy (Wild Bombus MEU): integrated_habitat_and_biosecurity
    Recommended strategy (Pollination Service MEU): floral_habitat_restoration

### Mutualistic Network Topology, Hysteretic Tipping, and DWV–DIP Co-Infection

The empirical pollination web (`:weboflife_pollination`, $10$ plant
species $\times 12$ pollinator species) is strongly nested
($\mathrm{NODF} = 87.69$, $\mathrm{WNODF} = 86.85$), generalist
($H_2' = 0.049$), and weakly modular ($Q_B = 0.081$). Under the
saturating Holling type-II mutualistic ODE ($h = 0.25$,
$\delta = 0.50$), the baseline community is asymptotically stable
(`AsymptoticResilience` $= 0.110$, non-reactive `TransientReactivity`
$= -0.104$, structural stability feasibility volume $\Omega = 0.419$,
normalised recovery debt $0.020$). Yet forward–backward continuation
under rising press pollinator mortality $d_A \in [0, 1.5]$ confirms the
Lever et al. (2014) tipping pathology: the baseline network collapses at
$d_{\mathrm{crit}} = 1.0625$ and exhibits substantial hysteresis
(`hysteresis_area = 1.785`), requiring stressors to be wound back well
below the collapse point before recovery occurs.

Applying `PollinatorHabitatRestoration` raises the collapse threshold to
$1.300$ and shrinks hysteresis area by $74.0\%$ down to $0.464$, while
`PesticideReduction` extends the collapse threshold further to $1.375$.
Notably, ramping mortality stochastically toward the baseline fold
produces weak or slightly negative aggregate early-warning signals
across total pollinator abundance ($\tau_{\mathrm{AC1}} = +0.026$,
$\tau_{\mathrm{Var}} = -0.113$) — demonstrating how generalist buffering
in highly nested webs can mask statistical critical slowing down prior
to abrupt community collapse.

In the epidemiological stage (`WildlifeEpidemiology.jl`), both competing
DWV spillover structures sustain endemic infection across managed *Apis*
($N_0 = 400$) and wild *Bombus* ($N_0 = 120$): the
floral-spillover-dominant hypothesis yields $R_0 = 2.157$ and $19.3\%$
90-day wild *Bombus* DWV prevalence, while the direct/co-infection-gated
hypothesis (Gusachenko et al. 2020) yields $R_0 = 1.895$ and $20.4\%$
prevalence. Inside the DWV–DIP co-infection interference model
(`CoinfectionModel`), unmitigated DWV reaches $56.2\%$ wild *Bombus*
prevalence at day 90; introducing baseline Archetti transmissible DIPs
(carriage $0.35$, per-passage escape risk $0.10$) achieves an invasion
reproduction number of $R_{0,\mathrm{inv}} = 2.259 > 1$ into endemic DWV
and suppresses 90-day DWV prevalence by $87.3\%$ down to $7.1\%$.

``` julia
md_table(["Network / epidemiological metric", "Baseline / unmitigated", "Mitigated / alternative"],
         [["Collapse threshold d_crit (base vs habitat / pesticide)", m[:tipping_collapse_base],
           "$(round(m[:tipping_collapse_habitat]; digits=2)) / $(round(m[:tipping_collapse_pesticide]; digits=3))"],
          ["Hysteresis loop area (base vs habitat restoration)", m[:tipping_hysteresis_area_base],
           m[:tipping_hysteresis_area_habitat]],
          ["DWV multi-host R0 (floral vs direct/co-infection route)", m[:dwv_r0_floral],
           m[:dwv_r0_direct]],
          ["90-day Bombus DWV prev. (floral vs direct route, %)",
           100.0 * m[:dwv_bombus_prev_floral], 100.0 * m[:dwv_bombus_prev_direct]],
          ["90-day Bombus DWV prev. (DWV only vs baseline DIP, %)",
           100.0 * m[:dwv_only_prev_end], 100.0 * m[:dip_suppressed_dwv_prev]],
          ["DIP invasion R0 into endemic DWV", "-", m[:dip_invasion_r0]]];
         digits=3)
```

| Network / epidemiological metric | Baseline / unmitigated | Mitigated / alternative |
|:---|---:|---:|
| Collapse threshold d_crit (base vs habitat / pesticide) | 1.062 | 1.3 / 1.375 |
| Hysteresis loop area (base vs habitat restoration) | 1.785 | 0.464 |
| DWV multi-host R0 (floral vs direct/co-infection route) | 2.157 | 1.895 |
| 90-day Bombus DWV prev. (floral vs direct route, %) | 19.26 | 20.443 |
| 90-day Bombus DWV prev. (DWV only vs baseline DIP, %) | 56.181 | 7.123 |
| DIP invasion R0 into endemic DWV | \- | 2.259 |

``` julia
net_s = st.network
tb = net_s.tip_base
th = net_s.tip_hab

p1a = plot(tb.driver_values, tb.forward_animals; color=:crimson, linewidth=2.5,
           label="Baseline forward (collapse = 1.06)",
           xlabel="Pollinator mortality driver (d_A)",
           ylabel="Total equilibrium pollinator abundance",
           title="Hysteretic network collapse (Lever 2014)", ylims=(-0.4, 15.8),
           legend=:topright)
plot!(p1a, tb.driver_values, tb.backward_animals; color=:crimson, linestyle=:dash,
      linewidth=2.0, label="Baseline backward (hyst. = 1.78)")
plot!(p1a, th.driver_values, th.forward_animals; color=:forestgreen, linewidth=2.4,
      label="Habitat rest. forward (collapse = 1.30)")
plot!(p1a, th.driver_values, th.backward_animals; color=:forestgreen, linestyle=:dash,
      linewidth=2.0, label="Habitat rest. backward (hyst. = 0.46)")

epi = st.epidemiology
sim_only = epi.sim_dwv_only
sim_dip = epi.dip_base.sim

p1b = plot(sim_only.times, 100.0 .* sim_only.I1_total ./ sim_only.total_population;
           color=:crimson, linewidth=2.5, label="DWV only (end = 56.2%)",
           xlabel="Days", ylabel="Wild Bombus prevalence (%)",
           title="DWV suppression by transmissible DIPs", ylims=(0, 80),
           legend=:topleft)
plot!(p1b, sim_dip.times, 100.0 .* sim_dip.I1_total ./ sim_dip.total_population;
      color=:steelblue, linewidth=2.4, label="DWV under DIPs (end = 7.1%)")
plot!(p1b, sim_dip.times, 100.0 .* sim_dip.I2_total ./ sim_dip.total_population;
      color=:forestgreen, linestyle=:dash, linewidth=2.2,
      label="DIP carriage (inv. R0 = 2.26)")

fig1 = plot(p1a, p1b; layout=(1, 2), size=(890, 390), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=7)
png_figure(fig1)
```

![](04_pollinator_tipping_rescue_files/figure-commonmark/cell-6-output-1.png)

### Haplodiploid CSD Vortex, ARIA HLA Evolutionary Rescue, and Objective Inversion

With $N_f = 26$ founding queens and $N_m = 52$ males, naive diploid
Wright $N_e = 69.33$ overstates true haplodiploid $N_e = 58.50$ by
$18.5\%$. Following a six-generation neonicotinoid and DWV stressor
pulse, exact bottleneck $N_e$ falls to $35.07$ — squarely within the
$21\text{--}72$ range documented in fragmented UK *B. sylvarum* (Ellis
et al. 2006) — pushing single-locus CSD matched-mating sterile
diploid-male production to $10.7\%$ (Zayed and Packer 2005).

Propagating this diploid-male load into a 35-year moving-optimum
eco-evolutionary PVA (`PopulationViability.jl`, optimum shift
$0.135 > k_c = 0.10$; Bürger and Lynch (1995)) starkly separates
ecological relief from genetic engineering:

- **Wild-type *Bombus* (no intervention):** critical tracking speed
  $0.131$ falls below the moving-optimum shift, driving $0.0\%$ 35-year
  persistence.
- **Habitat and pesticide reduction:** lowers environmental lag and
  raises carrying capacity, achieving $100.0\%$ persistence.
- **ARIA HLA immune/resistance allele release:** elevates additive
  genetic variance and more than doubles critical tracking speed to
  $0.272$ (`EvolutionaryRescueResilience` benefit $= 0.863$ at baseline
  fitness cost $s = 0.12$). However, persistence exhibits a razor-edge
  cliff across the unmeasured selective cost $s$: $100.0\%$ persistence
  at low cost ($s = 0.03$), $81.3\%$ at baseline ($s = 0.12$), and total
  collapse to $0.0\%$ at high cost ($s = 0.32$), where per-generation
  genetic load compounds the diploid-male vortex!

Evaluating all six candidate strategies across **two distinct
objectives** in `DecisionAnalysis.jl` — focal wild *Bombus* persistence
versus total agricultural pollination service — uncovers an exact
**objective inversion** (`service_objective_differs = 1.0`):

- Under **wild *Bombus* persistence**,
  `:integrated_habitat_and_biosecurity` (which pairs floral restoration
  with apiary-density caps near sensitive wild-bee sites) wins
  ($E[U] = 63.00$, gaining $+73.85$ over no intervention), ahead of
  `:pesticide_reduction` ($59.71$) and `:floral_habitat_restoration`
  ($59.15$).
- Under **total agricultural pollination service**,
  `:floral_habitat_restoration` dominates ($E[U] = 96.65$), whereas
  capping managed honeybees under `:integrated_habitat_and_biosecurity`
  drops service score to $74.32$.
- Three non-biotechnology strategies form the expected-value **Pareto
  frontier**
  (`[:floral_habitat_restoration, :pesticide_reduction, :integrated_habitat_and_biosecurity]`);
  under current prior uncertainty, both `:dip_viral_suppression`
  ($51.66$ wild / $60.15$ service) and `:hla_immune_allele_release`
  ($29.96$ wild / $66.57$ service) are Pareto-dominated!

``` julia
gp = st.genetics_pva
p2a = plot(gp.sim_mo_hab.times, gp.sim_mo_hab.pva.mean_abundance;
           color=:forestgreen, linewidth=2.4, label="Habitat + pesticide (100% persist.)",
           xlabel="Years (generations)", ylabel="Mean Bombus queen abundance",
           title="Haplodiploid moving-optimum PVA & HLA cost cliff",
           ylims=(0, 365), legend=:topleft)
plot!(p2a, gp.sim_hla_low.times, gp.sim_hla_low.pva.mean_abundance;
      color=:steelblue, linewidth=2.3, label="HLA low cost s=0.03 (100%)")
plot!(p2a, gp.sim_mo_hla.times, gp.sim_mo_hla.pva.mean_abundance;
      color=:darkorange, linestyle=:dash, linewidth=2.2, label="HLA base cost s=0.12 (81%)")
plot!(p2a, gp.sim_hla_high.times, gp.sim_hla_high.pva.mean_abundance;
      color=:purple, linestyle=:dot, linewidth=2.2, label="HLA high cost s=0.32 (0%)")
plot!(p2a, gp.sim_mo_wild.times, gp.sim_mo_wild.pva.mean_abundance;
      color=:crimson, linewidth=2.4, label="Wild-type no action (0%)")
hline!(p2a, [14.0]; color=:black, linestyle=:dashdot, linewidth=1.3,
       label="Quasi-extinction (N = 14)")

dec = st.decision
u_bombus = dec.meu_bombus.scores
u_service = dec.meu_service.scores
act_short = ["No action", "Floral habitat", "Pesticide red.", "DIP suppression",
             "HLA alleles", "Habitat + biosec."]
is_pareto = [a in dec.pareto_res.chosen for a in dec.payoff_bombus.actions]
pt_cols = [p ? :forestgreen : :gray for p in is_pareto]

p2b = scatter(u_service, u_bombus; color=pt_cols, markersize=9, legend=false,
              xlabel="Expected pollination service utility",
              ylabel="Expected wild Bombus persistence utility",
              title="Dual-objective Pareto frontier (green = Pareto)",
              xlims=(50, 108), ylims=(-22, 78))
# Connect Pareto frontier in order of increasing service utility
p_idx = findall(is_pareto)
ord = sortperm(u_service[p_idx])
plot!(p2b, u_service[p_idx[ord]], u_bombus[p_idx[ord]]; color=:forestgreen,
      linestyle=:dash, linewidth=1.8, label="")
lab_off = [(0.0, 8.0), (-2.0, -9.0), (0.0, 8.0), (1.0, -9.0), (1.0, -9.0), (-4.0, 8.5)]
for i in 1:6
    annotate!(p2b, u_service[i] + lab_off[i][1], u_bombus[i] + lab_off[i][2],
              text(act_short[i], 8, :center))
end

fig2 = plot(p2a, p2b; layout=(1, 2), size=(900, 390), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=7)
png_figure(fig2)
```

![](04_pollinator_tipping_rescue_files/figure-commonmark/cell-7-output-1.png)

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Five explicit knowledge gaps — covering DIP wild carriage, DIP–DWV
virulence evolution, engineered HLA allele fitness cost, behavioural
network rewiring, and the structural floral-spillover controversy (Fürst
et al. 2014; Gusachenko et al. 2020) — are registered in
`pollinator_tipping_spec()`.

``` julia
println(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `gap_dip_wild_transmission` | `dip_wild_transmission_persistence` | `high` | In-wild horizontal transmission, colony persistence, and cross-species spread of engineered defective interfering particles (DIPs) against DWV in Bombus are unmeasured. | Onward transmission is simultaneously the mechanism (reaching undosed wild colonies) and the biosafety hazard (escape beyond target populations or into managed Apis); low carriage renders seeding ineffective whereas high uncontained spread triggers regulatory failure. | Two-way sensitivity sweep over \[0.05, 0.90\] in coupled WildlifeEpidemiology.jl + DecisionAnalysis.jl seeding-and-stopping model, computing EVPI and optimal containment thresholds. | Contained flight-arena serial-passage transmission trials across B. terrestris microcolonies and shared artificial flowers comparing oral feeding versus haemocoel delivery with quantitative RT-qPCR tracking. |
| `gap_dip_virulence_evolution` | `dip_virulence_evolution_risk` | `high` | Empirical rates of DWV-DIP recombination, escape-mutant emergence, and virulence evolution across serial bee passages are unknown. | Any shift toward higher DWV virulence during co-replication would reverse intervention utility and trigger mandatory programme pause and stopping rules. | Stochastic passage-chain risk term over \[0.0, 0.35\] per passage in DecisionAnalysis.jl, paired with EVSI of deep-sequencing surveillance between passages to derive optimal stopping rules. | Pre-registered multi-passage experimental evolution in contained Bombus arenas with whole-genome deep sequencing of viral mutant spectra, recombination breakpoints, and blinded worker-longevity virulence bioassays at every passage. |
| `gap_engineered_allele_fitness_cost` | `engineered_allele_fitness_cost` | `high` | Per-generation colony-level fitness trade-offs of HIVE antimicrobial-peptide variants or LEAP P450/sodium-channel resistance alleles in wild Bombus during stressor-free seasons are unmeasured. | Because genetic fitness costs are paid every generation while protection is realised only when pesticides or pathogens arrive, high s causes engineered alleles to be purged or depress colony founding and N_e, potentially worsening the diploid-male vortex. | Coupled eco-evolutionary moving-optimum and haplodiploid PVA sweep (EffectivePopulationSize.jl + PopulationViability.jl) over s in \[0.02, 0.35\] across stressor-incidence frequencies, comparing inheritable edits versus habitat and pesticide interventions. | Multi-generation semi-field cage trials comparing edited/introgressed versus wild-type Bombus queens under factorial stressor-present and stressor-absent regimes, measuring colony founding, worker output, gyne production, and overwinter survival. |
| `gap_network_rewiring_under_tipping` | `network_rewiring_rate` | `medium` | Real-world behavioural interaction rewiring rates by wild pollinators and plants as mutualistic networks approach fold-bifurcation tipping points are empirically unmeasured. | Higher rewiring expands the feasibility domain (Rohr et al. 2014) and delays abrupt collapse (Lever et al. 2014), shifting optimal conservation allocation between targeted focal-species rescue and landscape-scale floral-habitat restoration. | Sensitivity sweep over \[0.0, 0.60\] link rewiring in BipartiteEcologicalNetworks.jl forward-backward tipping continuation (pollinator_decline_tipping) and structural stability diagnostics. | Manipulative multi-season field exclusion and floral-addition experiments tracking individual pollinator diet shifts (pollen-load metabarcoding and visitation webs) across agricultural pesticide and habitat gradients. |
| `gap_floral_spillover_route_structure` | `structural` | `high` | Direct conflict in the primary literature over whether shared flowers constitute an efficient oral transmission route for DWV from managed Apis to healthy wild Bombus (field correlations in Furst et al. 2014, Alger et al. 2019, Manley et al. 2019 vs negative reverse-genetic oral-acquisition experiment in Gusachenko et al. 2020). | If floral oral spillover is minor compared with direct nest robbing, vector-mediated contact, or co-infection-gated entry, apiary-capping or flower-level interventions will deliver far less DWV reduction than predicted by naive spillover models. | Competing structural transmission hypotheses in WildlifeEpidemiology.jl + DecisionAnalysis.jl (floral-spillover-dominant vs direct/co-infection-gated spillover), quantified with EVPPI and Gamma-maximin robustness. | Reverse-genetic barcoded DWV-A and DWV-B transmission experiments in multi-species flight arenas comparing clean vs Crithidia-co-infected Bombus visiting flowers actively foraged by Varroa-infested Apis. |

Across the $2^4 = 16$-state grid crossing DIP transmission ($0.10$ vs
$0.85$), DIP escape/virulence risk ($0.01$ vs $0.30$), HLA fitness cost
($0.03$ vs $0.32$), and the coupled structural spillover-route and
rewiring axis (floral-dominant / $5\%$ rewiring vs direct-gated / $50\%$
rewiring), we compare expected utility, credal `GammaMaximin`, and
`MinimaxRegret` on the wild *Bombus* objective across three priors
(baseline science, precautionary biosafety, and optimistic R&D).

``` julia
act_labels = ["No intervention", "Floral habitat restoration", "Pesticide reduction",
              "DIP viral suppression", "HLA immune/resistance alleles",
              "Integrated habitat + biosecurity"]
md_table(["Strategy", "Bombus MEU", "Service MEU", "Gamma-maximin (Bombus)", "Minimax regret (Bombus)"],
         [[act_labels[i], dec.meu_bombus.scores[i], dec.meu_service.scores[i],
           dec.gamma_res.scores[i], dec.regret_res.scores[i]]
          for i in eachindex(act_labels)];
         digits=2)
```

| Strategy | Bombus MEU | Service MEU | Gamma-maximin (Bombus) | Minimax regret (Bombus) |
|:---|---:|---:|---:|---:|
| No intervention | -10.85 | 68 | -10.98 | 106.11 |
| Floral habitat restoration | 59.15 | 96.65 | 59.06 | 35.99 |
| Pesticide reduction | 59.71 | 84 | 59.61 | 35.46 |
| DIP viral suppression | 51.66 | 60.15 | 35.44 | 65.99 |
| HLA immune/resistance alleles | 29.96 | 66.57 | 5.32 | 119.16 |
| Integrated habitat + biosecurity | 63 | 74.32 | 60.66 | 38.9 |

Case Study 04 generates the **highest Value of Information** across
Cases 01–04 ($\mathrm{EVPI} = 14.709$ utility units; Gamma-maximin
robust EVPI $= 9.392$, credal range $[9.392, 18.756]$), driven by
genuine conditional regime switches across four distinct winning
actions:

- **DIP wild transmission and carriage (`:gap_dip_wild_transmission`):**
  $\mathrm{EVPPI} = 8.293$ ($56.4\%$ of total EVPI). Whenever wild
  carriage is high ($0.85$) and virulence escape is absent ($0.01$),
  `:dip_viral_suppression` surges to $94.87$ utility — outperforming
  every ecological and genetic alternative by more than $20$ units!
- **Engineered allele fitness cost
  (`:gap_engineered_allele_fitness_cost`):** $\mathrm{EVPPI} = 6.196$
  ($42.1\%$ of EVPI). Across the six states where DIPs fail to spread or
  pose escape risks while HLA cost is low ($s = 0.03$),
  `:hla_immune_allele_release` dominates at $74.15\text{--}74.34$
  utility; under high cost ($s = 0.32$), HLA drops to worst-case credal
  utility $5.32$ and worst regret $119.16$.
- **Structural spillover route and behavioural rewiring
  (`:gap_floral_spillover_route_structure`,
  `:gap_network_rewiring_under_tipping`):** $\mathrm{EVPPI} = 1.378$
  ($9.4\%$ of EVPI). When neither biotechnology passes R&D gates,
  resolving the Fürst et al. (2014) vs Gusachenko et al. (2020)
  floral-transmission conflict directly determines whether
  apiary-capping biosecurity (`:integrated_habitat_and_biosecurity`,
  $67.68$ under floral spillover) outperforms `:pesticide_reduction`
  ($59.41$ under direct/nest-robbing spillover; also the overall
  `MinimaxRegret` winner at $35.46$ vs $38.90$).
- **DIP virulence evolution alone (`:gap_dip_virulence_evolution`):**
  $\mathrm{EVPPI} = 0.000$ in isolation! Confirming viral safety
  *without* knowing whether DIPs achieve high wild carriage is
  insufficient on its own to overtake
  `:integrated_habitat_and_biosecurity` — yet *jointly* with
  transmission and fitness cost it drives the biosafety stopping gate
  ($94.87$ safe vs collapse under escape).

Finally, a joint contained pre-release R&D programme pairing
multi-passage flight-arena DIP transmission/sequencing trials with
semi-field HLA queen fitness-cost cage assays ($8$ composite signals,
$79\%$ accuracy, study cost $1.10$) yields $\mathrm{EVSI} = 7.772$ and
an exceptional Expected Net Benefit of Sampling of
$\mathrm{ENBS} = 6.672$ — rigorously establishing why contained
laboratory gating must precede any ecological deployment decision.

``` julia
voi = res.voi_summary
md_table(["Value-of-information metric", "Utility units", "Share of EVPI (%)"],
         [["EVPI (all 4 uncertainty axes)", voi[:evpi], 100.0],
          ["EVPPI: DIP wild transmission / carriage", voi[:evppi_dip_wild_transmission],
           100.0 * voi[:evppi_dip_wild_transmission] / voi[:evpi]],
          ["EVPPI: HLA allele fitness cost", voi[:evppi_allele_fitness_cost],
           100.0 * voi[:evppi_allele_fitness_cost] / voi[:evpi]],
          ["EVPPI: Floral spillover route & rewiring", voi[:evppi_floral_spillover_and_rewiring],
           100.0 * voi[:evppi_floral_spillover_and_rewiring] / voi[:evpi]],
          ["EVPPI: DIP virulence evolution (alone)", max(0.0, voi[:evppi_dip_virulence_evolution]),
           100.0 * max(0.0, voi[:evppi_dip_virulence_evolution]) / voi[:evpi]],
          ["EVSI: Contained flight-arena + cage trials", voi[:evsi_flight_arena_and_cage_trials],
           100.0 * voi[:evsi_flight_arena_and_cage_trials] / voi[:evpi]],
          ["ENBS: Contained trials (cost = 1.10)", voi[:enbs_flight_arena_and_cage_trials],
           100.0 * voi[:enbs_flight_arena_and_cage_trials] / voi[:evpi]],
          ["Robust EVPI (Gamma-maximin; credal [9.39, 18.76])", voi[:robust_evpi_gamma_maximin],
           100.0 * voi[:robust_evpi_gamma_maximin] / voi[:evpi]]];
         digits=3)
```

| Value-of-information metric | Utility units | Share of EVPI (%) |
|:---|---:|---:|
| EVPI (all 4 uncertainty axes) | 14.709 | 100.0 |
| EVPPI: DIP wild transmission / carriage | 8.293 | 56.379 |
| EVPPI: HLA allele fitness cost | 6.196 | 42.122 |
| EVPPI: Floral spillover route & rewiring | 1.378 | 9.365 |
| EVPPI: DIP virulence evolution (alone) | 0.0 | 0.0 |
| EVSI: Contained flight-arena + cage trials | 7.772 | 52.838 |
| ENBS: Contained trials (cost = 1.10) | 6.672 | 45.36 |
| Robust EVPI (Gamma-maximin; credal \[9.39, 18.76\]) | 9.392 | 63.85 |

``` julia
x_pos = 1:6
p3a = bar(x_pos .- 0.18, dec.meu_bombus.scores; bar_width=0.34, color=:steelblue,
          label="MEU (baseline prior)", xticks=(x_pos, act_short), xrotation=20,
          ylabel="Expected wild Bombus utility",
          title="Credal downside of unverified biotech", ylims=(-18, 92),
          legend=:topleft)
bar!(p3a, x_pos .+ 0.18, dec.gamma_res.scores; bar_width=0.34, color=:darkorange,
     label="Gamma-maximin (worst prior)")
hline!(p3a, [0.0]; color=:black, linewidth=1.0, label="")

voi_names = ["EVPI", "DIP\ntrans.", "HLA\ncost", "Spill-\nover",
             "DIP\nesc.", "EVSI\narena", "ENBS\narena"]
voi_vals = [voi[:evpi], voi[:evppi_dip_wild_transmission], voi[:evppi_allele_fitness_cost],
            voi[:evppi_floral_spillover_and_rewiring],
            max(0.0, voi[:evppi_dip_virulence_evolution]),
            voi[:evsi_flight_arena_and_cage_trials], voi[:enbs_flight_arena_and_cage_trials]]
voi_cols = [:navy, :steelblue, :teal, :mediumpurple, :gray, :darkorange, :forestgreen]

p3b = bar(1:7, voi_vals; color=voi_cols, legend=false,
          xticks=(1:7, voi_names), xlabel="EVPI / per-gap EVPPI / contained-trial EVSI & ENBS",
          ylabel="Value of information (utility units)",
          title="VOI for contained ARIA TA1 screening", ylims=(0, 17.2))
for (i, v) in enumerate(voi_vals)
    annotate!(p3b, i, v + 0.55, text(string(round(v; digits=2)), 8, :center))
end

fig3 = plot(p3a, p3b; layout=(1, 2), size=(900, 400), margin=5Plots.mm,
            bottom_margin=9Plots.mm, titlefontsize=10, guidefontsize=9, tickfontsize=8,
            legendfontsize=8)
png_figure(fig3)
```

![](04_pollinator_tipping_rescue_files/figure-commonmark/cell-11-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Alger2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Alger, Samantha A., P. Alexander Burnham, Humberto F. Boncristiani, and Alison K. Brody. 2019. “RNA Virus Spillover from Managed Honeybees (Apis mellifera) to Wild Bumblebees (Bombus Spp.).” *PLOS ONE* 14 (6): e0217822. <https://doi.org/10.1371/journal.pone.0217822>.

```@raw html
</div>
```

```@raw html
<div id="ref-Baron2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baron, Gemma L., Vincent A. A. Jansen, Mark J. F. Brown, and Nigel E. Raine. 2017. “Pesticide Reduces Bumblebee Colony Initiation and Increases Probability of Population Extinction.” *Nature Ecology & Evolution* 1 (9): 1308–16. <https://doi.org/10.1038/s41559-017-0260-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bastolla2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bastolla, Ugo, Miguel A. Fortuna, Alberto Pascual-García, Antonio Ferrera, Bartolo Luque, and Jordi Bascompte. 2009. “The Architecture of Mutualistic Networks Minimizes Competition and Increases Biodiversity.” *Nature* 458 (7241): 1018–20. <https://doi.org/10.1038/nature07950>.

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
<div id="ref-BurgerLynch1995" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bürger, Reinhard, and Michael Lynch. 1995. “Evolution and Extinction in a Changing Environment: A Quantitative-Genetic Analysis.” *Evolution* 49 (1): 151–63. <https://doi.org/10.1111/j.1558-5646.1995.tb05967.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Chaturvedi2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Chaturvedi, Sonali, Gustavo Vasen, Michael Pablo, et al. 2021. “Identification of a Therapeutic Interfering Particle—a Single-Dose SARS-CoV-2 Antiviral Intervention with a High Barrier to Resistance.” *Cell* 184 (25): 6022–6036.e18. <https://doi.org/10.1016/j.cell.2021.11.004>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ellis2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ellis, J. S., M. E. Knight, B. Darvill, and D. Goulson. 2006. “Extremely Low Effective Population Sizes, Genetic Structuring and Reduced Genetic Diversity in a Threatened Bumblebee Species, Bombus sylvarum (Hymenoptera: Apidae).” *Molecular Ecology* 15 (14): 4375–86. <https://doi.org/10.1111/j.1365-294X.2006.03121.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Furst2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fürst, M. A., D. P. McMahon, J. L. Osborne, R. J. Paxton, and M. J. F. Brown. 2014. “Disease Associations Between Honeybees and Bumblebees as a Threat to Wild Pollinators.” *Nature* 506 (7488): 364–66. <https://doi.org/10.1038/nature12977>.

```@raw html
</div>
```

```@raw html
<div id="ref-GomulkiewiczHolt1995" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gomulkiewicz, Richard, and Robert D. Holt. 1995. “When Does Evolution by Natural Selection Prevent Extinction?” *Evolution* 49 (1): 201–7. <https://doi.org/10.1111/j.1558-5646.1995.tb05971.x>.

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
<div id="ref-Gusachenko2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gusachenko, Olesya N., Luke Woodford, Katharin Balbirnie-Cumming, Eugene V. Ryabov, and David J. Evans. 2020. “Evidence for and Against Deformed Wing Virus Spillover from Honey Bees to Bumble Bees: A Reverse Genetic Analysis.” *Scientific Reports* 10 (1). <https://doi.org/10.1038/s41598-020-73809-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-HansonLemaitre2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hanson, Mark A., and Bruno Lemaitre. 2020. “New Insights on Drosophila Antimicrobial Peptide Function in Host Defense and Beyond.” *Current Opinion in Immunology* 62: 22–30. <https://doi.org/10.1016/j.coi.2019.11.008>.

```@raw html
</div>
```

```@raw html
<div id="ref-KliotGhanim2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kliot, Adi, and Murad Ghanim. 2012. “Fitness Costs Associated with Insecticide Resistance.” *Pest Management Science* 68 (11): 1431–37. <https://doi.org/10.1002/ps.3395>.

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
<div id="ref-Lever2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Lever, J. Jelle, Egbert H. van Nes, Marten Scheffer, and Jordi Bascompte. 2014. “The Sudden Collapse of Pollinator Communities.” *Ecology Letters* 17 (3): 350–59. <https://doi.org/10.1111/ele.12236>.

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
<div id="ref-Manley2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Manley, Robyn, Michael Boots, and Lena Wilfert. 2015. “Emerging Viral Disease Risk to Pollinating Insects: Ecological, Evolutionary and Anthropogenic Factors.” *Journal of Applied Ecology* 52 (2): 331–40. <https://doi.org/10.1111/1365-2664.12385>.

```@raw html
</div>
```

```@raw html
<div id="ref-Manley2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Manley, Robyn, Ben Temperton, Toby Doyle, et al. 2019. “Knock-on Community Impacts of a Novel Vector: Spillover of Emerging DWV-B from Varroa-Infested Honeybees to Wild Bumblebees.” *Ecology Letters* 22 (8): 1306–15. <https://doi.org/10.1111/ele.13323>.

```@raw html
</div>
```

```@raw html
<div id="ref-McMahon2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

McMahon, Dino P., Myrsini E. Natsopoulou, Vincent Doublet, et al. 2016. “Elevated Virulence of an Emerging Viral Genotype as a Driver of Honeybee Loss.” *Proceedings of the Royal Society B: Biological Sciences* 283 (1833): 20160811. <https://doi.org/10.1098/rspb.2016.0811>.

```@raw html
</div>
```

```@raw html
<div id="ref-Memmott2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Memmott, Jane, Nickolas M. Waser, and Mary V. Price. 2004. “Tolerance of Pollination Networks to Species Extinctions.” *Proceedings of the Royal Society B: Biological Sciences* 271 (1557): 2605–11. <https://doi.org/10.1098/rspb.2004.2909>.

```@raw html
</div>
```

```@raw html
<div id="ref-Nuismer2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Nuismer, Scott L., and James J. Bull. 2020. “Self-Disseminating Vaccines to Suppress Zoonoses.” *Nature Ecology & Evolution* 4 (9): 1168–73. <https://doi.org/10.1038/s41559-020-1254-y>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rast2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rast, Luke I., Igor M. Rouzine, Ganna Rozhnova, Lisa Bishop, Ariel D. Weinberger, and Leor S. Weinberger. 2016. “Conflicting Selection Pressures Will Constrain Viral Escape from Interfering Particles: Principles for Designing Resistance-Proof Antivirals.” *PLOS Computational Biology* 12 (5): e1004799. <https://doi.org/10.1371/journal.pcbi.1004799>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rohr2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rohr, Rudolf P., Serguei Saavedra, and Jordi Bascompte. 2014. “On the Structural Stability of Mutualistic Systems.” *Science* 345 (6195): 1253497. <https://doi.org/10.1126/science.1253497>.

```@raw html
</div>
```

```@raw html
<div id="ref-Vignuzzi2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Vignuzzi, Marco, and Carolina B. López. 2019. “Defective Viral Genomes Are Key Drivers of the Virus–Host Interaction.” *Nature Microbiology* 4 (7): 1075–87. <https://doi.org/10.1038/s41564-019-0465-y>.

```@raw html
</div>
```

```@raw html
<div id="ref-Wilfert2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Wilfert, L., G. Long, H. C. Leggett, et al. 2016. “Deformed Wing Virus Is a Recent Global Epidemic in Honeybees Driven by Varroa Mites.” *Science* 351 (6273): 594–97. <https://doi.org/10.1126/science.aac9976>.

```@raw html
</div>
```

```@raw html
<div id="ref-Zayed2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Zayed, Amro. 2009. “Bee Genetics and Conservation.” *Apidologie* 40 (3): 237–62. <https://doi.org/10.1051/apido/2009026>.

```@raw html
</div>
```

```@raw html
<div id="ref-ZayedPacker2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Zayed, Amro, and Laurence Packer. 2005. “Complementary Sex Determination Substantially Increases Extinction Proneness of Haplodiploid Populations.” *Proceedings of the National Academy of Sciences* 102 (30): 10742–46. <https://doi.org/10.1073/pnas.0502271102>.

```@raw html
</div>
```

```@raw html
</div>
```
