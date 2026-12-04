using Test
using EcologicalCaseStudies
using AssistedAdaptationDesign
using EcologicalCausalInference
using EcologicalMetaAnalysis
using EcologicalSensitivity

@testset "Wave 7 Pure-MIT Weak-Dependency Extensions" begin
    for ext_name in (
            :EcologicalCaseStudiesMetaAnalysisExt,
            :EcologicalCaseStudiesCausalInferenceExt,
            :EcologicalCaseStudiesAssistedAdaptationExt,
            :EcologicalCaseStudiesSensitivityExt,
        )
        @test Base.get_extension(EcologicalCaseStudies, ext_name) !== nothing
    end

    @testset "EcologicalMetaAnalysisExt" begin
        m11 = case_meta_transfer_audit(:futuremoss_peatlands)
        @test m11.case_id === :futuremoss_peatlands
        @test m11.meta_analysis isa EcologicalMetaAnalysis.MetaAnalysisResult
        @test m11.prediction_interval isa EcologicalMetaAnalysis.PredictionInterval
        @test m11.proxy_transfer isa EcologicalMetaAnalysis.ProxyTransferModel
        @test m11.transferred_parameter isa LiteratureParameter
        @test m11.prediction_interval_width > m11.ci_width
        @test m11.transfer_envelope_width > m11.prediction_interval_width
        @test m11.ioannidis_ppv_preregistered > m11.ioannidis_ppv_underpowered

        m14 = case_meta_transfer_audit(:portfolio_governance)
        @test m14.case_id === :portfolio_governance
        @test m14.prediction_interval_width > m14.ci_width
        @test m14.ioannidis_ppv_underpowered < 0.5 < m14.ioannidis_ppv_preregistered
        @test 0.0 < m14.winners_curse.shrinkage_ratio < 1.0
        @test 0.0 < m14.replication_power.power <= 1.0

        m01 = case_meta_transfer_audit(:wildfire_watershed)
        @test m01.transferred_parameter isa LiteratureParameter
        @test m01.prediction_interval_width >= m01.ci_width
    end

    @testset "EcologicalCausalInferenceExt" begin
        ca14 = case_causal_trial_audit(:portfolio_governance)
        @test ca14.case_id === :portfolio_governance
        @test ca14.voi_table isa EcologicalCausalInference.CausalDesignVOITable
        @test length(ca14.voi_table) == 4
        @test ca14.evpi > 0.0
        @test ca14.by_design[:rct].blackwell_deficiency == 0.0
        @test ca14.by_design[:ci].blackwell_deficiency > 0.0
        @test ca14.by_design[:rct].evsi > ca14.by_design[:synthetic_control].evsi >
            ca14.by_design[:baci].evsi > ca14.by_design[:ci].evsi >= 0.0
        @test ca14.best_enbs > 0.0
    end

    @testset "AssistedAdaptationDesignExt" begin
        b13 = case_breeding_design_audit(:aquaadapt_charr)
        @test b13.case_id === :aquaadapt_charr
        @test b13.programme isa AssistedAdaptationDesign.SelectionProgramme
        @test b13.trajectory isa AssistedAdaptationDesign.SelectionTrajectory
        @test b13.broodstock_split isa AssistedAdaptationDesign.BroodstockSplitResult
        @test b13.cumulative_captive_gain > b13.cumulative_wild_gain > 0.0
        @test 0.0 < b13.gxe_retention_ratio < 1.0
        @test b13.bulmer_erosion_fraction > 0.0
        @test b13.broodstock_split.feasible
        @test b13.ne_ratio >= 0.5 - 1.0e-9

        b11 = case_breeding_design_audit(:futuremoss_peatlands)
        @test b11.case_id === :futuremoss_peatlands
        @test b11.programme.ploidy == 1
        @test b11.cumulative_captive_gain > b11.cumulative_wild_gain > 0.0
        @test b11.bulmer_erosion_fraction > 0.0
        @test b11.broodstock_split.feasible
    end

    @testset "EcologicalSensitivityExt" begin
        r11 = run_futuremoss_peatlands(; seed = 2026)
        s11 = case_sensitivity_vs_voi_audit(r11)
        @test s11.case_id === :futuremoss_peatlands
        @test s11.comparison isa EcologicalSensitivity.SensitivityVOIComparison
        @test s11.mc2d_sensitivity isa EcologicalSensitivity.MC2DSensitivityResult
        @test s11.evpi > 0.0
        @test s11.has_priority_inversion
        @test s11.n_inversions >= 1
        @test isapprox(s11.v_variance_share + s11.u_variance_share, 1.0; atol = 1.0e-10)

        r13 = run_aquaadapt_charr(; seed = 2026, n_pva_reps = 40, n_rescue_reps = 40)
        s13 = case_sensitivity_vs_voi_audit(r13)
        @test s13.case_id === :aquaadapt_charr
        @test s13.comparison isa EcologicalSensitivity.SensitivityVOIComparison
        @test s13.evpi > 0.0
        @test isapprox(s13.v_variance_share + s13.u_variance_share, 1.0; atol = 1.0e-10)
    end
end
