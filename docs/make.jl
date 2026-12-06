using Documenter
using EcologicalCaseStudies

const ModelProvenance = EcologicalCaseStudies.ModelProvenance

DocMeta.setdocmeta!(
    EcologicalCaseStudies, :DocTestSetup,
    :(using EcologicalCaseStudies); recursive = true
)

function tutorial_pages()
    dir = joinpath(@__DIR__, "src", "tutorials")
    isdir(dir) || return Pair{String, String}[]
    files = sort(filter(f -> endswith(f, ".md"), readdir(dir)))
    return map(files) do f
        title = f
        for line in eachline(joinpath(dir, f))
            m = match(r"^#\s+(.*)", line)
            if m !== nothing
                title = String(strip(m.captures[1]))
                break
            end
        end
        return title => "tutorials/" * f
    end
end

pages = Any[
    "Home" => "index.md", "User Guide" => "guide.md",
    "ARIA Policy Brief" => "policy_brief.md",
    "Evidence & Knowledge Gaps" => "evidence.md",
]
tutorials = tutorial_pages()
isempty(tutorials) || push!(pages, "Case Studies" => tutorials)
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
        search_size_threshold_warn = 1536 * 1024
    ),
    pages = pages
)

"--no-deploy" in ARGS ||
    deploydocs(;
    repo = "github.com/ecorecipes/EcologicalCaseStudies.jl.git",
    devbranch = "main"
)
