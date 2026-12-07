# Evidence Provenance & Explicit Knowledge Gaps

Ecological models frequently mix well-measured demographic rates, proxy values borrowed from sister species, and unmeasured assumptions about novel interventions inside one opaque parameter vector. `EcologicalCaseStudies.jl` separates those tiers explicitly in code and in every tutorial.

## Five-Tier Evidence Grading

Every [`LiteratureParameter`](@ref) must declare one of [`VALID_EVIDENCE_GRADES`](@ref):

| Grade | Meaning | Requirements |
|---|---|---|
| `:empirical` | Directly measured in the focal species and ecosystem | At least one verified primary citation + published range |
| `:meta_analysis` | Synthesised across studies in a published meta-analysis or systematic review | Verified meta-analysis citation + reported interval |
| `:proxy_taxon` | Transferred from a named related taxon, sister ecosystem, or laboratory assay | Explicit `source_system` naming the proxy + citation |
| `:expert_elicitation` | Grounded in structured expert-elicitation or statutory scoping ranges | Explicit elicitation / regulatory citation |
| `:knowledge_gap` | Genuine empirical, mechanistic, or governance unknown not yet measured in the focal system | Must link to a matching [`KnowledgeGap`](@ref) entry and be subjected to sensitivity, credal, or Value-of-Information analysis |

## Automated Enforcement

Two fail-closed checks run in CI on every push:

1. `verify_provenance(spec)` enforces finite ordered intervals (`lower <= value <= upper`), unique identifiers, non-empty citations on every non-gap parameter, and a mandatory [`KnowledgeGap`](@ref) link for every `:knowledge_gap` parameter.
2. `scripts/check_citations.jl` audits every `LiteratureParameter.citation_keys`, every `CaseStudySpec.key_citations`, and every Pandoc `@Key` in `vignettes/*/*.qmd` against `vignettes/references.bib`, failing on any missing or uncited entry.

## Turning Knowledge Gaps into Quantitative Decisions

Rather than stopping at qualitative caveats, each case study evaluates its explicit knowledge gaps using tools across the `ecorecipes` stack:

- **Expected Value of Perfect Information (`DecisionAnalysis.evpi`) & Partial Perfect Information (`evppi`)** quantify which specific gap could change the recommended action.
- **Expected Value of Sample Information (`evsi`) and Net Benefit of Sampling (`enbs`)** compare concrete empirical closure studies (e.g., caged pharmacokinetic assays, in-planta dsRNA trials, paired BACI field experiments, hydrological pilot BDAs, eDNA surveys) against routinely collected metrics that carry little decision value.
- **Credal sets (`CredalSet`, `GammaMaximin`, `EAdmissible`) and info-gap robustness (`info_gap_robustness`)** show where deep epistemic disagreement produces genuinely non-dominated actions or rank reversals across plural value frames.

## Box 4 Conceptual & Normative Commitments (`CommitmentLedger`)

Empirical provenance alone cannot diagnose disputes over **essentially contested concepts (ECCs)** such as biodiversity (Gallie 1956; Newman & Peres-Neto 2026). To make normative and representational choices explicit alongside empirical parameters, `EcologicalCaseStudies.jl` re-exports `ModelProvenance.jl v0.1.1`'s Box 4 [`CommitmentLedger`](@ref) API ([`ConceptualCommitment`](@ref), [`VALID_COMMITMENT_LAYERS`](@ref), [`VALID_CONTESTATION_DIMENSIONS`](@ref), [`verify_commitments`](@ref), [`annotate_consequential_commitments`](@ref), [`commitments_table`](@ref), [`render_commitments_markdown`](@ref)):

- **2 × 2 Observable/Latent × Uncontested/Contested taxonomy & Qualitative-to-Continuous Realizations:** Cases 15 (`:resilience_side_effects`) and 16 (`:causal_meta_voi_synthesis`) attach Box 4 `CommitmentLedger`s disclosing how latent resilience and causal-transfer frames are operationalised; Flagship Case 17 (`:contested_biodiversity_trolley`) covers all nine `VALID_CONTESTATION_DIMENSIONS` across substantive, representational, and technical layers — pairing empirical `(V, U, C)` Shapley attribution (`EcologicalSensitivity.vuc_decomposition`) with exact rational Lean 4.30 `"conception-robustness/1"` ([`export_case_conception_certificate`](@ref)) and optional `CategoricalEcology` `"conception-slippage/1"` witnesses; and Flagship Case 18 (`:logical_dryland_and_marsh_resilience`) auto-annotates nine consequential qualitative-to-continuous realization commitments (state meaning, open vs. absorbing extinction boundary, syntax invariance, and ordinal-to-cardinal rank realization) alongside optional `CategoricalEcology` `"boolean-petri-correspondence/1"` certificates.
