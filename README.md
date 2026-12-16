# EcologicalCaseStudies.jl

[![CI](https://github.com/ecorecipes/EcologicalCaseStudies.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/ecorecipes/EcologicalCaseStudies.jl/actions/workflows/CI.yml)
[![Docs](https://img.shields.io/badge/docs-stable-blue.svg)](https://ecorecipes.github.io/EcologicalCaseStudies.jl/stable/)
[![Dev Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://ecorecipes.github.io/EcologicalCaseStudies.jl/dev/)

**30 literature-backed, full-loop ecological case studies** — cleanly separated into **19 Published Empirical & Management Case Studies** (`:published`) and **11 Exploratory / Prospective ARIA Case Studies** (`:exploratory`) — spanning individual species, populations, communities, ecosystems, and socio-ecological governance across the [`ecorecipes`](https://ecorecipes.github.io/) Julia 1.13 suite (30 pure-MIT `ecorecipes` packages in core `[deps]`), with a 30/30 `ResilienceSideEffectAudit` layer and exact-rational Lean 4.30 JSON certificate exporters verifiable offline via `scripts/verify_guardrail_certificates.jl`.

Every case study enforces explicit parameter provenance (`:empirical`, `:meta_analysis`, `:proxy_taxon`, `:expert_elicitation`, `:knowledge_gap`), links every empirical claim to verified primary literature in [`vignettes/references.bib`](vignettes/references.bib), documents unresolved knowledge gaps explicitly in code and prose, and prices those gaps via sensitivity sweeps, credal intervals, and Value of Information (`evpi` / `evppi` / `evsi`).

## Published Case Studies (`:published`, 19)

Empirical, experimental, observational, meta-analytic, and implemented-management studies anchored in published primary literature (`published_case_studies()`):

1. **`01_wildfire_watershed_reserves`** — Wildfire → watershed runoff/sediment → habitat & connectivity → genetics/PVA → HiGHS reserves → landowner VCG auctions.
2. **`03_transboundary_fisheries`** — Ecosystem-based transboundary upwelling fisheries under warming & regime shifts.
3. **`07_octopus_blue_crab_biocontrol`** — Adriatic *Octopus vulgaris*–*Callinectes sapidus* biocontrol, Hydra rebounds, salinity refuges & MI-vs-EVSI rank reversals.
4. **`08_yellowstone_wolf_reintroduction`** — Yellowstone grey wolf (*Canis lupus*) reintroduction, founder $N_e$ retention, Hobbs (2024) vs Ripple–Beschta willow–hydrology hysteresis & rancher coexistence.
5. **`09_uk_beaver_reintroduction`** — UK Eurasian beaver (*Castor fiber*) reintroduction: Knapdale/River Otter flood attenuation, salmonid river DCI, founder genetics & Natural England wild-release PES.
6. **`17_contested_biodiversity_trolley`** — UK coastal-heathland & calcareous-grassland conservation trolley problem (KMGBF Target 1 / England Statutory BNG) operationalising biodiversity as an essentially contested concept (`(V, U, C)` Shapley attribution, representational curvature, Box 4 `CommitmentLedger` & Lean 4.30 conception certificates).
7. **`18_logical_dryland_and_marsh_resilience`** — Dryland vegetation–soil–water restoration logical network coupled with a stakeholder-elicited ranked wet-marsh/fenland CLD (5 continuous ODE realizations, trap-space invariance, continuous resilience quartet & Lean 4.30 Boolean-Petri certificates).
8. **`19_srs_corridor_colonization_credits`** — Savannah River Site 18-year habitat-corridor experiment (Damschen et al. 2006, 2019, *Science*): +5% annual colonization, −2% extinction, +14% non-asymptotic native richness without exotic invasion, detection-adjusted occupancy, 10-block meta-analysis & long-horizon monitoring VOI.
9. **`20_palau_coral_heat_tolerance`** — Palau *Acropora digitifera* 30-day heatwave assay (Humanes et al. 2022, *Proc. R. Soc. B*): 2× DHW tolerance spread separated from conditional climate projections, Bulmer + $G\times E$ field-transfer decay, Kempthorne–Nordskog restricted selection & heritability-pilot VOI.
10. **`21_mexico_pes_targeting`** — Mexico PSAH Payments for Ecosystem Services evaluation (Alix-Garcia et al. 2015, *AEJ: Economic Policy*): 40–51% avoided deforestation vs. household poverty alleviation targeting trade-offs, beneficiary vs. rejected-applicant causal bounds, Stackelberg compliance & plural-value `ConceptionSet` guardrails.
11. **`22_elwha_riparian_dam_removal`** — Elwha River two-dam removal (Brown et al. 2022, *Ecological Applications*): dendritic connectivity restoration, opposite-sign sediment mediation across floodplains (+31% richness between dams) vs. lowest-reach aggraded bars, and why river-wide pooling hides reach-targeted decisions.
12. **`23_pygmy_possum_genetic_rescue`** — Mount Buller mountain pygmy possum (*Burramys parvus*) genetic rescue (Weeks et al. 2017, *Nature Communications*): 2.60× $F_1$ hybrid fitness, $F_2$ recombination breakdown, genotype-stratified MPM/PVA & habitat/predator confounding attribution.
13. **`24_palmyra_eradication_plant_release`** — Palmyra Atoll invasive rat (*Rattus rattus*) eradication (Wolf et al. 2018, *PLOS ONE*): 5/6 native tree species gain alongside a 13-fold non-native *Cocos nucifera* seedling surge — empirical `:active_erosion` side-effect audit & follow-up control VOI.
14. **`25_bef_china_host_parasitoid`** — BEF-China 5-year subtropical forest trap-nest experiment (Wang et al. 2025, *eLife*): multidimensional tree diversity & canopy cover structuring 56-host × 50-parasitoid bipartite networks ($H_2'$, WNODF, modularity) and phylogenetic associations.
15. **`26_virginia_eelgrass_service_recovery`** — Virginia Coast Reserve *Zostera marina* seed restoration (Orth et al. 2020, *Science Advances*): expansion to 3,612 ha, bistable seagrass–turbidity clarity feedback (`DynamicalResilience`), multi-service trajectories & sequential adaptive seeding POMDP.
16. **`27_wns_probiotic_field_trial`** — Bat white-nose syndrome *Pseudomonas fluorescens* probiotic field trial (Hoyt et al. 2019, *Scientific Reports*): randomized free-flying (6/13 vs. 1/12) vs. caged (4/15 vs. 4/15) context reversal, CJS PIT-tag detection bounds, exact-rational Balke–Pearl bounds & multi-mine RCT VOI.
17. **`28_mallard_adaptive_harvest_learning`** — 20-year U.S. midcontinent mallard Adaptive Harvest Management (Johnson et al. 2015, *Wildlife Society Bulletin*): annual Bayesian weight learning across 4 competing models (0.96 weak DD vs. 0.04 strong DD) alongside SPRT structural-adequacy diagnostics for systematic underprediction.
18. **`29_restoration_mean_variability`** — Global terrestrial restoration meta-analysis of 83 studies (Atkinson et al. 2022, *Ecology Letters*, `10.1111/ele.14025`): +20% mean biodiversity and −14% variability vs. degraded sites, yet persistent −13% mean and +20% variability reference gaps across restoration age.
19. **`30_puget_sound_qualitative_watershed`** — Puget Sound 33-node, 143-link qualitative social-ecological watershed model (Magel & Francis 2022, *Frontiers in Marine Science*): sign-rig CLD analysis, QPress stable community-matrix press perturbations proving coordinated urban+rural gains, and explicit Boolean/ODE realization-dependence contrasts.

## Exploratory Case Studies — ARIA & Prospective Interventions (`:exploratory`, 11)

Speculative and prospective intervention stress-tests (including ARIA Accelerated Adaptation TA1–TA5 archetypes) where 35%–77% of parameters are explicit knowledge gaps or proxies (`exploratory_case_studies()`):

1. **`02_wildlife_disease_shield`** — Amphibian *Bsal*/*Bd* surveillance, expert elicitation & skin-holobiont adaptive response *(ARIA SHIELD)*.
2. **`04_pollinator_tipping_rescue`** — Pollinator-network tipping, honeybee-to-bumblebee DWV spillover & evolutionary rescue *(ARIA HLA & DWV DIPs)*.
3. **`05_ash_dieback_interventions`** — UK ash dieback (*Hymenoscyphus fraxineus*) multi-scale management *(ARIA RNAi Vaccination, Reversible Flowering, Ribozyme Grafts, TA5)*.
4. **`06_bumblebee_microbiome_neonics`** — Prospective engineering of the bumblebee (*Bombus terrestris*) gut microbiome (*Snodgrassella alvi*) against neonicotinoids.
5. **`10_oak_impulsa_speed_woodlands`** — UK oak woodland resilience: IMPULSA defence priming, SPEED drought seed priming & powdery mildew management *(ARIA IMPULSA & SPEED)*.
6. **`11_futuremoss_peatland_restoration`** — UK blanket-bog *Sphagnum* restoration under warming & drought *(ARIA FutureMoss)*.
7. **`12_marram_coastal_dunes`** — Climate-resilient coastal dunes & marram grass (*Calamagrostis arenaria*) *(ARIA Marram & TA5)*.
8. **`13_aquaadapt_arctic_charr`** — Arctic charr (*Salvelinus alpinus*) thermal adaptation, surrogate broodstock donor selection & Ryman–Laikre genetic dilution *(ARIA AquaAdapt)*.
9. **`14_adaptation_portfolio_governance`** — Governing an accelerated adaptation portfolio under plural value frames, verification triage & trial design *(ARIA TA3 MERGE / TA4 / TA5)*.
10. **`15_resilience_side_effects`** — Observable outcomes vs. latent resilience side-effects in accelerated adaptation *(ARIA Cross-Programme Synthesis)*.
11. **`16_causal_meta_voi_synthesis`** — UK multi-ecosystem restoration & accelerated-adaptation synthesis *(ARIA Flagship Wave 7 Synthesis)*.

## Installation & Quick Start

```julia
using Pkg
Pkg.Registry.add(RegistrySpec(url = "https://github.com/ecorecipes/EcorecipesRegistry"))
Pkg.add("EcologicalCaseStudies")
```

```julia
using EcologicalCaseStudies

published_case_studies()    # 19 published empirical & management studies
exploratory_case_studies()  # 11 exploratory / ARIA prospective benchmarks

spec = case_study_spec(:srs_corridor_colonization_credits)
case_study_category(spec)   # :published
println(knowledge_gap_table(spec))

res = run_srs_corridor_colonization_credits(seed = 2026)
res.recommended_action
res.voi_summary
```

## Wave 7 Core Audits & Optional Weak-Dependency Extensions

Core `EcologicalCaseStudies.jl` is pure MIT and Catlab-free, bundling all 5 pure-MIT Wave 7 packages (`ModelProvenance`, `EcologicalMetaAnalysis`, `EcologicalCausalInference`, `AssistedAdaptationDesign`, `EcologicalSensitivity`) directly in `[deps]` alongside four cross-case audit helpers exported from core:
- `case_meta_transfer_audit(case_id)` — site-level prediction intervals, proxy transfer & Ioannidis PPV (`EcologicalMetaAnalysis`)
- `case_causal_trial_audit(case_id)` — CI / BACI / Synthetic Control / RCT VOI & Blackwell deficiency (`EcologicalCausalInference`)
- `case_breeding_design_audit(case_id)` — $G \times E$ + Bulmer `SelectionProgramme` & Ryman–Laikre `optimal_broodstock_split` (`AssistedAdaptationDesign`)
- `case_sensitivity_vs_voi_audit(case_id)` — `compare_sensitivity_vs_voi` & `mc2d_sensitivity` priority-inversion audits (`EcologicalSensitivity`)

Six optional specialist extensions activate automatically when loaded:
- `CategoricalEcology` → `certify_case_study(result)` (exact rational Lean-auditable categorical certificates)
- `AshDieback` (CeCILL v2.1) → `couple_ash_dieback_simulator(scenario)`
- `Aeolis` (GPLv3+) → `couple_aeolis_dune_simulator(scenario)`
- `PowderyMildew` (MIT) → `couple_powdery_mildew_simulator(scenario)`
- `Chytridiomycosis` (MIT) → `couple_chytrid_simulator(scenario)`
- `QTLSim` (GPLv3+) → `couple_qtlsim_genetics(scenario)`

## Licence

MIT — see [LICENSE](LICENSE).
