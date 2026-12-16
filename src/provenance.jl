# Case-study metadata types, registry, category split (:published vs :exploratory),
# and ModelProvenance integration.
# Core provenance types (`VALID_EVIDENCE_GRADES`, `VALID_GAP_CLASSES`,
# `VALID_UNCERTAINTY_AXES`, `LiteratureParameter`, `KnowledgeGap`, `EvidenceLedger`,
# `verify_provenance`, `parameter_value`, `parameter_interval`, `knowledge_gaps_for`,
# `evidence_table`, `knowledge_gap_table`) are imported and re-exported from
# `ModelProvenance.jl`.

"""
    VALID_CASE_CATEGORIES = (:published, :exploratory)

Valid top-level case-study categories in `EcologicalCaseStudies.jl`:
- `:published` — Case studies anchored directly in published empirical, experimental,
  observational, meta-analytic, or implemented management studies.
- `:exploratory` — Prospective / speculative intervention benchmarks (such as ARIA
  Accelerated Adaptation programme archetypes and cross-programme prospective syntheses)
  where core field-intervention parameters remain unmeasured knowledge gaps.
"""
const VALID_CASE_CATEGORIES = (:published, :exploratory)

const _EXPLORATORY_CASE_IDS = Set{Symbol}([
    :wildlife_disease_shield,
    :pollinator_tipping,
    :ash_dieback,
    :bumblebee_microbiome,
    :oak_woodlands,
    :futuremoss_peatlands,
    :marram_dunes,
    :aquaadapt_charr,
    :portfolio_governance,
    :resilience_side_effects,
    :causal_meta_voi_synthesis,
])

function _default_case_category(id::Symbol)::Symbol
    return (id in _EXPLORATORY_CASE_IDS) ? :exploratory : :published
end

"""
    CaseStudySpec

Complete metadata, category (`:published` or `:exploratory`), package chain, literature
parameter ledger, and explicit knowledge-gap register for one ecological case study.

Implements the duck-typed `ModelProvenance` ledger protocol (`.id`, `.title`, `.system`,
`.parameters`, `.knowledge_gaps`, `.key_citations`, `.summary`) so [`verify_provenance`](@ref),
[`evidence_table`](@ref), [`knowledge_gap_table`](@ref), and [`EvidenceLedger`](@ref)
operate directly on every `CaseStudySpec`.
"""
struct CaseStudySpec
    id::Symbol
    slug::String
    title::String
    system::String
    geography::String
    aria_links::Vector{String}
    packages::Vector{Symbol}
    optional_extensions::Vector{Symbol}
    parameters::Vector{LiteratureParameter}
    knowledge_gaps::Vector{KnowledgeGap}
    key_citations::Vector{String}
    summary::String
    category::Symbol

    function CaseStudySpec(
        id::Symbol,
        slug::String,
        title::String,
        system::String,
        geography::String,
        aria_links::Vector{String},
        packages::Vector{Symbol},
        optional_extensions::Vector{Symbol},
        parameters::Vector{LiteratureParameter},
        knowledge_gaps::Vector{KnowledgeGap},
        key_citations::Vector{String},
        summary::String,
        category::Symbol = _default_case_category(id),
    )
        category in VALID_CASE_CATEGORIES || throw(
            ArgumentError(
                "invalid case-study category :$category; expected one of $VALID_CASE_CATEGORIES",
            ),
        )
        return new(
            id, slug, title, system, geography, aria_links, packages, optional_extensions,
            parameters, knowledge_gaps, key_citations, summary, category,
        )
    end
end

function ModelProvenance.EvidenceLedger(spec::CaseStudySpec)
    return EvidenceLedger(
        spec.id,
        spec.title,
        spec.system,
        spec.parameters,
        spec.knowledge_gaps,
        spec.key_citations,
        spec.summary
    )
end

"""
    CaseStudyResult

Structured output returned by `run_<case_study>(; ...)`, bundling the [`CaseStudySpec`](@ref),
primary quantitative metrics, recommended management action, resilience and effective-size
summaries, value-of-information diagnostics on explicit knowledge gaps, and full stage outputs.
"""
struct CaseStudyResult
    spec::CaseStudySpec
    recommended_action::Symbol
    metrics::Dict{Symbol, Float64}
    stages::NamedTuple
    voi_summary::Dict{Symbol, Float64}
end

const _CASE_STUDY_REGISTRY = Dict{Symbol, Function}()

function _register_case_study!(id::Symbol, spec_fn::Function)
    _CASE_STUDY_REGISTRY[id] = spec_fn
    return id
end

function _require_choice(res::DecisionAnalysis.DecisionResult)::Symbol
    choice = DecisionAnalysis.first_choice(res)
    choice === nothing && throw(ArgumentError("decision rule returned no optimal action"))
    return choice
end

"""
    case_study_category(spec::CaseStudySpec) -> Symbol
    case_study_category(id::Symbol) -> Symbol

Return the top-level category (`:published` or `:exploratory`) for a [`CaseStudySpec`](@ref)
or registered case-study identifier.
"""
case_study_category(spec::CaseStudySpec)::Symbol = spec.category
case_study_category(id::Symbol)::Symbol = case_study_spec(id).category

"""
    list_case_studies(; category::Union{Nothing, Symbol} = nothing) -> Vector{Symbol}

Return the sorted list of registered case-study identifiers in `EcologicalCaseStudies.jl`.
Optionally filter by `category = :published` or `category = :exploratory`.
"""
function list_case_studies(; category::Union{Nothing, Symbol} = nothing)
    if category !== nothing && !(category in VALID_CASE_CATEGORIES)
        throw(
            ArgumentError(
                "unknown case-study category :$category; expected one of $VALID_CASE_CATEGORIES",
            ),
        )
    end
    ids = collect(keys(_CASE_STUDY_REGISTRY))
    sort!(ids; by = id -> _CASE_STUDY_REGISTRY[id]().slug)
    if category === nothing
        return ids
    end
    return filter(id -> _CASE_STUDY_REGISTRY[id]().category === category, ids)
end

"""
    published_case_studies() -> Vector{Symbol}

Return the sorted list of registered `:published` empirical/published case-study identifiers.
"""
published_case_studies() = list_case_studies(; category = :published)

"""
    exploratory_case_studies() -> Vector{Symbol}

Return the sorted list of registered `:exploratory` (ARIA / prospective intervention)
case-study identifiers.
"""
exploratory_case_studies() = list_case_studies(; category = :exploratory)

"""
    case_study_spec(id::Symbol) -> CaseStudySpec

Look up the [`CaseStudySpec`](@ref) for a registered case study identifier.
"""
function case_study_spec(id::Symbol)
    haskey(_CASE_STUDY_REGISTRY, id) ||
        throw(ArgumentError("unknown case study :$id; available: $(list_case_studies())"))
    return _CASE_STUDY_REGISTRY[id]()
end
