# Policy Brief: Managing Latent Resilience Side-Effects in Accelerated Adaptation

## Executive Summary

Accelerated ecological adaptation programmes aim to strengthen long-term ecosystem resilience under rapid climate and biological stress. In operational decision-making, however, **resilience is neither directly observable nor unidimensional**: managers can measure short-term survival, canopy cover, harvest yield, flood attenuation, or dune crest height, yet resilience comprises latent dynamical properties (basin-of-attraction depth, transient reactivity, effective population size $N_e$, evolutionary rescue speed, non-target trophic and microbiome integrity) that reveal themselves only under rare shocks or multi-decade lag times.

Optimising interventions on measurable short-term key performance indicators (KPIs) without explicit safeguards routinely diverges from latent resilience — in two distinct ways that must not be conflated:

1. **Active baseline erosion (strict coerced resilience, `:active_erosion`):** maximising a short-term observable KPI actively degrades at least one latent resilience axis *below* the `no_intervention` baseline (Rist et al. 2014; Holling & Meffe 1996).
2. **Guardrail shortfall (`:guardrail_shortfall`):** the short-term KPI winner *improves or preserves* all latent axes relative to `no_intervention`, yet still falls short of a Safe Minimum Standard (SMS) floor because of temporal lags, narrow founder pools, or unaddressed co-stressors.

Across all **18 / 18** mechanistic case studies in `EcologicalCaseStudies.jl` — spanning terrestrial watersheds, marine fisheries, wildlife disease, pollinator networks, woodlands, peatlands, coastal dunes, freshwater refugia, programme-level portfolio governance, the Wave 7 causal–meta–breeding–sensitivity–VOI synthesis (`16`), the Wave 8 essentially contested biodiversity conservation-trolley synthesis (`17`), and the Wave 9 qualitative-logic-to-continuous-resilience synthesis (`18`) — every pipeline now executes a standardised [`ResilienceSideEffectAudit`](@ref) powered by `DecisionAnalysis.jl v0.1.6` (`ChanceGuardrail`, `guardrail_audit`, `guardrailed_evpi`, `shadow_cost_curve`, `proxy_monitor_bound`) and exports machine-checked Lean 4.30 `"guardrail-certificate/1"` JSON certificates via [`export_resilience_guardrail_certificate`](@ref) (alongside exact-rational `"voi-certificate/1"`, `"robust-voi-certificate/1"`, `"conception-robustness/1"`, and optional `CategoricalEcology` `"conception-slippage/1"` and `"boolean-petri-correspondence/1"` witnesses via [`export_case_voi_certificate`](@ref), [`export_case_robust_voi_certificate`](@ref), [`export_case_conception_certificate`](@ref), and [`certify_case_study`](@ref)):

- **2 / 18** ecosystems (`01` Wildfire Watershed, `06` Bumblebee Microbiome) are **`:aligned`** (`shadow_cost = 0.0`): physically grounded habitat or chemical-reduction actions already clear all latent guardrails without eroding baseline.
- **6 / 18** ecosystems (`03` Transboundary Fisheries, `04` Pollinator Tipping, `05` Ash Dieback, `08` Yellowstone Wolves, `11` FutureMoss Peatlands, `18` Logical Dryland & Marsh Resilience) show **`:guardrail_shortfall`** without active baseline erosion — naive KPI choices improve over `no_intervention` yet miss an SMS floor (e.g. unbuffered shared-flower *Apis* spillover on wildflower strips, decade-scale lag before newly bred ash replace veteran trees, narrow wild *Sphagnum* plugs under-sampling allelic diversity, or seeding-only dryland greening failing to rebuild soil infiltration and compound-shock basin stability).
- **10 / 18** ecosystems (`02`, `07`, `09`, `10`, `12`, `13`, `14`, `15`, `16`, `17`) exhibit **`:active_erosion`** under unconstrained short-term KPI maximisation. Crucially, this is **a property of naive single-metric deployment — not an indictment of accelerated adaptation technologies themselves**:
  - In **Cases 02, 05, 10, 11, 13, 16, 17, and 18**, **a self-sustaining ecological/ARIA or multi-facet portfolio strategy IS the non-coerced, guardrailed winner (`P = 1.0` on every latent axis)** — replacing naive mesophilic dosing (`swab_triggered_native_probiotic` in Case 02, replaced by in-situ psychrotolerant `cold_adapted_native_consortium` rather than captive *ex situ* subsidies), conventional chemical fungicide (`fungicide_standard` in Case 10, replaced by IMPULSA+SPEED `combined_priming_with_qc`), narrow clonal plugs (`wild_selected_plugs` in Case 11, replaced by `assisted_crossing`), slow sapling-only replacement (`fast_flowering_breeding` in Case 05, replaced by `mature_tree_ribozyme_graft`), naive single-loch stocking (`single_loch_surrogate_extant` in Case 13, replaced by self-sustaining `integrated_remediation_and_split_surrogate` thermally tolerant Arctic charr), naive KPI-led single-trait scale-up (`kpi_single_trait_scaleup` in Case 16, replaced by `guardrailed_causal_portfolio`), naive species-richness scraping (`species_rich_mosaic` under headline England Statutory BNG KPIs in Case 17, replaced by `balanced_multi_facet_corridor` preserving evenness/functional dispersion, phylogenetic/dark integrity, and corridor $N_e$), and naive annual greening seeding (`propagule_seeding_only` in Case 18, replaced by `phased_soil_and_propagule_restoration` restoring soil–water–vegetation feedback).
  - Genuine technology-vs-resilience trade-offs appear when narrow single-trait vigour over-stabilises dynamic habitat (`genomic_hybrid_vigorous` in Case 12), when unmeasured allele fitness costs/CSD or virulence escape limit biotechnology deployment (`Case 04`), or when programme portfolios chase headline instrumental KPIs (`Case 14`).
- **18 / 18** passive or regulatory-default monitoring proxies exhibit substantial **Blackwell deficiency** (`0.299–0.738`, median `0.533`) relative to targeted active stress-testing, perturbation pilots, soil-recovery timescale assays, repeated-visit occupancy/dark-pool assays, or genomic assays, with **16 / 18** proven to be strict Blackwell garblings (`is_garbling_of_reference == true`).

---

## Cross-Ecosystem Audit Matrix (All 18 Case Studies)

All figures below are deterministic outputs of `run_<case>(seed = 2026)` at the default $1 - \alpha = 0.75$ (or case-specific $0.80$) chance-constraint confidence floor (`guardrailed_feasible == true` in all 18/18 cases). `Divergence` distinguishes **Aligned** (`:aligned`), **Shortfall** (`:guardrail_shortfall`, improves/preserves all axes vs. baseline yet misses an SMS threshold), and **Active erosion** (`:active_erosion`, degrades at least one latent axis below baseline):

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
| 16 | `causal_meta_voi_synthesis` | **Flagship Synthesis** | `kpi_single_trait_scaleup` | `guardrailed_causal_portfolio` | Active erosion | `site_prediction_floor`, `genetic_ne_f2_integrity`, `causal_noncoercion_margin` *(all 3 eroded)* | `7.752 / 9.690` | `0.678` (`true`) |
| 17 | `contested_biodiversity_trolley` | **Wave 8 ECC** | `species_rich_mosaic` | `balanced_multi_facet_corridor` | Active erosion | `evenness_functional_stability`, `phylogenetic_dark_integrity`, `genetic_connectivity_margin` *(all 3 eroded)* | `5.738 / 7.650` | `0.559` (`true`) |
| 18 | `logical_dryland_and_marsh_resilience` | **Wave 9 Logic→ODE** | `propagule_seeding_only` | `phased_soil_and_propagule_restoration` | Shortfall | `pulse_basin_stability_floor`, `transient_functional_retention`, `catchment_ranked_stability_margin` *(breach, `+0.07–0.19` vs. base)* | `12.575 / 18.291` | `0.565` (`true`) |

*Units of shadow cost match each case study's native observable payoff scale (e.g., percentage-point establishment/survival indices in Cases 10–12, natural-capital or social-welfare points in Cases 02–05, 07–09, 13–18). In every case, exact linear-programming duality guarantees $0 \le \text{shadow\_cost\_mixed} \le \text{shadow\_cost\_pure}$.*

---

## Interpreting Coercion vs. Deployment Design in ARIA Projects

A common misreading of resilience audits is that biological adaptation technologies are inherently "coerced". The 18-case audit shows the opposite: **whether an intervention creates coerced or self-sustaining resilience depends on deployment design and co-stressors, not on biotechnology per se**:

- **Conventional baselines coerced, ARIA resolves them (Case 10):** Conventional chemical fungicides (`fungicide_standard`) maximise short-term nursery oak survival while stripping phyllosphere fungi (`-0.45`). ARIA's `combined_priming_with_qc` (IMPULSA + SPEED) passes both guardrails at `P = 1.0`.
- **Self-sustaining in-situ / ARIA deployment vs. naive single-metric deployment (Cases 02, 05, 11, 13, 16, 17):** In Case 13 (AquaAdapt Arctic charr), introducing thermally tolerant charr that breed in the wild is **not** inherently coerced — when deployed via `integrated_remediation_and_split_surrogate` (split-loch refuge banking + catchment phosphorus/oxygen remediation), it achieves higher allelic retention than `no_intervention` (`0.982` vs. `0.971`) and positive evolutionary-rescue margin (`+0.058`, `P = 1.0` on both guardrails). Only the naive `single_loch_surrogate_extant` release mode is coerced, because heavy captive stocking into an already-hypoxic extant loch triggers Ryman–Laikre $N_e$ dilution (`-0.151`), masks delayed $F_2$ outbreeding depression behind $F_1$ census counts, and leaves catchment hypoxia unaddressed. Likewise, in Case 02 (SHIELD), adding an in-situ psychrotolerant consortium (`cold_adapted_native_consortium`) closes *Bsal*'s cool-pond thermal refuge (`P = 1.0` on both axes, cutting pure shadow cost from `12.58` for an *ex situ* captive subsidy down to `4.32`), while `assisted_crossing` (Case 11), `mature_tree_ribozyme_graft` (Case 05), `guardrailed_causal_portfolio` (Case 16), and `balanced_multi_facet_corridor` (Case 17) resolve diversity, veteran-lag, transfer, and biodiversity-facet gaps at `P = 1.0`.
- **Genuine ecological or biosafety trade-offs (Cases 04, 12, 14):** Vigorous marram hybrids (`Case 12`) genuinely trade off bare-sand mobile-dune biodiversity (`-0.60`) and plant–soil pathogen stability against crest height; unbuffered wildflower habitat restoration (`Case 04`) strictly improves network stability (`+0.05` vs. baseline) yet suffers a floral *Apis* DWV spillover shortfall unless paired with pesticide reduction or apiary biosecurity (while DIP virulence escape and unmeasured HLA allele fitness costs/CSD pose distinct biosafety risks); and chasing headline instrumental portfolio KPIs erodes cross-frame legitimacy (`Case 14`).

---

## Six Actionable Programme-Design Recommendations

### 1. Replace Scalar Resilience Utilities with Plural Safe Minimum Standard Guardrails

Do not attempt to collapse unobservable ecological resilience into a single utility or regret exchange rate alongside measurable KPIs. Instead:

- Keep the primary objective strictly in directly measurable outcome units (`PayoffTable` of observed survival, yield, flood attenuation, or cost-effectiveness).
- Specify two or more orthogonal latent resilience axes via [`ResilienceGuardrail`](@ref) (or upstream `DecisionAnalysis.ChanceGuardrail`), each grounded in an explicit `EcologicalInterfaces.AbstractResilienceDefinition` (e.g. `AsymptoticResilience`, `TransientReactivity`, `PersistenceResilience`, `StructuralStabilityResilience`, `CriticalSpeedResilience`, `RecoveryDebtResilience`, `EvolutionaryRescueResilience`).
- Enforce chance constraints $\mathbb{P}_p(R_k(a, \theta) \ge \tau_k) \ge 1 - \alpha_k$ via `DecisionAnalysis.guardrail_audit`, reporting `divergence_class` (`:aligned`, `:guardrail_shortfall`, `:active_erosion`) alongside `baseline_erosion_detected` and `guardrail_breach_detected` so active resilience erosion is never confused with a temporal lag or incomplete coverage.

### 2. Mandate Shadow-Cost Curves and Dual Sensitivity Reporting at Stage Gates

Whenever an intervention passes a headline KPI milestone, stage-gate reviews should require a [`shadow_cost_curve`](@ref) sweep across confidence levels $1 - \alpha \in [0.50, 0.95]$:

- **Portfolio blending reduces resilience costs:** Across all 16 non-aligned cases, optimal guardrailed portfolios (`shadow_cost_mixed`) strictly undercut pure single-action switching (`shadow_cost_pure`), often by 20–70% (e.g. Case 03: `3.314` vs `6.627`; Case 07: `21.539` vs `56.980`; Case 09: `2.397` vs `8.389`; Case 16: `7.752` vs `9.690`; Case 17: `5.738` vs `7.650`; Case 18: `12.575` vs `18.291`).
- **Dual shadow prices pinpoint binding risks:** `DecisionAnalysis.guardrail_dual_model` yields the exact marginal observable cost per unit tightening of each guardrail's confidence requirement $\lambda_k \ge 0$, immediately showing whether genetic diversity, transient reactivity, non-target biodiversity, or basin depth is the binding constraint.

### 3. Price Monitoring Proxies by Blackwell Deficiency Before Funding Surveillance

Observable proxies that track calm-regime KPIs routinely miss latent resilience erosion:

- Standard regulatory soil-`DT50` dossiers (Case 05, deficiency `0.462`), passive field skin-swabs (Case 02, `0.644`), uncorrected $\delta^{15}\mathrm{N}$ isotopes (Case 07, `0.360`), aerial beaver-dam counts (Case 09, `0.554`), LiDAR crest height (Case 12, `0.299`), presence-only eDNA census (Case 13, `0.341`), passive single-visit richness walkovers (Case 17, `0.559`), passive 2-year NDVI green-cover snapshots (Case 18, `0.565`), and passive rolling-variance early-warning signals (Cases 11 & 15, `0.302–0.738`) are severely deficient — and usually strict Blackwell garblings — relative to targeted active experiments.
- Fund **active perturbation pilots, contained cross-compatibility / stress trials, soil-recovery timescale assays, repeated-visit occupancy/dark-pool assays, and genomic $N_e$ panels** wherever `DecisionAnalysis.value_of_waiting` exceeds delay costs, rather than expanding noisy passive KPI dashboards that decay further under Goodhart gaming (Case 14).

### 4. Require Formally Checked Guardrail, VOI, Conception-Robustness & Petri-Commutation Certificates for High-Stakes Deployments

Because stage-gate safety, research-prioritisation, biodiversity-target, and logical-to-ODE conversion claims can be disputed across institutional value frames (TA5), [`export_resilience_guardrail_certificate`](@ref), [`export_case_voi_certificate`](@ref), [`export_case_robust_voi_certificate`](@ref), [`export_case_conception_certificate`](@ref), and optional [`certify_case_study`](@ref) rationalise guardrail, VOI, contested-conception, and Boolean–Petri commutation problems to exact `Rational{BigInt}` arithmetic and export `"guardrail-certificate/1"`, `"voi-certificate/1"`, `"robust-voi-certificate/1"`, `"conception-robustness/1"`, `"conception-slippage/1"`, and `"boolean-petri-correspondence/1"` JSON witnesses verified by independently audited **Lean 4.30** checkers (`lake exe check_certificate`):

- All **18 / 18** case studies in `EcologicalCaseStudies.jl` were verified via `scripts/verify_guardrail_certificates.jl` against the **Lean 4.30** checker binary built from sibling repository [`DecisionAnalysis.jl/proofs`](https://github.com/ecorecipes/DecisionAnalysis.jl/tree/main/proofs) (`lake exe check_certificate`: `18/18 accepted: yes`, `Certificate.RawGuardrail.accepts_sound: applies`, including Case 16 exact rational shadow cost `969/125 = 7.752`, Case 17 exact rational shadow cost `459/80 = 5.7375`, and Case 18 exact rational shadow cost `12.575`, plus a tampered-dual negative control confirmed rejected; note that CI in this repository runs Julia tests only and does not build Lean, so independent re-verification requires building `DecisionAnalysis.jl/proofs` locally).
- Flagship Case Study 16 (`causal_meta_voi_synthesis`) additionally exports exact-rational JSON witnesses verified via `scripts/verify_guardrail_certificates.jl` against `DecisionAnalysis.jl/proofs` for **both** `"voi-certificate/1"` (`evpi = 15/2`, strictly superadditive conjunctive pair `superadditive = true`, `Certificate.RawVOI.accepts_sound: applies`) and `"robust-voi-certificate/1"` (`envelope = [6, 12]`, `Certificate.RawRobustVOI.accepts_sound: applies`), each with tampered negative controls confirmed rejected.
- Flagship Case Study 17 (`contested_biodiversity_trolley`) exports exact-rational JSON witnesses verified offline via `scripts/verify_guardrail_certificates.jl` for **both** modes of `"conception-robustness/1"` (`contested_post_info` certifying `post_info_consensus_prob <= 0` and `residual_normative_conflict >= 1`, plus `unanimous` certifying corridor dominance over status quo; `Certificate.RawConceptionRobustness.accepts_sound: applies`) and optional `CategoricalEcology` `"conception-slippage/1"` (`ConceptionPresheaf` with empty global sections and exact max conceptual slippage), each with tampered negative controls confirmed rejected.
- Flagship Case Study 18 (`logical_dryland_and_marsh_resilience`) exports an exact-rational JSON witness verified offline via `scripts/verify_guardrail_certificates.jl` against `CategoricalEcology.jl/proofs` for optional `CategoricalEcology` **`"boolean-petri-correspondence/1"`**, certifying exact `max_defect = 0` commutation between complementary-place minterm `OpenPetriCospan` mass-action dynamics and `BooleCube` multilinear interpolation (contrasted with non-zero `:clause` syntax defects), with tampered negative controls confirmed rejected.
- All underlying mathematical properties — chance-constraint antotonicity, non-negative shadow cost, LP weak and strong duality, mixed-vs-pure shadow-cost dominance, Blackwell garbling EVSI dominance, superadditive conjunctive VOI, credal robust EVPI envelopes, conception unanimity/residual conflict bounds, presheaf conceptual slippage, and Boolean-to-Petri minterm commutation — are machine-checked in Lean 4.30 (`DecisionAnalysisProofs/Finite/` and `CategoricalEcology.jl/proofs`).
- Every portfolio decision, its binding dual shadow prices, its research-funding VOI claim, its conception-pluralism audit, and its logical-to-continuous model commutation can therefore be archived as a self-contained, independently replayable JSON certificate.

### 5. Separate Epistemic Uncertainty from Essentially Contested Conceptions via Box 4 `CommitmentLedger`s

Not every conservation dispute can be resolved by collecting more data. Across the **2 × 2 Observable/Latent × Uncontested/Contested taxonomy**, biodiversity under KMGBF Target 1 and England's Statutory BNG is an **essentially contested concept** (Gallie 1956; Newman & Peres-Neto 2026):

- **Audit `(V, U, C)` before commissioning surveys:** In Case 17 (`:contested_biodiversity_trolley`), exact 3-axis Shapley decomposition (`EcologicalSensitivity.vuc_decomposition`) shows that **normative conception choice (`C = 80.1%`)** dominates both epistemic dispersal/detection uncertainty (`U = 15.5%`) and aleatory drought variability (`V = 4.4%`), driving `75.2%` of optimal-action flips (`post_info_consensus_prob = 0.0`).
- **Audit representational curvature and species-pool scope:** Strictly increasing transformations (Shannon $H$ vs. Hill $\exp(H)$; Gini–Simpson vs. inverse Simpson) flip both expected-utility winners and hydrology study ENBS (`-0.160` vs. `+0.730`), while locally absent dark diversity (`2.511` at `:wareham_corridor_north` despite `Chao1 = 0.000`) is a normative scope choice distinct from repeated-visit occupancy detection shortfall (`+0.196`).
- **Publish Box 4 `CommitmentLedger`s alongside `EvidenceLedger`s:** Cases 15, 16, 17, and 18 ship machine-checked [`CommitmentLedger`](@ref) disclosures (`ModelProvenance.jl v0.1.1`) tagging substantive, representational, and technical choices across [`VALID_CONTESTATION_DIMENSIONS`](@ref), pairing immediate protection of spatial consensus cores (`:arne_wet_mire`) with Swing/AHP, PROMETHEE, Schulze, and Nash deliberative charters (`:balanced_multi_facet_corridor`) for contested parcels.

### 6. Audit Qualitative-to-Continuous Realization Ensembles, Ranked CLDs & Petri-Net Commutation

When restoration programmes begin from qualitative Boolean rules or stakeholder-elicited `-3..+3` causal loop diagrams (Case 18, `:logical_dryland_and_marsh_resilience`), never rely on a single ad-hoc ODE conversion or unverified Fuzzy Cognitive Map iteration:

- **Test multi-realization ensembles and quantify converter variance:** Lifting the exact same dryland Boolean network across five continuous realizations (`BooleCube`, `NormalizedHillCube`, `GlassSwitching`, `NetfluxHill`, `RecursiveLogistic`) reveals that **converter choice alone drives `17.3%`** of restoration outcome variance in 3-axis `(V, U, C)` Shapley attribution (`V = 42.7%`, `U = 40.0%`, `C = 17.3%`). Truth-table-canonical `BooleCube` and `NormalizedHillCube` remain strictly invariant to logically equivalent syntax rewrites (`0.000`) and Schwieger trap-space boundaries (`0.000` leakage), whereas AST-compiled `NetfluxHill` (`0.151`) and `RecursiveLogistic` (`0.213`) depend on formula syntax and unnormalised `OrdinaryHillCube` leaks `0.135` across trap faces.
- **Sample ranked CLDs over the order polytope and check boundary & discrete-time semantics:** Converting stakeholder `-3..+3` wet-marsh ranks through `realize_ode_ensemble` preserves ordinal rankings (`100%` `verify_rank_order`) and `INDETERMINATE` edges without fabricating cardinal ratios, exposes whether extinction boundaries are strictly absorbing (zero-immigration gLV keeps `Reed(t) = 0`) versus open (bounded sigmoids regenerate from zero), and flags discrete FCM vs. continuous ODE stability reversals (`rho = 1.322 > 1` unstable while `alpha = -0.820 < 0` stable).
- **Price kinetic field measurements only where realization conceptions diverge:** From bare degraded drylands, all five ODE realizations unanimously favour `phased_soil_and_propagule_restoration` (`contestation_regime = :consensus_now`) without extra sampling; near a triage separatrix, however, an active soil-timescale $\tau_S$ & water-threshold $k_W$ field pilot delivers positive mean ENBS (`+1.393`, up to `+5.81` in threshold-sensitive ODEs), whereas a garbled propagule assay yields strictly negative ENBS (`-1.500`) across every realization.

---

## Reproducing the Cross-Ecosystem Audit

```julia
using DecisionAnalysis
using EcologicalCaseStudies

res = run_oak_woodlands(; seed = 2026)
aud = res.stages.resilience_audit
println(aud.divergence_class, " | eroded=", aud.naive_degrades_baseline)
println(resilience_audit_table(aud))

# Export exact rational Lean 4.30 guardrail, VOI, robust-VOI, conception-robustness & Petri witnesses
res16 = run_causal_meta_voi_synthesis(; seed = 2026)
export_resilience_guardrail_certificate("case16_guardrail_cert.json", res16.stages.resilience_audit)
c16 = res16.stages.certificates
export_case_voi_certificate(
    "case16_voi_cert.json",
    c16.voi_problem_exact;
    partition = c16.voi_partition,
    experiment = c16.voi_experiment_exact,
    joint_experiments = c16.voi_joint_experiments_exact
)
export_case_robust_voi_certificate("case16_robust_voi_cert.json", c16.robust_voi_problem_exact)

res17 = run_contested_biodiversity_trolley(; seed = 2026)
export_resilience_guardrail_certificate("case17_guardrail_cert.json", res17.stages.resilience_audit)
export_case_conception_certificate(
    "case17_conception_cert.json",
    res17.stages.conception_decision_audit.conception_set,
    res17.stages.conception_decision_audit.belief
)

res18 = run_logical_dryland_and_marsh_resilience(; seed = 2026)
export_resilience_guardrail_certificate("case18_guardrail_cert.json", res18.stages.resilience_audit)
println(render_commitments_markdown(res18.stages.commitment_ledger))
```
