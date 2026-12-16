# Changelog

## v0.6.0 (2026-12-15)

### Added
- **Published vs. Exploratory (ARIA) case-study split**: Added `VALID_CASE_CATEGORIES = (:published, :exploratory)`, `CaseStudySpec.category`, `case_study_category`, `published_case_studies()`, `exploratory_case_studies()`, and `list_case_studies(; category = nothing)` so published empirical/management studies and speculative/prospective ARIA benchmarks are explicitly separated in code, tests, README, and Documenter sidebar navigation (`"Published Case Studies"` vs. `"Exploratory Case Studies (ARIA)"`).
- **12 new `:published` empirical & implemented-management case studies (`19`–`30`)** with full multi-package pipelines, `ModelProvenance` ledgers, `ResilienceSideEffectAudit` guardrails, CrossRef-verified BibTeX entries, unit tests, and executed Quarto vignettes:
  - `19_srs_corridor_colonization_credits` (Damschen et al. 2006, 2019, *Science*)
  - `20_palau_coral_heat_tolerance` (Humanes et al. 2022, *Proc. R. Soc. B*)
  - `21_mexico_pes_targeting` (Alix-Garcia, Sims & Yañez-Pagans 2015, *AEJ: Economic Policy*)
  - `22_elwha_riparian_dam_removal` (Brown et al. 2022, *Ecological Applications*)
  - `23_pygmy_possum_genetic_rescue` (Weeks et al. 2017, *Nature Communications*)
  - `24_palmyra_eradication_plant_release` (Wolf et al. 2018, *PLOS ONE*)
  - `25_bef_china_host_parasitoid` (Wang et al. 2025, *eLife*)
  - `26_virginia_eelgrass_service_recovery` (Orth et al. 2020, *Science Advances*)
  - `27_wns_probiotic_field_trial` (Hoyt et al. 2019, *Scientific Reports*)
  - `28_mallard_adaptive_harvest_learning` (Johnson et al. 2015, *Wildlife Society Bulletin*)
  - `29_restoration_mean_variability` (Atkinson et al. 2022, *Ecology Letters*, `10.1111/ele.14025`)
  - `30_puget_sound_qualitative_watershed` (Magel & Francis 2022, *Frontiers in Marine Science*)

### Fixed
- Expanded `DynamicalResilience` compat to `"0.4, 0.5"` and aligned Case 15 (`test_case15.jl`) with the exact Lynch–Lande `EffectivePopulationSize` critical-speed calculation.
- **EcologicalCaseStudies-001**: Corrected the haplodiploid `N_e` docstring formula in `case04_pollinator_tipping.jl` (`9 N_f N_m / (4 N_m + 2 N_f)`), added a regression assertion in `test/test_cases_01_04.jl`, and updated `vignettes/04_pollinator_tipping_rescue/04_pollinator_tipping_rescue.qmd` prose to match Case 04 outputs under the corrected `EffectivePopulationSize.haplodiploid_ne` (`N_e = 46.80`, bottleneck `N_e = 28.05`, EVPI `14.058`, ENBS `6.451`).
