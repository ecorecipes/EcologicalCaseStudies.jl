# Policy Brief: Managing Latent Resilience Side-Effects in Accelerated Adaptation

## Executive Summary

Accelerated ecological adaptation programmes aim to strengthen long-term ecosystem resilience under rapid climate and biological stress. In operational decision-making, however, **resilience is neither directly observable nor unidimensional**: managers can measure short-term survival, canopy cover, harvest yield, flood attenuation, or dune crest height, yet resilience comprises latent dynamical properties (basin-of-attraction depth, transient reactivity, effective population size $N_e$, evolutionary rescue speed, non-target trophic and microbiome integrity) that reveal themselves only under rare shocks or multi-decade lag times.

Optimising interventions on measurable short-term key performance indicators (KPIs) without explicit safeguards routinely induces **coerced resilience** — raising headline observables while silently eroding the underlying buffers that prevent regime shifts, genetic bottlenecks, or ecological side-effects.

Across all **15 / 15** mechanistic case studies in `EcologicalCaseStudies.jl` — spanning terrestrial watersheds, marine fisheries, wildlife disease, pollinator networks, woodlands, peatlands, coastal dunes, freshwater refugia, and programme-level portfolio governance — every pipeline now executes a standardised [`ResilienceSideEffectAudit`](@ref) powered by `DecisionAnalysis.jl v0.1.3` (`ChanceGuardrail`, `guardrail_audit`, `shadow_cost_curve`, `proxy_monitor_bound`) and backed by formally verified theorems in Lean 4.30:

- **13 / 15** ecosystems — including **9 / 9 ARIA Accelerated Adaptation case studies** (`02`, `04`, `05`, `10`, `11`, `12`, `13`, `14`, `15`) — exhibit coerced resilience when optimised solely on measurable short-term outcomes, breaching at least one latent Safe Minimum Standard guardrail.
- **2 / 15** ecosystems (`01` Wildfire Watershed and `06` Bumblebee Microbiome) show **aligned, non-coerced outcomes** (`shadow_cost = 0.0`), where physically grounded habitat or chemical-reduction interventions already meet all latent guardrails — confirming that the audit discriminates genuine resilience side-effects from aligned interventions without false alarms.
- **15 / 15** passive or regulatory-default monitoring proxies exhibit substantial **Blackwell deficiency** (`0.299–0.738`, median `0.471`) relative to targeted active stress-testing, perturbation pilots, or genomic assays, with **13 / 15** proven to be strict Blackwell garblings (`is_garbling_of_reference == true`).

---

## Cross-Ecosystem Audit Matrix (All 15 Case Studies)

All figures below are deterministic outputs of `run_<case>(seed = 2026)` at the default $1 - \alpha = 0.75$ (or case-specific $0.80$) chance-constraint confidence floor (`guardrailed_feasible == true` in all 15/15 cases):

| # | Case Study | ARIA Scope | Naive Observable Winner | Guardrailed Pure Winner | Coerced | Breached Latent Guardrail(s) | Shadow Cost (Mixed / Pure) | Proxy Deficiency (Garbling) |
|---:|:---|:---|:---|:---|:---:|:---|---:|---:|
| 01 | `wildfire_watershed` | Watershed | `fuel_breaks_only` | `fuel_breaks_only` | No | *(none)* | `0.000 / 0.000` | `0.448` (`true`) |
| 02 | `wildlife_disease_shield` | **SHIELD** | `swab_triggered_native_probiotic` | `ex_situ_assurance_colony` | **Yes** | `lineage_persistence_floor` | `9.227 / 12.580` | `0.644` (`true`) |
| 03 | `transboundary_fisheries` | Marine MSE | `cooperative_cury_floor_hcr` | `cooperative_adaptive_enforcement` | **Yes** | `cury_seabird_forage_floor` | `3.314 / 6.627` | `0.518` (`true`) |
| 04 | `pollinator_tipping` | **HLA & DIPs** | `floral_habitat_restoration` | `pesticide_reduction` | **Yes** | `network_structural_margin` | `7.379 / 12.650` | `0.655` (`true`) |
| 05 | `ash_dieback` | **RNAi / Grafts / TA5** | `fast_flowering_breeding` | `mature_tree_ribozyme_graft` | **Yes** | `obligate_veteran_biodiversity` | `4.573 / 6.097` | `0.462` (`true`) |
| 06 | `bumblebee_microbiome` | Agro-microbiome | `neonic_phaseout_floral_buffer` | `neonic_phaseout_floral_buffer` | No | *(none)* | `0.000 / 0.000` | `0.471` (`true`) |
| 07 | `octopus_blue_crab` | Marine Biocontrol | `adult_biased_crab_trapping` | `inlet_targeted_combined` | **Yes** | `hydra_juvenile_suppression` | `21.539 / 56.980` | `0.360` (`false`) |
| 08 | `yellowstone_wolves` | Trophic Cascade | `wolf_protection_only` | `wolf_plus_bda_hydrological_restoration` | **Yes** | `willow_basin_escape_height`, `nrm_genetic_connectivity` | `16.958 / 18.500` | `0.400` (`false`) |
| 09 | `uk_beavers` | River NFM | `licensed_wild_release` | `licensed_release_buffer_pes` | **Yes** | `salmonid_migratory_connectivity` | `2.397 / 8.389` | `0.554` (`true`) |
| 10 | `oak_woodlands` | **IMPULSA & SPEED** | `fungicide_standard` | `combined_priming_with_qc` | **Yes** | `phyllosphere_biodiversity_intactness` | `0.031 / 0.041` | `0.547` (`true`) |
| 11 | `futuremoss_peatlands` | **FutureMoss** | `wild_selected_plugs` | `assisted_crossing` | **Yes** | `intraspecific_genetic_buffer` | `0.054 / 0.105` | `0.302` (`true`) |
| 12 | `marram_dunes` | **Marram & TA5** | `genomic_hybrid_vigorous` | `local_marram_stock` | **Yes** | `mobile_dune_biodiversity`, `dune_basin_stability` | `0.126 / 0.168` | `0.299` (`true`) |
| 13 | `aquaadapt_charr` | **AquaAdapt** | `single_loch_surrogate_extant` | `integrated_remediation_and_split_surrogate` | **Yes** | `ryman_laikre_genetic_retention`, `evolutionary_rescue_margin` | `9.356 / 12.475` | `0.341` (`true`) |
| 14 | `portfolio_governance` | **TA3 / TA4 / TA5** | `instrumental_high_leverage` | `plural_adaptive_gated_portfolio` | **Yes** | `systemic_shock_floor`, `plural_legitimacy_floor` | `4.162 / 5.550` | `0.575` (`true`) |
| 15 | `resilience_side_effects` | **Cross-Programme** | `narrow_trait_engineering` | `guardrailed_adaptation` | **Yes** | `basin_stability_barrier`, `transient_reactivity_margin`, `evolutionary_rescue_margin` | `10.504 / 13.130` | `0.738` (`true`) |

*Units of shadow cost match each case study's native observable payoff scale (e.g., percentage-point establishment/survival indices in Cases 10–12, natural-capital or social-welfare points in Cases 02–05, 07–09, 13–15). In every case, exact linear-programming duality guarantees $0 \le \text{shadow\_cost\_mixed} \le \text{shadow\_cost\_pure}$.*

---

## Four Actionable Programme-Design Recommendations

### 1. Replace Scalar Resilience Utilities with Plural Safe Minimum Standard Guardrails

Do not attempt to collapse unobservable ecological resilience into a single utility or regret exchange rate alongside measurable KPIs. Instead:

- Keep the primary objective strictly in directly measurable outcome units (`PayoffTable` of observed survival, yield, flood attenuation, or cost-effectiveness).
- Specify two or more orthogonal latent resilience axes via [`ResilienceGuardrail`](@ref) (or upstream `DecisionAnalysis.ChanceGuardrail`), each grounded in an explicit `EcologicalInterfaces.AbstractResilienceDefinition` (e.g. `AsymptoticResilience`, `TransientReactivity`, `PersistenceResilience`, `StructuralStabilityResilience`, `CriticalSpeedResilience`, `RecoveryDebtResilience`, `EvolutionaryRescueResilience`).
- Enforce chance constraints $\mathbb{P}_p(R_k(a, \theta) \ge \tau_k) \ge 1 - \alpha_k$ via `DecisionAnalysis.guardrail_audit`. This formalises the precautionary Safe Minimum Standard without requiring stakeholders to agree on a monetary price per unit of basin depth or genetic diversity.

### 2. Mandate Shadow-Cost Curves and Dual Sensitivity Reporting at Stage Gates

Whenever an intervention passes a headline KPI milestone, stage-gate reviews should require a [`shadow_cost_curve`](@ref) sweep across confidence levels $1 - \alpha \in [0.50, 0.95]$:

- **Portfolio blending reduces resilience costs:** Across all 13 coerced cases, optimal guardrailed portfolios (`shadow_cost_mixed`) strictly undercut pure single-action switching (`shadow_cost_pure`), often by 25–70% (e.g. Case 03: `3.314` vs `6.627`; Case 07: `21.539` vs `56.980`; Case 09: `2.397` vs `8.389`).
- **Dual shadow prices pinpoint binding risks:** `DecisionAnalysis.guardrail_dual_model` yields the exact marginal observable cost per unit tightening of each guardrail's confidence requirement $\lambda_k \ge 0$, immediately showing whether genetic diversity, transient reactivity, non-target biodiversity, or basin depth is the binding constraint.

### 3. Price Monitoring Proxies by Blackwell Deficiency Before Funding Surveillance

Observable proxies that track calm-regime KPIs routinely miss latent resilience erosion:

- Standard regulatory soil-`DT50` dossiers (Case 05, deficiency `0.462`), passive field skin-swabs (Case 02, `0.644`), uncorrected $\delta^{15}\mathrm{N}$ isotopes (Case 07, `0.360`), aerial beaver-dam counts (Case 09, `0.554`), LiDAR crest height (Case 12, `0.299`), presence-only eDNA census (Case 13, `0.341`), and passive rolling-variance early-warning signals (Cases 11 & 15, `0.302–0.738`) are severely deficient — and usually strict Blackwell garblings — relative to targeted active experiments.
- Fund **active perturbation pilots, contained cross-compatibility / stress trials, and genomic $N_e$ panels** wherever `DecisionAnalysis.value_of_waiting` exceeds delay costs, rather than expanding noisy passive KPI dashboards that decay further under Goodhart gaming (Case 14).

### 4. Require Formally Checked Guardrail Certificates for High-Stakes Deployments

Because stage-gate safety claims can be disputed across institutional value frames (TA5), `DecisionAnalysis.jl v0.1.3` provides exact rational certificate export (`DecisionAnalysis.export_guardrail_certificate`, schema `"guardrail-certificate/1"`) paired with an independently audited **Lean 4.30** checker (`check_certificate`):

- All 19 mathematical properties underpinning this framework — chance-constraint antotonicity, non-negative shadow cost, strict positivity under coerced resilience, LP weak and strong duality, mixed-vs-pure shadow-cost dominance, dual sensitivity lower bounds, Blackwell garbling EVSI dominance, and deficiency value-gap bounds — are machine-checked in Lean 4.30 (`DecisionAnalysisProofs/Finite/Guardrails.lean`, zero `sorry`, 13/13 ShadowBench SA-PASS claims).
- Every portfolio decision and its binding dual shadow prices can therefore be archived as a self-contained, independently replayable JSON certificate.

---

## Reproducing the Cross-Ecosystem Audit

```julia
using DecisionAnalysis
using EcologicalCaseStudies

res = run_oak_woodlands(; seed = 2026)
aud = res.stages.resilience_audit
println(resilience_audit_table(aud))

# Sweep chance-constraint confidence levels via DecisionAnalysis.shadow_cost_curve
res15 = run_resilience_side_effects(; seed = 2026)
curve = shadow_cost_curve(
    res15.stages.guardrails.payoff_observable,
    res15.stages.guardrails.belief,
    res15.stages.guardrails.guardrails,
    [0.5, 0.75, 0.9]
)
```
