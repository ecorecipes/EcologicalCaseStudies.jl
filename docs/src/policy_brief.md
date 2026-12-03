# Policy Brief: Managing Latent Resilience Side-Effects in Accelerated Adaptation

## Executive Summary

Accelerated ecological adaptation programmes aim to strengthen long-term ecosystem resilience under rapid climate and biological stress. In operational decision-making, however, **resilience is neither directly observable nor unidimensional**: managers can measure short-term survival, canopy cover, harvest yield, flood attenuation, or dune crest height, yet resilience comprises latent dynamical properties (basin-of-attraction depth, transient reactivity, effective population size $N_e$, evolutionary rescue speed, non-target trophic and microbiome integrity) that reveal themselves only under rare shocks or multi-decade lag times.

Optimising interventions on measurable short-term key performance indicators (KPIs) without explicit safeguards routinely diverges from latent resilience — in two distinct ways that must not be conflated:

1. **Active baseline erosion (strict coerced resilience, `:active_erosion`):** maximising a short-term observable KPI actively degrades at least one latent resilience axis *below* the `no_intervention` baseline (Rist et al. 2014; Holling & Meffe 1996).
2. **Guardrail shortfall (`:guardrail_shortfall`):** the short-term KPI winner *improves or preserves* all latent axes relative to `no_intervention`, yet still falls short of a Safe Minimum Standard (SMS) floor because of temporal lags, narrow founder pools, or unaddressed co-stressors.

Across all **15 / 15** mechanistic case studies in `EcologicalCaseStudies.jl` — spanning terrestrial watersheds, marine fisheries, wildlife disease, pollinator networks, woodlands, peatlands, coastal dunes, freshwater refugia, and programme-level portfolio governance — every pipeline now executes a standardised [`ResilienceSideEffectAudit`](@ref) powered by `DecisionAnalysis.jl v0.1.4` (`ChanceGuardrail`, `guardrail_audit`, `shadow_cost_curve`, `proxy_monitor_bound`) and exports machine-checked Lean 4.30 `"guardrail-certificate/1"` JSON certificates via [`export_resilience_guardrail_certificate`](@ref):

- **2 / 15** ecosystems (`01` Wildfire Watershed, `06` Bumblebee Microbiome) are **`:aligned`** (`shadow_cost = 0.0`): physically grounded habitat or chemical-reduction actions already clear all latent guardrails without eroding baseline.
- **5 / 15** ecosystems (`03` Transboundary Fisheries, `04` Pollinator Tipping, `05` Ash Dieback, `08` Yellowstone Wolves, `11` FutureMoss Peatlands) show **`:guardrail_shortfall`** without active baseline erosion — naive KPI choices improve over `no_intervention` yet miss an SMS floor (e.g. unbuffered shared-flower *Apis* spillover on wildflower strips, decade-scale lag before newly bred ash replace veteran trees, or narrow wild *Sphagnum* plugs under-sampling allelic diversity).
- **8 / 15** ecosystems (`02`, `07`, `09`, `10`, `12`, `13`, `14`, `15`) exhibit **`:active_erosion`** under unconstrained short-term KPI maximisation. Crucially, this is **a property of naive single-metric deployment — not an indictment of accelerated adaptation technologies themselves**:
  - In **Cases 02, 05, 10, 11, and 13**, **a self-sustaining ecological/ARIA adaptation strategy IS the non-coerced, guardrailed winner (`P = 1.0` on every latent axis)** — replacing naive mesophilic dosing (`swab_triggered_native_probiotic` in Case 02, replaced by in-situ psychrotolerant `cold_adapted_native_consortium` rather than captive *ex situ* subsidies), conventional chemical fungicide (`fungicide_standard` in Case 10, replaced by IMPULSA+SPEED `combined_priming_with_qc`), narrow clonal plugs (`wild_selected_plugs` in Case 11, replaced by `assisted_crossing`), slow sapling-only replacement (`fast_flowering_breeding` in Case 05, replaced by `mature_tree_ribozyme_graft`), and naive single-loch stocking (`single_loch_surrogate_extant` in Case 13, replaced by self-sustaining `integrated_remediation_and_split_surrogate` thermally tolerant Arctic charr).
  - Genuine technology-vs-resilience trade-offs appear when narrow single-trait vigour over-stabilises dynamic habitat (`genomic_hybrid_vigorous` in Case 12), when unmeasured allele fitness costs/CSD or virulence escape limit biotechnology deployment (`Case 04`), or when programme portfolios chase headline instrumental KPIs (`Case 14`).
- **15 / 15** passive or regulatory-default monitoring proxies exhibit substantial **Blackwell deficiency** (`0.299–0.738`, median `0.471`) relative to targeted active stress-testing, perturbation pilots, or genomic assays, with **13 / 15** proven to be strict Blackwell garblings (`is_garbling_of_reference == true`).

---

## Cross-Ecosystem Audit Matrix (All 15 Case Studies)

All figures below are deterministic outputs of `run_<case>(seed = 2026)` at the default $1 - \alpha = 0.75$ (or case-specific $0.80$) chance-constraint confidence floor (`guardrailed_feasible == true` in all 15/15 cases). `Divergence` distinguishes **Aligned** (`:aligned`), **Shortfall** (`:guardrail_shortfall`, improves/preserves all axes vs. baseline yet misses an SMS threshold), and **Active erosion** (`:active_erosion`, degrades at least one latent axis below baseline):

| # | Case Study | ARIA Scope | Naive Observable Winner | Guardrailed Pure Winner | Divergence | Breached / Eroded Latent Axis(es) | Shadow Cost (Mixed / Pure) | Proxy Deficiency (Garbling) |
|---:|:---|:---|:---|:---|:---|:---|---:|---:|
| 01 | `wildfire_watershed` | Watershed | `fuel_breaks_only` | `fuel_breaks_only` | Aligned | *(none)* | `0.000 / 0.000` | `0.448` (`true`) |
| 02 | `wildlife_disease_shield` | **SHIELD** | `swab_triggered_native_probiotic` | `cold_adapted_native_consortium` *(in-situ)* | Active erosion | `lineage_persistence_floor` *(breach)*; `microbiome_intactness` *(eroded `-0.06`)* | `3.239 / 4.319` | `0.644` (`true`) |
| 03 | `transboundary_fisheries` | Marine MSE | `cooperative_cury_floor_hcr` | `cooperative_adaptive_enforcement` | Shortfall | `cury_seabird_forage_floor` *(breach, `+0.65` vs. base)* | `3.314 / 6.627` | `0.518` (`true`) |
| 04 | `pollinator_tipping` | **HLA & DIPs** | `floral_habitat_restoration` *(conv.)* | `pesticide_reduction` | Shortfall | `network_structural_margin` *(breach, `+0.05` vs. base)* | `7.379 / 12.650` | `0.655` (`true`) |
| 05 | `ash_dieback` | **RNAi / Grafts / TA5** | `fast_flowering_breeding` | `mature_tree_ribozyme_graft` *(ARIA)* | Shortfall | `obligate_veteran_biodiversity` *(breach, `+0.09` vs. base)* | `4.573 / 6.097` | `0.462` (`true`) |
| 06 | `bumblebee_microbiome` | Agro-microbiome | `neonic_phaseout_floral_buffer` | `neonic_phaseout_floral_buffer` | Aligned | *(none)* | `0.000 / 0.000` | `0.471` (`true`) |
| 07 | `octopus_blue_crab` | Marine Biocontrol | `adult_biased_crab_trapping` | `inlet_targeted_combined` | Active erosion | `hydra_juvenile_suppression` *(breach & eroded `-23.0`)* | `21.539 / 56.980` | `0.360` (`false`) |
| 08 | `yellowstone_wolves` | Trophic Cascade | `wolf_protection_only` | `wolf_plus_bda_hydrological_restoration` | Shortfall | `willow_basin_escape_height`, `nrm_genetic_connectivity` *(breach, `0.0` vs. base)* | `16.958 / 18.500` | `0.400` (`false`) |
| 09 | `uk_beavers` | River NFM | `licensed_wild_release` | `licensed_release_buffer_pes` | Active erosion | `salmonid_migratory_connectivity` *(breach & eroded `-0.22`)* | `2.397 / 8.389` | `0.554` (`true`) |
| 10 | `oak_woodlands` | **IMPULSA & SPEED** | `fungicide_standard` *(conv.)* | `combined_priming_with_qc` *(ARIA)* | Active erosion | `phyllosphere_biodiversity_intactness` *(breach & eroded `-0.45`)* | `0.031 / 0.041` | `0.547` (`true`) |
| 11 | `futuremoss_peatlands` | **FutureMoss** | `wild_selected_plugs` | `assisted_crossing` *(ARIA)* | Shortfall | `intraspecific_genetic_buffer` *(breach, `+0.02` vs. base)* | `0.054 / 0.105` | `0.302` (`true`) |
| 12 | `marram_dunes` | **Marram & TA5** | `genomic_hybrid_vigorous` | `local_marram_stock` | Active erosion | `mobile_dune_biodiversity` *(breach & eroded `-0.60`)*; `dune_basin_stability` *(breach)* | `0.126 / 0.168` | `0.299` (`true`) |
| 13 | `aquaadapt_charr` | **AquaAdapt** | `single_loch_surrogate_extant` | `integrated_remediation_and_split_surrogate` *(ARIA)* | Active erosion | `ryman_laikre_genetic_retention` *(breach & eroded `-0.15`)*; `evolutionary_rescue_margin` *(breach)* | `9.356 / 12.475` | `0.341` (`true`) |
| 14 | `portfolio_governance` | **TA3 / TA4 / TA5** | `instrumental_high_leverage` | `plural_adaptive_gated_portfolio` | Active erosion | `plural_legitimacy_floor` *(breach & eroded `-0.13`)*; `systemic_shock_floor` *(breach)* | `4.162 / 5.550` | `0.575` (`true`) |
| 15 | `resilience_side_effects` | **Cross-Programme** | `narrow_trait_engineering` | `guardrailed_adaptation` | Active erosion | `basin_stability_barrier`, `transient_reactivity_margin`, `evolutionary_rescue_margin` *(all 3 eroded)* | `10.504 / 13.130` | `0.738` (`true`) |

*Units of shadow cost match each case study's native observable payoff scale (e.g., percentage-point establishment/survival indices in Cases 10–12, natural-capital or social-welfare points in Cases 02–05, 07–09, 13–15). In every case, exact linear-programming duality guarantees $0 \le \text{shadow\_cost\_mixed} \le \text{shadow\_cost\_pure}$.*

---

## Interpreting Coercion vs. Deployment Design in ARIA Projects

A common misreading of resilience audits is that biological adaptation technologies are inherently "coerced". The 15-case audit shows the opposite: **whether an intervention creates coerced or self-sustaining resilience depends on deployment design and co-stressors, not on biotechnology per se**:

- **Conventional baselines coerced, ARIA resolves them (Case 10):** Conventional chemical fungicides (`fungicide_standard`) maximise short-term nursery oak survival while stripping phyllosphere fungi (`-0.45`). ARIA's `combined_priming_with_qc` (IMPULSA + SPEED) passes both guardrails at `P = 1.0`.
- **Self-sustaining in-situ / ARIA deployment vs. naive single-metric deployment (Cases 02, 05, 11, 13):** In Case 13 (AquaAdapt Arctic charr), introducing thermally tolerant charr that breed in the wild is **not** inherently coerced — when deployed via `integrated_remediation_and_split_surrogate` (split-loch refuge banking + catchment phosphorus/oxygen remediation), it achieves higher allelic retention than `no_intervention` (`0.982` vs. `0.971`) and positive evolutionary-rescue margin (`+0.058`, `P = 1.0` on both guardrails). Only the naive `single_loch_surrogate_extant` release mode is coerced, because heavy captive stocking into an already-hypoxic extant loch triggers Ryman–Laikre $N_e$ dilution (`-0.151`), masks delayed $F_2$ outbreeding depression behind $F_1$ census counts, and leaves catchment hypoxia unaddressed. Likewise, in Case 02 (SHIELD), adding an in-situ psychrotolerant consortium (`cold_adapted_native_consortium`) closes *Bsal*'s cool-pond thermal refuge (`P = 1.0` on both axes, cutting pure shadow cost from `12.58` for an *ex situ* captive subsidy down to `4.32`), while `assisted_crossing` (Case 11) and `mature_tree_ribozyme_graft` (Case 05) resolve diversity and veteran-lag shortfalls at `P = 1.0`.
- **Genuine ecological or biosafety trade-offs (Cases 04, 12, 14):** Vigorous marram hybrids (`Case 12`) genuinely trade off bare-sand mobile-dune biodiversity (`-0.60`) and plant–soil pathogen stability against crest height; unbuffered wildflower habitat restoration (`Case 04`) strictly improves network stability (`+0.05` vs. baseline) yet suffers a floral *Apis* DWV spillover shortfall unless paired with pesticide reduction or apiary biosecurity (while DIP virulence escape and unmeasured HLA allele fitness costs/CSD pose distinct biosafety risks); and chasing headline instrumental portfolio KPIs erodes cross-frame legitimacy (`Case 14`).

---

## Four Actionable Programme-Design Recommendations

### 1. Replace Scalar Resilience Utilities with Plural Safe Minimum Standard Guardrails

Do not attempt to collapse unobservable ecological resilience into a single utility or regret exchange rate alongside measurable KPIs. Instead:

- Keep the primary objective strictly in directly measurable outcome units (`PayoffTable` of observed survival, yield, flood attenuation, or cost-effectiveness).
- Specify two or more orthogonal latent resilience axes via [`ResilienceGuardrail`](@ref) (or upstream `DecisionAnalysis.ChanceGuardrail`), each grounded in an explicit `EcologicalInterfaces.AbstractResilienceDefinition` (e.g. `AsymptoticResilience`, `TransientReactivity`, `PersistenceResilience`, `StructuralStabilityResilience`, `CriticalSpeedResilience`, `RecoveryDebtResilience`, `EvolutionaryRescueResilience`).
- Enforce chance constraints $\mathbb{P}_p(R_k(a, \theta) \ge \tau_k) \ge 1 - \alpha_k$ via `DecisionAnalysis.guardrail_audit`, reporting `divergence_class` (`:aligned`, `:guardrail_shortfall`, `:active_erosion`) alongside `baseline_erosion_detected` and `guardrail_breach_detected` so active resilience erosion is never confused with a temporal lag or incomplete coverage.

### 2. Mandate Shadow-Cost Curves and Dual Sensitivity Reporting at Stage Gates

Whenever an intervention passes a headline KPI milestone, stage-gate reviews should require a [`shadow_cost_curve`](@ref) sweep across confidence levels $1 - \alpha \in [0.50, 0.95]$:

- **Portfolio blending reduces resilience costs:** Across all 13 non-aligned cases, optimal guardrailed portfolios (`shadow_cost_mixed`) strictly undercut pure single-action switching (`shadow_cost_pure`), often by 25–70% (e.g. Case 03: `3.314` vs `6.627`; Case 07: `21.539` vs `56.980`; Case 09: `2.397` vs `8.389`).
- **Dual shadow prices pinpoint binding risks:** `DecisionAnalysis.guardrail_dual_model` yields the exact marginal observable cost per unit tightening of each guardrail's confidence requirement $\lambda_k \ge 0$, immediately showing whether genetic diversity, transient reactivity, non-target biodiversity, or basin depth is the binding constraint.

### 3. Price Monitoring Proxies by Blackwell Deficiency Before Funding Surveillance

Observable proxies that track calm-regime KPIs routinely miss latent resilience erosion:

- Standard regulatory soil-`DT50` dossiers (Case 05, deficiency `0.462`), passive field skin-swabs (Case 02, `0.644`), uncorrected $\delta^{15}\mathrm{N}$ isotopes (Case 07, `0.360`), aerial beaver-dam counts (Case 09, `0.554`), LiDAR crest height (Case 12, `0.299`), presence-only eDNA census (Case 13, `0.341`), and passive rolling-variance early-warning signals (Cases 11 & 15, `0.302–0.738`) are severely deficient — and usually strict Blackwell garblings — relative to targeted active experiments.
- Fund **active perturbation pilots, contained cross-compatibility / stress trials, and genomic $N_e$ panels** wherever `DecisionAnalysis.value_of_waiting` exceeds delay costs, rather than expanding noisy passive KPI dashboards that decay further under Goodhart gaming (Case 14).

### 4. Require Formally Checked Guardrail Certificates for High-Stakes Deployments

Because stage-gate safety claims can be disputed across institutional value frames (TA5), [`export_resilience_guardrail_certificate`](@ref) rationalises any [`ResilienceSideEffectAudit`](@ref) to exact `Rational{BigInt}` arithmetic and exports a `"guardrail-certificate/1"` JSON witness via `DecisionAnalysis.export_guardrail_certificate`, verified by an independently audited **Lean 4.30** checker (`lake exe check_certificate`):

- All **15 / 15** case studies in `EcologicalCaseStudies.jl` pass live machine-checked verification via `scripts/verify_guardrail_certificates.jl` against the audited **Lean 4.30** checker (`lake exe check_certificate` in `DecisionAnalysis.jl/proofs`: `15/15 accepted: yes`, `Certificate.RawGuardrail.accepts_sound: applies`, plus a tampered-dual negative control confirmed rejected).
- All 19 mathematical properties underpinning this framework — chance-constraint antotonicity, non-negative shadow cost, strict positivity under naive guardrail breaches, LP weak and strong duality, mixed-vs-pure shadow-cost dominance, dual sensitivity lower bounds, Blackwell garbling EVSI dominance, and deficiency value-gap bounds — are machine-checked in Lean 4.30 (`DecisionAnalysisProofs/Finite/Guardrails.lean`, zero `sorry`, 13/13 ShadowBench SA-PASS claims).
- Every portfolio decision and its binding dual shadow prices can therefore be archived as a self-contained, independently replayable JSON certificate.

---

## Reproducing the Cross-Ecosystem Audit

```julia
using DecisionAnalysis
using EcologicalCaseStudies

res = run_oak_woodlands(; seed = 2026)
aud = res.stages.resilience_audit
println(aud.divergence_class, " | eroded=", aud.naive_degrades_baseline)
println(resilience_audit_table(aud))

# Export an exact rational Lean 4.30 "guardrail-certificate/1" JSON witness
res15 = run_resilience_side_effects(; seed = 2026)
export_resilience_guardrail_certificate("case15_guardrail_cert.json", res15.stages.resilience_audit)

# Sweep chance-constraint confidence levels via DecisionAnalysis.shadow_cost_curve
curve = shadow_cost_curve(
    res15.stages.guardrails.payoff_observable,
    res15.stages.guardrails.belief,
    res15.stages.guardrails.guardrails,
    [0.5, 0.75, 0.9]
)
```
