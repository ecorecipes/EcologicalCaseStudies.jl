using Aqua
using EcologicalCaseStudies
using Test

@testset "Aqua.jl" begin
    Aqua.test_all(EcologicalCaseStudies)
end
