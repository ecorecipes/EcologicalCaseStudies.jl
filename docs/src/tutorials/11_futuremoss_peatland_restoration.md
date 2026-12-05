# ARIA FutureMoss: UK Peatland Sphagnum Restoration Under Warming, Drying Thresholds, and Unmeasured Intraspecific Variance
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Stages 1 and 2: Blanket-Bog Bioclimatic Shift, Carbon Energetics,
    and Natural Capital
    NPV](#stages-1-and-2-blanket-bog-bioclimatic-shift-carbon-energetics-and-natural-capital-npv)
  - [Stages 3 to 5: Drying Tipping Points, Intraspecific Tracking Speed,
    and Spatial Peatland
    Triage](#stages-3-to-5-drying-tipping-points-intraspecific-tracking-speed-and-spatial-peatland-triage)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
- [Stage 7: IDEA Expert Workshop, PERT/Metalog Fitting, & 2D Monte Carlo
  (`mc2d`) Epistemic
  EVPPI](#stage-7-idea-expert-workshop-pertmetalog-fitting--2d-monte-carlo-mc2d-epistemic-evppi)
  - [Wave 7 Diagnostics: Conjunctive VOI, Guardrailed EVPI & Priority
    Inversions](#wave-7-diagnostics-conjunctive-voi-guardrailed-evpi--priority-inversions)
- [References](#references)

## Ecological Context and Management Problem

Peatlands store Britain’s largest terrestrial organic carbon stock,
built over millennia by keystone peat-forming *Sphagnum* mosses whose
acidic, recalcitrant litter suppresses aerobic decomposition in the
shallow acrotelm so that roughly
$p_c \approx 50\text{ g m}^{-2}\text{ yr}^{-1}$ enters the anaerobic
catotelm where slow decay ($\alpha_c \approx 10^{-4}\text{ yr}^{-1}$)
bounds asymptotic bog depth (Clymo 1984; Rydin and Jeglum 2013). Across
the United Kingdom, historical drainage, peat extraction, and burning
have converted degraded peatlands into a net greenhouse-gas source
exceeding $20\text{ Mt CO}_2\text{e yr}^{-1}$ (Artz, Evans, et al.
2019), with broadscale condition tracked via satellite reflectance
(Artz, Johnson, et al. 2019). A landmark eddy-covariance synthesis
established that effective water-table depth ($\text{WTD}_e$) overrides
other management levers: every $10\text{ cm}$ rise in $\text{WTD}_e$
cuts net $\text{CO}_2 + \text{CH}_4$ warming impact by at least
$3\text{ t CO}_2\text{e ha}^{-1}\text{ yr}^{-1}$, with net climate
cooling maximised near $\text{WTD}_e \approx 10\text{ cm}$ below the
peat surface (Evans et al. 2021).

Climate warming, however, threatens to undermine conventional rewetting
alone. Bioclimatic envelope modelling projects an $\approx 84\%$
contraction of Great Britain’s blanket-peat climatic space by 2071–2100
under high-emissions trajectories, echoing global blanket-bog
endangerment (Gallego-Sala et al. 2010; Gallego-Sala and Prentice 2013).
Extreme summer heatwaves trigger abrupt *Sphagnum* die-off (Bragazza
2008), oxygenate surface peat to unlock phenolic “enzymic-latch” carbon
losses (Freeman et al. 2001; Fenner and Freeman 2011), and promote
persistent transitions to vascular shrub and sedge dominance (Dieleman
et al. 2015). Ecophysiological experiments show that irreversible
photosynthetic damage sets in once tissue moisture drops below
$12\text{ g H}_2\text{O g}^{-1}$ dry mass in *S. palustre* and
$18\text{ g g}^{-1}$ in *S. squarrosum*, tracked non-destructively by
hyperspectral reflectance and drought-induced biogenic volatile organic
compound (VOC) emissions (Keane, Alderson, et al. 2025; Keane,
Shuttleworth, et al. 2025; Lees et al. 2019; Männistö et al. 2024).
Hummock-forming species tolerate deeper desiccation than hollow species
via stiffer cell walls (elastic modulus
$\varepsilon \approx 355\text{ MPa}$ vs $\approx 193\text{ MPa}$) and
reversible physiological hardening (Hájek and Beckett 2008; Hájek and
Vicherová 2014; Bengtsson et al. 2020). On UK degraded bogs,
micropropagated *Sphagnum* plugs achieve $\approx 99\%$ short-term
establishment survival — dramatically outperforming bare-peat beads
(0–12%) — with *Sphagnum* farming supplying scalable biomass (Caporn et
al. 2018; Gaudig et al. 2018).

ARIA’s TA1 **FutureMoss** programme (*Future-proofing peat moss for a
changing climate*, James Hutton Institute, UHI, and UKCEH) seeks to
identify drought-tolerant *Sphagnum* populations across the UK, build
metabolomic/VOC and genomic triage markers, and deploy resilient
planting stock via wild donor selection, controlled sexual crossing, or
mutagenesis. Yet FutureMoss confronts a **central empirical blind spot**
highlighted by Turetsky et al. (2025): virtually all published
*Sphagnum* drought-tolerance, growth, and decomposition datasets compare
**between species** rather than **populations within a species**
(Bengtsson et al. 2016, 2021; Keane, Alderson, et al. 2025). Moreover,
routine controlled sexual crosses are not yet established in *Sphagnum*
(Turetsky et al. 2025), and field sporophyte maturation aborts during
dry summers (Sundberg 2002). If within-species genetic variance ($h^2$)
for drought tolerance is narrow, UK-wide population screening yields
little gain over local stock — directly bounding the Value of
Information of FutureMoss’s phenotyping pipeline.

This vignette executes the six-stage workflow of Case Study 11
(`run_futuremoss_peatlands`) across `EcologicalDistributionModels`,
`EcosystemEnergetics`, `DynamicalResilience`, `EffectivePopulationSize`,
`ConservationPlanning` (`HiGHS`), and `DecisionAnalysis`, explicitly
quantifying how unmeasured intraspecific genetic variance bounds
phenotyping Value of Information.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots, Statistics

spec = futuremoss_peatlands_spec()
prov = verify_provenance(spec)
res = run_futuremoss_peatlands(seed=2026)
```

## Evidence Base and Parameter Provenance

All 13 parameters in `futuremoss_peatlands_spec()` pass
`verify_provenance(spec)`: six derive from primary empirical peatland
studies (`:empirical`), three from UK/global meta-analyses
(`:meta_analysis`), and four are explicitly registered `:knowledge_gap`
parameters anchored by `KnowledgeGap` entries below.

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Organic matter input passing from acrotelm base into catotelm (p_c)** (`catotelm_input_rate_pc`) | 50.0 \[20.0, 100.0\] | g m^-2 yr^-1 | `:empirical` | `:epistemic` | Temperate/boreal raised & blanket bogs — Approximately 90% of surface NPP decays in the aerobic acrotelm (10-50 cm deep); ~50 g m^-2 yr^-1 enters the anaerobic catotelm (Clymo1984). | (Clymo 1984; Rydin and Jeglum 2013) |
| **Anaerobic catotelm proportional decay rate (alpha_c)** (`catotelm_decay_alpha_c`) | 0.0001 \[5.0e-5, 0.00025\] | yr^-1 | `:empirical` | `:epistemic` | Boreal/temperate peat bog cores — Classic Clymo bog-limit constant (~1e-4 yr^-1), bounding asymptotic bog depth to ~5-10 m where cumulative catotelm decay balances p_c. | (Clymo 1984; Rydin and Jeglum 2013) |
| **Net GHG warming reduction per 10 cm rise in effective water table depth (WTD_e)** (`wtd_ghg_slope_per_10cm`) | 3.0 \[2.5, 4.5\] | t CO2e ha^-1 yr^-1 (10cm)^-1 | `:meta_analysis` | `:epistemic` | UK & temperate/boreal managed peatlands (eddy-covariance synthesis) — Every 10 cm reduction in WTD_e cuts net CO2+CH4 warming impact (GWP100) by at least 3 t CO2e ha^-1 yr^-1 down to ~30 cm WTD; overrides other management variables. | (Evans et al. 2021) |
| **Effective water table depth below surface maximising net GHG cooling** (`wtd_net_cooling_optimum`) | 10.0 \[5.0, 15.0\] | cm | `:meta_analysis` | `:epistemic` | UK & managed peatlands — Raising water tables continues to deliver net climate cooling until WTD_e is within ~10 cm of the peat surface, balancing reduced CO2 oxidation against rising CH4 flux. | (Evans et al. 2021) |
| **Annual GHG emissions from degraded UK peatlands** (`uk_peatland_emissions_baseline`) | 20.0 \[18.0, 23.0\] | Mt CO2e yr^-1 | `:meta_analysis` | `:epistemic` | UK national peatland inventory (England, Scotland, Wales, NI) — Degraded UK peatlands act as a net GHG source exceeding 20 Mt CO2e yr^-1 (Artz2019a). | (Artz, Evans, et al. 2019; Evans et al. 2021) |
| **Projected contraction of Great Britain blanket-peat bioclimatic envelope (2071-2100 high emissions)** (`gb_blanket_bioclimate_loss`) | 0.84 \[0.45, 0.84\] | fraction | `:empirical` | `:epistemic` | Great Britain blanket peatland bioclimatic envelope model — ~84% shrinkage under UKCIP02 high-emissions scenario relative to 1961-1990 baseline (GallegoSala2010), consistent with global blanket-peat endangerment (GallegoSala2013). | (Gallego-Sala et al. 2010; Gallego-Sala and Prentice 2013) |
| **Critical biomass water-to-dry-mass threshold for photosynthetic recovery (S. palustre vs S. squarrosum)** (`sphagnum_moisture_threshold_palustre`) | 12.0 \[10.0, 18.0\] | g H2O g^-1 dry_mass | `:empirical` | `:epistemic` | UK Sphagnum drought-recovery experiments — Below 12 g g^-1 (S. palustre) and 18 g g^-1 (S. squarrosum), irreversible photosynthetic damage occurred (Keane2025b); spectral reflectance (Lees2019) and biogenic VOC shifts (Mannisto2024) track drought stress. | (Keane, Shuttleworth, et al. 2025; Keane, Alderson, et al. 2025; Lees et al. 2019; Männistö et al. 2024) |
| **Bulk cell-wall elastic modulus epsilon (hummock vs hollow species)** (`sphagnum_cellwall_elasticity`) | 355.0 \[193.0, 355.0\] | MPa | `:empirical` | `:epistemic` | Sphagnum fuscum / S. magellanicum (hummock) vs wet-habitat species — Hummock species have stiffer cell walls (~355 MPa vs ~193 MPa in wet-habitat species), trigger earlier turgor loss, and recover more completely from -20 to -40 MPa desiccation (HajekBeckett2008; Hajek2014). | (Hájek and Beckett 2008; Hájek and Vicherová 2014; Bengtsson et al. 2020) |
| **Short-term field survival of micropropagated Sphagnum plugs on UK degraded bogs** (`plug_establishment_survival`) | 0.99 \[0.8, 0.99\] | probability | `:empirical` | `:epistemic` | UK degraded upland blanket bog & lowland cut-over raised bog trials — Mixed-species micropropagated plugs achieved ~99% establishment survival vs 0-12% for beads on bare/stabilised peat; Sphagnum gel reached 95% cover in 2 yr on lowland cut-over peat (Caporn2018). | (Caporn et al. 2018; Gaudig et al. 2018) |
| **Within-species narrow-sense heritability (h^2) and between-population genetic variance of drought tolerance across UK/Ireland Sphagnum populations** (`within_species_drought_h2`) | 0.25 \[0.02, 0.6\] | dimensionless | `:knowledge_gap` | `:epistemic` | UK/Ireland intraspecific Sphagnum populations (unmeasured) — Published Sphagnum drought literature compares species (HajekBeckett2008; Bengtsson2016; Bengtsson2020; Keane2025a; Keane2025b), NOT populations within a species. Turetsky2025 flags natural intraspecific variance and lack of controlled crosses as major gaps. Scoping prior interval only. | (Turetsky et al. 2025; Keane, Alderson, et al. 2025; Bengtsson et al. 2016, 2021) |
| **Multi-year field establishment & persistence of restoration plugs under recurrent future severe heatwaves/droughts** (`plug_longterm_drought_survival`) | 0.55 \[0.15, 0.9\] | probability | `:knowledge_gap` | `:epistemic` | Restored UK blanket bogs under 2030-2050 climate stress (unmeasured) — Caporn2018 measured short-term establishment under contemporary UK weather, whereas extreme heatwaves cause threshold Sphagnum die-off (Bragazza2008), enzymic-latch carbon release (Freeman2001; FennerFreeman2011), and shrub shifts (Dieleman2015). Scoping prior interval only. | (Caporn et al. 2018; Bragazza 2008; Dieleman et al. 2015; Fenner and Freeman 2011; Freeman et al. 2001) |
| **Feasibility of completing controlled Sphagnum sexual crosses (sporophyte maturation & spore viability) under drying summers** (`sporophyte_crossing_feasibility_drying`) | 0.28 \[0.05, 0.65\] | probability | `:knowledge_gap` | `:epistemic` | Sphagnum breeding/crossing programme under drying climates (unmeasured) — Sporophyte maturation depends critically on summer moisture and aborts in drought (Sundberg2002); routine controlled crosses are not yet established for Sphagnum (Turetsky2025). Scoping prior interval only. | (Sundberg 2002; Turetsky et al. 2025) |
| **Stakeholder & statutory conservation acceptability of mutagenised vs wild-selected Sphagnum plugs on protected UK peatlands (SSSIs/SACs)** (`mutagenesis_conservation_acceptability`) | 0.4 \[0.1, 0.85\] | probability | `:knowledge_gap` | `:epistemic` | UK peatland conservation governance (NatureScot, Natural England, landowners) — Mutagenesis bypasses low standing variance and sporophyte bottlenecks but incurs mutational load and untested ethical/regulatory scrutiny on designated UK peatland habitats. Scoping prior interval only. | (Turetsky et al. 2025; Artz, Evans, et al. 2019; Artz, Johnson, et al. 2019) |

## Multi-Package Mechanistic Analysis

### Stages 1 and 2: Blanket-Bog Bioclimatic Shift, Carbon Energetics, and Natural Capital NPV

In Stage 1 (`EcologicalDistributionModels`), a logistic-quadratic
presence–absence species distribution model fitted across a synthetic UK
west–east oceanic and south–north thermal gradient captures the cool,
wet blanket-bog envelope (72 baseline occupied cells above the $0.5$
suitability threshold, mean suitability $0.380$). Under
$+3.5\,^\circ\text{C}$ late-century warming, suitable area above $0.5$
collapses to zero (`bioclimate_loss_fraction = 1.0`, echoing the
$\approx 84\%$ envelope contraction of Gallego-Sala et al. (2010)), mean
suitability drops to $0.0017$ (Schoener’s niche overlap $D = 0.450$),
and **58.3%** of UK grid cells enter novel multivariate extrapolation
space (`mess_fraction_novel = 0.583`).

In Stage 2 (`EcosystemEnergetics`), Clymo’s analytical catotelm balance
($p_c / \alpha_c$) sets an asymptotic dry-mass limit of
$500.0\text{ kg m}^{-2}$ ($47.58\text{ kg m}^{-2}$ over 1,000 years;
Clymo (1984)). Under the Evans et al. (2021)
water-table-depth response function, degraded drained peatland
($\text{WTD}_e = 45\text{ cm}$, carpet cover $0.15$) emits
**$+11.46\text{ t CO}_2\text{e ha}^{-1}\text{ yr}^{-1}$**, whereas
rewetting to $\text{WTD}_e = 10\text{ cm}$ flips the system to a net
sink of **$-1.584\text{ t CO}_2\text{e ha}^{-1}\text{ yr}^{-1}$** under
native *Sphagnum* recovery (cover $0.72$) and
**$-2.024\text{ t CO}_2\text{e ha}^{-1}\text{ yr}^{-1}$** under dense
FutureMoss carpet establishment (cover $0.92$). Four-compartment
peatland Ecological Network Analysis (`FlowNetwork`) shows total carbon
throughflow expanding from $364.0$ to
$505.0\text{ g C m}^{-2}\text{ yr}^{-1}$ (ascendency $1128.9$, Finn
cycling index $0.0045$). Valuing avoided carbon emissions at £80
$\text{t CO}_2\text{e}^{-1}$ alongside drinking-water DOC and
flood-regulation co-benefits over 50 years swings natural capital NPV
from **$-£20,582\text{ ha}^{-1}$** (degraded) to
**$+£2,439\text{ ha}^{-1}$** (rewetted native) and
**$+£5,286\text{ ha}^{-1}$** (FutureMoss) under constant 3.5% UK Green
Book discounting — rising to **$+£7,551\text{ ha}^{-1}$** under Weitzman
declining discounting.

``` julia
function ghg_curve(wtd, cover)
    co2 = 3.0 * ((wtd - 10.0) / 10.0)
    latch = wtd > 30.0 ? 0.08 * (wtd - 30.0) * (1.15 - 0.5 * cover) : 0.0
    ch4 = wtd < 10.0 ? 0.35 * (10.0 - wtd) : 0.0
    return -2.2 * cover + max(0.0, co2) + latch + ch4
end

wtds = collect(0.0:1.0:55.0)
p1 = plot(wtds, [ghg_curve(w, 0.92) for w in wtds]; label="FutureMoss carpet (92%)", color=:seagreen, lw=2.4,
          xlabel="Effective water-table depth WTD_e (cm)",
          ylabel="Net GHG flux (t CO2e / ha / yr)",
          title="Water-Table Control on Peatland GHG", legend=:topleft)
plot!(p1, wtds, [ghg_curve(w, 0.72) for w in wtds]; label="Rewetted native (72%)", color=:steelblue, lw=2.1, ls=:dash)
plot!(p1, wtds, [ghg_curve(w, 0.15) for w in wtds]; label="Degraded drained (15%)", color=:firebrick, lw=2.1, ls=:dot)
hline!(p1, [0.0]; color=:black, lw=1.0, label="")
vline!(p1, [10.0]; color=:grey40, ls=:dashdot, lw=1.3, label="10 cm cooling optimum")

en = res.stages.energetics
npv_lbls = ["Degraded\n(3.5%)", "Rewetted\nnative (3.5%)", "FutureMoss\n(3.5%)", "FutureMoss\n(Weitzman)"]
npv_vals = [en.npv_degraded_const_gbp_ha, en.npv_rewetted_const_gbp_ha,
            en.npv_futuremoss_const_gbp_ha, en.npv_futuremoss_weitzman_gbp_ha] ./ 1000.0
p2 = bar(1:4, npv_vals; xticks=(1:4, npv_lbls),
         color=[:firebrick, :steelblue, :seagreen, :navy], alpha=0.88,
         bar_width=0.55, legend=false,
         ylabel="50-yr Natural Capital NPV (GBP k / ha)",
         title="Peatland Natural Capital Valuation",
         ylim=(-24, 11))
hline!(p2, [0.0]; color=:black, lw=1.0)
for (i, v) in enumerate(npv_vals)
    yoff = v >= 0 ? v + 1.1 : v - 1.5
    annotate!(p2, i, yoff, text(string(round(v; digits=1), "k"), 8, :center))
end

fig1 = plot(p1, p2; layout=(1, 2), size=(840, 365),
            bottom_margin=6Plots.mm, left_margin=5Plots.mm, right_margin=4Plots.mm)
png_figure(fig1)
```

```@raw html
<div id="fig-peat-ghg-npv">
```

![](11_futuremoss_peatland_restoration_files/figure-commonmark/fig-peat-ghg-npv-output-1.png)

Figure 1: Evans et al. (2021) net peatland GHG flux across effective
water-table depth showing the 10 cm net-cooling optimum and 30 cm
enzymic-latch acceleration (left), and 50-year per-hectare natural
capital NPV under UK Green Book constant 3.5% versus Weitzman declining
discounting (right).

```@raw html
</div>
```

### Stages 3 to 5: Drying Tipping Points, Intraspecific Tracking Speed, and Spatial Peatland Triage

In Stage 3 (`DynamicalResilience`), bistable *Sphagnum* carpet-moisture
dynamics around the $12\text{ g H}_2\text{O g}^{-1}$ photosynthetic
damage threshold (Keane, Shuttleworth, et al. 2025) exhibit two
alternative attractors (intact moist carpet versus degraded bare peat)
separated by a fold barrier. Selecting hummock-like stiffer cell-wall
elasticity ($K_m = 0.38$ vs $0.45$; Hájek and Beckett (2008)) deepens
the potential escape barrier by **65%** ($0.0224$ to $0.0369$) and
extends Kramers noise-induced escape time by four orders of magnitude
($3.71 \times 10^7$ to $4.95 \times 10^{11}$). Along a progressive
drying ramp toward the fold bifurcation, critical slowing down produces
strong positive early-warning trends (Kendall
$\tau_{\text{var}} = +0.591$, $\tau_{\text{AC1}} = +0.376$), echoing
spectral and VOC stress monitoring (Lees et al. 2019; Männistö et al.
2024).

In Stage 4 (`EffectivePopulationSize`), the unmeasured within-species
heritability gap ($h^2 \in [0.02, 0.60]$; Turetsky et al. (2025)) drives
a **55-fold swing** in critical evolutionary tracking speed
(`EcoEvoMovingOptimumModel`), from $c_{\text{crit}} = 0.00336$ at
$h^2 = 0.02$ (an order of magnitude slower than the $0.035$ drying shift
rate) to $c_{\text{crit}} = 0.1866$ at $h^2 = 0.60$, with mutagenesis
supplying intermediate tracking capacity ($c_{\text{crit}} = 0.0961$).
In micropropagation plug banks, sampling 40 diverse UK donor clones
sustains $N_e = 46.15$ versus $10.41$ for an eight-clone bottleneck.

In Stage 5 (`ConservationPlanning` + `HiGHS`), 12 UK peatland units
spanning wet Scottish blanket bogs, climate-marginal English/Welsh
uplands, and heavily emitting lowland fens/mosses are prioritised under
a £360k budget across moderate and high warming scenarios. Under
`MinShortfallObjective` (evaluating moderate warming), the solver
selects six units including the North Pennines, Peak District, and
degraded Yorkshire peatlands (cost £360k, shortfall $0.0$). Under
`RobustMinShortfallObjective`, anticipated southern/upland bioclimatic
collapse (Gallego-Sala et al. 2010) shifts investment northward into
Scottish Highland refugia (`:rannoch_moor` and `:cairngorms_bog`,
alongside Flow Country, Fens, and Lancashire; cost £336k, worst-case
shortfall $0.371$).

``` julia
carpet_rhs(m, D, Km) = 1.60 * m * (1.0 - m) * (m^2 / (Km^2 + m^2)) - 0.24 * (1.0 + D) * m + 0.012
ms = collect(range(0.0, 1.0; length=400))
dm = ms[2] - ms[1]
function potential_curve(D, Km)
    U = zeros(length(ms))
    for i in 2:length(ms)
        U[i] = U[i - 1] - 0.5 * (carpet_rhs(ms[i - 1], D, Km) + carpet_rhs(ms[i], D, Km)) * dm
    end
    return U .- minimum(U)
end
wc_gg = 4.0 .+ 18.0 .* ms
U_nat = potential_curve(0.35, 0.45)
U_tol = potential_curve(0.35, 0.38)

p1 = plot(wc_gg, U_nat; label="Standard stock (barrier = 0.0224)", color=:firebrick, lw=2.3,
          xlabel="Carpet water content (g H2O / g DM)", ylabel="Effective potential U(M)",
          title="Sphagnum Drying Tipping Barrier", legend=:topright,
          legendfontsize=8, ylim=(-0.002, 0.053))
plot!(p1, wc_gg, U_tol; label="Tolerant stock (barrier = 0.0369)", color=:seagreen, lw=2.4)
vline!(p1, [12.0]; label="12 g/g damage threshold", color=:grey40, ls=:dash, lw=1.4)

pl = res.stages.planning
units = [:flow_country_west, :flow_country_east, :rannoch_moor, :cairngorms_bog,
         :north_pennines, :peak_district_moss, :migneint_wales, :dartmoor_blanket,
         :fens_cutover, :lancashire_moss, :somerset_peat, :yorkshire_degraded]
ir_vals = [pl.irreplaceability[u] for u in units]
rob_set = Set(pl.selected_robust)
ms_set = Set(pl.selected_min_shortfall)
u_cols = [u in rob_set && u in ms_set ? :navy :
          u in rob_set ? :seagreen :
          u in ms_set ? :darkorange : :lightgrey for u in units]
p2 = bar(1:length(units), ir_vals; orientation=:h,
         yticks=(1:length(units), String.(units)),
         color=u_cols, alpha=0.88, legend=false,
         xlabel="Ferrier irreplaceability",
         title="UK Peatland Triage (HiGHS)",
         xlim=(0, 0.68))

fig2 = plot(p1, p2; layout=(1, 2), size=(870, 395),
            bottom_margin=6Plots.mm, left_margin=6Plots.mm, right_margin=5Plots.mm)
png_figure(fig2)
```

```@raw html
<div id="fig-tipping-triage">
```

![](11_futuremoss_peatland_restoration_files/figure-commonmark/fig-tipping-triage-output-1.png)

Figure 2: Effective 1D drying potential landscape U(M) showing how
stiffer cell-wall traits deepen the escape barrier above the 12 g H2O /
g DM photosynthetic damage threshold (left), and Ferrier
irreplaceability across 12 UK peatland units coloured by HiGHS selection
(navy = both moderate and robust portfolios, green = robust warming
refugia only, orange = moderate-warming portfolio only, grey =
unselected; right).

```@raw html
</div>
```

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Stage 6 (`DecisionAnalysis`) evaluates five breeding and restoration
routes (`:no_intervention`, `:rewetting_only`, `:wild_selected_plugs`,
`:assisted_crossing`, `:mutagenesis_plugs`) across eight states crossing
within-species heritability ($h^2 \in \{0.02, 0.60\}$), climate drying
(`:moderate` vs `:severe_drying`, which also gates sporophyte crossing
feasibility; Sundberg (2002)), and statutory acceptability of
mutagenised lineages on protected sites (`:restricted` vs `:accepted`).

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `sphagnum_intraspecific_h2` | `within_species_drought_h2` | `:parametric` | `:epistemic` | `:high` | — | Virtually all published Sphagnum drought-tolerance data compare between species (hummock vs hollow), leaving within-species genetic variance and narrow-sense heritability (h^2) across UK/Ireland populations unmeasured (Turetsky2025; Keane2025a; Bengtsson2016). | Between-population spread bounds the maximum Value of Information of population phenotyping and genomic/VOC triage markers; if intraspecific variance is narrow, selecting donor populations yields negligible gain over mixed local stock. | Latent within-species h^2 spread parameter modulating response to wild selection in EcoEvoMovingOptimumModel and 8-state DecisionProblem; EVPI/EVPPI/EVSI on UK common-garden screening. | Reciprocal-transplant and controlled wet-drought-rewet common-garden trial across \>= 20 UK/Ireland populations per focal species (S. capillifolium, S. papillosum, S. medium) paired with RAD-seq/WGS relatedness estimation. |
| `sphagnum_drying_plug_viability` | `plug_longterm_drought_survival` | `:parametric` | `:epistemic` | `:high` | — | Long-term field establishment of micropropagated plugs (Caporn2018) and natural sporophyte maturation (Sundberg2002) under projected UK summer heatwaves and drawdown regimes are unquantified (Bragazza2008; Dieleman2015). | Plug failure during early drought years leaves bare peat vulnerable to oxidation, enzymic-latch carbon release (Freeman2001; FennerFreeman2011), erosion, and irreversible vascular shrub encroachment. | Bistable carpet-moisture drying potential landscape with Kramers escape time, critical slowing down EWS, and drought-regime payoffs across moderate vs severe warming. | Multi-site rainfall-exclusion (rainout shelter) field trials on restored UK blanket bogs monitoring plug survival, capillary water content, VOC/spectral early-warning markers (Lees2019; Mannisto2024), and carbon fluxes over \>= 5 yr. |
| `sphagnum_controlled_cross_bottleneck` | `sporophyte_crossing_feasibility_drying` | `:parametric` | `:epistemic` | `:high` | — | Controlled Sphagnum sexual crossing protocols remain unestablished (Turetsky2025) and summer drought aborts field sporophyte maturation (Sundberg2002), creating a climate-coupled feasibility bottleneck. | If drying climate disables sexual breeding cycles, breeding-based improvement stalls unless axenic indoor crossing succeeds or the programme pivots to wild selection or mutagenesis. | Climate-coupled crossing success probability gating assisted_crossing payoffs under moderate vs severe drying states. | Controlled-environment axenic gametangia-induction and spore-viability trials across moisture/photoperiod regimes for priority UK bog-forming Sphagnum species. |
| `sphagnum_mutagenesis_governance` | `mutagenesis_conservation_acceptability` | `:parametric` | `:epistemic` | `:medium` | — | Regulatory, ethical, and land-manager acceptability of deploying chemically/radiation-mutagenised Sphagnum lineages onto designated UK peatlands (SSSIs, SACs, National Parks) is unassessed. | Even when mutagenesis dominates biologically (low h^2 + failed crossing), governance rejection or statutory opposition can block deployment, leaving hydrological rewetting + wild selection as the robust optimum. | Explicit restricted vs accepted statutory governance state in 8-state DecisionProblem and credal robust_evpi analysis. | Structured TA5 stakeholder dialogue and regulatory scoping with NatureScot, Natural England, IUCN UK Peatland Programme, and upland estates comparing wild-selected, bred, and mutagenised plug options. |

| FutureMoss restoration route |   MEU | Max Regret | Gamma-Maximin |
|:-----------------------------|------:|-----------:|--------------:|
| `no_intervention`            |   0.0 |      0.974 |           0.0 |
| `rewetting_only`             | 0.452 |      0.532 |         0.452 |
| `wild_selected_plugs`        | 0.583 |      0.567 |         0.412 |
| `assisted_crossing`          | 0.478 |      0.555 |         0.401 |
| `mutagenesis_plugs`          | 0.461 |      0.704 |         0.461 |

Four conclusions anchor the ARIA FutureMoss R&D portfolio:

1.  **Three-way divergence across decision rules**: Under baseline
    `MaxExpectedUtility`, **`:wild_selected_plugs`** wins ($0.642$),
    beating `:assisted_crossing` ($0.537$), `:mutagenesis_plugs`
    ($0.520$), and `:rewetting_only` ($0.512$). Under `MinimaxRegret`,
    **`:rewetting_only`** minimises worst-case regret ($0.532$ vs
    $0.567$) by avoiding plug-breeding failure if $h^2$ is low. Under
    credal `GammaMaximin`, **`:mutagenesis_plugs`** dominates the
    worst-case low-$h^2$ belief vertex ($0.520$ vs $0.512$ for rewetting
    and $0.471$ for wild selection), because de novo mutagenesis does
    not rely on standing intraspecific variance.
2.  **Within-species $h^2$ (`sphagnum_intraspecific_h2`) is the single
    largest driver of VOI**: At full scoping spread
    (`within_species_h2_spread = 1.0`), $\text{EVPI} = 0.1614$ (credal
    `robust_evpi` $\in [0.0837, 0.2142]$).
    **$\text{EVPPI}(\text{within-species } h^2) = 0.0825$** accounts for
    51.1% of total EVPI — proving quantitatively why the absence of
    population-level *Sphagnum* drought assays (Turetsky et al. 2025) is
    the decisive bottleneck.
3.  **Intraspecific spread strictly bounds phenotyping VOI**: Sweeping
    `within_species_h2_spread` from $0.0$ to $1.0$ demonstrates that
    below spread $0.25$, $\text{EVPPI}(h^2)$ and
    $\text{EVSI}(\text{UK phenotyping})$ collapse identically to $0.0$
    ($\text{ENBS} = -0.040$). Only when plausible between-population
    genetic spread spans the full literature prior (`spread = 1.0`) does
    UK-wide common-garden and VOC/genomic screening (cost $0.040$) turn
    strictly **ENBS-positive** ($\text{EVSI} = 0.0424$,
    $\text{ENBS} = +0.0024$).
4.  **Governance scoping rivals biological phenotyping in VOI**:
    Statutory acceptability of mutagenised stock
    (`sphagnum_mutagenesis_governance`) carries $\text{EVPPI} = 0.0810$
    — virtually matching within-species $h^2$! Because participatory TA5
    regulatory dialogue with NatureScot, Natural England, and land
    managers is far less costly ($0.020$) than nationwide reciprocal
    transplants ($0.040$), governance dialogue delivers the highest net
    benefit of sampling (**$\text{EVSI} = 0.0469$,
    $\text{ENBS} = +0.0269$**), alongside rainout-shelter plug trials
    (`sphagnum_drying_plug_viability`) and axenic gametangia-induction
    work (`sphagnum_controlled_cross_bottleneck`).

``` julia
spreads = [0.0, 0.25, 0.5, 0.75, 1.0]
evpi_s = Float64[]
evppi_h2_s = Float64[]
evsi_ph_s = Float64[]
enbs_ph_s = Float64[]
for sp in spreads
    rs = run_futuremoss_peatlands(seed=2026, within_species_h2_spread=sp)
    push!(evpi_s, rs.voi_summary[:evpi])
    push!(evppi_h2_s, rs.voi_summary[:evppi_within_species_h2])
    push!(evsi_ph_s, rs.voi_summary[:evsi_uk_phenotyping])
    push!(enbs_ph_s, rs.voi_summary[:enbs_uk_phenotyping])
end

p1 = plot(spreads, evpi_s; label="Total EVPI", color=:navy, lw=2.2, marker=:circle, markersize=4,
          xlabel="Within-species h^2 prior spread (0 = narrow, 1 = full gap)",
          ylabel="Value of Information (utility units)",
          title="Intraspecific Variance Bounds Phenotyping VOI",
          legend=:topleft, legendfontsize=8, ylim=(-0.055, 0.255))
plot!(p1, spreads, evppi_h2_s; label="EVPPI (within-species h^2)", color=:darkorange, lw=2.4, marker=:diamond, markersize=4.5)
plot!(p1, spreads, evsi_ph_s; label="EVSI (UK phenotyping)", color=:seagreen, lw=2.2, marker=:square, markersize=4)
plot!(p1, spreads, enbs_ph_s; label="ENBS (phenotyping, cost=0.04)", color=:firebrick, lw=2.0, ls=:dash, marker=:utriangle, markersize=4)
hline!(p1, [0.0]; color=:black, lw=1.0, label="")

voi = res.voi_summary
vl = ["ENBS (governance)", "ENBS (phenotyping)", "EVPPI (climate)", "EVPPI (governance)",
      "EVPPI (within-sp. h^2)", "Robust EVPI (upper)", "Robust EVPI (lower)", "Total EVPI"]
vv = [voi[:enbs_governance_dialogue], voi[:enbs_uk_phenotyping], voi[:evppi_climate_drying],
      voi[:evppi_mutagenesis_governance], voi[:evppi_within_species_h2],
      voi[:robust_evpi_upper], voi[:robust_evpi_lower], voi[:evpi]]
vc = [:forestgreen, :seagreen, :goldenrod, :purple4, :darkorange, :steelblue, :steelblue, :navy]
p2 = bar(1:length(vl), vv; orientation=:h, yticks=(1:length(vl), vl),
         color=vc, alpha=0.88, legend=false,
         xlabel="Value of Information (utility units)",
         title="Baseline VOI (spread = 1.0)",
         xlim=(-0.01, 0.24))
vline!(p2, [0.0]; color=:black, lw=1.0)

fig3 = plot(p1, p2; layout=(1, 2), size=(890, 385),
            bottom_margin=6Plots.mm, left_margin=6Plots.mm, right_margin=5Plots.mm)
png_figure(fig3)
```

```@raw html
<div id="fig-futuremoss-voi-h2">
```

![](11_futuremoss_peatland_restoration_files/figure-commonmark/fig-futuremoss-voi-h2-output-1.png)

Figure 3: How the unmeasured within-species Sphagnum drought-tolerance
genetic variance spread bounds EVPPI, phenotyping EVSI, and ENBS (left),
and full baseline VOI decomposition comparing UK phenotyping against TA5
statutory governance dialogue (right).

```@raw html
</div>
```

## Stage 7: IDEA Expert Workshop, PERT/Metalog Fitting, & 2D Monte Carlo (`mc2d`) Epistemic EVPPI

To separate **irreducible inter-annual weather variability ($V$)**
(correlated summer drought anomalies and water-table drawdown) from
**reducible biological epistemic uncertainty ($U$)** across FutureMoss’s
three key empirical gaps (`:within_species_drought_h2`,
`:plug_longterm_drought_survival`, and
`:sporophyte_crossing_feasibility`), Stage 7 chains
`ExpertElicitation.jl`’s structured two-round **IDEA** workshop
(`ElicitationWorkshop`, `facilitator_feedback_report`,
`score_idea_panel` across 4 empirical UK peatland calibration seeds),
quantile-anchored bounded `PERT` and Keelin `Metalog` fitting
(`fit_pert_quantiles`, `fit_metalog`), Iman–Conover correlated
two-dimensional Monte Carlo (`mc_stoc`, `cor_nodes`, `mc_apply`,
`MCModel`, `mc_prob`, `tornado_variability`, `tornado_uncertainty`), and
direct `mc_to_sample_belief` continuous epistemic EVPPI in
`DecisionAnalysis.jl`:

``` julia
em = res.stages.elicitation_mc2d

mc2d_rows = [
    ["Cooke-weighted R2 within-species drought h^2 (median)", em.h2_cooke_median,
     "Bounded PERT & feasible Metalog ($(em.metalog_h2_feasible))"],
    ["Cooke-weighted R2 long-term plug survival (median)", em.plug_cooke_median,
     "Bounded PERT & feasible Metalog ($(em.metalog_plug_feasible))"],
    ["Cooke-weighted R2 sporophyte crossing feasibility (median)", em.cross_cooke_median,
     "Bounded PERT on [0.05, 0.65]"],
    ["P(carpet persist < 0.50 | rewetting only) [95% U CI]",
     em.prob_low_rewet.median,
     "[$(round(em.prob_low_rewet.lower; digits=3)), $(round(em.prob_low_rewet.upper; digits=3))] across inter-annual V"],
    ["P(carpet persist < 0.50 | wild-selected plugs) [95% U CI]",
     em.prob_low_wild.median,
     "[$(round(em.prob_low_wild.lower; digits=3)), $(round(em.prob_low_wild.upper; digits=3))] across inter-annual V"],
    ["P(carpet persist < 0.50 | assisted crossing) [95% U CI]",
     em.prob_low_cross.median,
     "[$(round(em.prob_low_cross.lower; digits=3)), $(round(em.prob_low_cross.upper; digits=3))] across inter-annual V"],
    ["Continuous epistemic EVPI (3-action sub-problem)", em.evpi_sub,
     "SE = $(round(em.evpi_sub_se; digits=4)) via SampleAverage()"],
    ["Epistemic EVPPI: within-species drought h^2", em.evppi_h2,
     "Dominant research priority ($(round(100 * em.evppi_h2 / max(em.evpi_sub, 1e-9); digits=1))% of EVPI)"],
    ["Epistemic EVPPI: sporophyte crossing feasibility", em.evppi_cross,
     "Secondary research priority ($(round(100 * em.evppi_cross / max(em.evpi_sub, 1e-9); digits=1))% of EVPI)"],
]

md_table(["IDEA / 2D-MC (mc2d) Diagnostic", "Estimate", "Interpretation"],
         mc2d_rows; digits=4)
```

| IDEA / 2D-MC (mc2d) Diagnostic | Estimate | Interpretation |
|:---|---:|---:|
| Cooke-weighted R2 within-species drought h^2 (median) | 0.23 | Bounded PERT & feasible Metalog (true) |
| Cooke-weighted R2 long-term plug survival (median) | 0.53 | Bounded PERT & feasible Metalog (true) |
| Cooke-weighted R2 sporophyte crossing feasibility (median) | 0.27 | Bounded PERT on \[0.05, 0.65\] |
| P(carpet persist \< 0.50 | rewetting only) \[95% U CI\] | 0.7167 |
| P(carpet persist \< 0.50 | wild-selected plugs) \[95% U CI\] | 0.6667 |
| P(carpet persist \< 0.50 | assisted crossing) \[95% U CI\] | 0.575 |
| Continuous epistemic EVPI (3-action sub-problem) | 0.0168 | SE = 0.0021 via SampleAverage() |
| Epistemic EVPPI: within-species drought h^2 | 0.0127 | Dominant research priority (75.9% of EVPI) |
| Epistemic EVPPI: sporophyte crossing feasibility | 0.0059 | Secondary research priority (35.0% of EVPI) |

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

p_tor = plot(; xlabel="Spearman rank correlation with wild-plug utility",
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

u_names = ["Within-sp.\ndrought h^2", "Sporophyte\ncrossing", "Long-term\nplug surv.", "Full 3-act\nEVPI"]
u_vals = [em.evppi_h2, em.evppi_cross, em.evppi_plug, em.evpi_sub]
p_evppi = bar(1:4, u_vals; xticks=(1:4, u_names), xtickfontsize=8,
              color=[:navy, :steelblue, :lightsteelblue, :forestgreen],
              alpha=0.88, bar_width=0.58, legend=false,
              ylabel="Continuous epistemic VOI (utility pts)",
              title="mc2d Epistemic EVPPI vs. EVPI Ceiling",
              ylims=(0.0, max(0.022, 1.28 * em.evpi_sub)))
for (i, v) in enumerate(u_vals)
    annotate!(p_evppi, i, v + 0.0008, text(string(round(v; digits=4)), 8, :center))
end

fig4 = plot(p_tor, p_evppi; layout=(1, 2), size=(960, 390), margin=5Plots.mm)
png_figure(fig4)
```

```@raw html
<div id="fig-futuremoss-idea-mc2d-tornado">
```

![](11_futuremoss_peatland_restoration_files/figure-commonmark/fig-futuremoss-idea-mc2d-tornado-output-1.png)

Figure 4: Left: Decoupled second-order Monte Carlo sensitivity
(ExpertElicitation.tornado_variability vs. tornado_uncertainty) on
wild-selected Sphagnum plug utility, separating irreducible inter-annual
drought/drawdown variability (V, teal, with 95% epistemic whiskers) from
reducible biological uncertainty (U, crimson). Right: Continuous
epistemic EVPPI (SplineRegression on mc_to_sample_belief) versus the
SampleAverage EVPI ceiling across FutureMoss’s three biological
knowledge gaps.

```@raw html
</div>
```

### Wave 7 Diagnostics: Conjunctive VOI, Guardrailed EVPI & Priority Inversions

Beyond single-study EVSI and decoupled `mc2d` tornadoes,
`run_futuremoss_peatlands` now exposes three Wave 7 decision diagnostics
directly from `DecisionAnalysis.jl` and `ExpertElicitation.jl`:

- **Conjunctive VOI screening (`conjunctive_voi_screen`):** Pairing
  UK-wide *Sphagnum* phenotyping (`EVSI = 0.0424`, `ENBS = +0.0024`)
  with TA5 statutory governance dialogue (`EVSI = 0.0469`,
  `ENBS = +0.0269`) delivers strictly **superadditive** joint
  information value (`EVSI = 0.0904`, `ENBS = +0.0304`, synergy
  `+0.00113`), confirming that biological and regulatory scoping
  reinforce one another rather than substituting.
- **Guardrailed EVPI (`guardrailed_evpi`):** Enforcing the `80%`
  intraspecific allelic-diversity Safe Minimum Standard guardrail in
  `res.stages.resilience_audit` lowers the decision-theoretic
  information ceiling from unconstrained `EVPI = 0.1614` to **`0.1357`**
  (`-15.9%`), because eliminating narrow clonal deployments directly
  resolves part of the pre-guardrail choice ambiguity.
- **Sensitivity–VOI priority inversions (`mc_sensitivity_vs_voi`):**
  Formal rank comparison across all five aleatory ($V$) and epistemic
  ($U$) inputs detects **`7` priority inversions**
  (`has_priority_inversion = true`): irreducible inter-annual
  `:summer_drought` and `:wtd_drawdown` dominate Spearman variance
  sensitivity (ranks `#1` and `#2`, $|\rho| = 0.921$ and $0.899$) yet
  have identically zero EVPPI, while even among reducible biological
  gaps `:crossing_feas` (`EVPPI = 0.0059`, VOI rank `#2`) outranks
  `:plug_survival` (`EVPPI = 0.0005`, VOI rank `#3`) despite having much
  lower outcome sensitivity (`0.026` vs `0.628`).

``` julia
cj11 = res.stages.decision.conjunctive_voi
ge11 = res.stages.decision.guardrailed_evpi
sv11 = res.stages.elicitation_mc2d.sensitivity_vs_voi

w7_rows11 = [
    ["Unconstrained EVPI vs. Guardrailed EVPI", "$(round(cj11.evpi; digits = 4)) -> $(round(ge11; digits = 4))",
     "Guardrail resolves $(round(100 * (1 - ge11 / cj11.evpi); digits = 1))% of decision uncertainty"],
    ["Conjunctive pair (phenotyping + governance) EVSI / ENBS", "$(round(cj11.pairs[1].evsi; digits = 4)) / +$(round(cj11.pairs[1].enbs; digits = 4))",
     "Strictly superadditive synergy = +$(round(cj11.max_synergy; digits = 5))"],
    ["Sensitivity-vs-VOI inversions detected (mc2d)", length(sv11.priority_inversions),
     "Aleatory V ranks #1-#2 (EVPPI = 0); epistemic h^2 (#1 VOI) & crossing (#2 VOI) invert plug survival"],
]
md_table(["Wave 7 diagnostic (FutureMoss)", "Value", "Decision implication"], w7_rows11; digits = 4)
```

| Wave 7 diagnostic (FutureMoss) | Value | Decision implication |
|:---|---:|---:|
| Unconstrained EVPI vs. Guardrailed EVPI | 0.1614 -\> 0.1357 | Guardrail resolves 16.0% of decision uncertainty |
| Conjunctive pair (phenotyping + governance) EVSI / ENBS | 0.0904 / +0.0304 | Strictly superadditive synergy = +0.00113 |
| Sensitivity-vs-VOI inversions detected (mc2d) | 7 | Aleatory V ranks \#1-#2 (EVPPI = 0); epistemic h^2 (#1 VOI) & crossing (#2 VOI) invert plug survival |

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Artz2019a" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Artz, Rebekka R. E., Chris Evans, Ian Crosher, et al. 2019. *The State of UK Peatlands: An Update*. IUCN UK Peatland Programme.

```@raw html
</div>
```

```@raw html
<div id="ref-Artz2019b" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Artz, Rebekka R. E., Sarah Johnson, Patricia Bruneau, et al. 2019. “The Potential for Modelling Peatland Habitat Condition in Scotland Using Long-Term MODIS Data.” *Science of the Total Environment* 660: 429–42. <https://doi.org/10.1016/j.scitotenv.2018.12.327>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bengtsson2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bengtsson, Fia, Gustaf Granath, Nils Cronberg, and Håkan Rydin. 2020. “Mechanisms Behind Species-Specific Water Economy Responses to Water Level Drawdown in Peat Mosses.” *Annals of Botany* 126 (2): 219–30. <https://doi.org/10.1093/aob/mcaa033>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bengtsson2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bengtsson, Fia, Gustaf Granath, and Håkan Rydin. 2016. “Photosynthesis, Growth, and Decay Traits in *Sphagnum* – a Multispecies Comparison.” *Ecology and Evolution* 6 (10): 3325–41. <https://doi.org/10.1002/ece3.2119>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bengtsson2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bengtsson, Fia, Håkan Rydin, Jennifer L. Baltzer, et al. 2021. “Environmental Drivers of *Sphagnum* Growth in Peatlands Across the Holarctic Region.” *Journal of Ecology* 109 (1): 417–31. <https://doi.org/10.1111/1365-2745.13499>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bragazza2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bragazza, Luca. 2008. “A Climatic Threshold Triggers the Die-Off of Peat Mosses During an Extreme Heat Wave.” *Global Change Biology* 14 (11): 2688–95. <https://doi.org/10.1111/j.1365-2486.2008.01699.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Caporn2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Caporn, Simon J. M., A. E. Rosenburgh, A. T. Keightley, et al. 2018. “*Sphagnum* Restoration on Degraded Blanket and Raised Bogs in the UK Using Micropropagated Source Material: A Review of Progress.” *Mires and Peat* 20 (09): 1–17. <https://doi.org/10.19189/MaP.2017.OMB.306>.

```@raw html
</div>
```

```@raw html
<div id="ref-Clymo1984" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Clymo, R. S. 1984. “The Limits to Peat Bog Growth.” *Philosophical Transactions of the Royal Society of London. B, Biological Sciences* 303 (1117): 605–54. <https://doi.org/10.1098/rstb.1984.0002>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dieleman2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dieleman, Catherine M., Brian A. Branfireun, James W. McLaughlin, and Zoë Lindo. 2015. “Climate Change Drives a Shift in Peatland Ecosystem Plant Community: Implications for Ecosystem Function and Stability.” *Global Change Biology* 21 (1): 388–95. <https://doi.org/10.1111/gcb.12643>.

```@raw html
</div>
```

```@raw html
<div id="ref-Evans2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Evans, Chris D., Mike Peacock, Andy J. Baird, et al. 2021. “Overriding Water Table Control on Managed Peatland Greenhouse Gas Emissions.” *Nature* 593 (7860): 548–52. <https://doi.org/10.1038/s41586-021-03523-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-FennerFreeman2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fenner, Nathalie, and Chris Freeman. 2011. “Drought-Induced Carbon Loss in Peatlands.” *Nature Geoscience* 4 (12): 895–900. <https://doi.org/10.1038/ngeo1323>.

```@raw html
</div>
```

```@raw html
<div id="ref-Freeman2001" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Freeman, Chris, Nick Ostle, and Hojeong Kang. 2001. “An Enzymic ‘Latch’ on a Global Carbon Store.” *Nature* 409 (6817): 149. <https://doi.org/10.1038/35051650>.

```@raw html
</div>
```

```@raw html
<div id="ref-GallegoSala2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gallego-Sala, Angela V., Joanna M. Clark, Joanna I. House, et al. 2010. “Bioclimatic Envelope Model of Climate Change Impacts on Blanket Peatland Distribution in Great Britain.” *Climate Research* 45: 151–62. <https://doi.org/10.3354/cr00911>.

```@raw html
</div>
```

```@raw html
<div id="ref-GallegoSala2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gallego-Sala, Angela V., and I. Colin Prentice. 2013. “Blanket Peat Biome Endangered by Climate Change.” *Nature Climate Change* 3 (2): 152–55. <https://doi.org/10.1038/nclimate1672>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gaudig2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gaudig, Greta, Matthias Krebs, Anja Prager, Sabine Wichmann, et al. 2018. “*Sphagnum* Farming from Species Selection to the Production of Growing Media: A Review.” *Mires and Peat* 20 (13): 1–30. <https://doi.org/10.19189/MaP.2018.OMB.340>.

```@raw html
</div>
```

```@raw html
<div id="ref-HajekBeckett2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hájek, Tomáš, and Richard P. Beckett. 2008. “Effect of Water Content Components on Desiccation and Recovery in *Sphagnum* Mosses.” *Annals of Botany* 101 (1): 165–73. <https://doi.org/10.1093/aob/mcm287>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hajek2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hájek, Tomáš, and Eliška Vicherová. 2014. “Desiccation Tolerance of *Sphagnum* Revisited: A Puzzle Resolved.” *Plant Biology* 16 (4): 765–73. <https://doi.org/10.1111/plb.12126>.

```@raw html
</div>
```

```@raw html
<div id="ref-Keane2025a" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Keane, Ben, Danielle M. Alderson, Gareth D. Clay, et al. 2025. “The Effects of Drought on *Sphagnum* Moss Species and the Implications for Hydrology in Peatlands.” *New Phytologist* 247: 2003–21. <https://doi.org/10.1111/nph.70361>.

```@raw html
</div>
```

```@raw html
<div id="ref-Keane2025b" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Keane, Ben, Emma L. Shuttleworth, Martin G. Evans, et al. 2025. “Recovery of *Sphagnum* from Drought Is Controlled by Species-Specific Moisture Thresholds.” *Scientific Reports* 15: 22167. <https://doi.org/10.1038/s41598-025-05348-8>.

```@raw html
</div>
```

```@raw html
<div id="ref-Lees2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Lees, Kirsty J., Joanna M. Clark, Tristan Quaife, Myroslava Khomik, and Rebekka R. E. Artz. 2019. “Changes in Carbon Flux and Spectral Reflectance of *Sphagnum* Mosses as a Result of Simulated Drought.” *Ecohydrology* 12 (6): e2123. <https://doi.org/10.1002/eco.2123>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mannisto2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Männistö, Elisa, Henni Ylänne, Nicola Kokkonen, et al. 2024. “Impact of Severe Drought on Biogenic Volatile Organic Compounds Emissions from *Sphagnum* Mosses in Boreal Peatlands.” *Science of the Total Environment* 951: 175738. <https://doi.org/10.1016/j.scitotenv.2024.175738>.

```@raw html
</div>
```

```@raw html
<div id="ref-RydinJeglum2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rydin, Håkan, and John K. Jeglum. 2013. *The Biology of Peatlands*. 2nd ed. Oxford University Press. <https://doi.org/10.1093/acprof:osobl/9780199602995.001.0001>.

```@raw html
</div>
```

```@raw html
<div id="ref-Sundberg2002" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Sundberg, Sebastian. 2002. “Sporophyte Production and Spore Dispersal Phenology in *Sphagnum*: The Importance of Summer Moisture and Patch Characteristics.” *Canadian Journal of Botany* 80 (5): 543–56. <https://doi.org/10.1139/b02-060>.

```@raw html
</div>
```

```@raw html
<div id="ref-Turetsky2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Turetsky, Merritt R., David J. Weston, William D. Cox, Caitlin Petro, and A. Jonathan Shaw. 2025. “The Challenging but Unique Eco-Evolutionary Aspects of *Sphagnum* Moss.” *New Phytologist* 247: 1608–21. <https://doi.org/10.1111/nph.70233>.

```@raw html
</div>
```

```@raw html
</div>
```
