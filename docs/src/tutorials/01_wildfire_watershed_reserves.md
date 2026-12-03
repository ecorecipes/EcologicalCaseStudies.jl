# Wildfire, Post-Fire Watershed Runoff, Genetic Viability, Reserve Design and Landowner Auctions
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Wildfire Spread, Post-Fire Hydrology, and Coldwater Habitat
    Connectivity](#wildfire-spread-post-fire-hydrology-and-coldwater-habitat-connectivity)
  - [Metapopulation Effective Size, Bottlenecks, and the Inbreeding
    Extinction
    Vortex](#metapopulation-effective-size-bottlenecks-and-the-inbreeding-extinction-vortex)
  - [Exact MILP Reserve Design and Reverse Landowner
    Auctions](#exact-milp-reserve-design-and-reverse-landowner-auctions)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
- [References](#references)

## Ecological Context and Management Problem

Montane conifer catchments across the western United States harbour
headwater populations of coldwater salmonids such as native cutthroat
trout (*Oncorhynchus clarkii*) whose long-term persistence depends on
cool, shaded tributary refugia and unimpeded dendritic stream corridors
(Dunham et al. 2003). Historically, mixed-severity wildfire regimes
maintained spatial mosaics of timber litter and open understorey,
allowing headwater fish to recolonise disturbed reaches from unburned
neighbouring tributaries. Under compounding drought, warming, and
decades of fire suppression, however, surface fine-fuel accumulation
increases wildfire rate of spread and fireline intensity (Rothermel
1972; Anderson 1982; Scott and Burgan 2005), pushing large portions of
headwater catchments into high-severity crown and soil burns.

The ecological damage to headwater salmonids rarely ends when the flames
are extinguished. High-severity burns strip protective litter layers and
induce soil water repellency, shifting catchment Soil Conservation
Service Curve Numbers ($\mathrm{CN}$) upward by 15–35 units (Springer
and Hawkins 2005; Soulis 2018). Once post-fire convective storms exceed
a critical 30-minute rainfall intensity threshold of roughly
$I_{30} \approx 10\,\mathrm{mm\,h^{-1}}$, peak storm discharge and
channel incision amplify nonlinearly (Moody and Martin 2001a, 2001b),
mobilising hundreds of tonnes of sediment per hectare within two years
of wildfire (Moody and Martin 2009). Debris flows and ash-laden floods
scour spawning gravels, fragment riparian corridors, and sharply
increase circuit-theoretic dispersal resistance among surviving habitat
patches (McRae et al. 2008; Saura and Pascual-Hortal 2007).

When post-fire fragmentation isolates small headwater demes, demographic
losses couple directly to genetic erosion. Revised conservation-genetics
benchmarks indicate that wild vertebrate populations require an
effective population size of at least $N_e \ge 100$ to avoid acute
inbreeding depression and $N_e \ge 1000$ to retain long-term
evolutionary potential (Frankham et al. 2014), with median paired
effective-to-census ratios near $N_e / N_c \approx 0.23$ (Palstra and
Fraser 2012). With a vertebrate load of roughly $2B = 12.3$ diploid
lethal equivalents (O’Grady et al. 2006), post-fire bottlenecks can trap
isolated trout populations in a self-reinforcing inbreeding extinction
vortex.

Watershed managers therefore face a coupled physical, biological, and
economic decision problem. Protecting salmonid refugia requires
prioritising compact, fire-resilient reserve portfolios via exact
integer linear programming (Margules and Pressey 2000; Beyer et al. 2016) while procuring strategic fuel breaks and prescribed-thinning
easements from private forest landowners whose private opportunity costs
are hidden (Latacz-Lohmann and Van der Hamsvoort 1997; Stoneham et al.
2003; Ferraro 2008). In this vignette we execute the complete
eight-package Case Study 01 pipeline in `EcologicalCaseStudies.jl`,
quantify how fuel treatments propagate from Rothermel fire spread
through hydrology, connectivity, genetics, and reserve auctions, and
compute the value of information across three unresolved empirical and
governance knowledge gaps.

## Evidence Base and Parameter Provenance

Every physical, hydrological, genetic, and governance parameter entering
Case Study 01 is registered in `wildfire_watershed_spec()` with explicit
literature bounds, source-system provenance, and evidence grades
(`:empirical`, `:meta_analysis`, `:proxy_taxon`, or `:knowledge_gap`).
We load the shared vignette environment, audit internal provenance
consistency via `verify_provenance`, and render the complete parameter
ledger with Pandoc citations.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots
using Statistics: mean

spec = wildfire_watershed_spec()
prov = verify_provenance(spec)
md_table(["Provenance metric", "Value"],
         [["Case study identifier", spec.id],
          ["Registered parameters", prov.n_parameters],
          ["Empirical parameters", prov.grade_counts[:empirical]],
          ["Meta-analysis parameters", prov.grade_counts[:meta_analysis]],
          ["Proxy-taxon / transferred parameters", prov.grade_counts[:proxy_taxon]],
          ["Explicit knowledge-gap parameters", prov.grade_counts[:knowledge_gap]],
          ["Documented knowledge gaps (incl. structural)", prov.n_gaps]];
         digits=0)
```

| Provenance metric                            |                Value |
|:---------------------------------------------|---------------------:|
| Case study identifier                        | `wildfire_watershed` |
| Registered parameters                        |                   13 |
| Empirical parameters                         |                    4 |
| Meta-analysis parameters                     |                    5 |
| Proxy-taxon / transferred parameters         |                    1 |
| Explicit knowledge-gap parameters            |                    3 |
| Documented knowledge gaps (incl. structural) |                    4 |

``` julia
println(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Dead 1-h surface fine-fuel load** (`fuel_load_1h`) | 0.674 \[0.337, 1.3\] | kg/m^2 | `:empirical` | Western US conifer timber litter and understory — Baseline matches Anderson Model 10 (:timber_litter_understory, 0.674 kg/m^2); lower bound is Anderson Model 8 (0.337 kg/m^2); upper bound is Scott & Burgan TL8 long-needle pine (1.300 kg/m^2). | (Anderson 1982; Scott and Burgan 2005) |
| **Dead fuel moisture of extinction** (`moisture_extinction`) | 0.25 \[0.2, 0.35\] | fraction | `:empirical` | Western US conifer and shrubland fuel models — Baseline 0.25 matches Anderson Model 10 and Scott & Burgan TU5; lower bound 0.20 matches brush/chaparral; upper bound 0.35 matches TL8. | (Rothermel 1972; Anderson 1982; Scott and Burgan 2005) |
| **Post-fire SCS Curve Number shift after high-severity burn** (`postfire_cn_shift`) | 25.0 \[15.0, 35.0\] | CN units | `:empirical` | Burned conifer watersheds (Cerro Grande NM; Lykorrema Greece) — Soulis (2018) measured a mean post-fire increase of ~25 CN units; Springer & Hawkins (2005) and BAER practice shift forested CN upward by 15-35 units under high burn severity. | (Springer and Hawkins 2005; Soulis 2018) |
| **Post-fire 30-min rainfall intensity threshold for peak-flow amplification** (`postfire_rainfall_threshold`) | 10.0 \[8.0, 15.0\] | mm/h | `:empirical` | Colorado Front Range and western US burned montane catchments — Moody & Martin (2001b) identified a critical ~10 mm/h I_30 rainfall intensity threshold above which post-fire peak discharge amplifies nonlinearly. | (Moody and Martin 2001a, 2001b) |
| **Post-fire channel sediment yield within two years of wildfire** (`postfire_sediment_yield`) | 240.0 \[82.0, 415.0\] | t/ha | `:meta_analysis` | Western US burned catchments (1927-2007 synthesis) — Moody & Martin (2009) 80-year synthesis: mean channel sediment yield 240 t/ha, mean hillslope yield 82 t/ha, hillslope maxima \<415 t/ha. | (Moody and Martin 2009) |
| **Minimum effective population size to avoid short-term inbreeding depression** (`ne_short_term_threshold`) | 100.0 \[50.0, 150.0\] | individuals | `:meta_analysis` | Wild diploid vertebrate populations (global synthesis) — Frankham et al. (2014) revised the legacy N_e \>= 50 rule upward to N_e \>= 100 to limit inbreeding depression in wild populations. | (Frankham et al. 2014) |
| **Minimum effective population size to retain long-term evolutionary potential** (`ne_long_term_threshold`) | 1000.0 \[500.0, 1500.0\] | individuals | `:meta_analysis` | Wild diploid vertebrate populations (global synthesis) — Frankham et al. (2014) revised the legacy N_e \>= 500 rule upward to N_e \>= 1000 for retaining quantitative-genetic adaptive potential. | (Frankham et al. 2014) |
| **Effective-to-adult-census population size ratio (N_e / N_c)** (`ne_nc_ratio`) | 0.23 \[0.1, 0.35\] | dimensionless | `:meta_analysis` | Paired wild population estimates across taxa — Palstra & Fraser (2012) reported a median paired N_e/N_c of 0.23; Frankham et al. (2014) recommend 0.10-0.20 as a conservative planning ratio. | (Palstra and Fraser 2012; Frankham et al. 2014) |
| **Genome-wide diploid lethal equivalents (2B) in wild populations** (`diploid_lethal_equivalents`) | 12.3 \[6.3, 18.0\] | lethal equivalents | `:meta_analysis` | Wild birds and mammals (meta-analysis; transferred prior for salmonids) — O’Grady et al. (2006) estimated 12.3 total diploid lethal equivalents (~6.3 acting on survival to age 1). | (O’Grady et al. 2006) |
| **Proportional budget saving of reverse conservation auction vs fixed-price scheme** (`auction_cost_saving_fraction`) | 0.22 \[0.16, 0.29\] | fraction | `:proxy_taxon` | Agri-environmental and BushTender native-vegetation procurement contracts — Latacz-Lohmann & Van der Hamsvoort (1997) simulated 16-29% savings over fixed-rate schemes; Stoneham et al. (2003) documented strong cost efficiency in BushTender. Transferred from agricultural/woodland contracts to montane fuel-reduction easements. | (Latacz-Lohmann and Van der Hamsvoort 1997; Ferraro 2008; Stoneham et al. 2003) |
| **Multiplicative increase in circuit-theoretic dispersal resistance across severely burned corridors** (`postfire_dispersal_resistance_multiplier`) | 4.0 \[1.5, 15.0\] | dimensionless | `:knowledge_gap` | Post-fire montane stream and riparian corridors (unmeasured) — Genuine empirical gap: Dunham et al. (2003) establish that connectivity governs post-fire fish recolonisation, but resistance-surface multipliers across burn-severity gradients are not empirically calibrated. | (McRae et al. 2008; Saura and Pascual-Hortal 2007; Dunham et al. 2003) |
| **Fractional landowner bid markup above private opportunity cost under repeated auctions** (`landowner_bid_shading_factor`) | 0.25 \[0.0, 0.6\] | fraction | `:knowledge_gap` | Private forest landowners in multi-round watershed tenders (unmeasured) — Genuine governance gap: theoretical models show information rents and bid shading increase in repeated discriminatory tenders, but empirical shading distributions in wildfire-mitigation auctions are largely unmeasured. | (Latacz-Lohmann and Van der Hamsvoort 1997; Ferraro 2008) |
| **Multi-decadal climate-driven drift in fire-season dead fine-fuel moisture** (`fuel_moisture_climate_trend`) | -0.015 \[-0.04, 0.0\] | fraction/decade | `:knowledge_gap` | Western US montane conifer catchments under non-stationary warming (unmeasured) — Genuine climate-fuel non-stationarity gap: Rothermel spread rates respond nonlinearly near moisture of extinction, yet catchment-scale dead fine-fuel moisture trends are poorly constrained. | (Rothermel 1972; Scott and Burgan 2005) |

Three methodological caveats accompany this evidence base. First,
`LandscapeDisturbance.jl` implements exact Rothermel surface-fire spread
(Rothermel 1972; Anderson 1982; Scott and Burgan 2005); crown-fire
transition and long-range ember spotting are not simulated as coupled 3D
atmospheric physics. Second, the $+25$ Curve Number shift draws on both
Mediterranean conifer observations (Soulis 2018) and western US Burned
Area Emergency Response practice (Springer and Hawkins 2005), whereas
extreme channel debris flows can exceed the
$82\text{--}415\,\mathrm{t\,ha^{-1}}$ hillslope and mean-channel
synthesis of Moody and Martin (2009). Third, the diploid
lethal-equivalents prior ($2B = 12.3$) is transferred from a global bird
and mammal meta-analysis (O’Grady et al. 2006), and reverse-auction
savings benchmarks are transferred from agricultural and
native-vegetation tenders (Latacz-Lohmann and Van der Hamsvoort 1997;
Stoneham et al. 2003; Ferraro 2008).

## Multi-Package Mechanistic Analysis

We execute the deterministic seeded pipeline
`run_wildfire_watershed(seed=2026)` spanning `LandscapeDisturbance.jl`,
`EcologicalDistributionModels.jl`, `LandscapeConnectivity.jl`,
`EffectivePopulationSize.jl`, `PopulationViability.jl`,
`ConservationPlanning.jl`, `SocioEcologicalGames.jl`, and
`DecisionAnalysis.jl`.

``` julia
res = run_wildfire_watershed(seed=2026)
m = res.metrics
st = res.stages
println("Recommended strategy (MEU): ", res.recommended_action)
```

    Recommended strategy (MEU): vcg_reserve_and_fuel_break

### Wildfire Spread, Post-Fire Hydrology, and Coldwater Habitat Connectivity

The montane catchment spans a $16 \times 16$ elevation raster
($90\,\mathrm{m}$ cells, $207.4\,\mathrm{ha}$ total area) with two
headwater tributary valleys converging southward. Under baseline dead
fine-fuel moisture ($m_d = 0.095$), Anderson Model 10 conifer fuels
produce a Rothermel surface rate of spread of
$16.69\,\mathrm{m\,min^{-1}}$. Under two decades of severe climate
drying ($m_d = 0.025$), spread rate surges by $50.5\%$ to
$25.11\,\mathrm{m\,min^{-1}}$.

Following two southerly foothill ignitions under upslope wind
($8.5\,\mathrm{m\,s^{-1}}$), an unmitigated fire burns
$64.80\,\mathrm{ha}$, raising mean storm runoff during a
$52\,\mathrm{mm}$ post-fire convective event from $0.96\,\mathrm{mm}$ to
$5.22\,\mathrm{mm}$ ($5.46\times$) and mobilising $12{,}829\,\mathrm{t}$
of channel sediment. Installing a mid-catchment fuel break reduces
burned area by $65.0\%$ to $22.68\,\mathrm{ha}$ and halves mean runoff
to $2.20\,\mathrm{mm}$; combining the fuel break with southern-approach
prescribed thinning cuts burned area by $85.0\%$ to $9.72\,\mathrm{ha}$,
limits storm runoff to $1.25\,\mathrm{mm}$, and reduces sediment
mobilisation by $90.4\%$ to $1{,}228\,\mathrm{t}$.

On the pre-fire catchment, a presence–absence logistic species
distribution model fitted to $84$ coldwater survey locations achieves
$\mathrm{ROC\text{-}AUC} = 0.841$, and the intact stream network
maintains a Dendritic Connectivity Index of $\mathrm{DCI} = 100.0$.
Translating habitat suitability into a circuit-theoretic resistance
surface (McRae et al. 2008) and applying a $4\times$ baseline post-fire
resistance multiplier reveals sharp connectivity divergence across
treatments. Unmitigated burning elevates mean pairwise effective
resistance across the six tributary patches from $494.3$ to $847.0$
($+71.3\%$), collapsing the Probability of Connectivity (Saura and
Pascual-Hortal 2007) by $79.6\%$ (from $0.1067$ to $0.0218$) and the
Integral Index of Connectivity by $89.1\%$ (from $0.0811$ to $0.0088$).
By contrast, a mid-catchment fuel break keeps mean resistance at $504.4$
and retains $99.4\%$ of pre-fire $\mathrm{PC}$ ($0.1061$).
Patch-importance decomposition ($\mathrm{dPC}$) identifies the two upper
refugia (`nw_headwater`, $37.59\%$; `ne_headwater`, $33.58\%$) and
mid-fork connectors (`east_fork`, $32.52\%$; `west_fork`, $31.27\%$) as
the structural anchors of catchment connectivity.

``` julia
md_table(["Treatment regime", "Burned area (ha)", "Storm runoff (mm)", "Mean resistance", "PC", "IIC"],
         [["Pre-fire baseline", 0.0, m[:mean_runoff_prefire_mm], m[:effective_resistance_prefire],
           m[:pc_prefire], m[:iic_prefire]],
          ["No action", m[:burned_area_no_action_ha], m[:mean_runoff_postfire_no_action_mm],
           m[:effective_resistance_postfire_no_action], m[:pc_postfire_no_action],
           m[:iic_postfire_no_action]],
          ["Mid-catchment fuel break", m[:burned_area_fuel_break_ha],
           m[:mean_runoff_postfire_fuel_break_mm], m[:effective_resistance_postfire_fuel_break],
           m[:pc_postfire_fuel_break], m[:iic_postfire_fuel_break]],
          ["Fuel break + prescribed thinning", m[:burned_area_combined_ha],
           m[:mean_runoff_postfire_combined_mm], "-", "-", "-"]];
         digits=4)
```

| Treatment regime | Burned area (ha) | Storm runoff (mm) | Mean resistance | PC | IIC |
|:---|---:|---:|---:|---:|---:|
| Pre-fire baseline | 0.0 | 0.9563 | 494.3051 | 0.1067 | 0.081 |
| No action | 64.8 | 5.2193 | 846.9628 | 0.0218 | 0.0088 |
| Mid-catchment fuel break | 22.68 | 2.1973 | 504.3735 | 0.1061 | 0.081 |
| Fuel break + prescribed thinning | 9.72 | 1.2461 | \- | \- | \- |

``` julia
sc1 = wildfire_watershed_scenario(seed=2026)
patch_x = [c for (_, c) in sc1.patch_cells]
patch_y = [r for (r, _) in sc1.patch_cells]

p1a = heatmap(st.disturbance.fire_base.burn_severity;
              yflip=true, clim=(0.0, 1.0), color=:inferno, aspect_ratio=:equal,
              xlabel="Catchment column (90 m cells)", ylabel="Catchment row (North = 1)",
              title="No action (burned = $(round(m[:burned_area_no_action_ha]; digits=1)) ha)",
              colorbar_title="Burn severity")
scatter!(p1a, patch_x, patch_y; color=:cyan, markershape=:circle, markersize=6,
         markerstrokecolor=:black, label="Trout patches", legend=:bottomleft)

p1b = heatmap(st.disturbance.fire_combo.burn_severity;
              yflip=true, clim=(0.0, 1.0), color=:inferno, aspect_ratio=:equal,
              xlabel="Catchment column (90 m cells)", ylabel="Catchment row (North = 1)",
              title="Break + thinning (burned = $(round(m[:burned_area_combined_ha]; digits=1)) ha)",
              colorbar_title="Burn severity")
scatter!(p1b, patch_x, patch_y; color=:cyan, markershape=:circle, markersize=6,
         markerstrokecolor=:black, label="Trout patches", legend=:bottomleft)

fig1 = plot(p1a, p1b; layout=(1, 2), size=(880, 390), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=8)
png_figure(fig1)
```

![](01_wildfire_watershed_reserves_files/figure-commonmark/cell-6-output-1.png)

### Metapopulation Effective Size, Bottlenecks, and the Inbreeding Extinction Vortex

Translating post-fire patch survival and pairwise resistance into a
six-deme backward migration matrix demonstrates how landscape
connectivity governs genetic viability. Under unmitigated wildfire, the
Hössjer–Laikre–Ryman eigenvalue metapopulation $N_e$ drops from $215.4$
to $98.1$, breaching the revised short-term inbreeding threshold of
$N_e \ge 100$ (Frankham et al. 2014). Over an eight-generation post-fire
demographic trough ($24$ calendar years at a $3$-year generation
length), exact cumulative bottleneck $N_e$ collapses to $33.44$ (closely
matching the harmonic mean of $33.47$). A mid-catchment fuel break
preserves metapopulation $N_e = 209.8$ and bottleneck $N_e = 178.9$,
while combined fuel treatment sustains bottleneck $N_e = 201.1$ — twice
the short-term threshold ($2.01\times$), yet still only $20.1\%$ of the
long-term evolutionary benchmark ($N_e \ge 1000$), highlighting the need
for regional corridor links beyond a single catchment.

Coupling this genetic erosion into a 30-year stochastic three-stage
population viability analysis with $2B = 12.3$ diploid lethal
equivalents (O’Grady et al. 2006) exposes a dramatic extinction vortex.
Without inbreeding feedback, post-fire demographic catastrophes alone
produce a $56.9\%$ quasi-extinction probability ($N < 25$) under no
action. Once inbreeding depression acts on juvenile survival and adult
fecundity (mean terminal inbreeding $F = 0.450$), quasi-extinction
surges to $95.0\%$ (`PersistenceResilience` $= 0.050$, normalised
`RecoveryDebtResilience` $= 0.447$). Protecting upper refugia via fuel
breaks cuts 30-year quasi-extinction to $1.88\%$, and combined treatment
eliminates quasi-extinction completely ($0.0\%$, persistence resilience
$= 1.00$, recovery debt $= 0.157$).

``` julia
vb = st.genetics_pva.vortex_base
vf = st.genetics_pva.vortex_break
vc = st.genetics_pva.vortex_combo

p2a = plot(vb.times, 100.0 .* vb.extinction_prob;
           label="No action (inbreeding vortex: 95.0%)", color=:crimson, linewidth=2.5,
           xlabel="Years post-fire", ylabel="Quasi-extinction probability (%)",
           title="30-year cutthroat trout extinction vortex", ylims=(-2, 132),
           legend=:topleft)
plot!(p2a, vb.times, 100.0 .* vb.baseline.extinction_prob;
      label="No action (demography only: 56.9%)", color=:darkorange, linestyle=:dash,
      linewidth=2.2)
plot!(p2a, vf.times, 100.0 .* vf.extinction_prob;
      label="Fuel break (1.9%)", color=:steelblue, linewidth=2.2)
plot!(p2a, vc.times, 100.0 .* vc.extinction_prob;
      label="Break + thinning (0.0%)", color=:forestgreen, linewidth=2.2)

ne_labels = ["No action", "Fuel break", "Break + thin"]
bn_vals = [m[:bottleneck_ne_no_action], m[:bottleneck_ne_fuel_break], m[:bottleneck_ne_combined]]
meta_vals = [m[:metapop_ne_postfire_no_action], m[:metapop_ne_postfire_fuel_break], m[:metapop_ne_prefire]]

p2b = bar(1:3, bn_vals; bar_width=0.35, color=:steelblue, label="8-gen bottleneck Ne",
          xticks=(1:3, ne_labels), ylabel="Effective population size (Ne)",
          title="Post-fire Ne vs Frankham (2014) threshold", ylims=(0, 305),
          legend=:topleft)
scatter!(p2b, 1:3, [m[:metapop_ne_postfire_no_action], m[:metapop_ne_postfire_fuel_break], NaN];
         color=:darkorange, markershape=:diamond, markersize=7, label="Metapopulation Ne")
hline!(p2b, [100.0]; color=:crimson, linestyle=:dash, linewidth=2,
       label="Short-term threshold (Ne = 100)")

fig2 = plot(p2a, p2b; layout=(1, 2), size=(880, 380), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=8)
png_figure(fig2)
```

![](01_wildfire_watershed_reserves_files/figure-commonmark/cell-7-output-1.png)

### Exact MILP Reserve Design and Reverse Landowner Auctions

Aggregating the catchment into $8 \times 8 = 64$ planning units tracking
three conservation features (trout habitat suitability, riparian wetness
refugia, and intact canopy) under a fixed budget of $260.0$ illustrates
how spatial compactness and risk aversion shape reserve selection
(Margules and Pressey 2000; Beyer et al. 2016). Introducing a
boundary-length modifier ($\mathrm{BLM} = 0.012$) in exact HiGHS MILP
optimisation trims total reserve boundary length by $27.3\%$ (from $44$
to $32$ edges), consolidating fragmented parcels into contiguous
headwater blocks. Solving the Conditional Value-at-Risk
(`CVaRPortfolioObjective`) across baseline, climate-dried, and
fuel-break fire scenarios deploys $259.22$ of the budget to hedge
against severe drying fires.

Procuring fuel-treatment and riparian easements from $16$ private
landowners along the reserve interface demonstrates why auction design
governs conservation return (Latacz-Lohmann and Van der Hamsvoort 1997;
Stoneham et al. 2003; Ferraro 2008). A dominant-strategy truthful
Vickrey–Clarke–Groves (VCG) reverse auction enrols $8$ winning
landowners delivering $25.44$ ecological benefit units at a total agency
payment of $168.13$ (including $47.91$ in information rents), saving
$16.3\%$ relative to an apples-to-apples uniform posted-price benchmark
— directly aligned with the $16\text{--}29\%$ savings simulated by
Latacz-Lohmann and Van der Hamsvoort (1997). By contrast, under a
discriminatory pay-as-bid auction with budget $220.0$, strategic
landowner bid shading directly erodes conservation area: rising from
$25\%$ to $60\%$ markup cuts procured conservation benefit by $17.3\%$,
from $34.25$ down to $28.32$ units.

``` julia
md_table(["Spatial / procurement benchmark", "Metric", "Value"],
         [["Exact MILP reserve (`BLM = 0`)", "Boundary length (edges)", m[:reserve_boundary_blm0]],
          ["Exact MILP reserve (`BLM = 0.012`)", "Boundary length (edges)", m[:reserve_boundary_blm]],
          ["Fire-risk CVaR portfolio (`alpha = 0.40`)", "Budget expended", m[:reserve_cost_cvar]],
          ["VCG truthful reverse auction (8 winners)", "Total agency payment", m[:vcg_total_payment]],
          ["VCG vs uniform fixed-price scheme", "Cost saving fraction", m[:vcg_cost_saving_vs_fixed]],
          ["Discriminatory auction (25% bid shading)", "Ecological benefit procured", m[:disc_benefit_base_shading]],
          ["Discriminatory auction (60% bid shading)", "Ecological benefit procured", m[:disc_benefit_high_shading]]];
         digits=3)
```

| Spatial / procurement benchmark | Metric | Value |
|:---|---:|---:|
| Exact MILP reserve (`BLM = 0`) | Boundary length (edges) | 44.0 |
| Exact MILP reserve (`BLM = 0.012`) | Boundary length (edges) | 32.0 |
| Fire-risk CVaR portfolio (`alpha = 0.40`) | Budget expended | 259.217 |
| VCG truthful reverse auction (8 winners) | Total agency payment | 168.127 |
| VCG vs uniform fixed-price scheme | Cost saving fraction | 0.163 |
| Discriminatory auction (25% bid shading) | Ecological benefit procured | 34.254 |
| Discriminatory auction (60% bid shading) | Ecological benefit procured | 28.318 |

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Three parametric uncertainties and one structural fire–hydrology
assumption remain unmeasured in primary literature for montane conifer
catchments. The complete knowledge-gap register is printed directly from
`wildfire_watershed_spec()`.

``` julia
println(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `gap_postfire_dispersal_resistance` | `postfire_dispersal_resistance_multiplier` | `high` | Empirical circuit-theoretic dispersal resistance across severely burned, sediment-choked stream reaches and riparian corridors is unmeasured across burn-severity gradients. | Underestimating post-fire resistance overstates PC/IIC connectivity and gene flow, inflating effective population size (N_e) and masking post-fire genetic bottlenecks and extirpation risk. | Sensitivity sweep and EVPI/EVPPI across \[1.5, 15.0\] multiplying high-severity cell resistance in LandscapeConnectivity.jl, propagated into bottleneck N_e and PVA extinction risk. | Post-fire telemetry, PIT-tag movement, and landscape-genetic F_ST / isolation-by-resistance sampling across paired burned and unburned tributary junctions over 1-5 years post-fire. |
| `gap_landowner_bid_shading` | `landowner_bid_shading_factor` | `high` | Landowner strategic bid-shading and information-rent extraction in multi-round watershed fuel-treatment procurement auctions are empirically unquantified. | Heavy bid shading erodes the cost advantage of discriminatory auctions over VCG mechanisms or fixed-price contracts, reducing hectares of fuel break and reserve connectivity procured under a fixed budget. | Credal-set and auction-mechanism comparison (reverse_auction_vcg vs reverse_auction_discriminatory in SocioEcologicalGames.jl) across bid-shading factor \[0.0, 0.60\]. | Controlled field-auction pilot comparing discriminatory pay-as-bid versus truthful VCG/uniform-price rounds coupled with post-auction private-cost audits and landowner choice experiments. |
| `gap_fuel_moisture_nonstationarity` | `fuel_moisture_climate_trend` | `high` | Catchment-scale decadal trends in summer dead fine-fuel moisture under compounding heatwaves and drought are non-stationary and poorly constrained. | Lower dead fine-fuel moisture nonlinearly increases Rothermel reaction intensity and rate of spread, shifting optimal reserve placement and boundary-length penalty (BLM) away from static historical fire-hazard maps. | Multi-scenario climate-drift ensemble over \[-0.040, 0.0\] fraction/decade in LandscapeDisturbance.jl, evaluated with minimax-regret and Gamma-maximin decision rules in DecisionAnalysis.jl. | Long-term automated fuel-moisture-stick and microclimate sensor network stratified by elevation, aspect, and canopy thinning treatments across the catchment. |
| `gap_coupled_fire_hydrology_structure` | `structural` | `medium` | Spatially explicit interactions between burn-severity patchiness, hydrophobic soil decay timescales, and threshold debris-flow extirpation of headwater fish reaches are simplified by static SCS-CN shifts. | Lumped Curve Number runoff shifts may misestimate debris-flow probability in steep first- and second-order channels where channel incision drives the majority of sediment yield. | Competing structural comparison of lumped SCS-CN runoff amplification against threshold channel-scour mortality in headwater planning units and CVaR reserve selection. | Paired gauged-catchment monitoring of storm I_30, soil water repellency recovery, suspended-sediment yield, and reach-scale salmonid survival for 5 years post-fire. |

To evaluate which gaps actually alter watershed management decisions,
`DecisionAnalysis.jl` evaluates five candidate strategies across the
$2 \times 2 \times 2 = 8$-state factorial grid crossing post-fire
dispersal resistance multiplier ($1.5$ vs $15.0$), landowner bid-shading
factor ($0.05$ vs $0.60$), and decadal dead fine-fuel moisture trend
($0.0$ vs $-0.040\,\mathrm{decade^{-1}}$). Three priors form a credal
set: a balanced baseline prior, a pessimistic drying/high-shading prior,
and a benign stationary prior.

``` julia
dec = st.decision
act_labels = ["No intervention", "Fuel breaks only", "Static reserve (fixed price)",
              "VCG reserve + fuel break", "Integrated adaptive watershed"]
md_table(["Strategy", "MEU (baseline prior)", "Gamma-maximin (worst prior)", "Minimax regret"],
         [[act_labels[i], dec.meu_res.scores[i], dec.gamma_res.scores[i], dec.regret_res.scores[i]]
          for i in eachindex(act_labels)];
         digits=2)
```

| Strategy | MEU (baseline prior) | Gamma-maximin (worst prior) | Minimax regret |
|:---|---:|---:|---:|
| No intervention | 21.79 | 17.28 | 97.75 |
| Fuel breaks only | 93.11 | 90.39 | 21.8 |
| Static reserve (fixed price) | 14.28 | 9.01 | 104.79 |
| VCG reserve + fuel break | 98.18 | 95.37 | 17.09 |
| Integrated adaptive watershed | 97.31 | 95.44 | 20.58 |

Two striking decision-theoretic results emerge from this comparison:

1.  **Decision-rule sensitivity under severe uncertainty.** Under the
    baseline prior, `MaxExpectedUtility` selects
    `:vcg_reserve_and_fuel_break` ($E[U] = 98.18$, gaining $+76.39$ over
    `:no_intervention`), narrowly ahead of
    `:integrated_adaptive_watershed` ($97.31$). `MinimaxRegret` concurs
    with `:vcg_reserve_and_fuel_break` (worst regret $17.09$ vs
    $20.58$). Under `GammaMaximin` over the credal set, however, the
    ranking flips to `:integrated_adaptive_watershed` ($95.44$ vs
    $95.37$) because severe fuel drying penalises unthinned southern
    fuel approaches.
2.  **Biological sensitivity does not imply value of information.**
    Across the eight states, `:vcg_reserve_and_fuel_break` wins in all
    four stationary-fuel states ($112.98\text{--}113.48$) and under
    low-resistance drying with high bid shading ($87.71$), whereas
    `:integrated_adaptive_watershed` wins whenever fuels dry rapidly
    under low bid shading ($102.05\text{--}102.08$) or under
    simultaneous drying, high resistance, and high shading ($86.31$).
    Consequently, total Expected Value of Perfect Information is
    $\mathrm{EVPI} = 4.880$ utility units (credal Gamma-maximin robust
    EVPI $= 5.116$, spanning $[3.172, 5.168]$), and almost all of it is
    concentrated in just two gaps:
    - **Fuel-moisture climate trend
      (`:gap_fuel_moisture_nonstationarity`)**: $\mathrm{EVPPI} = 4.768$
      ($97.7\%$ of total EVPI) — resolving whether catchment fuels are
      drying is the single decisive research priority.
    - **Landowner bid shading (`:gap_landowner_bid_shading`)**:
      $\mathrm{EVPPI} = 3.147$ ($64.5\%$ of EVPI) — resolving strategic
      markup determines whether a discriminatory procurement tranche
      outperforms pure VCG auctions.
    - **Post-fire dispersal resistance
      (`:gap_postfire_dispersal_resistance`)**:
      $\mathrm{EVPPI} = 0.000$! Despite driving a $79.6\%$ collapse in
      $\mathrm{PC}$ and a sharp drop in $N_e$ under unmitigated fire,
      measuring post-fire stream resistance *in isolation* never changes
      the optimal management choice because fuel-break plus reserve
      protection dominates across both low ($1.5\times$) and high
      ($15\times$) resistance regimes.
    - **Structural fire–hydrology coupling
      (`:gap_coupled_fire_hydrology_structure`)**: replacing lumped
      SCS-CN shifts with reach-scale debris-flow scour thresholds
      primarily elevates the upside of upland fuel reduction under
      extreme storms, reinforcing the priority of monitoring
      microclimate drying alongside paired gauged-catchment sediment
      stations.

Finally, a realistic imperfect field programme combining post-fire
PIT-tag telemetry with an automated fuel-moisture-stick network (four
composite signals with $76\%$ accuracy, study cost $0.35$) achieves an
Expected Value of Sample Information of $\mathrm{EVSI} = 3.104$ and a
strongly positive Expected Net Benefit of Sampling of
$\mathrm{ENBS} = 2.754$.

``` julia
voi = res.voi_summary
md_table(["Value-of-information metric", "Utility units", "Share of EVPI (%)"],
         [["EVPI (all 3 parametric gaps)", voi[:evpi], 100.0],
          ["EVPPI: Fuel-moisture climate trend", voi[:evppi_fuel_moisture_climate_trend],
           100.0 * voi[:evppi_fuel_moisture_climate_trend] / voi[:evpi]],
          ["EVPPI: Landowner bid shading", voi[:evppi_landowner_bid_shading],
           100.0 * voi[:evppi_landowner_bid_shading] / voi[:evpi]],
          ["EVPPI: Post-fire dispersal resistance", max(0.0, voi[:evppi_postfire_dispersal_resistance]),
           100.0 * max(0.0, voi[:evppi_postfire_dispersal_resistance]) / voi[:evpi]],
          ["EVSI: Telemetry + fuel-moisture sensor study", voi[:evsi_telemetry_and_fuel_sensors],
           100.0 * voi[:evsi_telemetry_and_fuel_sensors] / voi[:evpi]],
          ["ENBS: Telemetry + fuel-moisture study (cost = 0.35)", voi[:enbs_telemetry_and_fuel_sensors],
           100.0 * voi[:enbs_telemetry_and_fuel_sensors] / voi[:evpi]],
          ["Robust EVPI (Gamma-maximin; credal [3.17, 5.17])", voi[:robust_evpi_gamma_maximin],
           100.0 * voi[:robust_evpi_gamma_maximin] / voi[:evpi]]];
         digits=3)
```

| Value-of-information metric | Utility units | Share of EVPI (%) |
|:---|---:|---:|
| EVPI (all 3 parametric gaps) | 4.88 | 100.0 |
| EVPPI: Fuel-moisture climate trend | 4.768 | 97.706 |
| EVPPI: Landowner bid shading | 3.147 | 64.477 |
| EVPPI: Post-fire dispersal resistance | 0.0 | 0.0 |
| EVSI: Telemetry + fuel-moisture sensor study | 3.104 | 63.604 |
| ENBS: Telemetry + fuel-moisture study (cost = 0.35) | 2.754 | 56.432 |
| Robust EVPI (Gamma-maximin; credal \[3.17, 5.17\]) | 5.116 | 104.835 |

``` julia
short_acts = ["No action", "Fuel break", "Fixed reserve", "VCG + break", "Integrated"]
x_pos = 1:5
p3a = bar(x_pos .- 0.18, dec.meu_res.scores; bar_width=0.34, color=:steelblue,
          label="MEU (baseline prior)", xticks=(x_pos, short_acts), xrotation=18,
          ylabel="Expected conservation utility", title="Strategy ranking and credal flip",
          ylims=(0, 134), legend=:topleft)
bar!(p3a, x_pos .+ 0.18, dec.gamma_res.scores; bar_width=0.34, color=:darkorange,
     label="Gamma-maximin (worst prior)")

voi_names = ["EVPI", "EVPPI:\nMoisture", "EVPPI:\nShading", "EVPPI:\nResist.", "EVSI:\nStudy", "ENBS:\nStudy"]
voi_vals = [voi[:evpi], voi[:evppi_fuel_moisture_climate_trend],
            voi[:evppi_landowner_bid_shading],
            max(0.0, voi[:evppi_postfire_dispersal_resistance]),
            voi[:evsi_telemetry_and_fuel_sensors], voi[:enbs_telemetry_and_fuel_sensors]]
voi_cols = [:navy, :steelblue, :teal, :gray, :darkorange, :forestgreen]

p3b = bar(1:6, voi_vals; color=voi_cols, legend=false,
          xticks=(1:6, voi_names), ylabel="Value of information (utility units)",
          title="VOI decomposition across knowledge gaps", ylims=(0, 5.8))
for (i, v) in enumerate(voi_vals)
    annotate!(p3b, i, v + 0.22, text(string(round(v; digits=2)), 8, :center))
end

fig3 = plot(p3a, p3b; layout=(1, 2), size=(880, 390), margin=5Plots.mm,
            bottom_margin=8Plots.mm, titlefontsize=10, guidefontsize=9, tickfontsize=8,
            legendfontsize=8)
png_figure(fig3)
```

![](01_wildfire_watershed_reserves_files/figure-commonmark/cell-12-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Anderson1982" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Anderson, Hal E. 1982. *Aids to Determining Fuel Models for Estimating Fire Behavior*. General Technical Report INT-122. USDA Forest Service, Intermountain Forest; Range Experiment Station. <https://doi.org/10.2737/INT-GTR-122>.

```@raw html
</div>
```

```@raw html
<div id="ref-Beyer2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Beyer, Hawthorne L., Yann Dujardin, Matthew E. Watts, and Hugh P. Possingham. 2016. “Solving Conservation Planning Problems with Integer Linear Programming.” *Ecological Modelling* 328: 14–22. <https://doi.org/10.1016/j.ecolmodel.2016.02.005>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dunham2003" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dunham, Jason B., Bruce E. Rieman, and Gabriel J. Chandler. 2003. “Effects of Fire on Fish Populations: Landscape Perspectives on Persistence of Native Fishes and Nonnative Fish Invasions.” *Forest Ecology and Management* 178 (1–2): 183–96. <https://doi.org/10.1016/S0378-1127(03)00061-6>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ferraro2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ferraro, Paul J. 2008. “Asymmetric Information and Contract Design for Payments for Environmental Services.” *Ecological Economics* 65 (4): 810–21. <https://doi.org/10.1016/j.ecolecon.2007.07.029>.

```@raw html
</div>
```

```@raw html
<div id="ref-Frankham2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Frankham, Richard, Corey J. A. Bradshaw, and Barry W. Brook. 2014. “Genetics in Conservation Management: Revised Recommendations for the 50/500 Rules, Red List Criteria and Population Viability Analyses.” *Biological Conservation* 170: 56–63. <https://doi.org/10.1016/j.biocon.2013.12.036>.

```@raw html
</div>
```

```@raw html
<div id="ref-LataczLohmann1997" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Latacz-Lohmann, Uwe, and Carel Van der Hamsvoort. 1997. “Auctioning Conservation Contracts: A Theoretical Analysis and an Application.” *American Journal of Agricultural Economics* 79 (2): 407–18. <https://doi.org/10.2307/1244139>.

```@raw html
</div>
```

```@raw html
<div id="ref-MargulesPressey2000" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Margules, C. R., and R. L. Pressey. 2000. “Systematic Conservation Planning.” *Nature* 405 (6783): 243–53. <https://doi.org/10.1038/35012251>.

```@raw html
</div>
```

```@raw html
<div id="ref-McRae2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

McRae, Brad H., Brett G. Dickson, Timothy H. Keitt, and Viral B. Shah. 2008. “Using Circuit Theory to Model Connectivity in Ecology, Evolution, and Conservation.” *Ecology* 89 (10): 2712–24. <https://doi.org/10.1890/07-1861.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-MoodyMartin2001a" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Moody, John A., and Deborah A. Martin. 2001a. “Initial Hydrologic and Geomorphic Response Following a Wildfire in the Colorado Front Range.” *Earth Surface Processes and Landforms* 26 (10): 1049–70. <https://doi.org/10.1002/esp.253>.

```@raw html
</div>
```

```@raw html
<div id="ref-MoodyMartin2001b" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Moody, John A., and Deborah A. Martin. 2001b. “Post-Fire, Rainfall Intensity–Peak Discharge Relations for Three Mountainous Watersheds in the Western USA.” *Hydrological Processes* 15 (15): 2981–93. <https://doi.org/10.1002/hyp.386>.

```@raw html
</div>
```

```@raw html
<div id="ref-MoodyMartin2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Moody, John A., and Deborah A. Martin. 2009. “Synthesis of Sediment Yields After Wildland Fire in Different Rainfall Regimes in the Western United States.” *International Journal of Wildland Fire* 18 (1): 96–115. <https://doi.org/10.1071/WF07162>.

```@raw html
</div>
```

```@raw html
<div id="ref-OGrady2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

O’Grady, Julian J., Barry W. Brook, David H. Reed, Jonathan D. Ballou, David W. Tonkyn, and Richard Frankham. 2006. “Realistic Levels of Inbreeding Depression Strongly Affect Extinction Risk in Wild Populations.” *Biological Conservation* 133 (1): 42–51. <https://doi.org/10.1016/j.biocon.2006.05.016>.

```@raw html
</div>
```

```@raw html
<div id="ref-PalstraFraser2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Palstra, Friso P., and Dylan J. Fraser. 2012. “Effective/Census Population Size Ratio Estimation: A Compendium and Appraisal.” *Ecology and Evolution* 2 (9): 2357–65. <https://doi.org/10.1002/ece3.329>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rothermel1972" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rothermel, Richard C. 1972. *A Mathematical Model for Predicting Fire Spread in Wildland Fuels*. Research Paper INT-115. USDA Forest Service, Intermountain Forest; Range Experiment Station.

```@raw html
</div>
```

```@raw html
<div id="ref-SauraPascualHortal2007" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Saura, Santiago, and Lucía Pascual-Hortal. 2007. “A New Habitat Availability Index to Integrate Connectivity in Landscape Conservation Planning: Comparison with Existing Indices and Application to a Case Study.” *Landscape and Urban Planning* 83 (2–3): 91–103. <https://doi.org/10.1016/j.landurbplan.2007.03.005>.

```@raw html
</div>
```

```@raw html
<div id="ref-ScottBurgan2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Scott, Joe H., and Robert E. Burgan. 2005. *Standard Fire Behavior Fuel Models: A Comprehensive Set for Use with Rothermel’s Surface Fire Spread Model*. General Technical Report RMRS-GTR-153. USDA Forest Service, Rocky Mountain Research Station. <https://doi.org/10.2737/RMRS-GTR-153>.

```@raw html
</div>
```

```@raw html
<div id="ref-Soulis2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Soulis, Konstantinos X. 2018. “Estimation of SCS Curve Number Variation Following Forest Fires.” *Hydrological Sciences Journal* 63 (9): 1332–46. <https://doi.org/10.1080/02626667.2018.1501482>.

```@raw html
</div>
```

```@raw html
<div id="ref-SpringerHawkins2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Springer, Everett P., and Richard H. Hawkins. 2005. “Curve Number and Peakflow Responses Following the Cerro Grande Fire on a Small Watershed.” *Proceedings of the 2005 Watershed Management Conference: Managing Watersheds for Human and Natural Impacts* (Reston, VA), 459–70. <https://doi.org/10.1061/40794(179)41>.

```@raw html
</div>
```

```@raw html
<div id="ref-Stoneham2003" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Stoneham, Gary, Vivek Chaudhri, Arthur Ha, and Loris Strappazzon. 2003. “Auctions for Conservation Contracts: An Empirical Examination of Victoria’s BushTender Trial.” *Australian Journal of Agricultural and Resource Economics* 47 (4): 477–500. <https://doi.org/10.1111/j.1467-8489.2003.t01-1-00224.x>.

```@raw html
</div>
```

```@raw html
</div>
```
