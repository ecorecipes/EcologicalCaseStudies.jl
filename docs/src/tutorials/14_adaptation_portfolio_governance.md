# Governing an Accelerated Adaptation Portfolio Under Plural Value Frames, Verification Capacity & Trial Design
Simon Frost

- [Ecological Context & Management
  Problem](#ecological-context--management-problem)
- [Evidence Base & Parameter
  Provenance](#evidence-base--parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Stage 1: Cooke Classical Model Expert Elicitation & Credal
    Priors](#stage-1-cooke-classical-model-expert-elicitation--credal-priors)
  - [Stage 2: Plural Value-Frame Outranking MCDA & Social
    Choice](#stage-2-plural-value-frame-outranking-mcda--social-choice)
  - [Stage 3: Correlated-Tail CVaR & Minimax Portfolio
    Optimisation](#stage-3-correlated-tail-cvar--minimax-portfolio-optimisation)
  - [Stage 4: VOI Field-Trial Design & TA4 Scientific Verification
    Triage](#stage-4-voi-field-trial-design--ta4-scientific-verification-triage)
  - [Stage 5: Programme-Level Governance Decision, Credal Robustness &
    Info-Gap](#stage-5-programme-level-governance-decision-credal-robustness--info-gap)
- [Explicit Knowledge Gaps, Sensitivity & Value of
  Information](#explicit-knowledge-gaps-sensitivity--value-of-information)
  - [Wave 7 Diagnostics: Plural Value-Frame VOI, Goodhart Multitask
    Agency & Causal Trial
    Calibration](#wave-7-diagnostics-plural-value-frame-voi-goodhart-multitask-agency--causal-trial-calibration)
- [References](#references)

## Ecological Context & Management Problem

National-scale accelerated adaptation programmes — spanning molecular
crop and tree protection, assisted migration and restoration planting,
conservation gene editing, and surrogate-broodstock stocking — confront
governance challenges that no single ecological population model can
resolve on its own. Reworking and mechanistically upgrading the
governance, verification-triage, and trial-design case studies from
`AcceleratedAdaptation.jl` (vignettes `12_portfolio_and_governance`,
`14_verification_triage`, and `16_trial_design`), this vignette
synthesises the institutional architecture connecting three core themes
of the ARIA Accelerated Adaptation programme: **TA3 MERGE** (portfolio
and trade-off modelling), **TA4** (shared data and scientific
verification infrastructure), and **TA5** (plural value frames and
systemic risk).

Four interlocking failures historically undermine high-stakes
conservation and ecological-biotechnology governance:

1.  **Closing down plural values into a single utility metric.** The
    IPBES *Values Assessment* (IPBES 2022; Pascual
    et al. 2023) demonstrates that environmental policy routinely
    privileges narrow instrumental utility while marginalising intrinsic
    values (species’ right to persist) and relational values
    (stewardship, reciprocity, and place-based responsibility).
    Similarly, Mace (2014) distinguishes four coexisting conservation
    framings — *“Nature for itself”*, *“Nature despite people”*,
    *“Nature for people”*, and *“People and nature”* — that rank novel
    ecological interventions differently. Following Stirling (2008) and
    Stirling (2010), appraisal of contested conservation biotechnology
    (Redford et al. 2013) should *“open up”* decision spaces by exposing
    how competing value frames and non-compensatory red lines reverse
    project rankings, rather than *“closing down”* appraisal into a
    single monetised index (Keeney and Raiffa 1993; Gregory et al. 2012;
    Donohue et al. 2016).
2.  **Correlated tail risk and cross-project precedent coupling.**
    Portfolio diversification can substantially reduce conservation
    benefit variance — Modern Portfolio Theory lowered wetland benefit
    uncertainty by 21% relative to status-quo targeting and by over 50%
    relative to naive targeting at a ~4% mean-return trade-off (Ando and
    Mallory 2012). Yet when multiple interventions share extreme climate
    drivers, trophic pathways, or regulatory scrutiny, positive tail
    correlation ($\rho_{\text{tail}}$) erodes diversification and
    inflates Conditional Value-at-Risk ($\text{CVaR}_\alpha$)
    (Rockafellar and Uryasev 2000). Under severe non-probabilistic
    uncertainty, governance must also evaluate info-gap robustness — the
    largest misspecification horizon $\hat{\alpha}$ within which
    critical ecological and legitimacy thresholds remain satisfied
    (Ben-Haim 2006; Regan et al. 2005).
3.  **Underpowered, confounded field trials disconnected from decision
    value.** Monitoring and field trials improve expected management
    outcomes only when the Expected Value of Sample Information (EVSI)
    exceeds direct financial cost plus deployment delay (Runge et al.
    2011; Canessa et al. 2015; Maxwell et al. 2015; McDonald-Madden et
    al. 2010). Yet conservation monitoring is frequently underpowered
    (Legg and Nagy 2006; Guillera-Arroita and Lahoz-Monfort 2012; Button
    et al. 2013), laboratory containment tests can mispredict field
    non-target exposure (Meurisse et al. 2022), and study design
    dominates sample size: Christie et al. (2019) showed that
    Before–After Control–Impact (BACI) designs estimate biodiversity
    responses within $\pm 30\%$ some 1.1–1.8× more accurately than
    randomised controlled trials (RCTs), 3.2–5.6× more accurately than
    Control–Impact (CI) designs, and 6.8–10.1× more accurately than
    After-only designs, albeit with temporal autocorrelation inflating
    false-detection risk if unmodelled (Rassweiler et al. 2021).
4.  **Scientific irreproducibility, questionable research practices
    (QRPs), and Goodhart decay in verification.** Historically, only
    ~2.4% of UK conservation management actions drew directly on primary
    scientific literature compared with 77% relying on anecdote and
    experience (Pullin et al. 2004; Sutherland et al. 2004; Pullin and
    Knight 2009). Even within peer-reviewed ecology and evolution
    ($n = 807$ researchers), Fraser et al. (2018) documented 64%
    self-reported cherry-picking, 51% HARKing, and 42% optional
    stopping; cross-discipline replications confirm low baseline
    reproducibility (Open Science Collaboration 2015; Baker 2016),
    matching the theoretical Positive Predictive Value (PPV) collapse
    derived by Ioannidis (2005) for underpowered, biased pipelines.
    While FAIR data standards (Wilkinson et
    al. 2016; Michener 2015), TOP guidelines
    (Nosek et al. 2015), and open peer
    review (Morey et al. 2016) form the foundation of TA4
    infrastructure, automated upload checks validate execution rather
    than scientific soundness and lose diagnostic power rapidly once
    teams adapt to pass them.

To evaluate all four pillars within a single reproducible workflow,
`EcologicalCaseStudies.jl` couples `ExpertElicitation`,
`SocioEcologicalGames`, `ConservationPlanning` with the `HiGHS` linear
optimiser, `EcologicalMonitoring`, and `DecisionAnalysis`, with an
optional weak-dependency extension in `CategoricalEcology.jl`
(`certify_case_study`) that exports exact rational, Lean-4-compatible
certificates for Blackwell monitoring garbling and external-Bayesianity
product pooling.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = portfolio_governance_spec()
res = run_portfolio_governance(; seed=2026)
prov = verify_provenance(spec)

md_table(["Audit field", "Value"],
         [["Case study ID", spec.id],
          ["Recommended governance action", res.recommended_action],
          ["Total literature parameters", prov.n_parameters],
          ["Empirical / meta-analysis / proxy / elicitation / gap",
           "$(prov.grade_counts[:empirical]) / $(prov.grade_counts[:meta_analysis]) / $(prov.grade_counts[:proxy_taxon]) / $(prov.grade_counts[:expert_elicitation]) / $(prov.grade_counts[:knowledge_gap])"],
          ["Explicit knowledge gaps", prov.n_gaps],
          ["Core packages chained", join(string.(spec.packages), ", ")],
          ["Optional extension hooks", join(string.(spec.optional_extensions), ", ")]])
```

| Audit field | Value |
|:---|---:|
| Case study ID | `portfolio_governance` |
| Recommended governance action | `plural_adaptive_gated_portfolio` |
| Total literature parameters | 17 |
| Empirical / meta-analysis / proxy / elicitation / gap | 3 / 6 / 3 / 1 / 4 |
| Explicit knowledge gaps | 5 |
| Core packages chained | ExpertElicitation, SocioEcologicalGames, ConservationPlanning, HiGHS, EcologicalMonitoring, DecisionAnalysis |
| Optional extension hooks | CategoricalEcology |

## Evidence Base & Parameter Provenance

Every parameter entering Case Study 14 carries an explicit provenance
grade distinguishing direct empirical conservation and meta-research
measurements (`:empirical`), published methodological syntheses
(`:meta_analysis`), cross-discipline benchmarks transferred from
psychology, neuroscience, or epidemiology (`:proxy_taxon`), governance
charter choices (`:expert_elicitation`), and genuinely unmeasured UK
programme parameters (`:knowledge_gap`). Every `:knowledge_gap`
parameter is paired with a formal `KnowledgeGap` entry and stressed
through credal sets, sensitivity sweeps, or value-of-information
analysis below.

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Portfolio CVaR_alpha tail-risk confidence level** (`cvar_tail_alpha`) | 0.95 \[0.8, 0.99\] | dimensionless | `:expert_elicitation` | `:epistemic` | Convex CVaR portfolio governance standard — Governs expected ecological and legitimacy loss over the worst (1 - alpha) tail; varied across risk-appetite charters. | (Rockafellar and Uryasev 2000; Ando and Mallory 2012) |
| **Diversified portfolio uncertainty reduction versus status quo** (`portfolio_risk_reduction_benchmark`) | 0.21 \[0.21, 0.5\] | dimensionless | `:empirical` | `:epistemic` | US Prairie Pothole wetland conservation portfolio — Modern Portfolio Theory achieved 21% lower benefit uncertainty versus status quo and over 50% lower variance versus naive targeting (~4% mean-benefit trade-off). | (Ando and Mallory 2012) |
| **Historical share of UK conservation actions using primary scientific literature** (`conservation_primary_evidence_share`) | 0.024 \[0.02, 0.23\] | dimensionless | `:empirical` | `:epistemic` | UK conservation management plans (Pullin2004) — Roughly 2.4% of management decisions cited primary scientific evidence versus 77% anecdote, experience, and common sense. | (Pullin et al. 2004; Sutherland et al. 2004; Pullin and Knight 2009) |
| **Self-reported selective non-reporting (cherry-picking) in ecology and evolution** (`ecology_qrp_cherry_picking_rate`) | 0.64 \[0.42, 0.64\] | dimensionless | `:empirical` | `:epistemic` | Ecology and evolutionary biology researchers (n = 807) — 64% reported cherry-picking, 51% HARKing, and 42% optional stopping or p-hacking at least once. | (Fraser et al. 2018) |
| **Large-scale systematic replication rate (cross-discipline proxy)** (`replication_success_proxy`) | 0.36 \[0.36, 0.47\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy domain: psychological science (n = 100 replications) and 1,500-scientist survey — 36% statistically significant replication (39% subjective replication; 47% original effect inside replication 95% CI); over 70% of surveyed scientists failed to reproduce another’s study (Baker2016). | (Open Science Collaboration 2015; Baker 2016) |
| **Median statistical power (1 - beta) in complex empirical biology proxy** (`underpowered_study_median_power_proxy`) | 0.21 \[0.08, 0.5\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy domain: neuroscience (49 meta-analyses, 730 studies) — Median power is 21% (down to 8% in low-power subfields), inflating false-positive proportions and effect-size exaggeration. | (Button et al. 2013; Ioannidis 2005) |
| **Analytical and selective-reporting bias parameter (u)** (`ioannidis_bias_u_proxy`) | 0.3 \[0.1, 0.8\] | dimensionless | `:proxy_taxon` | `:epistemic` | Proxy domain: biomedical and epidemiological PPV simulations (Ioannidis2005 Table 4) — Proportion of null relationships reported significant via design or reporting bias (u = 0.10 pre-registered RCTs to u = 0.80 conflicted exploratory studies). | (Ioannidis 2005; Fraser et al. 2018) |
| **Accuracy multiplier of BACI versus RCT ecological designs (within +/-30%)** (`baci_vs_rct_accuracy_ratio`) | 1.45 \[1.1, 1.8\] | dimensionless | `:meta_analysis` | `:epistemic` | Global ecological study-design simulation synthesis — Probability of estimating true biodiversity response direction and magnitude within +/-30% is 1.1-1.8x higher for BACI than RCT. | (Christie et al. 2019) |
| **Accuracy multiplier of BACI versus Control-Impact (CI) designs (within +/-30%)** (`baci_vs_ci_accuracy_ratio`) | 4.4 \[3.2, 5.6\] | dimensionless | `:meta_analysis` | `:epistemic` | Global ecological study-design synthesis and kelp-forest BACI test — BACI outperforms CI by 3.2-5.6x (BA by 2.9-4.2x, After-only by 6.8-10.1x), subject to serial autocorrelation false-positive inflation (Rassweiler2021). | (Christie et al. 2019; Rassweiler et al. 2021) |
| **Number of canonical biodiversity valuation and conservation life frames** (`plural_value_frame_count`) | 4.0 \[3.0, 4.0\] | frames | `:meta_analysis` | `:epistemic` | IPBES Values Assessment and global conservation framing synthesis — Three core value dimensions (intrinsic, instrumental, relational) operationalised into four conservation life framings (Mace2014, IPBES2022). | (IPBES 2022; Pascual et al. 2023; Mace 2014; Keeney and Raiffa 1993; Gregory et al. 2012) |
| **Nominal Type I error rate (alpha) for field trials** (`baseline_type1_alpha`) | 0.05 \[0.01, 0.1\] | dimensionless | `:meta_analysis` | `:epistemic` | Ecological monitoring and statistical hypothesis testing — Nominal alpha before temporal autocorrelation or pseudoreplication inflates realised false-detection rates (Rassweiler2021). | (Ioannidis 2005; Rassweiler et al. 2021; Legg and Nagy 2006; Guillera-Arroita and Lahoz-Monfort 2012) |
| **Info-gap uncertainty horizon (alpha_hat) around nominal efficacy and harm models** (`info_gap_robustness_horizon`) | 0.25 \[0.05, 0.5\] | dimensionless | `:meta_analysis` | `:epistemic` | Info-gap conservation decision theory — Fractional parameter misspecification radius within which a portfolio must satisfy minimum ecological and safety thresholds. | (Ben-Haim 2006; Regan et al. 2005) |
| **Trial and monitoring budget share cap relative to total intervention budget** (`voi_monitoring_cost_fraction`) | 0.15 \[0.02, 0.3\] | dimensionless | `:meta_analysis` | `:epistemic` | Applied ecology VOI and adaptive management literature — Field trials and monitoring improve expected portfolio outcomes only when EVSI exceeds direct cost plus deployment delay. | (Runge et al. 2011; Canessa et al. 2015; Maxwell et al. 2015; McDonald-Madden et al. 2010) |
| **Cross-stakeholder value-frame weight simplex for UK ecological biotechnology** (`uk_biotech_value_frame_weights`) | 0.25 \[0.0, 1.0\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured for UK publics, land managers, and regulators regarding accelerated adaptation — Exploratory simplex centre (0.25 per frame across 4 frames); real-world distributions and non-compensatory vetoes are unknown; paired with :gap_uk_plural_value_weights. | (IPBES 2022; Pascual et al. 2023; Mace 2014; Stirling 2008; Redford et al. 2013) |
| **Baseline failure and irreproducibility rate of multi-scale ecological intervention claims** (`complex_eco_claim_unsound_rate`) | 0.3 \[0.1, 0.65\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured for multi-scale lab-to-field ecological biotechnology pipelines — Combines computational non-reproducibility and lab-to-field external validity failure; paired with :gap_multiscale_claim_irreproducibility. | (Ioannidis 2005; Open Science Collaboration 2015; Fraser et al. 2018; Wilkinson et al. 2016; Nosek et al. 2015) |
| **Cross-intervention tail ecological and socio-political risk correlation (rho_tail)** (`portfolio_tail_risk_correlation`) | 0.35 \[0.0, 0.85\] | dimensionless | `:knowledge_gap` | `:epistemic` | Unmeasured across simultaneous national accelerated-adaptation deployments — Positive tail correlation erodes portfolio diversification and raises CVaR_0.95; paired with :gap_portfolio_tail_risk_correlation. | (Ando and Mallory 2012; Rockafellar and Uryasev 2000; Donohue et al. 2016; Stirling 2010; Meurisse et al. 2022) |
| **Goodhart informativeness decay of automated upload checks per review cycle** (`automated_screen_gaming_decay`) | 0.25 \[0.0, 0.7\] | cycle^-1 | `:knowledge_gap` | `:epistemic` | Unmeasured in federated ecological data and verification portals (TA4) — Captures degradation of automated manifest and container checks as proxies for scientific soundness when submitters optimise for screen passage; paired with :gap_verification_screen_goodhart. | (Wilkinson et al. 2016; Michener 2015; Morey et al. 2016; Nosek et al. 2015) |

## Multi-Package Mechanistic Analysis

We now walk through the five coupled stages returned by
`run_portfolio_governance(; seed=2026)`, inspecting every quantitative
metric directly from `res.stages`, `res.metrics`, and `res.voi_summary`.

### Stage 1: Cooke Classical Model Expert Elicitation & Credal Priors

Two decisive governance parameters — the baseline
failure/irreproducibility rate of multi-scale ecological-biotechnology
claims (`:complex_eco_claim_unsound_rate`) and the cross-intervention
tail-risk correlation (`:portfolio_tail_risk_correlation`) — have never
been empirically measured at UK programme scale. In `Stage 1`,
`ExpertElicitation.cooke_classical_model` scores five multidisciplinary
experts against six verified empirical seed questions drawn from the
evidence ledger (`primary_evidence_share = 0.024`,
`qrp_cherry_picking = 0.64`, `replication_rate = 0.36`,
`median_power = 0.21`, `mpt_risk_reduction = 0.21`, and
`baci_vs_ci_ratio = 4.40`), cross-validates the weights via
leave-one-seed-out (`cooke_cross_validate`), constructs linear and
logarithmic opinion pools, and maps all five Beta-PERT expert
distributions into a `DecisionAnalysis.CredalSet` (`unsound_credal`).

``` julia
el = res.stages.elicitation
ck = el.cooke
cv = el.cooke_cv

expert_rows = [
    [ck.experts[i], ck.calibration[i], ck.information_seed[i], ck.global_weights[i]]
    for i in eachindex(ck.experts)
]
push!(expert_rows, ["Performance-weighted DM", ck.dm_calibration, ck.dm_information_seed, 1.0])
push!(expert_rows, ["Equal-weight pool (EW)", ck.ew_calibration, ck.ew_information_seed, 1.0])

md_table(["Expert / Pool", "Calibration score", "Seed information", "Global weight"],
         expert_rows; digits=4)
```

| Expert / Pool           | Calibration score | Seed information | Global weight |
|:------------------------|------------------:|-----------------:|--------------:|
| `quant_ecologist`       |            0.5841 |            0.655 |        0.3374 |
| `meta_scientist`        |            0.5841 |           0.8086 |        0.4165 |
| `policy_planner`        |            0.5841 |           0.4778 |        0.2461 |
| `biotech_optimist`      |               0.0 |           0.6969 |           0.0 |
| `precautionary_skeptic` |            0.0002 |           1.1576 |           0.0 |
| Performance-weighted DM |            0.5841 |           0.4602 |           1.0 |
| Equal-weight pool (EW)  |            0.5841 |           0.1628 |           1.0 |

Cooke calibration cleanly separates empirical calibration from advocacy:
`:quant_ecologist`, `:meta_scientist`, and `:policy_planner` each
achieve calibration score `0.5841` and receive global weights `0.3374`,
`0.4165`, and `0.2461`, whereas the two overconfident domain advocates
(`:biotech_optimist`, calibration `0.0000`; `:precautionary_skeptic`,
calibration `0.0002`) receive zero weight. Consequently, the
performance-weighted Decision Maker (DM) achieves an in-sample combined
score of `0.2688` versus `0.0951` for equal weighting — nearly triple
the informativeness (`0.4602` vs `0.1628`) at identical calibration
(`0.5841`), placing target medians at `0.325` (5th–95th interval
`[0.129, 0.572]`) for claim unsoundness and `0.381` (`[0.155, 0.710]`)
for tail-risk correlation. Crucially, leave-one-seed-out
cross-validation (`pw_oos_calibration = 0.0225`,
`pw_oos_information = 0.5336`, `pw_oos_combined = 0.0120` vs
`ew_oos_combined = 0.0951`) exposes the finite-sample variance of
Classical Model weighting with only six calibration seeds — motivating
why the downstream decision stages preserve the full 5-vertex credal set
(`unsound_credal`) alongside the performance-weighted pool rather than
discarding disagreement.

### Stage 2: Plural Value-Frame Outranking MCDA & Social Choice

Following IPBES (2022), Pascual et al.
(2023), and Mace (2014), `Stage 1` elicits swing weights across five
criteria (`ecological_persistence`, `ecosystem_service_value`,
`reversibility_precaution`, `relational_stewardship`, and
`cost_efficiency`) for four stakeholder value frames: **Instrumental**,
**Nature-centric**, **Precautionary**, and **Balanced**. `Stage 2`
evaluates five candidate programme archetypes using
`SocioEcologicalGames.promethee` (V-shape preference functions),
`electre_i` (with a tightened precautionary discordance veto threshold
$d = 0.28$ versus $0.45$ in other frames), and multi-frame social-choice
aggregation (`condorcet_winner`, `borda_count`, and `schulze_ranking`).

``` julia
mc = res.stages.mcda
frames = [:instrumental, :nature_centric, :precautionary, :balanced]
frame_labels = Dict(:instrumental => "Instrumental",
                    :nature_centric => "Nature-centric",
                    :precautionary => "Precautionary",
                    :balanced => "Balanced")

mcda_rows = [
    [frame_labels[f],
     mc.promethee_by_frame[f].ranked_alternatives[1],
     mc.promethee_by_frame[f].ranked_alternatives[end],
     mc.promethee_by_frame[f].phi_net[1],
     mc.promethee_by_frame[f].phi_net[5],
     join(["`" * string(a) * "`" for a in mc.alternatives[mc.electre_by_frame[f].kernel]], ", ")]
    for f in frames
]

md_table(["Value frame", "PROMETHEE #1", "PROMETHEE #5",
          "phi(editing)", "phi(diversified)", "ELECTRE I kernel"],
         mcda_rows; digits=3)
```

| Value frame | PROMETHEE \#1 | PROMETHEE \#5 | phi(editing) | phi(diversified) | ELECTRE I kernel |
|:---|---:|---:|---:|---:|---:|
| Instrumental | `editing_high_leverage` | `planting_restoration_only` | 0.374 | 0.253 | `editing_high_leverage`, `diversified_gated_portfolio` |
| Nature-centric | `diversified_gated_portfolio` | `planting_restoration_only` | 0.116 | 0.281 | `editing_high_leverage`, `diversified_gated_portfolio` |
| Precautionary | `diversified_gated_portfolio` | `editing_high_leverage` | -0.305 | 0.289 | `editing_high_leverage`, `planting_restoration_only`, `diversified_gated_portfolio` |
| Balanced | `diversified_gated_portfolio` | `planting_restoration_only` | 0.014 | 0.276 | `editing_high_leverage`, `planting_restoration_only`, `diversified_gated_portfolio` |

Opening up the appraisal exposes an unmistakable **value-frame rank
reversal** (`mcda_rank_reversal = 1.0`,
`mcda_distinct_frame_winners = 2`): `:editing_high_leverage` ranks first
under the Instrumental frame ($\phi_{\text{net}} = +0.374$), drops to
second under Nature-centric ($+0.116$) and Balanced ($+0.014$), and
plunges to dead last (rank 5, $\phi_{\text{net}} = -0.305$) under the
Precautionary frame. Under ELECTRE I, tightening the precautionary
discordance veto retains `:planting_restoration_only` inside the
non-dominated kernel alongside `:diversified_gated_portfolio` and
`:editing_high_leverage`. Across all four frames,
`:diversified_gated_portfolio` maintains consistently strong positive
flow ($\phi_{\text{net}} \in [0.253, 0.289]$), emerging as the unique
**Condorcet winner** as well as the top-ranked programme under **Borda
count** (`15.0` points versus `10.0` for `:editing_high_leverage`) and
**Schulze beatpaths**.

``` julia
# Left panel: PROMETHEE II net flow profile across value frames
alt_labels = ["Editing (high-lev.)", "Molecular foliar", "Surrogate stocking",
              "Planting only", "Diversified gated"]
alt_cols = [:firebrick, :darkorange, :teal, :forestgreen, :navy]
alt_markers = [:diamond, :square, :utriangle, :dtriangle, :circle]
x_frames = 1:4

p_mcda = plot(; xticks=(x_frames, ["Instrumental", "Nature-\ncentric", "Precautionary", "Balanced"]),
              ylabel="PROMETHEE II net flow (phi)",
              title="Plural Value-Frame Rank Reversals",
              ylims=(-0.56, 0.72), legend=:top, legend_columns=2, legendfontsize=7)
hline!(p_mcda, [0.0]; color=:gray60, linestyle=:dash, linewidth=1, label="")
for (a_idx, lbl) in enumerate(alt_labels)
    ys = [mc.promethee_by_frame[f].phi_net[a_idx] for f in frames]
    lw = a_idx == 5 ? 3.0 : (a_idx == 1 ? 2.5 : 1.7)
    plot!(p_mcda, x_frames, ys; label=lbl, color=alt_cols[a_idx],
          marker=alt_markers[a_idx], markersize=5, linewidth=lw)
end

# Right panel: Cooke Classical Model credible intervals (5th-50th-95th) for both targets
# Individual expert target intervals match case14_portfolio_governance.jl inputs
exp_unsound = [0.14 0.32 0.54;
               0.18 0.36 0.58;
               0.12 0.26 0.48;
               0.06 0.12 0.22;
               0.35 0.52 0.68;
               ck.dm_target_quantiles[1, 1] ck.dm_target_quantiles[1, 2] ck.dm_target_quantiles[1, 3];
               ck.ew_target_quantiles[1, 1] ck.ew_target_quantiles[1, 2] ck.ew_target_quantiles[1, 3]]
exp_corr = [0.18 0.38 0.64;
            0.15 0.34 0.60;
            0.20 0.45 0.74;
            0.05 0.15 0.28;
            0.45 0.65 0.84;
            ck.dm_target_quantiles[2, 1] ck.dm_target_quantiles[2, 2] ck.dm_target_quantiles[2, 3];
            ck.ew_target_quantiles[2, 1] ck.ew_target_quantiles[2, 2] ck.ew_target_quantiles[2, 3]]
y_labels = ["Quant. ecol. (w=0.34)", "Meta-sci. (w=0.42)", "Policy plan. (w=0.25)",
            "Biotech opt. (w=0.00)", "Precaut. skep. (w=0.00)",
            "Cooke DM pool", "Equal-weight pool"]
y_pos = collect(7:-1:1)

p_cooke = plot(; yticks=(y_pos, y_labels), xlims=(0.0, 0.94), ylims=(0.3, 8.5),
               xlabel="Elicited parameter value (5th-50th-95th pct.)",
               title="Cooke Classical Model Target Priors",
               legend=:top, legend_columns=2, legendfontsize=8)
for i in 1:7
    is_dm = (i == 6)
    lw_u = is_dm ? 3.2 : 1.8
    # Offset slightly vertically to separate the two targets cleanly
    plot!(p_cooke, [exp_unsound[i, 1], exp_unsound[i, 3]], [y_pos[i] + 0.14, y_pos[i] + 0.14];
          color=:navy, linewidth=lw_u, label=(i == 1 ? "Unsound claim rate" : ""))
    scatter!(p_cooke, [exp_unsound[i, 2]], [y_pos[i] + 0.14];
             color=:navy, markersize=(is_dm ? 6 : 4), label="")
    plot!(p_cooke, [exp_corr[i, 1], exp_corr[i, 3]], [y_pos[i] - 0.14, y_pos[i] - 0.14];
          color=:darkorange, linewidth=lw_u, label=(i == 1 ? "Tail risk corr. (rho)" : ""))
    scatter!(p_cooke, [exp_corr[i, 2]], [y_pos[i] - 0.14];
             color=:darkorange, marker=:diamond, markersize=(is_dm ? 6 : 4), label="")
end

p1 = plot(p_mcda, p_cooke; layout=(1, 2), size=(960, 410), margin=5Plots.mm)
png_figure(p1)
```

```@raw html
<div id="fig-plural-mcda-cooke">
```

![](14_adaptation_portfolio_governance_files/figure-commonmark/fig-plural-mcda-cooke-output-1.png)

Figure 1: Left: PROMETHEE II net outranking flow across the four
IPBES/Mace conservation value frames, demonstrating the complete rank
reversal of high-leverage editing from first (Instrumental) to last
(Precautionary) while the diversified gated portfolio remains
consistently robust. Right: Cooke Classical Model 5th–50th–95th
percentile elicited intervals across five experts, performance-weighted
Decision Maker (DM), and equal-weight (EW) pool for unmeasured
multi-scale claim unsoundness and cross-project tail correlation.

```@raw html
</div>
```

### Stage 3: Correlated-Tail CVaR & Minimax Portfolio Optimisation

Moving from archetype rankings to continuous capital allocation,
`Stage 3` formulates an exact convex portfolio problem in
`ConservationPlanning.jl` solved by `HiGHS` across eight UK ecological
intervention projects spanning four classes — planting
(`sphagnum_microprop`, `marram_dune_planting`), stocking
(`charr_split_surrogate`, `beaver_riparian_stocking`), molecular
(`ash_dsrna_foliar`, `bee_antiviral_symbiont`), and editing
(`oak_crispr_tolerance`, `biocontrol_gene_payload`) — subject to a GBP
22.0M budget and four national resilience targets (`upland_carbon_peat`,
`coastal_protection`, `woodland_canopy`, `freshwater_cold_refugia`).
Across 40 Gaussian-copula correlated scenarios, we compare Risk-Neutral
($\lambda = 0$), Balanced ($\lambda = 0.5$), Pure $\text{CVaR}_{0.95}$
($\lambda = 1.0$; Rockafellar and Uryasev (2000)), and Robust Minimax
Shortfall portfolios under four systemic stress regimes: independent
tails ($\rho_{\text{tail}} = 0.0$), baseline correlation
($\rho_{\text{tail}} = 0.35$), high correlation
($\rho_{\text{tail}} = 0.75$), and baseline correlation coupled with a
cross-project social-licence precedent shock penalising biotechnology
and editing projects whenever a severe adverse tail occurs.

``` julia
pf = res.stages.portfolio
regimes = [
    ("Independent tails (rho = 0.00)", pf.rho_zero),
    ("Baseline correlation (rho = 0.35)", pf.rho_baseline),
    ("High correlation (rho = 0.75)", pf.rho_high),
    ("Precedent shock (rho = 0.35 + shock)", pf.precedent_shock),
]

port_rows = [
    [lbl, pr.expected_loss_rn, pr.expected_loss_cvar,
     pr.tail_cvar_rn, pr.tail_cvar_opt, 100.0 * pr.cvar_tail_reduction,
     pr.worst_loss_rn, pr.worst_loss_rob]
    for (lbl, pr) in regimes
]

md_table(["Systemic stress regime", "E[loss] RN", "E[loss] CVaR",
          "CVaR_0.95 RN", "CVaR_0.95 Opt", "Tail cut (%)",
          "Worst RN", "Worst Minimax"],
         port_rows; digits=4)
```

| Systemic stress regime | E\[loss\] RN | E\[loss\] CVaR | CVaR_0.95 RN | CVaR_0.95 Opt | Tail cut (%) | Worst RN | Worst Minimax |
|:---|---:|---:|---:|---:|---:|---:|---:|
| Independent tails (rho = 0.00) | 0.0 | 0.0 | 0.0 | 0.0 | 33.4364 | 0.0 | 0.0 |
| Baseline correlation (rho = 0.35) | 0.0106 | 0.0195 | 0.1349 | 0.1193 | 11.5463 | 0.2324 | 0.1242 |
| High correlation (rho = 0.75) | 0.0464 | 0.0664 | 0.3353 | 0.2865 | 14.5361 | 0.3601 | 0.2966 |
| Precedent shock (rho = 0.35 + shock) | 0.1575 | 0.1923 | 0.6679 | 0.5751 | 13.8948 | 0.6973 | 0.5751 |

Three structural findings emerge directly from the HiGHS solutions:

- **Diversification works only while tails remain weakly correlated.**
  Under $\rho_{\text{tail}} = 0.00$, the GBP 22.0M portfolio completely
  eliminates target shortfall ($\text{CVaR}_{0.95} = 0.0000$). Raising
  $\rho_{\text{tail}}$ to `0.35` and `0.75` pushes risk-neutral
  $\text{CVaR}_{0.95}$ to `0.1349` and `0.3353` respectively, directly
  echoing Ando and Mallory (2012) on the fragility of naive targeting
  under correlated climate uncertainty.
- **Convex CVaR optimisation buys substantial tail protection cheaply.**
  Across correlated regimes, pure CVaR optimisation cuts worst-5%
  shortfall by `11.5%` (at $\rho = 0.35$, reducing $\text{CVaR}_{0.95}$
  from `0.1349` to `0.1193`), `14.5%` (at $\rho = 0.75$, from `0.3353`
  to `0.2865`), and `13.9%` under precedent coupling (`0.6679` to
  `0.5751`), while adding only `0.0089`–`0.0348` to mean expected
  shortfall.
- **Precedent coupling triggers a decisive shift towards reversible
  refugia.** When an adverse tail shock spills across molecular and
  editing classes, tail shortfall jumps nearly fivefold relative to the
  independent-legitimacy baseline (`0.5751` vs `0.1193`). The
  CVaR-optimal portfolio responds by divesting completely from
  `ash_dsrna_foliar` (`0.58 -> 0.00`) and scaling up reversible habitat
  and surrogate-stocking projects: `marram_dune_planting` rises to full
  funding (`1.00`), `sphagnum_microprop` reaches `0.92`,
  `beaver_riparian_stocking` holds at `1.00`, and
  `charr_split_surrogate` surges from `0.15` (at $\rho = 0$) to `0.57`.

``` julia
reg_short = ["rho=0.00", "rho=0.35", "rho=0.75", "rho=0.35\n+ Shock"]
x_reg = 1:4
cvar_rn_v = [r[2].tail_cvar_rn for r in regimes]
cvar_opt_v = [r[2].tail_cvar_opt for r in regimes]
rob_v = [r[2].worst_loss_rob for r in regimes]

p_cvar = plot(; xticks=(x_reg, reg_short), ylabel="Portfolio target shortfall loss",
              title="Tail Shortfall Erosion Under Correlation & Shock",
              ylims=(-0.02, 0.76), legend=:topleft, legendfontsize=8)
plot!(p_cvar, x_reg, cvar_rn_v; label="Risk-Neutral CVaR_0.95", color=:firebrick,
      marker=:square, markersize=6, linewidth=2.4)
plot!(p_cvar, x_reg, cvar_opt_v; label="CVaR-Optimal CVaR_0.95", color=:navy,
      marker=:circle, markersize=6, linewidth=2.6)
plot!(p_cvar, x_reg, rob_v; label="Robust Minimax worst loss", color=:teal,
      linestyle=:dash, marker=:diamond, markersize=5, linewidth=2.0)

# Right panel: class-level CVaR-optimal funding shares (projects 1:2 planting, 3:4 stocking, 5:6 molecular, 7:8 editing)
cls_plant = [sum(r[2].sol_cvar_pure.selected[1:2]) for r in regimes]
cls_stock = [sum(r[2].sol_cvar_pure.selected[3:4]) for r in regimes]
cls_molec = [sum(r[2].sol_cvar_pure.selected[5:6]) for r in regimes]
cls_edit  = [sum(r[2].sol_cvar_pure.selected[7:8]) for r in regimes]

p_alloc = plot(; xticks=(x_reg, reg_short),
               ylabel="Summed fractional allocation (max 2.0/class)",
               title="CVaR-Optimal Reallocation Across Classes",
               ylims=(-0.05, 2.68), legend=:top, legend_columns=2, legendfontsize=7)
plot!(p_alloc, x_reg, cls_plant; label="Planting (sphag., marram)", color=:forestgreen,
      marker=:circle, markersize=6, linewidth=2.4)
plot!(p_alloc, x_reg, cls_stock; label="Stocking (charr, beaver)", color=:navy,
      marker=:diamond, markersize=6, linewidth=2.4)
plot!(p_alloc, x_reg, cls_molec; label="Molecular (ash, bee)", color=:darkorange,
      marker=:square, markersize=6, linewidth=2.2)
plot!(p_alloc, x_reg, cls_edit; label="Editing (oak, biocontrol)", color=:firebrick,
      marker=:utriangle, markersize=6, linewidth=2.2)

p2 = plot(p_cvar, p_alloc; layout=(1, 2), size=(960, 400), margin=5Plots.mm)
png_figure(p2)
```

```@raw html
<div id="fig-cvar-portfolio">
```

![](14_adaptation_portfolio_governance_files/figure-commonmark/fig-cvar-portfolio-output-1.png)

Figure 2: Left: Worst-5% tail shortfall (CVaR_0.95) for Risk-Neutral
versus Pure CVaR portfolios and Minimax worst-case loss across
increasing tail correlation and cross-project precedent coupling. Right:
CVaR-optimal fractional project allocations summed by intervention class
(out of 2.00 maximum per two-project class), showing capital rotating
out of exposed molecular/editing projects into reversible planting and
stocking refugia under systemic stress.

```@raw html
</div>
```

### Stage 4: VOI Field-Trial Design & TA4 Scientific Verification Triage

`Stage 4` evaluates the information value of both **field-trial
designs** (`EcologicalMonitoring.baci_power` coupled with
`DecisionAnalysis.evsi`) and **TA4 pre-deployment scientific
verification** (Ioannidis PPV, Blackwell garbling checks, and dynamic
Goodhart decay of automated upload screens).

``` julia
ver = res.stages.verification
trial_rows = [
    ["Before-After Control-Impact (BACI)", ver.baci_power.power, 4.5,
     ver.evsi_baci, ver.enbs_baci],
    ["Randomised Controlled Trial (RCT)", ver.rct_power.power, 4.2,
     ver.evsi_rct, ver.enbs_rct],
    ["Control-Impact (CI, post-only)", nothing, 1.8, ver.evsi_ci, ver.enbs_ci],
    ["After-only monitoring", nothing, 0.8, ver.evsi_after, ver.enbs_after],
    ["Perfect information ceiling (EVPI)", nothing, 0.0, ver.evpi_trial, ver.evpi_trial],
]

md_table(["Field-trial design", "Analytical power", "Cost", "EVSI", "Net benefit (ENBS)"],
         trial_rows; digits=3)
```

| Field-trial design | Analytical power | Cost | EVSI | Net benefit (ENBS) |
|:---|---:|---:|---:|---:|
| Before-After Control-Impact (BACI) | 0.841 | 4.5 | 8.579 | 4.079 |
| Randomised Controlled Trial (RCT) | 0.155 | 4.2 | 3.33 | -0.87 |
| Control-Impact (CI, post-only) | \- | 1.8 | 0.0 | -1.8 |
| After-only monitoring | \- | 0.8 | 0.0 | -0.8 |
| Perfect information ceiling (EVPI) | \- | 0.0 | 15.56 | 15.56 |

The live field-trial results confirm both Christie et al. (2019) and
McDonald-Madden et al. (2010):

- Because site heterogeneity ($\sigma_{\text{site}} = 0.55$) exceeds
  observation error ($\sigma_{\text{obs}} = 0.40$), paired BACI with
  four pre-treatment and four post-treatment surveys cancels baseline
  site variation and reaches analytical power `0.841`, whereas an
  unpaired post-heavy RCT with only one pre-treatment survey drops to
  `0.155`.
- Against a trial-design EVPI ceiling of `15.56` utility points, **BACI
  is the sole design achieving positive Expected Net Benefit of
  Sampling** (`EVSI = 8.579`, `ENBS = +4.079`). RCT recovers
  `EVSI = 3.330` (below its `4.2` cost, `ENBS = -0.870`), while
  confounded CI and After-only designs produce essentially zero decision
  value (`EVSI = 0.000`, `ENBS = -1.800` and `-0.800`), confirming that
  cheap, biased monitoring wastes funds and risks false reassurance.

Turning to **TA4 scientific verification triage**, Ioannidis (2005)’s
Positive Predictive Value formula under pre-study odds $R = 0.5$ and
$\alpha = 0.05$ shows that the empirical underpowered/QRP regime
(`power = 0.21`, bias $u = 0.30$; Button et al. (2013); Fraser et al.
(2018)) yields **$\text{PPV} = 0.400$** — three out of five nominally
significant ecological claims are false positives. Pre-registered,
well-powered TA4 protocols (`power = 0.80`, $u = 0.10$) lift PPV to
**`0.739`**. Within the 3-state verification triage problem
(`evpi_triage = 18.082`, baseline prior unsound rate `0.30`):

- **Deep independent analytical re-analysis** (containerised
  re-execution plus model-sensitivity auditing; cost `3.5`) yields
  `EVSI = 10.068` and **`ENBS = +6.568`**.
- **Automated FAIR metadata/container upload screening** (cost `0.3`) is
  verified mathematically via `DecisionAnalysis.is_garbling_of` to be an
  exact **Blackwell garbling** of deep re-analysis
  (`auto_is_garbling_of_deep = true`). Even in review cycle 1, its EVSI
  is only `0.379` (`ENBS = +0.079`), and under Goodhart gaming decay
  (`0.25 cycle^-1`), its decision value collapses to **`0.000`** from
  cycle 2 through cycle 5.

### Stage 5: Programme-Level Governance Decision, Credal Robustness & Info-Gap

Finally, `Stage 5` evaluates five programme-level governance postures
across four joint systemic uncertainty states crossing tail correlation
(`low_corr` vs `high_corr`) with social-licence precedent coupling
(`independent` vs `coupled_shock`). To guard against single-prior
overconfidence, `DecisionAnalysis` tests six distinct decision criteria
— MaxExpectedUtility (`MEU`), `MinimaxRegret`, tail `CVaR(25%)`,
`GammaMaximin` and `EAdmissible` over a 4-vertex `CredalSet`, and
`info_gap_robustness` at critical performance threshold `60.0` (Ben-Haim
2006; Regan et al. 2005).

``` julia
gov = res.stages.governance
gov_rows = [
    [gov.payoff.actions[i],
     gov.meu.scores[i],
     gov.minimax_regret.scores[i],
     gov.cvar25.scores[i],
     gov.gamma_maximin.scores[i],
     gov.info_gap.robustness[i],
     gov.payoff.actions[i] in gov.e_admissible.chosen]
    for i in eachindex(gov.payoff.actions)
]

md_table(["Programme governance strategy", "MEU", "Max regret", "CVaR(25%)",
          "Gamma-Maximin", "Info-gap alpha_hat", "E-admissible"],
         gov_rows; digits=2)
```

| Programme governance strategy | MEU | Max regret | CVaR(25%) | Gamma-Maximin | Info-gap alpha_hat | E-admissible |
|:---|---:|---:|---:|---:|---:|---:|
| `status_quo_unverified` | 24.3 | 58 | 4 | 15.9 | 0 | \- |
| `instrumental_high_leverage` | 42.4 | 68 | -6 | 23.1 | 0 | \- |
| `precautionary_moratorium` | 52.6 | 26 | 48 | 51.1 | 0 | \- |
| `cvar_diversified_baci_triage` | 63.2 | 12 | 50 | 58.1 | 0.13 | \- |
| `plural_adaptive_gated_portfolio` | 70.15 | 5 | 62 | 67.05 | 1 | yes |

`:plural_adaptive_gated_portfolio` — integrating CVaR-diversified
allocation, paired BACI field trials, deep TA4 verification triage, and
TA5 plural value-frame gating — is the **unanimous recommendation across
all six decision rules**: it maximises expected utility (`70.15`),
minimises maximum regret (`5.00` vs `68.00` for
`:instrumental_high_leverage`), protects the worst 25% tail
(`CVaR = 62.00` vs `-6.00`), maximises worst-prior credal expected
utility (`Gamma-Maximin = 67.05`), is the **sole E-admissible policy**
across all four credal vertices (expected utility `67.05`–`73.34`), and
achieves full info-gap robustness ($\hat{\alpha} = 1.00$ at threshold
`60.0`, compared with `0.13` for single-frame
`:cvar_diversified_baci_triage` and `0.00` for all remaining
alternatives).

Optional formal certification is also wired via `CategoricalEcology.jl`:
loading `using CategoricalEcology` activates `certify_case_study(res)`,
which exports exact rational Lean-4-compatible JSON certificates
verifying both the Blackwell garbling identity
$L_{\text{auto}} = G L_{\text{deep}}$
(`"blackwell-monitoring-certificate/1"`) and external-Bayesianity of
logarithmic opinion pooling across plural experts
(`"pooling-bayesianity-certificate/1"`).

## Explicit Knowledge Gaps, Sensitivity & Value of Information

Rather than hiding institutional uncertainty behind fixed point
estimates, `portfolio_governance_spec()` registers all five high- and
medium-priority knowledge gaps alongside the empirical or deliberative
research designs needed to close them.

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_uk_plural_value_weights` | `uk_biotech_value_frame_weights` | `:parametric` | `:epistemic` | `:high` | — | Empirical distributions of weights across instrumental, intrinsic, relational, and precautionary value frames — and where stakeholders hold non-compensatory red lines against gene editing or transmissible agents — are unmeasured across UK publics, landowners, and regulators. | Different value frames reverse optimal go/no-go gates and mitigation spending; imposing a single assumed weight vector risks loss of social licence. | Plural-frame PROMETHEE/ELECTRE I outranking and Schulze aggregation (SocioEcologicalGames) paired with DecisionAnalysis CredalSet opening-up appraisal. | Nationally stratified UK deliberative Q-methodology, discrete-choice experiments, and citizens’ assemblies conducted by ARIA TA5 across intervention classes (molecular, planting, editing, stocking). |
| `gap_multiscale_claim_irreproducibility` | `complex_eco_claim_unsound_rate` | `:parametric` | `:epistemic` | `:high` | — | No empirical benchmark exists for the baseline rate at which complex multi-scale ecological-biotechnology claims fail independent code-and-data re-analysis or lab-to-field translation. | Underestimating the unsound-claim rate leads to under-investment in TA4 independent re-analysis and advances unviable interventions into costly field trials; overestimating it bottlenecks viable conservation tools. | Cooke Classical Model expert elicitation (ExpertElicitation) coupled with Bayesian PPV and verification-triage EVSI sweeping prior unsoundness across \[0.10, 0.65\]. | Prospective randomised audit of a stratified sample of ARIA TA1/TA2/TA3 submissions executing independent containerised re-analysis plus blinded external-validity checks against subsequent contained and field trials. |
| `gap_portfolio_tail_risk_correlation` | `portfolio_tail_risk_correlation` | `:parametric` | `:epistemic` | `:high` | — | The correlation of ecological and regulatory tail risks (rho_tail) across simultaneous interventions deployed across UK landscapes has never been empirically estimated. | High positive tail correlation collapses portfolio diversification gains (AndoMallory2012), causing CVaR_0.95 losses to spike and shifting the optimal mix toward low-correlation, reversible interventions. | Parametric Gaussian-copula tail-correlation sweep over rho_tail in \[0.0, 0.85\] inside the ConservationPlanning + HiGHS CVaR portfolio optimiser and info-gap robustness curve. | Structured expert elicitation (IDEA protocol) paired with coupled UK climate-extreme and trophic-overlap scenario modelling across candidate intervention pairs (ARIA TA3/TA5 joint systemic risk register). |
| `gap_verification_screen_goodhart` | `automated_screen_gaming_decay` | `:parametric` | `:epistemic` | `:medium` | — | The rate at which Goodhart-style adaptation erodes the diagnostic value of automated FAIR metadata and container-execution checks for underlying scientific soundness over repeated programme cycles is unquantified. | Over-reliance on automated checks after teams adapt to pass them creates a false sense of verification while unsound claims pass into portfolio decisions. | Dynamic multi-cycle decay of automated upload-screen likelihood ratio coupled with Blackwell garbling checks and verification-triage EVSI over cycles 1 to 5. | Longitudinal tracking of discrepancy rates between automated TA4 upload validation passes and randomised blinded independent re-analyses across successive ARIA milestone gates. |
| `gap_social_licence_precedent_coupling` | `structural` | `:structural` | `:epistemic` | `:high` | — | Structural uncertainty over cross-project precedent coupling: how an unanticipated non-target harm or contested deployment in one intervention class alters regulatory approval and public acceptance for unrelated classes. | Strong cross-project precedent coupling transforms independent project go/no-go gates into a coupled systemic-risk game where one premature deployment can halt the entire national portfolio. | Competing structural models (independent project legitimacy versus coupled portfolio-wide social-licence shock) evaluated via HiGHS CVaR stress scenarios and DecisionAnalysis EVPPI. | Comparative policy-process tracing of UK and EU biotechnology controversies combined with longitudinal public-trust vignette experiments testing spillover across ecological intervention classes (ARIA TA5). |

Each gap directly informs programme design in the live model:

1.  **Unmeasured UK plural value weights & red lines
    (`:gap_uk_plural_value_weights`, `:high`)**: Treated via 4-frame
    PROMETHEE/ELECTRE I outranking and Schulze/Condorcet social choice.
    Because `:editing_high_leverage` drops from \#1 to \#5 across
    plausible UK value frames, closing down governance to a single
    instrumental weight vector risks immediate loss of social licence;
    TA5 deliberative Q-methodology and citizens’ assemblies are required
    to map empirical weight distributions and non-compensatory vetoes.
2.  **Multi-scale ecological-biotechnology claim irreproducibility
    (`:gap_multiscale_claim_irreproducibility`, `:high`)**: Treated via
    Cooke expert elicitation (`median = 0.325`), the 5-expert credal
    set, and a live triage EVSI sweep across
    $p_{\text{unsound}} \in [0.10, 0.65]$. As computed below, deep
    independent TA4 re-analysis maintains high positive EVSI
    (`8.33`–`11.37`, net benefit `+4.83` to `+7.87`) across the *entire*
    plausible range, whereas automated upload screening delivers zero
    EVSI whenever $p_{\text{unsound}} \le 0.20$.
3.  **Cross-intervention tail-risk correlation
    (`:gap_portfolio_tail_risk_correlation`, `:high`)**: Treated via the
    HiGHS Gaussian-copula sweep across
    $\rho_{\text{tail}} \in \{0.00, 0.35, 0.75\}$ and Cooke elicitation
    (`median = 0.381`). Even modest positive correlation destroys naive
    diversification and justifies convex CVaR budgeting.
4.  **Goodhart decay of automated verification screens
    (`:gap_verification_screen_goodhart`, `:medium`)**: Treated via
    dynamic exponential garbling over review cycles 1–5. Once teams
    adapt to automated manifest checks, cycle-2 EVSI collapses to
    `0.000`, proving that randomised blinded re-analysis must remain
    permanently funded inside TA4 rather than replaced by static
    automated pipelines.
5.  **Cross-project social-licence precedent coupling
    (`:gap_social_licence_precedent_coupling`, `:high`,
    `:structural`)**: Treated via the coupled precedent-shock HiGHS
    stress test (which raises $\text{CVaR}_{0.95}$ nearly fivefold from
    `0.1193` to `0.5751`) and top-level EVPPI. Remarkably, top-level
    governance `EVPI = 1.50` while individual
    `EVPPI(tail_correlation) = 0.0` and
    `EVPPI(precedent_coupling) = 0.0`: only resolving *both* systemic
    risk axes simultaneously in favour of the benign
    `:low_corr_independent` state could ever justify dropping plural
    adaptive gating in favour of `:instrumental_high_leverage` (`82.0`
    vs `77.0`).

``` julia
# Left panel: VOI bar comparison (Trial designs + TA4 Verification & Goodhart cycle 1 vs 5)
voi_labels = ["BACI", "RCT", "CI", "After-\nonly",
              "TA4\nDeep", "Auto\ncyc. 1", "Auto\ncyc. 2-5"]
evsi_vals = [ver.evsi_baci, ver.evsi_rct, ver.evsi_ci, ver.evsi_after,
             ver.evsi_deep_reanalysis, ver.evsi_auto_by_cycle[1], ver.evsi_auto_by_cycle[end]]
enbs_vals = [ver.enbs_baci, ver.enbs_rct, ver.enbs_ci, ver.enbs_after,
             ver.enbs_deep_reanalysis,
             ver.evsi_auto_by_cycle[1] - 0.3,
             ver.evsi_auto_by_cycle[end] - 0.3]

x_v = collect(1:length(voi_labels))
p_voi = plot(; xticks=(x_v, voi_labels), xtickfontsize=8,
             ylabel="Decision value (utility points)",
             title="Trial & Verification VOI (EVSI vs Net ENBS)",
             ylims=(-2.8, 12.2), legend=:topleft, legendfontsize=8)
hline!(p_voi, [0.0]; color=:black, linewidth=1, label="")
bar!(p_voi, x_v .- 0.18, evsi_vals; bar_width=0.34, color=:steelblue,
     alpha=0.88, label="EVSI (gross info value)")
bar!(p_voi, x_v .+ 0.18, enbs_vals; bar_width=0.34,
     color=[v >= 0 ? :forestgreen : :firebrick for v in enbs_vals],
     alpha=0.88, label="ENBS (net of cost)")

# Right panel: Sensitivity of TA4 triage EVSI across prior unsoundness gap [0.10, 0.65]
DA = EcologicalCaseStudies.DecisionAnalysis
pu_grid = collect(0.10:0.05:0.65)
evpi_pu = Float64[]
evsi_deep_pu = Float64[]
evsi_auto_pu = Float64[]
for pu in pu_grid
    pr = Float64[(1.0 - pu) * 0.62, (1.0 - pu) * 0.38, pu]
    dp_u = DA.DecisionProblem(ver.triage_problem.payoff,
                              DA.FiniteBelief(ver.triage_problem.payoff.states, pr);
                              baseline=:reject_claim)
    push!(evpi_pu, max(0.0, Float64(DA.evpi(dp_u))))
    push!(evsi_deep_pu, max(0.0, Float64(DA.evsi(dp_u, ver.exp_deep_reanalysis))))
    push!(evsi_auto_pu, max(0.0, Float64(DA.evsi(dp_u, ver.exp_automated_screen))))
end

p_sens = plot(; xlabel="Prior unsound claim rate (knowledge gap range)",
              ylabel="Verification triage value (utility points)",
              title="TA4 Triage VOI Across Claim Irreproducibility Gap",
              xlims=(0.08, 0.67), ylims=(-0.5, 31.5), legend=:topleft, legendfontsize=8)
plot!(p_sens, pu_grid, evpi_pu; label="EVPI ceiling", color=:gray35,
      linestyle=:dash, linewidth=2.0)
plot!(p_sens, pu_grid, evsi_deep_pu; label="Deep TA4 re-analysis EVSI", color=:navy,
      marker=:circle, markersize=4, linewidth=2.5)
plot!(p_sens, pu_grid, evsi_auto_pu; label="Automated upload screen (c1) EVSI",
      color=:darkorange, marker=:square, markersize=4, linewidth=2.2)
hline!(p_sens, [ver.exp_deep_reanalysis.cost]; color=:firebrick, linestyle=:dot,
       linewidth=1.8, label="Deep re-analysis cost (3.5)")
vline!(p_sens, [res.metrics[:cooke_unsound_median]]; color=:teal, linestyle=:dashdot,
       linewidth=1.5, label="Cooke DM median (0.325)")

p3 = plot(p_voi, p_sens; layout=(1, 2), size=(960, 400), margin=5Plots.mm)
png_figure(p3)
```

```@raw html
<div id="fig-voi-goodhart-governance">
```

![](14_adaptation_portfolio_governance_files/figure-commonmark/fig-voi-goodhart-governance-output-1.png)

Figure 3: Left: Expected Value of Sample Information (EVSI) and Expected
Net Benefit of Sampling (ENBS) for field-trial designs and TA4
verification triage, showing that only BACI and deep independent
re-analysis achieve substantial positive ENBS while automated upload
screening collapses under Goodhart decay from cycle 1 (0.38) to cycles
2-5 (0.00). Right: Sensitivity of TA4 verification triage EVPI and EVSI
across the unmeasured prior unsoundness gap \[0.10, 0.65\], showing that
deep re-analysis exceeds its cost (3.5) across the entire plausible
range.

```@raw html
</div>
```

### Wave 7 Diagnostics: Plural Value-Frame VOI, Goodhart Multitask Agency & Causal Trial Calibration

Three Wave 7 pure-MIT diagnostics deepen Case Study 14’s TA3–TA5
governance synthesis directly on the live portfolio and verification
objects:

- **Plural Value-Frame VOI (`DecisionAnalysis.value_frame_voi`):**
  Evaluating the 5-action portfolio simultaneously across
  `:instrumental`, `:systemic`, and `:precautionary` stakeholder payoff
  tables confirms `all_frames_agree = false`: `:instrumental` chooses
  `:instrumental_high_leverage` (`EVPI = 0.00`), whereas `:systemic`
  (`EVPI = 1.50`) and `:precautionary` (`EVPI = 0.00`) both choose
  `:plural_adaptive_gated_portfolio` (with `guardrailed_evpi = 0.00`
  once Safe Minimum Standards are binding).
- **Holmström–Milgrom Goodhart agency audit
  (`SocioEcologicalGames.goodhart_blackwell_audit`):** Pairing Case 14’s
  automated upload screen (`exp_automated_screen`) against deep
  independent TA4 re-analysis (`exp_deep_reanalysis`) in a
  `MultitaskAgencyGame` proves mathematically that relying on the
  garbled automated screen (`is_garbling = true`) induces effort
  diversion out of unmeasured scientific rigour
  (`resilience_effort_loss > 0`, `coerced_resilience_induced = true`).
- **Causal trial-design calibration (`case_causal_trial_audit` via
  `EcologicalCausalInference.jl`):** Mapping confounding bias and
  estimator noise across `[:ci, :baci, :synthetic_control, :rct]`
  directly into `DecisionAnalysis.Experiment` likelihood kernels
  (`EVPI = 15.56`) shows monotonic Blackwell deficiency reduction
  (`0.442 -> 0.387 -> 0.287 -> 0.000`) and a dramatic ENBS progression
  from Control–Impact (`-0.014`, net negative!) through BACI (`+0.176`)
  and Synthetic Control (`+4.306`) to RCT (`+10.145`).

``` julia
vf14 = res.stages.governance.value_frame_voi
ct14 = case_causal_trial_audit(res)
SEG = EcologicalCaseStudies.SocioEcologicalGames
ag14 = SEG.MultitaskAgencyGame(;
    v_obs = 1.6, v_res = 1.0, c_11 = 1.0, c_12 = 0.65, c_22 = 1.0,
    sigma_obs = 0.35, sigma_audit = 0.45, risk_aversion = 1.2,
    intrinsic_obs = 0.05, intrinsic_res = 0.25,
)
gh14 = SEG.goodhart_blackwell_audit(
    ag14, ver.exp_automated_screen, ver.exp_deep_reanalysis; deficiency_scale = 6.0
)

w7_rows14 = [
    ["Value-frame optimal actions (instr. / syst. / prec.)",
     join(string.(vf14.optimal_actions), " / "),
     "all_frames_agree = $(vf14.all_frames_agree); EVPI by frame = $(round.(vf14.evpi; digits = 2))"],
    ["Goodhart agency audit (auto upload vs. deep TA4)",
     "def = $(round(gh14.deficiency; digits = 3)) (garb = $(gh14.is_garbling))",
     "Effort loss = $(round(gh14.resilience_effort_loss; digits = 3)); welfare loss = $(round(gh14.welfare_loss_from_proxy; digits = 3)); coerced = $(gh14.coerced_resilience_induced)"],
    ["Causal trial VOI: CI (bias = 0.40, def = $(round(ct14.by_design[:ci].blackwell_deficiency; digits = 3)))",
     "EVSI = $(round(ct14.by_design[:ci].evsi; digits = 2))",
     "ENBS = $(round(ct14.by_design[:ci].enbs; digits = 3)) (confounding wipes out net value)"],
    ["Causal trial VOI: BACI / Synth. Control / RCT",
     "ENBS: +$(round(ct14.by_design[:baci].enbs; digits = 2)) / +$(round(ct14.by_design[:synthetic_control].enbs; digits = 2)) / +$(round(ct14.by_design[:rct].enbs; digits = 2))",
     "Deficiency vs RCT: $(round(ct14.by_design[:baci].blackwell_deficiency; digits = 3)) / $(round(ct14.by_design[:synthetic_control].blackwell_deficiency; digits = 3)) / 0.000 (EVPI = $(round(ct14.evpi; digits = 2)))"],
]
md_table(["Wave 7 diagnostic (Portfolio Governance)", "Result", "Institutional implication"], w7_rows14; digits = 3)
```

| Wave 7 diagnostic (Portfolio Governance) | Result | Institutional implication |
|:---|---:|---:|
| Value-frame optimal actions (instr. / syst. / prec.) | instrumental*high*leverage / plural*adaptive*gated*portfolio / plural*adaptive*gated*portfolio | all*frames*agree = false; EVPI by frame = \[0.0, 1.5, 0.0\] |
| Goodhart agency audit (auto upload vs. deep TA4) | def = 0.31 (garb = true) | Effort loss = 0.25; welfare loss = 0.108; coerced = true |
| Causal trial VOI: CI (bias = 0.40, def = 0.442) | EVSI = 1.79 | ENBS = -0.014 (confounding wipes out net value) |
| Causal trial VOI: BACI / Synth. Control / RCT | ENBS: +0.18 / +4.31 / +10.15 | Deficiency vs RCT: 0.387 / 0.287 / 0.000 (EVPI = 15.56) |

Together, these five stages demonstrate why technical ecological
optimisation cannot succeed without institutional governance design:
diversified CVaR portfolios, paired BACI field trials, sustained deep
TA4 re-analysis resistant to Goodhart decay, and TA5 plural value-frame
gating reinforce one another to produce the sole E-admissible,
info-gap-robust national strategy.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-AndoMallory2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ando, Amy W., and Mindy L. Mallory. 2012. “Optimal Portfolio Design to Reduce Climate-Related Conservation Uncertainty in the Prairie Pothole Region.” *Proceedings of the National Academy of Sciences* 109 (17): 6484–89. <https://doi.org/10.1073/pnas.1114653109>.

```@raw html
</div>
```

```@raw html
<div id="ref-Baker2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Baker, Monya. 2016. “1,500 Scientists Lift the Lid on Reproducibility.” *Nature* 533 (7604): 452–54. <https://doi.org/10.1038/533452a>.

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
<div id="ref-Button2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Button, Katherine S., John P. A. Ioannidis, Claire Mokrysz, et al. 2013. “Power Failure: Why Small Sample Size Undermines the Reliability of Neuroscience.” *Nature Reviews Neuroscience* 14 (5): 365–76. <https://doi.org/10.1038/nrn3475>.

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
<div id="ref-Christie2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Christie, Alec P., Tatsuya Amano, Philip A. Martin, Gorm E. Shackelford, Benno I. Simmons, and William J. Sutherland. 2019. “Simple Study Designs in Ecology Produce Inaccurate Estimates of Biodiversity Responses.” *Journal of Applied Ecology* 56 (12): 2742–54. <https://doi.org/10.1111/1365-2664.13499>.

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
<div id="ref-Fraser2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fraser, Hannah, Tim Parker, Shinichi Nakagawa, Ashley Barnett, and Fiona Fidler. 2018. “Questionable Research Practices in Ecology and Evolution.” *PLOS ONE* 13 (7): e0200303. <https://doi.org/10.1371/journal.pone.0200303>.

```@raw html
</div>
```

```@raw html
<div id="ref-Gregory2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Gregory, Robin, Lee Failing, Michael Harstone, Graham Long, Tim McDaniels, and Dan Ohlson. 2012. *Structured Decision Making: A Practical Guide to Environmental Management Choices*. Wiley-Blackwell. <https://doi.org/10.1002/9781444398557>.

```@raw html
</div>
```

```@raw html
<div id="ref-GuilleraArroita2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Guillera-Arroita, Gurutzeta, and José J. Lahoz-Monfort. 2012. “Designing Studies to Detect Differences in Species Occupancy: Power Analysis Under Imperfect Detection.” *Methods in Ecology and Evolution* 3 (5): 860–69. <https://doi.org/10.1111/j.2041-210X.2012.00225.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ioannidis2005" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Ioannidis, John P. A. 2005. “Why Most Published Research Findings Are False.” *PLoS Medicine* 2 (8): e124. <https://doi.org/10.1371/journal.pmed.0020124>.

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
<div id="ref-KeeneyRaiffa1993" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Keeney, Ralph L., and Howard Raiffa. 1993. *Decisions with Multiple Objectives: Preferences and Value Trade-Offs*. Cambridge University Press. <https://doi.org/10.1017/CBO9781139174084>.

```@raw html
</div>
```

```@raw html
<div id="ref-LeggNagy2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Legg, Colin J., and Laszlo Nagy. 2006. “Why Most Conservation Monitoring Is, but Need Not Be, a Waste of Time.” *Journal of Environmental Management* 78 (2): 194–99. <https://doi.org/10.1016/j.jenvman.2005.04.016>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mace2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mace, Georgina M. 2014. “Whose Conservation?” *Science* 345 (6204): 1558–60. <https://doi.org/10.1126/science.1254704>.

```@raw html
</div>
```

```@raw html
<div id="ref-Maxwell2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Maxwell, Sean L., Jonathan R. Rhodes, Michael C. Runge, Hugh P. Possingham, Chooi Fei Ng, and Eve McDonald-Madden. 2015. “How Much Is New Information Worth? Evaluating the Financial Benefit of Resolving Management Uncertainty.” *Journal of Applied Ecology* 52 (1): 12–20. <https://doi.org/10.1111/1365-2664.12373>.

```@raw html
</div>
```

```@raw html
<div id="ref-McDonaldMadden2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

McDonald-Madden, Eve, Peter W. J. Baxter, Richard A. Fuller, et al. 2010. “Monitoring Does Not Always Count.” *Trends in Ecology & Evolution* 25 (10): 547–50. <https://doi.org/10.1016/j.tree.2010.07.002>.

```@raw html
</div>
```

```@raw html
<div id="ref-Meurisse2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Meurisse, Nicolas, Bruce G. Marcot, Owen Woodberry, Barbara I. P. Barratt, and Jacqui H. Todd. 2022. “Risk Analysis Frameworks Used in Biological Control and Introduction of a Novel Bayesian Network Tool.” *Risk Analysis* 42 (6): 1255–76. <https://doi.org/10.1111/risa.13812>.

```@raw html
</div>
```

```@raw html
<div id="ref-Michener2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Michener, William K. 2015. “Ecological Data Sharing.” *Ecological Informatics* 29: 33–44. <https://doi.org/10.1016/j.ecoinf.2015.06.010>.

```@raw html
</div>
```

```@raw html
<div id="ref-Morey2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Morey, Richard D., Christopher D. Chambers, Peter J. Etchells, et al. 2016. “The Peer Reviewers’ Openness Initiative: Incentivizing Open Research Practices Through Peer Review.” *Royal Society Open Science* 3 (1): 150547. <https://doi.org/10.1098/rsos.150547>.

```@raw html
</div>
```

```@raw html
<div id="ref-Nosek2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Nosek, Brian A., George Alter, George C. Banks, et al. 2015. “Promoting an Open Research Culture.” *Science* 348 (6242): 1422–25. <https://doi.org/10.1126/science.aab2374>.

```@raw html
</div>
```

```@raw html
<div id="ref-OpenScienceCollaboration2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Open Science Collaboration. 2015. “Estimating the Reproducibility of Psychological Science.” *Science* 349 (6251): aac4716. <https://doi.org/10.1126/science.aac4716>.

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
<div id="ref-PullinKnight2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pullin, Andrew S., and Teri M. Knight. 2009. “Doing More Good Than Harm: Building an Evidence-Base for Conservation and Environmental Management.” *Biological Conservation* 142 (5): 931–34. <https://doi.org/10.1016/j.biocon.2009.01.010>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pullin2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pullin, Andrew S., Teri M. Knight, David A. Stone, and Kevin Charman. 2004. “Do Conservation Managers Use Scientific Evidence to Support Their Decision-Making?” *Biological Conservation* 119 (2): 245–52. <https://doi.org/10.1016/j.biocon.2003.11.007>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rassweiler2021" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Rassweiler, Andrew, Daniel K. Okamoto, Daniel C. Reed, David J. Kushner, Donna M. Schroeder, and Kevin D. Lafferty. 2021. “Improving the Ability of a BACI Design to Detect Impacts Within a Kelp-Forest Community.” *Ecological Applications* 31 (4): e02304. <https://doi.org/10.1002/eap.2304>.

```@raw html
</div>
```

```@raw html
<div id="ref-Redford2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Redford, Kent H., William Adams, and Georgina M. Mace. 2013. “Synthetic Biology and Conservation of Nature: Wicked Problems and Wicked Solutions.” *PLoS Biology* 11 (4): e1001530. <https://doi.org/10.1371/journal.pbio.1001530>.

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
<div id="ref-Stirling2008" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Stirling, Andy. 2008. “‘Opening up’ and ‘Closing down’: Power, Participation, and Pluralism in the Social Appraisal of Technology.” *Science, Technology, & Human Values* 33 (2): 262–94. <https://doi.org/10.1177/0162243907311265>.

```@raw html
</div>
```

```@raw html
<div id="ref-Stirling2010" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Stirling, Andy. 2010. “Keep It Complex.” *Nature* 468 (7327): 1029–31. <https://doi.org/10.1038/4681029a>.

```@raw html
</div>
```

```@raw html
<div id="ref-Sutherland2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Sutherland, William J., Andrew S. Pullin, Paul M. Dolman, and Teri M. Knight. 2004. “The Need for Evidence-Based Conservation.” *Trends in Ecology & Evolution* 19 (6): 305–8. <https://doi.org/10.1016/j.tree.2004.03.018>.

```@raw html
</div>
```

```@raw html
<div id="ref-Wilkinson2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Wilkinson, Mark D., Michel Dumontier, IJsbrand Jan Aalbersberg, et al. 2016. “The FAIR Guiding Principles for Scientific Data Management and Stewardship.” *Scientific Data* 3: 160018. <https://doi.org/10.1038/sdata.2016.18>.

```@raw html
</div>
```

```@raw html
</div>
```
