"""
    VALID_EVIDENCE_GRADES

Allowed provenance grades for [`LiteratureParameter`](@ref):

- `:empirical` — directly measured in the focal species/system and reported in a primary peer-reviewed or statutory report.
- `:meta_analysis` — synthesised across multiple primary studies in a published meta-analysis or systematic review.
- `:proxy_taxon` — transferred from a related taxon, ecosystem, or laboratory assay (explicitly flagged so downstream sensitivity analysis can stress-test the transfer).
- `:expert_elicitation` — grounded in structured expert-elicitation or regulatory scoping ranges rather than direct field measurement.
- `:knowledge_gap` — genuine empirical gap where field or mechanistic parameters have not yet been measured; must be paired with at least one [`KnowledgeGap`](@ref) entry and subjected to sensitivity / value-of-information analysis.
"""
const VALID_EVIDENCE_GRADES = (
    :empirical, :meta_analysis, :proxy_taxon,
    :expert_elicitation, :knowledge_gap,
)

"""
    LiteratureParameter

Machine-readable provenance record for a single parameter entering an ecological case study.

# Fields
- `name::Symbol`: short identifier matching the scenario struct field or model parameter.
- `label::String`: human-readable biological description.
- `value::Float64`: baseline point value used in the reference run.
- `lower::Float64`: lower bound of the plausible literature or elicitation interval (`lower <= value`).
- `upper::Float64`: upper bound of the plausible literature or elicitation interval (`value <= upper`).
- `units::String`: physical or dimensionless units (e.g. `"yr^-1"`, `"ha"`, `"dimensionless"`).
- `grade::Symbol`: one of [`VALID_EVIDENCE_GRADES`](@ref).
- `citation_keys::Vector{String}`: BibTeX keys in `vignettes/references.bib` supporting the value, range, or gap documentation.
- `source_system::String`: focal species, location, or proxy taxon from which the value originates.
- `notes::String`: concise explanation of derivation, caveats, or why the parameter constitutes a knowledge gap.
"""
struct LiteratureParameter
    name::Symbol
    label::String
    value::Float64
    lower::Float64
    upper::Float64
    units::String
    grade::Symbol
    citation_keys::Vector{String}
    source_system::String
    notes::String

    function LiteratureParameter(
            name::Symbol, label::AbstractString, value::Real,
            lower::Real, upper::Real, units::AbstractString,
            grade::Symbol,
            citation_keys::AbstractVector{<:AbstractString},
            source_system::AbstractString, notes::AbstractString
        )
        grade in VALID_EVIDENCE_GRADES ||
            throw(ArgumentError("invalid evidence grade :$grade; expected one of $VALID_EVIDENCE_GRADES"))
        vf, lf, uf = Float64(value), Float64(lower), Float64(upper)
        (isfinite(vf) && isfinite(lf) && isfinite(uf)) ||
            throw(ArgumentError("parameter :$name value/bounds must be finite"))
        lf <= vf <= uf ||
            throw(ArgumentError("parameter :$name must satisfy lower ($lf) <= value ($vf) <= upper ($uf)"))
        keys_vec = [String(k) for k in citation_keys]
        if grade != :knowledge_gap && isempty(keys_vec)
            throw(ArgumentError("non-gap parameter :$name must cite at least one BibTeX key"))
        end
        return new(
            name, String(label), vf, lf, uf, String(units), grade, keys_vec,
            String(source_system), String(notes)
        )
    end
end

"""
    KnowledgeGap

Explicit record of an unresolved empirical, mechanistic, or governance uncertainty in a
case study, paired with how the vignette represents it mathematically and what empirical
study would reduce it.

# Fields
- `id::Symbol`: unique identifier within the case study.
- `parameter::Symbol`: associated [`LiteratureParameter`](@ref) name (or `:structural` for model-structure uncertainty).
- `description::String`: concise statement of what is currently unknown in the published literature.
- `impact_mechanism::String`: how the gap can alter ecological dynamics, resilience, or the optimal management ranking.
- `how_modelled::String`: how the case study treats the gap (e.g. credal interval, sensitivity sweep, EVPI/EVSI study, competing structural hypotheses).
- `closure_study::String`: empirical observation, experiment, or monitoring design capable of resolving the gap.
- `priority::Symbol`: `:high`, `:medium`, or `:low`.
"""
struct KnowledgeGap
    id::Symbol
    parameter::Symbol
    description::String
    impact_mechanism::String
    how_modelled::String
    closure_study::String
    priority::Symbol

    function KnowledgeGap(
            id::Symbol, parameter::Symbol, description::AbstractString,
            impact_mechanism::AbstractString, how_modelled::AbstractString,
            closure_study::AbstractString, priority::Symbol = :high
        )
        priority in (:high, :medium, :low) ||
            throw(ArgumentError("priority must be :high, :medium, or :low; got :$priority"))
        return new(
            id, parameter, String(description), String(impact_mechanism),
            String(how_modelled), String(closure_study), priority
        )
    end
end

"""
    CaseStudySpec

Complete metadata, package chain, literature parameter ledger, and explicit knowledge-gap
register for one ecological case study.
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

"""
    parameter_value(spec::CaseStudySpec, name::Symbol) -> Float64

Retrieve the baseline value of parameter `name` from `spec`.
"""
function parameter_value(spec::CaseStudySpec, name::Symbol)
    for p in spec.parameters
        p.name === name && return p.value
    end
    return throw(ArgumentError("parameter :$name not found in case study :$(spec.id)"))
end

"""
    parameter_interval(spec::CaseStudySpec, name::Symbol) -> Tuple{Float64,Float64}

Retrieve the `(lower, upper)` plausible literature or elicitation interval for parameter `name`.
"""
function parameter_interval(spec::CaseStudySpec, name::Symbol)
    for p in spec.parameters
        p.name === name && return (p.lower, p.upper)
    end
    return throw(ArgumentError("parameter :$name not found in case study :$(spec.id)"))
end

"""
    knowledge_gaps_for(spec::CaseStudySpec) -> Vector{KnowledgeGap}

Return the explicit knowledge-gap register for `spec`.
"""
knowledge_gaps_for(spec::CaseStudySpec) = copy(spec.knowledge_gaps)

function _format_citations(keys::Vector{String}; pandoc::Bool = true)
    isempty(keys) && return "*(none — unmeasured gap)*"
    if pandoc
        return "[" * join(("@" * k for k in keys), "; ") * "]"
    else
        return join(keys, ", ")
    end
end

"""
    evidence_table(spec::CaseStudySpec; pandoc_citations::Bool=true) -> String

Format `spec.parameters` as a GitHub-flavoured Markdown table suitable for direct inclusion
in executed Quarto vignettes and Documenter guides.
"""
function evidence_table(spec::CaseStudySpec; pandoc_citations::Bool = true)
    io = IOBuffer()
    println(
        io,
        "| Parameter | Baseline [Range] | Units | Evidence grade | Source system / notes | Citations |"
    )
    println(io, "|---|---:|---|---|---|---|")
    for p in spec.parameters
        val_str = "$(round(p.value; sigdigits = 4)) [$(round(p.lower; sigdigits = 4)), $(round(p.upper; sigdigits = 4))]"
        grade_str = "`:" * String(p.grade) * "`"
        cites = _format_citations(p.citation_keys; pandoc = pandoc_citations)
        println(
            io,
            "| **$(p.label)** (`$(p.name)`) | $val_str | $(p.units) | $grade_str | $(p.source_system) — $(p.notes) | $cites |"
        )
    end
    return String(take!(io))
end

"""
    knowledge_gap_table(spec::CaseStudySpec) -> String

Format `spec.knowledge_gaps` as a GitHub-flavoured Markdown table documenting every explicit
empirical, mechanistic, or governance knowledge gap in the case study.
"""
function knowledge_gap_table(spec::CaseStudySpec)
    io = IOBuffer()
    println(
        io,
        "| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |"
    )
    println(io, "|---|---|---|---|---|---|---|")
    for g in spec.knowledge_gaps
        println(
            io,
            "| `$(g.id)` | `$(g.parameter)` | `$(g.priority)` | $(g.description) | $(g.impact_mechanism) | $(g.how_modelled) | $(g.closure_study) |"
        )
    end
    return String(take!(io))
end

"""
    verify_provenance(spec::CaseStudySpec) -> NamedTuple

Audit internal consistency of a [`CaseStudySpec`](@ref): checks unique parameter and gap
identifiers, verifies that every `:knowledge_gap` parameter is backed by a [`KnowledgeGap`](@ref)
entry, and summarises counts by evidence grade. Throws an `ArgumentError` on any violation.
"""
function verify_provenance(spec::CaseStudySpec)
    pnames = Set{Symbol}()
    for p in spec.parameters
        p.name in pnames &&
            throw(ArgumentError("duplicate parameter :$(p.name) in :$(spec.id)"))
        push!(pnames, p.name)
    end
    gids = Set{Symbol}()
    gap_params = Set{Symbol}()
    for g in spec.knowledge_gaps
        g.id in gids &&
            throw(ArgumentError("duplicate knowledge gap :$(g.id) in :$(spec.id)"))
        push!(gids, g.id)
        push!(gap_params, g.parameter)
        if g.parameter !== :structural && !(g.parameter in pnames)
            throw(ArgumentError("knowledge gap :$(g.id) references unknown parameter :$(g.parameter) in :$(spec.id)"))
        end
    end
    for p in spec.parameters
        if p.grade === :knowledge_gap && !(p.name in gap_params)
            throw(ArgumentError("parameter :$(p.name) has grade :knowledge_gap but no matching KnowledgeGap in :$(spec.id)"))
        end
    end
    isempty(spec.knowledge_gaps) &&
        throw(ArgumentError("case study :$(spec.id) must document at least one explicit KnowledgeGap"))
    counts = Dict{Symbol, Int}(
        g => count(p -> p.grade === g, spec.parameters)
            for g in VALID_EVIDENCE_GRADES
    )
    return (;
        id = spec.id, n_parameters = length(spec.parameters),
        n_gaps = length(spec.knowledge_gaps), grade_counts = counts,
    )
end
