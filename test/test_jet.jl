using JET
using EcologicalCaseStudies
using Test

@testset "JET static analysis" begin
    JET.test_package(EcologicalCaseStudies; target_modules = (EcologicalCaseStudies,), toplevel_logger = nothing)
end
