# Changelog

## Unreleased

### Fixed
- **EcologicalCaseStudies-001**: Corrected the haplodiploid `N_e` docstring formula in `case04_pollinator_tipping.jl` (`9 N_f N_m / (4 N_m + 2 N_f)`), added a regression assertion in `test/test_cases_01_04.jl`, and updated `vignettes/04_pollinator_tipping_rescue/04_pollinator_tipping_rescue.qmd` prose to match Case 04 outputs under the corrected `EffectivePopulationSize.haplodiploid_ne` (`N_e = 46.80`, bottleneck `N_e = 28.05`, EVPI `14.058`, ENBS `6.451`). Note: rendered `.md` needs Quarto re-rendering once the upstream `EffectivePopulationSize-001` fix is merged.
