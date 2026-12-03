# Ecosystem-Based Transboundary Fisheries under Climate Warming, Food-Web Tipping and Strategic Harvesting
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Ecopath/Ecosim Wasp-Waist Food Web, Stability, and Fold
    Bifurcation](#ecopathecosim-wasp-waist-food-web-stability-and-fold-bifurcation)
  - [Transboundary Great Fish War, Cooperative Core Sharing, and
    Closed-Loop
    MSE](#transboundary-great-fish-war-cooperative-core-sharing-and-closed-loop-mse)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
- [References](#references)

## Ecological Context and Management Problem

Eastern-boundary upwelling systems such as the Southern Benguela exhibit
a characteristic “wasp-waist” trophic architecture in which immense
energy fluxes from phytoplankton and zooplankton pass through just a few
small pelagic forage-fish species — principally anchovy (*Engraulis*)
and sardine (*Sardinops*) — before supporting piscivorous fishes, marine
mammals, and breeding seabirds (Cury et al. 2000; Shannon et al. 2003).
Because upper-trophic predators depend nonlinearly on forage-fish
availability, a global synthesis of 14 seabird species across seven
marine ecosystems revealed a consistent inflection at $34.6\%$
(“one-third”) of maximum observed prey biomass, below which seabird
breeding success declines abruptly and becomes highly volatile (Cury et
al. 2011).

Managing wasp-waist pelagic fisheries is simultaneously a food-web
dynamics problem, a climate-tipping problem, and a strategic
transboundary governance problem. Globally, $63\%$ of assessed marine
fish stocks have required lower exploitation rates to rebuild biomass
and ecosystem services (Worm et al. 2006, 2009), while historical ocean
warming has already reduced average stock Maximum Sustainable Yield
(MSY) by $4.1\%$, with regional losses exceeding $15\%$ in strongly
warming shelf ecosystems (Free et al. 2019). Compounding warming and
intensive fishing can erode resilience until a fold bifurcation triggers
an irreversible regime shift (Scheffer et al. 2001), preceded only
noisily by statistical early-warning signals such as rising lag-1
autocorrelation and rolling variance (Dakos et al. 2012).

Layered onto this ecological nonlinearity is jurisdictional
fragmentation: $67\%$ of commercially exploited marine species ($633$ of
$913$ stocks) straddle two or more Exclusive Economic Zones
(Palacios-Abrantes et al. 2020). When competing national fleets harvest
a shared stock non-cooperatively, the classic dynamic *Great Fish War*
drives Markov-Perfect Nash equilibrium biomass far below the cooperative
sole-owner optimum (Levhari and Mirman 1980; Munro 1979). Even where
regional fisheries management organisations negotiate cooperative
quotas, illegal, unreported, and unregulated (IUU) fishing leaks an
estimated $8\text{--}14\,\mathrm{million\,t\,yr^{-1}}$ globally (Sumaila
et al. 2020), causing realised fishing mortality to overshoot
precautionary harvest control rules (Punt et al. 2016).

In this vignette we run the seven-package Case Study 03 benchmark in
`EcologicalCaseStudies.jl` — coupling `EcosystemEnergetics.jl`,
`CommunityMatrices.jl`, `BiodiversityMetrics.jl`,
`DynamicalResilience.jl`, `SocioEcologicalGames.jl`,
`AdaptiveManagement.jl`, and `DecisionAnalysis.jl` — to evaluate
ecosystem-based harvest control rules, cooperative coalition stability,
and the value of resolving tipping-point, IUU-leakage, and
predator-response uncertainties.

## Evidence Base and Parameter Provenance

All 12 parameters in `transboundary_fisheries_spec()` are audited with
explicit evidence grades spanning empirical Southern Benguela Ecopath
rates (Shannon et al. 2003), global marine meta-analyses (Christensen
and Walters 2004; Ulanowicz 1986, 2004; Ulanowicz et al. 2009; Cury et
al. 2011; Free et al. 2019; Palacios-Abrantes et al. 2020; Worm et al.
2009), bioeconomic discount-factor priors (Munro 1979; Levhari and
Mirman 1980), and three explicit `:knowledge_gap` parameters.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = transboundary_fisheries_spec()
prov = verify_provenance(spec)
md_table(["Provenance metric", "Value"],
         [["Case study identifier", spec.id],
          ["Registered parameters", prov.n_parameters],
          ["Empirical parameters", prov.grade_counts[:empirical]],
          ["Meta-analysis parameters", prov.grade_counts[:meta_analysis]],
          ["Expert-elicitation parameters", prov.grade_counts[:expert_elicitation]],
          ["Explicit knowledge-gap parameters", prov.grade_counts[:knowledge_gap]],
          ["Documented knowledge gaps (incl. structural)", prov.n_gaps]];
         digits=0)
```

| Provenance metric                            |                     Value |
|:---------------------------------------------|--------------------------:|
| Case study identifier                        | `transboundary_fisheries` |
| Registered parameters                        |                        12 |
| Empirical parameters                         |                         2 |
| Meta-analysis parameters                     |                         6 |
| Expert-elicitation parameters                |                         1 |
| Explicit knowledge-gap parameters            |                         3 |
| Documented knowledge gaps (incl. structural) |                         4 |

``` julia
println(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Small pelagic forage-fish production-to-biomass ratio (P/B)** (`forage_pb_ratio`) | 1.28 \[1.16, 1.9\] | yr^-1 | `:empirical` | Southern Benguela upwelling anchovy (Engraulis) and sardine (Sardinops) — Shannon et al. (2003) parameterised southern Benguela small pelagic P/B at 1.16-1.40 yr^-1 for adult pools and up to ~1.9 yr^-1 in multi-stanza configurations; baseline 1.28 is the adult midpoint. | (Shannon et al. 2003; Cury et al. 2000) |
| **Small pelagic forage-fish consumption-to-biomass ratio (Q/B)** (`forage_qb_ratio`) | 13.3 \[12.0, 14.4\] | yr^-1 | `:empirical` | Southern Benguela upwelling anchovy and sardine — Shannon et al. (2003) parameterised southern Benguela small pelagic Q/B in 12.0-14.4 yr^-1 across 1980s and 1990s mass-balanced Ecopath models. | (Shannon et al. 2003) |
| **Ecosim foraging-arena prey vulnerability multiplier (v)** (`ecosim_vulnerability`) | 2.0 \[1.2, 10.0\] | dimensionless | `:meta_analysis` | Ecopath with Ecosim marine food webs — Christensen & Walters (2004) default v = 2.0 (mixed control); values near 1.2 represent strong bottom-up donor control, whereas v \>= 10 represents strong top-down predator control. | (Christensen and Walters 2004) |
| **Critical forage-fish biomass fraction preserving seabird breeding success (B / B_max)** (`forage_seabird_threshold`) | 0.346 \[0.3, 0.4\] | B / B_max | `:meta_analysis` | Global synthesis of 14 seabird species across 7 marine ecosystems — Cury et al. (2011) identified a consistent global inflection at 34.6% (one-third) of maximum observed prey biomass, below which seabird breeding success declines sharply and becomes volatile. | (Cury et al. 2011) |
| **Ecosystem network relative ascendency (A / C) centre of the Window of Vitality** (`ena_relative_ascendency_target`) | 0.4 \[0.36, 0.44\] | dimensionless | `:meta_analysis` | Empirical ecological flow networks (meta-synthesis) — Ulanowicz et al. (2009) showed sustainable trophic networks cluster within a Window of Vitality centred near A/C = 0.40 (associated with 1/e = 0.368, optimal band 0.36-0.44), balancing efficiency against overhead. | (Ulanowicz 1986, 2004; Ulanowicz et al. 2009) |
| **Climate-warming fractional reduction in stock Maximum Sustainable Yield** (`warming_msy_decline_fraction`) | 0.041 \[0.01, 0.15\] | fraction | `:meta_analysis` | Global temperature-dependent assessment of 235 marine fish stocks — Free et al. (2019) estimated a 4.1% global average MSY decline from historical ocean warming (1930-2010), with regional losses exceeding 15% in strongly warming shelf ecosystems. | (Free et al. 2019) |
| **Share of commercially exploited marine species straddling multiple EEZs** (`transboundary_stock_share`) | 0.67 \[0.5, 0.85\] | fraction | `:meta_analysis` | Global EEZ overlap of 913 exploited marine species (n = 633 transboundary) — Palacios-Abrantes et al. (2020) found 67% of global exploited marine species (633 stocks) are transboundary across two or more Exclusive Economic Zones, motivating strategic multi-nation harvesting models (Munro 1979; Levhari & Mirman 1980). | (Palacios-Abrantes et al. 2020; Munro 1979) |
| **Fraction of assessed marine fish stocks below B_MSY requiring rebuilding** (`global_rebuilding_stock_fraction`) | 0.63 \[0.45, 0.75\] | fraction | `:meta_analysis` | Global stock assessments and large marine ecosystems — Worm et al. (2009) found 63% of assessed stocks worldwide sat below B_MSY and required lower exploitation rates to rebuild biomass and ecosystem services (Worm et al. 2006). | (Worm et al. 2009, 2006) |
| **Annual economic discount factor of competing national fleets (delta)** (`fleet_discount_factor`) | 0.95 \[0.85, 0.99\] | yr^-1 | `:expert_elicitation` | Transboundary fisheries bioeconomic management models — Standard annual discount-factor range (r = 1%-17.6% yr^-1) controlling the divergence between cooperative sole-owner yield (Munro 1979) and non-cooperative Cournot-Nash depletion (Levhari & Mirman 1980 Great Fish War). | (Munro 1979; Levhari and Mirman 1980; Punt et al. 2016) |
| **Critical forage-biomass threshold (B / K) for irreversible regime shift under compound warming and fishing** (`compound_warming_regime_threshold`) | 0.25 \[0.15, 0.45\] | B / K | `:knowledge_gap` | Upwelling wasp-waist ecosystems under future warming (unmeasured) — Genuine empirical gap: historical upwelling flips (e.g., anchovy-sardine alternations, Cury et al. 2000) occurred under lower mean temperatures; the fold-bifurcation threshold under compound warming and multi-fleet fishing is unknown. Scoping interval. | (Scheffer et al. 2001; Dakos et al. 2012; Cury et al. 2000; Free et al. 2019) |
| **Fraction of agreed Total Allowable Catch leaked via IUU fishing or quota non-compliance** (`transboundary_iuu_leakage_fraction`) | 0.15 \[0.05, 0.35\] | fraction of TAC | `:knowledge_gap` | Transboundary pelagic RFMO fleets (unmeasured) — Genuine governance gap: Sumaila et al. (2020) estimated 8-14 million t/yr (USD 26-50 billion/yr) in global illicit marine trade, but fleet-specific IUU leakage response when cooperative quotas tighten in a shared stock is unmeasured. Scoping interval. | (Sumaila et al. 2020; Levhari and Mirman 1980) |
| **Nonlinear functional-response shape exponent of upper-trophic predators at low forage biomass** (`predator_low_forage_saturation_exponent`) | 1.5 \[1.0, 3.0\] | dimensionless | `:knowledge_gap` | Piscivorous fish and seabirds below 0.34 B_max (unmeasured) — Genuine mechanistic gap: whether predator mortality and recruitment respond linearly (1.0), as Type-II hyperbolae, or via steep sigmoidal prey-switching/Allee collapse (3.0) below the Cury et al. (2011) threshold is poorly constrained in Ecosim. Scoping interval. | (Cury et al. 2011; Christensen and Walters 2004) |

Four modelling caveats apply. First, Ecopath assumes mass balance over a
reference period, whereas Ecosim foraging-arena dynamics depend
sensitively on the prey vulnerability multiplier $v$, which is rarely
directly measurable and is therefore contrasted across mixed ($v = 2.0$)
and top-down ($v = 10.0$) control (Christensen and Walters 2004).
Second, translating the empirical $0.346\,B_{\max}$ threshold of Cury et
al. (2011) into a fraction of carrying capacity $K$ requires accounting
for historical depletion. Third, relative ascendency $A/C$ (Ulanowicz et
al. 2009) is sensitive to food-web aggregation, so compartment structure
is held fixed across scenarios. Fourth, the analytical Levhari and
Mirman (1980) Great Fish War provides an exact isoelastic benchmark,
whereas real transboundary fleets also face heterogeneous gear costs and
shifting distributions (Palacios-Abrantes et al. 2020).

## Multi-Package Mechanistic Analysis

We execute the deterministic seeded benchmark
`run_transboundary_fisheries(seed=2026)` across all seven analytical
stages.

``` julia
res = run_transboundary_fisheries(seed=2026)
m = res.metrics
st = res.stages
println("Recommended strategy (MEU): ", res.recommended_action)
```

    Recommended strategy (MEU): cooperative_adaptive_enforcement

### Ecopath/Ecosim Wasp-Waist Food Web, Stability, and Fold Bifurcation

Balancing the six-compartment Southern Benguela shelf model
(phytoplankton, zooplankton, forage fish, predatory fish, seabirds,
detritus) confirms the wasp-waist bottleneck: forage fish sit at trophic
level $2.85$, seabirds at $3.93$, and Mixed Trophic Impact (MTI)
identifies forage fish as the strongest positive driver of seabirds
($+0.751$). Ecological Network Analysis (Ulanowicz 1986, 2004; Ulanowicz
et al. 2009) yields a relative ascendency of $A/C = 0.556$ ($+0.156$
above the $0.40$ centre of the empirical Window of Vitality band
$[0.36, 0.44]$) and a low Finn cycling index ($0.0605$), characteristic
of a streamlined upwelling pathway with limited trophic redundancy.

Under 35-year Ecosim forcing combining $10\%$ warming-driven
primary-production decline (`primary_forcing = 0.90`; Free et al.
(2019)) with a $2.5\times$ non-cooperative Fish War effort surge,
forage-fish biomass falls to $80.3\%$ of baseline while seabirds
collapse to $45.1\%$ (cumulative yield $327.0\,\mathrm{t\,km^{-2}}$).
Adopting a precautionary Cury et al. (2011) effort reduction
($0.55\times$) under the same warming forcing preserves $89.9\%$ of
forage-fish biomass and $86.4\%$ of seabird biomass (cumulative yield
$87.3\,\mathrm{t\,km^{-2}}$), sustaining higher functional-group Hill
diversity ($q = 1$: $3.45$ vs $3.24$; Pielou evenness $0.770$ vs
$0.730$).

Linearising the five living compartments around equilibrium via
`CommunityMatrices.jl` and `ResilienceCore.jl` confirms that the
baseline mixed-control web ($v = 2.0$) is locally stable
(`isstable = true`, asymptotic resilience $0.1305\,\mathrm{yr}^{-1}$,
Genz structural feasibility volume $\Omega = 0.279$) yet highly
**reactive** ($+9.92\,\mathrm{yr}^{-1}$), meaning short-term
perturbations amplify dramatically before decaying. Shifting to strong
top-down prey vulnerability ($v = 10.0$) erodes asymptotic resilience by
$84.9\%$ down to $0.0198\,\mathrm{yr}^{-1}$.

In the coupled 1D depensatory forage-fish fold-bifurcation model
(`DynamicalResilience.jl`), precautionary harvesting ($F = 0.04$)
maintains a positive effective potential barrier of $0.00181$ separating
the high-biomass well from the predator-pit attractor, corresponding to
a mean Kramers escape time of $207.3\,\mathrm{yr}$. Under heavier
harvest and stronger warming ($F = 0.09$), the barrier vanishes
completely ($0.0$), confirming that the fold tipping point has been
crossed.

``` julia
md_table(["Food-web / resilience metric", "Cooperative / precautionary", "Fish War / heavy stress"],
         [["Ecosim terminal forage biomass (rel. to B0)", m[:ecosim_forage_rel_cury],
           m[:ecosim_forage_rel_fishwar]],
          ["Ecosim terminal seabird biomass (rel. to B0)", m[:ecosim_seabird_rel_cury],
           m[:ecosim_seabird_rel_fishwar]],
          ["Functional-group Hill diversity (q = 1)", m[:hill_q1_cooperative], m[:hill_q1_fishwar]],
          ["Pielou functional-group evenness", m[:pielou_evenness_cooperative],
           m[:pielou_evenness_fishwar]],
          ["Jacobian resilience (v = 2.0 vs v = 10.0, yr^-1)", m[:jacobian_resilience_base],
           m[:jacobian_resilience_topdown]],
          ["1D fold potential barrier (F = 0.04 vs 0.09)", m[:potential_barrier_precautionary],
           m[:potential_barrier_heavy]]];
         digits=4)
```

| Food-web / resilience metric | Cooperative / precautionary | Fish War / heavy stress |
|:---|---:|---:|
| Ecosim terminal forage biomass (rel. to B0) | 0.8986 | 0.8033 |
| Ecosim terminal seabird biomass (rel. to B0) | 0.8643 | 0.4513 |
| Functional-group Hill diversity (q = 1) | 3.4533 | 3.2362 |
| Pielou functional-group evenness | 0.77 | 0.7297 |
| Jacobian resilience (v = 2.0 vs v = 10.0, yr^-1) | 0.1305 | 0.0198 |
| 1D fold potential barrier (F = 0.04 vs 0.09) | 0.0018 | 0.0 |

``` julia
fw = st.foodweb
sim_c = fw.sim_cury_warm
sim_w = fw.sim_fishwar_warm

p1a = plot(sim_c.times, sim_c.biomass[:, 3] ./ sim_c.initial_biomass[3];
           label="Forage fish (Cury 0.55x)", color=:steelblue, linewidth=2.3,
           xlabel="Simulation year", ylabel="Relative biomass (B / B0)",
           title="35-year Ecosim trajectories under warming", ylims=(0.18, 1.12),
           legend=:bottomleft)
plot!(p1a, sim_c.times, sim_c.biomass[:, 5] ./ sim_c.initial_biomass[5];
      label="Seabirds (Cury 0.55x)", color=:forestgreen, linewidth=2.3)
plot!(p1a, sim_w.times, sim_w.biomass[:, 3] ./ sim_w.initial_biomass[3];
      label="Forage fish (Fish War 2.5x)", color=:darkorange, linestyle=:dash, linewidth=2.2)
plot!(p1a, sim_w.times, sim_w.biomass[:, 5] ./ sim_w.initial_biomass[5];
      label="Seabirds (Fish War 2.5x)", color=:crimson, linestyle=:dash, linewidth=2.4)

pot_p = st.resilience.pot_prec
pot_h = st.resilience.pot_heavy
# Shift each potential relative to x = 0.60 so the double-well barrier is directly visible
idx_ref = argmin(abs.(pot_p.x .- 0.60))
u_p = 1e3 .* (pot_p.U .- pot_p.U[idx_ref])
u_h = 1e3 .* (pot_h.U .- pot_h.U[idx_ref])

p1b = plot(pot_p.x, u_p; color=:steelblue, linewidth=2.4,
           label="Precautionary F = 0.04 (barrier = 1.81e-3)",
           xlabel="Normalised forage biomass (B / K)",
           ylabel="Shifted potential 1000 * [U(x) - U(0.60)]",
           title="Fold-bifurcation potential landscape", xlims=(0.05, 0.95),
           ylims=(-6.0, 12.0), legend=:topright)
plot!(p1b, pot_h.x, u_h; color=:crimson, linestyle=:dash, linewidth=2.4,
      label="Heavy F = 0.09 + warming (no barrier)")
vline!(p1b, [0.346]; color=:forestgreen, linestyle=:dot, linewidth=1.8,
       label="Cury (2011) floor (0.346)")
if !isempty(pot_p.attractors)
    scatter!(p1b, [a.x for a in pot_p.attractors],
             [1e3 * (a.U - pot_p.U[idx_ref]) for a in pot_p.attractors];
             color=:navy, markershape=:circle, markersize=6, label="Stable attractors")
end
if !isempty(pot_p.saddles)
    scatter!(p1b, [s.x for s in pot_p.saddles],
             [1e3 * (s.U - pot_p.U[idx_ref]) for s in pot_p.saddles];
             color=:darkorange, markershape=:xcross, markersize=7, markerstrokewidth=2,
             label="Unstable tipping saddle")
end

fig1 = plot(p1a, p1b; layout=(1, 2), size=(890, 390), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=7)
png_figure(fig1)
```

![](03_transboundary_fisheries_files/figure-commonmark/cell-6-output-1.png)

### Transboundary Great Fish War, Cooperative Core Sharing, and Closed-Loop MSE

In the exact three-nation dynamic `GreatFishWarModel` (`nation_north`,
`nation_south`, `distant_water`; annual discount factor $\delta = 0.95$;
Levhari and Mirman (1980)), strategic competition drives the
Markov-Perfect Nash steady-state stock down to $0.107$, just $28.4\%$ of
the cooperative sole-owner equilibrium ($0.377$), dissipating $63.7\%$
of cooperative fishery welfare. Forming the three-nation grand coalition
creates superadditive rebuilding rents whose Shapley allocation
($[6.46, 6.02, 4.77]$; normalised Banzhaf power indices
$[0.372, 0.348, 0.281]$) lies strictly inside the cooperative **core**
(`in_core = true`), guaranteeing coalition stability against unilateral
or bilateral defection. In an asymmetric two-bloc Munro (1979) Nash
bargaining formulation with side payments, the Coastal Bloc secures
$10.25$ (gain $+6.41$ above its Fish War threat point) while the
Distant-Water Fleet receives $7.00$ (gain $+4.64$).

Testing four Harvest Control Rules (HCRs) inside a 25-year closed-loop
Management Strategy Evaluation (`80` replicates across a four-member
warming operating-model ensemble, survey observation
$\mathrm{CV} = 0.22$, and baseline $15\%$ IUU catch-leakage
implementation bias; Punt et al. (2016)) reveals dramatic operational
divergence:

- **Fish War constant rate (`F = 0.44`)**: $100.0\%$ stock collapse
  probability, spending $95.8\%$ of years below the Cury et al. (2011)
  limit ($B_{\mathrm{lim}} = 0.346\,K$) and yielding only $1.39$ units
  per year.
- **Conventional fixed $F_{\mathrm{MSY}}$ (`F = 0.28`)**: $86.3\%$
  collapse probability — demonstrating why static MSY rates fail
  catastrophically once warming, depensation, and IUU leakage interact.
- **Cury hockey-stick HCR**: cuts collapse probability to $8.75\%$
  ($23.3\%$ of years below $B_{\mathrm{lim}}$) while achieving the
  **highest sustainable yield** of $3.61$ units per year ($2.60\times$
  the Fish War catch).
- **Constant escapement (`0.42 K`)**: achieves $13.8\%$ collapse
  probability with slightly higher inter-annual catch variability.

``` julia
gm = st.games
ms = st.mse
md_table(["Harvest Control Rule (25-yr closed-loop MSE)", "Mean annual yield", "Collapse prob. (%)", "Years below B_lim (%)"],
         [["Fish War constant rate (F = 0.44)", ms.mse_war.mean_yield,
           100.0 * ms.mse_war.collapse_probability, 100.0 * ms.mse_war.p_below_blim],
          ["Conventional fixed F_MSY (F = 0.28)", ms.mse_fmsy.mean_yield,
           100.0 * ms.mse_fmsy.collapse_probability, 100.0 * ms.mse_fmsy.p_below_blim],
          ["Cury (2011) hockey-stick HCR", ms.mse_cury.mean_yield,
           100.0 * ms.mse_cury.collapse_probability, 100.0 * ms.mse_cury.p_below_blim],
          ["Constant escapement (0.42 K)", ms.mse_esc.mean_yield,
           100.0 * ms.mse_esc.collapse_probability, 100.0 * ms.mse_esc.p_below_blim]];
         digits=2)
```

| Harvest Control Rule (25-yr closed-loop MSE) | Mean annual yield | Collapse prob. (%) | Years below B_lim (%) |
|:---|---:|---:|---:|
| Fish War constant rate (F = 0.44) | 1.39 | 100 | 95.75 |
| Conventional fixed F_MSY (F = 0.28) | 2.62 | 86.25 | 74.05 |
| Cury (2011) hockey-stick HCR | 3.61 | 8.75 | 23.3 |
| Constant escapement (0.42 K) | 3.54 | 13.75 | 25.05 |

``` julia
p2a = plot(gm.gfw_sim_coop.times, gm.gfw_sim_coop.biomass;
           color=:forestgreen, linewidth=2.5, label="Cooperative sole owner (eq. = 0.377)",
           xlabel="Year", ylabel="Normalised stock biomass",
           title="3-nation Great Fish War (Levhari-Mirman 1980)", ylims=(0.0, 0.56),
           legend=:topright)
plot!(p2a, gm.gfw_sim_nash.times, gm.gfw_sim_nash.biomass;
      color=:crimson, linestyle=:dash, linewidth=2.5,
      label="Markov-Perfect Nash (eq. = 0.107)")
hline!(p2a, [m[:fishwar_coop_biomass]]; color=:forestgreen, linestyle=:dot, alpha=0.6, label="")
hline!(p2a, [m[:fishwar_nash_biomass]]; color=:crimson, linestyle=:dot, alpha=0.6, label="")

hcr_names = ["Fish War", "Fixed F_MSY", "Cury hockey-stick", "Const. escapement"]
hcr_coll = 100.0 .* [ms.mse_war.collapse_probability, ms.mse_fmsy.collapse_probability,
                     ms.mse_cury.collapse_probability, ms.mse_esc.collapse_probability]
hcr_yield = [ms.mse_war.mean_yield, ms.mse_fmsy.mean_yield,
             ms.mse_cury.mean_yield, ms.mse_esc.mean_yield]
hcr_cols = [:crimson, :darkorange, :forestgreen, :steelblue]

p2b = scatter(hcr_coll, hcr_yield; color=hcr_cols, markersize=9, legend=false,
              xlabel="25-year stock collapse probability (%)",
              ylabel="Mean annual yield (t km^-2 yr^-1)",
              title="Closed-loop MSE yield-risk frontier", xlims=(-5, 112),
              ylims=(0.8, 4.3))
offsets = [(-18, 0.25), (-14, 0.26), (14, 0.22), (18, -0.32)]
for i in 1:4
    annotate!(p2b, hcr_coll[i] + offsets[i][1], hcr_yield[i] + offsets[i][2],
              text(hcr_names[i], 8, :center))
end

fig2 = plot(p2a, p2b; layout=(1, 2), size=(890, 380), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=8)
png_figure(fig2)
```

![](03_transboundary_fisheries_files/figure-commonmark/cell-8-output-1.png)

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Three parametric uncertainties and one structural early-warning
diagnostic gap govern ecosystem-based management of warming wasp-waist
fisheries.

``` julia
println(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `gap_compound_regime_threshold` | `compound_warming_regime_threshold` | `high` | The critical forage-biomass threshold triggering an irreversible wasp-waist regime shift under simultaneous ocean warming and multi-nation harvesting is empirically unknown. | If the tipping threshold shifts upward from 0.15 to 0.45 B/K under warming, conventional B_MSY-targeted quotas cross the fold bifurcation before stock assessments detect recruitment failure. | Operating-model ensemble over \[0.15, 0.45\] B/K inside closed-loop MSE (AdaptiveManagement.jl + EcosystemEnergetics.jl), evaluating hockey-stick harvest control rules (Punt 2016) and EVPI. | Long-term coupled acoustic-trawl biomass surveys, larval survival telemetry, and multi-stanza climate-forced ecosystem hindcasts across contrasting upwelling El Nino and warming anomalies. |
| `gap_iuu_compliance_leakage` | `transboundary_iuu_leakage_fraction` | `high` | Fleet-level illegal, unreported, and unregulated (IUU) catch leakage and quota-cheating elasticity in response to stricter transboundary catch limits are unmeasured. | Unobserved IUU leakage causes actual fishing mortality to exceed target F, destabilising cooperative Nash bargaining (Munro 1979) into a Great Fish War depletion race (Levhari & Mirman 1980). | Implementation-error sweep over \[0.05, 0.35\] in AdaptiveManagement.jl MSE and coalition-stability analysis (SocioEcologicalGames.jl Great Fish War & cooperative Shapley/core sharing with enforcement penalties). | Mandatory AIS/VMS satellite vessel-tracking cross-validated against independent electronic observer cameras, port-state landing audits, and catch-documentation forensics. |
| `gap_predator_functional_response` | `predator_low_forage_saturation_exponent` | `high` | Functional-response curvature and prey-switching breakdown of predatory fish and seabirds when forage biomass falls below 0.34 B_max are poorly resolved. | Steep nonlinear saturation (exponent \> 2) produces abrupt trophic cascades and predator collapse with severe hysteresis even if forage fisheries are temporarily closed. | Parametric sweep of predator vulnerability and nonlinear mortality across \[1.0, 3.0\] in EcosystemEnergetics.jl Ecosim simulations coupled to DynamicalResilience.jl bifurcation diagnostics. | Multi-year predator diet-composition metabarcoding, biologging foraging-effort energetics, and fledging-success time series across experimentally or naturally low forage-fish years. |
| `gap_ews_false_alarm_structure` | `structural` | `medium` | Statistical early-warning signals (lag-1 autocorrelation, rising variance; Dakos et al. 2012) suffer unknown false-positive and false-negative rates under stochastic pelagic recruitment, survey observation error, and non-stationary warming. | Relying on noisy EWS triggers to enact emergency fishery closures risks either costly false-alarm moratoria or delayed intervention past a critical transition. | Structural comparison in DynamicalResilience.jl + AdaptiveManagement.jl MSE pitting EWS-triggered precautionary closures against biomass-escapement harvest control rules (Cury 2011 one-third floor) under observation noise. | Retrospective receiver-operating-characteristic (ROC) benchmarking of EWS indicators across historical collapsed and non-collapsed RAM Legacy and upwelling pelagic time series. |

In our stochastic warming-and-harvest ramp approaching the fold
bifurcation (`DynamicalResilience.jl`), Gaussian-detrended early-warning
indicators (Dakos et al. 2012) exhibit a clear signature of critical
slowing down: Kendall rank correlations reach
$\tau_{\mathrm{AC1}} = +0.442$ for rolling lag-1 autocorrelation and
$\tau_{\mathrm{Var}} = +0.442$ for rolling variance. However, as
recorded in `:gap_ews_false_alarm_structure`, single-realisation EWS
trends remain vulnerable to observation noise and recruitment
autocorrelation, reinforcing the value of precautionary
biomass-escapement rules over reactive EWS-only closures.

Across the $2 \times 2 \times 2 = 8$-state decision grid crossing
compound warming regime-shift threshold ($0.16$ vs $0.42\,B/K$),
transboundary IUU leakage ($5\%$ vs $35\%$), and predator
functional-response saturation exponent ($1.0$ vs $2.8$),
`DecisionAnalysis.jl` evaluates four strategies via genuine closed-loop
MSE payoffs across a three-prior credal set (baseline, precautionary,
optimistic).

``` julia
dec = st.decision
act_labels = ["No intervention (Fish War)", "Unilateral fixed F_MSY",
              "Cooperative Cury floor HCR", "Cooperative adaptive + VMS enforcement"]
md_table(["Strategy", "MEU (baseline prior)", "Gamma-maximin (worst prior)", "Minimax regret"],
         [[act_labels[i], dec.meu_res.scores[i], dec.gamma_res.scores[i], dec.regret_res.scores[i]]
          for i in eachindex(act_labels)];
         digits=2)
```

| Strategy | MEU (baseline prior) | Gamma-maximin (worst prior) | Minimax regret |
|:---|---:|---:|---:|
| No intervention (Fish War) | -76.71 | -78.37 | 151.36 |
| Unilateral fixed F_MSY | -38.27 | -51.45 | 127.01 |
| Cooperative Cury floor HCR | 36.42 | 22.7 | 24.55 |
| Cooperative adaptive + VMS enforcement | 44.82 | 36.04 | 7.85 |

The decision and VOI diagnostics reveal a notably crisp robustness
pattern:

1.  **Unanimous cross-rule optimality of cooperative enforcement.**
    `:cooperative_adaptive_enforcement` wins decisively under
    `MaxExpectedUtility` ($E[U] = 44.82$, gaining $+121.52$ over the
    Fish War baseline), `GammaMaximin` ($36.04$ vs $22.70$ for
    unenforced Cury floor), and `MinimaxRegret` ($7.85$ vs $24.55$).
    Unilateral $F_{\mathrm{MSY}}$ yields negative expected utility
    ($-38.27$) because unmitigated IUU and warming still drive
    collapses.
2.  **Low total EVPI dominated by a single ecological threshold.**
    Across the eight states, `:cooperative_adaptive_enforcement` wins in
    $6$ of $8$ states; only when *both* the warming tipping threshold is
    low ($0.16\,B/K$) *and* IUU leakage is benign ($5\%$) does the
    cheaper `:cooperative_cury_floor_hcr` outperform it
    ($75.79\text{--}78.30$). Total $\mathrm{EVPI} = 1.894$ utility units
    (credal Gamma-maximin robust EVPI $= 0.968$, credal interval
    $[0.968, 2.866]$).
    - **Compound warming regime threshold
      (`:gap_compound_regime_threshold`)**: $\mathrm{EVPPI} = 1.421$
      ($75.1\%$ of total EVPI) — the sole parameter whose standalone
      resolution can alter whether strict enforcement overhead is
      justified.
    - **IUU compliance leakage (`:gap_iuu_compliance_leakage`)** and
      **predator functional-response curvature
      (`:gap_predator_functional_response`)**: both yield
      $\mathrm{EVPPI} = 0.000$ in isolation! Even if IUU leakage is
      confirmed low ($5\%$), the unresolved $50\%$ chance of a high
      warming tipping threshold ($0.42\,B/K$) still favours strict
      adaptive enforcement; likewise, predator saturation curvature
      changes welfare magnitudes without reversing action order.
      Nevertheless, resolving tipping threshold and IUU leakage
      *jointly* unlocks the remaining $0.472$ units between
      $\mathrm{EVPPI}_{\mathrm{threshold}}$ and full $\mathrm{EVPI}$.
3.  **Positive net value of joint monitoring.** A coupled acoustic-trawl
    survey and AIS/VMS satellite compliance audit ($4$ signals, $79\%$
    accuracy, study cost $0.45$) delivers $\mathrm{EVSI} = 0.775$ and a
    positive $\mathrm{ENBS} = 0.325$.

``` julia
voi = res.voi_summary
md_table(["Value-of-information metric", "Utility units", "Share of EVPI (%)"],
         [["EVPI (all 3 parametric gaps)", voi[:evpi], 100.0],
          ["EVPPI: Compound warming regime threshold", voi[:evppi_warming_regime_threshold],
           100.0 * voi[:evppi_warming_regime_threshold] / voi[:evpi]],
          ["EVPPI: IUU compliance leakage (alone)", max(0.0, voi[:evppi_iuu_compliance_leakage]),
           100.0 * max(0.0, voi[:evppi_iuu_compliance_leakage]) / voi[:evpi]],
          ["EVPPI: Predator saturation exponent (alone)", max(0.0, voi[:evppi_predator_saturation_exponent]),
           100.0 * max(0.0, voi[:evppi_predator_saturation_exponent]) / voi[:evpi]],
          ["EVSI: Acoustic-trawl + VMS/AIS audit", voi[:evsi_acoustic_vms_audit],
           100.0 * voi[:evsi_acoustic_vms_audit] / voi[:evpi]],
          ["ENBS: Acoustic + VMS audit (cost = 0.45)", voi[:enbs_acoustic_vms_audit],
           100.0 * voi[:enbs_acoustic_vms_audit] / voi[:evpi]],
          ["Robust EVPI (Gamma-maximin; credal [0.97, 2.87])", voi[:robust_evpi_gamma_maximin],
           100.0 * voi[:robust_evpi_gamma_maximin] / voi[:evpi]]];
         digits=3)
```

| Value-of-information metric | Utility units | Share of EVPI (%) |
|:---|---:|---:|
| EVPI (all 3 parametric gaps) | 1.894 | 100.0 |
| EVPPI: Compound warming regime threshold | 1.421 | 75.064 |
| EVPPI: IUU compliance leakage (alone) | 0.0 | 0.0 |
| EVPPI: Predator saturation exponent (alone) | 0.0 | 0.0 |
| EVSI: Acoustic-trawl + VMS/AIS audit | 0.775 | 40.953 |
| ENBS: Acoustic + VMS audit (cost = 0.45) | 0.325 | 17.188 |
| Robust EVPI (Gamma-maximin; credal \[0.97, 2.87\]) | 0.968 | 51.108 |

``` julia
ews = st.resilience.ews_res
var_finite = filter(isfinite, ews.variance)
var_norm = ews.variance ./ max(maximum(var_finite), 1e-9)

p3a = plot(ews.t, ews.ac1; color=:steelblue, linewidth=2.2,
           label="Rolling AC(1) (tau = +$(round(m[:ews_tau_ac1]; digits=2)))",
           xlabel="Warming-ramp time (years)", ylabel="Indicator value / normalised variance",
           title="Critical slowing down approaching fold (Dakos 2012)",
           ylims=(0.0, 1.32), legend=:topright)
plot!(p3a, ews.t, var_norm; color=:crimson, linestyle=:dash, linewidth=2.2,
      label="Normalised variance (tau = +$(round(m[:ews_tau_variance]; digits=2)))")

voi_names = ["EVPI", "EVPPI:\nTipping", "EVPPI:\nIUU", "EVPPI:\nPredator", "EVSI:\nAudit", "ENBS:\nAudit"]
voi_vals = [voi[:evpi], voi[:evppi_warming_regime_threshold],
            max(0.0, voi[:evppi_iuu_compliance_leakage]),
            max(0.0, voi[:evppi_predator_saturation_exponent]),
            voi[:evsi_acoustic_vms_audit], voi[:enbs_acoustic_vms_audit]]
voi_cols = [:navy, :steelblue, :gray, :lightgray, :darkorange, :forestgreen]

p3b = bar(1:6, voi_vals; color=voi_cols, legend=false,
          xticks=(1:6, voi_names), ylabel="Value of information (utility units)",
          title="VOI across fisheries knowledge gaps", ylims=(0, 2.35))
for (i, v) in enumerate(voi_vals)
    annotate!(p3b, i, v + 0.09, text(string(round(v; digits=2)), 8, :center))
end

fig3 = plot(p3a, p3b; layout=(1, 2), size=(890, 390), margin=5Plots.mm,
            bottom_margin=7Plots.mm, titlefontsize=10, guidefontsize=9, tickfontsize=8,
            legendfontsize=8)
png_figure(fig3)
```

![](03_transboundary_fisheries_files/figure-commonmark/cell-12-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-ChristensenWalters2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Christensen, Villy, and Carl J. Walters. 2004. “Ecopath with Ecosim: Methods, Capabilities and Limitations.” *Ecological Modelling* 172 (2–4): 109–39. <https://doi.org/10.1016/j.ecolmodel.2003.09.003>.

```@raw html
</div>
```

```@raw html
<div id="ref-Cury2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cury, Philippe M., Ian L. Boyd, Sylvain Bonhommeau, et al. 2011. “Global Seabird Response to Forage Fish Depletion—One-Third for the Birds.” *Science* 334 (6063): 1703–6. <https://doi.org/10.1126/science.1212928>.

```@raw html
</div>
```

```@raw html
<div id="ref-Cury2000" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cury, Philippe, Andrew Bakun, Robert J. M. Crawford, et al. 2000. “Small Pelagics in Upwelling Systems: Patterns of Interaction and Structural Changes in ‘Wasp-Waist’ Ecosystems.” *ICES Journal of Marine Science* 57 (3): 603–18. <https://doi.org/10.1006/jmsc.2000.0712>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dakos2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dakos, Vasilis, Stephen R. Carpenter, William A. Brock, et al. 2012. “Methods for Detecting Early Warnings of Critical Transitions in Time Series Illustrated Using Simulated Ecological Data.” *PLOS ONE* 7 (7): e41010. <https://doi.org/10.1371/journal.pone.0041010>.

```@raw html
</div>
```

```@raw html
<div id="ref-Free2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Free, Christopher M., James T. Thorson, Malin L. Pinsky, Kiva L. Oken, John Wiedenmann, and Olaf P. Jensen. 2019. “Impacts of Historical Warming on Marine Fisheries Production.” *Science* 363 (6430): 979–83. <https://doi.org/10.1126/science.aau1758>.

```@raw html
</div>
```

```@raw html
<div id="ref-LevhariMirman1980" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Levhari, David, and Leonard J. Mirman. 1980. “The Great Fish War: An Example Using a Dynamic Cournot–Nash Solution.” *The Bell Journal of Economics* 11 (1): 322–34. <https://doi.org/10.2307/3003395>.

```@raw html
</div>
```

```@raw html
<div id="ref-Munro1979" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Munro, Gordon R. 1979. “The Optimal Management of Transboundary Renewable Resources.” *Canadian Journal of Economics* 12 (3): 355–76. <https://doi.org/10.2307/134727>.

```@raw html
</div>
```

```@raw html
<div id="ref-PalaciosAbrantes2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Palacios-Abrantes, Juliano, Gabriel Reygondeau, Colette C. C. Wabnitz, and William W. L. Cheung. 2020. “The Transboundary Nature of the World’s Exploited Marine Species.” *Scientific Reports* 10: 17668. <https://doi.org/10.1038/s41598-020-74644-2>.

```@raw html
</div>
```

```@raw html
<div id="ref-Punt2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Punt, André E., Doug S. Butterworth, Carryn L. de Moor, José A. A. De Oliveira, and Malcolm Haddon. 2016. “Management Strategy Evaluation: Best Practices.” *Fish and Fisheries* 17 (2): 303–34. <https://doi.org/10.1111/faf.12104>.

```@raw html
</div>
```

```@raw html
<div id="ref-Scheffer2001" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Scheffer, Marten, Steve Carpenter, Jonathan A. Foley, Carl Folke, and Brian Walker. 2001. “Catastrophic Shifts in Ecosystems.” *Nature* 413 (6856): 591–96. <https://doi.org/10.1038/35098000>.

```@raw html
</div>
```

```@raw html
<div id="ref-Shannon2003" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Shannon, Lynne J., Coleen L. Moloney, Astrid Jarre, and John G. Field. 2003. “Trophic Flows in the Southern Benguela During the 1980s and 1990s.” *Journal of Marine Systems* 39 (1–2): 83–116. <https://doi.org/10.1016/S0924-7963(02)00250-6>.

```@raw html
</div>
```

```@raw html
<div id="ref-Sumaila2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Sumaila, U. Rashid, Dirk Zeller, Lynette Hood, Maria Lourdes D. Palomares, Vicky Li, and Daniel Pauly. 2020. “Illicit Trade in Marine Fish Catch and Its Effects on Ecosystems and People Worldwide.” *Science Advances* 6 (9): eaaz3801. <https://doi.org/10.1126/sciadv.aaz3801>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ulanowicz1986" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ulanowicz, Robert E. 1986. *Growth and Development: Ecosystems Phenomenology*. Springer-Verlag. <https://doi.org/10.1007/978-1-4612-4916-0>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ulanowicz2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ulanowicz, Robert E. 2004. “Quantitative Methods for Ecological Network Analysis.” *Computational Biology and Chemistry* 28 (5–6): 321–39. <https://doi.org/10.1016/j.compbiolchem.2004.09.001>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ulanowicz2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ulanowicz, Robert E., Sally J. Goerner, Bernard Lietaer, and Rocio Gomez. 2009. “Quantifying Sustainability: Resilience, Efficiency and the Return of Information Theory.” *Ecological Complexity* 6 (1): 27–36. <https://doi.org/10.1016/j.ecocom.2008.10.005>.

```@raw html
</div>
```

```@raw html
<div id="ref-Worm2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Worm, Boris, Edward B. Barbier, Nicola Beaumont, et al. 2006. “Impacts of Biodiversity Loss on Ocean Ecosystem Services.” *Science* 314 (5800): 787–90. <https://doi.org/10.1126/science.1132294>.

```@raw html
</div>
```

```@raw html
<div id="ref-Worm2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Worm, Boris, Ray Hilborn, Julia K. Baum, et al. 2009. “Rebuilding Global Fisheries.” *Science* 325 (5940): 578–85. <https://doi.org/10.1126/science.1173146>.

```@raw html
</div>
```

```@raw html
</div>
```
