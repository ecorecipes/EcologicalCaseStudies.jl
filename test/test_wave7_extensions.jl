using Test
using EcologicalCaseStudies

const _EMA = EcologicalCaseStudies.EcologicalMetaAnalysis
const _ECI = EcologicalCaseStudies.EcologicalCausalInference
const _AAD = EcologicalCaseStudies.AssistedAdaptationDesign
const _ESENS = EcologicalCaseStudies.EcologicalSensitivity

@testset "Wave 7 Pure-MIT Core Audit Functions" begin
    @testset "case_meta_transfer_audit" begin
        m11 = case_meta_transfer_audit(:futuremoss_peatlands)
        @test m11.case_id === :futuremoss_peatlands
        @test m11.meta_analysis isa _EMA.MetaAnalysisResult
        @test m11.prediction_interval isa _EMA.PredictionInterval
        @test m11.proxy_transfer isa _EMA.ProxyTransferModel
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

        m16 = case_meta_transfer_audit(:causal_meta_voi_synthesis)
        @test m16.transferred_parameter isa LiteratureParameter
        @test m16.prediction_interval_width >= m16.ci_width
    end

    @testset "case_causal_trial_audit" begin
        ca14 = case_causal_trial_audit(:portfolio_governance)
        @test ca14.case_id === :portfolio_governance
        @test ca14.voi_table isa _ECI.CausalDesignVOITable
        @test length(ca14.voi_table) == 4
        @test ca14.evpi > 0.0
        @test ca14.by_design[:rct].blackwell_deficiency == 0.0
        @test ca14.by_design[:ci].blackwell_deficiency > 0.0
        @test ca14.by_design[:rct].evsi > ca14.by_design[:synthetic_control].evsi >
            ca14.by_design[:baci].evsi > ca14.by_design[:ci].evsi >= 0.0
        @test ca14.best_enbs > 0.0
    end

    @testset "case_breeding_design_audit" begin
        b13 = case_breeding_design_audit(:aquaadapt_charr)
        @test b13.case_id === :aquaadapt_charr
        @test b13.programme isa _AAD.SelectionProgramme
        @test b13.trajectory isa _AAD.SelectionTrajectory
        @test b13.broodstock_split isa _AAD.BroodstockSplitResult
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

    @testset "case_sensitivity_vs_voi_audit" begin
        r11 = run_futuremoss_peatlands(; seed = 2026)
        s11 = case_sensitivity_vs_voi_audit(r11)
        @test s11.case_id === :futuremoss_peatlands
        @test s11.comparison isa _ESENS.SensitivityVOIComparison
        @test s11.mc2d_sensitivity isa _ESENS.MC2DSensitivityResult
        @test s11.evpi > 0.0
        @test s11.has_priority_inversion
        @test s11.n_inversions >= 1
        @test isapprox(s11.v_variance_share + s11.u_variance_share, 1.0; atol = 1.0e-10)

        r13 = run_aquaadapt_charr(; seed = 2026, n_pva_reps = 40, n_rescue_reps = 40)
        s13 = case_sensitivity_vs_voi_audit(r13)
        @test s13.case_id === :aquaadapt_charr
        @test s13.comparison isa _ESENS.SensitivityVOIComparison
        @test s13.evpi > 0.0
        @test isapprox(s13.v_variance_share + s13.u_variance_share, 1.0; atol = 1.0e-10)

        r16 = run_causal_meta_voi_synthesis(; seed = 2026)
        s16 = case_sensitivity_vs_voi_audit(r16)
        @test s16.case_id === :causal_meta_voi_synthesis
        @test s16.has_priority_inversion
        @test s16.n_inversions >= 1
    end
end
