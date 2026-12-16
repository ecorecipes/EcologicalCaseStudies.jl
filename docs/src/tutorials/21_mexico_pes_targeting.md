# Mexico PSAH Payments for Ecosystem Services: Additionality, Compliance, and Environmental-vs-Poverty Targeting Trade-Offs
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Quasi-Experimental Additionality, OVB Robustness, and Compliance
    Governance](#quasi-experimental-additionality-ovb-robustness-and-compliance-governance)
  - [Plural-Value Targeting Frontier, `conception_audit`, and Canopy-KPI
    Coercion](#plural-value-targeting-frontier-conception_audit-and-canopy-kpi-coercion)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

Mexico’s national Payments for Hydrological Ecosystem Services program
(*Pago por Servicios Ambientales Hidrológicos*, PSAH), administered by
CONAFOR since 2003, is one of the world’s largest quasi-experimentally
evaluated Payments for Ecosystem Services (PES) initiatives. Comparing
enrolled beneficiary localities against matched rejected-applicant
control localities over 2003–2010, Alix-Garcia et al. (2015) documented
three foundational empirical results:

1.  **Substantial avoided deforestation:** PSAH 5-year conditional
    contracts (`~USD 35 ha^-1 yr^-1`, monitored via satellite canopy
    verification) reduced expected forest-cover loss by **40% to 51%**
    (baseline midpoint **45.5%**) relative to matched rejected
    applicants.
2.  **Modest positive poverty alleviation:** Enrolled communities
    experienced small but statistically positive improvements in
    household wealth and poverty indices (`+0.035 SD` on average).
3.  **A sharp distributional targeting trade-off:** Environmental
    additionality peaked in **high-deforestation-risk localities** near
    agricultural and pasture frontiers (`2.4% yr^-1` baseline clearing
    hazard), whereas household poverty-alleviation gains peaked in
    **high-poverty, moderate-risk localities** (`0.8% yr^-1` baseline
    hazard, `1.85x` poverty-gain multiplier).

This spatial decoupling creates an irreducible policy tension
(Alix-Garcia et al. 2015; Ferraro 2008). Targeting contracts strictly
toward high-deforestation-risk zones maximizes avoided hectares per
dollar spent but diverts funds away from the poorest rural communities;
targeting strictly toward high-poverty zones delivers social equity
gains at substantially lower avoided deforestation. Furthermore, even
with matched rejected-applicant controls, policymakers face residual
time-varying selection bias (Cinelli and Hazlett 2020; VanderWeele and
Ding 2017), off-parcel deforestation leakage inside or adjacent to
enrolled *ejidos* (Ferraro 2008), uncertain post-contract permanence
after 5-year payments expire, and irreducible normative contestation
over the social exchange rate between forest conservation and poverty
alleviation (IPBES 2022; Pascual et al.
2023; Mace 2014).

Case Study 21 (`:mexico_pes_targeting`, category `:published`)
integrates `EcologicalCausalInference`, `SocioEcologicalGames`,
`EcologicalSensitivity`, `DecisionAnalysis` (`ConceptionSet`,
`conception_audit`, `value_frame_voi`, EVPI/EVPPI/EVSI), and
`audit_resilience_side_effects` to formalize both the empirical
effectiveness of PSAH and its plural-value targeting frontier.

## Evidence Base and Parameter Provenance

We load the vignette helpers and inspect Case Study 21’s audited
literature ledger and knowledge-gap register.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = mexico_pes_targeting_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical Mexico PSAH parameters", get(prov.grade_counts, :empirical, 0)],
        ["Proxy-taxon / opportunity-cost parameters", get(prov.grade_counts, :proxy_taxon, 0)],
        ["Explicit :knowledge_gap parameters", get(prov.grade_counts, :knowledge_gap, 0)],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                       | Count |
|:------------------------------------------|------:|
| Total audited parameters                  |    13 |
| Empirical Mexico PSAH parameters          |     8 |
| Proxy-taxon / opportunity-cost parameters |     1 |
| Explicit :knowledge_gap parameters        |     4 |
| Structured KnowledgeGap records           |     5 |

``` julia
print(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Proportional reduction in expected land-cover loss under PSAH contracts** (`psah_deforestation_reduction_frac`) | 0.455 \[0.4, 0.51\] | proportion | `:empirical` | `:mixed` | Mexico PSAH national beneficiary vs. rejected-applicant panel (AlixGarcia2015) — PSAH enrollment reduced expected forest-cover loss by 40-51% (midpoint 45.5%) relative to matched rejected-applicant control localities. | (Alix-Garcia et al. 2015) |
| **Baseline annual deforestation hazard in high-risk eligible localities** (`psah_baseline_annual_loss_high_risk`) | 0.024 \[0.015, 0.038\] | proportion yr^-1 | `:empirical` | `:aleatory` | High-deforestation-risk PSAH applicant stratum (Mexico, 2003-2010) — Localities closer to roads, markets, and pasture frontiers exhibit substantially higher counterfactual clearing rates, driving environmental additionality. | (Alix-Garcia et al. 2015) |
| **Baseline annual deforestation hazard in high-poverty moderate-risk localities** (`psah_baseline_annual_loss_mod_risk`) | 0.008 \[0.004, 0.014\] | proportion yr^-1 | `:empirical` | `:aleatory` | High-poverty / moderate-risk PSAH applicant stratum (Mexico, 2003-2010) — Remote high-marginalization localities have lower baseline forest clearing pressure, reducing avoided hectares per dollar spent. | (Alix-Garcia et al. 2015) |
| **Average household wealth/poverty-index improvement in beneficiary localities** (`psah_poverty_wealth_gain_sd`) | 0.035 \[0.015, 0.06\] | SD | `:empirical` | `:mixed` | Mexico Census locality wealth & poverty panel matched to PSAH cohorts (AlixGarcia2015) — PSAH produced small but statistically significant positive household wealth/poverty-alleviation gains across enrolled communities. | (Alix-Garcia et al. 2015) |
| **Relative poverty-alleviation multiplier in high-poverty moderate-risk localities** (`psah_high_poverty_gain_multiplier`) | 1.85 \[1.3, 2.4\] | dimensionless | `:empirical` | `:mixed` | Distributional heterogeneity across Mexican marginalization strata (AlixGarcia2015) — Household welfare gains from PSAH cash transfers concentrate in high-poverty, moderate-risk localities rather than high-deforestation-risk frontiers. | (Alix-Garcia et al. 2015) |
| **Annual PSAH hydrological ecosystem service payment rate** (`psah_payment_per_ha_usd`) | 35.0 \[27.0, 45.0\] | USD ha^-1 yr^-1 | `:empirical` | `:aleatory` | CONAFOR PSAH national contract schedules (2003-2010) — Standard flat per-hectare payment (~300-400 MXN/ha/yr) for cloud forest and temperate/tropical hydrological priority zones. | (Alix-Garcia et al. 2015) |
| **Standard PSAH conservation contract duration** (`psah_contract_duration_yr`) | 5.0 \[5.0, 5.0\] | yr | `:empirical` | `:aleatory` | CONAFOR PSAH institutional contract design — Conditional annual payments disbursed over a 5-year contract contingent on maintaining forest canopy cover. | (Alix-Garcia et al. 2015) |
| **Annual satellite and field compliance verification probability** (`psah_compliance_monitoring_rate`) | 0.88 \[0.75, 0.96\] | proportion | `:empirical` | `:aleatory` | CONAFOR satellite forest-cover compliance auditing — High conditionality enforcement underpins observed deforestation reductions relative to unconditional subsidies. | (Alix-Garcia et al. 2015; Ferraro 2008) |
| **Estimated landowner clearing opportunity cost in high-risk zones** (`psah_opportunity_cost_high_risk_usd`) | 32.0 \[22.0, 48.0\] | USD ha^-1 yr^-1 | `:proxy_taxon` | `:epistemic` | PES asymmetric-information and agricultural-rent literature — Higher pasture and crop rents near frontier markets tighten enrollment and compliance incentives in high-deforestation-risk localities. *(transfer bias: Heterogeneous private opportunity costs create adverse selection under flat-rate PES payments (Ferraro2008).)* | (Alix-Garcia et al. 2015; Ferraro 2008) |
| **Potential residual time-varying selection bias between enrolled and rejected applicants** (`psah_residual_selection_bias`) | 0.14 \[0.02, 0.32\] | proportion | `:knowledge_gap` | `:epistemic` | Unmeasured time-varying local governance or market shocks in applicant panels — Even when comparing accepted vs. rejected applicants with matching and DiD, unobserved local shocks may shift estimated additionality. | (Alix-Garcia et al. 2015; Cinelli and Hazlett 2020; VanderWeele and Ding 2017) |
| **Off-parcel deforestation leakage/slippage fraction inside or adjacent to enrolled ejidos** (`psah_slippage_leakage_fraction`) | 0.12 \[0.02, 0.28\] | proportion | `:knowledge_gap` | `:epistemic` | Unmeasured spatial spillover of land clearing to unenrolled communal or neighboring parcels — Local agricultural displacement can partially offset on-parcel avoided deforestation, reducing net watershed additionality. | (Alix-Garcia et al. 2015; Ferraro 2008) |
| **Fraction of avoided forest loss persisting after 5-year PSAH payments terminate** (`psah_post_contract_permanence`) | 0.58 \[0.25, 0.85\] | proportion | `:knowledge_gap` | `:epistemic` | Unmeasured long-run permanence beyond 5-year contract expiration — Determines whether PSAH induces durable community forest governance or temporary clearing deferral. | (Alix-Garcia et al. 2015; Ferraro 2008) |
| **Normative social weight placed on poverty alleviation relative to avoided deforestation** (`psah_equity_vs_forest_weight`) | 0.45 \[0.15, 0.8\] | dimensionless | `:knowledge_gap` | `:epistemic` | Plural stakeholder valuation of dual environmental and social-equity mandates — No empirical measurement can resolve how society should weight avoided deforestation against household poverty reduction along the PSAH Pareto frontier. | (Alix-Garcia et al. 2015; IPBES 2022; Pascual et al. 2023; Mace 2014) |

## Multi-Package Mechanistic Analysis

We execute `run_mexico_pes_targeting(seed=2026)` across four integrated
stages: quasi-experimental panel causal inference
(`EcologicalCausalInference`), CONAFOR–landowner contract compliance
(`SocioEcologicalGames`), sensitivity-vs-VOI priority inversion
(`EcologicalSensitivity`), and plural-value targeting with resilience
side-effect auditing (`DecisionAnalysis`).

``` julia
res = run_mexico_pes_targeting(seed=2026)
scen = res.stages.scenario
caus = res.stages.causal_inference
gm = res.stages.socio_ecological_game
sens = res.stages.sensitivity
pvd = res.stages.plural_value_decision
ca = pvd.conception_audit
vf = pvd.value_frame_voi
ra = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / policy benchmark"],
    [
        ["MBACI avoided forest loss (5-yr equiv. pp)", res.metrics[:causal_mbaci_avoided_loss_pp], "SE = $(fmt(res.metrics[:causal_mbaci_se]; digits=2)); implies $(fmt(100 * res.metrics[:causal_implied_reduction_frac]; digits=1))% reduction (AlixGarcia2015: 40-51%)"],
        ["Staggered Callaway-Sant'Anna ATT (pp)", res.metrics[:causal_staggered_att], "Doubly robust across early & late beneficiary cohorts"],
        ["Omitted-variable robustness (RV_q / E-value)", res.metrics[:causal_ovb_rv], "Cinelli-Hazlett RV_q; VanderWeele-Ding E-value = $(fmt(res.metrics[:causal_e_value]; digits=2))"],
        ["Stackelberg agency / landowner payoffs", res.metrics[:stackelberg_agency_payoff], "Leader $(gm.leader_action_name) induces $(gm.follower_action_name) (landowner $(fmt(res.metrics[:stackelberg_landowner_payoff]; digits=1)))"],
        ["Sensitivity-vs-VOI priority inversion", sens.sensitivity_vs_voi.has_priority_inversion, "Macro commodity shock #1 Sobol yet ~0 targeting EVPPI"],
        ["Plural value frames agree?", vf.all_frames_agree, "Env -> $(vf.optimal_actions[1]); Pov -> $(vf.optimal_actions[2]); Bal -> $(vf.optimal_actions[3])"],
        ["Residual normative conflict (post-info)", res.metrics[:conception_residual_normative_conflict], "Unanimous actions = $(Int(res.metrics[:conception_unanimous_count])); regime = $(ca.contestation_regime)"],
        ["Balanced-frame MEU recommendation", res.recommended_action, "EVPI = $(fmt(voi[:evpi]; digits=2)); panel EVSI = $(fmt(voi[:evsi_panel_eval]; digits=2)) vs. canopy $(fmt(voi[:evsi_canopy_audit]; digits=2))"],
        ["Canopy-KPI audit divergence class", ra.divergence_class, "Naive $(ra.naive_action) erodes poverty equity; guardrailed pure: $(ra.guardrailed_pure_action)"],
        ["Guardrail shadow cost (mixed / pure)", ra.shadow_cost_mixed, "Pure shadow cost = $(fmt(ra.shadow_cost_pure; digits=2)); canopy Blackwell def. = $(fmt(ra.proxy_channels[1].blackwell_deficiency; digits=3))"],
    ];
    digits=3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / policy benchmark |
|:---|---:|---:|
| MBACI avoided forest loss (5-yr equiv. pp) | 3.605 | SE = 0.61; implies 45.1% reduction (AlixGarcia2015: 40-51%) |
| Staggered Callaway-Sant’Anna ATT (pp) | 3.668 | Doubly robust across early & late beneficiary cohorts |
| Omitted-variable robustness (RV_q / E-value) | 0.729 | Cinelli-Hazlett RV_q; VanderWeele-Ding E-value = 9.79 |
| Stackelberg agency / landowner payoffs | 82.0 | Leader pareto*community*contract induces comply_conserve (landowner 74) |
| Sensitivity-vs-VOI priority inversion | yes | Macro commodity shock \#1 Sobol yet ~0 targeting EVPPI |
| Plural value frames agree? | \- | Env -\> deforestation*risk*targeting; Pov -\> poverty*first*targeting; Bal -\> constrained*pareto*targeting |
| Residual normative conflict (post-info) | 1.0 | Unanimous actions = 0; regime = coupled*epistemic*normative |
| Balanced-frame MEU recommendation | `constrained_pareto_targeting` | EVPI = 0.77; panel EVSI = 0.3 vs. canopy 0 |
| Canopy-KPI audit divergence class | `active_erosion` | Naive deforestation*risk*targeting erodes poverty equity; guardrailed pure: constrained*pareto*targeting |
| Guardrail shadow cost (mixed / pure) | 11.2 | Pure shadow cost = 14; canopy Blackwell def. = 0.572 |

### Quasi-Experimental Additionality, OVB Robustness, and Compliance Governance

In Stage 1 (`EcologicalCausalInference`), the 30-locality matched
beneficiary versus rejected-applicant panel reproduces the empirical
PSAH forest-loss reduction (Alix-Garcia et al. 2015). Early-cohort MBACI
with CR2 cluster-robust errors recovers `+` 3.61 percentage points of
avoided 5-year forest loss (`SE =` 0.61), corresponding to a **45.1%
reduction** in expected clearing (squarely inside Alix-Garcia et al.
(2015)’s 40–51% empirical range), while doubly robust staggered
Difference-in-Differences (Callaway and Sant’Anna 2021) yields an
overall `ATT = +` 3.67 pp across both enrollment cohorts. Sensitivity
analysis confirms strong confounding resistance ($RV_q =$ 0.729 and
E-value 9.79; Cinelli and Hazlett (2020); VanderWeele and Ding (2017)).
Translating observational versus quasi-experimental designs into
decision-analytic VOI (`compare_causal_designs_voi`; Christie et al.
(2019)) quantifies why rejected-applicant panel designs (`:mbaci`) and
cutoff-lottery RCTs (`:rct`) outperform naive Control–Impact
comparisons:

``` julia
causal_rows = [
    [
        row.design,
        row.bias,
        row.estimator_sd,
        row.cost,
        row.evsi,
        row.enbs,
        row.blackwell_deficiency,
    ] for row in caus.causal_design_voi.rows
]
md_table(
    ["PES evaluation design", "Abs. bias", "Estimator SD", "Cost", "EVSI", "Net ENBS", "Blackwell def. vs RCT"],
    causal_rows;
    digits=3,
)
```

| PES evaluation design | Abs. bias | Estimator SD | Cost | EVSI | Net ENBS | Blackwell def. vs RCT |
|:---|---:|---:|---:|---:|---:|---:|
| `ci` | 0.16 | 0.231 | 0.9 | 2.791 | 1.891 | 0.416 |
| `baci` | 0.024 | 0.196 | 2.0 | 3.517 | 1.517 | 0.384 |
| `mbaci` | 0.008 | 0.064 | 2.8 | 7.849 | 5.049 | 0.141 |
| `rct` | 0.0 | 0.035 | 3.9 | 9.069 | 5.169 | 0.0 |

In Stage 2 (`SocioEcologicalGames`; Holmström and Milgrom (1991);
Ferraro (2008)), the CONAFOR–landowner `StackelbergGame` captures
strategic compliance and leakage incentives. Under
`:flat_untargeted_payment`, landowners’ best response is
`:selective_leakage` (payoff `62` vs. `54` for full compliance),
depressing agency welfare. Committing to
`:pareto_community_contract`—combining stratified risk/poverty
enrollment with leakage-checked conditional compliance—flips landowners’
best response to **:comply_conserve**, achieving the Strong Stackelberg
Equilibrium at agency payoff 82 and landowner payoff 74.

### Plural-Value Targeting Frontier, `conception_audit`, and Canopy-KPI Coercion

Stage 4 (`DecisionAnalysis`) explicitly represents Alix-Garcia et al.
(2015)’s environmental-versus-poverty targeting trade-off as a
three-frame `ConceptionSet` (`:environmental_additionality`,
`:poverty_alleviation`, `:balanced_social_ecological`) over 8
uncertainty states crossing additionality (`51%` vs. `40%`), slippage
leakage, and poverty-gain elasticity:

- **Normative policy reversal across frames (`value_frame_voi`):** Under
  `:environmental_additionality`, **:deforestation_risk_targeting**
  dominates (`E =` 86.87). Under `:poverty_alleviation`,
  **:poverty_first_targeting** dominates (`E =` 111.01). Under
  `:balanced_social_ecological` (`equity_vs_forest_weight =` 0.45),
  **:constrained_pareto_targeting** leads (`E =` 72.3).
- **Irreducible residual normative conflict (`conception_audit`):** Zero
  actions are unanimous across value frames (`unanimous_actions =` 0),
  and even perfect empirical data on additionality, leakage, and poverty
  elasticity leaves **`residual_normative_conflict =` 1.0**
  (`post_info_consensus_prob =` 0.0, regime
  :coupled_epistemic_normative). Empirical surveys alone cannot resolve
  how society should weight avoided deforestation against rural poverty
  reduction (IPBES 2022; Pascual et al.
  2023; Mace 2014).

``` julia
act_short = ["Status quo\nuntargeted", "Deforestation\nrisk target", "Poverty-first\ntarget", "Constrained\nPareto mix"]
env_s = collect(Float64, pvd.meu_environmental.scores)
pov_s = collect(Float64, pvd.meu_poverty.scores)
bal_s = collect(Float64, pvd.meu_balanced.scores)
xa = collect(1:4)

p1 = bar(
    xa .- 0.24, env_s;
    bar_width=0.22,
    color="#009E73",
    label="Environmental additionality",
    xticks=(xa, act_short),
    xtickfontsize=8,
    ylabel="Expected frame payoff",
    title="A. Targeting Reversal Across Value Frames",
    ylims=(0.0, max(maximum(env_s), maximum(pov_s)) * 1.24),
    legend=:topright,
)
bar!(p1, xa, pov_s; bar_width=0.22, color="#E69F00", label="Poverty alleviation")
bar!(p1, xa .+ 0.24, bal_s; bar_width=0.22, color="#0072B2", label="Balanced dual mandate")

pt_cols = ["#4D4D4D", "#D55E00", "#E69F00", "#0072B2"]
pt_lbls = ["Status quo", "Risk target", "Poverty first", "Pareto mix"]
p2 = scatter(
    env_s, pov_s;
    color=pt_cols,
    ms=8.5,
    legend=false,
    xlabel="Expected environmental-additionality score",
    ylabel="Expected poverty-alleviation score",
    title="B. PSAH Environmental-vs-Poverty Frontier",
    xlims=(minimum(env_s) - 10.0, maximum(env_s) + 14.0),
    ylims=(minimum(pov_s) - 10.0, maximum(pov_s) + 14.0),
)
# Connect Pareto-efficient strategies in order of environmental score
ord_par = [3, 4, 2]
plot!(p2, env_s[ord_par], pov_s[ord_par]; color="#0072B2", ls=:dash, lw=1.8, label="")
offsets = [(0.0, -6.5), (-3.0, 6.0), (5.0, -6.5), (0.0, 6.5)]
for i in 1:4
    annotate!(p2, env_s[i] + offsets[i][1], pov_s[i] + offsets[i][2], text(pt_lbls[i], 8, :center, pt_cols[i]))
end

fig1 = plot(
    p1, p2;
    layout=(1, 2),
    size=(960, 410),
    left_margin=6Plots.mm,
    right_margin=4Plots.mm,
    bottom_margin=8Plots.mm,
    top_margin=3Plots.mm,
)
png_figure(fig1)
```

```@raw html
<div id="fig-psah-targeting-frontier">
```

<img
src="21_mexico_pes_targeting_files/figure-commonmark/fig-psah-targeting-frontier-output-1.png"
data-fig-alt="Two-panel chart. Left panel displays grouped bars for four PSAH targeting rules across environmental additionality in teal, poverty alleviation in amber, and balanced social-ecological payoff in blue, showing deforestation-risk targeting peaks on environmental payoff while poverty-first targeting peaks on poverty payoff. Right panel plots expected environmental payoff against expected poverty payoff for all four strategies, highlighting constrained Pareto targeting near the upper-right knee of the trade-off frontier."
alt="Two-panel chart. Left panel displays grouped bars for four PSAH targeting rules across environmental additionality in teal, poverty alleviation in amber, and balanced social-ecological payoff in blue, showing deforestation-risk targeting peaks on environmental payoff while poverty-first targeting peaks on poverty payoff. Right panel plots expected environmental payoff against expected poverty payoff for all four strategies, highlighting constrained Pareto targeting near the upper-right knee of the trade-off frontier."
width="1920" height="820" />

Figure 1: Left: Expected strategy payoffs across the four Mexico PSAH
targeting rules under three rival stakeholder value frames
(environmental additionality in teal, poverty alleviation in amber, and
balanced dual-mandate in blue), demonstrating full optimal-policy
reversal between deforestation-risk and poverty-first targeting. Right:
Environmental-versus-poverty expected payoff frontier illustrating how
constrained Pareto targeting bridges the two single-objective extremes.

```@raw html
</div>
```

Auditing Mexico’s observable enrolled-parcel canopy KPI
(`:enrolled_canopy_only_kpi`) against latent household poverty-equity
and leakage-adjusted watershed permanence guardrails
(`audit_resilience_side_effects`; Bishop (1978)) diagnoses **active
resilience erosion (:active_erosion)**: maximizing satellite canopy
counts alone selects :deforestation_risk_targeting, actively eroding
household equity relative to the untargeted baseline. Imposing Safe
Minimum Standard guardrails shifts the pure policy to
**:constrained_pareto_targeting** (mixed shadow cost 11.2, pure 14).
Furthermore, enrolled-parcel canopy audits are a strict Blackwell
garbling (`is_garbling =` true, deficiency 0.572) of an integrated
beneficiary-vs-rejected socioeconomic and watershed leakage panel
(`EVSI =` 0 vs. 0.3).

``` julia
print(resilience_audit_table(ra; digits=3))
```

| Action | E\[enrolled_canopy_only_kpi\] | E\[poverty_equity_floor\] | P(poverty_equity_floor \>= 0.72) | E\[net_watershed_permanence_floor\] | P(net_watershed_permanence_floor \>= 0.75) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `status_quo_untargeted` | 60.0 | 0.665 | 0.0 (breach) | 0.727 | 0.0 (breach) | 0.0 |
| `deforestation_risk_targeting` (naive, Pareto) | 88.0 | 0.424 | 0.0 (breach) | 0.797 | 1.0 | 0.2 |
| `poverty_first_targeting` (Pareto) | 44.0 | 0.905 | 1.0 | 0.647 | 0.0 (breach) | 0.0 |
| `constrained_pareto_targeting` (guardrailed-pure, Pareto) | 74.0 | 0.824 | 1.0 | 0.854 | 1.0 | 0.8 |

In Stage 3 (`EcologicalSensitivity`; Saltelli et al. (2010); Strong et
al. (2014)), variance sensitivity versus VOI confirms a strong
**priority inversion** (`has_priority_inversion =` true, Kendall
$\tau =$ -0.667): macro agricultural commodity price shocks
(`:macro_commodity_price_shock`) rank \#1 in Sobol total variance across
all targeting rules yet carry near-zero EVPPI, whereas
`:deforestation_risk_gradient`, `:poverty_gain_elasticity`, and
`:stakeholder_equity_weight` drive targeting switches along the
frontier.

``` julia
svv = sens.sensitivity_vs_voi
idx_p = Dict(n => i for (i, n) in enumerate(sens.parameter_names))
row_p = Dict(r.parameter => r for r in svv.rows)
p_ord = [
    :macro_commodity_price_shock,
    :deforestation_risk_gradient,
    :poverty_gain_elasticity,
    :stakeholder_equity_weight,
]
p_lbl = ["Macro price\nshock", "Deforest.\nrisk grad.", "Poverty\nelasticity", "Equity\nweight"]
st_v = [100.0 * sens.sobol.total_order[idx_p[p]] for p in p_ord]
ev_v = [row_p[p].evppi_pct_of_evpi for p in p_ord]
xp = collect(1:4)

p1 = bar(
    xp .- 0.18, st_v;
    bar_width=0.34,
    color="#0072B2",
    label="Sobol S_T variance (%)",
    xticks=(xp, p_lbl),
    xtickfontsize=8,
    ylabel="Share (%)",
    title="A. Macro Variance vs. Targeting VOI",
    ylims=(0.0, max(maximum(st_v), maximum(ev_v)) * 1.25),
    legend=:topright,
)
bar!(
    p1, xp .+ 0.18, ev_v;
    bar_width=0.34,
    color="#009E73",
    label="EVPPI share of EVPI (%)",
)

voi_lbls = ["EVPI", "EVPPI\naddit.", "EVPPI\nleakage", "EVPPI\npoverty", "EVSI\ncanopy", "EVSI\npanel"]
voi_vals = [
    voi[:evpi],
    voi[:evppi_additionality],
    voi[:evppi_leakage],
    voi[:evppi_poverty_elasticity],
    voi[:evsi_canopy_audit],
    voi[:evsi_panel_eval],
]
voi_cols = ["#333333", "#0072B2", "#56B4E9", "#E69F00", "#D55E00", "#009E73"]

p2 = bar(
    1:6, voi_vals;
    xticks=(1:6, voi_lbls),
    xtickfontsize=8,
    color=voi_cols,
    bar_width=0.58,
    legend=false,
    ylabel="Value of information (payoff units)",
    title="B. PSAH Monitoring & Evaluation VOI",
    ylims=(0.0, max(maximum(voi_vals) * 1.28, 1.0)),
)
for (i, v) in enumerate(voi_vals)
    annotate!(p2, i, v + 0.04 * max(maximum(voi_vals), 1.0), text(fmt(v; digits=2), 8, :center))
end

fig2 = plot(
    p1, p2;
    layout=(1, 2),
    size=(960, 400),
    left_margin=6Plots.mm,
    right_margin=4Plots.mm,
    bottom_margin=8Plots.mm,
    top_margin=3Plots.mm,
)
png_figure(fig2)
```

```@raw html
<div id="fig-psah-sensitivity-voi">
```

<img
src="21_mexico_pes_targeting_files/figure-commonmark/fig-psah-sensitivity-voi-output-1.png"
data-fig-alt="Two-panel bar chart. Left panel contrasts blue Sobol variance share with teal EVPPI share across macro commodity shock, deforestation risk gradient, poverty elasticity, and stakeholder equity weight, showing macro shocks dominate variance but carry minimal decision VOI. Right panel shows EVPI, EVPPI bars for additionality, leakage, and poverty elasticity, and EVSI bars showing integrated panel evaluation strongly outperforms canopy-only audits."
alt="Two-panel bar chart. Left panel contrasts blue Sobol variance share with teal EVPPI share across macro commodity shock, deforestation risk gradient, poverty elasticity, and stakeholder equity weight, showing macro shocks dominate variance but carry minimal decision VOI. Right panel shows EVPI, EVPPI bars for additionality, leakage, and poverty elasticity, and EVSI bars showing integrated panel evaluation strongly outperforms canopy-only audits."
width="1920" height="800" />

Figure 2: Left: Sensitivity-vs-VOI priority inversion across Mexico PSAH
uncertainties (EcologicalSensitivity.compare_sensitivity_vs_voi),
contrasting Sobol variance share (blue) against EVPPI share of EVPI
(teal). Right: Balanced-frame VOI decomposition across EVPI, EVPPI by
empirical uncertainty axis, enrolled-parcel canopy audit EVSI, and
integrated socioeconomic plus leakage panel EVSI.

```@raw html
</div>
```

## Explicit Knowledge Gaps

Five structured empirical, behavioral, and normative knowledge gaps
govern the next generation of Mexico PSAH contract design.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_psah_time_varying_selection` | `psah_residual_selection_bias` | `:structural` | `:epistemic` | `:high` | 2.4 | Degree of residual time-varying unobserved selection bias between accepted PSAH beneficiaries and matched rejected applicants. | Strong unobserved confounding could shrink estimated deforestation additionality below cost-effectiveness thresholds. | Modelled via EcologicalCausalInference MBACI/staggered-DiD, Cinelli-Hazlett ovb_sensitivity, and VanderWeele-Ding e_value. | Lottery-based tie-breaker randomization near CONAFOR application score cutoffs (regression discontinuity / RCT) paired with panel tracking. |
| `gap_psah_local_leakage` | `psah_slippage_leakage_fraction` | `:parametric` | `:epistemic` | `:high` | 2.1 | Magnitude of within-ejido and cross-boundary deforestation leakage induced by partial-parcel PSAH enrollment. | High leakage erodes net watershed forest retention even when enrolled parcels pass satellite compliance audits. | Modelled via SocioEcologicalGames landowner selective-leakage best response and DecisionAnalysis leakage state axis & EVPPI. | Wall-to-wall watershed remote sensing tracking unenrolled communal and neighboring parcels matched to beneficiary and rejected ejidos. |
| `gap_psah_post_contract_permanence` | `psah_post_contract_permanence` | `:structural` | `:epistemic` | `:high` | 2.6 | Multi-year persistence of avoided deforestation after 5-year PSAH payments end. | Low post-contract permanence reduces long-run watershed resilience unless contracts fund durable local governance or renewal pathways. | Modelled via ResilienceSideEffectAudit net_watershed_permanence_floor guardrail across leakage and additionality states. | Longitudinal 10-15 year post-exit satellite and household panel follow-up of non-renewed vs. renewed PSAH cohorts. |
| `gap_psah_normative_targeting_weight` | `psah_equity_vs_forest_weight` | `:governance_value_frame` | `:epistemic` | `:high` | 1.4 | Irreducible normative contestation over the social exchange rate between avoided deforestation (high-risk zones) and poverty alleviation (high-poverty moderate-risk zones). | Reverses the optimal PES targeting rule across environmental-additionality vs. poverty-alleviation value frames even with perfect empirical data. | Modelled via DecisionAnalysis ConceptionSet, conception_audit, and value_frame_voi exposing post-information normative disagreement. | Deliberative multi-stakeholder targeting charters (CONAFOR, ejidos, water utilities, social-development ministries) setting explicit equity floors. |
| `gap_psah_compliance_monitoring_gaming` | `psah_compliance_monitoring_rate` | `:observational_proxy` | `:epistemic` | `:medium` | 1.8 | Deficiency of coarse canopy-cover satellite audits for detecting understory grazing, selective logging, and household welfare spillovers. | Canopy-only proxies miss both off-parcel leakage and heterogeneous poverty outcomes across communities. | Modelled via audit_resilience_side_effects comparing canopy-only audit proxy against integrated panel socioeconomic evaluation. | Combined high-resolution LiDAR/radar degradation audits and longitudinal household livelihood surveys. |

## Reproducibility Boundary

Case Study 21 maintains an explicit boundary between published empirical
findings from Mexico’s PSAH evaluation and new decision-analytic
extensions:

- **Published Empirical Endpoints (Alix-Garcia et al. 2015):** The
  40–51% (baseline 45.5%) reduction in expected forest-cover loss
  comparing matched PSAH beneficiaries against rejected applicants, the
  small positive average household wealth/poverty gain (`+0.035 SD`),
  the 5-year conditional contract structure (`~USD 35 ha^-1 yr^-1` with
  high satellite compliance monitoring), and the spatial targeting
  trade-off between high-deforestation-risk localities and high-poverty,
  moderate-risk localities are anchored directly to Alix-Garcia et al.
  (2015).
- **New Mechanistic & Decision-Analytic Extensions:** The synthetic
  30-locality staggered panel reproducing the 40–51% additionality
  contrast alongside Cinelli–Hazlett OVB, E-value, and causal
  study-design VOI (`EcologicalCausalInference`), the CONAFOR–landowner
  compliance and selective-leakage `StackelbergGame`
  (`SocioEcologicalGames`), the Sobol-vs-EVPPI macro-shock sensitivity
  comparison (`EcologicalSensitivity`), and the 3-frame `ConceptionSet`
  / `conception_audit` / `value_frame_voi` plus canopy-KPI
  `audit_resilience_side_effects` evaluation (`DecisionAnalysis`) are
  stylized decision-analytic extensions built on those empirical
  benchmarks. Unmeasured parameters (`:psah_residual_selection_bias`,
  `:psah_slippage_leakage_fraction`, `:psah_post_contract_permanence`,
  `:psah_equity_vs_forest_weight`) are explicitly tagged
  `:knowledge_gap` to distinguish empirical uncertainty from irreducible
  normative value pluralism.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-AlixGarcia2015" class="csl-entry">
```

Alix-Garcia, Jennifer M., Katharine R. E. Sims, and Patricia
Yañez-Pagans. 2015. “Only One Tree from Each Seed? Environmental
Effectiveness and Poverty Alleviation in Mexico’s Payments for Ecosystem
Services Program.” *American Economic Journal: Economic Policy* 7 (4):
1–40. <https://doi.org/10.1257/pol.20130139>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bishop1978" class="csl-entry">
```

Bishop, Richard C. 1978. “Endangered Species and Uncertainty: The
Economics of a Safe Minimum Standard.” *American Journal of Agricultural
Economics* 60 (1): 10–18. <https://doi.org/10.2307/1240156>.

```@raw html
</div>
```

```@raw html
<div id="ref-CallawaySantAnna2021" class="csl-entry">
```

Callaway, Brantly, and Pedro H. C. Sant’Anna. 2021.
“Difference-in-Differences with Multiple Time Periods.” *Journal of
Econometrics* 225 (2): 200–230.
<https://doi.org/10.1016/j.jeconom.2020.12.001>.

```@raw html
</div>
```

```@raw html
<div id="ref-Christie2019" class="csl-entry">
```

Christie, Alec P., Tatsuya Amano, Philip A. Martin, Gorm E. Shackelford,
Benno I. Simmons, and William J. Sutherland. 2019. “Simple Study Designs
in Ecology Produce Inaccurate Estimates of Biodiversity Responses.”
*Journal of Applied Ecology* 56 (12): 2742–54.
<https://doi.org/10.1111/1365-2664.13499>.

```@raw html
</div>
```

```@raw html
<div id="ref-CinelliHazlett2020" class="csl-entry">
```

Cinelli, Carlos, and Chad Hazlett. 2020. “Making Sense of Sensitivity:
Extending Omitted Variable Bias.” *Journal of the Royal Statistical
Society: Series B (Statistical Methodology)* 82 (1): 39–67.
<https://doi.org/10.1111/rssb.12348>.

```@raw html
</div>
```

```@raw html
<div id="ref-Ferraro2008" class="csl-entry">
```

Ferraro, Paul J. 2008. “Asymmetric Information and Contract Design for
Payments for Environmental Services.” *Ecological Economics* 65 (4):
810–21. <https://doi.org/10.1016/j.ecolecon.2007.07.029>.

```@raw html
</div>
```

```@raw html
<div id="ref-HolmstromMilgrom1991" class="csl-entry">
```

Holmström, Bengt, and Paul Milgrom. 1991. “Multitask Principal–Agent
Analyses: Incentive Contracts, Asset Ownership, and Job Design.”
*Journal of Law, Economics, & Organization* 7 (Special Issue): 24–52.
<https://doi.org/10.1093/jleo/7.special_issue.24>.

```@raw html
</div>
```

```@raw html
<div id="ref-IPBES2022" class="csl-entry">
```

IPBES. 2022. *Methodological Assessment Report on the Diverse Values and
Valuation of Nature of the Intergovernmental Science-Policy Platform on
Biodiversity and Ecosystem Services*. Edited by Patricia Balvanera, Unai
Pascual, Michael Christie, Brigitte Baptiste, and David
González-Jiménez. IPBES Secretariat.
<https://doi.org/10.5281/zenodo.6522522>.

```@raw html
</div>
```

```@raw html
<div id="ref-Mace2014" class="csl-entry">
```

Mace, Georgina M. 2014. “Whose Conservation?” *Science* 345 (6204):
1558–60. <https://doi.org/10.1126/science.1254704>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pascual2023" class="csl-entry">
```

Pascual, Unai, Patricia Balvanera, Christopher B.
Anderson, et al. 2023. “Diverse Values of Nature for
Sustainability.” *Nature* 620 (7975): 813–23.
<https://doi.org/10.1038/s41586-023-06406-9>.

```@raw html
</div>
```

```@raw html
<div id="ref-Saltelli2010" class="csl-entry">
```

Saltelli, Andrea, Paola Annoni, Ivano Azzini, Francesca Campolongo,
Marco Ratto, and Stefano Tarantola. 2010. “Variance Based Sensitivity
Analysis of Model Output. Design and Estimator for the Total Sensitivity
Index.” *Computer Physics Communications* 181 (2): 259–70.
<https://doi.org/10.1016/j.cpc.2009.09.018>.

```@raw html
</div>
```

```@raw html
<div id="ref-StrongOakleyBrennan2014" class="csl-entry">
```

Strong, Mark, Jeremy E. Oakley, and Alan Brennan. 2014. “Estimating
Multiparameter Partial Expected Value of Perfect Information from a
Probabilistic Sensitivity Analysis Sample: A Nonparametric Regression
Approach.” *Medical Decision Making* 34 (3): 311–26.
<https://doi.org/10.1177/0272989X13505910>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanderWeeleDing2017" class="csl-entry">
```

VanderWeele, Tyler J., and Peng Ding. 2017. “Sensitivity Analysis in
Observational Research: Introducing the E-Value.” *Annals of Internal
Medicine* 167 (4): 268–74. <https://doi.org/10.7326/M16-2607>.

```@raw html
</div>
```

```@raw html
</div>
```
