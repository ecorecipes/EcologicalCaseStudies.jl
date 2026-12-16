using Test
using EcologicalCaseStudies
using ModelProvenance: ModelProvenance

@testset "EcologicalCaseStudies.jl" begin
    include("test_aqua.jl")
    include("test_jet.jl")

    @testset "Provenance Registry, ModelProvenance Re-exports & Citation Integrity" begin
        @test EcologicalCaseStudies.VALID_EVIDENCE_GRADES === ModelProvenance.VALID_EVIDENCE_GRADES
        @test EcologicalCaseStudies.VALID_GAP_CLASSES === ModelProvenance.VALID_GAP_CLASSES
        @test EcologicalCaseStudies.VALID_UNCERTAINTY_AXES === ModelProvenance.VALID_UNCERTAINTY_AXES
        @test EcologicalCaseStudies.VALID_COMMITMENT_LAYERS === ModelProvenance.VALID_COMMITMENT_LAYERS
        @test EcologicalCaseStudies.VALID_CONTESTATION_DIMENSIONS ===
            ModelProvenance.VALID_CONTESTATION_DIMENSIONS
        @test EcologicalCaseStudies.LiteratureParameter === ModelProvenance.LiteratureParameter
        @test EcologicalCaseStudies.KnowledgeGap === ModelProvenance.KnowledgeGap
        @test EcologicalCaseStudies.EvidenceLedger === ModelProvenance.EvidenceLedger
        @test EcologicalCaseStudies.ConceptualCommitment === ModelProvenance.ConceptualCommitment
        @test EcologicalCaseStudies.CommitmentLedger === ModelProvenance.CommitmentLedger
        @test EcologicalCaseStudies.verify_provenance === ModelProvenance.verify_provenance
        @test EcologicalCaseStudies.verify_commitments === ModelProvenance.verify_commitments

        ids = list_case_studies()
        @test length(ids) == 30
        @test length(unique(ids)) == 30
        slugs = [case_study_spec(id).slug for id in ids]
        @test issorted(slugs)
        @test length(unique(slugs)) == 30

        # Published vs Exploratory (ARIA) category split
        @test VALID_CASE_CATEGORIES == (:published, :exploratory)
        pub_ids = published_case_studies()
        exp_ids = exploratory_case_studies()
        @test pub_ids == list_case_studies(; category = :published)
        @test exp_ids == list_case_studies(; category = :exploratory)
        @test length(pub_ids) == 19
        @test length(exp_ids) == 11
        @test isempty(intersect(pub_ids, exp_ids))
        @test Set(vcat(pub_ids, exp_ids)) == Set(ids)
        @test all(id -> case_study_category(id) === :published, pub_ids)
        @test all(id -> case_study_category(id) === :exploratory, exp_ids)
        @test_throws ArgumentError list_case_studies(; category = :unknown_category)

        for id in ids
            spec = case_study_spec(id)
            rep = verify_provenance(spec)
            @test rep.n_parameters >= 12
            @test rep.n_gaps >= 4
            ledger = EvidenceLedger(spec)
            @test ledger isa EvidenceLedger
            @test verify_provenance(ledger).n_parameters == rep.n_parameters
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

    @testset "Wave 6 & Wave 7 Upstream API Hygiene" begin
        src_dir = normpath(joinpath(@__DIR__, "..", "src"))
        for (root, _, files) in walkdir(src_dir)
            for f in files
                endswith(f, ".jl") || continue
                content = read(joinpath(root, f), String)
                @test !occursin("DynamicalResilience.SciMLBase", content)
                @test !occursin("DynamicalResilience.ODEProblem", content)
                @test !occursin("function _resistance_to_migration", content)
                @test !occursin("function _ecosim_living_jacobian", content)
                @test !occursin("function _generate_portfolio_scenarios", content)
            end
        end
    end

    include("test_resilience_audit.jl")
    include("test_cases_01_04.jl")
    include("test_cases_05_08.jl")
    include("test_cases_09_12.jl")
    include("test_cases_13_14.jl")
    include("test_case15.jl")
    include("test_case16.jl")
    include("test_case17.jl")
    include("test_case18.jl")
    include("test_cases_19_21.jl")
    include("test_cases_22_24.jl")
    include("test_cases_25_27.jl")
    include("test_cases_28_30.jl")
    include("test_wave7_extensions.jl")
end
