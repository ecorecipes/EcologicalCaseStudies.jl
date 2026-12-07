# From Qualitative Logic to Continuous Resilience: Dryland Restoration & Ranked Wet-Marsh Dynamics
Simon Frost

- [Ecological Context: Bridging Qualitative Networks and Continuous
  Ecological
  Resilience](#ecological-context-bridging-qualitative-networks-and-continuous-ecological-resilience)
- [Stage 1: Discrete Update Semantics, Most-Permissive Reachability &
  Forgetful CLD
  Functor](#stage-1-discrete-update-semantics-most-permissive-reachability--forgetful-cld-functor)
- [Stage 2: Five Continuous ODE Realizations, Syntax Sensitivity &
  Contraction
  Guarantees](#stage-2-five-continuous-ode-realizations-syntax-sensitivity--contraction-guarantees)
- [Stage 3: Continuous Ecological Resilience
  Quartet](#stage-3-continuous-ecological-resilience-quartet)
- [Stage 2B & Stage 5: Ranked Wet-Marsh Ensembles, FCM Stability Shift &
  `(V, U, C)` Shapley
  Attribution](#stage-2b--stage-5-ranked-wet-marsh-ensembles-fcm-stability-shift--v-u-c-shapley-attribution)
- [Stage 4 & Stage 6: Realization-Robust VOI, SMS Guardrails, Petri
  Commutation & Box 4
  Commitments](#stage-4--stage-6-realization-robust-voi-sms-guardrails-petri-commutation--box-4-commitments)
- [Evidence Base, Knowledge Gaps & Box 4
  Disclosure](#evidence-base-knowledge-gaps--box-4-disclosure)
- [Conceptual & Normative Commitments (Box 4 Disclosure): Case 18:
  Logical Dryland & Ranked Wet-Marsh
  Resilience](#conceptual--normative-commitments-box-4-disclosure-case-18-logical-dryland--ranked-wet-marsh-resilience)
  - [Substantive Commitments (Normative — What
    Matters)](#substantive-commitments-normative--what-matters)
  - [Representational Commitments (Operationalisation &
    Formalisation)](#representational-commitments-operationalisation--formalisation)
  - [Technical Commitments (Data-Resolvable
    Implementation)](#technical-commitments-data-resolvable-implementation)
- [Practical Take-Home for Qualitative-to-Continuous Ecological
  Modelling](#practical-take-home-for-qualitative-to-continuous-ecological-modelling)
- [References](#references)

## Ecological Context: Bridging Qualitative Networks and Continuous Ecological Resilience

Applied restoration ecology routinely begins with **qualitative models**
— Boolean regulatory rules describing soil–water–vegetation feedbacks or
stakeholder-elicited signed and ranked causal loop diagrams (CLDs) —
long before mechanistic kinetic parameters have been measured in the
field (Levins 1974; Özesmi and Özesmi 2004; Gaucherel et al. 2021;
Paulevé and Gaucherel 2025). Yet operational conservation decisions
depend on **continuous dynamical properties**: how long degraded habitat
stays functionally impaired after intervention, whether compound
disturbances push the system across a tipping separatrix, whether
short-term greening proxies hide latent fragility, and whether measuring
slow kinetic timescales changes the optimal restoration action (Menck et
al. 2013; Ingrisch and Bahn 2018; Arnoldi et al. 2018; Rist et al.
2014).

Lifting a discrete logical specification or ordinal `-3..+3` CLD into
ordinary differential equations (ODEs) is never unique. Every converter
injects unstated **representational and technical commitments**:
continuous state semantics (density vs. occupancy probability), boundary
behaviour at extinction (open target-relaxation vs. absorbing-zero
Lotka–Volterra), Boolean syntax invariance, sigmoid steepness, and
ordinal-to-cardinal rank translation (Wittmann et al. 2009; Kraeutler et
al. 2010; Veliz-Cuba et al. 2012; Schwieger et al. 2018; Belgacem 2026).

Flagship Wave 9 Case Study 18 (`:logical_dryland_and_marsh_resilience`)
couples two canonical restoration systems through core pure-MIT
`LogicalEcologicalNetworks.jl` and `CausalLoopDiagrams.jl` alongside
`DynamicalResilience.jl`, `ResilienceCore.jl`, `DecisionAnalysis.jl`,
`EcologicalSensitivity.jl`, `ModelProvenance.jl`, and optional
`CategoricalEcology.jl`:

1.  **Dryland vegetation–soil–water restoration logical network** (`V`,
    `W`, `S` with exogenous inputs `P` propagule seeding, `R` rainfall,
    and `A` physical soil amendment):
    $$V^+ = W \land (V \lor P), \qquad W^+ = R \land S, \qquad S^+ = V \lor A.$$
    We compare four restoration strategies from a bare degraded
    catchment ($[V, W, S] = [0.08, 0.12, 0.10]$) and a near-separatrix
    triage state ($[0.54, 0.46, 0.52]$):
    - `:no_intervention` ($P = 0, A = 0$): baseline degraded state
      trapped in the bare basin;
    - `:propagule_seeding_only` ($P = 1, A = 0$): fast annual seeding
      flush at minimal cost that spikes 2-year observable NDVI without
      rebuilding soil infiltration;
    - `:soil_repair_only` ($P = 0, A = 1$): physical soil amendment that
      restores moisture retention yet cannot regenerate locally
      extirpated perennial vegetation without propagules;
    - `:phased_soil_and_propagule_restoration` ($P = 1, A = 1$): coupled
      soil repair and native propagule reintroduction that unlocks the
      reinforcing vegetation–soil–water feedback loop and clears all
      latent resilience guardrails.
2.  **Stakeholder-elicited ranked wet-marsh / fenland CLD** (`Water`,
    `Salinity`, `Reed`, `Grazing`, `Birds`), inspired by Camargue marsh
    and UK fenland restoration (Gaucherel et al. 2021), carrying ordinal
    `-3..+3` edge weights and an explicitly preserved `INDETERMINATE`
    (`Grazing -> Birds`) link mapped through order-polytope ensembles
    rather than arbitrary cardinal substitution (Özesmi and Özesmi 2004;
    Baez and Chaudhuri 2025).

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots, Statistics

spec = logical_dryland_and_marsh_resilience_spec()
res = run_logical_dryland_and_marsh_resilience(; seed = 2026)
s1 = res.stages.discrete_logic_and_mp
s2 = res.stages.multi_realization_odes
s3 = res.stages.continuous_resilience_quartet
s4 = res.stages.realization_robust_voi
s5 = res.stages.vuc_attribution
s6 = res.stages.provenance_and_commitments
aud = res.stages.resilience_audit
prov = s6.provenance_report
csum = s6.commitment_summary

md_table(
    ["Flagship Case 18 diagnostic", "Value"],
    [
        ["Case study ID", spec.id],
        ["Recommended strategy", res.recommended_action],
        ["Dryland fixed points (none / seed / soil / phased)", "$(Int(res.metrics[:dryland_n_fp_no_intervention])) / 2 / 2 / $(Int(res.metrics[:dryland_n_fp_phased]))"],
        ["Dague (2026) hierarchy (async < threshold < MP)", "$(Int(res.metrics[:dague_async_reachable])) < $(Int(res.metrics[:dague_threshold_reachable])) < $(Int(res.metrics[:dague_mp_reachable]))"],
        ["Syntax-sensitivity max diff (Boole/Hill vs. Netflux/Log)", "0.000 / 0.000 vs. $(round(res.metrics[:syntax_max_diff_netflux]; digits = 3)) / $(round(res.metrics[:syntax_max_diff_logistic]; digits = 3))"],
        ["Trap-space leakage (NormalizedHill vs. OrdinaryHill)", "$(round(res.metrics[:trap_leak_normalized_hill]; digits = 3)) vs. $(round(res.metrics[:trap_leak_ordinary_hill]; digits = 3))"],
        ["Veliz-Cuba certified Hill steepness threshold n*", Int(res.metrics[:veliz_cuba_min_certified_n])],
        ["Compound pulse basin stability S_rho (none / seed / phased)", "$(round(res.metrics[:basin_compound_no_intervention]; digits = 3)) / $(round(res.metrics[:basin_compound_seeding_only]; digits = 3)) / $(round(res.metrics[:basin_compound_phased]; digits = 3))"],
        ["Cumulative functional deficit L_H(20) (none / seed / phased)", "$(round(res.metrics[:cumulative_deficit_no_intervention]; digits = 2)) / $(round(res.metrics[:cumulative_deficit_seeding_only]; digits = 2)) / $(round(res.metrics[:cumulative_deficit_phased]; digits = 2))"],
        ["Triage ENBS: soil pilot vs. propagule assay", "+$(round(res.metrics[:triage_enbs_soil_pilot_mean]; digits = 3)) vs. $(round(res.metrics[:triage_enbs_propagule_assay_mean]; digits = 3))"],
        ["Resilience audit divergence (mixed / pure shadow cost)", "$(aud.divergence_class) ($(round(aud.shadow_cost_mixed; digits = 3)) / $(round(aud.shadow_cost_pure; digits = 3)))"],
        ["(V, U, C) Shapley variance shares (%)", "$(round(100 * res.metrics[:vuc_shapley_v]; digits = 1))% / $(round(100 * res.metrics[:vuc_shapley_u]; digits = 1))% / $(round(100 * res.metrics[:vuc_shapley_c]; digits = 1))%"],
        ["Evidence params / gaps / Box 4 commitments", "$(prov.n_parameters) / $(prov.n_gaps) / $(csum.n_commitments) ($(csum.n_consequential) consequential)"],
    ]
)
```

| Flagship Case 18 diagnostic | Value |
|:---|---:|
| Case study ID | `logical_dryland_and_marsh_resilience` |
| Recommended strategy | `phased_soil_and_propagule_restoration` |
| Dryland fixed points (none / seed / soil / phased) | 2 / 2 / 2 / 1 |
| Dague (2026) hierarchy (async \< threshold \< MP) | 3 \< 5 \< 8 |
| Syntax-sensitivity max diff (Boole/Hill vs. Netflux/Log) | 0.000 / 0.000 vs. 0.151 / 0.213 |
| Trap-space leakage (NormalizedHill vs. OrdinaryHill) | 0.0 vs. 0.135 |
| Veliz-Cuba certified Hill steepness threshold n\* | 20 |
| Compound pulse basin stability S_rho (none / seed / phased) | 0.615 / 0.948 / 1.0 |
| Cumulative functional deficit L_H(20) (none / seed / phased) | 19.48 / 19.45 / 2.89 |
| Triage ENBS: soil pilot vs. propagule assay | +1.393 vs. -1.5 |
| Resilience audit divergence (mixed / pure shadow cost) | guardrail_shortfall (12.575 / 18.291) |
| (V, U, C) Shapley variance shares (%) | 42.7% / 40.0% / 17.3% |
| Evidence params / gaps / Box 4 commitments | 15 / 5 / 9 (9 consequential) |

## Stage 1: Discrete Update Semantics, Most-Permissive Reachability & Forgetful CLD Functor

Stage 1 analyses the dryland network directly in Boolean state space
before introducing any continuous ODE kinetics (Thomas 1991; Paulevé et
al. 2020; Dague 2026). Under adequate rainfall ($R = 1$),
`:no_intervention`, `:propagule_seeding_only`, and `:soil_repair_only`
all retain **two discrete fixed points** (`[0, 0, 0]` or `[0, 1, 1]`
degraded and `[1, 1, 1]` vegetated), two asynchronous attractors, and
two stable motifs, and **none can reach the vegetated attractor from the
bare degraded state** (`can_reach_vegetated = false`). Only
`:phased_soil_and_propagule_restoration` ($P = 1, A = 1$) destroys the
degraded trap and leaves `[1, 1, 1]` as the **unique global attractor**
(`can_reach_vegetated = true`).

To check update-semantics sensitivity across published benchmarks, Stage
1 also verifies:

- **Dague (2026) threshold-constrained reachability:** On
  `dague_threshold_network()`, reachable states obey the exact strict
  hierarchy
  `asynchronous (3) < threshold-consistent (5) < most-permissive (8)`
  (Dague 2026; Paulevé et al. 2020).
- **Published ecological Boolean benchmarks:**
  `camargue_marsh_network()` (Gaucherel et al. 2021),
  `pollinator_assembly_network()` (Campbell et al. 2011), and
  `protist_disassembly_network()` (Fatemi Nasrollahi et al. 2023) are
  evaluated live for active stable motifs and asynchronous attractors.
- **Exact forgetful functor (`to_causal_loop_diagram`):** Mapping the
  dryland `BooleanNetwork` into `CausalLoopDiagrams.jl`’s 6-element
  `Polarity` rig recovers both positive reinforcing feedback loops
  ($V \leftrightarrow S$ and $V \to S \to W \to V$). In parallel, the
  five-node stakeholder-ranked wet-marsh CLD encodes **5 target-scoped
  order-polytope constraints** over `-3..+3` links while retaining
  `Grazing -> Birds` as `INDETERMINATE`.

``` julia
s1_rows = [
    [
        a,
        length(s1.per_action[a].fixed_points),
        length(s1.per_action[a].attractors_async),
        length(s1.per_action[a].trap_spaces),
        length(s1.per_action[a].stable_motifs),
        length(s1.per_action[a].mp_reachable),
        s1.per_action[a].can_reach_vegetated,
    ] for a in aud.actions
]
md_table(
    [
        "Management action",
        "Fixed pts",
        "Async att.",
        "Trap spaces",
        "Stable motifs",
        "MP reachable",
        "Bare -> Veg",
    ],
    s1_rows
)
```

| Management action | Fixed pts | Async att. | Trap spaces | Stable motifs | MP reachable | Bare -\> Veg |
|:---|---:|---:|---:|---:|---:|---:|
| `no_intervention` | 2 | 2 | 4 | 2 | 1 | \- |
| `propagule_seeding_only` | 2 | 2 | 2 | 2 | 1 | \- |
| `soil_repair_only` | 2 | 2 | 6 | 2 | 3 | \- |
| `phased_soil_and_propagule_restoration` | 1 | 1 | 3 | 1 | 5 | yes |

## Stage 2: Five Continuous ODE Realizations, Syntax Sensitivity & Contraction Guarantees

Stage 2 lifts the exact same dryland Boolean specification into **five
distinct continuous ODE realization families** — `BooleCube`,
`NormalizedHillCube`, `GlassSwitching`, `NetfluxHill`, and
`RecursiveLogistic` — alongside unnormalised `OrdinaryHillCube` as a
boundary-leakage control (Glass and Kauffman 1973; Gouzé and Sari 2002;
Wittmann et al. 2009; Kraeutler et al. 2010; Krumsiek et al. 2010;
Belgacem 2026):

1.  **Piecewise-affine Glass switching diagnostics:** Starting from the
    bare degraded state $[0.08, 0.12, 0.10]$ under
    `:phased_soil_and_propagule_restoration`, `focal_point` points to
    $[0, 0, 1]$ and `next_threshold_crossing` analytically computes the
    exact first threshold crossing at **$t = 2.351\text{ yr}$** when
    soil structure $S(t)$ reaches $0.5$, triggering water infiltration
    and subsequent vegetation recovery. `filippov_check` confirms the
    dryland switching walls are free of attracting sliding modes,
    whereas the 1-node `not_oscillator_network()` exhibits an attracting
    Filippov sliding wall (Gouzé and Sari 2002).
2.  **Boolean syntax sensitivity (`syntax_sensitivity_audit`):**
    Rewriting $V^+ = W \land (V \lor P)$ into its logically identical
    distributed form $(W \land V) \lor (W \land P)$ leaves
    truth-table-canonical `BooleCube` and `NormalizedHillCube` **exactly
    invariant** (`max_abs_diff = 0.000`), whereas AST-compiled
    `NetfluxHill` diverges by up to **`0.151`** and `RecursiveLogistic`
    diverges by up to **`0.213`**!
3.  **Trap-space face invariance (`trap_space_invariance_check`):**
    Following Schwieger et al. (2018), `BooleCube` and
    `NormalizedHillCube` strictly preserve every discrete trap-space
    boundary (`max_leak = 0.000`), whereas unnormalised
    `OrdinaryHillCube` leaks **`0.135`** outward across the degraded
    trap face.
4.  **Veliz-Cuba contraction certification (`veliz_cuba_check`):**
    Sweeping Hill steepness $n \in [2, 24]$ at corner margin `0.22`
    identifies **$n^* = 20$** as the minimum steepness where the maximum
    Jacobian Frobenius norm drops strictly below the Veliz-Cuba et
    al. (2012) contraction threshold (`0.0796`), guaranteeing one-to-one
    steady-state correspondence near Boolean corners.

``` julia
# Panel A: 5 ODE realizations from bare degraded state under phased restoration
real_specs = [
    (:boole_cube, "BooleCube", :steelblue, :solid),
    (:normalized_hill_cube, "NormalizedHillCube", :navy, :solid),
    (:glass_switching, "GlassSwitching", :firebrick, :dash),
    (:netflux_hill, "NetfluxHill", :darkorange, :dashdot),
    (:recursive_logistic, "RecursiveLogistic", :forestgreen, :dot),
]
p1 = plot(;
    xlabel = "Time (yr)",
    ylabel = "Vegetation state V(t)",
    title = "A. Five ODE Realizations (Phased Recovery)",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 1.08),
    legend = :bottomright,
)
for (nm, lbl, col, ls) in real_specs
    tr = s2.trajs_degraded[(nm, :phased_soil_and_propagule_restoration)]
    plot!(p1, tr.t, tr.u[:, 1]; label = lbl, color = col, linestyle = ls, linewidth = 2.2)
end
tc_glass = s2.glass_diagnostics.next_crossing_phased.time
vline!(p1, [tc_glass]; color = :gray45, linestyle = :dot, linewidth = 1.2, label = "")
annotate!(p1, tc_glass + 0.4, 0.88, text("Glass S=0.5\n(t=$(round(tc_glass; digits = 2)) yr)", 7, :left, :firebrick))

# Panel B: Syntax sensitivity + trap-space leakage
syn_lbls = ["Boole\n(syntax)", "NormHill\n(syntax)", "Netflux\n(syntax)", "RecLog\n(syntax)", "NormHill\n(leak)", "OrdHill\n(leak)"]
syn_vals = Float64[
    s2.syntax_audit.max_abs_diff[1],
    s2.syntax_audit.max_abs_diff[2],
    s2.syntax_audit.max_abs_diff[3],
    s2.syntax_audit.max_abs_diff[4],
    s2.trap_space_invariance.normalized_hill_cube.max_face_leak,
    s2.trap_space_invariance.ordinary_hill_cube.max_face_leak,
]
syn_cols = [:steelblue, :navy, :darkorange, :forestgreen, :teal, :firebrick]
p2 = bar(
    1:6, syn_vals;
    xticks = (1:6, syn_lbls),
    color = syn_cols,
    alpha = 0.88,
    bar_width = 0.58,
    legend = false,
    ylabel = "Maximum absolute discrepancy",
    title = "B. Syntax Sensitivity & Trap-Space Leakage",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    ylims = (0.0, 0.26),
)
vline!(p2, [4.5]; color = :black, linestyle = :dot, linewidth = 1.2)
for (i, v) in enumerate(syn_vals)
    annotate!(p2, i, v + 0.012, text("$(round(v; digits = 3))", 7, :center))
end

# Panel C: Veliz-Cuba Frobenius contraction sweep
vc_n = [pt.hill_n for pt in s2.veliz_cuba_sweep]
vc_df = [pt.max_df_frobenius for pt in s2.veliz_cuba_sweep]
vc_bnd = s2.veliz_cuba_sweep[1].frobenius_bound
p3 = plot(
    vc_n, vc_df;
    yaxis = :log10,
    marker = :circle,
    markersize = 5,
    color = :navy,
    linewidth = 2.2,
    label = "max ||DF||_F on corner boxes",
    xlabel = "Hill steepness parameter n",
    ylabel = "Max Jacobian Frobenius norm (log)",
    title = "C. Veliz-Cuba Contraction Certification",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.004, 15.0),
    legend = :topright,
)
hline!(p3, [vc_bnd]; color = :firebrick, linestyle = :dash, linewidth = 1.8, label = "Contraction bound ($(round(vc_bnd; digits = 4)))")
vline!(p3, [20.0]; color = :forestgreen, linestyle = :dot, linewidth = 1.6, label = "Certified n* = 20")

# Panel D: Dague hierarchy + dryland fixed points
d_lbls = ["Dague:\nAsync", "Dague:\nThresh.", "Dague:\nMP", "Dry:\nNone", "Dry:\nSeed", "Dry:\nSoil", "Dry:\nPhased"]
d_vals = Float64[
    s1.dague_benchmark.async_reachable_count,
    s1.dague_benchmark.threshold_consistent_count,
    s1.dague_benchmark.mp_reachable_count,
    length(s1.per_action[:no_intervention].fixed_points),
    length(s1.per_action[:propagule_seeding_only].fixed_points),
    length(s1.per_action[:soil_repair_only].fixed_points),
    length(s1.per_action[:phased_soil_and_propagule_restoration].fixed_points),
]
d_cols = [:steelblue, :teal, :navy, :gray45, :darkorange, :purple4, :forestgreen]
p4 = bar(
    1:7, d_vals;
    xticks = (1:7, d_lbls),
    color = d_cols,
    alpha = 0.88,
    bar_width = 0.6,
    legend = false,
    ylabel = "State / attractor count",
    title = "D. Update Semantics & Attractor Collapse",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 7,
    ylims = (0.0, 9.6),
)
vline!(p4, [3.5]; color = :black, linestyle = :dot, linewidth = 1.2)
for (i, v) in enumerate(d_vals)
    annotate!(p4, i, v + 0.35, text("$(Int(v))", 8, :center))
end

png_figure(plot(p1, p2, p3, p4; layout = (2, 2), size = (1060, 740), margin = 6Plots.mm))
```

```@raw html
<div id="fig-realization-syntax-veliz">
```

![](18_logical_dryland_and_marsh_resilience_files/figure-commonmark/fig-realization-syntax-veliz-output-1.png)

Figure 1: A: Dryland vegetation recovery V(t) from the bare degraded
state \[0.08, 0.12, 0.10\] under phased soil-and-propagule restoration
across all five ODE realization families, marking Glass switching’s
analytical S = 0.5 threshold crossing at t = 2.35 yr. B:
Syntax-sensitivity maximum divergence between logically identical W & (V
\| P) and (W & V) \| (W & P), alongside Schwieger trap-space boundary
leakage (NormalizedHill vs. OrdinaryHill). C: Veliz-Cuba (2012) Jacobian
Frobenius norm sweep across Hill steepness n, entering the certified
contraction regime at n\* = 20. D: Dague (2026) strict reachability
hierarchy (async 3 \< threshold 5 \< MP 8) and dryland fixed-point
collapse under phased restoration.

```@raw html
</div>
```

## Stage 3: Continuous Ecological Resilience Quartet

To translate logical networks into decision-relevant dynamical
stability, Stage 3 computes all four complementary continuous ecological
resilience diagnostics across actions and realizations (Menck et al.
2013; Ingrisch and Bahn 2018; Arnoldi et al. 2018; Ashwin et al. 2012):

1.  **Local recovery rate & reactivity
    (`local_recovery_and_reactivity` +
    `realization_resilience_profile`):** At the restored vegetated
    equilibrium under `:phased_soil_and_propagule_restoration`,
    `NormalizedHillCube` exhibits asymptotic recovery rate
    $r_\infty = 0.250\text{ yr}^{-1}$ and strictly negative reactivity
    $\nu_0 = -0.211$ (zero transient amplification).
2.  **Distribution-weighted pulse basin stability $S_\rho(A \mid x_0)$
    (`pulse_basin_stability`, Eq. 50):** Perturbation geometry matters
    decisively. Under **drought-only pulses**, all four management
    regimes show $S_\rho = 1.000$. Under **compound vegetation + soil
    shocks**, however, basin stability collapses to **`0.615`** under
    `:no_intervention` and **`0.698`** under `:soil_repair_only`, dips
    to **`0.948`** under `:propagule_seeding_only`, and remains
    **`1.000`** only under `:phased_soil_and_propagule_restoration`.
3.  **Transient functional deficit $D_H(t)$ and cumulative loss $L_H(T)$
    (`functional_deficit`, Eq. 51):** Measuring composite ecosystem
    function $H(x) = 0.55 V + 0.25 W + 0.20 S$ over a 20-year horizon
    after a severe disturbance $[0.24, 0.30, 0.28]$ exposes massive
    recovery debt for incomplete interventions: `:no_intervention`
    accumulates $L_H(20) = 19.48$, `:propagule_seeding_only` accumulates
    $19.45$, and `:soil_repair_only` accumulates $11.98$ (all failing to
    recover within 20 years, $t_{\text{rec}} = \infty$), whereas
    `:phased_soil_and_propagule_restoration` limits cumulative deficit
    to **`2.89`** and recovers within **`8.1 yr`**.
4.  **Rainfall hysteresis & bifurcation tipping
    (`simulate_realization` + `DynamicalResilience.potential_1d`):**
    Sweeping rainfall $R \in [0, 1]$ downward from vegetated $[1, 1, 1]$
    and upward from bare $[0.04, 0.04, 0.04]$ reveals a severe fold
    hysteresis loop under `:no_intervention` (collapse below
    $R_{\text{crit}} = 0.75$ with zero spontaneous recovery, hysteresis
    gap `1.000`), whereas `:phased_soil_and_propagule_restoration`
    eliminates hysteresis (`gap = 0.000`) and lowers the recovery
    threshold to $R_{\text{crit}} = 0.475$.

``` julia
s3_rows = [
    [
        a,
        s3.basin_drought[a].basin_stability,
        s3.basin_compound[a].basin_stability,
        s3.deficits_by_action[a].max_deficit,
        s3.deficits_by_action[a].cumulative_loss,
        s3.deficits_by_action[a].recovery_time,
    ] for a in aud.actions
]
md_table(
    [
        "Management action",
        "Basin S_rho (drought)",
        "Basin S_rho (compound)",
        "Peak deficit max D_H",
        "Cumulative loss L_H(20)",
        "Recovery time (yr)",
    ],
    s3_rows;
    digits = 3
)
```

| Management action | Basin S_rho (drought) | Basin S_rho (compound) | Peak deficit max D_H | Cumulative loss L_H(20) | Recovery time (yr) |
|:---|---:|---:|---:|---:|---:|
| `no_intervention` | 1.0 | 0.615 | 1.0 | 19.484 | Inf |
| `propagule_seeding_only` | 1.0 | 0.948 | 1.0 | 19.448 | Inf |
| `soil_repair_only` | 1.0 | 0.698 | 0.771 | 11.981 | Inf |
| `phased_soil_and_propagule_restoration` | 1.0 | 1.0 | 0.753 | 2.887 | 8.1 |

``` julia
# Panel A: Transient functional deficit D_H(t)
act_styles = [
    (:no_intervention, "No intervention (L=19.48)", :gray45, :dash),
    (:propagule_seeding_only, "Seeding only (L=19.45)", :darkorange, :dashdot),
    (:soil_repair_only, "Soil repair only (L=11.98)", :purple4, :dot),
    (:phased_soil_and_propagule_restoration, "Phased soil+seed (L=2.89)", :navy, :solid),
]
p_def = plot(;
    xlabel = "Time since disturbance (yr)",
    ylabel = "Functional deficit D_H(t)",
    title = "A. Transient Functional Deficit (Eq. 51)",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (-0.04, 1.12),
    legend = (0.48, 0.37),
)
for (a, lbl, col, ls) in act_styles
    df = s3.deficits_by_action[a]
    plot!(p_def, df.t, df.deficit; label = lbl, color = col, linestyle = ls, linewidth = 2.2)
end
hline!(p_def, [0.05]; color = :forestgreen, linestyle = :dot, linewidth = 1.2, label = "Recovery tol (0.05)")

# Panel B: Pulse basin stability S_rho (drought vs compound)
xa = collect(1:4)
a_short = ["No\naction", "Seeding\nonly", "Soil\nonly", "Phased\nsoil+seed"]
bs_dr = [s3.basin_drought[a].basin_stability for a in aud.actions]
bs_cp = [s3.basin_compound[a].basin_stability for a in aud.actions]
p_bs = bar(
    xa .- 0.18, bs_dr;
    bar_width = 0.34,
    color = :steelblue,
    alpha = 0.88,
    label = "Drought-only shocks",
    xticks = (xa, a_short),
    ylabel = "Pulse basin stability S_rho",
    title = "B. Disturbance-Weighted Basin Stability (Eq. 50)",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 1.38),
    legend = :topright,
)
bar!(p_bs, xa .+ 0.18, bs_cp; bar_width = 0.34, color = :firebrick, alpha = 0.88, label = "Compound veg+soil shocks")
for i in 1:4
    annotate!(p_bs, i + 0.18, bs_cp[i] + 0.04, text("$(round(bs_cp[i]; digits = 2))", 7, :center, :firebrick))
end

# Panel C: Rainfall hysteresis sweep
h = s3.hysteresis
p_hy = plot(
    h.R_grid, h.V_down_none;
    label = "None: downward (collapse R=0.75)",
    color = :firebrick,
    linewidth = 2.3,
    xlabel = "Effective rainfall index R",
    ylabel = "Steady-state vegetation V*",
    title = "C. Rainfall Hysteresis & Tipping Threshold",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (-0.05, 1.12),
    legend = :topleft,
)
plot!(p_hy, h.R_grid, h.V_up_none; label = "None: upward (trapped bare)", color = :firebrick, linestyle = :dash, linewidth = 2.0)
plot!(p_hy, h.R_grid, h.V_down_phased; label = "Phased: downward", color = :navy, linewidth = 2.2)
plot!(p_hy, h.R_grid, h.V_up_phased; label = "Phased: upward (recovers R=0.48)", color = :teal, linestyle = :dot, linewidth = 2.2)

# Panel D: Quasi-steady 1D potential landscape U(V) at R = 0.85
pot = s3.potential_1d
u_shift = pot.U .- minimum(pot.U)
u_max = maximum(u_shift)
p_pot = plot(
    pot.x, u_shift;
    color = :navy,
    linewidth = 2.4,
    label = "Quasi-steady potential U(V) (R=0.85)",
    xlabel = "Vegetation state V",
    ylabel = "Shifted potential U(V) - min U",
    title = "D. Bistable Dryland Potential Landscape",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    xlims = (0.0, 1.05),
    ylims = (-0.004, 1.32 * u_max),
    legend = :topleft,
)
annotate!(p_pot, 0.06, 0.34 * u_max, text("Bare basin", 8, :left, :firebrick))
annotate!(p_pot, 0.88, 0.72 * u_max, text("Vegetated basin", 8, :center, :forestgreen))

png_figure(plot(p_def, p_bs, p_hy, p_pot; layout = (2, 2), size = (1060, 740), margin = 6Plots.mm))
```

```@raw html
<div id="fig-continuous-resilience-quartet">
```

![](18_logical_dryland_and_marsh_resilience_files/figure-commonmark/fig-continuous-resilience-quartet-output-1.png)

Figure 2: Section 16.2 continuous ecological resilience quartet on the
dryland NormalizedHillCube model. A: Transient functional deficit D_H(t)
= 1 - H(x(t)) after a compound disturbance; only phased restoration
recovers (t_rec = 8.1 yr, L_H = 2.89). B: Distribution-weighted pulse
basin stability S_rho under drought-only versus compound
vegetation-plus-soil shocks (Eq. 50). C: Rainfall hysteresis tipping
sweep R in \[0, 1\] showing irreversible collapse below R = 0.75 without
intervention versus hysteresis-free recovery above R = 0.475 under
phased restoration. D: Quasi-steady 1D vegetation potential landscape
U(V) at R = 0.85 (DynamicalResilience.potential_1d) illustrating the
bistable barrier.

```@raw html
</div>
```

## Stage 2B & Stage 5: Ranked Wet-Marsh Ensembles, FCM Stability Shift & `(V, U, C)` Shapley Attribution

Converting stakeholder `-3..+3` ranked CLDs into quantitative models
introduces three distinct structural hazards that Stage 2B and Stage 5
quantify directly:

1.  **Order-polytope ensembles vs. boundary semantics
    (`realize_ode_ensemble`):** Sampling weight matrices uniformly from
    the target-scoped order polytope (`100%` verified by
    `verify_rank_order`) avoids fabricating cardinal ratios (Özesmi and
    Özesmi 2004), while comparing bounded-target sigmoid relaxation
    (`:sigmoid_additive`) against absorbing-zero generalized
    Lotka–Volterra (`:glv`, $I_i = 0$) from an initially extirpated reed
    bed (`Reed(0) = 0.0`) exposes a fundamental ecological boundary
    commitment: the sigmoid target-relaxation ODE spontaneously
    regenerates `Reed > 0` from zero (implicitly assuming external seed
    inflow), whereas zero-immigration gLV keeps `Reed(t) = 0.0` strictly
    absorbing for all $t$! Meanwhile, a Gross–Feudel generalized-model
    elasticity Jacobian ensemble (Gross and Feudel 2006) indicates
    **`93.8%`** local stability across the ranked marsh topology.
2.  **Discrete FCM vs. continuous ODE stability disagreement
    (`fcm_stability_comparison`):** Following Knight et al. (2014),
    evaluating the exact same marsh equilibrium
    $x^* = [0.5, \dots, 0.5]$ and Jacobian $DT(x^*)$ across sigmoid
    steepness $s \in [0.8, 3.8]$ shows that discrete Fuzzy Cognitive Map
    iteration loses stability ($\rho(DT) = 1.322 > 1$ at $s = 3.2$) even
    while the corresponding continuous relaxation ODE
    $\dot{x} = (T(x) - x)/\tau$ remains strictly asymptotically stable
    ($\alpha(J) = -0.820 < 0$)!
3.  **Exact 3-axis `(V, U, C)` Shapley decomposition
    (`realization_vuc_decomposition`):** Partitioning total variance
    (`347.44`) in 12-year restoration functional retention near the
    separatrix across **drought/disturbance variability $V$**, **missing
    kinetic parameters $U = (\tau_S, k_W, n)$**, and **ODE converter
    choice $C$** (`BooleCube`, `NormalizedHillCube`, `NetfluxHill`,
    `RecursiveLogistic`) yields exact Shapley shares of **`42.7%`
    ($V$)**, **`40.0%` ($U$)**, and **`17.3%` ($C$)** — showing that
    while climate stochasticity and kinetic parameters dominate, the
    choice of Boolean-to-ODE converter alone drives nearly one-fifth of
    total outcome variance!

``` julia
vuc_rows = [
    [
        row.axis,
        row.role,
        row.first_order,
        row.total_effect,
        row.shapley,
        100.0 * row.shapley,
    ] for row in s5.vuc_table
]
md_table(
    ["Axis", "Role", "First-order S_i", "Total effect S_Ti", "Shapley share", "Share (%)"],
    vuc_rows;
    digits = 3
)
```

| Axis |        Role | First-order S_i | Total effect S_Ti | Shapley share | Share (%) |
|:-----|------------:|----------------:|------------------:|--------------:|----------:|
| `V`  |  `aleatory` |           0.357 |             0.517 |         0.427 |    42.665 |
| `U`  | `epistemic` |           0.291 |             0.531 |           0.4 |    40.042 |
| `C`  | `normative` |           0.089 |             0.278 |         0.173 |    17.292 |

``` julia
me = s2.marsh_ensembles
tm = me.t_grid
qband(mat) = (
    vec(Statistics.mean(mat; dims = 1)),
    [Statistics.quantile(mat[:, j], 0.1) for j in 1:size(mat, 2)],
    [Statistics.quantile(mat[:, j], 0.9) for j in 1:size(mat, 2)],
)
sig_r_m, sig_r_lo, sig_r_hi = qband(me.sig_reed_extinct_mat)
glv_r_m, glv_r_lo, glv_r_hi = qband(me.glv_reed_extinct_mat)
sig_b_m, sig_b_lo, sig_b_hi = qband(me.sig_birds_intact_mat)
glv_b_m, glv_b_lo, glv_b_hi = qband(me.glv_birds_intact_mat)

# Panel A: Reed(0) = 0 boundary contrast
p_m1 = plot(
    tm, sig_r_m;
    ribbon = (sig_r_m .- sig_r_lo, sig_r_hi .- sig_r_m),
    fillalpha = 0.25,
    color = :teal,
    linewidth = 2.2,
    label = "Sigmoid order-polytope (regenerates)",
    xlabel = "Time (yr)",
    ylabel = "Marsh Reed abundance",
    title = "A. Absorbing Zero vs. Open Regeneration",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (-0.05, 1.05),
    legend = :topright,
)
plot!(p_m1, tm, glv_r_m; color = :firebrick, linestyle = :dash, linewidth = 2.4, label = "gLV (I=0, strictly absorbing at 0)")

# Panel B: Intact Birds(t) ensemble ribbons
p_m2 = plot(
    tm, sig_b_m;
    ribbon = (sig_b_m .- sig_b_lo, sig_b_hi .- sig_b_m),
    fillalpha = 0.25,
    color = :navy,
    linewidth = 2.2,
    label = "Sigmoid order-polytope (10-90%)",
    xlabel = "Time (yr)",
    ylabel = "Marsh Birds state",
    title = "B. Ranked Marsh Birds Ensemble Spread",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 1.08),
    legend = :bottomright,
)
plot!(
    p_m2, tm, glv_b_m;
    ribbon = (glv_b_m .- glv_b_lo, glv_b_hi .- glv_b_m),
    fillalpha = 0.22,
    color = :darkorange,
    linestyle = :dash,
    linewidth = 2.2,
    label = "gLV order-polytope (10-90%)",
)

# Panel C: Discrete FCM vs Continuous ODE stability shift
f_s = [pt.steepness for pt in me.fcm_sweep]
f_rho = [pt.discrete_spectral_radius for pt in me.fcm_sweep]
f_alp = [pt.continuous_spectral_abscissa for pt in me.fcm_sweep]
p_fcm = plot(
    f_s, f_rho;
    marker = :circle,
    color = :firebrick,
    linewidth = 2.2,
    label = "Discrete FCM spectral radius rho(DT)",
    xlabel = "Sigmoid steepness s",
    ylabel = "Eigenvalue stability index",
    title = "C. Discrete FCM vs. Continuous ODE Stability",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (-1.15, 2.05),
    legend = :topleft,
)
plot!(p_fcm, f_s, f_alp; marker = :diamond, color = :navy, linestyle = :dash, linewidth = 2.2, label = "Continuous ODE abscissa alpha(J)")
hline!(p_fcm, [1.0]; color = :firebrick, linestyle = :dot, linewidth = 1.2, label = "FCM instability (rho = 1)")
hline!(p_fcm, [0.0]; color = :navy, linestyle = :dot, linewidth = 1.2, label = "ODE instability (alpha = 0)")

# Panel D: (V, U, C) Shapley decomposition
xv = collect(1:3)
v_lbls = ["V\n(Drought/pulse)", "U\n(tau_S, k_W, n)", "C\n(ODE converter)"]
s1_v = [100.0 * row.first_order for row in s5.vuc_table]
st_v = [100.0 * row.total_effect for row in s5.vuc_table]
sh_v = [100.0 * row.shapley for row in s5.vuc_table]
p_vuc = bar(
    xv .- 0.24, s1_v;
    bar_width = 0.22,
    color = :steelblue,
    alpha = 0.88,
    label = "First-order S_i",
    xticks = (xv, v_lbls),
    ylabel = "Variance share (%)",
    title = "D. Three-Axis (V, U, C) Shapley Attribution",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 68.0),
    legend = :topright,
)
bar!(p_vuc, xv, sh_v; bar_width = 0.22, color = :navy, alpha = 0.92, label = "Exact Shapley")
bar!(p_vuc, xv .+ 0.24, st_v; bar_width = 0.22, color = :darkorange, alpha = 0.86, label = "Total effect S_Ti")
for i in 1:3
    annotate!(p_vuc, i, sh_v[i] + 2.8, text("$(round(sh_v[i]; digits = 1))%", 7, :center, :navy))
end

png_figure(plot(p_m1, p_m2, p_fcm, p_vuc; layout = (2, 2), size = (1060, 740), margin = 6Plots.mm))
```

```@raw html
<div id="fig-marsh-ranked-fcm-vuc">
```

![](18_logical_dryland_and_marsh_resilience_files/figure-commonmark/fig-marsh-ranked-fcm-vuc-output-1.png)

Figure 3: A: Ranked -3..+3 marsh order-polytope ensemble trajectories of
Reed(t) from extinct Reed(0) = 0, contrasting bounded-target sigmoid
regeneration against strictly absorbing-zero generalized Lotka-Volterra
(I = 0). B: Intact marsh Birds(t) order-polytope ribbons (mean and
10th-90th percentiles) under sigmoid versus gLV realizations. C:
Discrete FCM spectral radius rho(DT) versus continuous relaxation ODE
spectral abscissa alpha(J) across steepness s, isolating stability
disagreement where rho \> 1 yet alpha \< 0. D: Exact three-axis (V, U,
C) functional ANOVA variance decomposition (first-order S_i, total S_Ti,
and Shapley shares).

```@raw html
</div>
```

## Stage 4 & Stage 6: Realization-Robust VOI, SMS Guardrails, Petri Commutation & Box 4 Commitments

Stage 4 turns the multi-realization ensemble directly into a
decision-theoretic audit (`DecisionAnalysis.jl` +
`realization_conception_set`):

1.  **When qualitative logic suffices vs. when measuring kinetics pays
    (`conception_audit` & `value_frame_voi`):** From the bare degraded
    catchment, all 5 ODE realizations agree unanimously
    (`contestation_regime = :consensus_now`,
    `unanimous = [:phased_soil_and_propagule_restoration]`) — no kinetic
    field pilot is needed to choose the action. Near the triage
    separatrix across all **7 conceptions** (5 ODE converters + marsh
    `p25`/`p75` quantiles), however, optimal choices diverge
    (`:coupled_epistemic_normative`, `EVPI_mean = 4.218`). Pricing an
    active **soil-recovery timescale $\tau_S$ & water-threshold $k_W$
    field pilot** (`cost = 1.2`) yields **positive mean ENBS =
    `+1.393`** (reaching `+3.87`, `+5.81`, and `+4.00` under
    `NormalizedHillCube`, `NetfluxHill`, and `RecursiveLogistic`, while
    threshold-blind `BooleCube` and `GlassSwitching` assign `-1.20`),
    whereas a **propagule-viability assay** (`cost = 1.5`, a strict
    Blackwell garbling of the soil pilot) yields **negative ENBS =
    `-1.500`** under every single conception!
2.  **Coerced short-term greening KPI vs. latent SMS guardrails
    (`ResilienceSideEffectAudit`):** Optimising a naive 2-year NDVI
    greening KPI net of upfront cost selects `:propagule_seeding_only`
    (`E = 67.85`), which **breaches all three latent resilience
    guardrails** (`P = 0.20 < 0.75` on compound pulse basin stability
    $S_\rho$, 15-year sustained functional retention, and
    catchment/marsh stability;
    `divergence_class = :guardrail_shortfall`, passive NDVI Blackwell
    deficiency `0.565`, strict garbling). Enforcing the `75%` Safe
    Minimum Standards shifts the optimal pure strategy to
    `:phased_soil_and_propagule_restoration` (`P = 1.00` across all
    three axes, `E = 49.56`) at an exact **shadow cost of `12.575` mixed
    / `18.291` pure (`26.96%` of naive KPI)**, certified live in exact
    `Rational{BigInt}` arithmetic by Lean 4.30
    `"guardrail-certificate/1"`!
3.  **Categorical Petri-net commutation & Lean 4.30
    `"boolean-petri-correspondence/1"` (optional `CategoricalEcology`
    extension):** Converting Case 18’s dryland Boolean network via
    `CategoricalEcology.to_petri_net(bn; encoding = :minterm)` into an
    `OpenPetriCospan` (Baez and Pollard 2017; Gaucherel and
    Pommereau 2019) commutes **identically** with `BooleCube`
    mass-action dynamics (`max_defect = 0`, `all_pass = true`), whereas
    clause-level compilation exhibits a non-zero syntax defect. Running
    `certify_case_study(res)` verifies `check_sign_functor_naturality`
    and exports an exact-rational `"boolean-petri-correspondence/1"`
    certificate accepted live by
    `CategoricalEcology.jl/proofs/.lake/build/bin/check_certificate`.
4.  **Dual `EvidenceLedger` + Box 4 `CommitmentLedger`:** Stage 6 pairs
    15 verified primary-literature parameters and 5 explicit
    `KnowledgeGap` records with an auto-annotated 9-commitment Box 4
    `CommitmentLedger` (`realization_commitment_ledger` +
    `annotate_consequential_commitments`; 3 substantive, 3
    representational, 3 technical, all 9 consequential across 21 primary
    citations).

``` julia
fv = s4.frame_voi_triage
voi_rows = [
    [
        fv.frames[k],
        fv.optimal_actions[k],
        fv.evpi[k],
        fv.enbs[k, 1],
        fv.enbs[k, 2],
    ] for k in eachindex(fv.frames)
]
md_table(
    [
        "Realization conception",
        "Prior optimal action",
        "EVPI",
        "ENBS (soil tau_S/k_W pilot)",
        "ENBS (propagule assay)",
    ],
    voi_rows;
    digits = 3
)
```

| Realization conception | Prior optimal action | EVPI | ENBS (soil tau*S/k*W pilot) | ENBS (propagule assay) |
|:---|---:|---:|---:|---:|
| `boole_cube` | `phased_soil_and_propagule_restoration` | 0.0 | -1.2 | -1.5 |
| `normalized_hill_cube` | `phased_soil_and_propagule_restoration` | 7.943 | 3.869 | -1.5 |
| `glass_switching` | `no_intervention` | 0.0 | -1.2 | -1.5 |
| `netflux_hill` | `phased_soil_and_propagule_restoration` | 9.312 | 5.807 | -1.5 |
| `recursive_logistic` | `phased_soil_and_propagule_restoration` | 8.232 | 3.998 | -1.5 |
| `marsh_ranked_p25` | `phased_soil_and_propagule_restoration` | 3.033 | -0.323 | -1.5 |
| `marsh_ranked_p75` | `phased_soil_and_propagule_restoration` | 1.008 | -1.2 | -1.5 |

``` julia
# Panel A: value_frame_voi ENBS across 7 conceptions
c_lbls = ["Boole\nCube", "Norm\nHill", "Glass\nSwitch", "Netflux\nHill", "Rec.\nLogist.", "Marsh\np25", "Marsh\np75"]
xc = collect(1:7)
enbs_soil = vec(fv.enbs[:, 1])
enbs_prop = vec(fv.enbs[:, 2])
p_voi = bar(
    xc .- 0.18, enbs_soil;
    bar_width = 0.34,
    color = :teal,
    alpha = 0.9,
    label = "Soil tau_S & k_W pilot (cost 1.2)",
    xticks = (xc, c_lbls),
    ylabel = "Expected Net Benefit of Sampling",
    title = "A. Realization-Conception Value of Information",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 7,
    legendfontsize = 7,
    ylims = (-2.4, 8.6),
    legend = :topright,
)
bar!(p_voi, xc .+ 0.18, enbs_prop; bar_width = 0.34, color = :firebrick, alpha = 0.82, label = "Propagule assay (garbling, cost 1.5)")
hline!(p_voi, [0.0]; color = :black, linewidth = 1.2, label = "")
for i in eachindex(enbs_soil)
    if enbs_soil[i] > 0.0
        annotate!(p_voi, i - 0.18, enbs_soil[i] + 0.38, text("+$(round(enbs_soil[i]; digits = 2))", 7, :center, :teal))
    end
end

# Panel B: Observable KPI vs worst-axis guardrail compliance
min_sat = [minimum(aud.guardrail_prob_by_axis[g.name][a] for g in aud.guardrails) for a in aud.actions]
exp_obs = [aud.expected_observable_by_action[a] for a in aud.actions]
act_lbl = ["No action", "Seeding only", "Soil only", "Phased"]
act_col = [:gray45, :firebrick, :purple4, :navy]
p_grd = scatter(
    min_sat, exp_obs;
    color = act_col,
    markersize = 8,
    xlabel = "Worst-axis guardrail compliance P(R_k >= tau_k)",
    ylabel = "Expected 2-yr greening KPI",
    title = "B. Greening KPI vs. Latent Guardrail Floor",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    xlims = (-0.08, 1.18),
    ylims = (22.0, 78.0),
    legend = false,
)
vline!(p_grd, [0.75]; color = :navy, linestyle = :dash, linewidth = 1.5)
annotate!(p_grd, 0.73, 73.5, text("SMS floor (0.75)", 7, :right, :navy))
offs = [(0.04, 3.0), (0.04, 2.8), (0.04, 3.0), (-0.04, 3.5)]
algs = [:left, :left, :left, :right]
for i in 1:4
    annotate!(p_grd, min_sat[i] + offs[i][1], exp_obs[i] + offs[i][2], text(act_lbl[i], 8, algs[i], act_col[i]))
end

# Panel C: Shadow-cost frontier
sc = s4.shadow_cost_curve
mps = [pt.min_prob for pt in sc]
sc_m = [pt.shadow_cost_mixed for pt in sc]
sc_p = [pt.shadow_cost_pure for pt in sc]
p_sc = plot(
    mps, sc_m;
    marker = :circle,
    color = :teal,
    linewidth = 2.2,
    label = "Mixed chance-constrained LP",
    xlabel = "Guardrail confidence level (1 - alpha)",
    ylabel = "Shadow cost (foregone KPI points)",
    title = "C. SMS Guardrail Shadow-Cost Frontier",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    legendfontsize = 7,
    ylims = (0.0, 22.0),
    legend = :bottomright,
)
plot!(p_sc, mps, sc_p; marker = :diamond, color = :navy, linestyle = :dash, linewidth = 2.2, label = "Pure guardrailed action (18.29)")
scatter!(p_sc, [0.75], [aud.shadow_cost_mixed]; color = :firebrick, markersize = 6, label = "Audit point (12.58)")

# Panel D: Box 4 CommitmentLedger profile
b4_lbls = ["Substan.\nlayer", "Repres.\nlayer", "Techn.\nlayer", "Data-\nresolv.", "Normative\njudgment"]
b4_vals = Float64[
    csum.layer_counts[:substantive],
    csum.layer_counts[:representational],
    csum.layer_counts[:technical],
    csum.n_data_resolvable,
    csum.n_normative_judgment,
]
b4_cols = [:navy, :teal, :steelblue, :forestgreen, :darkorange]
p_b4 = bar(
    1:5, b4_vals;
    xticks = (1:5, b4_lbls),
    color = b4_cols,
    alpha = 0.88,
    bar_width = 0.56,
    legend = false,
    ylabel = "Consequential commitments",
    title = "D. Box 4 CommitmentLedger Profile (n = 9)",
    titlefontsize = 10,
    guidefontsize = 9,
    tickfontsize = 8,
    ylims = (0.0, 7.6),
)
vline!(p_b4, [3.5]; color = :black, linestyle = :dot, linewidth = 1.2)
for (i, v) in enumerate(b4_vals)
    annotate!(p_b4, i, v + 0.3, text("$(Int(v))", 8, :center))
end

png_figure(plot(p_voi, p_grd, p_sc, p_b4; layout = (2, 2), size = (1060, 740), margin = 6Plots.mm))
```

```@raw html
<div id="fig-voi-guardrails-commitments">
```

![](18_logical_dryland_and_marsh_resilience_files/figure-commonmark/fig-voi-guardrails-commitments-output-1.png)

Figure 4: A: Realization-conception value_frame_voi Expected Net Benefit
of Sampling (ENBS) across all seven triage conceptions, contrasting the
active soil-timescale/k_W pilot (positive in smooth threshold-sensitive
ODEs up to +5.81) against the garbled propagule assay (-1.50
everywhere). B: Short-term 2-year observable greening KPI versus
worst-axis latent guardrail compliance (75% SMS floor). C: Exact SMS
shadow-cost frontier across confidence levels 1 - alpha in \[0.50,
0.95\]. D: Stage 6 Box 4 CommitmentLedger profile across substantive,
representational, and technical layers.

```@raw html
</div>
```

## Evidence Base, Knowledge Gaps & Box 4 Disclosure

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Characteristic soil-moisture relaxation timescale tau_W following rainfall** (`soil_water_relaxation_tau_w`) | 0.6 \[0.25, 1.4\] | yr | `:empirical` | `:aleatory` | Semi-arid dryland infiltration and soil-moisture field dynamics — Soil moisture equilibrates fastest among the three compartments once surface infiltration structure is intact. | (Scheffer et al. 2001; Ingrisch and Bahn 2018) |
| **Characteristic perennial vegetation-cover relaxation timescale tau_V** (`vegetation_relaxation_tau_v`) | 1.5 \[0.8, 3.2\] | yr | `:empirical` | `:mixed` | Perennial dryland and fenland vegetation recovery chronosequences — Governs local asymptotic return rate r_inf and recovery duration after drought or grazing pulses. | (Scheffer et al. 2001; Arnoldi et al. 2018) |
| **Slow soil organic-matter and infiltration-crust recovery timescale tau_S** (`soil_structure_recovery_tau_s`) | 4.0 \[1.8, 8.5\] | yr | `:knowledge_gap` | `:epistemic` | Unmeasured site-specific soil-structure recovery timescale in degraded dryland restoration — Left completely unspecified by the discrete Boolean rule S+ = V \| A; slow tau_S widens transient functional deficits and shifts near-separatrix restoration optima. | (Scheffer et al. 2001; Ingrisch and Bahn 2018; Wittmann et al. 2009) |
| **Soil-moisture half-activation threshold k_W for vegetation persistence and recruitment** (`water_uptake_threshold_kw`) | 0.48 \[0.28, 0.68\] | normalised moisture | `:knowledge_gap` | `:epistemic` | Unmeasured continuous switching threshold k_W separating vegetated and bare basins — Determines the continuous separatrix and rainfall tipping point under HillCube, Glass switching, Netflux, and recursive-logistic realizations. | (Wittmann et al. 2009; Krumsiek et al. 2010; Veliz-Cuba et al. 2012) |
| **Normalized HillCube cooperativity steepness n governing plateau flatness** (`hill_cooperativity_n`) | 3.5 \[1.8, 12.0\] | dimensionless | `:meta_analysis` | `:epistemic` | Boolean-to-ODE HillCube parameterisation and Veliz-Cuba contraction synthesis — Controls how closely continuous trajectories track Boolean corners and whether Veliz-Cuba Eq. 38 Frobenius contraction certifies fixed-point bijection. | (Wittmann et al. 2009; Krumsiek et al. 2010; Veliz-Cuba et al. 2012; Schwieger et al. 2018) |
| **Netflux normalized-Hill half-response EC50 (constrained by ec50^n \< 1/2)** (`netflux_hill_ec50`) | 0.5 \[0.3, 0.6\] | normalised state | `:proxy_taxon` | `:epistemic` | Proxy domain: Kraeutler-Soltis-Saucerman normalized-Hill signalling reaction networks — Retains declared EC50 as exact half-response while introducing reaction-clause syntax dependence when Boolean expressions are rewritten. *(transfer bias: Default Netflux Hill steepness (n = 1.6) and EC50 = 0.5 transferred from biochemical signalling benchmarks.)* | (Kraeutler et al. 2010) |
| **Belgacem recursive product-of-logistics steepness lambda** (`logistic_steepness_lambda`) | 10.0 \[4.0, 24.0\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy domain: logistic gene-regulatory ODE conversion framework (Belgacem 2026) — Globally smooth logistic literals avoid Hill negative-power singularities while shifting steady states by O(exp(-lambda \* delta / 2)). *(transfer bias: Recursive logistic gain transferred from gene-regulatory ODE stability benchmarks.)* | (Belgacem 2026) |
| **Glass-Kauffman switching threshold and Filippov wall-crossing margin** (`glass_switching_threshold_margin`) | 0.5 \[0.3, 0.7\] | normalised state | `:meta_analysis` | `:epistemic` | Piecewise-affine switching network and fixed-threshold reachability literature — Separates asynchronous unitary trajectories from fixed-threshold-consistent and Most-Permissive reachability sets. | (Glass and Kauffman 1973; Thomas 1991; Gouzé and Sari 2002; Dague 2026) |
| **Reachability expansion ratio between unitary asynchronous and Most-Permissive semantics** (`mp_reachability_overapprox_gap`) | 2.67 \[1.0, 4.0\] | ratio | `:meta_analysis` | `:epistemic` | Most-Permissive Boolean semantics and ecological network inference synthesis — Quantifies how intermediate continuous transitions unlock ecological states unreachable under unitary asynchronous updates (e.g. 3 -\> 5 -\> 8 on Dague 2026). | (Paulevé et al. 2020; Paulevé and Gaucherel 2025; Dague 2026) |
| **Expert ordinal link rank (-3..+3) for freshwater flooding dilution of marsh salinity** (`camargue_marsh_salinity_rank`) | -3.0 \[-3.0, -1.0\] | ordinal rank | `:expert_elicitation` | `:epistemic` | Camargue marsh conservation discrete-event and participatory FCM literature — Participatory -3..+3 ranks constrain relative edge magnitudes via strict order-polytope inequalities rather than cardinal multipliers. | (Gaucherel and Pommereau 2019; Gaucherel et al. 2021; Özesmi and Özesmi 2004; Levins 1974) |
| **Unranked/indeterminate indirect effect of marsh grazing on bird assemblage** (`marsh_grazing_bird_indeterminacy`) | 0.0 \[-1.5, 1.5\] | weight | `:knowledge_gap` | `:epistemic` | Unresolved opposing effects of marsh grazing on open-water waders versus reed-nesting passerines — Retained as INDETERMINATE in the six-element Polarity rig and sampled across indeterminate_bounds rather than silently coerced to zero. | (Gaucherel et al. 2021; Özesmi and Özesmi 2004; Baez and Chaudhuri 2025) |
| **Stochastic disturbance amplitude hitting vegetation and soil-moisture stocks** (`drought_pulse_shock_severity`) | 0.42 \[0.15, 0.72\] | normalised loss | `:meta_analysis` | `:aleatory` | Pulse basin stability and climate-ecological tipping synthesis — Irreducible aleatory disturbance variability testing whether restored basins survive compound drought and grazing shocks. | (Menck et al. 2013; Ashwin et al. 2012; Donohue et al. 2016; Arnoldi et al. 2018) |
| **Feedback steepness at which discrete FCM iteration destabilises while continuous ODE remains stable** (`fcm_continuous_stability_shift`) | 2.6 \[1.2, 4.0\] | gain | `:meta_analysis` | `:epistemic` | Discrete FCM fixed-point and Gross-Feudel generalized-model local stability synthesis — Shows why discrete FCM spectral radius rho(DT) \> 1 can falsely signal collapse when the corresponding continuous relaxation ODE is asymptotically stable. | (Knight et al. 2014; Gross and Feudel 2006; Neubert and Caswell 1997; Arnoldi et al. 2016) |
| **Outcome variance share attributable to continuous ODE converter family choice** (`converter_choice_structural_spread`) | 0.22 \[0.05, 0.6\] | variance fraction | `:knowledge_gap` | `:epistemic` | Unquantified sensitivity of ecological management choices to Boolean-to-ODE converter selection — Audited explicitly across BooleCube, NormalizedHillCube, GlassSwitching, NetfluxHill, and RecursiveLogistic via ConceptionSet and (V, U, C) Shapley decomposition. | (Wittmann et al. 2009; Newman and Peres-Neto 2026; Owen 2014; Campbell et al. 2011; Fatemi Nasrollahi et al. 2023) |
| **Safe Minimum Standard confidence level (1 - alpha) protecting pulse basin stability and functional retention** (`sms_basin_and_deficit_floor`) | 0.75 \[0.5, 0.95\] | probability | `:expert_elicitation` | `:epistemic` | Safe Minimum Standard conservation guardrails and adaptive-restoration VOI literature — Prevents short-term greening KPIs from selecting seeding-only actions that fail to restore the reinforcing vegetation-soil-water basin. | (Bishop 1978; Rockafellar and Uryasev 2000; Rist et al. 2014; Carpenter et al. 2001; Runge et al. 2011; Canessa et al. 2015; Baez and Pollard 2017) |

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_soil_recovery_timescale` | `soil_structure_recovery_tau_s` | `:parametric` | `:epistemic` | `:high` | 1.2 | Site-specific soil organic-matter and infiltration recovery timescale tau_S is left completely uncalibrated by qualitative Boolean restoration rules. | Controls cumulative transient functional loss L_H(T) and determines whether near-separatrix sites require full phased restoration versus cheaper targeted action. | Propagated across 4 kinetic states (fast/slow tau_S x low/high k_W), ConceptionSet VOI, and (V, U, C) Shapley U-axis. | 18-month paired soil-infiltration and microbial-crust restoration pilot measuring tau_S and k_W directly. |
| `gap_water_uptake_threshold` | `water_uptake_threshold_kw` | `:parametric` | `:epistemic` | `:high` | 1.2 | The continuous soil-moisture threshold k_W separating vegetated persistence from bare-ground collapse cannot be inferred from binary presence/absence states. | Shifts the rainfall hysteresis tipping point R_crit and determines basin-stability compliance under compound drought pulses. | Swept across rainfall bifurcation curves, Veliz-Cuba contraction checks, and 4-state kinetic VOI tables. | Controlled soil-moisture drawdown mesocosms identifying perennial mortality thresholds. |
| `gap_converter_structural_choice` | `converter_choice_structural_spread` | `:structural` | `:epistemic` | `:high` | 0.6 | Multiple mathematically valid continuous ODE converters (BooleCube, NormalizedHillCube, GlassSwitching, NetfluxHill, RecursiveLogistic) map identical Boolean rules onto distinct transient trajectories and separatrices. | Can reverse near-separatrix restoration rankings and introduces syntax dependence under NetfluxHill and RecursiveLogistic. | Audited via realization_conception_set, syntax_sensitivity_audit, realization_vuc_decomposition (C-axis), and Box 4 CommitmentLedger. | Multi-realization ensemble reporting paired with explicit Box 4 representational disclosure and exact Petri-net commutation checks. |
| `gap_marsh_grazing_indeterminacy` | `marsh_grazing_bird_indeterminacy` | `:governance_value_frame` | `:epistemic` | `:medium` | 0.9 | Stakeholder elicitations disagree on the net sign of marsh grazing on bird guilds (positive for open-water waders, negative for reed-nesting passerines). | Induces divergent trajectories across order-polytope marsh ensembles and shifts stakeholder preferences over grazing intensity. | Preserved explicitly as INDETERMINATE in RankedCausalLoopDiagram and propagated across sigmoid, absorbing-zero gLV, and generalized-model ensembles. | Guild-disaggregated BACI grazing exclosure monitoring across wet-marsh and fenland compartments. |
| `gap_short_term_ndvi_proxy_deficiency` | `observational_proxy` | `:observational_proxy` | `:epistemic` | `:high` | 1.2 | Short-term 2-year satellite NDVI greening proxies are strict Blackwell garblings of underlying soil-structure recovery and pulse basin stability. | Makes propagule-seeding-only appear optimal on short-term green-cover KPIs while failing to re-establish the vegetation-soil-water reinforcing loop. | Quantified via ResilienceSideEffectAudit Blackwell deficiency, is_garbling, and resilience EVSI against the active soil-timescale + pulse-stress pilot. | Paired soil-infiltration and perturbation-recovery monitoring replacing passive short-term NDVI dashboards. |

## Conceptual & Normative Commitments (Box 4 Disclosure): Case 18: Logical Dryland & Ranked Wet-Marsh Resilience

- **Model:** Case 18: Logical Dryland & Ranked Wet-Marsh Resilience
- **Commitments:** 9 (`:substantive` = 3, `:representational` = 3,
  `:technical` = 3)
- **Epistemic vs normative split:** data-resolvable = 3, normative
  judgement = 6 (66.7%)
- **Decision consequentiality:** consequential = 9, non-consequential =
  0, unassessed = 0
- **Notes:** Dual Box 4 disclosure documenting every substantive,
  representational, and technical assumption added when lifting
  qualitative logical and ranked CLD models into continuous ODE
  resilience and decision analysis.

### Substantive Commitments (Normative — What Matters)

*Normative and conceptual judgements specifying what ecological
properties, boundaries, and assessment purposes matter; not resolvable
by empirical data alone.*

| ID | Concept | Dimension | Chosen | Alternatives | Justification | Consequential | Data-resolvable | Citations |
|----|----|----|----|----|----|----|----|----|
| `state_interpretation` | `:ecological_state` | `:biological_dimension` | Boolean node state interpreted as :functional_level | :functional_level; :occupancy; :abundance; :process | Logical and signed networks do not uniquely specify whether nodes denote functional levels, thresholded occupancy, literal biomass, or ecosystem processes. | Yes | No | (Wittmann et al. 2009; Krumsiek et al. 2010; Schwieger et al. 2018; Veliz-Cuba et al. 2012) |
| `boundary_assumption` | `:persistence_and_extinction` | `:unit_boundary` | Boundary regime set to :open_immigration | :open_immigration; :closed_survival; :absorbing_lotka_volterra | Target relaxation can regenerate variables from zero when targets are positive, whereas closed-community extinction requires an absorbing zero boundary. | Yes | No | (Wittmann et al. 2009; Krumsiek et al. 2010; Schwieger et al. 2018; Veliz-Cuba et al. 2012) |
| `continuous_resilience_disturbance_weighting` | `:ecological_resilience` | `:assessment_purpose` | Composite functional score H(x) = 0.55 V + 0.25 W + 0.20 S evaluated under both drought-only and compound vegetation-plus-soil shock distributions rho(Delta) | Short-term 2-year observable NDVI greening KPI only; Local asymptotic eigenvalue return rate r_inf alone | Pulse basin stability S_rho depends strongly on the chosen disturbance distribution rho(Delta); calm-regime greening proxies mask slow soil-structure deficits. | Yes | No | (Menck et al. 2013; Ingrisch and Bahn 2018; Arnoldi et al. 2018; Donohue et al. 2016; Rist et al. 2014) |

### Representational Commitments (Operationalisation & Formalisation)

*Mathematical formalisations, weighting schemes, scaling rules, and
utility-curvature choices linking substantive concepts to model
quantities; require explicit disclosure and sensitivity auditing rather
than data collection alone.*

| ID | Concept | Dimension | Chosen | Alternatives | Justification | Consequential | Data-resolvable | Citations |
|----|----|----|----|----|----|----|----|----|
| `continuous_realization_family` | `:logical_to_ode_conversion` | `:scale_representation` | Endpoint-normalized HillCube (Eq. 18) canonical truth-table interpolation (syntax-invariant) | BooleCube; GlassSwitching; NetfluxHill; RecursiveLogistic | Endpoint-normalized Hill inputs preserve exact Boolean corners and trap-space face invariance while adding sigmoidal response steepness. | Yes | No | (Wittmann et al. 2009; Krumsiek et al. 2010; Schwieger et al. 2018; Veliz-Cuba et al. 2012) |
| `ordinal_to_cardinal_rank_realization` | `:ranked_causal_loop_dynamics` | `:element_weighting` | Uniform order-polytope sampling (0 \< \|w_e\| \< \|w_f\| whenever 0 \< \|r_e\| \< \|r_f\|, equal ranks free) paired with explicit INDETERMINATE preservation | Direct cardinal substitution w_e = r_e / 3 (classic FCM); Coercing unranked Grazing -\> Birds links to zero | Stakeholder -3..+3 ranks encode ordinal strength rather than cardinal ratios; preserving INDETERMINATE avoids erasing stakeholder disagreement on bird guild responses. | Yes | No | (Özesmi and Özesmi 2004; Levins 1974; Gaucherel et al. 2021; Baez and Chaudhuri 2025) |
| `syntax_invariance_and_petri_commutation` | `:logical_to_ode_conversion` | `:scale_representation` | Truth-table-canonical BooleCube / NormalizedHillCube verified against complementary-place minterm OpenPetriCospan mass-action commutation | Reaction-clause NetfluxHill compilation (syntax-dependent); Recursive product-of-logistics AST compilation (syntax-dependent) | Boolean-equivalent rewrites of V+ = W & (V \| P) diverge under NetfluxHill and RecursiveLogistic but remain identical under canonical multilinear interpolation and minterm Petri nets. | Yes | No | (Wittmann et al. 2009; Kraeutler et al. 2010; Belgacem 2026; Gaucherel and Pommereau 2019; Baez and Pollard 2017) |

### Technical Commitments (Data-Resolvable Implementation)

*Statistical, computational, and estimation choices conditional on fixed
substantive and representational commitments; resolvable in principle
through empirical data or value-of-information analysis.*

| ID | Concept | Dimension | Chosen | Alternatives | Justification | Consequential | Data-resolvable | Citations |
|----|----|----|----|----|----|----|----|----|
| `timescale_separation` | `:response_dynamics` | `:temporal_frame` | Explicit continuous relaxation timescales / decay rates assigned per variable | Uniform unit timescales; Empirically calibrated perturbation timescales | Logical update ordering determines neither absolute physical time units nor relative timescale separation across ecological compartments. | Yes | Yes | (Wittmann et al. 2009; Krumsiek et al. 2010; Schwieger et al. 2018; Veliz-Cuba et al. 2012) |
| `response_steepness_and_thresholds` | `:regulatory_kinetics` | `:element_weighting` | Explicit numerical steepness, threshold, EC50, or order-polytope weight parameters | Parameter ensemble over admissible steepness/thresholds; Calibrated empirical dose-response curves | Boolean rules leave numerical thresholds, transfer-function gains, and rank-consistent magnitudes underdetermined; empirical fitting or ensemble analysis is required. | Yes | Yes | (Wittmann et al. 2009; Krumsiek et al. 2010; Schwieger et al. 2018; Veliz-Cuba et al. 2012) |
| `discrete_update_semantics_choice` | `:qualitative_reachability` | `:temporal_frame` | Joint audit of unitary asynchronous, fixed-threshold-consistent (Dague 2026), and Most-Permissive (Pauleve 2020) reachability | Synchronous Boolean updates only; Unitary asynchronous updates alone (under-approximating gradual continuous transitions) | Unitary asynchronous dynamics can miss trajectories reachable by gradual threshold crossings, whereas Most-Permissive semantics soundly over-approximates continuous refinements. | Yes | Yes | (Thomas 1991; Paulevé et al. 2020; Dague 2026; Paulevé and Gaucherel 2025) |

## Practical Take-Home for Qualitative-to-Continuous Ecological Modelling

1.  **Test multiple ODE realizations, not a single ad-hoc conversion:**
    Converter choice alone accounts for `17.3%` of total restoration
    outcome variance (`(V, U, C)` Shapley decomposition) and determines
    whether syntax rewrites (`0.0` vs. `0.151–0.213`) or trap-space
    leakage (`0.0` vs. `0.135`) corrupt qualitative invariants.
2.  **Distinguish open-boundary target relaxation from absorbing-zero
    dynamics and discrete FCM stability:** Bounded sigmoids can
    regenerate extirpated marsh species from zero and stay stable when
    discrete FCM iteration blows up (`rho = 1.322`
    vs. `alpha = -0.820`). Always sample ranked `-3..+3` CLDs over the
    order polytope and disclose absorbing-zero assumptions in a Box 4
    `CommitmentLedger`.
3.  **Price kinetic field measurements only where qualitative logic
    leaves actions contested:** From bare degraded drylands, all five
    ODE realizations unanimously favour
    `:phased_soil_and_propagule_restoration` without further sampling;
    near a triage separatrix, however, measuring slow soil recovery
    ($\tau_S$) and moisture thresholds ($k_W$) carries positive ENBS
    (`+1.393`, up to `+5.81` in threshold-sensitive ODEs), whereas
    garbled short-term propagule assays have strictly negative ENBS
    (`-1.500`).

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Arnoldi2018Recovery" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Arnoldi, Jean-François, Azenor Bideault, Michel Loreau, and Bart Haegeman. 2018. “How Ecosystems Recover from Pulse Perturbations: A Theory of Short- to Long-Term Responses.” *Journal of Theoretical Biology* 436: 79–92. <https://doi.org/10.1016/j.jtbi.2017.10.003>.

```@raw html
</div>
```

```@raw html
<div id="ref-Arnoldi2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Arnoldi, Jean-François, Michel Loreau, and Bart Haegeman. 2016. “Resilience, Reactivity and Variability: A Mathematical Comparison of Ecological Stability Measures.” *Journal of Theoretical Biology* 389: 47–59. <https://doi.org/10.1016/j.jtbi.2015.10.012>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ashwin2012Tipping" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ashwin, Peter, Sebastian Wieczorek, Renato Vitolo, and Peter Cox. 2012. “Tipping Points in Open Systems: Bifurcation, Noise-Induced and Rate-Dependent Examples in the Climate System.” *Philosophical Transactions of the Royal Society A: Mathematical, Physical and Engineering Sciences* 370 (1962): 1166–84. <https://doi.org/10.1098/rsta.2011.0306>.

```@raw html
</div>
```

```@raw html
<div id="ref-BaezChaudhuri2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baez, John C., and Adittya Chaudhuri. 2025. *Graphs With Polarities*. <https://doi.org/10.48550/arXiv.2506.23375>.

```@raw html
</div>
```

```@raw html
<div id="ref-BaezPollard2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baez, John C., and Blake S. Pollard. 2017. “A Compositional Framework for Reaction Networks.” *Reviews in Mathematical Physics* 29 (9): 1750028. <https://doi.org/10.1142/S0129055X17500283>.

```@raw html
</div>
```

```@raw html
<div id="ref-Belgacem2026ProductLogistic" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Belgacem, Ismail. 2026. “Logistic Gene Regulatory Networks: A Modeling Framework Beyond Hill Functions.” *Mathematical Biosciences* 401: 109803. <https://doi.org/10.1016/j.mbs.2026.109803>.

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
<div id="ref-Campbell2011PlantPollinatorAssembly" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Campbell, Colin, Suann Yang, Réka Albert, and Katriona Shea. 2011. “A Network Model for Plant–Pollinator Community Assembly.” *Proceedings of the National Academy of Sciences* 108 (1): 197–202. <https://doi.org/10.1073/pnas.1008204108>.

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
<div id="ref-Carpenter2001" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Carpenter, Stephen, Brian Walker, J. Marty Anderies, and Nick Abel. 2001. “From Metaphor to Measurement: Resilience of What to What?” *Ecosystems* 4 (8): 765–81. <https://doi.org/10.1007/s10021-001-0045-9>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dague2026ThresholdConstraints" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dague, Philippe. 2026. “A Semantics for Boolean Networks Consistent with Regulatory Threshold Constraints.” *Journal of Theoretical Biology* 624: 112377. <https://doi.org/10.1016/j.jtbi.2026.112377>.

```@raw html
</div>
```

```@raw html
<div id="ref-Donohue2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Donohue, Ian, Helmut Hillebrand, José M. Montoya, et al. 2016. “Navigating the Complexity of Ecological Stability.” *Ecology Letters* 19 (9): 1172–85. <https://doi.org/10.1111/ele.12648>.

```@raw html
</div>
```

```@raw html
<div id="ref-FatemiNasrollahi2023CascadingExtinctions"
class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fatemi Nasrollahi, Fatemeh Sadat, Colin Campbell, and Réka Albert. 2023. “Predicting Cascading Extinctions and Efficient Restoration Strategies in Plant–Pollinator Networks via Generalized Positive Feedback Loops.” *Scientific Reports* 13 (1): 902. <https://doi.org/10.1038/s41598-023-27525-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gaucherel2021ConservationDiscreteEvents" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gaucherel, Cédric, C. Carpentier, I. R. Geijzendorffer, C. Noûs, and Franck Pommereau. 2021. “Discrete-Event Models for Conservation Assessment of Integrated Ecosystems.” *Ecological Informatics* 61: 101205. <https://doi.org/10.1016/j.ecoinf.2020.101205>.

```@raw html
</div>
```

```@raw html
<div id="ref-GaucherelPommereau2019IntegratedEcosystem"
class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gaucherel, Cédric, and Franck Pommereau. 2019. “Using Discrete Systems to Exhaustively Characterize the Dynamics of an Integrated Ecosystem.” *Methods in Ecology and Evolution* 10 (9): 1615–27. <https://doi.org/10.1111/2041-210X.13242>.

```@raw html
</div>
```

```@raw html
<div id="ref-GlassKauffman1973" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Glass, Leon, and Stuart A. Kauffman. 1973. “The Logical Analysis of Continuous, Non-Linear Biochemical Control Networks.” *Journal of Theoretical Biology* 39 (1): 103–29. <https://doi.org/10.1016/0022-5193(73)90208-7>.

```@raw html
</div>
```

```@raw html
<div id="ref-GouzeSari2002" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gouzé, Jean-Luc, and Tewfik Sari. 2002. “A Class of Piecewise Linear Differential Equations Arising in Biological Models.” *Dynamical Systems* 17 (4): 299–316. <https://doi.org/10.1080/1468936021000041681>.

```@raw html
</div>
```

```@raw html
<div id="ref-GrossFeudel2006GeneralizedModels" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gross, Thilo, and Ulrike Feudel. 2006. “Generalized Models as a Universal Approach to the Analysis of Nonlinear Dynamical Systems.” *Physical Review E* 73 (1): 016205. <https://doi.org/10.1103/PhysRevE.73.016205>.

```@raw html
</div>
```

```@raw html
<div id="ref-IngrischBahn2018Resilience" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ingrisch, Johannes, and Michael Bahn. 2018. “Towards a Comparable Quantification of Resilience.” *Trends in Ecology & Evolution* 33 (4): 251–59. <https://doi.org/10.1016/j.tree.2018.01.013>.

```@raw html
</div>
```

```@raw html
<div id="ref-KnightLloydPenn2014FCMFixedPoints" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Knight, Christopher J. K., David J. B. Lloyd, and Alexandra S. Penn. 2014. “Linear and Sigmoidal Fuzzy Cognitive Maps: An Analysis of Fixed Points.” *Applied Soft Computing* 15: 193–202. <https://doi.org/10.1016/j.asoc.2013.10.030>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kraeutler2010NormalizedHill" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kraeutler, Matthew J., Anthony R. Soltis, and Jeffrey J. Saucerman. 2010. “Modeling Cardiac $\beta$-Adrenergic Signaling with Normalized-Hill Differential Equations: Comparison with a Biochemical Model.” *BMC Systems Biology* 4: 157. <https://doi.org/10.1186/1752-0509-4-157>.

```@raw html
</div>
```

```@raw html
<div id="ref-Krumsiek2010Odefy" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Krumsiek, Jan, Sebastian Pölsterl, Dominik M. Wittmann, and Fabian J. Theis. 2010. “Odefy—from Discrete to Continuous Models.” *BMC Bioinformatics* 11: 233. <https://doi.org/10.1186/1471-2105-11-233>.

```@raw html
</div>
```

```@raw html
<div id="ref-Levins1974QualitativeAnalysis" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Levins, Richard. 1974. “Discussion Paper: The Qualitative Analysis of Partially Specified Systems.” *Annals of the New York Academy of Sciences* 231 (1): 123–38. <https://doi.org/10.1111/j.1749-6632.1974.tb20562.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Menck2013BasinStability" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Menck, Peter J., Jobst Heitzig, Norbert Marwan, and Jürgen Kurths. 2013. “How Basin Stability Complements the Linear-Stability Paradigm.” *Nature Physics* 9 (2): 89–92. <https://doi.org/10.1038/nphys2516>.

```@raw html
</div>
```

```@raw html
<div id="ref-NeubertCaswell1997" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Neubert, Michael G., and Hal Caswell. 1997. “Alternatives to Resilience for Measuring the Responses of Ecological Systems to Perturbations.” *Ecology* 78 (3): 653–65. [https://doi.org/10.1890/0012-9658(1997)078\[0653:ATRFMT\]2.0.CO;2](https://doi.org/10.1890/0012-9658(1997)078[0653:ATRFMT]2.0.CO;2).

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
<div id="ref-OzesmiOzesmi2004EcologicalFCM" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Özesmi, Uygar, and Stacy L. Özesmi. 2004. “Ecological Models Based on People’s Knowledge: A Multi-Step Fuzzy Cognitive Mapping Approach.” *Ecological Modelling* 176 (1–2): 43–64. <https://doi.org/10.1016/j.ecolmodel.2003.10.027>.

```@raw html
</div>
```

```@raw html
<div id="ref-PauleveGaucherel2025EcologicalBooleanInference"
class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Paulevé, Loïc, and Cédric Gaucherel. 2025. “Inference of Ecological Networks and Possibilistic Dynamics Based on Boolean Networks from Observations and Prior Knowledge.” *Methods in Ecology and Evolution* 16 (8): 1851–67. <https://doi.org/10.1111/2041-210X.70090>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pauleve2020Reconciling" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Paulevé, Loïc, Juri Kolčák, Thomas Chatain, and Stefan Haar. 2020. “Reconciling Qualitative, Abstract, and Scalable Modeling of Biological Networks.” *Nature Communications* 11 (1): 4256. <https://doi.org/10.1038/s41467-020-18112-5>.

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
<div id="ref-Runge2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Runge, Michael C., Sarah J. Converse, and James E. Lyons. 2011. “Which Uncertainty? Using Expert Elicitation and Expected Value of Information to Design an Adaptive Program.” *Biological Conservation* 144 (4): 1214–23. <https://doi.org/10.1016/j.biocon.2010.12.020>.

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
<div id="ref-Schwieger2018TrapSpaces" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Schwieger, Robert, Heike Siebert, and Susanna Röblitz. 2018. “Correspondence of Trap Spaces in Different Models of Bioregulatory Networks.” *SIAM Journal on Applied Dynamical Systems* 17 (2): 1742–65. <https://doi.org/10.1137/17M1155302>.

```@raw html
</div>
```

```@raw html
<div id="ref-Thomas1991AsynchronousAutomata" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Thomas, René. 1991. “Regulatory Networks Seen as Asynchronous Automata: A Logical Description.” *Journal of Theoretical Biology* 153 (1): 1–23. <https://doi.org/10.1016/S0022-5193(05)80350-9>.

```@raw html
</div>
```

```@raw html
<div id="ref-VelizCuba2012SteadyStates" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Veliz-Cuba, Alan, Joseph Arthur, Laura Hochstetler, Victoria Klomps, and Erikka Korpi. 2012. “On the Relationship of Steady States of Continuous and Discrete Models Arising from Biology.” *Bulletin of Mathematical Biology* 74 (12): 2779–92. <https://doi.org/10.1007/s11538-012-9778-1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Wittmann2009TransformingBoolean" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Wittmann, Dominik M., Jan Krumsiek, Julio Saez-Rodriguez, Douglas A. Lauffenburger, Steffen Klamt, and Fabian J. Theis. 2009. “Transforming Boolean Models to Continuous Models: Methodology and Application to T-Cell Receptor Signaling.” *BMC Systems Biology* 3: 98. <https://doi.org/10.1186/1752-0509-3-98>.

```@raw html
</div>
```

```@raw html
</div>
```
