# EcologicalCaseStudies.jl

*Literature-backed, full-loop ecological case studies across the `ecorecipes` Julia 1.13 ecosystem — with explicit provenance grading and quantified knowledge gaps.*

`EcologicalCaseStudies.jl` integrates 30 pure-MIT `ecorecipes` packages (including [`ModelProvenance.jl`](https://github.com/ecorecipes/ModelProvenance.jl), [`EcologicalMetaAnalysis.jl`](https://github.com/ecorecipes/EcologicalMetaAnalysis.jl), [`EcologicalCausalInference.jl`](https://github.com/ecorecipes/EcologicalCausalInference.jl), [`AssistedAdaptationDesign.jl`](https://github.com/ecorecipes/AssistedAdaptationDesign.jl), [`EcologicalSensitivity.jl`](https://github.com/ecorecipes/EcologicalSensitivity.jl), [`CausalLoopDiagrams.jl`](https://github.com/ecorecipes/CausalLoopDiagrams.jl), and [`LogicalEcologicalNetworks.jl`](https://github.com/ecorecipes/LogicalEcologicalNetworks.jl), plus 6 optional weak-dependency extensions) into **18 end-to-end ecological case studies** spanning individual species, populations, communities, ecosystems, and socio-ecological governance. Every scenario is deterministic, runnable in seconds via a typed Julia API, accompanied by an executed Quarto tutorial (Markdown, standalone HTML, and LuaLaTeX PDF), and anchored by a machine-checked primary-source bibliography (`415` verified BibTeX entries).

## Design Principles

1. **Dual epistemic & conceptual provenance as a first-class API (`ModelProvenance.jl v0.1.1`):** Every empirical parameter is recorded in a re-exported [`LiteratureParameter`](@ref) struct carrying its baseline value, plausible literature range, physical units, verified BibTeX keys, source system, uncertainty axis ([`VALID_UNCERTAINTY_AXES`](@ref)), and one of five explicit [`VALID_EVIDENCE_GRADES`](@ref) (`:empirical`, `:meta_analysis`, `:proxy_taxon`, `:expert_elicitation`, `:knowledge_gap`), interoperable with [`EvidenceLedger`](@ref) and [`VALID_GAP_CLASSES`](@ref). Cases 15–18 additionally carry machine-checked Box 4 [`CommitmentLedger`](@ref) disclosures across [`VALID_COMMITMENT_LAYERS`](@ref) and [`VALID_CONTESTATION_DIMENSIONS`](@ref) (`verify_commitments`, `annotate_consequential_commitments`, `render_commitments_markdown`).
2. **Explicit knowledge gaps & essentially contested concepts priced by dual `(V, U, C)` and VOI audits:** Every genuine empirical, mechanistic, or governance unknown is registered in a [`KnowledgeGap`](@ref) record, displayed in every case study's tutorial, and stressed via credal intervals, structural-hypothesis contrasts, `DecisionAnalysis.jl v0.1.6` (`evpi`, `evppi`, `evsi`, `conjunctive_voi_screen`, `guardrailed_evpi`, `value_frame_voi`, `ConceptionSet`, `conception_audit`, `representational_curvature_audit`), `ExpertElicitation.jl v0.1.3` (`mc_decision_problem`, `mc_sensitivity_vs_voi`), and `EcologicalSensitivity.jl v0.1.1` (`compare_sensitivity_vs_voi`, `vuc_decomposition`, `decision_flip_attribution`) to separate data-reducible epistemic shortfalls from irreducible normative contestation and model-realization choice.
3. **Standardised latent-resilience side-effect auditing & Lean 4.30 certificates across all 18/18 cases:** Every case study exposes `stages.resilience_audit::ResilienceSideEffectAudit`, backed by `DecisionAnalysis.jl`'s Lean-4.30-verified chance-constrained Safe Minimum Standard engine (`ChanceGuardrail`, `guardrail_audit`, `guardrailed_evpi`, `shadow_cost_curve`, `proxy_monitor_bound`) plus exact-rational `"guardrail-certificate/1"`, `"voi-certificate/1"`, `"robust-voi-certificate/1"`, `"conception-robustness/1"`, and optional `CategoricalEcology` `"conception-slippage/1"` and `"boolean-petri-correspondence/1"` exporters. See the [ARIA Policy Brief](policy_brief.md) for cross-programme synthesis findings.
4. **Pure-MIT core with clean optional bridges:** Core `[deps]` are strictly MIT-licensed and Catlab-free. Six optional weak-dependency extensions unlock live couplings to [`CategoricalEcology.jl`](https://github.com/ecorecipes/CategoricalEcology.jl) (exact rational categorical certificates including `"conception-slippage/1"` and `"boolean-petri-correspondence/1"`), [`AshDieback.jl`](https://github.com/ecorecipes/AshDieback.jl) (CeCILL v2.1), [`Aeolis.jl`](https://github.com/ecorecipes/Aeolis.jl) (GPLv3+), [`QTLSim.jl`](https://github.com/ecorecipes/QTLSim.jl) (GPLv3+), [`PowderyMildew.jl`](https://github.com/ecorecipes/PowderyMildew.jl), and [`Chytridiomycosis.jl`](https://github.com/ecorecipes/Chytridiomycosis.jl).

## The 18 Case Studies

| # | Case Study | System & Programme Alignment | Core Pipeline |
|---:|---|---|---|
| 01 | `wildfire_watershed` | Wildfire → watershed → genetics/PVA → reserves → landowner auctions | `LandscapeDisturbance` → `EcologicalDistributionModels` → `LandscapeConnectivity` → `EffectivePopulationSize` + `PopulationViability` → `ConservationPlanning` → `SocioEcologicalGames` → `DecisionAnalysis` |
| 02 | `wildlife_disease_shield` | Amphibian *Bsal*/*Bd* surveillance, elicitation & holobiont adaptive response *(ARIA SHIELD)* | `ExpertElicitation` + `BayesianNetworkLearning` → `WildlifeEpidemiology` → `EcologicalMonitoring` → `AdaptiveManagement` → `DecisionAnalysis` |
| 03 | `transboundary_fisheries` | Ecosystem-based transboundary upwelling fisheries under warming & regime shifts | `EcosystemEnergetics` + `CommunityMatrices` + `BiodiversityMetrics` + `DynamicalResilience` → `SocioEcologicalGames` → `AdaptiveManagement` → `DecisionAnalysis` |
| 04 | `pollinator_tipping` | Pollinator-network tipping, viral spillover & evolutionary rescue *(ARIA HLA & DWV DIPs)* | `BipartiteEcologicalNetworks` + `WildlifeEpidemiology` + `EffectivePopulationSize` + `PopulationViability` + `ResilienceCore` → `DecisionAnalysis` |
| 05 | `ash_dieback` | UK ash dieback (*Hymenoscyphus fraxineus*) multi-scale management *(ARIA RNAi, Reversible Flowering, Ribozyme Grafts, TA5)* | `MatrixProjectionModels` + `WildlifeEpidemiology` + `EffectivePopulationSize` + `PopulationViability` + `BiodiversityMetrics` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 06 | `bumblebee_microbiome` | Engineering the bumblebee (*Bombus terrestris*) gut microbiome (*Snodgrassella alvi*) against neonicotinoids | `WildlifeEpidemiology` + `MatrixProjectionModels` + `PopulationViability` + `BipartiteEcologicalNetworks` + `ExpertElicitation` → `DecisionAnalysis` |
| 07 | `octopus_blue_crab` | Adriatic *Octopus vulgaris*–*Callinectes sapidus* biocontrol & salinity refuges | `FoodWebDynamics` + `CommunityMatrices` + `ResilienceCore` + `CellularAutomataCore` + `EcologicalMonitoring` + `AdaptiveManagement` → `DecisionAnalysis` |
| 08 | `yellowstone_wolves` | Yellowstone grey wolf (*Canis lupus*) reintroduction, founder genetics & willow–hydrology debate | `EffectivePopulationSize` + `PopulationViability` + `FoodWebDynamics` + `DynamicalResilience` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 09 | `uk_beavers` | UK Eurasian beaver (*Castor fiber*) reintroduction: flood attenuation, river DCI, genetics & PES | `LandscapeDisturbance` + `LandscapeConnectivity` + `EffectivePopulationSize` + `PopulationViability` + `BiodiversityMetrics` + `ConservationPlanning` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 10 | `oak_woodlands` | UK oak woodland resilience: defence priming & drought seed priming *(ARIA IMPULSA & SPEED)* | `MatrixProjectionModels` + `WildlifeEpidemiology` + `EffectivePopulationSize` + `ResilienceCore` + `EcologicalMonitoring` + `AdaptiveManagement` → `DecisionAnalysis` |
| 11 | `futuremoss_peatlands` | Peatland *Sphagnum* restoration under warming & drought *(ARIA FutureMoss)* | `EcologicalDistributionModels` + `EcosystemEnergetics` + `DynamicalResilience` + `EffectivePopulationSize` + `ConservationPlanning` → `DecisionAnalysis` |
| 12 | `marram_dunes` | Climate-resilient coastal dunes & marram grass (*Calamagrostis arenaria*) *(ARIA Marram & TA5)* | `DynamicalResilience` + `BiodiversityMetrics` + `EffectivePopulationSize` + `PopulationViability` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 13 | `aquaadapt_charr` | Arctic charr (*Salvelinus alpinus*) thermal adaptation & surrogate broodstock *(ARIA AquaAdapt)* | `MatrixProjectionModels` + `EffectivePopulationSize` + `PopulationViability` + `EcologicalMonitoring` → `DecisionAnalysis` |
| 14 | `portfolio_governance` | Governing an accelerated adaptation portfolio under plural value frames, verification triage & trial design *(ARIA TA3 MERGE / TA4 / TA5)* | `ExpertElicitation` + `SocioEcologicalGames` + `ConservationPlanning` + `EcologicalMonitoring` → `DecisionAnalysis` |
| 15 | `resilience_side_effects` | Observable outcomes vs. latent resilience side-effects, coerced resilience, chance-constrained guardrails & proxy deficiency *(Cross-Programme ARIA Synthesis)* | `DynamicalResilience` + `ResilienceCore` + `EffectivePopulationSize` + `PopulationViability` + `DecisionAnalysis` (`constrained_policy_model`, `deficiency`, `prim_boxes`, `value_of_waiting`) |
| 16 | `causal_meta_voi_synthesis` | UK multi-ecosystem restoration & accelerated-adaptation synthesis uniting meta-analytic site transfer, longitudinal/ADMG/econometric causal inference, assisted-adaptation breeding design, sensitivity-vs-VOI priority inversions, Goodhart agency & Lean 4.30 guardrail/VOI certificates *(Flagship Wave 7 Synthesis)* | `ModelProvenance` + `EcologicalMetaAnalysis` + `EcologicalCausalInference` + `AssistedAdaptationDesign` + `EcologicalSensitivity` + `ExpertElicitation` + `SocioEcologicalGames` + `AdaptiveManagement` + `DecisionAnalysis` |
| 17 | `contested_biodiversity_trolley` | UK coastal-heathland & calcareous-grassland conservation trolley problem under essentially contested biodiversity: Hill crossings, rarity-to-dominance weighting, additive vs. multiplicative $\beta$ flips, occupancy vs. dark diversity, representational curvature flips, `(V, U, C)` Shapley attribution, spatial consensus/contested reserves, deliberative charters, Box 4 `CommitmentLedger` & Lean 4.30 `"conception-robustness/1"` + `"conception-slippage/1"` certificates *(Flagship Wave 8 ECC Synthesis)* | `BiodiversityMetrics` + `EcologicalMonitoring` + `DecisionAnalysis` + `EcologicalSensitivity` + `ConservationPlanning` + `ExpertElicitation` + `SocioEcologicalGames` + `ModelProvenance` |
| 18 | `logical_dryland_and_marsh_resilience` | Dryland vegetation–soil–water restoration logical network coupled with a stakeholder-elicited `-3..+3` ranked wet-marsh CLD: asynchronous/threshold/most-permissive reachability, 5 continuous ODE realizations (`BooleCube`, `NormalizedHillCube`, `GlassSwitching`, `NetfluxHill`, `RecursiveLogistic`), syntax-sensitivity & trap-space invariance audits, Veliz-Cuba contraction, order-polytope vs. absorbing-zero gLV & FCM stability shift, continuous resilience quartet (Eqs. 50–51 & hysteresis), realization-conception VOI, `(V, U, C)` Shapley attribution, Box 4 `CommitmentLedger` & Lean 4.30 `"boolean-petri-correspondence/1"` *(Flagship Wave 9 Logic→ODE Synthesis)* | `LogicalEcologicalNetworks` + `CausalLoopDiagrams` + `DynamicalResilience` + `ResilienceCore` + `DecisionAnalysis` + `EcologicalSensitivity` + `ModelProvenance` |

## Installation

```julia
using Pkg
Pkg.Registry.add(RegistrySpec(url = "https://github.com/ecorecipes/EcorecipesRegistry"))
Pkg.add("EcologicalCaseStudies")
```

## Quick Start

```julia
using EcologicalCaseStudies

list_case_studies()
spec = case_study_spec(:yellowstone_wolves)
verify_provenance(spec)

res = run_yellowstone_wolves(seed = 2026)
res.recommended_action
res.metrics
res.voi_summary
```
