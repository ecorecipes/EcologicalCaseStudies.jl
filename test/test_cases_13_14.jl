using Test
using EcologicalCaseStudies
using DecisionAnalysis: DecisionAnalysis
using EffectivePopulationSize: EffectivePopulationSize

@testset "Cases 13-14: AquaAdapt Arctic Charr & Portfolio Governance" begin
    @testset "Case 13: aquaadapt_charr provenance & scenario" begin
        spec = aquaadapt_charr_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :aquaadapt_charr
        @test spec.slug == "13_aquaadapt_arctic_charr"
        @test :aquaadapt_charr in list_case_studies()
        @test case_study_spec(:aquaadapt_charr).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :aquaadapt_charr
        @test audit.n_parameters == 18
        @test audit.n_gaps == 5
        @test audit.grade_counts[:empirical] == 6
        @test audit.grade_counts[:meta_analysis] == 3
        @test audit.grade_counts[:proxy_taxon] == 5
        @test audit.grade_counts[:knowledge_gap] == 4
        @test length(spec.key_citations) == 34

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("egg_optimal_temp", etab)
        @test occursin("gap_wild_charr_h2", gtab)

        scen_default = aquaadapt_charr_scenario()
        @test scen_default.warming_rate_decade ≈ 0.34
        @test scen_default.stocking_prop ≈ 0.25
        @test scen_default.h2_proxy ≈ 0.41
        @test scen_default.h2_wild ≈ 0.25

        scen_custom = aquaadapt_charr_scenario(;
            warming_rate_decade = 0.5,
            stocking_prop = 0.4, h2_wild = 0.1
        )
        @test scen_custom.warming_rate_decade ≈ 0.5
        @test scen_custom.stocking_prop ≈ 0.4
        @test scen_custom.h2_wild ≈ 0.1
    end

    @testset "Case 13: run_aquaadapt_charr live pipeline & invariants" begin
        res = run_aquaadapt_charr(; seed = 2026)
        res2 = run_aquaadapt_charr(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :aquaadapt_charr
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary

        # Stage 1: Age-structured MPM demography under thermal-oxygen squeeze
        dem = res.stages.demography
        @test dem.lambda_cool > dem.lambda_warm_oxic > dem.lambda_warm_hypoxic
        @test dem.lambda_remediated > dem.lambda_warm_hypoxic
        @test dem.lambda_rescued > dem.lambda_warm_hypoxic
        @test dem.generation_time > 5.0
        @test dem.demographic_ne > 0.0
        @test 0.0 < dem.demographic_ne_nc_ratio <= 1.0

        # Stage 2: Ryman-Laikre supportive breeding & evolutionary rescue
        gen = res.stages.genetics
        @test gen.ryman_laikre_ne_heavy < gen.ryman_laikre_ne_baseline <
            res.stages.scenario.wild_ne
        @test gen.ryman_laikre_reduction_heavy > 0.5
        @test 0.0 < gen.ryman_laikre_neutral_x < 0.5
        @test gen.ryman_laikre_neutral_x ≈
            EffectivePopulationSize.ryman_laikre_neutral_fraction(
            res.stages.scenario.donor_ne,
            res.stages.scenario.wild_ne
        )
        @test gen.bottleneck_split_refuge.exact_estimate.value >
            gen.bottleneck_single_extant.exact_estimate.value
        @test gen.critical_speed_proxy.value > gen.critical_speed_wild.value >
            gen.critical_speed_low.value
        @test all(diff(gen.c_crit_sweep) .>= -1.0e-12)
        @test isfinite(gen.inbreeding_ne_trajectory.value)
        @test 0.0 <= gen.rescue_wild.value <= 1.0
        @test 0.0 <= gen.rescue_proxy.value <= 1.0

        # Stage 3: Stage-structured genetic-rescue PVA vs F2 breakdown
        pva = res.stages.pva
        @test 0.0 <= pva.baseline_extinction_prob <= 1.0
        @test 0.0 <= pva.benign_rescued_extinction_prob <= 1.0
        @test 0.0 <= pva.severe_f2_extinction_prob <= 1.0
        @test pva.benign_rescued_extinction_prob <= pva.severe_f2_extinction_prob + 0.05

        # Stage 4: Three-level eDNA loch monitoring
        mon = res.stages.monitoring
        @test mon.edna_design.S >= 1
        @test mon.edna_design.J >= 2
        @test mon.edna_design.K >= 2
        @test 0.0 < mon.site_detection_prob < 1.0
        @test mon.edna_mutual_information_bits > 0.0
        @test mon.p_occupied_given_zero_detections < 0.72

        # Stage 5: Decision analysis & VOI hierarchy
        voi = res.voi_summary
        @test voi[:evpi_total] >= 0.0
        @test 0.0 <= voi[:evsi_thermal_assay] <= voi[:evppi_wild_charr_h2] + 1.0e-10
        @test voi[:evppi_wild_charr_h2] <= voi[:evpi_total] + 1.0e-10
        @test 0.0 <= voi[:evsi_f2_cross_trial] <= voi[:evppi_inter_loch_outbreeding] + 1.0e-10
        @test voi[:evppi_inter_loch_outbreeding] <= voi[:evpi_total] + 1.0e-10
        @test 0.0 <= voi[:evsi_do_edna_survey] <= voi[:evppi_hypoxia_vs_temperature] + 1.0e-10
        @test voi[:evppi_hypoxia_vs_temperature] <= voi[:evpi_total] + 1.0e-10
        @test res.recommended_action in res.stages.decision.payoff.actions
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Conjunctive VOI superadditivity & guardrailed EVPI diagnostics (Wave 7)
        cvoi = res.stages.decision.conjunctive_voi
        @test cvoi isa DecisionAnalysis.ConjunctiveVOIScreen
        @test cvoi.hidden_conjunctive_value === true
        @test maximum(cvoi.single_evsi) <= 1.0e-12
        @test cvoi.max_synergy > 1.0
        @test length(cvoi.triples) == 1
        @test cvoi.triples[1].evsi > 1.0
        @test isfinite(res.stages.decision.guardrailed_evpi)
        @test res.stages.decision.guardrailed_evpi > 0.0

        # Stage 6: IDEA expert workshop -> PERT/Metalog -> 2D Monte Carlo (mc2d) -> Epistemic EVPPI
        em = res.stages.elicitation_mc2d
        @test em.metalog_h2_feasible
        @test em.metalog_outb_feasible
        @test 0.0 < em.h2_cooke_median < 0.55
        @test -0.1 < em.outb_cooke_median < 0.8
        @test 0.05 < em.fry_cooke_median < 0.9
        @test em.prob_low_integrated.median < em.prob_low_single.median
        @test length(em.tornado_variability.inputs) == 2
        @test length(em.tornado_uncertainty.inputs) == 3
        @test em.evpi_sub >= 0.0
        @test 0.0 <= em.evppi_h2 <= em.evpi_sub + 1.0
        @test 0.0 <= em.evppi_outb <= em.evpi_sub + 1.0
        @test 0.0 <= em.evppi_fry <= em.evpi_sub + 1.0
        @test em.mc_problem isa DecisionAnalysis.DecisionProblem
        @test em.sensitivity_vs_voi isa EcologicalCaseStudies.ExpertElicitation.MCSensitivityVOI
        @test em.sensitivity_vs_voi.has_priority_inversion
    end

    @testset "Case 14: portfolio_governance provenance & scenario" begin
        spec = portfolio_governance_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :portfolio_governance
        @test spec.slug == "14_adaptation_portfolio_governance"
        @test :portfolio_governance in list_case_studies()
        @test case_study_spec(:portfolio_governance).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :portfolio_governance
        @test audit.n_parameters == 17
        @test audit.n_gaps == 5
        @test audit.grade_counts[:empirical] == 3
        @test audit.grade_counts[:meta_analysis] == 6
        @test audit.grade_counts[:proxy_taxon] == 3
        @test audit.grade_counts[:expert_elicitation] == 1
        @test audit.grade_counts[:knowledge_gap] == 4
        @test length(spec.key_citations) == 34

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("cvar_tail_alpha", etab)
        @test occursin("gap_uk_plural_value_weights", gtab)

        scen_default = portfolio_governance_scenario()
        @test scen_default.cvar_tail_alpha ≈ 0.95
        @test scen_default.rho_tail ≈ 0.35
        @test scen_default.unsound_rate ≈ 0.3
        @test scen_default.gaming_decay ≈ 0.25

        scen_custom = portfolio_governance_scenario(;
            portfolio_budget = 25.0,
            rho_tail = 0.6, unsound_rate = 0.45
        )
        @test scen_custom.portfolio_budget ≈ 25.0
        @test scen_custom.rho_tail ≈ 0.6
        @test scen_custom.unsound_rate ≈ 0.45
    end

    @testset "Case 14: run_portfolio_governance live pipeline & invariants" begin
        res = run_portfolio_governance(; seed = 2026)
        res2 = run_portfolio_governance(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :portfolio_governance
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary

        # Stage 1: Cooke Classical Model & credal elicitation
        elic = res.stages.elicitation
        @test isapprox(sum(elic.cooke.global_weights), 1.0; atol = 1.0e-10)
        @test elic.cooke.dm_calibration > 0.0
        @test elic.cooke.dm_combined_score >= elic.cooke.ew_combined_score
        # Well-calibrated experts (1 & 2) dominate overconfident advocate (4)
        @test (elic.cooke.global_weights[1] + elic.cooke.global_weights[2]) >
            elic.cooke.global_weights[4]
        @test elic.unsound_credal isa DecisionAnalysis.CredalSet
        @test length(DecisionAnalysis.extreme_points(elic.unsound_credal)) == 5

        # Stage 2: Plural value-frame MCDA & rank reversals
        mcda = res.stages.mcda
        for (fname, pr) in mcda.promethee_by_frame
            @test isapprox(sum(pr.phi_net), 0.0; atol = 1.0e-10)
            @test !isempty(mcda.electre_by_frame[fname].kernel_alternatives)
        end
        @test mcda.has_rank_reversal
        @test mcda.editing_rank_instrumental < mcda.editing_rank_precautionary
        @test length(mcda.schulze.ranked_alternatives) == length(mcda.alternatives)
        @test length(mcda.borda.ranked_alternatives) == length(mcda.alternatives)

        # Stage 3: HiGHS CVaR portfolio under correlated tail risks
        port = res.stages.portfolio
        for pcase in (
                port.rho_zero, port.rho_baseline, port.rho_high,
                port.precedent_shock,
            )
            @test pcase.sol_risk_neutral.status === :optimal
            @test pcase.sol_cvar_pure.status === :optimal
            @test pcase.sol_robust_minimax.status === :optimal
            @test pcase.sol_cvar_pure.cost <= port.budget + 1.0e-5
            @test pcase.tail_cvar_opt <= pcase.tail_cvar_rn + 1.0e-6
        end
        # Positive tail correlation erodes diversification and elevates CVaR tail loss
        @test port.rho_high.tail_cvar_opt >= port.rho_zero.tail_cvar_opt - 1.0e-6
        @test port.precedent_shock.tail_cvar_opt >= port.rho_baseline.tail_cvar_opt - 1.0e-6

        # Stage 4: BACI vs RCT vs CI trial design & TA4 verification triage
        ver = res.stages.verification
        @test ver.baci_power.power > ver.rct_power.power
        @test ver.evpi_trial >= ver.evsi_baci - 1.0e-10
        @test ver.evsi_baci > ver.evsi_rct > ver.evsi_ci > ver.evsi_after >= 0.0
        @test ver.ppv_prereg_ta4 > ver.ppv_underpowered_qrp
        @test ver.ppv_underpowered_qrp < 0.5
        @test ver.auto_is_garbling_of_deep == true
        @test DecisionAnalysis.is_garbling(
            ver.exp_automated_screen,
            ver.exp_deep_reanalysis
        ) === true
        @test ver.garbling_witness !== nothing
        @test DecisionAnalysis.garbling_witness(
            ver.exp_automated_screen,
            ver.exp_deep_reanalysis
        ) !== nothing
        @test ver.evpi_triage >= ver.evsi_deep_reanalysis - 1.0e-10
        @test ver.evsi_deep_reanalysis >= ver.evsi_automated_cycle1 - 1.0e-10
        # Goodhart gaming monotonically erodes automated screen EVSI over review cycles
        @test all(diff(ver.evsi_auto_by_cycle) .<= 1.0e-10)
        @test ver.evsi_auto_by_cycle[end] < ver.evsi_auto_by_cycle[1]

        # Stage 5: Programme governance decision & deep uncertainty
        gov = res.stages.governance
        @test res.recommended_action === :plural_adaptive_gated_portfolio
        @test res.recommended_action in gov.e_admissible.chosen
        @test maximum(gov.info_gap.robustness) > 0.0
        @test res.voi_summary[:evpi_governance] >= 0.0
        @test 0.0 <= res.voi_summary[:evppi_tail_correlation] <=
            res.voi_summary[:evpi_governance] + 1.0e-10
        @test 0.0 <= res.voi_summary[:evppi_precedent_coupling] <=
            res.voi_summary[:evpi_governance] + 1.0e-10
        @test isfinite(gov.guardrailed_evpi)
        @test gov.guardrailed_evpi >= -1.0e-12
        @test gov.value_frame_voi isa DecisionAnalysis.ValueFrameVOIReport
        @test !gov.value_frame_voi.all_frames_agree
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))
    end
end
