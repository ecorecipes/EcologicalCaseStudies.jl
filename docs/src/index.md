# EcologicalCaseStudies.jl

*Literature-backed, full-loop ecological case studies across the `ecorecipes` Julia 1.13 ecosystem — cleanly separated into **Published** empirical benchmarks and **Exploratory (ARIA)** prospective interventions, with explicit provenance grading and quantified knowledge gaps.*

`EcologicalCaseStudies.jl` integrates 30 pure-MIT `ecorecipes` packages (including [`ModelProvenance.jl`](https://github.com/ecorecipes/ModelProvenance.jl), [`EcologicalMetaAnalysis.jl`](https://github.com/ecorecipes/EcologicalMetaAnalysis.jl), [`EcologicalCausalInference.jl`](https://github.com/ecorecipes/EcologicalCausalInference.jl), [`AssistedAdaptationDesign.jl`](https://github.com/ecorecipes/AssistedAdaptationDesign.jl), [`EcologicalSensitivity.jl`](https://github.com/ecorecipes/EcologicalSensitivity.jl), [`CausalLoopDiagrams.jl`](https://github.com/ecorecipes/CausalLoopDiagrams.jl), and [`LogicalEcologicalNetworks.jl`](https://github.com/ecorecipes/LogicalEcologicalNetworks.jl), plus 6 optional weak-dependency extensions) into **30 end-to-end ecological case studies** (**19 `:published`** empirical/management studies + **11 `:exploratory`** ARIA/prospective intervention stress tests). Every scenario is deterministic, runnable in seconds via a typed Julia API, accompanied by an executed Quarto tutorial (Markdown, standalone HTML, and LuaLaTeX PDF), and anchored by a machine-checked primary-source bibliography (`vignettes/references.bib`).

## Design Principles

1. **Explicit separation of Published vs. Exploratory benchmarks (`VALID_CASE_CATEGORIES`):** Every [`CaseStudySpec`](@ref) declares `category::Symbol` as either `:published` (anchored directly in published empirical, experimental, observational, meta-analytic, or implemented management studies) or `:exploratory` (prospective/speculative ARIA Accelerated Adaptation or engineered-intervention stress tests where core field parameters remain unmeasured knowledge gaps). Filter programmatically via [`published_case_studies`](@ref), [`exploratory_case_studies`](@ref), [`list_case_studies`](@ref), and [`case_study_category`](@ref).
2. **Dual epistemic & conceptual provenance (`ModelProvenance.jl v0.1.1`):** Every parameter is recorded in a [`LiteratureParameter`](@ref) struct carrying baseline value, plausible range, units, verified BibTeX keys, source system, uncertainty axis ([`VALID_UNCERTAINTY_AXES`](@ref)), and one of five [`VALID_EVIDENCE_GRADES`](@ref), interoperable with [`EvidenceLedger`](@ref) and Box 4 [`CommitmentLedger`](@ref) disclosures.
3. **Explicit knowledge gaps priced by sensitivity, credal sets, and VOI:** Every genuine empirical, mechanistic, or governance unknown is registered in a [`KnowledgeGap`](@ref) record and evaluated via `evpi`, `evppi`, `evsi`, `enbs`, credal intervals, and `compare_sensitivity_vs_voi`.
4. **Standardised latent-resilience side-effect auditing & Lean 4.30 certificates across all 30/30 cases:** Every case study exposes `stages.resilience_audit::ResilienceSideEffectAudit`, backed by `DecisionAnalysis.jl`'s Lean-4.30-verified Safe Minimum Standard guardrail engine and exact-rational JSON certificate exporters.

## Published Case Studies (`:published`, 19)

| # | Case Study | Published System & Anchor Study | Core Pipeline |
|---:|---|---|---|
| 01 | `wildfire_watershed` | Wildfire → watershed → genetics/PVA → reserves → landowner VCG auctions | `LandscapeDisturbance` → `EcologicalDistributionModels` → `LandscapeConnectivity` → `EffectivePopulationSize` + `PopulationViability` → `ConservationPlanning` → `SocioEcologicalGames` → `DecisionAnalysis` |
| 03 | `transboundary_fisheries` | Ecosystem-based transboundary upwelling fisheries under warming & regime shifts | `EcosystemEnergetics` + `CommunityMatrices` + `BiodiversityMetrics` + `DynamicalResilience` → `SocioEcologicalGames` → `AdaptiveManagement` → `DecisionAnalysis` |
| 07 | `octopus_blue_crab` | Adriatic *Octopus vulgaris*–*Callinectes sapidus* biocontrol & salinity refuges | `FoodWebDynamics` + `CommunityMatrices` + `ResilienceCore` + `CellularAutomataCore` + `EcologicalMonitoring` + `AdaptiveManagement` → `DecisionAnalysis` |
| 08 | `yellowstone_wolves` | Yellowstone grey wolf (*Canis lupus*) reintroduction, founder genetics & willow–hydrology debate | `EffectivePopulationSize` + `PopulationViability` + `FoodWebDynamics` + `DynamicalResilience` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 09 | `uk_beavers` | UK Eurasian beaver (*Castor fiber*) reintroduction: flood attenuation, river DCI, genetics & PES | `LandscapeDisturbance` + `LandscapeConnectivity` + `EffectivePopulationSize` + `PopulationViability` + `BiodiversityMetrics` + `ConservationPlanning` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 17 | `contested_biodiversity_trolley` | UK coastal-heathland & calcareous-grassland conservation trolley problem (KMGBF / England BNG) | `BiodiversityMetrics` + `EcologicalMonitoring` + `DecisionAnalysis` + `EcologicalSensitivity` + `ConservationPlanning` + `ExpertElicitation` + `SocioEcologicalGames` + `ModelProvenance` |
| 18 | `logical_dryland_and_marsh_resilience` | Dryland vegetation–soil–water logical network & stakeholder-ranked wet-marsh CLD | `LogicalEcologicalNetworks` + `CausalLoopDiagrams` + `DynamicalResilience` + `ResilienceCore` + `DecisionAnalysis` + `EcologicalSensitivity` + `ModelProvenance` |
| 19 | `srs_corridor_colonization_credits` | Savannah River Site 18-year habitat-corridor experiment (Damschen et al. 2006, 2019, *Science*) | `ModelProvenance` + `LandscapeConnectivity` + `EcologicalMonitoring` + `EcologicalMetaAnalysis` + `EcologicalCausalInference` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 20 | `palau_coral_heat_tolerance` | Palau *Acropora digitifera* 30-day heat-tolerance assay (Humanes et al. 2022, *Proc. R. Soc. B*) | `ModelProvenance` + `AssistedAdaptationDesign` + `EcologicalCausalInference` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 21 | `mexico_pes_targeting` | Mexico PSAH Payments for Ecosystem Services environmental–poverty targeting (Alix-Garcia et al. 2015, *AEJ: Econ. Policy*) | `ModelProvenance` + `EcologicalCausalInference` + `SocioEcologicalGames` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 22 | `elwha_riparian_dam_removal` | Elwha River two-dam removal & reach-specific sediment mediation (Brown et al. 2022, *Ecol. Appl.*) | `ModelProvenance` + `LandscapeConnectivity` + `EcologicalCausalInference` + `EcologicalMetaAnalysis` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 23 | `pygmy_possum_genetic_rescue` | Mount Buller mountain pygmy possum (*Burramys parvus*) genetic rescue (Weeks et al. 2017, *Nat. Commun.*) | `ModelProvenance` + `AssistedAdaptationDesign` + `EffectivePopulationSize` + `MatrixProjectionModels` + `PopulationViability` + `EcologicalCausalInference` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 24 | `palmyra_eradication_plant_release` | Palmyra Atoll invasive rat eradication: native tree gains vs. 13× *Cocos nucifera* release (Wolf et al. 2018, *PLOS ONE*) | `ModelProvenance` + `EcologicalCausalInference` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 25 | `bef_china_host_parasitoid` | BEF-China 5-year multidimensional tree diversity & host–parasitoid networks (Wang et al. 2025, *eLife*) | `ModelProvenance` + `BiodiversityMetrics` + `BipartiteEcologicalNetworks` + `EcologicalCausalInference` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 26 | `virginia_eelgrass_service_recovery` | Virginia Coast Reserve *Zostera marina* seed restoration & service trajectories (Orth et al. 2020, *Sci. Adv.*) | `ModelProvenance` + `DynamicalResilience` + `EcologicalCausalInference` + `EcologicalMetaAnalysis` + `AdaptiveManagement` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 27 | `wns_probiotic_field_trial` | Bat white-nose syndrome probiotic randomized field trial & context reversal (Hoyt et al. 2019, *Sci. Rep.*) | `ModelProvenance` + `EcologicalMonitoring` + `EcologicalCausalInference` + `WildlifeEpidemiology` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 28 | `mallard_adaptive_harvest_learning` | 20-year U.S. midcontinent mallard Adaptive Harvest Management (Johnson et al. 2015, *Wildl. Soc. Bull.*) | `ModelProvenance` + `MatrixProjectionModels` + `EcologicalMonitoring` + `AdaptiveManagement` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 29 | `restoration_mean_variability` | Global terrestrial restoration mean-biodiversity & variability meta-analysis (Atkinson et al. 2022, *Ecol. Lett.*) | `ModelProvenance` + `EcologicalMetaAnalysis` + `BiodiversityMetrics` + `EcologicalSensitivity` + `DecisionAnalysis` |
| 30 | `puget_sound_qualitative_watershed` | Puget Sound 33-node, 143-link qualitative watershed social-ecological network (Magel & Francis 2022, *Front. Mar. Sci.*) | `ModelProvenance` + `CausalLoopDiagrams` + `CommunityMatrices` + `DynamicalResilience` + `LogicalEcologicalNetworks` + `EcologicalSensitivity` + `DecisionAnalysis` |

## Exploratory Case Studies — ARIA & Prospective Interventions (`:exploratory`, 11)

| # | Case Study | Prospective System & Programme Alignment | Core Pipeline |
|---:|---|---|---|
| 02 | `wildlife_disease_shield` | Amphibian *Bsal*/*Bd* surveillance, elicitation & holobiont adaptive response *(ARIA SHIELD)* | `ExpertElicitation` + `BayesianNetworkLearning` → `WildlifeEpidemiology` → `EcologicalMonitoring` → `AdaptiveManagement` → `DecisionAnalysis` |
| 04 | `pollinator_tipping` | Pollinator-network tipping, viral spillover & evolutionary rescue *(ARIA HLA & DWV DIPs)* | `BipartiteEcologicalNetworks` + `WildlifeEpidemiology` + `EffectivePopulationSize` + `PopulationViability` + `ResilienceCore` → `DecisionAnalysis` |
| 05 | `ash_dieback` | UK ash dieback (*Hymenoscyphus fraxineus*) multi-scale management *(ARIA RNAi, Reversible Flowering, Ribozyme Grafts, TA5)* | `MatrixProjectionModels` + `WildlifeEpidemiology` + `EffectivePopulationSize` + `PopulationViability` + `BiodiversityMetrics` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 06 | `bumblebee_microbiome` | Prospective engineering of the bumblebee (*Bombus terrestris*) gut microbiome against neonicotinoids | `WildlifeEpidemiology` + `MatrixProjectionModels` + `PopulationViability` + `BipartiteEcologicalNetworks` + `ExpertElicitation` → `DecisionAnalysis` |
| 10 | `oak_woodlands` | UK oak woodland resilience: defence priming & drought seed priming *(ARIA IMPULSA & SPEED)* | `MatrixProjectionModels` + `WildlifeEpidemiology` + `EffectivePopulationSize` + `ResilienceCore` + `EcologicalMonitoring` + `AdaptiveManagement` → `DecisionAnalysis` |
| 11 | `futuremoss_peatlands` | Peatland *Sphagnum* restoration under warming & drought *(ARIA FutureMoss)* | `EcologicalDistributionModels` + `EcosystemEnergetics` + `DynamicalResilience` + `EffectivePopulationSize` + `ConservationPlanning` → `DecisionAnalysis` |
| 12 | `marram_dunes` | Climate-resilient coastal dunes & marram grass (*Calamagrostis arenaria*) *(ARIA Marram & TA5)* | `DynamicalResilience` + `BiodiversityMetrics` + `EffectivePopulationSize` + `PopulationViability` + `SocioEcologicalGames` → `DecisionAnalysis` |
| 13 | `aquaadapt_charr` | Arctic charr (*Salvelinus alpinus*) thermal adaptation & surrogate broodstock *(ARIA AquaAdapt)* | `MatrixProjectionModels` + `EffectivePopulationSize` + `PopulationViability` + `EcologicalMonitoring` → `DecisionAnalysis` |
| 14 | `portfolio_governance` | Governing an accelerated adaptation portfolio under plural value frames, verification triage & trial design *(ARIA TA3 MERGE / TA4 / TA5)* | `ExpertElicitation` + `SocioEcologicalGames` + `ConservationPlanning` + `EcologicalMonitoring` → `DecisionAnalysis` |
| 15 | `resilience_side_effects` | Observable outcomes vs. latent resilience side-effects, coerced resilience & chance-constrained guardrails *(Cross-Programme ARIA Synthesis)* | `DynamicalResilience` + `ResilienceCore` + `EffectivePopulationSize` + `PopulationViability` + `DecisionAnalysis` |
| 16 | `causal_meta_voi_synthesis` | UK multi-ecosystem restoration & accelerated-adaptation synthesis *(ARIA Flagship Wave 7 Synthesis)* | `ModelProvenance` + `EcologicalMetaAnalysis` + `EcologicalCausalInference` + `AssistedAdaptationDesign` + `EcologicalSensitivity` + `ExpertElicitation` + `SocioEcologicalGames` + `AdaptiveManagement` + `DecisionAnalysis` |

## Installation & Quick Start

```julia
using Pkg
Pkg.Registry.add(RegistrySpec(url = "https://github.com/ecorecipes/EcorecipesRegistry"))
Pkg.add("EcologicalCaseStudies")
```

```julia
using EcologicalCaseStudies

published_case_studies()
exploratory_case_studies()

spec = case_study_spec(:srs_corridor_colonization_credits)
verify_provenance(spec)

res = run_srs_corridor_colonization_credits(seed = 2026)
res.recommended_action
res.metrics
res.voi_summary
```
