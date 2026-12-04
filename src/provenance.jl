# Case-study metadata types, registry, and ModelProvenance integration.
# Core provenance types (`VALID_EVIDENCE_GRADES`, `VALID_GAP_CLASSES`,
# `VALID_UNCERTAINTY_AXES`, `LiteratureParameter`, `KnowledgeGap`, `EvidenceLedger`,
# `verify_provenance`, `parameter_value`, `parameter_interval`, `knowledge_gaps_for`,
# `evidence_table`, `knowledge_gap_table`) are imported and re-exported from
# `ModelProvenance.jl`.

"""
    CaseStudySpec

Complete metadata, package chain, literature parameter ledger, and explicit knowledge-gap
register for one ecological case study.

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
    list_case_studies() -> Vector{Symbol}

Return the sorted list of registered case-study identifiers in `EcologicalCaseStudies.jl`.
"""
function list_case_studies()
    ids = collect(keys(_CASE_STUDY_REGISTRY))
    sort!(ids; by = id -> _CASE_STUDY_REGISTRY[id]().slug)
    return ids
end

"""
    case_study_spec(id::Symbol) -> CaseStudySpec

Look up the [`CaseStudySpec`](@ref) for a registered case study identifier.
"""
function case_study_spec(id::Symbol)
    haskey(_CASE_STUDY_REGISTRY, id) ||
        throw(ArgumentError("unknown case study :$id; available: $(list_case_studies())"))
    return _CASE_STUDY_REGISTRY[id]()
end
