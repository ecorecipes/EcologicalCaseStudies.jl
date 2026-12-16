# User Guide

## Uniform Case-Study Interface

Every one of the 30 case studies (19 `:published` empirical/management benchmarks + 11 `:exploratory` ARIA / prospective benchmarks) exposes three consistently named functions:

1. `<name>_spec()::CaseStudySpec` — returns the literature metadata, verified BibTeX keys, [`LiteratureParameter`](@ref) evidence ledger, and explicit [`KnowledgeGap`](@ref) register.
2. `<name>_scenario(; kwargs...)` — builds a deterministic scenario structure containing literature-grounded inputs ready to pass into the underlying `ecorecipes` packages (accepting keyword overrides for counterfactual stress tests).
3. `run_<name>(; seed=2026, kwargs...)::CaseStudyResult` — runs the full multi-package pipeline end to end and returns a [`CaseStudyResult`](@ref) with `.recommended_action`, `.metrics`, `.stages`, and `.voi_summary`.

```julia
using EcologicalCaseStudies

for id in published_case_studies()
    spec = case_study_spec(id)
    println("[", spec.category, "] ", spec.slug, " — ", length(spec.parameters), " params, ",
            length(spec.knowledge_gaps), " explicit knowledge gaps")
end
for id in exploratory_case_studies()
    spec = case_study_spec(id)
    println("[", spec.category, "] ", spec.slug, " — ", length(spec.parameters), " params, ",
            length(spec.knowledge_gaps), " explicit knowledge gaps")
end
```

## Wave 7 Pure-MIT Cross-Case Audits

Four pure-MIT Wave 7 packages are promoted directly into core `[deps]` and power both Flagship Case Study 16 (`:causal_meta_voi_synthesis`) and cross-case audit helpers exported directly from `EcologicalCaseStudies`:

- **Meta-analysis, prediction intervals & proxy transfer (`EcologicalMetaAnalysis.jl`, MIT):** [`case_meta_transfer_audit`](@ref) audits site-level prediction intervals, `ProxyTransferModel` envelopes, and Ioannidis Positive Predictive Value (`ioannidis_ppv`).
- **Causal trial-design VOI & Blackwell deficiency (`EcologicalCausalInference.jl`, MIT):** [`case_causal_trial_audit`](@ref) calibrates CI, BACI, Synthetic Control, and RCT experiments via `causal_design_experiment` and `compare_causal_designs_voi`.
- **Quantitative-genetic breeding & broodstock refuge design (`AssistedAdaptationDesign.jl`, MIT):** [`case_breeding_design_audit`](@ref) evaluates `SelectionProgramme` ($G \times E$ + Bulmer erosion) and Ryman–Laikre `optimal_broodstock_split`.
- **Sensitivity vs. Value-of-Information priority inversions (`EcologicalSensitivity.jl`, MIT):** [`case_sensitivity_vs_voi_audit`](@ref) runs `compare_sensitivity_vs_voi` and second-order `mc2d_sensitivity`.

## Optional Weak-Dependency Extensions

To keep core installation pure MIT, Catlab-free, and fast to load, six optional specialist bridges remain as Julia package extensions in `ext/`:

- **Exact rational certification (`CategoricalEcology.jl`):** load `using CategoricalEcology` and call [`certify_case_study`](@ref) on any [`CaseStudyResult`](@ref) to export exact rational JSON certificates and verify compositional invariants (e.g., bottleneck $N_e$, bipartite modularity null, VCG truthfulness, Shapley core, Faith's PD submodularity, Blackwell monitoring garbling).
- **Stand-scale ash dieback (`AshDieback.jl`, CeCILL v2.1):** load `using AshDieback` and call [`couple_ash_dieback_simulator`](@ref) with `ash_dieback_scenario()`.
- **Coastal dune sediment transport (`Aeolis.jl`, GPLv3+):** load `using Aeolis` and call [`couple_aeolis_dune_simulator`](@ref) with `marram_dunes_scenario()`.
- **Oak powdery mildew ODEs (`PowderyMildew.jl`, MIT):** load `using PowderyMildew` and call [`couple_powdery_mildew_simulator`](@ref) with `oak_woodlands_scenario()`.
- **Amphibian *Bd*/*Bsal* probiotic dynamics (`Chytridiomycosis.jl`, MIT):** load `using Chytridiomycosis` and call [`couple_chytrid_simulator`](@ref) with `wildlife_disease_shield_scenario()`.
- **Individual-based quantitative genetics (`QTLSim.jl`, GPLv3+):** load `using QTLSim` and call [`couple_qtlsim_genetics`](@ref) with a conservation-genetics scenario (e.g. `aquaadapt_charr_scenario()` or `yellowstone_wolves_scenario()`).

## Auditing Observable Outcomes vs. Latent Resilience & Essentially Contested Concepts

Resilience is latent, plural (*"of what, to what?"*), and vulnerable to **coerced resilience** when interventions are optimised solely on measurable short-term outcomes, while **biodiversity** is an **essentially contested concept** (Gallie 1956; Newman & Peres-Neto 2026) whose operationalisation requires transparent normative and representational choices. Rather than collapsing unobservable resilience or contested biodiversity facets into an opaque scalar utility function:

- [`audit_resilience_side_effects`](@ref) delegates to `DecisionAnalysis.jl v0.1.6`'s Lean-4.30-verified guardrail engine (`ChanceGuardrail`, `guardrail_audit`, `guardrailed_evpi`, `proxy_monitor_bound`), keeping the objective strictly in measurable outcome units (`PayoffTable`), enforcing probabilistic Safe Minimum Standards ([`ResilienceGuardrail`](@ref)), reporting exact mixed and pure **shadow costs of resilience** ([`shadow_cost_curve`](@ref)), and auditing monitoring proxies (`ProxyChannelSpec`) via Blackwell `deficiency`, `is_garbling`, and `evsi`.
- All **30 / 30** case studies populate `result.stages.resilience_audit::ResilienceSideEffectAudit` and `:audit_*` entries in `result.metrics`.
- Core `[deps]` also include pure-MIT `LogicalEcologicalNetworks.jl` and `CausalLoopDiagrams.jl` (Wave 9), powering Flagship Case 18 (`:logical_dryland_and_marsh_resilience`) with multi-realization ODE conversion, order-polytope ranked CLD ensembles, continuous resilience diagnostics, realization-conception VOI, and optional `CategoricalEcology` `"boolean-petri-correspondence/1"` certificates via [`certify_case_study`](@ref).
- Cases 15–18 additionally attach Box 4 [`CommitmentLedger`](@ref) disclosures (`ModelProvenance.jl v0.1.1`) across [`VALID_COMMITMENT_LAYERS`](@ref) and [`VALID_CONTESTATION_DIMENSIONS`](@ref), and Flagship Case 17 exports exact rational Lean 4.30 `"conception-robustness/1"` witnesses via [`export_case_conception_certificate`](@ref) (plus optional `CategoricalEcology` `"conception-slippage/1"` witnesses via [`certify_case_study`](@ref)). See the [ARIA Policy Brief](policy_brief.md) for the full cross-ecosystem synthesis table and programme-design recommendations.

## Reproducing Tutorials and Citation Audits

```sh
julia +1.13 scripts/render_vignettes.jl          # execute all 30 Quarto tutorials (.md, .html, .pdf)
julia +1.13 scripts/sync_vignettes.jl            # sync Markdown & figures into docs/src/tutorials/
julia +1.13 --project=. scripts/check_citations.jl  # fail-closed BibTeX & provenance audit
julia +1.13 --project=. scripts/verify_guardrail_certificates.jl  # offline Lean 4.30 guardrail + VOI + conception + Petri checks (requires local DecisionAnalysis.jl/proofs & CategoricalEcology.jl/proofs builds)
```
