# Climate-Resilient Coastal Dunes: Marram Grass Adaptation, Root-Pathogen Feedbacks, and ARIA TA5 Plural Value-Frame Governance
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Stages 1 and 2: Non-Linear Burial–Pathogen Tipping and the
    Three-Guild Dune Mosaic
    Trade-off](#stages-1-and-2-non-linear-burialpathogen-tipping-and-the-three-guild-dune-mosaic-trade-off)
  - [Stages 3 and 4: Genomic-Prediction Transfer Decay, Eco-Evo PVA, and
    TA5 Outranking
    Governance](#stages-3-and-4-genomic-prediction-transfer-decay-eco-evo-pva-and-ta5-outranking-governance)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
  - [Optional Aeolian Sediment-Transport Coupling via `Aeolis.jl`
    (GPLv3+)](#optional-aeolian-sediment-transport-coupling-via-aeolisjl-gplv3)
- [References](#references)

## Ecological Context and Management Problem

Coastal foredunes engineered by marram grass (*Calamagrostis arenaria*,
syn. *Ammophila arenaria*) form natural flood-defence barriers along
roughly 10% of the UK coastline (Temmerman et al. 2013), while
supporting more than 70 UK priority specialist species adapted to
dynamic bare sand and damp dune slacks (Provoost et al. 2011; Pye et al.
2014; Delgado-Fernandez et al. 2019). Marram is a quintessential
biophysical ecosystem engineer whose persistence sits inside a tight
non-linear sand-accretion window. Moderate wind-blown sand burial
stimulates shoot production, peaking at $0.31\text{ m season}^{-1}$
($[0.27, 0.35]\text{ m}$; Nolet et al.
(2018); Huiskes (1979)), while mature tussocks tolerate gradual burial
up to a lethal smothering threshold of $0.80$–$1.00\text{ m yr}^{-1}$
(and rapid single-event burial exceeding exposed canopy height
$\approx 0.10\text{ m}$ kills shoots outright; Maun (1998); Maun (2009);
Maun and Lapierre (1984)). Conversely, once fresh sand accretion ceases
on stabilised rear dunes, host-specific root-feeding nematodes and
soil-borne fungal pathogens colonise the rhizosphere within a month and
slash marram vigour by 50–70% relative to sterilised sand — a classic
negative plant–soil feedback only partially buffered by arbuscular
mycorrhizal fungi (van der Putten et al.
1993; van der Stoel et al. 2002;
De La Peña et al. 2006; Van De Walle et al.
2023).

Foredune architecture is further shaped by heavy-tailed Lévy-like clonal
rhizome expansion ($\mu = 1.98$, shifting toward Brownian expansion
under abundant sand; Reijers et al. (2019);
Reijers et al. (2021); Keijsers et al.
(2015)), rapid seasonal shoot expansion ($6.3\text{ yr}^{-1}$, building
measurable foredune volume within three years; Strypsteen et al.
(2024)), closed-stand shoot densities near $470\text{ shoots m}^{-2}$
(Kosmalla et al. 2025), plastic root-to-shoot allocation under burial
that enhances wave-swash cohesion ($c_{\max} \le 5.0\text{ kPa}$; De
Battisti and Griffin (2020); Figlus et al. (2014)), aeolian drag
partitioning ($a_f = 0.026\text{ m}$; Laporte-Fauret et al. (2024);
Hoonhout and de Vries (2016); Durán and
Moore (2013)), root-zone drought wilting limits ($s_w = 0.096$;
Homberger et al. (2024); Homberger et al.
(2026); Dixon et al. (2004)), and seawater-submergence tolerance
($D_{50} = 9.1\text{ days}$ for rhizome fragments; Aptekar and Rejmánek
(2000)).

Within ARIA’s Accelerated Adaptation programme, two contrasting projects
frame coastal dune intervention:

- **TA1 Marram Adaptation** (Universities of Sheffield and Utrecht):
  evaluating accelerated-adaptation planting stock — including locally
  drought- and burial-selected genotypes, repatriated vigorous
  Australian lineages (originally introduced from Britain in 1883), *C.
  arenaria* ssp. *arenaria* $\times$ ssp. *australis* hybrids, and
  genomic prediction (GP) of burial and heat tolerance (Meuwissen et al.
  2001). Crucially, wild-population studies warn that cross-population
  GP accuracy decays sharply with genetic differentiation ($F_{ST}$;
  Aase et al. (2025)), and distant crosses risk outbreeding depression
  (Aitken and Whitlock 2013).
- **TA5 Governance** (*Nature’s big gamble*, University of Reading,
  RBGE, and University of Sussex): confronting plural normative value
  frames. Coastal flood-defence engineers prize tall, dense,
  wave-attenuating foredunes (Temmerman et al. 2013), whereas
  conservation guardians prize mobile bare-sand mosaics and blowouts
  because over-stabilisation across northwest Europe has already driven
  widespread specialist declines (Provoost et al. 2011; Pye et al. 2014;
  Delgado-Fernandez et al. 2019).

This vignette executes the five-stage pure-MIT workflow of Case Study 12
(`run_marram_dunes`) across `DynamicalResilience`,
`BiodiversityMetrics`, `EffectivePopulationSize`, `PopulationViability`,
`SocioEcologicalGames`, and `DecisionAnalysis`, demonstrating how plural
value frames trigger exact decision rank reversals and govern whether
biological experiments carry positive Value of Information, and
documents the optional GPLv3+ `Aeolis.jl` aeolian-transport coupling
hook.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots, Statistics

spec = marram_dunes_spec()
prov = verify_provenance(spec)
res = run_marram_dunes(seed=2026)
```

## Evidence Base and Parameter Provenance

All 15 parameters in `marram_dunes_spec()` pass
`verify_provenance(spec)`: 10 derive from direct empirical marram
measurements (`:empirical`), one from an *Ammophila* burial
meta-synthesis (`:meta_analysis`), and four are explicitly registered
`:knowledge_gap` parameters (plus one structural biomechanical gap on
root tensile strength $T_r$ documented in the knowledge-gap register
below).

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Seasonal sand burial rate maximising marram shoot growth** (`burial_opt_seasonal`) | 0.31 \[0.27, 0.35\] | m season^-1 | `:empirical` | Dutch coastal foredunes (UAV-imaging field fit, C. arenaria) — Peak growth stimulation measured at 0.31 m per growing season (1 Apr - 30 Sep, 183 days; Nolet2018). | (Nolet et al. 2018; Huiskes 1979) |
| **Upper annual sand burial threshold triggering smothering mortality** (`burial_lethal_annual`) | 0.9 \[0.8, 1.0\] | m yr^-1 | `:meta_analysis` | Ammophila spp. coastal foredunes — Mature Ammophila tolerates gradual accretion up to ~0.8-1.0 m yr^-1 (~78-96 cm yr^-1); rapid/instantaneous burial exceeding exposed canopy height (~0.10 m) smothers shoots (MaunLapierre1984). | (Maun 1998, 2009; Huiskes 1979; Maun and Lapierre 1984) |
| **Clonal rhizome step-size Levy exponent mu of A. arenaria** (`levy_expansion_exponent`) | 1.98 \[1.5, 2.2\] | dimensionless | `:empirical` | European foredunes (C. arenaria; lower bound A. breviligulata mu=1.5) — Heavy-tailed Levy-like clonal expansion (mu = 1.98) creates patchy shoot clusters that optimise early sand trapping and vertical dune building (Reijers2019); shifts toward Brownian under abundant sediment (Reijers2021). | (Reijers et al. 2019, 2021) |
| **Closed-stand shoot density N_max of mature marram** (`shoot_density_max`) | 470.0 \[250.0, 1000.0\] | shoots m^-2 | `:empirical` | North Sea coastal foredunes (C. arenaria) — Biomechanical field measurements of mature C. arenaria stands (Kosmalla2025); canopy height h_max = 0.80 m \[0.65, 1.00\] m. | (Kosmalla et al. 2025; Huiskes 1979) |
| **Relative growth rate of shoot density during full growing season** (`shoot_rgr`) | 6.3 \[4.0, 8.0\] | yr^-1 | `:empirical` | C. arenaria mesocosm & planted Belgian foredune — Derived from 1-year mesocosm shoot expansion (Reijers2021); planted marram measurably builds foredune volume over 3 yr (Strypsteen2024). | (Reijers et al. 2021; Strypsteen et al. 2024) |
| **Root:shoot mass ratio under heavy burial (0.52 m season^-1)** (`root_shoot_ratio_buried`) | 2.5 \[0.5, 3.2\] | kg kg^-1 | `:empirical` | C. arenaria burial mesocosm — Shifts plastically from 0.5 (no burial) to 1.0 (0.26 m/season) to 2.5 (0.52 m/season) (Reijers2021); buried shoots and fine roots increase wave-swash erosion resistance (DeBattisti2020; root reinforcement c_max \<= 5.0 kPa, Figlus2014). | (Reijers et al. 2021; De Battisti and Griffin 2020; Figlus et al. 2014) |
| **Front expansion speed of spreading marram patch** (`lateral_spread_speed`) | 0.4 \[0.3, 0.5\] | m season^-1 | `:empirical` | Dutch barrier-island foredunes — Measured lateral expansion rate of foredune marram patches (Keijsers2015). | (Keijsers et al. 2015) |
| **Relative root-zone soil moisture at marram wilting (s_w)** (`wilting_soil_moisture`) | 0.096 \[0.024, 0.114\] | dimensionless | `:empirical` | C. arenaria root-zone ecohydrology (Z_r = 0.5 m, porosity 0.42) — Stomatal closure starts at s\* = 0.145 \[0.120, 0.155\], field capacity s_fc = 0.16; marram sustains leaf water for ~21 d below wilting (Dixon2004). | (Homberger et al. 2024, 2026; Dixon et al. 2004) |
| **Continuous seawater submergence duration halving rhizome bud survival (D_50)** (`seawater_submergence_d50`) | 9.1 \[1.0, 20.0\] | days | `:empirical` | Ammophila arenaria rhizome fragments (California) — 80% survival after 7 d and 13% after 13 d relative to controls; measured on rhizome fragments rather than intact adult tussocks (Aptekar2000). | (Aptekar and Rejmánek 2000) |
| **Fractional biomass/vigour reduction under accumulated root-zone soil pathogens without fresh burial (p_max)** (`pathogen_vigour_loss_max`) | 0.7 \[0.4, 0.9\] | fraction | `:empirical` | Dutch & European foredunes (A. arenaria live vs sterilised sand) — Live home-rhizosphere sand (root-feeding nematodes and soil pathogens) reduces marram biomass by \>50-70% vs gamma-irradiated controls (VanDerPutten1993); nematodes colonise fresh sand within ~1 month (VanDerStoel2002) while AMF partially suppress them (DeLaPena2006). | (van der Putten et al. 1993; van der Stoel et al. 2002; De La Peña et al. 2006; Van De Walle et al. 2023) |
| **Shoot frontal width per unit canopy height (a_f) for drag partitioning** (`aeolian_frontal_width`) | 0.026 \[0.013, 0.026\] | m | `:empirical` | Ammophila wind-tunnel & AeoLiS ecomorphodynamic models — Governs frontal area index and shear-stress reduction in aeolian transport models (HoonhoutDeVries2016) and maximum foredune height scaling (DuranMoore2013). | (Laporte-Fauret et al. 2024; Hoonhout and de Vries 2016; Durán and Moore 2013) |
| **Genomic-prediction accuracy (r) decay with genetic distance (F_ST) from training panel in wild C. arenaria** (`gp_cross_pop_accuracy_decay`) | 0.25 \[0.05, 0.65\] | correlation | `:knowledge_gap` | Wild UK/European C. arenaria populations (unmeasured; proxy evidence from wild Passer domesticus in Aase2025) — Across-population GP accuracy in wild house sparrows drops sharply and becomes highly variable as F_ST rises (Aase2025); no wild marram GP training panel or cross-population decay curve yet exists. Scoping prior interval only. | (Aase et al. 2025; Meuwissen et al. 2001; Aitken and Whitlock 2013) |
| **Loss rate of open-sand specialist guild occupancy per unit increase in marram sward cover/vigour above mosaic optimum** (`vigour_specialist_guild_tradeoff`) | 0.45 \[0.15, 0.85\] | fraction | `:knowledge_gap` | UK coastal dune systems (sand lizard, natterjack toad, open-sand flora vs dune-slack specialists) — Over-stabilisation is documented across NW Europe (Provoost2011; Pye2014), but the quantitative dose-response linking enhanced/repatriated marram clonal vigour to open-sand vs dune-slack specialist persistence is unmeasured. Scoping prior interval only. | (Provoost et al. 2011; Pye et al. 2014; Delgado-Fernandez et al. 2019) |
| **Rate modifier of root-zone nematode/pathogen accumulation on repatriated Australian or hybrid marram genotypes in UK dune sands** (`enhanced_clone_pathogen_feedback`) | 1.0 \[0.4, 1.6\] | dimensionless | `:knowledge_gap` | Repatriated/hybrid C. arenaria in UK dune soils (unmeasured) — Whether faster-growing Australian/hybrid genotypes escape UK local nematodes (enemy release) or rapidly accumulate higher root-antagonist loads (VanDeWalle2023) is empirically unknown. Scoping prior interval only. | (van der Putten et al. 1993; van der Stoel et al. 2002; Van De Walle et al. 2023; De La Peña et al. 2006) |
| **Relative governance weight on coastal flood-defence utility vs dynamic bare-sand biodiversity (TA5 plural value frames)** (`plural_value_frame_weight_defence`) | 0.5 \[0.1, 0.9\] | weight | `:knowledge_gap` | UK coastal dune governance (Environment Agency, Natural England, local communities, TA5 Briel/Davey) — Flood-defence engineering values tall, dense, stabilised dunes (Temmerman2013), whereas biodiversity conservation and nature-centric frames value dynamic bare-sand mosaics (DelgadoFernandez2019). Structurally normative uncertainty. | (Temmerman et al. 2013; Delgado-Fernandez et al. 2019; Provoost et al. 2011) |

## Multi-Package Mechanistic Analysis

### Stages 1 and 2: Non-Linear Burial–Pathogen Tipping and the Three-Guild Dune Mosaic Trade-off

In Stage 1 (`DynamicalResilience`), equilibrium marram vigour captures
both sides of the burial niche: under **zero sand burial**
($0.0\text{ m yr}^{-1}$), root-pathogen build-up collapses equilibrium
vigour to $0.0159$ (van der Putten et al.
1993); at **optimal seasonal burial** ($0.31\text{ m yr}^{-1}$;
Nolet et al. (2018)), local marram reaches
$0.829$ ($390\text{ shoots m}^{-2}$ of $N_{\max} = 470\text{ m}^{-2}$;
Kosmalla et al. (2025)) and vigorous hybrid stock reaches $0.861$; above
the **lethal smothering threshold**
($1.15\text{ m yr}^{-1} > 1.0\text{ m yr}^{-1}$; Maun (1998); Maun
(2009)), shoots collapse to $0.0028$. At moderate-high burial
($0.45\text{ m yr}^{-1}$), 1D potential analysis confirms bistability
(two attractors), with vigorous hybrids deepening the potential escape
barrier from $0.0638$ to $0.0950$ (Kramers escape time rising from
$3.34 \times 10^{16}$ to $1.07 \times 10^{24}$). Notably, along the full
burial ramp into smothering (`0.31` to `0.87 m/yr`), the rolling
early-warning trend yields negative Kendall rank correlations
($\tau_{\text{var}} = -0.746$, $\tau_{\text{AC1}} = -0.562$) because the
trajectory crosses the fold mid-ramp onto the strongly damped low-vigour
branch where stochastic variance collapses — a diagnostic warning
against applying blind variance trends across already-tipped transects.

In Stage 2 (`BiodiversityMetrics`), a 10-species, four-zone coastal dune
community spanning open-sand pioneers (4 species), foredune marram
associates (3 species), and damp dune-slack specialists (3 species)
quantifies the over-stabilisation cost (Provoost et al. 2011; Pye et al.
2014). Replacing a dynamic local mosaic with a dense vigorous hybrid
sward slashes open-sand pioneer abundance by **65.0%** ($182.0$ to
$63.69$), drops regional Shannon Hill diversity ($q = 1$) from $9.87$ to
$6.84$ and Pielou evenness from $0.994$ to $0.835$, and inflates
Sørensen multisite dissimilarity from $0.097$ to $0.467$ through local
extirpation of bare-sand taxa.

``` julia
b_grid = [0.0, 0.05, 0.12, 0.20, 0.31, 0.45, 0.60, 0.72, 0.82, 0.90, 1.00, 1.15]
v_loc = Float64[]
v_hyb = Float64[]
v_rel = Float64[]
v_bup = Float64[]
for b in b_grid
    rb = run_marram_dunes(seed=2026, burial_rate_m_yr=b)
    push!(v_loc, rb.metrics[:vigour_optimal_burial])
    push!(v_hyb, rb.metrics[:vigour_hybrid_optimal])
    push!(v_rel, run_marram_dunes(seed=2026, burial_rate_m_yr=b, pathogen_feedback_modifier=0.4).metrics[:vigour_optimal_burial])
    push!(v_bup, run_marram_dunes(seed=2026, burial_rate_m_yr=b, pathogen_feedback_modifier=1.6).metrics[:vigour_optimal_burial])
end

p1 = plot(b_grid, v_loc; label="Local stock (1.0x)", color=:navy, lw=2.4, marker=:circle, markersize=3.5,
          xlabel="Annual sand burial rate (m / yr)", ylabel="Equilibrium marram vigour (N / N_max)",
          title="Burial Niche & Pathogen Degeneration", legend=:topright,
          legendfontsize=8, ylim=(-0.03, 1.42))
plot!(p1, b_grid, v_hyb; label="Vigorous hybrid", color=:seagreen, lw=2.2, ls=:dash)
plot!(p1, b_grid, v_rel; label="Enemy release (0.4x)", color=:steelblue, lw=1.6, ls=:dot)
plot!(p1, b_grid, v_bup; label="Rapid build-up (1.6x)", color=:firebrick, lw=1.6, ls=:dashdot)
vline!(p1, [0.31]; color=:grey40, ls=:dot, lw=1.2, label="")
vline!(p1, [0.90]; color=:firebrick, ls=:dot, lw=1.2, label="")

bio = res.stages.biodiversity
g_lbls = ["Open-sand\npioneers", "Shannon\nHill q=1", "Evenness\n(x10)", "Sorensen\ndissim. (x10)"]
loc_vals = [bio.open_sand_guild_local / 20.0, bio.hill_q1_local, 10.0 * bio.evenness_local, 10.0 * bio.baselga_sor_local]
hyb_vals = [bio.open_sand_guild_hybrid / 20.0, bio.hill_q1_hybrid, 10.0 * bio.evenness_hybrid, 10.0 * bio.baselga_sor_hybrid]
x = 1:4
p2 = bar(x .- 0.18, loc_vals; bar_width=0.34, label="Local dynamic mosaic", color=:steelblue, alpha=0.88,
         xticks=(x, g_lbls), ylabel="Scaled community index",
         title="Over-Stabilisation Biodiversity Cost", legend=:topright,
         legendfontsize=8, ylim=(0, 13.0))
bar!(p2, x .+ 0.18, hyb_vals; bar_width=0.34, label="Vigorous hybrid sward", color=:darkorange, alpha=0.88)

fig1 = plot(p1, p2; layout=(1, 2), size=(860, 370),
            bottom_margin=7Plots.mm, left_margin=5Plots.mm, right_margin=4Plots.mm)
png_figure(fig1)
```

```@raw html
<div id="fig-marram-burial-biodiv">
```

![](12_marram_coastal_dunes_files/figure-commonmark/fig-marram-burial-biodiv-output-1.png)

Figure 1: Equilibrium marram vigour across annual sand burial showing
zero-burial pathogen degeneration, the 0.31 m/yr peak, and the 0.90 m/yr
smothering cliff across stock types and pathogen-feedback bounds (left),
and three-guild community collapse under over-stabilised hybrid swards
(right).

```@raw html
</div>
```

### Stages 3 and 4: Genomic-Prediction Transfer Decay, Eco-Evo PVA, and TA5 Outranking Governance

In Stage 3 (`EffectivePopulationSize` and `PopulationViability`), a
structured metapopulation model translates dispersal rate into genetic
differentiation $F_{ST}$ and cross-population genomic-prediction
accuracy (Aase et al. 2025). Between regionally connected UK foredunes
($m = 0.015$, $F_{ST} = 0.022$, global eigenvalue $N_e = 368.1$), GP
accuracy remains high ($r = 0.576$), whereas across distant or
repatriated Australian/hybrid lineages ($m = 0.002$, $F_{ST} = 0.168$,
global $N_e = 432.6$), accuracy falls by more than half to $r = 0.258$.
In 35-year moving-optimum eco-evolutionary PVA under coastal warming and
sea-level stress (optimum shift speed $0.048$),
`:selected_burial_drought` stock attains **100.0% persistence**
(critical tracking speed $0.0837$), outperforming both
`:genomic_hybrid_vigorous` (**79.2%**, degraded by cross-population GP
error and $0.14$ outbreeding penalty; Aitken and Whitlock (2013)) and
unimproved `:local_marram_stock` (**55.0%**, critical speed
$0.0471 < 0.048$).

In Stage 4 (`SocioEcologicalGames`), multi-criteria outranking
(`PROMETHEE II`, `ELECTRE I`) and asymmetric two-player
`nash_bargaining` expose the TA5 normative fault line. Under a **coastal
flood-defence weight vector** ($[0.65, 0.12, 0.13, 0.10]$),
`PROMETHEE II` ranks
`[:selected_burial_drought, :genomic_hybrid_vigorous, :local_marram_stock, :no_intervention]`.
Under a **nature-centric weight vector** ($[0.10, 0.38, 0.24, 0.28]$),
the ranking inverts completely to
`[:local_marram_stock, :no_intervention, :selected_burial_drought, :genomic_hybrid_vigorous]`.
The `ELECTRE I` non-dominated kernel under balanced weights retains
`[:no_intervention, :local_marram_stock, :genomic_hybrid_vigorous]`,
while two-player Nash bargaining between the Coastal Flood Authority and
Dune Biodiversity Guardian (disagreement point $[0.35, 0.55]$) converges
on `:local_marram_stock` at payoffs **$[0.66, 0.84]$** (Nash product
$0.300$).

``` julia
gp = res.stages.genetics_pva
fst_grid = collect(range(0.0, 0.25; length=100))
r_curve = 0.65 .* exp.(-5.5 .* fst_grid)

p1 = plot(fst_grid, r_curve; label="GP decay r = 0.65 exp(-5.5 F_ST)", color=:navy, lw=2.3,
          xlabel="Genetic differentiation (F_ST)", ylabel="Genomic prediction accuracy (r)",
          title="Cross-Population GP Transfer Decay", legend=:topright,
          legendfontsize=8, ylim=(0.1, 0.88))
scatter!(p1, [gp.fst_regional], [gp.gp_accuracy_regional]; label="Regional UK (F_ST=0.022, r=0.576)",
         color=:seagreen, markersize=7, marker=:circle)
scatter!(p1, [gp.fst_distant], [gp.gp_accuracy_distant]; label="Distant/hybrid (F_ST=0.168, r=0.258)",
         color=:firebrick, markersize=7, marker=:diamond)

# TA5 bargaining space across the 4 discrete options
b_def = [0.38, 0.66, 0.82, 0.95]
b_bio = [0.80, 0.84, 0.66, 0.30]
b_lbls = ["No interv.", "Local stock\n(Nash opt.)", "Selected\nburial/drought", "Genomic\nhybrid"]
p2 = plot(b_def, b_bio; color=:grey60, ls=:dash, lw=1.5, label="Option frontier",
          xlabel="Coastal Flood Authority utility", ylabel="Dune Biodiversity Guardian utility",
          title="TA5 Plural-Frame Bargaining Space", legend=:bottomleft,
          xlim=(0.30, 1.05), ylim=(0.22, 0.96))
scatter!(p2, b_def, b_bio; color=[:grey50, :seagreen, :steelblue, :firebrick],
         markersize=7, label="")
scatter!(p2, [0.35], [0.55]; color=:black, marker=:xcross, markersize=8, label="Disagreement (0.35, 0.55)")
annotate!(p2, 0.39, 0.74, text(b_lbls[1], 8, :left))
annotate!(p2, 0.66, 0.91, text(b_lbls[2], 8, :center))
annotate!(p2, 0.86, 0.72, text(b_lbls[3], 8, :center))
annotate!(p2, 0.93, 0.37, text(b_lbls[4], 8, :right))

fig2 = plot(p1, p2; layout=(1, 2), size=(850, 370),
            bottom_margin=6Plots.mm, left_margin=5Plots.mm, right_margin=4Plots.mm)
png_figure(fig2)
```

```@raw html
<div id="fig-marram-gp-pva">
```

![](12_marram_coastal_dunes_files/figure-commonmark/fig-marram-gp-pva-output-1.png)

Figure 2: Cross-population genomic-prediction accuracy decay with
genetic differentiation F_ST contrasting regional UK dunes against
distant/hybrid lineages (left), and 35-year eco-evolutionary PVA
persistence alongside the TA5 Coastal Authority vs Biodiversity Guardian
bargaining frontier (right).

```@raw html
</div>
```

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Stage 5 (`DecisionAnalysis`) integrates all five documented knowledge
gaps — including four parameterised gaps plus the structural
root-tensile-strength prior — across an eight-state decision problem
crossing GP accuracy (`low_r = 0.10` vs `high_r = 0.55`), root-pathogen
feedback (`enemy_release = 0.50` vs `rapid_buildup = 1.50`), and the
open-sand guild trade-off (`mild = 0.20` vs `steep = 0.75`).

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `marram_gp_distance_decay` | `gp_cross_pop_accuracy_decay` | `high` | Rate at which genomic prediction accuracy for sedimentation and heat tolerance decays with genetic differentiation (F_ST) between the training panel and target UK dune populations is unmeasured (Aase2025; Meuwissen2001). | Overconfident GP scores on genetically distant dunes risk propagating maladapted genotypes or inducing outbreeding depression (AitkenWhitlock2013) while incurring propagation cost. | Metapopulation F_ST accuracy decay curve and latent GP-accuracy states in 8-state DecisionProblem; EVSI for local validation plots before bulk propagation. | Cross-validation across geographically and genetically stratified UK/European C. arenaria populations (low vs high F_ST) phenotyped for burial and heat tolerance in common-garden dune mesocosms. |
| `marram_vigour_biodiversity_tradeoff` | `vigour_specialist_guild_tradeoff` | `high` | Quantitative trade-off curve between enhanced marram dune-building vigour/sward closure and joint persistence of open-sand specialists vs damp dune-slack specialists is unmeasured (Provoost2011; Pye2014; DelgadoFernandez2019). | Maximising foredune volume via vigorous clonal stock can over-stabilise dunes, eliminating mobile bare sand required by \>70 UK priority species even while raising coastal flood protection. | Three-guild BiodiversityMetrics community matrix (open-sand, foredune, dune-slack) coupled to vigour-trade-off states in DecisionAnalysis and TA5 PROMETHEE/ELECTRE governance. | Multi-year BACI field trials comparing standard local vs enhanced/mixed marram planting densities, measuring sand mobility, blowout frequency, slack hydrology, and specialist flora/invertebrate/herptile occupancy. |
| `marram_clone_pathogen_interaction` | `enhanced_clone_pathogen_feedback` | `high` | Interaction between enhanced clonal growth (repatriated Australian or hybrid ssp. australis stock) and UK root-zone nematode/fungal pathogen build-up (p_max) is untested (VanDerPutten1993; VanDeWalle2023). | Temporary enemy release could confer rapid initial dominance (raising invasiveness and over-stabilisation risk), whereas accelerated pathogen accumulation could cause sudden stand collapse once accretion slows. | Pathogen feedback modifier in \[0.40, 1.60\] scaling DynamicalResilience vigour stability and enemy-release vs rapid-buildup states; EVSI for plant-soil-feedback bioassays. | Multi-generation plant-soil feedback (PSF) greenhouse and field-soil bioassays testing UK-native, Australian-repatriated, and hybrid C. arenaria in live vs sterilised UK foredune soils with nematode/AMF quantification (DeLaPena2006). |
| `marram_plural_value_frames` | `plural_value_frame_weight_defence` | `high` | No single consensus trade-off weight exists between human-centred coastal flood-defence utility (Temmerman2013) and nature-centric dynamic bare-sand ecosystem integrity (DelgadoFernandez2019), the central governance problem of ARIA TA5. | Optimal planting material and intervention scale invert across value frames (vigorous genomic/hybrid stock under flood-defence framing vs dynamic native mosaic under nature-centric framing). | Exact policy_regions, one_way_thresholds, weight_sweep, rank_reversals, ParetoFront, PROMETHEE II, and Nash bargaining across w_defence in \[0.10, 0.90\]. | Participatory TA5 governance co-design (public dialogues, statutory coastal authorities, conservation NGOs) eliciting acceptable risk-appetite thresholds and nature-aligned charter criteria across UK dune sites. |
| `marram_root_tensile_strength` | `structural` | `low` | Root tensile strength (T_r, default prior 15 MPa \[10, 40\]) and live-canopy overlap factor (kappa) have not been directly measured for C. arenaria, creating structural uncertainty in wave-collision scarp failure. | Directly scales root-reinforcement cohesion (c_r) during extreme storm surges and wave collision (DeBattisti2020; Figlus2014). | Flagged as an explicit structural prior gap outside the core MIT reduced-order model; resolved in live wave-scarp simulations via the optional Aeolis.jl extension hook. | Direct biomechanical root tensile testing across root diameter classes and rhizome burial ages in UK C. arenaria stands using Kosmalla2025 methodology. |

| Marram planting option | Nature frame (w=0.15) | Balanced frame (w=0.50) | Defence frame (w=0.85) | Pareto optimal |
|:---|---:|---:|---:|---:|
| `no_intervention` | 0.714 | 0.56 | 0.406 | \- |
| `local_marram_stock` | 0.793 | 0.722 | 0.65 | yes |
| `selected_burial_drought` | 0.601 | 0.662 | 0.724 | yes |
| `genomic_hybrid_vigorous` | 0.271 | 0.484 | 0.697 | \- |

Four central findings tie TA1 biological R&D directly to TA5 governance:

1.  **Exact plural-value-frame rank reversal at
    $w_{\text{defence}}^* = 0.6565$**: Across the normative weight
    interval $w_{\text{defence}} \in [0.10, 0.90]$
    (`marram_plural_value_frames`), `policy_regions` and
    `one_way_thresholds` prove that **`:local_marram_stock`** dominates
    for $w_{\text{defence}} < 0.6565$ (covering both the nature-centric
    frame and the balanced $w = 0.50$ baseline, where it also wins
    `MinimaxRegret` and credal `GammaMaximin`), whereas
    **`:selected_burial_drought`** takes over for
    $w_{\text{defence}} > 0.6565$. Comparing the defence ($0.85$) and
    nature ($0.15$) frames triggers **four pairwise rank reversals**
    (`rank_reversals`), with `ParetoFront` narrowing viable compromise
    options to `[:local_marram_stock, :selected_burial_drought]`.
2.  **Epistemic VOI vanishes at the balanced frame
    ($\text{EVPI} = 0.0$)**: Under balanced coastal–biodiversity weights
    ($w_{\text{defence}} = 0.50$), **$\text{EVPI} = 0.0$** and credal
    `robust_evpi = [0.0, 0.0]`: `:local_marram_stock` dominates across
    all eight epistemic states regardless of GP transfer accuracy,
    pathogen feedback, or guild steepness. Biological field experiments
    cannot resolve a fundamentally normative governance disagreement.
3.  **Under the coastal flood-defence frame
    ($w_{\text{defence}} = 0.85$), GP transfer decay
    (`marram_gp_distance_decay`) drives 100% of VOI**: Once coastal
    defence governs policy, $\text{EVPI} = 0.0638$ and
    **$\text{EVPPI}(\text{GP accuracy}) = 0.0638$** (versus only
    $0.0049$ for root-pathogen feedback,
    `marram_clone_pathogen_interaction`), because high GP transfer
    accuracy allows `:genomic_hybrid_vigorous` to surpass
    `:selected_burial_drought`. A local GP validation plot (cost
    $0.025$) delivers **$\text{EVSI} = 0.0407$ and strictly positive
    $\text{ENBS} = +0.0157$**, whereas a standalone plant–soil-feedback
    greenhouse bioassay (cost $0.020$) yields $\text{EVSI} = 0.0$
    ($\text{ENBS} = -0.020$).
4.  **Biodiversity trade-off (`marram_vigour_biodiversity_tradeoff`) and
    structural biomechanical uncertainty
    (`marram_root_tensile_strength`)**: Open-sand specialist loss shapes
    the *location* of the TA5 switch threshold
    ($w_{\text{defence}}^* = 0.6565$), while unmeasured *C. arenaria*
    root tensile strength ($T_r$, default prior $15\text{ MPa}$
    $[10, 40]$) governs storm-surge scarp cohesion and is directly
    accessible through the optional `Aeolis.jl` wave-collision
    extension.

``` julia
ws = collect(0.10:0.05:0.90)
eu_mat = Matrix{Float64}(undef, 4, length(ws))
evpi_w = Vector{Float64}(undef, length(ws))
for (k, w) in enumerate(ws)
    rw = run_marram_dunes(seed=2026, value_frame_weight_defence=w)
    eu_mat[:, k] = rw.stages.decision.eu_result.scores
    evpi_w[k] = rw.voi_summary[:evpi]
end

w_star = dec.one_way_thresholds[1].threshold
p1 = plot(ws, eu_mat[2, :]; label="Local marram stock", color=:seagreen, lw=2.5,
          xlabel="Flood-defence value weight (w_defence)",
          ylabel="Expected utility",
          title="TA5 Policy Regions & Rank Reversal", legend=:topright,
          legendfontsize=8, ylim=(0.24, 1.16))
plot!(p1, ws, eu_mat[3, :]; label="Selected burial/drought", color=:steelblue, lw=2.5)
plot!(p1, ws, eu_mat[1, :]; label="No intervention", color=:grey45, ls=:dash, lw=1.9)
plot!(p1, ws, eu_mat[4, :]; label="Genomic hybrid vigorous", color=:firebrick, ls=:dot, lw=2.1)
vline!(p1, [w_star]; label="Switch w* = 0.6565", color=:black, ls=:dashdot, lw=1.6)

voi = res.voi_summary
vl = ["ENBS (PSF bioassay)", "ENBS (GP validation)", "EVSI (GP validation)",
      "EVPPI (PSF, defence)", "EVPPI (GP, defence)", "EVPI (defence w=0.85)",
      "EVPI (balanced w=0.50)"]
vv = [voi[:enbs_psf_bioassay], voi[:enbs_gp_validation], voi[:evsi_gp_validation],
      voi[:evppi_pathogen_defence], voi[:evppi_gp_accuracy_defence],
      voi[:evpi_defence_frame], voi[:evpi]]
vc = [:firebrick, :forestgreen, :seagreen, :goldenrod, :darkorange, :navy, :grey60]
p2 = bar(1:length(vl), vv; orientation=:h, yticks=(1:length(vl), vl),
         color=vc, alpha=0.88, legend=false,
         xlabel="Value of Information (utility units)",
         title="Frame-Dependent VOI",
         xlim=(-0.028, 0.078))
vline!(p2, [0.0]; color=:black, lw=1.0)

fig3 = plot(p1, p2; layout=(1, 2), size=(890, 385),
            bottom_margin=6Plots.mm, left_margin=6Plots.mm, right_margin=5Plots.mm)
png_figure(fig3)
```

```@raw html
<div id="fig-marram-ta5-voi">
```

![](12_marram_coastal_dunes_files/figure-commonmark/fig-marram-ta5-voi-output-1.png)

Figure 3: Expected utility of all four marram strategies across the TA5
plural value-frame weight w_defence in \[0.10, 0.90\] showing the exact
switch threshold at w\* = 0.6565 (left), and frame-dependent Value of
Information showing zero balanced-frame EVPI versus positive
defence-frame GP validation ENBS (right).

```@raw html
</div>
```

### Optional Aeolian Sediment-Transport Coupling via `Aeolis.jl` (GPLv3+)

Core `EcologicalCaseStudies.jl` remains strictly MIT-licensed by keeping
`Aeolis.jl` (GPLv3+) as an optional weak dependency
(`EcologicalCaseStudiesAeolisExt`). When `Aeolis.jl` is loaded in a
GPLv3+-compatible environment, `couple_aeolis_dune_simulator` couples
two-year single-cell `MarramCell` burial, soil-biota pressure,
root-reinforcement ($c_r \cdot z_r$), and storm-submergence dynamics
with a live 1D cross-shore `AeolisProblem` aeolian transport transect
(Hoonhout and de Vries 2016; De Battisti and
Griffin 2020; Figlus et al. 2014) — enabling direct Sobol sweeps over
unmeasured root tensile strength ($T_r$) and canopy overlap ($\kappa$):

``` julia
using EcologicalCaseStudies, Aeolis

res = run_marram_dunes(seed=2026)
coupled = couple_aeolis_dune_simulator(res; days=730, wind_speed=12.0)
# Returns final shoot densities, soil-biota pressures, integrated root reinforcement (kN/m)
# across static, optimal-accretion, and storm-surge regimes, plus 1D Aeolis bed-elevation change.
```

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Aase2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Aase, Kenneth, Hamish A. Burnett, Henrik Jensen, and Stefanie Muff. 2025. “How Accurate Is Genomic Prediction Across Wild Populations?” *Evolution* 79 (12): 2612–28. <https://doi.org/10.1093/evolut/qpaf202>.

```@raw html
</div>
```

```@raw html
<div id="ref-AitkenWhitlock2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Aitken, Sally N., and Michael C. Whitlock. 2013. “Assisted Gene Flow to Facilitate Local Adaptation to Climate Change.” *Annual Review of Ecology, Evolution, and Systematics* 44: 367–88. <https://doi.org/10.1146/annurev-ecolsys-110512-135747>.

```@raw html
</div>
```

```@raw html
<div id="ref-Aptekar2000" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Aptekar, Rachel, and Marcel Rejmánek. 2000. “The Effect of Sea-Water Submergence on Rhizome Bud Viability of the Introduced *Ammophila Arenaria* and the Native *Leymus Mollis* in California.” *Journal of Coastal Conservation* 6: 107–11. <https://doi.org/10.1007/BF02730474>.

```@raw html
</div>
```

```@raw html
<div id="ref-DeBattisti2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

De Battisti, Davide, and John N. Griffin. 2020. “Below-Ground Biomass of Plants, with a Key Contribution of Buried Shoots, Increases Foredune Resistance to Wave Swash.” *Annals of Botany* 125: 325–34. <https://doi.org/10.1093/aob/mcz125>.

```@raw html
</div>
```

```@raw html
<div id="ref-DeLaPena2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

De La Peña, Eduardo, Susana Rodríguez Echeverría, Wim H. van der Putten, Helena Freitas, and Maurice Moens. 2006. “Mechanism of Control of Root-Feeding Nematodes by Mycorrhizal Fungi in the Dune Grass *Ammophila Arenaria*.” *New Phytologist* 169 (4): 829–40. <https://doi.org/10.1111/j.1469-8137.2005.01602.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-DelgadoFernandez2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Delgado-Fernandez, Irene, Robin G. D. Davidson-Arnott, and Patrick A. Hesp. 2019. “Is ‘Re-Mobilisation’ Nature Restoration or Nature Destruction? A Commentary.” *Journal of Coastal Conservation* 23 (6): 1093–103. <https://doi.org/10.1007/s11852-019-00716-9>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dixon2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dixon, Jennifer M., Michael J. Hilton, and Peter Bannister. 2004. “*Desmoschoenus Spiralis* Displacement by *Ammophila Arenaria*: The Role of Drought.” *New Zealand Journal of Ecology* 28 (2): 207–13. <https://newzealandecology.org/nzje/2227>.

```@raw html
</div>
```

```@raw html
<div id="ref-DuranMoore2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Durán, Orencio, and Laura J. Moore. 2013. “Vegetation Controls on the Maximum Size of Coastal Dunes.” *Proceedings of the National Academy of Sciences* 110: 17217–22. <https://doi.org/10.1073/pnas.1307580110>.

```@raw html
</div>
```

```@raw html
<div id="ref-Figlus2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Figlus, Jens, Jacob M. Sigren, Anna R. Armitage, and Robert C. Tyler. 2014. “Erosion of Vegetated Coastal Dunes.” *Coastal Engineering Proceedings* 1 (34): sediment.20. <https://doi.org/10.9753/icce.v34.sediment.20>.

```@raw html
</div>
```

```@raw html
<div id="ref-Homberger2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Homberger, Jan-Markus, Aaron Lynch, Michel Riksen, and Juul Limpens. 2024. “Growth Response of Dune-Building Grasses to Precipitation.” *Ecohydrology* 18 (2): e2634. <https://doi.org/10.1002/eco.2634>.

```@raw html
</div>
```

```@raw html
<div id="ref-Homberger2026" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Homberger, Jan-Markus, Glenn Strypsteen, Abbey L. Marcotte, Sasja van Rosmalen, Michel Riksen, and Juul Limpens. 2026. “Plant-Water Interactions Shape Coastal Dune Evolution in a Changing Climate.” *Journal of Hydrology* 668: 134921. <https://doi.org/10.1016/j.jhydrol.2026.134921>.

```@raw html
</div>
```

```@raw html
<div id="ref-HoonhoutDeVries2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hoonhout, Bas M., and Sierd de Vries. 2016. “A Process-Based Model for Aeolian Sediment Transport and Spatiotemporal Varying Sediment Availability.” *Journal of Geophysical Research: Earth Surface* 121: 1555–75. <https://doi.org/10.1002/2015JF003692>.

```@raw html
</div>
```

```@raw html
<div id="ref-Huiskes1979" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Huiskes, A. H. L. 1979. “*Ammophila Arenaria* (L.) Link (*Psamma Arenaria* (L.) Roem. Et Schult.; *Calamagrostis Arenaria* (L.) Roth).” *Journal of Ecology* 67 (1): 363–82. <https://doi.org/10.2307/2259356>.

```@raw html
</div>
```

```@raw html
<div id="ref-Keijsers2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Keijsers, Joep G. S., Alma V. De Groot, and Michel J. P. M. Riksen. 2015. “Vegetation and Sedimentation on Coastal Foredunes.” *Geomorphology* 228: 723–34. <https://doi.org/10.1016/j.geomorph.2014.10.027>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kosmalla2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kosmalla, Viktoria, Oliver Lojek, Jana Carus, et al. 2025. “Biomechanical Parameters of Marram Grass (*Calamagrostis Arenaria*) for Advanced Modeling of Dune Vegetation.” *Earth Surface Dynamics* 13: 791–825. <https://doi.org/10.5194/esurf-13-791-2025>.

```@raw html
</div>
```

```@raw html
<div id="ref-LaporteFauret2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Laporte-Fauret, Quentin, Meagan Wengrove, Peter Ruggiero, et al. 2024. “A New Approach to Account for Species-Specific Sand Capture by Plants in an Aeolian Sediment Transport and Coastal Dune Building Model.” *Journal of Geophysical Research: Earth Surface* 129: e2024JF007867. <https://doi.org/10.1029/2024JF007867>.

```@raw html
</div>
```

```@raw html
<div id="ref-Maun1998" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Maun, M. Anwar. 1998. “Adaptations of Plants to Burial in Coastal Sand Dunes.” *Canadian Journal of Botany* 76 (5): 713–38. <https://doi.org/10.1139/b98-058>.

```@raw html
</div>
```

```@raw html
<div id="ref-Maun2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Maun, M. Anwar. 2009. *The Biology of Coastal Sand Dunes*. Oxford University Press. <https://doi.org/10.1093/oso/9780198570356.001.0001>.

```@raw html
</div>
```

```@raw html
<div id="ref-MaunLapierre1984" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Maun, M. Anwar, and Jacques Lapierre. 1984. “The Effects of Burial by Sand on *Ammophila Breviligulata*.” *Journal of Ecology* 72: 827–39. <https://doi.org/10.2307/2259534>.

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
<div id="ref-Nolet2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Nolet, Corjan, Marinka van Puijenbroek, Juha Suomalainen, Juul Limpens, and Michel Riksen. 2018. “UAV-Imaging to Model Growth Response of Marram Grass to Sand Burial: Implications for Coastal Dune Development.” *Aeolian Research* 31: 50–61. <https://doi.org/10.1016/j.aeolia.2017.08.006>.

```@raw html
</div>
```

```@raw html
<div id="ref-Provoost2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Provoost, Sam, M. Laurence M. Jones, and Sally E. Edmondson. 2011. “Changes in Landscape and Vegetation of Coastal Dunes in Northwest Europe: A Review.” *Journal of Coastal Conservation* 15 (1): 207–26. <https://doi.org/10.1007/s11852-009-0068-5>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pye2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pye, Kenneth, Simon J. Blott, and Michael A. Howe. 2014. “Coastal Dune Stabilization in Wales and Requirements for Rejuvenation.” *Journal of Coastal Conservation* 18 (1): 27–54. <https://doi.org/10.1007/s11852-013-0294-8>.

```@raw html
</div>
```

```@raw html
<div id="ref-Reijers2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Reijers, Valérie C., Selwyn Hoeks, Jim van Belzen, et al. 2021. “Sediment Availability Provokes a Shift from Brownian to Lévy-Like Clonal Expansion in a Dune Building Grass.” *Ecology Letters* 24: 258–68. <https://doi.org/10.1111/ele.13638>.

```@raw html
</div>
```

```@raw html
<div id="ref-Reijers2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Reijers, Valérie C., Koen Siteur, Selwyn Hoeks, et al. 2019. “A Lévy Expansion Strategy Optimizes Early Dune Building by Beach Grasses.” *Nature Communications* 10: 2656. <https://doi.org/10.1038/s41467-019-10699-8>.

```@raw html
</div>
```

```@raw html
<div id="ref-Strypsteen2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Strypsteen, Glenn, Dries Bonte, Charlotte Taelman, Jennifer Derijckere, and Pieter Rauwoens. 2024. “Three Years of Morphological Dune Development After Planting Marram Grass on a Beach.” *Earth Surface Processes and Landforms* 49 (10): 2980–97. <https://doi.org/10.1002/esp.5870>.

```@raw html
</div>
```

```@raw html
<div id="ref-Temmerman2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Temmerman, Stijn, Patrick Meire, Tjeerd J. Bouma, Peter M. J. Herman, Tom Ysebaert, and Huib J. De Vriend. 2013. “Ecosystem-Based Coastal Defence in the Face of Global Change.” *Nature* 504 (7478): 79–83. <https://doi.org/10.1038/nature12859>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanDeWalle2023" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Van De Walle, Ruben, François Massol, Martijn L. Vandegehuchte, and Dries Bonte. 2023. “The Functional Composition of Dune Nematode Communities Is Structured by Both Biogeographic Region and the Local Marram Grass Environment.” *European Journal of Soil Biology* 117: 103511. <https://doi.org/10.1016/j.ejsobi.2023.103511>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanDerPutten1993" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

van der Putten, Wim H., Cor van Dijk, and B. A. M. Peters. 1993. “Plant-Specific Soil-Borne Diseases Contribute to Succession in Foredune Vegetation.” *Nature* 362: 53–56. <https://doi.org/10.1038/362053a0>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanDerStoel2002" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

van der Stoel, Corine D., Wim H. van der Putten, and Henk Duyts. 2002. “Development of a Negative Plant-Soil Feedback in the Expansion Zone of the Clonal Grass *Ammophila Arenaria* Following Root Formation and Nematode Colonization.” *Journal of Ecology* 90: 978–88. <https://doi.org/10.1046/j.1365-2745.2002.00727.x>.

```@raw html
</div>
```

```@raw html
</div>
```
