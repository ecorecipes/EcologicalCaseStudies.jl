using Test
using Aqua
using EcologicalCaseStudies

@testset "EcologicalCaseStudies.jl" begin
    @testset "Aqua.jl" begin
        Aqua.test_all(EcologicalCaseStudies; ambiguities=false, deps_compat=true)
    end

    @testset "Provenance Registry & Citation Integrity" begin
        ids = list_case_studies()
        @test length(ids) == 14
        @test length(unique(ids)) == 14
        slugs = [case_study_spec(id).slug for id in ids]
        @test issorted(slugs)
        @test length(unique(slugs)) == 14

        for id in ids
            spec = case_study_spec(id)
            rep = verify_provenance(spec)
            @test rep.n_parameters >= 12
            @test rep.n_gaps >= 4
            @test !isempty(evidence_table(spec))
            @test !isempty(knowledge_gap_table(spec))
            p0 = first(spec.parameters)
            @test parameter_value(spec, p0.name) == p0.value
            lo, hi = parameter_interval(spec, p0.name)
            @test lo <= p0.value <= hi
            @test length(knowledge_gaps_for(spec)) == length(spec.knowledge_gaps)
        end

        @test_throws ArgumentError case_study_spec(:nonexistent_case_study)
    end

    @testset "Wave 6 Upstream API Hygiene" begin
        src_dir = normpath(joinpath(@__DIR__, "..", "src"))
        for (root, _, files) in walkdir(src_dir)
            for f in files
                endswith(f, ".jl") || continue
                content = read(joinpath(root, f), String)
                @test !occursin("DynamicalResilience.SciMLBase", content)
                @test !occursin("DynamicalResilience.ODEProblem", content)
            end
        end
    end

    include("test_cases_01_04.jl")
    include("test_cases_05_08.jl")
    include("test_cases_09_12.jl")
    include("test_cases_13_14.jl")
end
