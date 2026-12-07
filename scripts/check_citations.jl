# Fail-closed citation and provenance auditor for EcologicalCaseStudies.jl.
#
# Checks:
# 1. Every BibTeX key referenced in any CaseStudySpec (`citation_keys` / `key_citations`)
#    exists in `vignettes/references.bib`.
# 2. Every Pandoc citation `@Key` inside `vignettes/*/*.qmd` exists in
#    `vignettes/references.bib`.
# 3. Every entry in `vignettes/references.bib` is cited by at least one vignette or
#    CaseStudySpec (no dormant/orphan bibliography entries).
# 4. Every CaseStudySpec passes `verify_provenance(spec)` (every `:knowledge_gap`
#    parameter has a matching `KnowledgeGap` entry).

using EcologicalCaseStudies

const ROOT = normpath(joinpath(@__DIR__, ".."))
const BIB_PATH = joinpath(ROOT, "vignettes", "references.bib")
const VIG_DIR = joinpath(ROOT, "vignettes")

function parse_bib_keys(path::AbstractString)
    isfile(path) || error("bibliography file missing: $path")
    keys = Set{String}()
    for line in eachline(path)
        m = match(r"^\s*@[A-Za-z]+\{([^,\s]+)\s*,", line)
        m === nothing || push!(keys, String(m.captures[1]))
    end
    return keys
end

function extract_qmd_citations(path::AbstractString, bib_keys::Set{String})
    txt = read(path, String)
    # Strip fenced code blocks so Julia macros (@test, @show, etc.) are ignored
    stripped = replace(txt, r"```.*?```"s => "")
    cited = Set{String}()
    unknown = Set{String}()
    # Match Pandoc citation keys inside brackets [...] or standalone @AuthorYear
    for m in
        eachmatch(
            r"(?<![A-Za-z0-9_])@((?:[A-Z]|von|van|de)[A-Za-z0-9_:-]*\d{4}[A-Za-z0-9_-]*)",
            stripped
        )
        k = String(m.captures[1])
        if k in bib_keys
            push!(cited, k)
        else
            push!(unknown, k)
        end
    end
    return cited, unknown
end

function main()
    bib_keys = parse_bib_keys(BIB_PATH)
    println("Loaded ", length(bib_keys), " BibTeX entries from vignettes/references.bib")
    errors = String[]
    used_keys = Set{String}()

    for id in list_case_studies()
        spec = case_study_spec(id)
        try
            verify_provenance(spec)
        catch err
            push!(errors, "provenance failure in :$id: $(sprint(showerror, err))")
        end
        for k in spec.key_citations
            if k in bib_keys
                push!(used_keys, k)
            else
                push!(
                    errors,
                    "missing BibTeX key '$k' in CaseStudySpec(:$id).key_citations"
                )
            end
        end
        for p in spec.parameters
            for k in p.citation_keys
                if k in bib_keys
                    push!(used_keys, k)
                else
                    push!(
                        errors,
                        "missing BibTeX key '$k' in CaseStudySpec(:$id) parameter :$(p.name)"
                    )
                end
            end
        end
    end

    if isdir(VIG_DIR)
        for d in sort(readdir(VIG_DIR))
            occursin(r"^\d+_", d) || continue
            qmd = joinpath(VIG_DIR, d, d * ".qmd")
            isfile(qmd) || continue
            cited, unknown = extract_qmd_citations(qmd, bib_keys)
            union!(used_keys, cited)
            for u in sort(collect(unknown))
                push!(errors, "missing BibTeX key '$u' cited in vignettes/$d/$d.qmd")
            end
        end
    end

    unused = sort(collect(setdiff(bib_keys, used_keys)))
    for u in unused
        push!(errors, "uncited BibTeX entry '$u' in vignettes/references.bib")
    end

    if !isempty(errors)
        println("Citation & provenance audit FAILED ($(length(errors)) issue(s)):")
        foreach(e -> println("  - ", e), errors)
        exit(1)
    end
    println(
        "Citation & provenance audit PASSED: ", length(list_case_studies()),
        " case studies, ", length(used_keys), "/", length(bib_keys),
        " BibTeX keys verified."
    )
    return nothing
end

main()
