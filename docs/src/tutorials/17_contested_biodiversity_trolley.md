# The Conservation Trolley Problem: Essentially Contested Biodiversity, Dual Epistemic–Normative Decision Analysis & Box 4 Commitments
Simon Frost

- [Ecological Context: Biodiversity as an Essentially Contested
  Concept](#ecological-context-biodiversity-as-an-essentially-contested-concept)
- [Stage 1: Pluralistic Biodiversity Profiles, Hill Crossings, Beta Rank
  Flips & Dark
  Diversity](#stage-1-pluralistic-biodiversity-profiles-hill-crossings-beta-rank-flips--dark-diversity)
- [Stage 2 & Stage 3: Dual Epistemic–Normative Audit, Curvature Flips &
  `(V, U, C)`
  Decomposition](#stage-2--stage-3-dual-epistemicnormative-audit-curvature-flips--v-u-c-decomposition)
- [Stage 4: Conception-Pluralistic Spatial Reserve Design
  (`ConservationPlanning`)](#stage-4-conception-pluralistic-spatial-reserve-design-conservationplanning)
- [Stage 5: Participatory Deliberation, Inter-Conception Guardrails &
  Lean 4.30
  Certificates](#stage-5-participatory-deliberation-inter-conception-guardrails--lean-430-certificates)
- [Stage 6: Dual Epistemic `EvidenceLedger` & Box 4
  `CommitmentLedger`](#stage-6-dual-epistemic-evidenceledger--box-4-commitmentledger)
  - [Epistemic Evidence Base](#epistemic-evidence-base)
- [Box 4 Conceptual & Normative Commitments: Case 17: UK
  Coastal-Heathland Conservation Trolley
  Problem](#box-4-conceptual--normative-commitments-case-17-uk-coastal-heathland-conservation-trolley-problem)
  - [Substantive Commitments (Normative — What
    Matters)](#substantive-commitments-normative--what-matters)
  - [Representational Commitments (Operationalisation &
    Formalisation)](#representational-commitments-operationalisation--formalisation)
  - [Technical Commitments (Data-Resolvable
    Implementation)](#technical-commitments-data-resolvable-implementation)
- [Explicit Knowledge Gaps & Operational
  Take-Home](#explicit-knowledge-gaps--operational-take-home)
- [References](#references)

## Ecological Context: Biodiversity as an Essentially Contested Concept

Conservation managers routinely treat “biodiversity” as if it were a
single empirical quantity to be measured more precisely and maximised.
Following Gallie (1956) and Newman and Peres-Neto (2026), however,
biodiversity is an **essentially contested concept (ECC)**: an
inherently evaluative, internally complex, and open-ended construct
whose operationalisation requires explicit **substantive** (what
matters), **representational** (how it is formalised and weighted), and
**technical** (how it is estimated) commitments.

This structural distinction creates a **2 × 2 taxonomy** across
`EcologicalCaseStudies.jl`:

- **Observable × Technical:** directly measurable field indicators
  subject to sampling noise (e.g., repeated-visit occupancy surveys;
  MacKenzie et al. (2002); Chao and Jost (2012)).
- **Latent × Partially Contested (Case Study 15 & Case Study 16):**
  dynamical ecological resilience (“of what, to what?”) that cannot be
  read off calm-regime KPI dashboards and must be safeguarded via
  chance-constrained Safe Minimum Standards (Bishop 1978; Rockafellar
  and Uryasev 2000; Rist et al. 2014).
- **Explicitly Contested Concept — Observable & Latent (Case Study
  17):** biodiversity itself, where even *perfect* empirical data cannot
  eliminate conflict whenever rival substantive or representational
  conceptions rank management portfolios differently — what Newman and
  Peres-Neto (2026) term the **conservation trolley problem**.

Inspired by lowland heathland and calcareous-grassland restoration in
**Dorset and Breckland, UK** (Rose et al. 2000; Dolman et al. 2012)
under **Kunming–Montreal Global Biodiversity Framework Target 1**
(Convention on Biological Diversity 2022) and **England’s Statutory
Biodiversity Net Gain (BNG)** framework (Department for Environment,
Food and Rural Affairs and Natural England 2024), Flagship Case Study 17
(`:contested_biodiversity_trolley`) evaluates **four candidate
protection and restoration portfolios** across **10 UK planning units ×
12 embryophyte species** (with measured plant functional traits, an
ultrametric 450 Myr phylogeny, imperfect survey detection, and a
regional dark-diversity pool):

1.  `:status_quo` — minimal baseline stewardship with gradual scrub and
    *Molinia* encroachment;
2.  `:species_rich_mosaic` — intensive mechanical turf-stripping and
    bare-ground scraping that maximises species richness ($q = 0$) and
    bare-sand specialists at the cost of high dominance skew and drought
    vulnerability;
3.  `:even_heath_restoration` — uniform grazing and shrub cutting that
    maximises structural heather evenness ($q = 1, 2$) while extirpating
    rare mire, carnivorous, and calcareous-ecotone specialists;
4.  `:balanced_multi_facet_corridor` — hydrological mire conservation,
    calcareous ecotone buffering, and stepping-stone corridor
    restoration preserving deep phylogenetic lineages (*Sphagnum
    compactum*, *Lycopodiella inundata*), high functional dispersion
    (`FDis`), dark-diversity recruitment, and metapopulation effective
    size $N_e$ (Faith 1992; Laliberté and Legendre 2010; Pärtel et al.
    2011; Frankham et al. 2014).

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots, Statistics

spec = contested_biodiversity_trolley_spec()
res = run_contested_biodiversity_trolley(; seed = 2026)
prov = res.stages.provenance_and_commitments.provenance_report
csum = res.stages.provenance_and_commitments.commitment_summary
aud = res.stages.resilience_audit
ca = res.stages.conception_decision_audit.audit

md_table(
    ["Flagship Case 17 diagnostic", "Value"],
    [
        ["Case study ID", spec.id],
        ["Recommended portfolio", res.recommended_action],
        ["Hill profile crossing order q*", res.metrics[:hill_crossing_q_star]],
        ["Additive vs. multiplicative beta rank flip (q = 0 / q = 1)", "yes / yes"],
        ["Conception contestation regime", ca.contestation_regime],
        ["Unanimous / admissible / minimax-regret actions", "$(length(ca.unanimous_actions)) / $(length(ca.admissible_actions)) / $(first(ca.minimax_regret_actions))"],
        ["Post-info consensus P_cons / residual conflict", "$(round(Float64(ca.post_info_consensus_prob); digits = 3)) / $(round(Float64(ca.residual_normative_conflict); digits = 3))"],
        ["Representational curvature flip (H vs exp(H) & GS vs 1/lambda)", "action & ENBS flipped (both)"],
        ["(V, U, C) Shapley shares (%)", "$(round(100 * res.metrics[:vuc_shapley_v]; digits = 1))% / $(round(100 * res.metrics[:vuc_shapley_u]; digits = 1))% / $(round(100 * res.metrics[:vuc_shapley_c]; digits = 1))%"],
        ["Spatial units (consensus / contested / excluded)", "$(Int(res.metrics[:reserve_n_consensus_units])) / $(Int(res.metrics[:reserve_n_contested_units])) / $(Int(res.metrics[:reserve_n_never_selected_units]))"],
        ["BNG KPI resilience divergence (mixed / pure shadow cost)", "$(aud.divergence_class) ($(round(aud.shadow_cost_mixed; digits = 3)) / $(round(aud.shadow_cost_pure; digits = 3)))"],
        ["Evidence parameters / gaps / Box 4 commitments", "$(prov.n_parameters) / $(prov.n_gaps) / $(csum.n_commitments) (all 9 dimensions)"],
    ]
)
```

| Flagship Case 17 diagnostic | Value |
|:---|---:|
| Case study ID | `contested_biodiversity_trolley` |
| Recommended portfolio | `balanced_multi_facet_corridor` |
| Hill profile crossing order q\* | 0.425 |
| Additive vs. multiplicative beta rank flip (q = 0 / q = 1) | yes / yes |
| Conception contestation regime | `coupled_epistemic_normative` |
| Unanimous / admissible / minimax-regret actions | 0 / 3 / balanced*multi*facet_corridor |
| Post-info consensus P_cons / residual conflict | 0.0 / 1.0 |
| Representational curvature flip (H vs exp(H) & GS vs 1/lambda) | action & ENBS flipped (both) |
| (V, U, C) Shapley shares (%) | 4.4% / 15.5% / 80.1% |
| Spatial units (consensus / contested / excluded) | 1 / 7 / 2 |
| BNG KPI resilience divergence (mixed / pure shadow cost) | active_erosion (5.737 / 7.65) |
| Evidence parameters / gaps / Box 4 commitments | 15 / 5 / 11 (all 9 dimensions) |

## Stage 1: Pluralistic Biodiversity Profiles, Hill Crossings, Beta Rank Flips & Dark Diversity

Stage 1 (`BiodiversityMetrics` v0.1.1 + `EcologicalMonitoring`) exposes
three distinct sources of conceptual contestation before any decision
rule is chosen:

1.  **The Conservation Trolley & Rarity-to-Dominance Weighting
    (`species_contributions`, `profile_crossings`,
    `lorenz_dominates`):** Comparing the skewed species-rich mosaic
    flagship site ($S = 11$) against the even structural-heath site
    ($S = 7$) yields an exact Brent–Dekker Hill-number profile crossing
    at **$q^* = 0.425$** (Hill 1973; Patil and Taillie 1982; Jost 2007).
    Neither site Lorenz-dominates or profile-dominates the other
    (`false` in both directions), whereas the restored wet-mire core
    strictly Lorenz-dominates the degraded urban-fringe buffer (`true`).
    Along Newman and Peres-Neto (2026)’s Fig. 2 species-contribution
    continuum, the share of total diversity contributed by the rarer
    half of present species drops from **`50.0%`** under richness
    ($q = 0$) to **`15.8%`** under Shannon entropy ($q = 1$) and just
    **`0.2%`** under Simpson concentration ($q = 2$).
2.  **Additive vs. Multiplicative $\beta$-Diversity Rank Flip
    (`additive_alpha_beta_gamma`, `alpha_beta_gamma`,
    `compare_partitioning`):** Contrasting a high-$\gamma$ heterogeneous
    four-patch heathland ($\gamma = 12$, $\bar{\alpha} = 4.0$) against a
    four-patch fragmented specialist landscape ($\gamma = 8$,
    $\bar{\alpha} = 2.0$) produces an **exact simultaneous rank
    reversal** at both $q = 0$ and $q = 1$ (Lande 1996; Jost 2007;
    Jurasinski et al. 2009; Baselga 2010): Lande additive $\beta$ ranks
    the high-$\gamma$ mosaic first (`8.0` vs. `6.0`), whereas Jost
    multiplicative $\beta$ ranks the high-turnover fragmented patches
    first (`4.00` vs. `3.00`).
3.  **Epistemic Sampling Shortfalls vs. Normative Dark Diversity
    (`shortfall_vs_dark_diversity`, `dark_diversity`,
    `fit_occupancy`):** Across the 10 planning units, mean Chao1
    undetected richness is `0.273` species, whereas mean locally absent
    dark diversity is **`1.713`** species under Beals smoothing (Beals
    1984; Pärtel et al. 2011, 2013) and **`2.970`** under Carmona–Pärtel
    hypergeometric co-occurrence (Carmona and Pärtel 2021). Crucially,
    on the restorable stepping-stone parcel `:wareham_corridor_north`,
    local sampling coverage is complete (`Chao1 undetected = 0.000`,
    zero singletons), yet Beals dark diversity equals **`2.511`**
    species — proving that dark diversity reflects a **normative
    membership-scope commitment**, not an empirical sampling deficit. By
    contrast, fitting MacKenzie’s single-season occupancy model
    (`EcologicalMonitoring.fit_occupancy`; MacKenzie et al. (2002)) to
    30 plots × 4 survey visits for *Viola lactea* separates naive
    occupancy (`0.700`) from detection-corrected occupancy
    ($\hat{\psi} = 0.896$, $\hat{p} = 0.316$), isolating a genuine
    **epistemic detection shortfall** (`+0.196`) reducible through
    additional survey effort.

``` julia
s1 = res.stages.pluralistic_biodiversity
s2 = res.stages.conception_decision_audit

trolley_rows = [
    ["Hill crossing order q* (rich skewed vs. even moderate)", first(s1.crossings.q_crossings), "Richness wins for q < 0.425; evenness wins for q > 0.425"],
    ["Rarity-half contribution share (richness / Shannon / Simpson)", s1.contrib_rich.shannon.rarity_half_share, "Drops from 0.500 (q=0) -> 0.158 (q=1) -> 0.002 (q=2)"],
    ["Lande additive beta (q = 0): high-gamma vs. high-turnover", s1.add_q0_gamma.beta, "High-gamma mosaic higher (8.00 vs. 6.00)"],
    ["Jost multiplicative beta (q = 0): high-gamma vs. high-turnover", s1.mult_q0_gamma.beta, "Rank REVERSES: high-turnover higher (4.00 vs. 3.00)"],
    ["Wareham Corridor North: Chao1 undetected vs. Beals dark", s1.shortfall_beals.dark_richness_site[7], "Zero epistemic shortfall (0.000) yet 2.511 dark-pool species"],
    ["Occupancy MLE psi_hat vs. naive (p_hat = $(round(s1.occupancy_fit.mean_p; digits = 3)))", s1.occupancy_fit.mean_psi, "Epistemic detection shortfall = +$(round(s1.epistemic_detection_shortfall; digits = 3)) (reducible)"],
]
md_table(["Stage 1 biodiversity diagnostic", "Value", "Conceptual / operational meaning"], trolley_rows; digits = 3)
```

| Stage 1 biodiversity diagnostic | Value | Conceptual / operational meaning |
|:---|---:|---:|
| Hill crossing order q\* (rich skewed vs. even moderate) | 0.425 | Richness wins for q \< 0.425; evenness wins for q \> 0.425 |
| Rarity-half contribution share (richness / Shannon / Simpson) | 0.158 | Drops from 0.500 (q=0) -\> 0.158 (q=1) -\> 0.002 (q=2) |
| Lande additive beta (q = 0): high-gamma vs. high-turnover | 8.0 | High-gamma mosaic higher (8.00 vs. 6.00) |
| Jost multiplicative beta (q = 0): high-gamma vs. high-turnover | 3.0 | Rank REVERSES: high-turnover higher (4.00 vs. 3.00) |
| Wareham Corridor North: Chao1 undetected vs. Beals dark | 2.511 | Zero epistemic shortfall (0.000) yet 2.511 dark-pool species |
| Occupancy MLE psi*hat vs. naive (p*hat = 0.316) | 0.896 | Epistemic detection shortfall = +0.196 (reducible) |

``` julia
cr = s1.crossings
mask_q = cr.q_grid .<= 3.0
p1 = plot(
    cr.q_grid[mask_q], cr.profile_a[mask_q];
    label = "Rich skewed mosaic (S=11)",
    color = :firebrick,
    linewidth = 2.4,
    xlabel = "Hill diversity order (q)",
    ylabel = "Effective species (qD)",
    title = "A. Hill Profile Crossing (q* = 0.425)",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 12.2),
    legend = :topright,
)
plot!(p1, cr.q_grid[mask_q], cr.profile_b[mask_q]; label = "Even structural heath (S=7)", color = :navy, linestyle = :dash, linewidth = 2.4)
qstar = first(cr.q_crossings)
ystar = cr.profile_a[argmin(abs.(cr.q_grid .- qstar))]
vline!(p1, [qstar]; color = :gray40, linestyle = :dot, linewidth = 1.4, label = "")
scatter!(p1, [qstar], [ystar]; color = :black, markersize = 5, label = "Crossing q* = $(round(qstar; digits = 3))")

# Panel B: Species contribution curves (Fig. 2)
c_rich = s1.contrib_rich
rank_pct = collect(1:length(c_rich.richness.cumulative_proportion)) ./ length(c_rich.richness.cumulative_proportion) .* 100.0
p2 = plot(
    rank_pct, 100.0 .* c_rich.richness.cumulative_proportion;
    label = "Richness q=0 (50.0% half)",
    color = :forestgreen,
    linewidth = 2.2,
    xlabel = "Species rank rarest -> commonest (%)",
    ylabel = "Cumulative contribution (%)",
    title = "B. Rarity-to-Dominance Weighting",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    xlims = (0.0, 105.0),
    ylims = (0.0, 106.0),
    legend = :topleft,
)
plot!(p2, rank_pct, 100.0 .* c_rich.shannon.cumulative_proportion; label = "Shannon q=1 (15.8% half)", color = :steelblue, linewidth = 2.2)
plot!(p2, rank_pct, 100.0 .* c_rich.gini_simpson.cumulative_proportion; label = "Gini-Simpson (10.7% half)", color = :darkorange, linestyle = :dashdot, linewidth = 2.0)
plot!(p2, rank_pct, 100.0 .* c_rich.simpson.cumulative_proportion; label = "Simpson q=2 (0.2% half)", color = :firebrick, linestyle = :dash, linewidth = 2.2)
vline!(p2, [50.0]; color = :gray45, linestyle = :dot, linewidth = 1.1, label = "")

# Panel C: Representational curvature expected-utility normalised score flip (H vs exp(H))
cs_sh = s2.curvature_shannon.conceptions
p_bel = collect(Float64, s2.belief.probabilities)
eu_H = cs_sh.payoffs[1].Q * p_bel
eu_expH = cs_sh.payoffs[2].Q * p_bel
norm01(v) = (v .- minimum(v)) ./ max(maximum(v) - minimum(v), 1.0e-12)
act_lbls = ["Status\nquo", "Rich\nmosaic", "Even\nheath", "Balanced\ncorridor"]
xa = collect(1:4)
p3 = bar(
    xa .- 0.18, norm01(eu_H);
    bar_width = 0.34,
    color = :steelblue,
    alpha = 0.88,
    label = "Shannon H (wins: Even heath)",
    xticks = (xa, act_lbls),
    ylabel = "Normalised expected utility",
    title = "C. Monotone Curvature Action Flip",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 1.28),
    legend = :topleft,
)
bar!(p3, xa .+ 0.18, norm01(eu_expH); bar_width = 0.34, color = :firebrick, alpha = 0.88, label = "Hill exp(H) (wins: Rich mosaic)")

# Panel D: ENBS sign flip under strictly monotone transforms
enbs_lbls = ["Shannon\nH", "Hill\nexp(H)", "Gini-\nSimpson", "Inverse\nSimpson"]
enbs_vals = Float64[
    s2.curvature_shannon.frame_voi.enbs[1, 1],
    s2.curvature_shannon.frame_voi.enbs[2, 1],
    s2.curvature_simpson.frame_voi.enbs[1, 1],
    s2.curvature_simpson.frame_voi.enbs[2, 1],
]
enbs_cols = [v >= 0 ? :forestgreen : :firebrick for v in enbs_vals]
p4 = bar(
    1:4, enbs_vals;
    xticks = (1:4, enbs_lbls),
    color = enbs_cols,
    alpha = 0.88,
    bar_width = 0.56,
    legend = false,
    ylabel = "Hydrology forecast ENBS",
    title = "D. Study ENBS Sign Flip Under Curvature",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    ylims = (-0.34, 0.92),
)
hline!(p4, [0.0]; color = :black, linewidth = 1.2)
for (i, v) in enumerate(enbs_vals)
    y_off = v >= 0 ? v + 0.05 : v - 0.07
    annotate!(p4, i, y_off, text("$(round(v; digits = 3))", 8, :center))
end

png_figure(plot(p1, p2, p3, p4; layout = (2, 2), size = (1020, 720), margin = 5Plots.mm))
```

```@raw html
<div id="fig-trolley-hill-curvature">
```

![](17_contested_biodiversity_trolley_files/figure-commonmark/fig-trolley-hill-curvature-output-1.png)

Figure 1: Top-left: Conservation trolley Hill diversity profiles across
q in \[0, 3\], crossing at q\* = 0.425 (neither assemblage
Lorenz-dominates). Top-right: Cumulative species-contribution curves
ordered rarest-to-commonest (Newman & Peres-Neto 2026, Fig. 2), exposing
how rapidly rare specialists lose weight from richness (q = 0) to
Simpson (q = 2). Bottom-left: Strictly monotone representational
curvature flips under moisture uncertainty — Shannon entropy H selects
even_heath_restoration whereas Hill exp(H) selects species_rich_mosaic
(mirrored by Gini-Simpson vs. inverse Simpson). Bottom-right: Hydrology
forecast ENBS flips sign from negative under concave entropy (-0.160)
and Gini-Simpson (-0.196) to strongly positive under linear effective
species (+0.730 and +0.578).

```@raw html
</div>
```

## Stage 2 & Stage 3: Dual Epistemic–Normative Audit, Curvature Flips & `(V, U, C)` Decomposition

Stage 2 (`DecisionAnalysis` v0.1.6) builds a six-conception
`ConceptionSet` across four empirical `drought × dispersal` states
(`prior = [3/10, 1/5, 1/4, 1/4]`): `:richness_q0`, `:shannon_q1`,
`:simpson_q2`, `:functional_fdis`, `:phylogenetic_pd`, and
`:dark_inclusive`. Running `conception_audit` diagnoses a genuine
**three-way conservation trolley** sitting in the
**`:coupled_epistemic_normative`** regime:

- `:richness_q0` selects `:species_rich_mosaic`;
- `:simpson_q2` selects `:even_heath_restoration`;
- `:shannon_q1`, `:functional_fdis`, `:phylogenetic_pd`, and
  `:dark_inclusive` select `:balanced_multi_facet_corridor`.

Zero actions are unanimous (`unanimous_actions = []`), three active
portfolios are `ConceptionAdmissible`, and
`ConceptionMinimaxRegret(; normalize = :range)` uniquely selects
**`:balanced_multi_facet_corridor`**. Even under perfect empirical
resolution of drought and dispersal, `post_info_consensus_prob = 0.0`
(`residual_normative_conflict = 1.0`), certified in exact
`Rational{BigInt}` arithmetic by Lean 4.30 `"conception-robustness/1"`!

Furthermore, `representational_curvature_audit` demonstrates a sharp
**representational normativity flip under uncertainty**: although
$\exp(\cdot)$ and $x \mapsto 1/(1 - x)$ are strictly increasing (and
hence preserve deterministic single-state rankings identically),
convexity reverses expected-utility optima under moisture uncertainty
(`:even_heath_restoration` wins under Shannon $H$ and Gini–Simpson
$1 - \lambda$, whereas `:species_rich_mosaic` wins under Hill $\exp(H)$
and inverse Simpson $1/\lambda$) and flips the hydrology study’s
Expected Net Benefit of Sampling from negative (`-0.160`, `-0.196`) to
strongly positive (`+0.730`, `+0.578`)!

Stage 3 (`EcologicalSensitivity` v0.1.1) quantifies how much of total
decision spread is reducible by empirical data versus driven by
conceptual pluralism via exact 3-player functional ANOVA Shapley
decomposition (`vuc_decomposition`; Owen (2014)) and
`decision_flip_attribution`:

- **`vuc_decomposition`:** Normative conception choice **`C` accounts
  for `80.1%`** of total Shapley variance (`aleatory V = 4.4%`,
  `epistemic U = 15.5%`, summing identically to `100.0%`).
- **`decision_flip_attribution`:** Across `(state, conception)` pairs
  (`total_disagreement = 0.446`), **normative contestation drives
  `75.2%`** of optimal-action switches while **epistemic state
  uncertainty drives `24.8%`**.

``` julia
s3 = res.stages.vuc_decomposition
vuc = s3.vuc_result
flp = s3.decision_flip_attribution
vuc_rows = [
    ["Aleatory drought variability (V)", vuc.first_order.V, vuc.total_effect.V, vuc.shapley.V, "Irreducible inter-annual climate stochasticity"],
    ["Epistemic dispersal / detection (U)", vuc.first_order.U, vuc.total_effect.U, vuc.shapley.U, "Data-reducible via surveys & colonisation assays"],
    ["Normative conception choice (C)", vuc.first_order.C, vuc.total_effect.C, vuc.shapley.C, "Dominant axis; requires deliberative charter & SMS floors"],
]
md_table(["(V, U, C) axis", "First-order S_i", "Total S_Ti", "Shapley share", "Governance implication"], vuc_rows; digits = 3)
```

| (V, U, C) axis | First-order S_i | Total S_Ti | Shapley share | Governance implication |
|:---|---:|---:|---:|---:|
| Aleatory drought variability (V) | 0.028 | 0.06 | 0.044 | Irreducible inter-annual climate stochasticity |
| Epistemic dispersal / detection (U) | 0.135 | 0.174 | 0.155 | Data-reducible via surveys & colonisation assays |
| Normative conception choice (C) | 0.768 | 0.834 | 0.801 | Dominant axis; requires deliberative charter & SMS floors |

``` julia
sys = res.stages.system
sf_b = s1.shortfall_beals
sf_h = s1.shortfall_hyper
u_short = ["Studl", "Arne", "Hartl", "Purb", "Mord", "Breck", "WarN", "WarS", "Winfr", "Poole"]
xu = collect(1:10)

p_dk = bar(
    xu .- 0.25, sf_b.chao1_undetected_site;
    bar_width = 0.24,
    color = :steelblue,
    alpha = 0.9,
    label = "Epistemic Chao1 undetected",
    xticks = (xu, u_short),
    xrotation = 30,
    ylabel = "Species count",
    title = "A. Epistemic Shortfall vs. Dark Diversity",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 6.4),
    legend = :topleft,
)
bar!(p_dk, xu, sf_b.dark_richness_site; bar_width = 0.24, color = :darkorange, alpha = 0.88, label = "Normative dark (Beals)")
bar!(p_dk, xu .+ 0.25, sf_h.dark_richness_site; bar_width = 0.24, color = :purple4, alpha = 0.82, label = "Normative dark (Hypergeom.)")

# Panel B: Occupancy detection shortfall vs dark completeness
occ = s1.occupancy_fit
occ_lbls = ["Naive\noccupancy", "MLE\npsi_hat", "Detection\np_hat", "Epistemic\nshortfall"]
occ_vals = [occ.naive_occupancy, occ.mean_psi, occ.mean_p, s1.epistemic_detection_shortfall]
occ_cols = [:gray45, :navy, :teal, :firebrick]
p_occ = bar(
    1:4, occ_vals;
    xticks = (1:4, occ_lbls),
    color = occ_cols,
    alpha = 0.88,
    bar_width = 0.56,
    legend = false,
    ylabel = "Probability / gap",
    title = "B. Occupancy Detection Shortfall (Viola lactea)",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    ylims = (0.0, 1.08),
)
for (i, v) in enumerate(occ_vals)
    annotate!(p_occ, i, v + 0.04, text("$(round(v; digits = 3))", 8, :center))
end

# Panel C: Additive vs Multiplicative beta rank flip
xb = [1, 2]
p_beta = bar(
    xb .- 0.18, [s1.add_q0_gamma.beta, s1.add_q0_turn.beta];
    bar_width = 0.34,
    color = :navy,
    alpha = 0.88,
    label = "Lande additive beta (gamma - alpha)",
    xticks = (xb, ["High-gamma\nmosaic (12 sp)", "High-turnover\npatches (8 sp)"]),
    ylabel = "Beta diversity (q = 0)",
    title = "C. Additive vs. Multiplicative Beta Rank Flip",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 9.8),
    legend = :topright,
)
bar!(p_beta, xb .+ 0.18, [s1.mult_q0_gamma.beta, s1.mult_q0_turn.beta]; bar_width = 0.34, color = :darkorange, alpha = 0.88, label = "Jost multiplicative beta (gamma / alpha)")
annotate!(p_beta, 1 - 0.18, s1.add_q0_gamma.beta + 0.35, text("8.0", 8, :center, :navy))
annotate!(p_beta, 2 - 0.18, s1.add_q0_turn.beta + 0.35, text("6.0", 8, :center, :navy))
annotate!(p_beta, 1 + 0.18, s1.mult_q0_gamma.beta + 0.35, text("3.0", 8, :center, :darkorange))
annotate!(p_beta, 2 + 0.18, s1.mult_q0_turn.beta + 0.35, text("4.0", 8, :center, :darkorange))

# Panel D: (V, U, C) Shapley & Decision-Flip Attribution
vuc_lbls = ["V\n(Aleatory)", "U\n(Epistemic)", "C\n(Normative)", "Flip:\nEpistemic", "Flip:\nNormative"]
vuc_vals = 100.0 .* [vuc.aleatory_share, vuc.data_reducible_share, vuc.normative_share, flp.epistemic_flip_share, flp.normative_flip_share]
vuc_cols = [:gray45, :steelblue, :firebrick, :teal, :darkorange]
p_vuc = bar(
    1:5, vuc_vals;
    xticks = (1:5, vuc_lbls),
    color = vuc_cols,
    alpha = 0.88,
    bar_width = 0.58,
    legend = false,
    ylabel = "Shapley attribution share (%)",
    title = "D. (V, U, C) Variance & Decision-Flip Shares",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    ylims = (0.0, 98.0),
)
vline!(p_vuc, [3.5]; color = :black, linestyle = :dot, linewidth = 1.2)
for (i, v) in enumerate(vuc_vals)
    annotate!(p_vuc, i, v + 3.2, text("$(round(v; digits = 1))%", 8, :center))
end

png_figure(plot(p_dk, p_occ, p_beta, p_vuc; layout = (2, 2), size = (1040, 740), margin = 6Plots.mm))
```

```@raw html
<div id="fig-dark-beta-vuc">
```

![](17_contested_biodiversity_trolley_files/figure-commonmark/fig-dark-beta-vuc-output-1.png)

Figure 2: Top-left: Per-site epistemic Chao1 undetected richness versus
normative Beals and hypergeometric dark diversity across the 10 UK
planning units, highlighting Wareham Corridor North (Chao1 = 0.00 yet
Beals dark = 2.51). Top-right: MacKenzie repeated-visit occupancy MLE
isolating an epistemic detection shortfall (+0.196) versus landscape
mean dark richness. Bottom-left: Exact Lande additive versus Jost
multiplicative beta-diversity rank reversal across high-gamma and
high-turnover heathland mosaics (q = 0). Bottom-right: Exact three-axis
(V, U, C) functional ANOVA Shapley shares (C = 80.1%) alongside
categorical decision-flip attribution (Normative = 75.2% vs. Epistemic =
24.8%).

```@raw html
</div>
```

## Stage 4: Conception-Pluralistic Spatial Reserve Design (`ConservationPlanning`)

Stage 4 translates the six biodiversity conceptions directly into a
budget-constrained systematic conservation planning audit
(`ConservationPlanning.biodiversity_planning_suite` +
`conception_reserve_audit(..., optimizer = HiGHS.Optimizer)`, budget
`£900k`; Margules and Pressey (2000)). Across the 10 UK planning units:

- **Consensus core (`1` unit):** `:arne_wet_mire` is selected by **all 6
  / 6 conceptions** (`selection_frequency = 1.000`), anchoring no-regret
  protection immediately.
- **Contested units (`7` units):** `:purbeck_chalk_fringe`,
  `:morden_bare_mosaic`, `:wareham_corridor_north`,
  `:wareham_corridor_south`, `:studland_dry_heath`,
  `:hartland_even_heath`, and `:winfrith_even_scrub` switch in or out
  depending on whether managers optimise richness, Shannon evenness,
  Simpson dominance, `FDis`, Faith’s PD, or dark-diversity potential
  (mean off-diagonal Jaccard overlap = **`0.433`**).
- **Never-selected units (`2` units):** `:breck_acid_grass` and degraded
  `:poole_edge_buffer` are excluded under every conception
  (`selection_frequency = 0.000`).
- **Asymmetric cross-conception shortfalls:** Optimising a single metric
  leaves rival facets severely under-protected — reaching up to
  **`65.2%` shortfall** off-diagonal!

``` julia
s4 = res.stages.spatial_reserve_audit
ra = s4.reserve_audit
res_rows = [
    [
        row.unit,
        row.status,
        row.selection_frequency,
        row.richness_q0,
        row.shannon_q1,
        row.simpson_q2,
        row.dark_inclusive,
        row.functional_fdis,
        row.phylogenetic_pd,
    ] for row in s4.unit_table
]
md_table(
    ["Planning unit", "Status", "Freq.", "q=0", "q=1", "q=2", "Dark", "FDis", "PD"],
    res_rows;
    digits = 2
)
```

| Planning unit            |      Status | Freq. | q=0 | q=1 | q=2 | Dark | FDis |  PD |
|:-------------------------|------------:|------:|----:|----:|----:|-----:|-----:|----:|
| `studland_dry_heath`     | `contested` |  0.33 |  \- |  \- | yes |  yes |   \- |  \- |
| `arne_wet_mire`          | `consensus` |     1 | yes | yes | yes |  yes |  yes | yes |
| `hartland_even_heath`    | `contested` |  0.33 |  \- | yes |  \- |   \- |  yes |  \- |
| `purbeck_chalk_fringe`   | `contested` |  0.83 | yes | yes |  \- |  yes |  yes | yes |
| `morden_bare_mosaic`     | `contested` |   0.5 | yes |  \- | yes |   \- |   \- | yes |
| `breck_acid_grass`       |  `excluded` |     0 |  \- |  \- |  \- |   \- |   \- |  \- |
| `wareham_corridor_north` | `contested` |  0.33 |  \- | yes |  \- |   \- |  yes |  \- |
| `wareham_corridor_south` | `contested` |   0.5 |  \- | yes | yes |   \- |  yes |  \- |
| `winfrith_even_scrub`    | `contested` |  0.17 |  \- |  \- | yes |   \- |   \- |  \- |
| `poole_edge_buffer`      |  `excluded` |     0 |  \- |  \- |  \- |   \- |   \- |  \- |

``` julia
sfreq = ra.selection_frequency
st_cols = [f >= 1.0 - 1e-9 ? :navy : (f <= 1e-9 ? :gray60 : :darkorange) for f in sfreq]
p_freq = bar(
    1:10, 100.0 .* sfreq;
    xticks = (1:10, u_short),
    xrotation = 30,
    color = st_cols,
    alpha = 0.88,
    bar_width = 0.62,
    legend = false,
    ylabel = "Selection frequency across conceptions (%)",
    title = "A. Consensus vs. Contested Planning Units",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    ylims = (0.0, 118.0),
)
hline!(p_freq, [100.0]; color = :navy, linestyle = :dash, linewidth = 1.2)
annotate!(p_freq, 5.5, 110.0, text("Navy = consensus (1) | Orange = contested (7) | Grey = excluded (2)", 7, :center))

c_short = ["Rich\nq=0", "Shan\nq=1", "Simp\nq=2", "Dark\npool", "Func\nFDis", "Phylo\nPD"]
sf_pct = 100.0 .* ra.cross_conception_shortfall
p_hm = heatmap(
    1:6, 1:6, sf_pct;
    xticks = (1:6, c_short),
    yticks = (1:6, c_short),
    yflip = true,
    c = :YlOrRd,
    clims = (0.0, 70.0),
    xlabel = "Evaluated conception",
    ylabel = "Optimised conception",
    title = "B. Cross-Conception Shortfall (%)",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
)
for i in 1:6, j in 1:6
    val = sf_pct[i, j]
    tcol = val > 35.0 ? :white : :black
    annotate!(p_hm, j, i, text("$(round(val; digits = 1))", 7, :center, tcol))
end

png_figure(plot(p_freq, p_hm; layout = (1, 2), size = (1040, 440), margin = 6Plots.mm))
```

```@raw html
<div id="fig-spatial-reserve-shortfall">
```

![](17_contested_biodiversity_trolley_files/figure-commonmark/fig-spatial-reserve-shortfall-output-1.png)

Figure 3: Left: Planning-unit selection frequency across all six
contested biodiversity conceptions solved to MILP optimality with HiGHS
(budget = 9.0): only arne_wet_mire is a unanimous consensus unit (navy),
seven units are normatively contested (orange), and two are never
selected (grey). Right: Asymmetric cross-conception reserve shortfall
matrix (row = optimised conception, column = evaluated conception;
values in %), exposing shortfalls up to 65.2% when a single diversity
conception governs spatial protection.

```@raw html
</div>
```

## Stage 5: Participatory Deliberation, Inter-Conception Guardrails & Lean 4.30 Certificates

When empirical VOI cannot resolve residual normative disagreement
(`post_info_consensus_prob = 0.0`), conservation governance shifts from
pure data collection to transparent **deliberative reconciliation** and
**Safe Minimum Standard guardrails**:

1.  **Participatory Deliberation (`ExpertElicitation` +
    `SocioEcologicalGames`):** Elicited Swing weights (Winterfeldt and
    Edwards 1986) and consistent Saaty AHP priorities
    (`CR = 0.004 < 0.10`; Saaty (1980)) feed directly into **PROMETHEE
    II** outranking (Brans and Vincke 1985), **Schulze Condorcet
    beatpath** social choice (Schulze 2011), and **Nash bargaining**
    (Nash 1950) over the convex portfolio frontier. Every deliberative
    rule converges on **`:balanced_multi_facet_corridor`**
    (`PROMETHEE net flow = +0.693`, Schulze rank \#1, strictly positive
    Nash gains across all six conceptions).
2.  **Inter-Conception & BNG SMS Guardrails
    (`conception_guardrail_audit` + `ResilienceSideEffectAudit`):**
    Optimising `:richness_q0` (`shadow_cost_mixed = 0.950`) or
    `:simpson_q2` (`0.937` mixed / `1.249` pure) subject to `82%`
    statewise retention floors across rival facets exposes active facet
    erosion (`:active_erosion`). Similarly, under England’s headline BNG
    richness KPI (`Q_obs_bng`), naive maximisation selects
    `:species_rich_mosaic` (`E = 81.30`) while actively eroding
    evenness/functional stability, phylogenetic/dark integrity, and
    corridor metapopulation $N_e$. Enforcing `75%` Safe Minimum
    Standards shifts the pure recommendation to
    **`:balanced_multi_facet_corridor`** (`E = 73.65`, `P = 1.0` on all
    three axes) at exact rational mixed shadow cost **`459/80 = 5.738`**
    (`7.650` pure), while passive single-visit walkover checklists
    suffer Blackwell deficiency **`0.559`** (`is_garbling = true`).
3.  **Live Lean 4.30 Exact-Rational Verification:** Exporting
    `"guardrail-certificate/1"` (`shadow_cost_mixed = 459/80`),
    `"conception-robustness/1"` (both `:contested_post_info` certifying
    `post_info_consensus_prob <= 0` / `residual_normative_conflict >= 1`
    AND `:unanimous` on the corridor-vs-status-quo dominance benchmark),
    and optional `CategoricalEcology` `"conception-slippage/1"`
    (`ConceptionPresheaf` with empty global sections and exact max
    slippage) all pass live verification against the audited **Lean
    4.30** checkers with every tampered negative control rejected.

| Action | E\[headline_bng_richness_kpi\] | E\[evenness_functional_stability\] | P(evenness_functional_stability \>= 0.65) | E\[phylogenetic_dark_integrity\] | P(phylogenetic_dark_integrity \>= 0.7) | E\[genetic_connectivity_margin\] | P(genetic_connectivity_margin \>= 0.72) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| `status_quo` | 40.1 | 0.536 | 0.0 (breach) | 0.496 | 0.0 (breach) | 0.602 | 0.0 (breach) | 0.0 |
| `species_rich_mosaic` (naive, Pareto) | 81.3 | 0.377 | 0.0 (breach) | 0.509 | 0.0 (breach) | 0.504 | 0.0 (breach) | 0.25 |
| `even_heath_restoration` | 65.1 | 0.801 | 1.0 | 0.392 | 0.0 (breach) | 0.682 | 0.3 (breach) | 0.0 |
| `balanced_multi_facet_corridor` (guardrailed-pure, Pareto) | 73.65 | 0.802 | 1.0 | 0.843 | 1.0 | 0.822 | 1.0 | 0.75 |

``` julia
rb = s2.regime_benchmarks
reg_lbls = ["Consensus\nnow", "Empirically\nresolvable", "Normatively\nlocked", "Coupled\ntrolley (C17)"]
pcons_v = 100.0 .* Float64[
    rb.consensus_now.post_info_consensus_prob,
    rb.empirically_resolvable.post_info_consensus_prob,
    rb.normatively_locked.post_info_consensus_prob,
    rb.coupled_epistemic_normative.post_info_consensus_prob,
]
resconf_v = 100.0 .* Float64[
    rb.consensus_now.residual_normative_conflict,
    rb.empirically_resolvable.residual_normative_conflict,
    rb.normatively_locked.residual_normative_conflict,
    rb.coupled_epistemic_normative.residual_normative_conflict,
]
xr = collect(1:4)
p_reg = bar(
    xr .- 0.18, pcons_v;
    bar_width = 0.34,
    color = :forestgreen,
    alpha = 0.88,
    label = "Post-info consensus P_cons (%)",
    xticks = (xr, reg_lbls),
    ylabel = "Probability mass (%)",
    title = "A. Four-Regime Contestation Taxonomy",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 128.0),
    legend = :top,
)
bar!(p_reg, xr .+ 0.18, resconf_v; bar_width = 0.34, color = :firebrick, alpha = 0.88, label = "Residual normative conflict (%)")

# Panel B: Per-conception EVPI & inter-conception shadow cost comparison
fvoi = ca.frame_voi
c6_lbls = ["Rich\nq=0", "Shan\nq=1", "Simp\nq=2", "Func\nFDis", "Phylo\nPD", "Dark\npool"]
evpi_c = Float64.(fvoi.evpi)
evsi_joint_c = Float64.(fvoi.evsi[:, 3])
xc6 = collect(1:6)
p_fvoi = bar(
    xc6 .- 0.18, evpi_c;
    bar_width = 0.34,
    color = :navy,
    alpha = 0.88,
    label = "Conception EVPI",
    xticks = (xc6, c6_lbls),
    ylabel = "Information value (conception units)",
    title = "B. Value-Frame VOI Across 6 Conceptions",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, max(maximum(evpi_c) * 1.35, 0.25)),
    legend = :topright,
)
bar!(p_fvoi, xc6 .+ 0.18, evsi_joint_c; bar_width = 0.34, color = :teal, alpha = 0.88, label = "Integrated study EVSI")

# Panel C: Shadow-cost curve for BNG SMS guardrails
s5 = res.stages.deliberation_and_guardrails
scv = s5.shadow_cost_curve
mps = [pt.min_prob for pt in scv]
scm = [pt.shadow_cost_mixed for pt in scv]
scp = [pt.shadow_cost_pure for pt in scv]
p_sc = plot(
    mps, scm;
    marker = :circle,
    markersize = 5,
    color = :teal,
    linewidth = 2.4,
    label = "Mixed LP shadow cost",
    xlabel = "SMS confidence floor (1 - alpha)",
    ylabel = "Shadow cost (BNG KPI pts)",
    title = "C. BNG Resilience Shadow-Cost Curve",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 9.8),
    legend = :topleft,
)
plot!(p_sc, mps, scp; marker = :diamond, markersize = 5, color = :navy, linestyle = :dash, linewidth = 2.4, label = "Pure corridor shadow cost")
annotate!(p_sc, 0.77, 4.35, text("Lean 4.30 exact:\n459/80 = 5.738", 8, :center, :teal))

# Panel D: Box 4 CommitmentLedger layer & consequentiality summary
cl = res.stages.commitment_ledger
lay_names = ["Substantive\n(normative)", "Representational\n(formalisation)", "Technical\n(data-resolvable)"]
lay_syms = [:substantive, :representational, :technical]
tot_lay = [count(c -> c.layer === l, cl.commitments) for l in lay_syms]
con_lay = [count(c -> c.layer === l && c.consequential === true, cl.commitments) for l in lay_syms]
xl = collect(1:3)
p_box4 = bar(
    xl .- 0.18, tot_lay;
    bar_width = 0.34,
    color = :steelblue,
    alpha = 0.88,
    label = "Total commitments",
    xticks = (xl, lay_names),
    ylabel = "Commitment count",
    title = "D. Box 4 Commitment Ledger Breakdown",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 7.6),
    legend = :topright,
)
bar!(p_box4, xl .+ 0.18, con_lay; bar_width = 0.34, color = :firebrick, alpha = 0.88, label = "Decision-consequential")

png_figure(plot(p_reg, p_fvoi, p_sc, p_box4; layout = (2, 2), size = (1040, 720), margin = 6Plots.mm))
```

```@raw html
<div id="fig-regimes-guardrails-commitments">
```

![](17_contested_biodiversity_trolley_files/figure-commonmark/fig-regimes-guardrails-commitments-output-1.png)

Figure 4: Top-left: Four-regime contestation taxonomy
(DecisionAnalysis.conception_audit) contrasting post-information
consensus probability against residual normative conflict across
consensus-now, empirically-resolvable, normatively-locked, and coupled
heathland benchmarks. Top-right: Per-conception EVPI versus
hydrology/dispersal study EVSI across all six biodiversity conceptions.
Bottom-left: Exact BNG resilience shadow-cost curve (shadow_cost_curve)
highlighting the Lean-4.30-verified mixed shadow cost 459/80 = 5.738 at
1 - alpha = 0.75. Bottom-right: Box 4 CommitmentLedger layer breakdown
showing 81.8% normative commitments across all nine contestation
dimensions.

```@raw html
</div>
```

## Stage 6: Dual Epistemic `EvidenceLedger` & Box 4 `CommitmentLedger`

Every empirical parameter entering Case Study 17 is documented in its
verified `EvidenceLedger`, while every substantive, representational,
and technical conceptual choice is disclosed transparently in its
companion **Box 4 `CommitmentLedger`** (`ModelProvenance` v0.1.1),
auto-annotated via `annotate_consequential_commitments` across all nine
`VALID_CONTESTATION_DIMENSIONS` (Newman and Peres-Neto 2026).

### Epistemic Evidence Base

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Decadal lowland heathland specialist habitat encroachment/decline rate** (`dorset_heath_loss_rate`) | 0.14 \[0.06, 0.28\] | proportion decade^-1 | `:empirical` | `:aleatory` | Dorset lowland heathland resurveys (1987-1996, Rose2000) — Empirical background rate of scrub/Molinia encroachment and bare-ground loss under minimal stewardship. | (Rose et al. 2000) |
| **Fraction of regional priority heathland flora reliant on open/disturbed microhabitats** (`breckland_specialist_share`) | 0.38 \[0.22, 0.56\] | proportion | `:empirical` | `:epistemic` | Breckland Regional Biodiversity Audit (Dolman2012) — Quantifies how many rare UK heathland specialists depend on bare-sand or wet-mire niches suppressed by uniform closed-canopy shrub restoration. | (Dolman et al. 2012) |
| **Single-visit field detection probability for inconspicuous heathland specialists** (`specialist_detection_prob`) | 0.46 \[0.24, 0.74\] | probability | `:empirical` | `:epistemic` | Single-season site-occupancy and coverage-standardised plant survey literature — Imperfect single-visit detection induces an epistemic sampling shortfall reducible by repeated occupancy visits or coverage-based sampling. | (MacKenzie et al. 2002; Chao and Jost 2012) |
| **Inter-annual UK summer moisture anomaly driving shallow-rooted herb turnover** (`drought_evenness_shock_sd`) | 0.32 \[0.14, 0.55\] | SD | `:meta_analysis` | `:aleatory` | UK temperate heathland and peatland bioclimatic drought synthesis — Irreducible aleatory summer drought variability shocks annual/ephemeral specialists much more strongly than deep-rooted ericaceous shrubs. | (Gallego-Sala et al. 2010; Rose et al. 2000) |
| **Focal Hill-number diversity order q weighting rare versus dominant species** (`hill_weighting_order_q`) | 1.0 \[0.0, 2.0\] | dimensionless | `:expert_elicitation` | `:epistemic` | Normative representational parameter across the Hill continuum q in \[0, 2\] — Sets relative weight on rare specialists (q = 0) versus common structural dominants (q = 2); cannot be settled by additional sampling when Hill profiles cross. | (Hill 1973; Jost 2007; Patil and Taillie 1982; Newman and Peres-Neto 2026) |
| **Multi-decadal natural colonisation probability of locally absent dark-diversity pool species** (`dark_pool_colonisation_rate`) | 0.42 \[0.12, 0.78\] | probability | `:knowledge_gap` | `:epistemic` | Unmeasured landscape-scale colonisation of dark-diversity flora into restored UK heath stepping stones — Determines how much of a site’s ecologically suitable dark-diversity pool actually establishes under corridor restoration versus remaining dispersal-limited. | (Pärtel et al. 2011, 2013; Carmona and Pärtel 2021; Beals 1984) |
| **Relative conservation priority assigned to deep-branch Faith phylogenetic diversity** (`phylo_distinctiveness_weight`) | 0.22 \[0.05, 0.45\] | weight | `:expert_elicitation` | `:epistemic` | Phylogenetic conservation prioritisation and IPBES plural valuation scoping — Governs weight given to ancient basal lineages (Sphagnum compactum, Lycopodiella inundata) and distinctive mire/orchid clades relative to taxonomic counts. | (Faith 1992; Newman and Peres-Neto 2026; IPBES 2022) |
| **Response of heathland multifunctionality to functional dispersion (FDis) loss** (`functional_dispersion_sensitivity`) | 0.58 \[0.3, 0.85\] | dimensionless | `:proxy_taxon` | `:mixed` | Proxy domain: temperate grassland and dry-heath trait-dispersion syntheses — Links loss of carnivorous, mycorrhizal, and low-stature forb functional groups to reduced ecosystem functional insurance. *(transfer bias: Trait-function coupling calibrated from temperate grassland/heath syntheses rather than long-term Dorset restoration chronosequences.)* | (Laliberté and Legendre 2010; Dolman et al. 2012) |
| **Sensitivity of landscape prioritisation to additive vs. multiplicative beta partitioning** (`beta_partition_scale_sensitivity`) | 0.5 \[0.15, 0.85\] | dimensionless | `:meta_analysis` | `:epistemic` | Diversity partitioning synthesis across additive, multiplicative, and Baselga frameworks — Captures how switching between Lande additive and Jost multiplicative turnover reverses which multi-site mosaic appears higher in spatial beta diversity. | (Lande 1996; Jost 2007; Jurasinski et al. 2009; Baselga 2010) |
| **Statutory Biodiversity Net Gain distinctiveness multiplier for priority lowland heath** (`bng_statutory_trading_premium`) | 1.6 \[1.1, 2.2\] | BNG-units ha^-1 | `:expert_elicitation` | `:epistemic` | England Statutory Biodiversity Metric (DEFRA2024) and KMGBF Target 1 spatial planning — Weights statutory distinctiveness and condition metrics that often privilege headline species counts over latent functional or dark-diversity facets. | (Department for Environment, Food and Rural Affairs and Natural England 2024; Convention on Biological Diversity 2022; Margules and Pressey 2000) |
| **Years for bare-ground specialist assemblage turnover after mechanical turf-stripping** (`scrape_turf_stripping_recovery_lag`) | 4.5 \[2.0, 9.0\] | yr | `:empirical` | `:mixed` | UK lowland heathland turf-stripping and rotational management trials — Intensive scraping rapidly boosts species richness (q = 0) while creating highly skewed, drought-exposed early-successional communities. | (Rose et al. 2000; Dolman et al. 2012) |
| **Inter-conception Safe Minimum Standard statewise retention floor (min_retention)** (`inter_conception_sms_retention`) | 0.82 \[0.65, 0.95\] | proportion | `:expert_elicitation` | `:epistemic` | Safe Minimum Standard conservation rule adapted to plural biodiversity conceptions — Prevents maximising any single contested biodiversity metric from eroding rival taxonomic, functional, phylogenetic, or dark-diversity facets below a precautionary floor. | (Bishop 1978; Rockafellar and Uryasev 2000; Newman and Peres-Neto 2026) |
| **Normative curvature exponent across strictly monotone diversity re-expressions** (`stakeholder_value_curvature`) | 1.0 \[0.35, 1.8\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured institutional risk/curvature preference between entropy H and Hill exp(H) under uncertainty — Even strictly monotone transformations (H vs. exp(H), Gini-Simpson vs. inverse Simpson) invert expected-utility winners and study ENBS under environmental uncertainty. | (Newman and Peres-Neto 2026; Gallie 1956; Pascual et al. 2023; IPBES 2022) |
| **Stepping-stone metapopulation effective-size (N_e) retention across fragmented heathland** (`corridor_metapop_ne_retention`) | 0.78 \[0.48, 0.95\] | proportion | `:proxy_taxon` | `:mixed` | Proxy domain: fragmented temperate perennial plant and heathland conservation genetics — Corridor stepping stones preserve evolutionary-rescue capacity and prevent isolation erosion under rapid drying. *(transfer bias: Effective-size retention transferred from general fragmented-plant genetic meta-analyses.)* | (Ryman and Laikre 1991; Bürger and Lynch 1995; Frankham et al. 2014) |
| **Deliberative governance transaction cost for resolving normatively locked disputes** (`participatory_charter_consensus_cost`) | 2.4 \[0.8, 5.5\] | utility-points | `:knowledge_gap` | `:epistemic` | Unmeasured multi-stakeholder deliberation cost across UK statutory and local heathland boards — When empirical VOI cannot close residual normative conflict, formal Swing/AHP, PROMETHEE, Schulze, and Nash bargaining charters govern compromise selection. | (Schulze 2011; Brans and Vincke 1985; Saaty 1980; Nash 1950; Winterfeldt and Edwards 1986) |

## Box 4 Conceptual & Normative Commitments: Case 17: UK Coastal-Heathland Conservation Trolley Problem

- **Model:** Case 17: UK Coastal-Heathland Conservation Trolley Problem
- **Commitments:** 11 (`:substantive` = 6, `:representational` = 3,
  `:technical` = 2)
- **Epistemic vs normative split:** data-resolvable = 2, normative
  judgement = 9 (81.8%)
- **Decision consequentiality:** consequential = 8, non-consequential =
  3, unassessed = 0
- **Notes:** Dual Box 4 disclosure paired with EvidenceLedger (Newman &
  Peres-Neto 2026, Table 4 & Box 4); covers all 9
  VALID_CONTESTATION_DIMENSIONS.

### Substantive Commitments (Normative — What Matters)

*Normative and conceptual judgements specifying what ecological
properties, boundaries, and assessment purposes matter; not resolvable
by empirical data alone.*

| ID | Concept | Dimension | Chosen | Alternatives | Justification | Consequential | Data-resolvable | Citations |
|----|----|----|----|----|----|----|----|----|
| `biological_dimension` | `:biodiversity` | `:biological_dimension` | Pluralistic multi-facet evaluation spanning taxonomic Hill profiles, functional dispersion (FDis), Faith phylogenetic diversity (PD), and dark-diversity stepping stones | Taxonomic species richness alone (q = 0); Structural shrub evenness alone (q = 2); Phylogenetic diversity alone (Faith PD) | Single-facet indices conceal trade-offs between bare-ground annual specialists, structural heather evenness, and basal bryophyte/lycopod lineages. | Yes | No | (Newman and Peres-Neto 2026; Faith 1992; Laliberté and Legendre 2010; Dolman et al. 2012) |
| `membership_scope` | `:biodiversity` | `:membership_scope` | Native regional heathland/calcareous species pool including locally absent dark diversity (Beals & hypergeometric pools) | Observed present species only (excluding dark diversity); Including non-native conifer/invasive colonisers in raw counts | Restorable corridor stepping stones carry zero Chao1 epistemic shortfall yet high ecologically suitable dark diversity crucial for landscape persistence. | Yes | No | (Newman and Peres-Neto 2026; Pärtel et al. 2011, 2013; Carmona and Pärtel 2021; Beals 1984) |
| `spatial_scale` | `:biodiversity` | `:spatial_scale` | 10-unit Dorset/Breckland regional heathland landscape network (alpha within planning units, gamma across corridor) | Fine-grain single-plot alpha evaluation only; National UK-wide extent masking local endemicity | KMGBF Target 1 and England BNG planning operate across connected regional mosaics where stepping-stone complementarity matters. | Yes | No | (Newman and Peres-Neto 2026; Convention on Biological Diversity 2022; Department for Environment, Food and Rural Affairs and Natural England 2024; Margules and Pressey 2000) |
| `unit_boundary` | `:biodiversity` | `:unit_boundary` | Delineated heathland/calcareous-fringe ecological management units (10 habitat parcels) | Arbitrary regular grid cells cutting across mire/chalk ecotones; Administrative parish or landownership parcels | Ecological patch boundaries align spatial reserve selection with hydrological and soil-pH habitat units. | No | No | (Newman and Peres-Neto 2026; Rose et al. 2000; Margules and Pressey 2000) |
| `temporal_frame` | `:biodiversity` | `:temporal_frame` | 20-year climate-drought restoration horizon referenced against historical Dorset/Breckland heathland intactness | Immediate 1-3 year post-scraping snapshot; Static present-day baseline ignoring projected summer drying | Short snapshots reward intensive turf-stripping richness spikes while missing drought-driven specialist collapse and multi-decadal dark-pool colonisation. | Yes | No | (Newman and Peres-Neto 2026; Rose et al. 2000; Gallego-Sala et al. 2010) |
| `assessment_purpose` | `:biodiversity` | `:assessment_purpose` | Joint conservation reserve prioritisation and inter-conception Safe Minimum Standard portfolio governance | Statutory BNG headline unit maximisation only; Purely descriptive biodiversity inventory without decision consequences | Governance requires transparent reconciliation of contested values rather than optimising a single unexamined statutory KPI. | Yes | No | (Newman and Peres-Neto 2026; Gallie 1956; Bishop 1978; IPBES 2022; Pascual et al. 2023) |

### Representational Commitments (Operationalisation & Formalisation)

*Mathematical formalisations, weighting schemes, scaling rules, and
utility-curvature choices linking substantive concepts to model
quantities; require explicit disclosure and sensitivity auditing rather
than data collection alone.*

| ID | Concept | Dimension | Chosen | Alternatives | Justification | Consequential | Data-resolvable | Citations |
|----|----|----|----|----|----|----|----|----|
| `element_weighting` | `:biodiversity` | `:element_weighting` | Full Hill-number profile across q in {0, 1, 2} with explicit crossing audit (q\*) rather than fixing a single order | Richness only (q = 0, maximum rarity weight); Shannon effective species only (q = 1); Inverse Simpson only (q = 2, dominance-weighted) | Because flagship heathland diversity profiles cross near q\*, fixing a single Hill order reverses which site or portfolio is judged more biodiverse. | Yes | No | (Newman and Peres-Neto 2026; Hill 1973; Patil and Taillie 1982; Jost 2007) |
| `scale_representation` | `:biodiversity` | `:scale_representation` | Jost (2007) multiplicative Hill partitioning contrasted explicitly against Lande (1996) additive and Baselga (2010) turnover decompositions | Lande additive partitioning alone (gamma = alpha + beta_add); Pairwise Sorensen/Bray-Curtis differentiation alone (Jurasinski2009) | Additive and multiplicative beta frameworks produce opposing spatial-turnover rankings on the same heathland mosaics. | Yes | No | (Newman and Peres-Neto 2026; Lande 1996; Jost 2007; Jurasinski et al. 2009; Baselga 2010) |
| `utility_curvature` | `:biodiversity` | `:utility_curvature` | Audited across both linear effective-species (exp(H), 1/lambda) and concave entropy (H, 1-lambda) scales plus chance-constrained SMS guardrails | Linear in Shannon entropy H only; Linear in Gini-Simpson 1 - lambda only; Linear in Hill effective species exp(H) only | Under moisture uncertainty, strictly monotone convex re-expressions (H -\> exp(H)) flip expected-utility optimal actions and study ENBS signs via Jensen’s inequality. | Yes | No | (Newman and Peres-Neto 2026; Jost 2007; Bishop 1978; Rockafellar and Uryasev 2000) |

### Technical Commitments (Data-Resolvable Implementation)

*Statistical, computational, and estimation choices conditional on fixed
substantive and representational commitments; resolvable in principle
through empirical data or value-of-information analysis.*

| ID | Concept | Dimension | Chosen | Alternatives | Justification | Consequential | Data-resolvable | Citations |
|----|----|----|----|----|----|----|----|----|
| `detection_and_coverage_estimator` | `:biodiversity` | `:membership_scope` | MacKenzie (2002) single-season site occupancy MLE paired with Chao1/Chao2 and Chao-Jost sample coverage | Uncorrected naive walkover presence/absence counts; Size-based rarefaction ignoring sample coverage | Conditional on fixed substantive and representational commitments, imperfect field detection is an epistemic shortfall reducible via repeated visits. | No | Yes | (MacKenzie et al. 2002; Chao and Jost 2012) |
| `exact_rational_certification_solver` | `:biodiversity` | `:assessment_purpose` | HiGHS MILP/LP optimisation paired with exact Rational{BigInt} Lean 4.30 certificate verification | Heuristic greedy reserve selection without optimality gap; Unverified floating-point LP post-processing only | Eliminates numerical ambiguity when certifying mixed shadow costs and contested-state consensus upper bounds. | No | Yes | (Margules and Pressey 2000; Newman and Peres-Neto 2026) |

## Explicit Knowledge Gaps & Operational Take-Home

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_dark_pool_colonisation` | `dark_pool_colonisation_rate` | `:parametric` | `:epistemic` | `:high` | 0.35 | Natural colonisation rates of locally absent dark-diversity species into restored UK heathland stepping stones remain unmeasured across multi-decadal drought regimes. | Alters the realised ecological return of corridor stepping stones relative to protecting existing high-richness patches. | Propagated across wet/dry x high/low-dispersal states in ConceptionSet, vuc_decomposition (U axis), and value_frame_voi. | Paired eDNA/seed-bank dispersal assays and 5-year colonisation transects across Wareham and Breckland restoration corridors. |
| `gap_representational_curvature` | `stakeholder_value_curvature` | `:governance_value_frame` | `:epistemic` | `:high` | 0.25 | Conservation agencies rarely state whether uncertainty-weighted objectives should be linear in Shannon entropy H, Hill effective species exp(H), or inverse Simpson 1/lambda. | Strictly monotone nonlinear re-expressions reverse expected-utility optimal portfolios and flip whether empirical studies have positive ENBS. | Audited explicitly via DecisionAnalysis.representational_curvature_audit on both (H, exp(H)) and (1-lambda, 1/lambda) pairs. | Structured utility-curvature elicitation during statutory BNG and KMGBF target-setting workshops. |
| `gap_participatory_charter_settlement` | `participatory_charter_consensus_cost` | `:governance_value_frame` | `:epistemic` | `:high` | 0.4 | Institutional weights reconciling richness-focused NGOs, evenness/condition BNG assessors, and phylogenetic/corridor planners remain uncodified. | Leaves positive residual normative conflict even under perfect ecological information (post_info_consensus_prob \< 1). | Quantified via DecisionAnalysis.conception_audit, EcologicalSensitivity.decision_flip_attribution, Swing/AHP weights, PROMETHEE II, Schulze ranking, and Nash bargaining. | Structured multi-stakeholder deliberative charter exercise using Swing weighting and transparent Box 4 commitment ledgers. |
| `gap_walkover_checklist_deficiency` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 0.28 | Single-visit presence-only species walkover checklists are Blackwell-deficient garblings of true multi-facet status and confound epistemic detection error with normative dark diversity. | Causes managers to mistake missed cryptic species for genuine absence and hides functional, phylogenetic, and evenness erosion. | Quantified via EcologicalMonitoring.fit_occupancy, BiodiversityMetrics.shortfall_vs_dark_diversity, and ResilienceSideEffectAudit Blackwell deficiency. | Repeated-visit occupancy surveys paired with functional-trait and dark-diversity species-pool benchmarking. |
| `gap_beta_partition_structural_ambiguity` | `structural` | `:structural` | `:epistemic` | `:medium` | 0.2 | Lande additive partitioning and Jost multiplicative Hill partitioning yield opposing rankings of spatial beta diversity across contrasting heathland mosaics. | Reverses whether landscape conservation prioritises scattered small patches or intact heterogeneous mosaics. | Audited side by side via BiodiversityMetrics.additive_alpha_beta_gamma, alpha_beta_gamma, and compare_partitioning. | Explicit Box 4 scale-representation disclosure paired with multi-scale spatial reserve auditing in ConservationPlanning. |

Four operational principles emerge for biodiversity governance under
KMGBF Target 1 and England’s Statutory BNG:

1.  **Audit conceptual pluralism before funding more surveys.** In our
    UK heathland trolley problem, **80.1%** of `(V, U, C)` Shapley
    variance and **75.2%** of optimal-action flips stem from normative
    conception choice rather than empirical uncertainty
    (`post_info_consensus_prob = 0.0`).
2.  **Never confuse epistemic sampling shortfalls with normative dark
    diversity.** Repeated-visit occupancy models (`fit_occupancy`) and
    Chao1/coverage address missing detections (`+0.196` occupancy
    shortfall), whereas locally absent dark diversity (`2.51` species at
    `:wareham_corridor_north` despite `Chao1 = 0.0`) is a species-pool
    scope commitment.
3.  **Audit representational curvature under uncertainty.** Switching
    between Shannon $H$ and Hill $\exp(H)$ (or Gini–Simpson and inverse
    Simpson) reverses both optimal portfolios and whether monitoring
    studies have positive ENBS, even though deterministic site rankings
    never change.
4.  **Pair Box 4 `CommitmentLedger`s with consensus spatial cores, SMS
    guardrails, and Lean 4.30 certificates.** Protecting consensus core
    parcels immediately (`:arne_wet_mire`), reconciling contested
    parcels through Swing/AHP, PROMETHEE, Schulze, and Nash charters
    (`:balanced_multi_facet_corridor`), and exporting exact rational
    Lean 4.30 witnesses (`"guardrail-certificate/1"`,
    `"conception-robustness/1"`, `"conception-slippage/1"`) makes
    contested biodiversity trade-offs transparent and auditable.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Baselga2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baselga, Andrés. 2010. “Partitioning the Turnover and Nestedness Components of Beta Diversity.” *Global Ecology and Biogeography* 19 (1): 134–43. <https://doi.org/10.1111/j.1466-8238.2009.00490.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Beals1984" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Beals, Edward W. 1984. “Bray–Curtis Ordination: An Effective Strategy for Analysis of Multivariate Ecological Data.” *Advances in Ecological Research* 14: 1–55. <https://doi.org/10.1016/S0065-2504(08)60168-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bishop1978" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bishop, Richard C. 1978. “Endangered Species and Uncertainty: The Economics of a Safe Minimum Standard.” *American Journal of Agricultural Economics* 60 (1): 10–18. <https://doi.org/10.2307/1240156>.

```@raw html
</div>
```

```@raw html
<div id="ref-BransVincke1985" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Brans, Jean-Pierre, and Philippe Vincke. 1985. “Note—A Preference Ranking Organisation Method: (The PROMETHEE Method for Multiple Criteria Decision-Making).” *Management Science* 31 (6): 647–56. <https://doi.org/10.1287/mnsc.31.6.647>.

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
<div id="ref-CarmonaPartel2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Carmona, Carlos P., and Meelis Pärtel. 2021. “Estimating Probabilistic Site-Specific Species Pools and Dark Diversity from Co-Occurrence Data.” *Global Ecology and Biogeography* 30 (2): 316–26. <https://doi.org/10.1111/geb.13203>.

```@raw html
</div>
```

```@raw html
<div id="ref-ChaoJost2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Chao, Anne, and Lou Jost. 2012. “Coverage-Based Rarefaction and Extrapolation: Standardizing Samples by Completeness Rather Than Size.” *Ecology* 93 (12): 2533–47. <https://doi.org/10.1890/11-1952.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-CBD2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Convention on Biological Diversity. 2022. *Kunming–Montreal Global Biodiversity Framework (CBD/COP/DEC/15/4)*. Decision adopted by the Conference of the Parties to the Convention on Biological Diversity at its Fifteenth Meeting, Montreal. <https://www.cbd.int/gbf>.

```@raw html
</div>
```

```@raw html
<div id="ref-DEFRA2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Department for Environment, Food and Rural Affairs, and Natural England. 2024. *The Statutory Biodiversity Metric: User Guide*. UK Government Statutory Guidance, GOV.UK. <https://www.gov.uk/government/publications/statutory-biodiversity-metric-tools-and-guides>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dolman2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dolman, Paul M., Christopher J. Panter, and Hannah L. Mossman. 2012. “The Biodiversity Audit Approach Challenges Regional Priorities and Identifies a Mismatch in Conservation.” *Journal of Applied Ecology* 49 (5): 986–97. <https://doi.org/10.1111/j.1365-2664.2012.02174.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Faith1992" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Faith, Daniel P. 1992. “Conservation Evaluation and Phylogenetic Diversity.” *Biological Conservation* 61 (1): 1–10. <https://doi.org/10.1016/0006-3207(92)91201-3>.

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
<div id="ref-GallegoSala2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gallego-Sala, Angela V., Joanna M. Clark, Joanna I. House, et al. 2010. “Bioclimatic Envelope Model of Climate Change Impacts on Blanket Peatland Distribution in Great Britain.” *Climate Research* 45: 151–62. <https://doi.org/10.3354/cr00911>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gallie1956" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gallie, Walter B. 1956. “Essentially Contested Concepts.” *Proceedings of the Aristotelian Society* 56: 167–98. <https://doi.org/10.1093/aristotelian/56.1.167>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hill1973" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hill, Mark O. 1973. “Diversity and Evenness: A Unifying Notation and Its Consequences.” *Ecology* 54 (2): 427–32. <https://doi.org/10.2307/1934352>.

```@raw html
</div>
```

```@raw html
<div id="ref-IPBES2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

IPBES. 2022. *Methodological Assessment Report on the Diverse Values and Valuation of Nature of the Intergovernmental Science-Policy Platform on Biodiversity and Ecosystem Services*. Edited by Patricia Balvanera, Unai Pascual, Michael Christie, Brigitte Baptiste, and David González-Jiménez. IPBES Secretariat. <https://doi.org/10.5281/zenodo.6522522>.

```@raw html
</div>
```

```@raw html
<div id="ref-Jost2007" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Jost, Lou. 2007. “Partitioning Diversity into Independent Alpha and Beta Components.” *Ecology* 88 (10): 2427–39. <https://doi.org/10.1890/06-1736.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Jurasinski2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Jurasinski, Gerald, Vroni Retzer, and Carl Beierkuhnlein. 2009. “Inventory, Differentiation, and Proportional Diversity: A Consistent Terminology for Quantifying Species Diversity.” *Oecologia* 159 (1): 15–26. <https://doi.org/10.1007/s00442-008-1190-z>.

```@raw html
</div>
```

```@raw html
<div id="ref-LaliberteLegendre2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Laliberté, Etienne, and Pierre Legendre. 2010. “A Distance-Based Framework for Measuring Functional Diversity from Multiple Traits.” *Ecology* 91 (1): 299–305. <https://doi.org/10.1890/08-2244.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Lande1996" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Lande, Russell. 1996. “Statistics and Partitioning of Species Diversity, and Similarity Among Multiple Communities.” *Oikos* 76 (1): 5–13. <https://doi.org/10.2307/3545743>.

```@raw html
</div>
```

```@raw html
<div id="ref-MacKenzie2002" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

MacKenzie, Darryl I., James D. Nichols, Gideon B. Lachman, Sam Droege, J. Andrew Royle, and Catherine A. Langtimm. 2002. “Estimating Site Occupancy Rates When Detection Probabilities Are Less Than One.” *Ecology* 83 (8): 2248–55. [https://doi.org/10.1890/0012-9658(2002)083\[2248:ESORWD\]2.0.CO;2](https://doi.org/10.1890/0012-9658(2002)083[2248:ESORWD]2.0.CO;2).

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
<div id="ref-Nash1950" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Nash, John F. 1950. “The Bargaining Problem.” *Econometrica* 18 (2): 155–62. <https://doi.org/10.2307/1907266>.

```@raw html
</div>
```

```@raw html
<div id="ref-NewmanPeresNeto2026" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Newman, Erica A., and Pedro R. Peres-Neto. 2026. “Biodiversity as an Essentially Contested Concept.” *Ecological Monographs*, e70098. <https://doi.org/10.1002/ecm.70098>.

```@raw html
</div>
```

```@raw html
<div id="ref-Owen2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Owen, Art B. 2014. “Sobol’ Indices and Shapley Value.” *SIAM/ASA Journal on Uncertainty Quantification* 2 (1): 245–51. <https://doi.org/10.1137/130936233>.

```@raw html
</div>
```

```@raw html
<div id="ref-Partel2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pärtel, Meelis, Robert Szava-Kovats, and Martin Zobel. 2011. “Dark Diversity: Shedding Light on Absent Species.” *Trends in Ecology & Evolution* 26 (3): 124–28. <https://doi.org/10.1016/j.tree.2010.12.004>.

```@raw html
</div>
```

```@raw html
<div id="ref-Partel2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pärtel, Meelis, Robert Szava-Kovats, and Martin Zobel. 2013. “Community Completeness: Linking Local and Dark Diversity Within the Species Pool Concept.” *Folia Geobotanica* 48 (3): 307–17. <https://doi.org/10.1007/s12224-013-9169-x>.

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
<div id="ref-PatilTaillie1982" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Patil, Ganapati P., and Charles Taillie. 1982. “Diversity as a Concept and Its Measurement.” *Journal of the American Statistical Association* 77 (379): 548–67. <https://doi.org/10.1080/01621459.1982.10477845>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rist2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rist, Lucy, Adam Felton, Magnus Nyström, et al. 2014. “Applying Resilience Thinking to Production Ecosystems.” *Ecosphere* 5 (6): art73. <https://doi.org/10.1890/ES13-00330.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-RockafellarUryasev2000" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rockafellar, R. Tyrrell, and Stanislav Uryasev. 2000. “Optimization of Conditional Value-at-Risk.” *The Journal of Risk* 2 (3): 21–41. <https://doi.org/10.21314/JOR.2000.038>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rose2000" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rose, R. J., N. R. Webb, R. T. Clarke, and C. H. Traynor. 2000. “Changes on the Heathlands in Dorset, England, Between 1987 and 1996.” *Biological Conservation* 93 (1): 117–25. <https://doi.org/10.1016/S0006-3207(99)00047-6>.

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
<div id="ref-Saaty1980" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Saaty, Thomas L. 1980. *The Analytic Hierarchy Process: Planning, Priority Setting, Resource Allocation*. McGraw-Hill.

```@raw html
</div>
```

```@raw html
<div id="ref-Schulze2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Schulze, Markus. 2011. “A New Monotonic, Clone-Independent, Reversal Symmetric, and Condorcet-Consistent Single-Winner Election Method.” *Social Choice and Welfare* 36 (2): 267–303. <https://doi.org/10.1007/s00355-010-0475-4>.

```@raw html
</div>
```

```@raw html
<div id="ref-vonWinterfeldtEdwards1986" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Winterfeldt, Detlof von, and Ward Edwards. 1986. *Decision Analysis and Behavioral Research*. Cambridge University Press.

```@raw html
</div>
```

```@raw html
</div>
```
