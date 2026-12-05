# EcologicalCaseStudies.jl

[![CI](https://github.com/ecorecipes/EcologicalCaseStudies.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/ecorecipes/EcologicalCaseStudies.jl/actions/workflows/CI.yml)
[![Docs](https://img.shields.io/badge/docs-stable-blue.svg)](https://ecorecipes.github.io/EcologicalCaseStudies.jl/stable/)
[![Dev Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://ecorecipes.github.io/EcologicalCaseStudies.jl/dev/)

**16 literature-backed, full-loop ecological case studies** spanning individual species, populations, communities, ecosystems, and socio-ecological governance across the [`ecorecipes`](https://ecorecipes.github.io/) Julia 1.13 suite (28 pure-MIT `ecorecipes` packages in core `[deps]`, including all 5 Wave 7 packages `ModelProvenance`, `EcologicalMetaAnalysis`, `EcologicalCausalInference`, `AssistedAdaptationDesign`, and `EcologicalSensitivity`), including systems aligned with ARIA's Accelerated Adaptation programme and a cross-programme `ResilienceSideEffectAudit` layer with live Lean 4.30 `"guardrail-certificate/1"`, `"voi-certificate/1"`, and `"robust-voi-certificate/1"` verification.

Every case study enforces explicit parameter provenance (`:empirical`, `:meta_analysis`, `:proxy_taxon`, `:expert_elicitation`, `:knowledge_gap`), links every empirical claim to verified primary literature in [`vignettes/references.bib`](vignettes/references.bib), documents unresolved knowledge gaps explicitly in code and prose, and prices those gaps via sensitivity sweeps, credal intervals, and Value of Information (`evpi` / `evppi` / `evsi`).

## Case Studies

1. **`01_wildfire_watershed_reserves`** — Wildfire → watershed runoff/sediment → habitat & connectivity → genetics/PVA → HiGHS reserves → landowner VCG auctions.
2. **`02_wildlife_disease_shield`** — Amphibian *Bsal*/*Bd* surveillance, expert elicitation & skin-holobiont adaptive response *(ARIA SHIELD)*.
3. **`03_transboundary_fisheries`** — Ecosystem-based transboundary upwelling fisheries under warming & regime shifts.
4. **`04_pollinator_tipping_rescue`** — Pollinator-network tipping, honeybee-to-bumblebee DWV spillover & evolutionary rescue *(ARIA HLA & DWV DIPs)*.
5. **`05_ash_dieback_interventions`** — UK ash dieback (*Hymenoscyphus fraxineus*) multi-scale management *(ARIA RNAi Vaccination, Reversible Flowering, Ribozyme Grafts, TA5)*.
6. **`06_bumblebee_microbiome_neonics`** — Engineering the bumblebee (*Bombus terrestris*) gut microbiome (*Snodgrassella alvi*) against neonicotinoids (explicitly foregrounding unmeasured in-vivo kinetics, plasmid retention, fitness costs, and floral spillover).
7. **`07_octopus_blue_crab_biocontrol`** — Adriatic *Octopus vulgaris*–*Callinectes sapidus* biocontrol, Hydra rebounds, salinity refuges & MI-vs-EVSI rank reversals.
8. **`08_yellowstone_wolf_reintroduction`** — Yellowstone grey wolf (*Canis lupus*) reintroduction, founder $N_e$ retention, Hobbs (2024) vs Ripple–Beschta willow–hydrology hysteresis & rancher coexistence.
9. **`09_uk_beaver_reintroduction`** — UK Eurasian beaver (*Castor fiber*) reintroduction: Knapdale/River Otter flood attenuation, salmonid river DCI, founder genetics & Natural England wild-release PES.
10. **`10_oak_impulsa_speed_woodlands`** — UK oak woodland resilience: IMPULSA defence priming, SPEED drought seed priming & powdery mildew management *(ARIA IMPULSA & SPEED)*.
11. **`11_futuremoss_peatland_restoration`** — UK blanket-bog *Sphagnum* restoration under warming & drought, pricing the unmeasured within-species drought-variation gap *(ARIA FutureMoss)*.
12. **`12_marram_coastal_dunes`** — Climate-resilient coastal dunes & marram grass (*Calamagrostis arenaria*), root-pathogen feedbacks, genomic-prediction decay & TA5 plural value frames *(ARIA Marram & TA5)*.
13. **`13_aquaadapt_arctic_charr`** — Arctic charr (*Salvelinus alpinus*) thermal adaptation, surrogate broodstock donor selection & Ryman–Laikre lineage-return genetic dilution *(ARIA AquaAdapt)*.
14. **`14_adaptation_portfolio_governance`** — Governing an accelerated adaptation portfolio under plural value frames, verification triage & adaptive trial design *(ARIA TA3 MERGE / TA4 / TA5)*.
15. **`15_resilience_side_effects`** — Observable outcomes vs. latent resilience side-effects in accelerated adaptation: coerced resilience, Freidlin–Wentzell barriers, transient reactivity, Ryman–Laikre dilution, Blackwell proxy deficiency, chance-constrained Safe Minimum Standards & shadow-cost curves *(ARIA Cross-Programme Synthesis)*.
16. **`16_causal_meta_voi_synthesis`** — UK multi-ecosystem restoration & accelerated-adaptation synthesis uniting `ModelProvenance` (8-class `EvidenceLedger`), `EcologicalMetaAnalysis` (REML+HKSJ, site prediction intervals, multilevel CR2, `ProxyTransferModel`, Vevea–Hedges, Ioannidis PPV), `EcologicalCausalInference` (longitudinal IPW & DR ICE g-formula, Pearl ADMG/ID, exact-rational Balke–Pearl & Tian–Pearl bounds, MBACI/Callaway–Sant'Anna/Synthetic Control, OVB & E-value, causal trial VOI), `AssistedAdaptationDesign` (Bulmer + $G\times E$ + Kempthorne–Nordskog index, Lynch $F_1$/$F_2$, Ryman–Laikre split refuge, REML animal model + `PhenotypingStudy` ENBS), `EcologicalSensitivity` (QMC Sobol, Morris, PRCC, Shapley, sensitivity-vs-VOI inversions), `SocioEcologicalGames` (Holmström–Milgrom Goodhart audit), `AdaptiveManagement` (`GuardrailedCMDP`), and `DecisionAnalysis` (conjunctive VOI, guardrailed EVPI, plural value-frame VOI & Lean 4.30 guardrail/VOI/robust-VOI certificates) *(Flagship Wave 7 Synthesis)*.

## Installation & Quick Start

```julia
using Pkg
Pkg.Registry.add(RegistrySpec(url = "https://github.com/ecorecipes/EcorecipesRegistry"))
Pkg.add("EcologicalCaseStudies")
```

```julia
using EcologicalCaseStudies

spec = case_study_spec(:bumblebee_microbiome)
println(knowledge_gap_table(spec))

res = run_bumblebee_microbiome(seed = 2026)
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
