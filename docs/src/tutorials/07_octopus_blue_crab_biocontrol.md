# Adriatic Octopus vulgaris–Callinectes sapidus Biocontrol Synthesis
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Trophic Food-Web Reactivity and the Seadrift-Style Hydra
    Rebound](#trophic-food-web-reactivity-and-the-seadrift-style-hydra-rebound)
  - [Spatial Salinity Refuges in the 2D Coastal–Lagoon Cellular
    Automaton](#spatial-salinity-refuges-in-the-2d-coastallagoon-cellular-automaton)
- [Explicit Knowledge Gaps, MI-vs-EVSI Rank Reversal, and Adaptive
  Management](#explicit-knowledge-gaps-mi-vs-evsi-rank-reversal-and-adaptive-management)
  - [Risk-Sensitive Decision Analysis and the MI-vs-EVSI Rank
    Reversal](#risk-sensitive-decision-analysis-and-the-mi-vs-evsi-rank-reversal)
  - [4-Season Dynamic Adaptive
    Management](#4-season-dynamic-adaptive-management)
- [References](#references)

## Ecological Context and Management Problem

The rapid expansion of the invasive Atlantic blue crab (*Callinectes
sapidus*) across Mediterranean and Adriatic coastal lagoons—from Sicily
and Lesina to Comacchio and the Po Delta—has devastated native Manila
and grooved carpet-shell clam aquaculture (*Ruditapes* spp.) and
reshaped lagoonal food webs (Clavero et al. 2022; Mancinelli et al.
2021, 2024; Cannarozzi et al. 2023; Castriota et al. 2022, 2024). Winter
juvenile recruitment reaches $15 \pm 8\text{ ind m}^{-2}$ in
Mediterranean lagoons (Marchessaux et al. 2023), while northern and
central Adriatic trapping surveys document intense spatial heterogeneity
across coastal–lagoon gradients (Shauer et
al. 2026). Alongside commercial crab fisheries and soft-shell
harvesting (Mancinelli et al. 2017; Cilenti et al. 2024), regional
managers have explored native predator augmentation—notably conserving
or augmenting the common octopus (*Octopus vulgaris*), including
Emilia-Romagna’s 2026 **Octo-Blu** pilot releasing roughly 150,000
hatchery paralarvae.

Enthusiasm for octopus biocontrol rests on genuine physiological
capacity: in western Mediterranean captive trials, ~2 kg adult *O.
vulgaris* consumed up to $415\text{ g d}^{-1}$ of blue-crab soft tissue
($53.9\%$ of whole-crab wet mass), and ~1 kg subadults averaged
$272\text{ g d}^{-1}$ (Falco et al. 2025). Wild *O. vulgaris* predation
has also been documented on four seaward-migrating ovigerous *C.
sapidus* females (Fernández et al. 2025), each carrying
$0.99\text{--}2.16\text{ million}$ eggs (Marchessaux et al. 2023; Hines
2007). Yet translating captive consumption into Adriatic clam-bed
protection confronts five mechanistic constraints that can reverse naive
policy intuition:

1.  **Salinity refuges and restricted foraging scale:** Stenohaline
    marine *O. vulgaris* occurs at natural coastal densities of
    $1.4\text{--}10.9\text{ ind ha}^{-1}$ with a median foraging
    activity radius of $121.8\text{ m}$ around rocky dens
    (Arechavala-Lopez et al. 2019; Katsanevakis and Verriopoulos 2006),
    and cannot persist inside warm brackish inner-lagoon nurseries where
    juvenile *C. sapidus* recruit (Garside et al. 2015; Marchessaux et
    al. 2023). Predator contact is therefore bottlenecked at marine
    coastal barriers and tidal inlets (Raymond et al. 2020).
2.  **Semelparity, shelter overcompensation, and prey switching:** *O.
    vulgaris* lives only 12–20 months before post-brooding senescence
    (Mangold 1983; Zaragoza et al. 2026), experiences strong
    overcompensatory Shepherd stock–recruitment limitation tied to
    shelter availability \[$\beta \approx 1.8$ in Atlantic stocks;
    Roa-Ureta et al. (2021)\], shifts ontogenetically toward generalist
    finfish/bivalve diets around $11\text{ cm}$ mantle length (Zaragoza
    et al. 2026; Baba et al. 2024), faces a crab carapace-width size
    refuge near $70\text{ mm}$ (Livore et al. 2025), and suffers severe
    paralarval aquaculture survival and welfare bottlenecks
    (Powell 2022) as well as poaching risk around marine reserves (Noè
    et al. 2018).
3.  **Hydra cannibalism rebounds under adult-biased trapping:** Because
    large *Callinectes* intensely cannibalise conspecific juveniles
    (Hines 2007), selective adult removal via baited traps can trigger a
    compensatory juvenile explosion—the ecological **Hydra effect**
    (Abrams 2009) observed catastrophically during invasive green crab
    (*Carcinus maenas*) eradication in Seadrift Lagoon, California
    (Grosholz et al. 2021).
4.  **Isotopic monitoring distortion:** Controlled diet studies in the
    Ebro Delta revealed a $-1.1\text{ per mil}$ $\delta^{15}\mathrm{N}$
    trophic fractionation shift for blue-crab consumption \[opposite the
    canonical $+3.4\text{ per mil}$ assumption; Prado et al. (2024)\],
    severely degrading uncorrected stable-isotope diet proxies.
5.  **Monitoring triage under open-Adriatic larval advection:**
    Distinguishing locally driven Hydra dynamics from open-Adriatic
    megalopal immigration creates a textbook **Shannon mutual
    information (MI) versus Expected Value of Sample Information (EVSI)
    rank reversal** (Canessa et al. 2015).

## Evidence Base and Parameter Provenance

We load the vignette helpers and audit Case Study 07’s 17 parameters (9
empirical Mediterranean/Adriatic parameters, 2 proxy-taxon transfers,
and 6 explicit knowledge gaps).

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = octopus_blue_crab_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Adriatic / Mediterranean parameters", prov.grade_counts[:empirical]],
        ["Proxy-taxon parameters (Shepherd beta, crab size refuge)", prov.grade_counts[:proxy_taxon]],
        ["Explicit :knowledge_gap parameters", prov.grade_counts[:knowledge_gap]],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                                      | Count |
|:---------------------------------------------------------|------:|
| Total audited parameters                                 |    17 |
| Empirical Adriatic / Mediterranean parameters            |     9 |
| Proxy-taxon parameters (Shepherd beta, crab size refuge) |     2 |
| Explicit :knowledge_gap parameters                       |     6 |
| Structured KnowledgeGap records                          |     6 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Captive adult O. vulgaris blue-crab soft-tissue intake** (`octo_adult_soft_intake_g_d`) | 415.0 \[272.0, 415.0\] | g day^-1 | `:empirical` | Western Mediterranean captive trials (15 octopuses, 18 C, salinity 36.5) — 415 g/d in ~2 kg adults; 272 g/d mean in ~1 kg subadults (329/299/190 g/d across small/large/XL crabs). Upper capacity only, not field kill rate. | (Falco et al. 2025) |
| **Edible soft-tissue fraction of whole C. sapidus wet mass** (`crab_soft_tissue_fraction`) | 0.539 \[0.443, 0.635\] | proportion | `:empirical` | Mediterranean Callinectes sapidus — 53.9 +/- 9.6% of whole-crab wet mass used to convert soft-tissue consumption into whole-crab equivalents. | (Falco et al. 2025) |
| **Natural settled O. vulgaris coastal density** (`octo_settled_density_ha`) | 5.25 \[1.4, 10.9\] | ind ha^-1 | `:empirical` | Mallorca coastal reefs (PIT-tag SCR, 72 tagged) and Eastern Mediterranean SCUBA transects — Declined from 8.0 (5.8-10.9) to 2.5 (1.4-4.2) ind/ha over 6 months; loss confounds mortality and emigration. | (Arechavala-Lopez et al. 2019; Katsanevakis and Verriopoulos 2006) |
| **Settled O. vulgaris median activity radius around dens** (`octo_activity_radius_m`) | 121.8 \[94.3, 152.7\] | m | `:empirical` | Mallorca PIT-tag open spatial capture-recapture — Median activity radius 121.8 m (95% CI 94.3-152.7 m, ~4.6 ha home range), defining coastal reef foraging scale. | (Arechavala-Lopez et al. 2019) |
| **O. vulgaris semelparous lifespan** (`octo_semelparous_lifespan_mo`) | 16.0 \[12.0, 20.0\] | months | `:empirical` | Balearic Islands and Western Mediterranean — 12-20 month semelparous life cycle (74,985-291,759 oocytes per female); post-brooding senescence dissipates single-pulse stocking gains. | (Zaragoza et al. 2026; Mangold 1983) |
| **O. vulgaris mantle length at ontogenetic diet shift** (`octo_diet_shift_ml_cm`) | 11.0 \[10.0, 12.0\] | cm ML | `:empirical` | Balearic Islands Western Mediterranean — Ontogenetic diet shift toward finfish and generalist prey near ~11 cm mantle length limits crustacean specialisation. | (Zaragoza et al. 2026) |
| **Early juvenile C. sapidus winter lagoon density** (`crab_winter_juv_density_m2`) | 15.0 \[7.0, 23.0\] | ind m^-2 | `:empirical` | Mediterranean and Adriatic lagoonal surveys (Sicily, Lesina, Northern Adriatic) — 15 +/- 8 ind m^-2 winter juvenile recruitment pulses across Mediterranean lagoons with pronounced Adriatic spatial heterogeneity. | (Marchessaux et al. 2023; Shauer et al. 2026; Mancinelli et al. 2024) |
| **Clutch fecundity of migrating ovigerous C. sapidus females** (`crab_ovigerous_fecundity_m`) | 1.575 \[0.99, 2.16\] | million eggs | `:empirical` | Mediterranean Sea coastal migration corridors — Sept-Oct seaward-migrating ovigerous females carry 0.99-2.16 million eggs; wild O. vulgaris predation confirmed on 4 migrating females. | (Marchessaux et al. 2023; Hines 2007; Fernández et al. 2025) |
| **Experimental delta15N trophic fractionation shift for blue-crab diet** (`prado_d15n_fractionation_bias`) | -1.1 \[-1.5, -0.5\] | permil | `:empirical` | Ebro Delta open coastal waters — -1.1 permil fractionation shift (opposite to canonical +3.4 permil enrichment), degrading uncorrected stable-isotope diet monitoring EVSI. | (Prado et al. 2024) |
| **Shepherd stock-recruitment overcompensation exponent for O. vulgaris** (`shepherd_overcomp_beta`) | 1.8 \[1.1, 2.2\] | dimensionless | `:proxy_taxon` | Asturias Bay of Biscay 19-season depletion models (Atlantic stock proxy) — Strong overcompensatory Shepherd recruitment indicating shelter/den limitation; transferred as Atlantic stock proxy to Adriatic O. vulgaris. | (Roa-Ureta et al. 2021) |
| **Carapace-width prey size refuge from subadult octopus predation** (`crab_size_refuge_cw_mm`) | 70.0 \[60.0, 85.0\] | mm CW | `:proxy_taxon` | Octopus tehuelchus-Carcinus maenas experiments (proxy) + Falco2025 XL C. sapidus — ~70 mm CW refuge with larger crabs counter-attacking and using sandy burial refuge, corroborated by declining subadult O. vulgaris intake on XL crabs. | (Livore et al. 2025; Falco et al. 2025) |
| **Realised field C. sapidus diet share and functional-response curvature** (`field_crab_diet_share`) | 0.45 \[0.15, 0.85\] | proportion | `:knowledge_gap` | Unmeasured in wild Adriatic O. vulgaris populations — Captive trials and 3 wild sightings do not identify field diet fraction, Type-II vs Type-III switching, or non-target clam grazing. | (Falco et al. 2025; Fernández et al. 2025; Zaragoza et al. 2026; Baba et al. 2024) |
| **Spatio-temporal overlap between marine O. vulgaris and lagoonal C. sapidus** (`salinity_habitat_overlap`) | 0.45 \[0.15, 0.85\] | proportion | `:knowledge_gap` | Unmeasured in northern Adriatic lagoon-barrier complexes — Stenohaline marine O. vulgaris cannot persist inside warm brackish inner-lagoon crab nurseries, restricting contact largely to tidal inlets. | (Garside et al. 2015; Arechavala-Lopez et al. 2019; Marchessaux et al. 2023; Shauer et al. 2026) |
| **Paralarval-to-benthic-settlement survival of stocked O. vulgaris** (`paralarval_to_settled_survival`) | 0.002 \[0.0001, 0.02\] | probability | `:knowledge_gap` | Unmeasured in Emilia-Romagna 2026 Octo-Blu pilot (~150,000 paralarvae) — No published release-to-settlement survival curve or BACI crab decline exists; paralarval culture carries severe welfare bottlenecks. | (Powell 2022; Zaragoza et al. 2026; Roa-Ureta et al. 2021) |
| **Adult-on-juvenile cannibalism coefficient driving Hydra rebounds** (`crab_cannibalism_kappa`) | 0.02 \[0.004, 0.046\] | ha ind^-1 | `:knowledge_gap` | Unmeasured in Adriatic C. sapidus (structural warning from Seadrift Lagoon C. maenas) — Strong adult-on-juvenile cannibalism creates a Seadrift-style Hydra rebound under adult-biased baited trapping. | (Grosholz et al. 2021; Abrams 2009; Hines 2007) |
| **Illegal or unreported fishing mortality on protected O. vulgaris** (`illegal_unreported_octo_mort`) | 0.004 \[0.001, 0.012\] | day^-1 | `:knowledge_gap` | Unmeasured around Adriatic artificial reefs and no-take reserves — PIT-tag loss confounds mortality and emigration; MPA predator control relies critically on enforcement compliance. | (Arechavala-Lopez et al. 2019; Noè et al. 2018; Katsanevakis and Verriopoulos 2006) |
| **External open-Adriatic crab larval advection flux** (`adriatic_larval_immigration`) | 0.8 \[0.05, 2.5\] | ind ha^-1 day^-1 | `:knowledge_gap` | Unmeasured per lagoon across expanding Adriatic subpopulations — Open coastal megalopal advection can swamp local predator suppression even when local ovigerous females are intercepted. | (Shauer et al. 2026; Marchessaux et al. 2023; Mancinelli et al. 2024, 2021; Castriota et al. 2024; Clavero et al. 2022) |

## Multi-Package Mechanistic Analysis

We run `run_octopus_blue_crab(seed=2026)` across five management
strategies: `:no_intervention`, `:octopus_fishery_closure`,
`:adult_biased_crab_trapping`, `:inlet_targeted_combined` (combining
octopus fishery closure, tidal-inlet den enhancement, and size-balanced
crab trapping), and `:paralarval_stocking`.

``` julia
res = run_octopus_blue_crab(seed=2026)

actions = [:no_intervention, :octopus_fishery_closure, :adult_biased_crab_trapping,
           :inlet_targeted_combined, :paralarval_stocking]
action_labels = ["No intervention", "Octopus fishery closure", "Adult-biased trapping",
                 "Inlet-targeted combined", "Paralarval stocking"]

ode_ev = res.stages.trophic_ode.action_evals
rows_ode = [
    [
        lbl,
        ode_ev[a].mean_clams,
        ode_ev[a].final_clams,
        ode_ev[a].peak_juv,
        ode_ev[a].final_adults,
        ode_ev[a].final_octos,
        ode_ev[a].recovery_debt,
        ode_ev[a].payoff,
    ]
    for (a, lbl) in zip(actions, action_labels)
]

md_table(
    ["Action", "Mean clams (kg/ha)", "Final clams (kg/ha)", "Peak juv. crabs", "Final adults", "Final octopuses", "Recovery debt", "Baseline payoff"],
    rows_ode;
    digits=2,
)
```

| Action | Mean clams (kg/ha) | Final clams (kg/ha) | Peak juv. crabs | Final adults | Final octopuses | Recovery debt | Baseline payoff |
|:---|---:|---:|---:|---:|---:|---:|---:|
| No intervention | 247.76 | 192.77 | 60.41 | 53.26 | 12.6 | 112.12 | 223.02 |
| Octopus fishery closure | 278.21 | 261.12 | 70.41 | 28.42 | 28.97 | 81.69 | 256.52 |
| Adult-biased trapping | 308.94 | 282.72 | 87.83 | 19.01 | 12.6 | 50.85 | 279.14 |
| Inlet-targeted combined | 369.48 | 387.51 | 48 | 1.56 | 42.43 | 9.96 | 251.6 |
| Paralarval stocking | 263.07 | 221.64 | 65.27 | 43.19 | 17.82 | 96.8 | 204.43 |

### Trophic Food-Web Reactivity and the Seadrift-Style Hydra Rebound

The 4-guild `FoodWebDynamics` allometric trophic network (clams,
juvenile crabs, adult crabs, octopus; connectance $0.375$, octopus
trophic level $2.83$) is asymptotically stable (asymptotic resilience
$0.011$) yet displays positive **transient reactivity** ($+0.298$),
signalling short-term disturbance amplification; the linearised
`CommunityMatrices` GLV interaction matrix confirms positive resilience
($0.118$) with non-reactive damping ($-0.084$).

In the 360-day seasonal ODE at baseline cannibalism
($\kappa_c = 0.020\text{ ha ind}^{-1}$), `:inlet_targeted_combined`
protects clam beds most effectively—lifting final biomass from $192.8$
to $387.5\text{ kg ha}^{-1}$ and cutting normalised recovery debt from
$112.1$ to $10.0$—whereas single-pulse `:paralarval_stocking` adds
barely $28.8\text{ kg ha}^{-1}$ over no intervention because Shepherd
shelter crowding and low settlement survival ($s_p = 0.002$) dissipate
the release. Crucially, contrasting weak ($\kappa_c = 0.002$) against
strong ($\kappa_c = 0.044$) cannibalism reveals why
`:adult_biased_crab_trapping` is deceptive at the point baseline: under
strong cannibalism, removing adult crabs triggers a severe **Hydra
rebound**, driving peak juvenile crabs to
$122.4\text{ ind ha}^{-1}$—nearly double the $64.1\text{ ind ha}^{-1}$
observed under `:no_intervention` and well past the
$95\text{ ind ha}^{-1}$ clam-recruitment damage threshold!

``` julia
pal_oct = ["#4D4D4D", "#0072B2", "#D55E00", "#009E73", "#CC79A7"]

p1 = plot(; xlabel="Days (annual seasonal cycle)", ylabel="Ruditapes clam biomass (kg/ha)",
          title="360-day clam-bed trajectories (baseline)", legend=:bottomleft,
          ylims=(150, 415))
for (i, (a, lbl)) in enumerate(zip(actions, action_labels))
    ev = ode_ev[a]
    plot!(p1, ev.ts, ev.clams; label=lbl, color=pal_oct[i], lw=2.3)
end

h_none = res.stages.trophic_ode.hydra_none_strong
h_weak = res.stages.trophic_ode.hydra_trap_weak
h_str = res.stages.trophic_ode.hydra_trap_strong

p2 = plot(h_str.ts, h_str.juv;
          label="Adult trapping (strong Hydra, peak $(fmt(h_str.peak_juv; digits=1)))",
          color="#D55E00", lw=2.5, xlabel="Days", ylabel="Juvenile blue crabs (ind/ha)",
          title="Hydra cannibalism rebound", legend=:topleft,
          ylims=(0, 178))
plot!(p2, h_weak.ts, h_weak.juv;
      label="Adult trapping (weak Hydra, peak $(fmt(h_weak.peak_juv; digits=1)))",
      color="#E69F00", lw=2.3, ls=:dash)
plot!(p2, h_none.ts, h_none.juv;
      label="No intervention (strong Hydra, peak $(fmt(h_none.peak_juv; digits=1)))",
      color="#4D4D4D", lw=2.2)
hline!(p2, [95.0]; color=:black, ls=:dot, lw=1.4, label="Juvenile damage threshold (95)")

fig1 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=7Plots.mm, top_margin=3Plots.mm)
png_figure(fig1)
```

![](07_octopus_blue_crab_biocontrol_files/figure-commonmark/cell-5-output-1.png)

### Spatial Salinity Refuges in the 2D Coastal–Lagoon Cellular Automaton

The `CellularAutomataCore` 2D grid ($18 \times 24$ cells at ~100 m
resolution; `GaussianKernel(1.22)` matching the $121.8\text{ m}$
foraging radius from Arechavala-Lopez et al. (2019)) explicitly
separates a brackish inner lagoon (columns 1–12, zero octopus survival),
a tidal-inlet migration corridor (columns 13–14), and an open marine
coast (columns 15–24).

``` julia
ca = res.stages.spatial_ca
md_table(
    ["Reef siting strategy", "Inner lagoon crab frac.", "Tidal inlet crab frac.", "Marine coast crab frac.", "Total crab frac.", "Octopus frac.", "Moran's I"],
    [
        ["No reef enhancement", ca.baseline.lagoon_crab_frac, ca.baseline.inlet_crab_frac,
         ca.baseline.coast_crab_frac, ca.baseline.total_crab_frac, ca.baseline.octo_frac, ca.baseline.morans_i],
        ["Dispersed offshore reefs", ca.offshore_reefs.lagoon_crab_frac, ca.offshore_reefs.inlet_crab_frac,
         ca.offshore_reefs.coast_crab_frac, ca.offshore_reefs.total_crab_frac, ca.offshore_reefs.octo_frac, ca.offshore_reefs.morans_i],
        ["Inlet bottleneck reefs", ca.inlet_reefs.lagoon_crab_frac, ca.inlet_reefs.inlet_crab_frac,
         ca.inlet_reefs.coast_crab_frac, ca.inlet_reefs.total_crab_frac, ca.inlet_reefs.octo_frac, ca.inlet_reefs.morans_i],
    ];
    digits=3,
)
```

| Reef siting strategy | Inner lagoon crab frac. | Tidal inlet crab frac. | Marine coast crab frac. | Total crab frac. | Octopus frac. | Moran’s I |
|:---|---:|---:|---:|---:|---:|---:|
| No reef enhancement | 0.884 | 0.889 | 0.917 | 0.898 | 0.002 | 0.007 |
| Dispersed offshore reefs | 0.884 | 0.889 | 0.739 | 0.824 | 0.028 | 0.13 |
| Inlet bottleneck reefs | 0.88 | 0.028 | 0.656 | 0.715 | 0.148 | 0.52 |

Across every reef configuration, brackish inner-lagoon crab occupancy
remains near $88\%$ ($88.4\%$ baseline, $88.4\%$ offshore reefs,
$88.0\%$ inlet reefs): stenohaline octopuses cannot suppress
inner-lagoon crab nurseries. However, siting artificial dens directly
across the **tidal-inlet migration bottleneck** slashes inlet crab
occupancy from $88.9\%$ to $2.8\%$, lowers marine-coast crab occupancy
from $91.7\%$ to $65.6\%$, and boosts settled octopus occupancy more
than five-fold over offshore reefs ($14.8\%$ vs $2.8\%$), creating sharp
spatial segregation (Moran’s $I = 0.520$).

``` julia
ca_cmap = Plots.cgrad(["#E6F0FA", "#D55E00", "#0072B2"], 3; categorical=true)

function _plot_ca_panel(mat, ttl)
    p = heatmap(Float64.(mat); c=ca_cmap, clims=(0.0, 2.0), colorbar=false,
                xlabel="Lagoon (1-12) | Inlet | Coast (15-24)", ylabel="Alongshore (100 m)",
                title=ttl, aspect_ratio=:equal, xlims=(0.5, 24.5), ylims=(0.5, 18.5))
    vline!(p, [12.5, 14.5]; color=:black, ls=:dash, lw=1.6, label="")
    return p
end

p_ca1 = _plot_ca_panel(ca.baseline.final_state, "Baseline (total crab 89.8%)")
p_ca2 = _plot_ca_panel(ca.offshore_reefs.final_state, "Offshore reefs (82.4%)")
p_ca3 = _plot_ca_panel(ca.inlet_reefs.final_state, "Inlet reefs (inlet crab 2.8%)")

fig2 = plot(p_ca1, p_ca2, p_ca3; layout=(1, 3), size=(980, 320),
            left_margin=5Plots.mm, bottom_margin=6Plots.mm, top_margin=3Plots.mm)
png_figure(fig2)
```

![](07_octopus_blue_crab_biocontrol_files/figure-commonmark/cell-7-output-1.png)

*(Figure legend: pale blue = unoccupied clam bed; orange = invasive blue
crab; dark blue = settled octopus den/forager; vertical dashed lines
delineate the brackish salinity barrier and tidal inlet.)*

## Explicit Knowledge Gaps, MI-vs-EVSI Rank Reversal, and Adaptive Management

Six high- and medium-priority empirical knowledge gaps separate
laboratory intake rates from reliable Adriatic biocontrol policy.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `octo_field_functional_response` | `field_crab_diet_share` | `high` | Wild functional response (Holling II vs Type III switching) and realised diet share of O. vulgaris on C. sapidus versus native bivalves and finfish in the Adriatic. | Prey switching onto native bivalves can reverse net clam-bed conservation outcomes from positive to negative even when octopus abundance rises. | 4-compartment trophic ODE with alternative bivalve grazing and FoodWebDynamics ATN community Jacobian analysis. | Paired den-midden visual and DNA-metabarcoding diet surveys across local blue-crab and bivalve density gradients (avoiding uncorrected delta15N proxies). |
| `octo_salinity_spatial_overlap` | `salinity_habitat_overlap` | `high` | Realised spatial-temporal overlap between stenohaline marine O. vulgaris around coastal barriers and euryhaline C. sapidus inside brackish lagoons. | Low overlap leaves the majority of juvenile crabs inside brackish refuges, rendering dispersed offshore reefs weak relative to tidal-inlet siting or balanced lagoon trapping. | CellularAutomataCore 2D coastal-reef vs brackish-lagoon CA with GaussianKernel(1.22) matching 121.8 m activity radius, plus DecisionAnalysis overlap axis. | Acoustic telemetry of O. vulgaris and C. sapidus paired with continuous salinity and temperature loggers across barrier-spit tidal inlets during Sept-Oct migrations. |
| `octo_paralarval_stocking_survival` | `paralarval_to_settled_survival` | `high` | Post-release paralarval-to-settled survival curve of hatchery-stocked O. vulgaris (Octo-Blu pilot) under coastal currents and Shepherd shelter crowding. | Paralarval stocking outperforms simple fishery closure only if survival exceeds break-even thresholds under low shelter crowding, while carrying welfare burdens. | Explicit Shepherd overcompensatory recruitment term in the 4-compartment ODE comparing stocking against fishery closure and inlet-targeted combined control. | Statolith or genetic parentage marking of released Octo-Blu paralarvae coupled with BACI artificial-den PIT-tag capture-recapture over 18 months. |
| `crab_hydra_cannibalism` | `crab_cannibalism_kappa` | `high` | Strength of adult-on-juvenile cannibalism density dependence in Adriatic C. sapidus populations. | Strong cannibalism creates a Seadrift-style Hydra rebound under adult-biased baited trapping, surging juvenile crab density and degrading CVaR(10%); highest single EVSI target. | Explicit Ricker cannibalism term exp(-kappa_c \* A) in trophic ODE, CVaR(10%) tail risk, EVMI weak-vs-strong Hydra contrast, and JuvenileTrapRatio EVSI. | Multi-season size-structured juvenile quadrat surveys paired with controlled adult-removal vs size-balanced BACI trapping plots in Adriatic lagoons. |
| `octo_illegal_fishing_mortality` | `illegal_unreported_octo_mort` | `medium` | Magnitude of illegal, unreported, or recreational fishing mortality on O. vulgaris occupying nearshore artificial dens and no-take reserves. | High poaching erodes settled predator standing stock needed to depress blue-crab abundance and undermines fishery closure relative to mechanical crab harvests. | Uncertain octopus loss rate in the trophic ODE and seasonal AdaptiveManagement MDP transition probabilities. | Coupled acoustic telemetry (separating emigration from harvest) and anonymised creel and patrol compliance surveys around Adriatic barriers and MPAs. |
| `crab_adriatic_larval_openness` | `adriatic_larval_immigration` | `medium` | Relative share of local lagoon juvenile recruitment arriving from open-Adriatic megalopal advection versus locally spawned ovigerous females. | High larval openness lowers bivalve returns across all local interventions yet yields lower EVSI than Hydra trap-ratio surveys despite higher Shannon mutual information. | Explicit open-vs-closed uncertainty axis in EcologicalMonitoring ObservationChannel comparison demonstrating MI-vs-EVSI rank reversal. | Biophysical hydrodynamic particle-tracking validated against genetic parentage and microchemistry of settling megalopae across Adriatic inlets. |

Each gap governs a distinct failure mode:

- **Field functional response (`octo_field_functional_response`):**
  Ontogenetic switching onto native bivalves (Zaragoza et al. 2026; Baba
  et al. 2024) can turn predator enhancement into a net clam loss.
- **Salinity overlap (`octo_salinity_spatial_overlap`):** Determines
  whether predator interception at tidal inlets captures enough
  migrating females to suppress coastal crab damage.
- **Paralarval stocking survival
  (`octo_paralarval_stocking_survival`):** Under Shepherd shelter
  crowding (Roa-Ureta et al. 2021), stocking fails unless post-release
  settlement survival far exceeds current aquaculture expectations
  (Powell 2022).
- **Hydra cannibalism strength (`crab_hydra_cannibalism`):** Dominates
  downside tail risk by flipping baited adult trapping from apparently
  attractive to catastrophic (Grosholz et al. 2021; Abrams 2009).
- **Illegal octopus harvest (`octo_illegal_fishing_mortality`):** Erodes
  standing predator biomass around artificial dens and marine reserves
  (Noè et al. 2018; Arechavala-Lopez et al. 2019).
- **Open-Adriatic larval openness (`crab_adriatic_larval_openness`):**
  External megalopal advection (Shauer et
  al. 2026; Clavero et al. 2022) lowers baseline clam yields
  across all local strategies without altering which local control works
  best.

### Risk-Sensitive Decision Analysis and the MI-vs-EVSI Rank Reversal

Across the 8-state decision table (crossing Hydra cannibalism strength,
open-Adriatic larval advection, and salinity overlap),
`:inlet_targeted_combined` wins under **Max Expected Utility** ($226.03$
vs $198.87$ for adult trapping), **Minimax Regret** ($61.61$ vs
$116.87$), and **CVaR(10%) tail risk** ($166.48$ vs $90.33$ for adult
trapping and $-12.95$ for paralarval stocking). Total EVPI is $14.44$
payoff units; structural **EVMI** contrasting weak- vs strong-Hydra
sub-models equals $8.89$ (matching
$\mathrm{EVPPI}_{\text{Hydra}} = 8.89$), followed by salinity overlap
($\mathrm{EVPPI} = 2.68$), while larval openness yields
$\mathrm{EVPPI} \approx 0.00$.

Bridging `EcologicalMonitoring.ObservationChannel` directly into
`DecisionAnalysis.evsi` demonstrates a striking **Shannon Mutual
Information vs EVSI rank reversal**:

``` julia
mon = res.stages.monitoring
dec = res.stages.decision
adp = res.stages.adaptive
voi = res.voi_summary

md_table(
    ["Monitoring channel", "Target uncertainty", "Shannon MI (bits)", "EVSI (payoff units)", "Decision value?"],
    [
        ["Open-Adriatic plankton tow", "Larval openness", mon.mi_bits.plankton_tow, voi[:evsi_plankton_tow], "Zero (does not flip optimal action)"],
        ["BACI juvenile trap-ratio survey", "Hydra cannibalism", mon.mi_bits.trap_ratio, voi[:evsi_trap_ratio], "High (avoids Hydra trapping failure)"],
        ["Uncorrected delta15N isotopes", "Overlap / diet (Prado 2024 bias)", mon.mi_bits.uncorrected_d15n, voi[:evsi_uncorrected_d15n], "Zero (-1.1 permil fractionation bias)"],
    ];
    digits=3,
)
```

| Monitoring channel | Target uncertainty | Shannon MI (bits) | EVSI (payoff units) | Decision value? |
|:---|---:|---:|---:|---:|
| Open-Adriatic plankton tow | Larval openness | 0.859 | 0.0 | Zero (does not flip optimal action) |
| BACI juvenile trap-ratio survey | Hydra cannibalism | 0.416 | 2.595 | High (avoids Hydra trapping failure) |
| Uncorrected delta15N isotopes | Overlap / diet (Prado 2024 bias) | 0.005 | 0.0 | Zero (-1.1 permil fractionation bias) |

Although high-precision open-Adriatic plankton tows deliver **more than
twice the Shannon mutual information** of noisy BACI juvenile trap-ratio
surveys ($0.859$ vs $0.416$ bits), they yield **zero EVSI ($0.00$)**
because knowing external larval flux shifts payoffs uniformly without
changing the optimal local control. Conversely, BACI juvenile trap-ratio
surveys resolve Hydra cannibalism and deliver
**$\mathrm{EVSI} = 2.59$**—showing why information-theoretic precision
alone is a poor proxy for management value of information (Canessa et
al. 2015). Uncorrected $\delta^{15}\mathrm{N}$ diet surveys (Prado et
al. 2024) perform worst on both metrics ($0.005$ bits MI, $0.00$ EVSI).

### 4-Season Dynamic Adaptive Management

Finally, solving the 4-season `AdaptiveManagement.EcologicalMDP`
(`discount = 0.92`) demonstrates that dynamic seasonal switching
outperforms every static strategy: the optimal policy deploys lower-cost
`:octopus_fishery_closure` during low-pressure spring
(`spring_low_crab`) and escalates to `:inlet_targeted_combined` during
summer crab surge, the autumn ovigerous migration bottleneck, and the
winter juvenile pulse—achieving a mean infinite-horizon value of $716.8$
compared with $608.1$ for static fishery closure (adaptive gain
$+108.7$) and $446.3$ for no intervention.

``` julia
ch_labs = ["Plankton tow\n(larval flux)", "BACI trap ratio\n(Hydra rebound)", "Uncorrected\ndelta15N"]
mi_vals = [mon.mi_bits.plankton_tow, mon.mi_bits.trap_ratio, mon.mi_bits.uncorrected_d15n]
evsi_vals = [voi[:evsi_plankton_tow], voi[:evsi_trap_ratio], voi[:evsi_uncorrected_d15n]]

x_m = collect(1:3)
w_m = 0.32
p1 = bar(x_m .- w_m/2, mi_vals; bar_width=w_m, label="Shannon MI (bits)", color="#56B4E9",
         xticks=(x_m, ch_labs), ylabel="Bits / EVSI units",
         title="MI vs EVSI rank reversal across surveys", ylims=(0, 3.35), legend=:topleft)
bar!(p1, x_m .+ w_m/2, evsi_vals; bar_width=w_m, label="EVSI (payoff units)", color="#D55E00")
for i in 1:3
    annotate!(p1, x_m[i] - w_m/2, mi_vals[i] + 0.11, text(fmt(mi_vals[i]; digits=2), 8, :center))
    annotate!(p1, x_m[i] + w_m/2, evsi_vals[i] + 0.11, text(fmt(evsi_vals[i]; digits=2), 8, :center))
end

season_labs = ["Spring\nlow crab", "Summer\nsurge", "Autumn\nmigration", "Winter\njuv. pulse"]
x_s = collect(1:4)
w_s = 0.25
p2 = bar(x_s .- w_s, adp.static_none_values; bar_width=w_s, label="Static: no intervention", color="#4D4D4D",
         xticks=(x_s, season_labs), ylabel="Infinite-horizon MDP value",
         title="4-season adaptive gain (+$(fmt(adp.adaptive_gain; digits=1)))",
         ylims=(0, 1060), legend=:topright)
bar!(p2, x_s, adp.static_closure_values; bar_width=w_s, label="Static: fishery closure", color="#0072B2")
bar!(p2, x_s .+ w_s, adp.optimal_policy.values; bar_width=w_s, label="Optimal seasonal switching", color="#009E73")
opt_tags = ["Closure", "Combined", "Combined", "Combined"]
for i in 1:4
    annotate!(p2, x_s[i] + w_s, adp.optimal_policy.values[i] + 32, text(opt_tags[i], 7, :center))
end

fig3 = plot(p1, p2; layout=(1, 2), size=(940, 390),
            left_margin=6Plots.mm, bottom_margin=8Plots.mm, top_margin=3Plots.mm)
png_figure(fig3)
```

![](07_octopus_blue_crab_biocontrol_files/figure-commonmark/cell-10-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Abrams2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Abrams, Peter A. 2009. “When Does Greater Mortality Increase Population Size? The Long History and Diverse Mechanisms Underlying the Hydra Effect.” *Ecology Letters* 12 (5): 462–74. <https://doi.org/10.1111/j.1461-0248.2009.01282.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-ArechavalaLopez2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Arechavala-Lopez, Pablo, Mario Minguito-Frutos, Guillermo Follana-Berná, and Miquel Palmer. 2019. “Common Octopus Settled in Human-Altered Mediterranean Coastal Waters: From Individual Home Range to Population Dynamics.” *ICES Journal of Marine Science* 76 (2): 585–97. <https://doi.org/10.1093/icesjms/fsy014>.

```@raw html
</div>
```

```@raw html
<div id="ref-Baba2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baba, Nossaiba, Imane Agmour, Youssef El Foutayeni, and Naceur Achtaich. 2024. “Real-Case Study of the Moroccan Tri-Trophic Model with Alternative Food.” *International Journal of Computational Biology and Drug Design* 16 (2): 125–46. <https://doi.org/10.1504/IJCBDD.2024.142284>.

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
<div id="ref-Cannarozzi2023" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cannarozzi, Laura, Chiara Paoli, Paolo Vassallo, et al. 2023. “Donor-Side and User-Side Evaluation of the Atlantic Blue Crab Invasion on a Mediterranean Lagoon.” *Marine Pollution Bulletin* 189: 114758. <https://doi.org/10.1016/j.marpolbul.2023.114758>.

```@raw html
</div>
```

```@raw html
<div id="ref-Castriota2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Castriota, Luca, Manuela Falautano, Teresa Maggio, and Patrizia Perzia. 2022. “The Blue Swimming Crab Portunus segnis in the Mediterranean Sea: Invasion Paths, Impacts and Management Measures.” *Biology* 11 (10): 1473. <https://doi.org/10.3390/biology11101473>.

```@raw html
</div>
```

```@raw html
<div id="ref-Castriota2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Castriota, Luca, Manuela Falautano, and Patrizia Perzia. 2024. “When Nature Requires a Resource to Be Used—the Case of Callinectes sapidus: Distribution, Aggregation Patterns, and Spatial Structure in Northwest Europe, the Mediterranean Sea, and Adjacent Waters.” *Biology* 13 (4): 279. <https://doi.org/10.3390/biology13040279>.

```@raw html
</div>
```

```@raw html
<div id="ref-Cilenti2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cilenti, Lucrezia, Nicola Lago, Antonio Oscar Lillo, Daniel Li Veli, Tommaso Scirocco, and Giorgio Mancinelli. 2024. “Soft-Shell Production of the Invasive Atlantic Blue Crab Callinectes sapidus in the Lesina Lagoon (SE Italy): A First Assessment.” *Journal of Marine Science and Engineering* 12 (2): 310. <https://doi.org/10.3390/jmse12020310>.

```@raw html
</div>
```

```@raw html
<div id="ref-Clavero2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Clavero, Miguel, Nati Franch, Rubén Bernardo-Madrid, et al. 2022. “Severe, Rapid and Widespread Impacts of an Atlantic Blue Crab Invasion.” *Marine Pollution Bulletin* 176: 113479. <https://doi.org/10.1016/j.marpolbul.2022.113479>.

```@raw html
</div>
```

```@raw html
<div id="ref-Falco2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Falco, Silvia, Miguel Rodilla, José Luis Crespo-Picazo, Daniel Garcı́a-Párraga, Ignasi Gairin, and Patricia Prado. 2025. “Predation by Native Mediterranean Species on the Invasive Blue Crab: Experimental Evidence from the Common Octopus and the Loggerhead Sea Turtle.” *Animals* 15 (24): 3566. <https://doi.org/10.3390/ani15243566>.

```@raw html
</div>
```

```@raw html
<div id="ref-Fernandez2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fernández, Julio, Ignacio Gestoso, Hidde Juijn, Miguel Cabanellas-Reboredo, and Jorge Hernández-Urcera. 2025. “First Records of Wild Octopus (Octopus vulgaris) Preying on Adult Invasive Blue Crabs (Callinectes sapidus).” *Ecology and Evolution* 15 (2): e70989. <https://doi.org/10.1002/ece3.70989>.

```@raw html
</div>
```

```@raw html
<div id="ref-Garside2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Garside, Clifford J., Melinda A. Coleman, Brendan P. Kelaher, and Melanie J. Bishop. 2015. “Putative Predators of Carcinus maenas in Eastern Australia.” *Estuaries and Coasts* 38 (5): 1557–68. <https://doi.org/10.1007/s12237-014-9895-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Grosholz2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Grosholz, Edwin, Gail Ashton, Marko Bradley, et al. 2021. “Stage-Specific Overcompensation, the Hydra Effect, and the Failure to Eradicate an Invasive Predator.” *Proceedings of the National Academy of Sciences* 118 (12): e2003955118. <https://doi.org/10.1073/pnas.2003955118>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hines2007" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hines, Anson H. 2007. “Ecology of Juvenile and Adult Blue Crabs.” In *The Blue Crab: Callinectes sapidus*, edited by Victor S. Kennedy and L. Eugene Cronin. Maryland Sea Grant College Program.

```@raw html
</div>
```

```@raw html
<div id="ref-Katsanevakis2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Katsanevakis, Stelios, and George Verriopoulos. 2006. “Seasonal Population Dynamics of Octopus vulgaris in the Eastern Mediterranean.” *ICES Journal of Marine Science* 63 (1): 151–60. <https://doi.org/10.1016/j.icesjms.2005.07.004>.

```@raw html
</div>
```

```@raw html
<div id="ref-Livore2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Livore, Juan Pablo, Marı́a Martha Mendez, Silvina Van der Molen, Marı́a Lara Segade, and Nicolás Ortiz. 2025. “Predator-Prey Interaction Between a Native Octopus and an Invasive Crab: Habitat and Size Dependent Effects on Consumption and Behaviour.” *Estuarine, Coastal and Shelf Science* 319: 109253. <https://doi.org/10.1016/j.ecss.2025.109253>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mancinelli2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mancinelli, Giorgio, Roberta Bardelli, and Argyro Zenetos. 2021. “A Global Occurrence Database of the Atlantic Blue Crab Callinectes sapidus.” *Scientific Data* 8: 111. <https://doi.org/10.1038/s41597-021-00888-w>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mancinelli2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mancinelli, Giorgio, Paula Chainho, Lucrezia Cilenti, et al. 2017. “On the Atlantic Blue Crab (Callinectes sapidus Rathbun 1896) in Southern European Coastal Waters: Time to Turn a Threat into a Resource?” *Fisheries Research* 194: 1–8. <https://doi.org/10.1016/j.fishres.2017.05.002>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mancinelli2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mancinelli, Giorgio, Nicola Lago, Tommaso Scirocco, et al. 2024. “Abundance, Size Structure, and Growth of the Invasive Blue Crab Callinectes sapidus in the Lesina Lagoon, Southern Adriatic Sea.” *Biology* 13 (12): 1051. <https://doi.org/10.3390/biology13121051>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mangold1983" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mangold, Katharina. 1983. “Octopus vulgaris.” In *Cephalopod Life Cycles, Volume 1: Species Accounts*, edited by P. R. Boyle. Academic Press.

```@raw html
</div>
```

```@raw html
<div id="ref-Marchessaux2023" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Marchessaux, Guillaume, Vojsava Gjoni, and Gianluca Sarà. 2023. “Environmental Drivers of Size-Based Population Structure, Sexual Maturity and Fecundity of Invasive Blue Crab in the Mediterranean Sea.” *PLoS ONE* 18 (8): e0289611. <https://doi.org/10.1371/journal.pone.0289611>.

```@raw html
</div>
```

```@raw html
<div id="ref-Noe2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Noè, Simona, Paolo Gianguzza, Fabio Di Trapani, et al. 2018. “Native Predators Control the Population of an Invasive Crab in No-Take Marine Protected Areas.” *Aquatic Conservation: Marine and Freshwater Ecosystems* 28: 1229–37. <https://doi.org/10.1002/aqc.2921>.

```@raw html
</div>
```

```@raw html
<div id="ref-Powell2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Powell, Ashley L. 2022. “Octopus Aquaculture: Welfare Practices and Challenges.” *The Canadian Veterinary Journal* 63 (10): 1072–74. <https://pmc.ncbi.nlm.nih.gov/articles/PMC9484201/>.

```@raw html
</div>
```

```@raw html
<div id="ref-Prado2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Prado, Patricia, Marc Baeta, Estel Mestre, et al. 2024. “Trophic Role and Predatory Interactions Between the Blue Crab, Callinectes sapidus, and Native Species in Open Waters of the Ebro Delta.” *Estuarine, Coastal and Shelf Science* 298: 108638. <https://doi.org/10.1016/j.ecss.2024.108638>.

```@raw html
</div>
```

```@raw html
<div id="ref-Raymond2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Raymond, Carolyn V., Li Wen, Neil Mitchell, Luciana Möller, Luciano B. Beheregaray, and Ayesha I. T. Tulloch. 2020. “Combining Species Distribution Models and Value of Information Analysis for Spatial Allocation of Conservation Resources.” *Journal of Applied Ecology* 57 (4): 819–30. <https://doi.org/10.1111/1365-2664.13580>.

```@raw html
</div>
```

```@raw html
<div id="ref-RoaUreta2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Roa-Ureta, Rubén H., M. del Pino Fernández-Rueda, José Luis Acuña, Antonella Rivera, Ricardo González-Gil, and Lucı́a Garcı́a-Flórez. 2021. “Estimation of the Spawning Stock and Recruitment Relationship of Octopus vulgaris in Asturias (Bay of Biscay) with Generalized Depletion Models: Implications for the Applicability of MSY.” *ICES Journal of Marine Science* 78 (6): 2256–70. <https://doi.org/10.1093/icesjms/fsab113>.

```@raw html
</div>
```

```@raw html
<div id="ref-Shauer2026" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Shauer, Mahallelah, Marco Rainò, Pietro Antolini, et al. 2026. “Heterogeneity of Atlantic Blue Crab (Callinectes sapidus) Invasion Stages and Population Structure in the Adriatic Sea.” *Frontiers in Marine Science* 13: 1852490. <https://doi.org/10.3389/fmars.2026.1852490>.

```@raw html
</div>
```

```@raw html
<div id="ref-Zaragoza2026" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Zaragoza, Núria, Maria Valls, Beatriz Guijarro, Alba Serrat, Francesc Ordines, and Antoni Quetglas. 2026. “Life-History Traits of the Common Octopus (Octopus vulgaris) from the Balearic Islands (Western Mediterranean Sea).” *Fishes* 11 (8): 463. <https://doi.org/10.3390/fishes11080463>.

```@raw html
</div>
```

```@raw html
</div>
```
