using Documenter
using EcologicalCaseStudies

const ModelProvenance = EcologicalCaseStudies.ModelProvenance

DocMeta.setdocmeta!(
    EcologicalCaseStudies, :DocTestSetup,
    :(using EcologicalCaseStudies); recursive = true
)

function _tutorial_title(path::AbstractString, fallback::AbstractString)
    for line in eachline(path)
        m = match(r"^#\s+(.*)", line)
        if m !== nothing
            return String(strip(m.captures[1]))
        end
    end
    return String(fallback)
end

function tutorial_pages_by_category()
    dir = joinpath(@__DIR__, "src", "tutorials")
    isdir(dir) || return (Pair{String, String}[], Pair{String, String}[])

    slug_category = Dict{String, Symbol}()
    for id in list_case_studies()
        spec = case_study_spec(id)
        slug_category[spec.slug] = spec.category
    end

    published = Pair{String, String}[]
    exploratory = Pair{String, String}[]
    files = sort(filter(f -> endswith(f, ".md"), readdir(dir)))
    for f in files
        slug = replace(f, r"\.md$" => "")
        title = _tutorial_title(joinpath(dir, f), f)
        entry = title => "tutorials/" * f
        if get(slug_category, slug, :published) === :exploratory
            push!(exploratory, entry)
        else
            push!(published, entry)
        end
    end
    return published, exploratory
end

pages = Any[
    "Home" => "index.md", "User Guide" => "guide.md",
    "ARIA Policy Brief" => "policy_brief.md",
    "Evidence & Knowledge Gaps" => "evidence.md",
]
published_tutorials, exploratory_tutorials = tutorial_pages_by_category()
isempty(published_tutorials) || push!(pages, "Published Case Studies" => published_tutorials)
isempty(exploratory_tutorials) ||
    push!(pages, "Exploratory Case Studies (ARIA)" => exploratory_tutorials)
push!(pages, "API Reference" => "api.md")

has_commit = success(
    pipeline(
        `git -C $(@__DIR__) rev-parse HEAD`; stderr = devnull,
        stdout = devnull
    )
)
mp_dir = pkgdir(ModelProvenance)
remote_kw = if has_commit
    mp_remotes = mp_dir === nothing ? Dict{String, Any}() :
        Dict{String, Any}(
            mp_dir => (
                Remotes.GitHub("ecorecipes", "ModelProvenance.jl"),
                "main",
            )
        )
    (;
        repo = Remotes.GitHub("ecorecipes", "EcologicalCaseStudies.jl"),
        remotes = mp_remotes,
    )
else
    (; remotes = nothing)
end

makedocs(;
    remote_kw...,
    modules = [EcologicalCaseStudies, ModelProvenance],
    checkdocs = :exports,
    checkdocs_ignored_modules = [ModelProvenance],
    warnonly = false, sitename = "EcologicalCaseStudies.jl", authors = "Simon Frost",
    format = Documenter.HTML(;
        prettyurls = get(ENV, "CI", "false") == "true",
        canonical = "https://ecorecipes.github.io/EcologicalCaseStudies.jl",
        repolink = "https://github.com/ecorecipes/EcologicalCaseStudies.jl",
        edit_link = "main", size_threshold_warn = 350 * 1024,
        size_threshold = 700 * 1024,
        search_size_threshold_warn = 2560 * 1024
    ),
    pages = pages
)

"--no-deploy" in ARGS ||
    deploydocs(;
    repo = "github.com/ecorecipes/EcologicalCaseStudies.jl.git",
    devbranch = "main"
)
