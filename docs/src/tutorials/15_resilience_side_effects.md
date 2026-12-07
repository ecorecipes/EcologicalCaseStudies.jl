# Observable Outcomes vs. Latent Resilience Side-Effects in Accelerated Adaptation
Simon Frost

- [Ecological Context & The Observability
  Dilemma](#ecological-context--the-observability-dilemma)
- [Evidence Base & Parameter
  Provenance](#evidence-base--parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Stage 1: Plural Latent Resilience Under Identical Observable
    Gains](#stage-1-plural-latent-resilience-under-identical-observable-gains)
  - [Stage 2: Imperfect Observability & Blackwell Deficiency of
    Resilience
    Proxies](#stage-2-imperfect-observability--blackwell-deficiency-of-resilience-proxies)
  - [Stage 3: Probabilistic Guardrails & The Shadow Cost of
    Resilience](#stage-3-probabilistic-guardrails--the-shadow-cost-of-resilience)
  - [Stage 4: Scenario Discovery (`prim_boxes`) & Cross-Programme ARIA
    Synthesis](#stage-4-scenario-discovery-prim_boxes--cross-programme-aria-synthesis)
- [Explicit Knowledge Gaps & Research
  Priorities](#explicit-knowledge-gaps--research-priorities)
- [Practical Take-Home for Accelerated
  Adaptation](#practical-take-home-for-accelerated-adaptation)
- [References](#references)

## Ecological Context & The Observability Dilemma

A central ambition of accelerated-adaptation programmes is to make
managed ecological systems **more resilient** to rapid climate, disease,
and land-use change. In practice, however, framing resilience directly
as a utility or regret term in standard decision analysis confronts
three hard structural limitations:

1.  **Resilience is latent, not directly observable.** Managers can
    measure short-term standing biomass, crop pollination, survival
    counts, canopy cover, or dune crest height, but they cannot read a
    Freidlin–Wentzell potential barrier height $\Delta V$ (Scheffer et
    al. 2001, 2015), a Jacobian reactivity $\nu_0$ (Neubert and Caswell
    1997; Arnoldi et al. 2016), or an effective evolutionary-rescue
    velocity $v_c$ (Bürger and Lynch 1995) straight off a field plot.
2.  **Resilience is plural (*“of what, to what?”*).** Following
    Carpenter et al. (2001) and Donohue et
    al. (2016), distinct operational facets of stability —
    asymptotic engineering return rate, transient amplification, basin
    depth to fold collapse, structural stability, and standing genetic
    adaptive capacity — do not move in lockstep. An intervention that
    improves one measurable outcome, or even one local stability metric,
    can silently erode another.
3.  **Optimising measurable proxies creates *coerced resilience* and
    hidden side-effects.** In what Holling and Meffe (1996) termed the
    *command-and-control pathology* and Rist et al. (2014) formalised as
    **coerced resilience**, intensive inputs, narrow trait engineering,
    or single-stock supplementation raise short-term measurable output
    while masking gradual loss of underlying basin depth, non-normal
    community stability, or effective population size $N_e$ (Ryman and
    Laikre 1991). Meanwhile, passive early-warning signals (rolling
    variance and lag-1 autocorrelation; Dakos et al. (2012)) suffer
    severe detection limits and false reassurance under realistic field
    observation noise (Boettiger and Hastings 2012; Burthe et al. 2016).

Rather than inventing an indefensible scalar exchange rate between
measurable output and unobservable resilience, this synthesis case study
operationalises **four complementary decision-theoretic responses**
across `EcologicalCaseStudies.jl` (via `ResilienceSideEffectAudit`),
`DynamicalResilience.jl`, `ResilienceCore.jl`,
`EffectivePopulationSize.jl`, and `DecisionAnalysis.jl`:

- **Mechanistic separation** of the observable outcome matrix
  $Q_{\text{obs}}(a, \theta)$ from plural latent resilience axes
  $R_k(a, \theta)$ evaluated through
  `EcologicalInterfaces.evaluate_resilience`;
- **Probabilistic Safe Minimum Standards (guardrails)** (Bishop 1978;
  Rockafellar and Uryasev 2000) via
  `DecisionAnalysis.constrained_policy_model`, maximising measurable
  expected outcome subject to chance constraints
  $P_p(R_k(a, \theta) \ge \tau_k) \ge 1 - \alpha$ and reporting the
  exact **shadow cost of resilience**;
- **Proxy observability audits** using `DecisionAnalysis.deficiency`,
  `is_garbling`, `evsi`, and `value_of_waiting` (Runge et al. 2011;
  Canessa et al. 2015) to distinguish weak passive proxies from targeted
  perturbation stress tests; and
- **Deep-uncertainty screening** via `CredalSet`, Ben-Haim
  `info_gap_robustness` (Ben-Haim 2006; Regan et al. 2005), and
  continuous `SampleBelief` + `prim_boxes` Scenario Discovery to isolate
  parameter regimes where optimising measurable outcomes induces latent
  collapse.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = resilience_side_effects_spec()
res = run_resilience_side_effects(; seed = 2026)
prov = verify_provenance(spec)
aud = res.stages.resilience_audit

md_table(
    ["Audit field", "Value"],
    [
        ["Case study ID", spec.id],
        ["Naive observable-optimal action", aud.naive_action],
        ["Guardrailed recommended action", res.recommended_action],
        ["Divergence class", aud.divergence_class],
        ["Guardrails breached by naive choice", join(["`$g`" for g in aud.naive_violates_guardrails], ", ")],
        ["Axes eroded below baseline", join(["`$g`" for g in aud.naive_degrades_baseline], ", ")],
        ["Shadow cost of resilience (mixed / pure)", "$(round(aud.shadow_cost_mixed; digits = 2)) / $(round(aud.shadow_cost_pure; digits = 2))"],
        ["Total literature parameters", prov.n_parameters],
        [
            "Empirical / meta-analysis / proxy / elicitation / gap",
            "$(prov.grade_counts[:empirical]) / $(prov.grade_counts[:meta_analysis]) / $(prov.grade_counts[:proxy_taxon]) / $(prov.grade_counts[:expert_elicitation]) / $(prov.grade_counts[:knowledge_gap])",
        ],
        ["Explicit knowledge gaps", prov.n_gaps],
    ]
)
```

| Audit field | Value |
|:---|---:|
| Case study ID | `resilience_side_effects` |
| Naive observable-optimal action | `narrow_trait_engineering` |
| Guardrailed recommended action | `guardrailed_adaptation` |
| Divergence class | `active_erosion` |
| Guardrails breached by naive choice | `basin_stability_barrier`, `transient_reactivity_margin`, `evolutionary_rescue_margin` |
| Axes eroded below baseline | `basin_stability_barrier`, `transient_reactivity_margin`, `evolutionary_rescue_margin` |
| Shadow cost of resilience (mixed / pure) | 10.5 / 13.13 |
| Total literature parameters | 14 |
| Empirical / meta-analysis / proxy / elicitation / gap | 2 / 4 / 2 / 2 / 4 |
| Explicit knowledge gaps | 5 |

## Evidence Base & Parameter Provenance

Every parameter entering Case Study 15 carries an explicit provenance
grade and verified primary-literature citations in
`vignettes/references.bib`. Four genuinely unmeasured cross-programme
parameters (`:coerced_barrier_erosion_factor`,
`:nonnormal_coupling_asymmetry`, `:latent_shock_amplitude`, and
`:proxy_gaming_attenuation`) are flagged as `:knowledge_gap`, paired
with formal `KnowledgeGap` records, and propagated through both discrete
state uncertainty and continuous Monte Carlo Scenario Discovery.

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Empirical consistency of passive early-warning indicators before nonlinear change** (`ews_empirical_detection_rate`) | 0.42 \[0.2, 0.65\] | dimensionless | `:empirical` | `:epistemic` | Long-term ecological time series across 125 UK/freshwater/marine datasets (Burthe2016) — Passive rolling variance and lag-1 autocorrelation show inconsistent pre-transition detection under realistic observation noise and short monitoring windows. | (Burthe et al. 2016; Boettiger and Hastings 2012; Dakos et al. 2012) |
| **Fractional reduction in latent potential barrier under intensive input/trait coercion** (`coerced_barrier_erosion_factor`) | 0.48 \[0.2, 0.78\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured cross-intervention field parameter (conceptually grounded in Rist2014 coerced resilience) — Quantifies how much an intervention that raises nominal standing equilibrium narrows the Freidlin-Wentzell basin of attraction to novel shocks. | (Rist et al. 2014; Holling and Meffe 1996; Scheffer et al. 2001) |
| **Nominal increase in asymptotic local return rate under tight trait/input control** (`asymptotic_return_boost`) | 0.35 \[0.1, 0.65\] | yr^-1 | `:meta_analysis` | `:epistemic` | Mathematical and empirical synthesis of multidimensional ecological stability — Tightening local feedback around a target state speeds asymptotic recovery from tiny perturbations while potentially altering transient amplification. | (Arnoldi et al. 2016; Donohue et al. 2016; Carpenter et al. 2001) |
| **Asymmetric off-diagonal feedback strength driving positive transient reactivity** (`nonnormal_coupling_asymmetry`) | 1.85 \[0.6, 3.2\] | yr^-1 | `:knowledge_gap` | `:epistemic` | Unmeasured asymmetric trophic/stressor coupling under novel accelerated-adaptation deployments — Large non-normal off-diagonal coupling produces positive reactivity (nu_0 \> 0) and transient amplification even when asymptotic resilience -Re(lambda_1) increases. | (Neubert and Caswell 1997; Arnoldi et al. 2016) |
| **Captive/engineered broodstock contribution fraction (x) in supplementation** (`ryman_laikre_captive_fraction`) | 0.45 \[0.1, 0.75\] | dimensionless | `:empirical` | `:epistemic` | Supportive breeding and hatchery-wild supplementation systems (RymanLaikre1991) — High contribution from a narrow donor cohort raises short-term observable census recruitment while depressing total effective population size N_e. | (Ryman and Laikre 1991) |
| **Effective-to-census ratio of narrow engineered/selected donor cohort (N_ec / N_ew)** (`donor_ne_ratio`) | 0.08 \[0.02, 0.35\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy domain: salmonid and forest-tree supportive breeding programmes — Small founder or clonal donor pools induce acute Ryman-Laikre dilution and narrow standing additive genetic variance V_A. | (Ryman and Laikre 1991; Bürger and Lynch 1995) |
| **Background environmental shift speed in phenotypic standard deviations per generation** (`environmental_warming_speed`) | 0.11 \[0.05, 0.25\] | SD gen^-1 | `:meta_analysis` | `:epistemic` | Quantitative-genetic evolutionary rescue synthesis under directional change — Sets the critical evolutionary-rescue threshold v_c below which genetic-variance erosion triggers delayed collapse. | (Bürger and Lynch 1995) |
| **Process-noise and novel-shock standard deviation sigma testing basin escape** (`latent_shock_amplitude`) | 0.085 \[0.035, 0.16\] | state-units yr^-1/2 | `:knowledge_gap` | `:epistemic` | Unmeasured tail amplitude of compound novel climate/pathogen disturbances — Governs Kramers escape rate and whether shallow coerced basins survive multi-decadal extreme events. | (Scheffer et al. 2001, 2015; Carpenter et al. 2001) |
| **Chance-constraint confidence level (1 - alpha) on latent resilience guardrails** (`safe_minimum_standard_prob`) | 0.8 \[0.5, 0.95\] | dimensionless | `:expert_elicitation` | `:epistemic` | Safe Minimum Standard conservation decision rule (Bishop1978) — Avoids forcing latent resilience into scalar utility by bounding the probability of breaching ecological safety thresholds. | (Bishop 1978; Rockafellar and Uryasev 2000) |
| **Field observation noise standard deviation masking critical slowing down** (`ews_observation_noise_sd`) | 0.045 \[0.01, 0.12\] | state-units | `:proxy_taxon` | `:epistemic` | Proxy domain: ecological monitoring series with sampling and measurement error — Observation noise attenuates lag-1 autocorrelation and inflates false-reassurance rates in passive EWS monitoring. | (Boettiger and Hastings 2012; Burthe et al. 2016; Scheffer et al. 2015) |
| **Diagnostic accuracy of contained mesocosm pulse-stress + genomic N_e assay** (`stress_test_accuracy`) | 0.88 \[0.72, 0.96\] | dimensionless | `:meta_analysis` | `:epistemic` | Structured adaptive-management and perturbation-experiment literature — Active experimental perturbation directly probes return rate, reactivity, and genomic N_e rather than waiting for passive tipping. | (Runge et al. 2011; Canessa et al. 2015; Scheffer et al. 2015) |
| **Observable outcome discount from delaying full deployment to run active stress tests** (`stress_test_delay_penalty`) | 2.2 \[0.5, 10.0\] | utility-points | `:expert_elicitation` | `:epistemic` | Programme-level Value of Waiting and adaptive staging trade-off — Foregone short-term measurable benefit during a contained pre-deployment resilience trial. | (Runge et al. 2011; Canessa et al. 2015) |
| **Info-gap uncertainty horizon around the mechanistic latent-resilience model** (`latent_model_misspecification_radius`) | 0.25 \[0.05, 0.5\] | dimensionless | `:meta_analysis` | `:epistemic` | Info-gap conservation decision robustness synthesis — Accounts for structural uncertainty in the mechanistic model used to infer unobservable resilience. | (Ben-Haim 2006; Regan et al. 2005) |
| **Attenuation of passive proxy informativeness under Goodhart target pressure** (`proxy_gaming_attenuation`) | 0.55 \[0.15, 0.9\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured institutional feedback between measurable KPIs and hidden stability loss — Measures how strongly optimising a measurable KPI decouples that metric from underlying latent basin depth. | (Holling and Meffe 1996; Rist et al. 2014; Donohue et al. 2016) |

## Multi-Package Mechanistic Analysis

### Stage 1: Plural Latent Resilience Under Identical Observable Gains

Stage 1 evaluates five management strategies (`:no_intervention`,
`:yield_intensification`, `:narrow_trait_engineering`,
`:guardrailed_adaptation`, and `:portfolio_adaptive_probing`) across
three independent dynamical models:

1.  **Bistable fold-bifurcation potential landscapes
    (`DynamicalResilience.potential_1d`):** Under intensive coercion
    (`:yield_intensification` and `:narrow_trait_engineering`), nominal
    carrying capacity rises, pushing the observable equilibrium standing
    stock $x^*$ **upward** (`0.700` under `:no_intervention` to `0.924`
    under `:narrow_trait_engineering`). Simultaneously, nonlinear
    extraction/trait lock-in pulls the unstable saddle upward (`0.222`
    to `0.547`), collapsing the Freidlin–Wentzell escape barrier
    $\Delta V$ by **71%** (`0.0141` to `0.0041`). By contrast,
    `:guardrailed_adaptation` accepts a slightly lower standing stock
    (`0.891`) while more than tripling the barrier (`0.0473`, over
    $11\times$ deeper than coerced engineering).
2.  **Asymptotic return rate versus transient reactivity
    (`ResilienceCore.ContinuousJacobian`):** Tight single-axis control
    in `:narrow_trait_engineering` genuinely *increases* asymptotic
    local resilience $-\operatorname{Re}(\lambda_1)$ (`0.448` to
    `0.549`), yet asymmetric off-diagonal community feedback flips
    transient reactivity $\nu_0$ from negative (`-0.240`) to strongly
    positive (`+0.365`), amplifying short-term perturbations to
    $1.263\times$ initial size (`max_amplification`) before decay begins
    (Neubert and Caswell 1997; Arnoldi et al. 2016).
    `:guardrailed_adaptation` maintains strongly negative reactivity
    (`-0.515`, `max_amplification = 1.000`).
3.  **Supportive-breeding genetic dilution
    (`EffectivePopulationSize.RymanLaikreEffectiveSize` +
    `EcoEvoMovingOptimumModel`):** Relying on a narrow engineered or
    hatchery donor cohort (`donor_ne_ratio = 0.08`,
    `captive_fraction = 0.45`) depresses total effective size from
    `250.0` to `88.2` (`RymanLaikreEffectiveSize`), dropping the
    Bürger–Lynch critical evolutionary-rescue speed $v_c$
    (`0.038 SD/gen`) far below the background environmental-change speed
    (`0.110 SD/gen`). Diverse guardrailed broodstock maintains
    $N_e = 379.6$ and $v_c = 0.152 > 0.110\text{ SD/gen}$.

``` julia
dyn = res.stages.dynamics
actions = aud.actions
stage1_rows = [
    [
        a,
        dyn.pot_by_action[a].x_star,
        dyn.pot_by_action[a].barrier,
        dyn.comm_by_action[a].asymptotic_resilience,
        dyn.comm_by_action[a].reactivity,
        dyn.comm_by_action[a].max_amplification,
        dyn.evo_margin_by_action[a],
    ] for a in actions
]

md_table(
    [
        "Strategy",
        "Observable eq. x*",
        "Potential barrier dV",
        "Asymptotic -Re(l1)",
        "Reactivity nu_0",
        "Max amplification",
        "Evo-rescue margin (v_c - v)",
    ],
    stage1_rows;
    digits = 4
)
```

| Strategy | Observable eq. x\* | Potential barrier dV | Asymptotic -Re(l1) | Reactivity nu_0 | Max amplification | Evo-rescue margin (v_c - v) |
|:---|---:|---:|---:|---:|---:|---:|
| `no_intervention` | 0.7004 | 0.0141 | 0.4475 | -0.2399 | 1.0 | -0.0025 |
| `yield_intensification` | 0.8944 | 0.005 | 0.4815 | 0.319 | 1.2466 | -0.0186 |
| `narrow_trait_engineering` | 0.9242 | 0.0041 | 0.5486 | 0.3652 | 1.2625 | -0.0721 |
| `guardrailed_adaptation` | 0.8913 | 0.0473 | 0.7192 | -0.5153 | 1.0 | 0.0417 |
| `portfolio_adaptive_probing` | 0.862 | 0.042 | 0.7064 | -0.5376 | 1.0 | 0.0585 |

``` julia
p_pot = plot(;
    xlabel = "Observable state x (standing biomass / cover)",
    ylabel = "Shifted potential V(x) - V(x*)",
    title = "Coerced Potential-Barrier Erosion",
    xlims = (0.0, 1.3),
    ylims = (-0.012, 0.062),
    legend = :topright,
    legendfontsize = 8
)
for (a, name, col, ls) in [
        (:no_intervention, "No intervention", :gray40, :dash),
        (:narrow_trait_engineering, "Narrow engineering", :firebrick, :solid),
        (:guardrailed_adaptation, "Guardrailed adapt.", :navy, :solid),
    ]
    pa = dyn.pot_by_action[a]
    xs = pa.pot.x
    vs = pa.pot.U
    idx_star = argmin(abs.(xs .- pa.x_star))
    v_shift = vs .- vs[idx_star]
    lbl = "$(name) (x*=$(round(pa.x_star; digits = 2)), dV=$(round(pa.barrier; digits = 3)))"
    plot!(p_pot, xs, v_shift; label = lbl, color = col, linestyle = ls, linewidth = 2.2)
    scatter!(p_pot, [pa.x_star], [0.0]; color = col, markersize = 5, label = "")
end
hline!(p_pot, [0.0]; color = :black, linestyle = :dot, linewidth = 0.8, label = "")

p_env = plot(;
    xlabel = "Time after perturbation (yr)",
    ylabel = "Amplification envelope ||exp(J t)||_2",
    title = "Asymptotic Speed vs. Transient Reactivity",
    ylims = (0.0, 1.85),
    legend = :topright,
    legendfontsize = 8
)
for (a, name, col, ls) in [
        (:no_intervention, "No intervention", :gray40, :dash),
        (:narrow_trait_engineering, "Narrow engineering", :firebrick, :solid),
        (:yield_intensification, "Yield intensification", :darkorange, :dashdot),
        (:guardrailed_adaptation, "Guardrailed adapt.", :navy, :solid),
    ]
    ca = dyn.comm_by_action[a]
    r_str = ca.reactivity >= 0 ? "+$(round(ca.reactivity; digits = 2))" : "$(round(ca.reactivity; digits = 2))"
    lbl = "$(name) (-Re=$(round(ca.asymptotic_resilience; digits = 2)), nu0=$(r_str))"
    plot!(p_env, ca.t_grid, ca.envelope; label = lbl, color = col, linestyle = ls, linewidth = 2.2)
end
hline!(p_env, [1.0]; color = :black, linestyle = :dot, linewidth = 0.9, label = "Reactivity threshold (1.0)")

png_figure(plot(p_pot, p_env; layout = (1, 2), size = (980, 400), margin = 5Plots.mm))
```

```@raw html
<div id="fig-coerced-potential-and-reactivity">
```

![](15_resilience_side_effects_files/figure-commonmark/fig-coerced-potential-and-reactivity-output-1.png)

Figure 1: Left: Exact 1D potential landscapes V(x) shifted so V(x*) = 0
at each high equilibrium (DynamicalResilience.potential_1d). Narrow
trait engineering raises the observable equilibrium standing stock x*
from 0.700 to 0.924 while collapsing the Freidlin–Wentzell escape
barrier by 71% (0.0141 to 0.0041), whereas guardrailed adaptation
deepens the basin to 0.0473. Right: Transient amplification envelopes
\|\|exp(Jt)\|\|\_2 (ResilienceCore.amplification_envelope), showing how
narrow trait engineering improves asymptotic return rate yet induces a
transient amplification spike (1.263x) via positive reactivity.

```@raw html
</div>
```

### Stage 2: Imperfect Observability & Blackwell Deficiency of Resilience Proxies

If resilience cannot be observed directly, can managers simply watch
measurable proxies — short-term yield KPIs or passive rolling
early-warning statistics — and intervene when those slip? Stage 2 tests
this directly by comparing four `DecisionAnalysis.Experiment` channels
over the 8 latent resilience states
(`basin_erosion x reactivity_regime x genetic_variance`):

1.  `:observable_yield_only` (monitoring short-term measurable output
    alone, subject to proxy attenuation),
2.  `:passive_ews_monitoring` (rolling variance / lag-1 autocorrelation
    calibrated to empirical field consistency; Burthe et al. (2016);
    Boettiger and Hastings (2012)),
3.  `:genetic_ne_panel` (genomic $N_e$ / $V_A$ assay — sharp on genetic
    erosion, blind to physical fold thinning), and
4.  `:pulse_stress_and_genomics` (active mesocosm pulse-perturbation
    stress test + genomic $N_e$ panel).

``` julia
obs = res.stages.observability
grd = res.stages.guardrails
evsi_collapse_map = Dict(
    :observable_yield_only => grd.evsi_yield_collapse,
    :passive_ews_monitoring => grd.evsi_ews_collapse,
    :genetic_ne_panel => grd.evsi_genomic_collapse,
    :pulse_stress_and_genomics => grd.evsi_stress_collapse,
)
proxy_rows = [
    [
        pc.name,
        pc.blackwell_deficiency,
        pc.is_garbling_of_reference,
        pc.evsi_observable,
        evsi_collapse_map[pc.name],
        pc.deficiency_loss_bound,
    ] for pc in aud.proxy_channels
]

md_table(
    [
        "Monitoring channel",
        "Blackwell deficiency d",
        "Garbling of ref.",
        "EVSI (observable)",
        "EVSI (collapse risk)",
        "Deficiency bound (basin)",
    ],
    proxy_rows;
    digits = 4
)
```

| Monitoring channel | Blackwell deficiency d | Garbling of ref. | EVSI (observable) | EVSI (collapse risk) | Deficiency bound (basin) |
|:---|---:|---:|---:|---:|---:|
| `observable_yield_only` | 0.7375 | yes | 0.0 | 0.0 | 0.0345 |
| `passive_ews_monitoring` | 0.7185 | yes | 0.0 | 0.0 | 0.0336 |
| `genetic_ne_panel` | 0.6687 | yes | 0.0 | 0.0 | 0.0313 |
| `pulse_stress_and_genomics` | 0.0 | yes | 0.0 | 0.2945 | 0.0 |

All three passive or single-axis monitoring streams are strict Blackwell
garblings of the combined pulse-stress + genomic stress test
(`is_garbling = true`; the reference itself trivially satisfies
$\delta = 0$), carrying large Le Cam deficiencies (`0.738` for yield
KPIs, `0.719` for passive EWS, and `0.669` for genetics alone) and
**zero** decision-changing EVSI (`0.000`) on the multi-hazard collapse
problem because none resolves all three orthogonal latent hazards
simultaneously. Only the combined experimental pulse-stress and genomic
assay attains positive collapse-avoidance EVSI (`0.295`, capturing
`34.8%` of `EVPI = 0.846`).

``` julia
p_ts = plot(
    obs.t_ews, obs.x_coerced_true;
    label = "Latent state x(t) (coerced)",
    color = :firebrick,
    linewidth = 2.2,
    xlabel = "Monitoring step",
    ylabel = "State / observed index",
    title = "Observation Noise Masks Coerced Erosion",
    ylims = (0.76, 1.56),
    legend = :bottomleft,
    legendfontsize = 8
)
plot!(
    p_ts, obs.t_ews, obs.x_coerced_obs;
    label = "Noisy field obs (tau_AC1 = $(round(obs.ews_coerced_noisy.tau_ac1; digits = 2)))",
    color = :darkorange,
    alpha = 0.72,
    linewidth = 1.4
)
plot!(
    p_ts, obs.t_ews, obs.x_guard_true;
    label = "Guardrailed latent state",
    color = :navy,
    linestyle = :dash,
    linewidth = 2.0
)

p_names = ["Yield KPI\nonly", "Passive\nEWS", "Genomic\nNe only", "Pulse-stress\n+ Genomics"]
defs = [pc.blackwell_deficiency for pc in aud.proxy_channels]
evsis = [evsi_collapse_map[pc.name] for pc in aud.proxy_channels]
x_pos = 1:4

p_def = bar(
    x_pos .- 0.18, defs;
    bar_width = 0.34,
    label = "Blackwell deficiency d (lower = better)",
    color = :firebrick,
    alpha = 0.85,
    xticks = (x_pos, p_names),
    ylabel = "Deficiency / EVSI",
    title = "Proxy Deficiency vs. Collapse EVSI",
    ylims = (0.0, 0.98),
    legend = :topright,
    legendfontsize = 8
)
bar!(
    p_def, x_pos .+ 0.18, evsis;
    bar_width = 0.34,
    label = "Collapse-avoidance EVSI (higher = better)",
    color = :teal,
    alpha = 0.9
)

png_figure(plot(p_ts, p_def; layout = (1, 2), size = (980, 400), margin = 5Plots.mm))
```

```@raw html
<div id="fig-proxy-observability-deficiency">
```

![](15_resilience_side_effects_files/figure-commonmark/fig-proxy-observability-deficiency-output-1.png)

Figure 2: Left: Simulated stressor-ramp trajectory of the coerced
narrow-engineering system comparing the latent clean state against a
noisy field observation stream (sigma_obs = 0.045), illustrating why
observation noise attenuates passive rolling early-warning indicators
(tau_ac1 drops from -0.007 clean to -0.538 noisy). Right: Blackwell
deficiency delta(proxy, reference) and collapse-avoidance EVSI across
the four monitoring channels, separating passive garblings from active
pulse-stress + genomic testing.

```@raw html
</div>
```

### Stage 3: Probabilistic Guardrails & The Shadow Cost of Resilience

Instead of forcing unobservable resilience into a scalar utility
function, `audit_resilience_side_effects` leaves the objective strictly
in **measurable 5-year outcome units** (`Q_obs`) and enforces
Bishop-style **probabilistic Safe Minimum Standards** (Bishop 1978)
across all three latent resilience axes via
`DecisionAnalysis.constrained_policy_model`:

- $P_p(\text{basin barrier} \ge 0.85\,\Delta V_{\text{base}}) \ge 1 - \alpha$,
- $P_p(-\nu_0 \ge -0.25) \ge 1 - \alpha$,
- $P_p(v_c - v \ge 0.0) \ge 1 - \alpha$.

| Action | E\[measurable_5yr_outcome\] | E\[basin_stability_barrier\] | P(basin_stability_barrier \>= 0.012) | E\[transient_reactivity_margin\] | P(transient_reactivity_margin \>= -0.25) | E\[evolutionary_rescue_margin\] | P(evolutionary_rescue_margin \>= 0.0) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| `no_intervention` | 49.752 | 0.013 | 1.0 | 0.21 | 1.0 | -0.007 | 0.502 (breach) | 0.0 |
| `yield_intensification` (Pareto) | 80.64 | 0.004 | 0.0 (breach) | -0.567 | 0.337 (breach) | -0.038 | 0.0 (breach) | 0.0 |
| `narrow_trait_engineering` (naive, Pareto) | 90.26 | 0.003 | 0.0 (breach) | -0.65 | 0.337 (breach) | -0.077 | 0.0 (breach) | 0.2 |
| `guardrailed_adaptation` (guardrailed-pure, Pareto) | 77.13 | 0.047 | 1.0 | 0.478 | 1.0 | 0.039 | 1.0 | 0.8 |
| `portfolio_adaptive_probing` (Pareto) | 72.938 | 0.043 | 1.0 | 0.513 | 1.0 | 0.057 | 1.0 | 0.0 |

Naive `MaxExpectedUtility` on the measurable 5-year outcome chooses
`:narrow_trait_engineering` (`E[Q_obs] = 90.26`), which **breaches all
three latent resilience guardrails** (`P_basin = 0.000`,
`P_reactivity = 0.337`, `P_evo_rescue = 0.000`). Enforcing the `80%`
chance-constraint guardrails shifts the optimal pure strategy to
`:guardrailed_adaptation` (`E[Q_obs] = 77.13`, `100%` compliance on all
three latent axes) at a transparent **pure shadow cost of `13.13`
measurable outcome points** (`10.50` points for the mixed LP policy
blending `80%` `:guardrailed_adaptation` with `20%`
`:narrow_trait_engineering`).

``` julia
min_sat = [
    minimum(aud.guardrail_prob_by_axis[g.name][a] for g in aud.guardrails)
    for a in actions
]
exp_obs = [aud.expected_observable_by_action[a] for a in actions]
act_short = ["No action", "Yield intens.", "Narrow eng.", "Guardrailed", "Portfolio"]
cols_act = [:gray40, :darkorange, :firebrick, :navy, :forestgreen]

p_trade = scatter(
    min_sat, exp_obs;
    color = cols_act,
    markersize = 8,
    xlabel = "Worst-axis guardrail compliance P(R_k >= tau_k)",
    ylabel = "Expected measurable 5-yr outcome",
    title = "Observable Utility vs. Guardrail Compliance",
    xlims = (-0.08, 1.18),
    ylims = (44.0, 100.0),
    legend = false
)
vline!(p_trade, [0.8]; color = :navy, linestyle = :dash, linewidth = 1.6)
annotate!(p_trade, 0.78, 95.5, text("SMS floor (0.80)", 8, :right, :navy))
offsets = [(0.0, 4.2), (0.04, -3.2), (0.04, 3.0), (0.0, 4.2), (0.0, -4.6)]
aligns = [:center, :left, :left, :center, :center]
for i in eachindex(actions)
    annotate!(
        p_trade,
        min_sat[i] + offsets[i][1],
        exp_obs[i] + offsets[i][2],
        text(act_short[i], 8, aligns[i], cols_act[i])
    )
end

curve = grd.shadow_cost_curve
mps = [pt.min_prob for pt in curve]
sc_mix = [pt.shadow_cost_mixed for pt in curve]
sc_pure = [pt.shadow_cost_pure for pt in curve]

p_sc = plot(
    mps, sc_mix;
    marker = :circle,
    color = :teal,
    linewidth = 2.2,
    label = "Mixed chance-constrained LP",
    xlabel = "Guardrail confidence level (1 - alpha)",
    ylabel = "Shadow cost (foregone observable outcome)",
    title = "Shadow-Cost Curve of Latent Resilience",
    ylims = (0.0, 16.0),
    legend = :bottomright,
    legendfontsize = 8
)
plot!(
    p_sc, mps, sc_pure;
    marker = :diamond,
    color = :navy,
    linestyle = :dash,
    linewidth = 2.2,
    label = "Pure guardrailed action"
)

png_figure(plot(p_trade, p_sc; layout = (1, 2), size = (980, 400), margin = 5Plots.mm))
```

```@raw html
<div id="fig-guardrails-and-shadow-cost">
```

![](15_resilience_side_effects_files/figure-commonmark/fig-guardrails-and-shadow-cost-output-1.png)

Figure 3: Left: Measurable expected 5-year outcome versus minimum
probabilistic guardrail satisfaction across the three latent resilience
axes. The two naive top-ranking observable strategies sit inside the
coerced-resilience breach zone (below the 0.80 Safe Minimum Standard),
whereas guardrailed adaptation achieves full compliance. Right: Exact
Shadow-Cost Curve of Resilience (shadow_cost_curve via
DecisionAnalysis.constrained_policy_model) showing the foregone
observable outcome required as the probabilistic confidence floor 1 -
alpha tightens from 0.50 to 0.95.

```@raw html
</div>
```

### Stage 4: Scenario Discovery (`prim_boxes`) & Cross-Programme ARIA Synthesis

Because latent resilience is inferred through an uncertain model, Stage
4 draws `600` continuous parameter combinations in a
`DecisionAnalysis.SampleBelief` over
`(coerced_erosion, nonnormal_asymmetry, genetic_dilution, shock_sigma)`
and applies `DecisionAnalysis.prim_boxes` to isolate the unmeasured
parameter box where naive observable optimisation collapses below
guardrailed adaptation. Across the Monte Carlo ensemble,
coerced-resilience traps occur in **`69.3%`** of draws, and the top PRIM
box captures **`37.0%`** of all trap draws at **`100.0%` purity**
(`density = 1.000`).

Finally, we run the exact same `ResilienceSideEffectAudit` layer live
across **all 18 / 18 case studies** in `EcologicalCaseStudies.jl` —
spanning terrestrial watersheds, marine fisheries, wildlife disease,
pollinator networks, woodlands, peatlands, coastal dunes, freshwater
refugia, statutory governance, Case Study `15`, Flagship Wave 7
Synthesis Case Study `16` (`causal_meta_voi_synthesis`), Flagship Wave 8
Contested Biodiversity Case Study `17`
(`contested_biodiversity_trolley`), and Flagship Wave 9 Logical Dryland
& Marsh Resilience Case Study `18`
(`logical_dryland_and_marsh_resilience`):

``` julia
all_case_runs = [
    ("01: Wildfire Watershed", run_wildfire_watershed(; seed = 2026)),
    ("02: Wildlife Disease SHIELD", run_wildlife_disease_shield(; seed = 2026)),
    ("03: Transboundary Fisheries", run_transboundary_fisheries(; seed = 2026)),
    ("04: Pollinator/HLA", run_pollinator_tipping(; seed = 2026)),
    ("05: Ash Dieback", run_ash_dieback(; seed = 2026)),
    ("06: Bumblebee Microbiome", run_bumblebee_microbiome(; seed = 2026)),
    ("07: Octopus-Blue Crab", run_octopus_blue_crab(; seed = 2026)),
    ("08: Yellowstone Wolves", run_yellowstone_wolves(; seed = 2026)),
    ("09: UK Beavers", run_uk_beavers(; seed = 2026)),
    ("10: Oak Woodlands", run_oak_woodlands(; seed = 2026)),
    ("11: FutureMoss", run_futuremoss_peatlands(; seed = 2026)),
    ("12: Marram Dunes", run_marram_dunes(; seed = 2026)),
    ("13: AquaAdapt Charr", run_aquaadapt_charr(; seed = 2026)),
    ("14: Portfolio Governance", run_portfolio_governance(; seed = 2026)),
    ("15: Resilience Side-Effects", res),
    ("16: Causal-Meta-VOI Synth.", run_causal_meta_voi_synthesis(; seed = 2026)),
    ("17: Contested Biodiversity", run_contested_biodiversity_trolley(; seed = 2026)),
    ("18: Logical Dryland & Marsh", run_logical_dryland_and_marsh_resilience(; seed = 2026)),
]

all_rows = [
    [
        lbl,
        r.stages.resilience_audit.naive_action,
        r.stages.resilience_audit.guardrailed_pure_action,
        r.stages.resilience_audit.divergence_class,
        length(r.stages.resilience_audit.naive_violates_guardrails),
        100.0 * r.stages.resilience_audit.shadow_cost_pure /
            max(abs(r.stages.resilience_audit.naive_expected_observable), 1.0e-9),
        r.stages.resilience_audit.proxy_channels[1].blackwell_deficiency,
    ] for (lbl, r) in all_case_runs
]

md_table(
    [
        "Case study",
        "Naive observable choice",
        "Guardrailed pure choice",
        "Divergence class",
        "Breaches",
        "Pure shadow cost (%)",
        "Passive proxy deficiency",
    ],
    all_rows;
    digits = 2
)
```

| Case study | Naive observable choice | Guardrailed pure choice | Divergence class | Breaches | Pure shadow cost (%) | Passive proxy deficiency |
|:---|---:|---:|---:|---:|---:|---:|
| 01: Wildfire Watershed | `fuel_breaks_only` | `fuel_breaks_only` | `aligned` | 0 | 0 | 0.45 |
| 02: Wildlife Disease SHIELD | `swab_triggered_native_probiotic` | `cold_adapted_native_consortium` | `active_erosion` | 1 | 8.53 | 0.64 |
| 03: Transboundary Fisheries | `cooperative_cury_floor_hcr` | `cooperative_adaptive_enforcement` | `guardrail_shortfall` | 1 | 17.13 | 0.52 |
| 04: Pollinator/HLA | `floral_habitat_restoration` | `pesticide_reduction` | `guardrail_shortfall` | 1 | 13.09 | 0.66 |
| 05: Ash Dieback | `fast_flowering_breeding` | `mature_tree_ribozyme_graft` | `guardrail_shortfall` | 1 | 114.52 | 0.46 |
| 06: Bumblebee Microbiome | `neonic_phaseout_floral_buffer` | `neonic_phaseout_floral_buffer` | `aligned` | 0 | 0 | 0.47 |
| 07: Octopus-Blue Crab | `adult_biased_crab_trapping` | `inlet_targeted_combined` | `active_erosion` | 1 | 42.3 | 0.36 |
| 08: Yellowstone Wolves | `wolf_protection_only` | `wolf_plus_bda_hydrological_restoration` | `guardrail_shortfall` | 2 | 54.41 | 0.4 |
| 09: UK Beavers | `licensed_wild_release` | `licensed_release_buffer_pes` | `active_erosion` | 1 | 34.04 | 0.55 |
| 10: Oak Woodlands | `fungicide_standard` | `combined_priming_with_qc` | `active_erosion` | 1 | 7.57 | 0.55 |
| 11: FutureMoss | `wild_selected_plugs` | `assisted_crossing` | `guardrail_shortfall` | 1 | 17.99 | 0.3 |
| 12: Marram Dunes | `genomic_hybrid_vigorous` | `local_marram_stock` | `active_erosion` | 2 | 21.37 | 0.3 |
| 13: AquaAdapt Charr | `single_loch_surrogate_extant` | `integrated_remediation_and_split_surrogate` | `active_erosion` | 2 | 23 | 0.34 |
| 14: Portfolio Governance | `instrumental_high_leverage` | `plural_adaptive_gated_portfolio` | `active_erosion` | 2 | 7.2 | 0.58 |
| 15: Resilience Side-Effects | `narrow_trait_engineering` | `guardrailed_adaptation` | `active_erosion` | 3 | 14.55 | 0.74 |
| 16: Causal-Meta-VOI Synth. | `kpi_single_trait_scaleup` | `guardrailed_causal_portfolio` | `active_erosion` | 3 | 11.6 | 0.68 |
| 17: Contested Biodiversity | `species_rich_mosaic` | `balanced_multi_facet_corridor` | `active_erosion` | 3 | 9.41 | 0.56 |
| 18: Logical Dryland & Marsh | `propagule_seeding_only` | `phased_soil_and_propagule_restoration` | `guardrail_shortfall` | 3 | 26.96 | 0.56 |

Across all **18 / 18** audited ecosystems, `2` are `:aligned` (`01`,
`06`), `6` exhibit `:guardrail_shortfall` (`03`, `04`, `05`, `08`, `11`,
`18`), and `10` exhibit `:active_erosion` (`02`, `07`, `09`, `10`, `12`,
`13`, `14`, `15`, `16`, `17`), while passive single-indicator proxies
suffer Blackwell deficiencies of `0.30–0.74` (`16 / 18` proven strict
garblings). Crucially, separating **active baseline erosion**
(`:active_erosion`, strict coerced resilience) from **guardrail
shortfall** (`:guardrail_shortfall`, improving over `no_intervention`
without clearing the SMS floor) shows that this is a property of *naive
single-metric deployment*, not of accelerated adaptation per se: in Case
`04` (`Pollinator/HLA`) unbuffered wildflower habitat restoration
improves network stability over `no_intervention` yet misses the
spillover-safe floor; in Case `11` (`FutureMoss`) narrow wild plugs
suffer a diversity shortfall resolved by ARIA’s `assisted_crossing`
(`P = 1.0`); in Case `13` (`AquaAdapt`) only naive single-loch stocking
erodes genetic retention via Ryman–Laikre dilution (`-0.15`), whereas
`integrated_remediation_and_split_surrogate` thermally tolerant Arctic
charr achieve self-sustaining, non-coerced resilience (`P = 1.0` on both
axes); in Flagship Case `16` (`causal_meta_voi_synthesis`)
`guardrailed_causal_portfolio` replaces naive `kpi_single_trait_scaleup`
at `P = 1.0` across all three axes (`shadow_cost = 969/125 = 7.752`
mixed / `9.690` pure); in Flagship Wave 8 Case `17`
(`contested_biodiversity_trolley`) `balanced_multi_facet_corridor`
replaces naive BNG richness maximisation (`species_rich_mosaic`) at
`P = 1.0` across all three multi-facet resilience axes
(`shadow_cost = 459/80 = 5.738` mixed / `7.650` pure); and in Flagship
Wave 9 Case `18` (`logical_dryland_and_marsh_resilience`)
`phased_soil_and_propagule_restoration` replaces naive 2-year greening
(`propagule_seeding_only`) at `P = 1.0` across compound pulse basin
stability, 15-year functional retention, and catchment/marsh stability
(`shadow_cost = 12.575` mixed / `18.291` pure, passive NDVI deficiency
`0.565`).

Every audited case exports an exact-rational Lean 4.30
`"guardrail-certificate/1"` witness via
`export_resilience_guardrail_certificate(path, aud)` (**18 / 18
accepted** live by
`DecisionAnalysis.jl/proofs/.lake/build/bin/check_certificate`), Case
`16` additionally exports exact-rational **`"voi-certificate/1"`**
(`evpi = 15/2`, strictly superadditive conjunctive pair `907/200`,
accepted) and **`"robust-voi-certificate/1"`** (`envelope = [6, 12]`,
accepted) witnesses via `export_case_voi_certificate` and
`export_case_robust_voi_certificate`, Case `17` exports exact-rational
**`"conception-robustness/1"`** (`contested_post_info` and `unanimous`,
accepted) and optional `CategoricalEcology`
**`"conception-slippage/1"`** witnesses, and Case `18` exports an
optional `CategoricalEcology` **`"boolean-petri-correspondence/1"`**
witness verifying exact minterm Petri-net commutation with `BooleCube`
dynamics (with all tampered negative controls verified rejected).

``` julia
sd = res.stages.scenario_discovery
er_all = sd.sample_belief.draws.coerced_erosion
sh_all = sd.sample_belief.draws.shock_sigma
traps = sd.trap_cases

p_prim = scatter(
    er_all[.!traps], sh_all[.!traps];
    color = :teal,
    alpha = 0.55,
    markersize = 3.5,
    label = "Safe draws",
    xlabel = "Coerced barrier erosion factor",
    ylabel = "Compound shock amplitude sigma",
    title = "PRIM Scenario Discovery of Coerced Traps",
    legend = :bottomleft,
    legendfontsize = 8
)
scatter!(
    p_prim, er_all[traps], sh_all[traps];
    color = :firebrick,
    alpha = 0.6,
    markersize = 3.5,
    label = "Coerced-resilience trap ($(round(100 * sd.trap_rate; digits = 1))%)"
)
btop = sd.prim_top_box
lo_er, hi_er = btop.bounds[:coerced_erosion]
lo_sh, hi_sh = btop.bounds[:shock_sigma]
plot!(
    p_prim,
    [lo_er, hi_er, hi_er, lo_er, lo_er],
    [lo_sh, lo_sh, hi_sh, hi_sh, lo_sh];
    color = :black,
    linewidth = 2.4,
    label = "PRIM box (density=$(round(btop.density; digits = 2)), cov=$(round(btop.coverage; digits = 2)))"
)

aria_indices = [4, 11, 12, 13, 14, 15, 16, 17, 18]
aria_audits = [all_case_runs[i][2].stages.resilience_audit for i in aria_indices]
c_labels = ["C04\nPoll.", "C11\nMoss", "C12\nDune", "C13\nCharr", "C14\nGov.", "C15\nSide", "C16\nW7", "C17\nW8", "C18\nW9"]
shadow_pcts = [
    100.0 * a.shadow_cost_pure / max(abs(a.naive_expected_observable), 1.0e-9)
    for a in aria_audits
]
def_pcts = [100.0 * a.proxy_channels[1].blackwell_deficiency for a in aria_audits]
xc = 1:length(aria_audits)

p_aria = bar(
    xc .- 0.18, shadow_pcts;
    bar_width = 0.34,
    color = :navy,
    alpha = 0.88,
    label = "Pure shadow cost (% obs. utility)",
    xticks = (xc, c_labels),
    xtickfontsize = 7,
    ylabel = "Percentage (%)",
    title = "Cross-Programme ARIA & Waves 7-9 Audit",
    ylims = (0.0, 94.0),
    legend = :topleft,
    legendfontsize = 7
)
bar!(
    p_aria, xc .+ 0.18, def_pcts;
    bar_width = 0.34,
    color = :firebrick,
    alpha = 0.82,
    label = "Passive proxy deficiency (x100)"
)

png_figure(plot(p_prim, p_aria; layout = (1, 2), size = (1080, 420), margin = 5Plots.mm))
```

```@raw html
<div id="fig-prim-and-aria-synthesis">
```

![](15_resilience_side_effects_files/figure-commonmark/fig-prim-and-aria-synthesis-output-1.png)

Figure 4: Left: Continuous SampleBelief Scenario Discovery (N = 600
draws) showing coerced-resilience trap draws (red) versus safe draws
(teal) in the (coerced_erosion, shock_sigma) plane, with the
highest-density PRIM box boundary overlaid (100% trap purity, 37.0%
coverage). Right: Cross-programme ARIA and Waves 7-9 synthesis audit
comparing pure resilience shadow cost (as % of naive observable utility)
and passive proxy Blackwell deficiency across Cases 04, 11, 12, 13, 14,
15, 16, 17, and 18.

```@raw html
</div>
```

## Explicit Knowledge Gaps & Research Priorities

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `coerced_basin_erosion` | `coerced_barrier_erosion_factor` | `:parametric` | `:epistemic` | `:high` | — | Direct field estimates of how yield- or trait-enhancing interventions alter latent potential-barrier depth under novel shocks do not exist for accelerated adaptation deployments. | Interventions maximising measurable standing stock can silently thin the basin of attraction, causing abrupt collapse under compound extremes. | Modelled via DynamicalResilience.potential_1d / noise_tipping_probability across 8 latent states and continuous SampleBelief + prim_boxes Scenario Discovery. | Replicated mesocosm pulse-perturbation experiments measuring recovery boundaries across management intensities. |
| `nonnormal_reactivity_coupling` | `nonnormal_coupling_asymmetry` | `:parametric` | `:epistemic` | `:high` | — | Off-diagonal asymmetric community feedbacks induced by novel trait or microbiome interventions are rarely parameterised before field release. | Can flip an apparently faster-recovering system (higher asymptotic resilience) into severe short-term amplification (positive reactivity nu_0 \> 0) and secondary pest/stressor outbreaks. | Contrasted explicitly via ResilienceCore.ContinuousJacobian (AsymptoticResilience vs TransientReactivity and amplification_envelope) and separate chance-constrained guardrails. | Multi-species microcosm perturbation-response matrices estimating both eigenvalues and initial perturbation growth rates. |
| `compound_shock_tail` | `latent_shock_amplitude` | `:parametric` | `:epistemic` | `:high` | — | Tail frequencies and magnitudes of compound novel climate-pathogen shocks over 20-50 year horizons are deeply uncertain. | Determines whether a narrowed basin escapes via Kramers noise-tipping before adaptive management can respond. | Evaluated across safe vs fragile shock regimes, CVaR tail resilience, CredalSet GammaMaximin, and Ben-Haim info_gap_robustness. | Long-term paleoclimate/extreme-event ensemble attribution coupled to disturbance-response monitoring. |
| `proxy_goodhart_decoupling` | `proxy_gaming_attenuation` | `:parametric` | `:epistemic` | `:high` | — | How rapidly observable KPIs and passive early-warning signals decouple from latent resilience under management coercion is unmeasured empirically. | Produces high Blackwell deficiency and false reassurance, causing managers to scale fragile interventions while believing resilience is intact. | Quantified via DecisionAnalysis.deficiency, is_garbling, deficiency_value_bound, resilience EVSI, and value_of_waiting across four proxy channels. | Paired BACI monitoring comparing passive KPI/EWS streams against destructive or experimental pulse-stress audits. |
| `plural_resilience_incommensurability` | `structural` | `:structural` | `:epistemic` | `:medium` | — | No universal scalar utility exchange rate exists between observable short-term services and multiple incommensurable latent resilience axes. | Forcing unobservable resilience into a single utility score hides normatively contested trade-offs and reverses choices across weightings. | Avoided via DecisionAnalysis.constrained_policy_model probabilistic guardrails, shadow_cost_curve sweeps, and observable-vs-latent ParetoFront analysis. | Structured multi-stakeholder safe-minimum-standard charter elicitation coupled with mechanistic guardrail audits. |

## Practical Take-Home for Accelerated Adaptation

1.  **Do not put unobservable resilience into a single scalar utility
    function.** Keep measurable objectives (`Q_obs`) separate from
    mechanistically inferred latent resilience axes
    (`ResilienceGuardrail`), and use chance-constrained
    safe-minimum-standard guardrails
    (`DecisionAnalysis.constrained_policy_model`) to surface the exact
    shadow cost in measurable outcome.
2.  **Audit multiple resilience definitions simultaneously.** As Stage 1
    proves mathematically, improving asymptotic return rate
    ($-\operatorname{Re}\lambda_1$) can worsen transient reactivity
    ($\nu_0 > 0$) and shrink basin depth ($\Delta V$) at the same time.
3.  **Never rely on passive KPIs or noisy EWS alone to certify
    resilience.** Passive single-stream proxies are strict Blackwell
    garblings with deficiencies of `0.30–0.74` across all six ARIA
    cases; pre-deployment resilience certification requires active
    perturbation/stress trials paired with genomic $N_e$ diagnostics.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Arnoldi2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Arnoldi, Jean-François, Michel Loreau, and Bart Haegeman. 2016. “Resilience, Reactivity and Variability: A Mathematical Comparison of Ecological Stability Measures.” *Journal of Theoretical Biology* 389: 47–59. <https://doi.org/10.1016/j.jtbi.2015.10.012>.

```@raw html
</div>
```

```@raw html
<div id="ref-BenHaim2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ben-Haim, Yakov. 2006. *Info-Gap Decision Theory: Decisions Under Severe Uncertainty*. 2nd ed. Academic Press. <https://doi.org/10.1016/B978-0-12-373552-2.X5000-0>.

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
<div id="ref-BoettigerHastings2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Boettiger, Carl, and Alan Hastings. 2012. “Quantifying Limits to Detection of Early Warning for Critical Transitions.” *Journal of the Royal Society Interface* 9 (75): 2527–39. <https://doi.org/10.1098/rsif.2012.0125>.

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
<div id="ref-Burthe2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Burthe, Sarah J., Peter A. Henrys, Ian D. Mackay, et al. 2016. “Do Early Warning Indicators Consistently Predict Nonlinear Change in Long-Term Ecological Data?” *Journal of Applied Ecology* 53 (3): 666–76. <https://doi.org/10.1111/1365-2664.12519>.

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
<div id="ref-Dakos2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dakos, Vasilis, Stephen R. Carpenter, William A. Brock, et al. 2012. “Methods for Detecting Early Warnings of Critical Transitions in Time Series Illustrated Using Simulated Ecological Data.” *PLOS ONE* 7 (7): e41010. <https://doi.org/10.1371/journal.pone.0041010>.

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
<div id="ref-HollingMeffe1996" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Holling, C. S., and Gary K. Meffe. 1996. “Command and Control and the Pathology of Natural Resource Management.” *Conservation Biology* 10 (2): 328–37. <https://doi.org/10.1046/j.1523-1739.1996.10020328.x>.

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
<div id="ref-Regan2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Regan, Helen M., Yakov Ben-Haim, Bill Langford, et al. 2005. “Robust Decision-Making Under Severe Uncertainty for Conservation Management.” *Ecological Applications* 15 (4): 1471–77. <https://doi.org/10.1890/03-5419>.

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
<div id="ref-RymanLaikre1991" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ryman, Nils, and Linda Laikre. 1991. “Effects of Supportive Breeding on the Genetically Effective Population Size.” *Conservation Biology* 5 (3): 325–29. <https://doi.org/10.1111/j.1523-1739.1991.tb00144.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Scheffer2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Scheffer, Marten, Stephen R. Carpenter, Vasilis Dakos, and Egbert H. van Nes. 2015. “Generic Indicators of Ecological Resilience: Inferring the Chance of a Critical Transition.” *Annual Review of Ecology, Evolution, and Systematics* 46: 145–67. <https://doi.org/10.1146/annurev-ecolsys-112414-054242>.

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
</div>
```
