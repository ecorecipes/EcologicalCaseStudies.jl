# EcologicalCaseStudies.jl — Agent & Contributor Instructions

## Mission & Scientific Integrity Standard
`EcologicalCaseStudies.jl` provides 18 end-to-end, literature-backed ecological case studies
spanning individual species, populations, communities, ecosystems, and socio-ecological
governance across the `ecorecipes` Julia 1.13 suite, including systems aligned with ARIA's
Accelerated Adaptation programme, Wave 8 essentially contested biodiversity governance
(Box 4 `CommitmentLedger`s + Lean 4.30 `"conception-robustness/1"` & `"conception-slippage/1"`),
and Wave 9 qualitative-to-continuous ecological networks (`LogicalEcologicalNetworks`,
`CausalLoopDiagrams`, and Lean 4.30 `"boolean-petri-correspondence/1"`).

**Strict anti-fabrication rule:**
1. Every empirical parameter, biological assumption, and intervention claim must trace to a
   real, verified primary or meta-analytic reference recorded in `vignettes/references.bib`
   and linked via `LiteratureParameter.citation_keys`.
2. Every proxy-taxon transfer must be tagged `grade = :proxy_taxon` with the source taxon
   named explicitly.
3. Every genuine empirical or mechanistic unknown must be tagged `grade = :knowledge_gap`,
   paired with a `KnowledgeGap` entry explaining decision impact and closure studies, and
   explicitly stressed in the vignette (via sensitivity sweeps, credal intervals, or EVPI/EVSI).

## Architecture & Hygiene Rules
- **MIT Licence & Clean Core:** Hard `[deps]` are strictly MIT-licensed and lightweight;
  optional high-resolution or copyleft/categorical packages (`CategoricalEcology`,
  `AshDieback` CeCILL v2.1, `Aeolis` GPLv3+, `QTLSim` GPLv3+, `PowderyMildew`,
  `Chytridiomycosis`) live strictly in `[weakdeps]` / `ext/` and are never added to root
  `[sources]`.
- **Julia 1.13**, `Runic.jl` formatting, `Aqua.test_all`, `JET.test_package`, strict `Documenter`
  (`checkdocs = :exports, warnonly = false`).
- **British English** prose, **American English** code identifiers, zero emojis.
- Always run `julia +1.13 scripts/sync_vignettes.jl --check` and
  `julia +1.13 --project=. scripts/check_citations.jl` before committing.
- Never commit generated `Manifest.toml` files, `docs/build/`, or `vignettes/.quarto/`.
