# EcologicalCaseStudies.jl

*Literature-backed, full-loop ecological case studies across the `ecorecipes` Julia 1.13 ecosystem — with explicit provenance grading and quantified knowledge gaps.*

`EcologicalCaseStudies.jl` integrates 23 pure-MIT `ecorecipes` packages (plus 6 optional weak-dependency extensions) into **15 end-to-end ecological case studies** spanning individual species, populations, communities, ecosystems, and socio-ecological governance. Every scenario is deterministic, runnable in seconds via a typed Julia API, accompanied by an executed Quarto tutorial (Markdown, standalone HTML, and LuaLaTeX PDF), and anchored by a machine-checked primary-source bibliography (`338` verified BibTeX entries).

## Design Principles

1. **Evidence provenance as a first-class API:** Every parameter entering a case study is recorded in a [`LiteratureParameter`](@ref) struct carrying its baseline value, plausible literature range, physical units, verified BibTeX keys, source system, and one of five explicit [`VALID_EVIDENCE_GRADES`](@ref) (`:empirical`, `:meta_analysis`, `:proxy_taxon`, `:expert_elicitation`, `:knowledge_gap`).
2. **Explicit knowledge gaps priced by Value of Information:** Every genuine empirical, mechanistic, or governance unknown is registered in a [`KnowledgeGap`](@ref) record, displayed in every case study's tutorial, and stressed via credal intervals, structural-hypothesis contrasts, or `DecisionAnalysis.evpi`/`evppi`/`evsi` to reveal which gaps actually alter management decisions.
3. **Standardised latent-resilience side-effect auditing across all 15/15 cases:** Every case study exposes `stages.resilience_audit::ResilienceSideEffectAudit`, backed by `DecisionAnalysis.jl v0.1.3`'s Lean-4.30-verified chance-constrained Safe Minimum Standard engine (`ChanceGuardrail`, `guardrail_audit`, `shadow_cost_curve`, `proxy_monitor_bound`). See the [ARIA Policy Brief](policy_brief.md) for cross-programme synthesis findings.
4. **Pure-MIT core with clean optional bridges:** Core `[deps]` are strictly MIT-licensed and free of heavy copyleft or symbolic-algebra stacks. Optional weak-dependency extensions unlock live couplings to [`CategoricalEcology.jl`](https://github.com/ecorecipes/CategoricalEcology.jl) (exact rational certificates), [`AshDieback.jl`](https://github.com/ecorecipes/AshDieback.jl) (CeCILL v2.1), [`Aeolis.jl`](https://github.com/ecorecipes/Aeolis.jl) (GPLv3+), [`QTLSim.jl`](https://github.com/ecorecipes/QTLSim.jl) (GPLv3+), [`PowderyMildew.jl`](https://github.com/ecorecipes/PowderyMildew.jl), and [`Chytridiomycosis.jl`](https://github.com/ecorecipes/Chytridiomycosis.jl).

## The 15 Case Studies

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
