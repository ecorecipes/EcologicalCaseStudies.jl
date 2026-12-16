using Test
using EcologicalCaseStudies
using DecisionAnalysis: DecisionAnalysis

@testset "Cases 19-21: Published Empirical Benchmarks (SRS Corridors, Palau Coral, Mexico PSAH)" begin
    @testset "Case 19: srs_corridor_colonization_credits provenance & scenario" begin
        spec = srs_corridor_colonization_credits_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :srs_corridor_colonization_credits
        @test spec.slug == "19_srs_corridor_colonization_credits"
        @test spec.category === :published
        @test case_study_category(spec) === :published
        @test :srs_corridor_colonization_credits in list_case_studies()
        @test :srs_corridor_colonization_credits in published_case_studies()
        @test case_study_spec(:srs_corridor_colonization_credits).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :srs_corridor_colonization_credits
        @test audit.n_parameters >= 12
        @test audit.n_gaps >= 4
        @test "Damschen2019" in spec.key_citations
        @test "Damschen2006" in spec.key_citations

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("srs_colonization_rate_gain", etab)
        @test occursin("gap_colonization_credit_asymptote", gtab)

        scen_default = srs_corridor_colonization_credits_scenario()
        @test scen_default.horizon_years == 18
        @test scen_default.n_blocks == 10
        @test scen_default.colonization_rate_gain ≈ 0.05
        @test scen_default.extinction_rate_change ≈ -0.02
        @test scen_default.richness_gain_18yr ≈ 0.14
        @test scen_default.exotic_richness_surge ≈ 0.0

        scen_custom = srs_corridor_colonization_credits_scenario(;
            horizon_years = 30,
            colonization_rate_gain = 0.07,
            matrix_permeability_decay = 0.5
        )
        @test scen_custom.horizon_years == 30
        @test scen_custom.colonization_rate_gain ≈ 0.07
        @test scen_custom.matrix_permeability_decay ≈ 0.5
    end

    @testset "Case 19: run_srs_corridor_colonization_credits live pipeline & invariants" begin
        res = run_srs_corridor_colonization_credits(; seed = 2026)
        res2 = run_srs_corridor_colonization_credits(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :srs_corridor_colonization_credits
        @test res.spec.category === :published
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Stage 1: LandscapeConnectivity (connected > isolated)
        conn = res.stages.connectivity
        @test conn.pc_connected > conn.pc_isolated > 0.0
        @test conn.iic_connected > conn.iic_isolated > 0.0
        @test conn.pc_corridor_lift > 0.0
        @test length(conn.dpc_connected.dpc) == 5

        # Stage 2: EcologicalMonitoring detection-adjusted dynamic occupancy
        mon = res.stages.monitoring
        @test mon.gamma_connected_true > mon.gamma_isolated_true
        @test mon.eps_connected_true < mon.eps_isolated_true
        @test mon.fit_connected.gamma[1] > mon.fit_isolated.gamma[1]
        @test mon.fit_connected.epsilon[1] < mon.fit_isolated.epsilon[1]
        @test mon.rel_richness_gain_horizon > mon.rel_richness_gain_3yr > 0.0
        @test mon.mi_3visit_bits > mon.mi_1visit_bits > 0.0

        # Stage 3: EcologicalMetaAnalysis 10-block REML+HKSJ richness gain (~+14%)
        meta = res.stages.meta_analysis
        @test 0.10 < meta.pct_richness_gain_est < 0.18
        @test meta.meta_reml_hksj.ci_lower > 0.0
        @test meta.prediction_interval.upper > meta.prediction_interval.lower

        # Stage 4: EcologicalCausalInference MBACI, OVB, E-value & trial VOI
        caus = res.stages.causal_inference
        @test caus.mbaci.estimate > 0.0
        @test caus.ovb_sensitivity.rv_q > 0.5
        @test caus.e_value.point > 2.0
        @test caus.causal_design_voi.evpi >= 0.0

        # Stage 5: EcologicalSensitivity Sobol/PRCC vs VOI priority inversion
        sens = res.stages.sensitivity
        @test length(sens.sobol.first_order) == 4
        @test length(sens.prcc.prcc) == 4
        @test sens.sensitivity_vs_voi.has_priority_inversion

        # Stage 6: DecisionAnalysis VOI & ResilienceSideEffectAudit
        voi = res.voi_summary
        @test voi[:evpi] > 0.0
        @test 0.0 <= voi[:evppi_credit_persistence] <= voi[:evpi] + 1.0e-10
        @test 0.0 <= voi[:evppi_matrix_hostility] <= voi[:evpi] + 1.0e-10
        @test 0.0 <= voi[:evppi_exotic_risk] <= voi[:evpi] + 1.0e-10
        @test voi[:evsi_long_turnover] > voi[:evsi_short_3yr]
        @test voi[:evsi_long_turnover] <= voi[:evpi] + 1.0e-10
        @test res.recommended_action in res.stages.decision.problem.payoff.actions

        ra = res.stages.resilience_audit
        @test ra isa ResilienceSideEffectAudit
        @test ra.coerced_resilience_detected === true
        @test ra.guardrailed_feasible === true
        @test ra.proxy_channels[1].is_garbling_of_reference === true
    end

    @testset "Case 20: palau_coral_heat_tolerance provenance & scenario" begin
        spec = palau_coral_heat_tolerance_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :palau_coral_heat_tolerance
        @test spec.slug == "20_palau_coral_heat_tolerance"
        @test spec.category === :published
        @test case_study_category(spec) === :published
        @test :palau_coral_heat_tolerance in list_case_studies()
        @test :palau_coral_heat_tolerance in published_case_studies()
        @test case_study_spec(:palau_coral_heat_tolerance).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :palau_coral_heat_tolerance
        @test audit.n_parameters >= 12
        @test audit.n_gaps >= 4
        @test "Humanes2022" in spec.key_citations

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("palau_top10_vs_bottom10_dhw_ratio", etab)
        @test occursin("gap_coral_realized_heritability", gtab)

        scen_default = palau_coral_heat_tolerance_scenario()
        @test scen_default.assay_duration_days ≈ 30.0
        @test scen_default.top10_vs_bottom10_dhw_ratio ≈ 2.0
        @test scen_default.heat_h2 ≈ 0.28
        @test scen_default.gxe_field_corr ≈ 0.58

        scen_custom = palau_coral_heat_tolerance_scenario(;
            heat_h2 = 0.4,
            gxe_field_corr = 0.75,
            n_generations = 6
        )
        @test scen_custom.heat_h2 ≈ 0.4
        @test scen_custom.gxe_field_corr ≈ 0.75
        @test scen_custom.n_generations == 6
    end

    @testset "Case 20: run_palau_coral_heat_tolerance live pipeline & invariants" begin
        res = run_palau_coral_heat_tolerance(; seed = 2026)
        res2 = run_palau_coral_heat_tolerance(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :palau_coral_heat_tolerance
        @test res.spec.category === :published
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Stage 1: Observed assay distribution vs. conditional climate delay
        assay = res.stages.assay_distribution
        @test assay.observed_top10_bottom10_ratio ≈ 2.0
        @test assay.observed_top10_dhw > assay.observed_median_dhw > assay.observed_bottom10_dhw
        @test assay.naive_unattenuated_delay_yr > assay.projected_delay_yr_ssp245 >
            assay.projected_delay_yr_ssp585 > 0.0

        # Stage 2: AssistedAdaptationDesign (Bulmer + GxE attenuation, restricted index, split)
        br = res.stages.assisted_adaptation
        @test res.metrics[:wild_thermal_gain_naive] > res.metrics[:wild_thermal_gain_top10] >
            res.metrics[:wild_thermal_gain_diverse] > 0.0
        @test res.metrics[:fecundity_response_top10] < -0.05
        @test abs(res.metrics[:fecundity_response_diverse]) < 1.0e-8
        @test br.broodstock_split.ne_ratio >= 0.65 - 1.0e-8

        # Stage 3: EcologicalCausalInference outplant validation & trial VOI
        caus = res.stages.causal_inference
        @test caus.mbaci_outplant.estimate > 0.0
        @test caus.e_value.point > 1.5
        @test caus.causal_design_voi.evpi >= 0.0

        # Stage 4: EcologicalSensitivity priority inversion (climate variance vs h2/GxE VOI)
        sens = res.stages.sensitivity
        @test sens.sensitivity_vs_voi.has_priority_inversion

        # Stage 5: DecisionAnalysis VOI & ResilienceSideEffectAudit
        voi = res.voi_summary
        @test voi[:evpi] > 0.0
        @test 0.0 <= voi[:evppi_heritability] <= voi[:evpi] + 1.0e-10
        @test 0.0 <= voi[:evppi_gxe_transfer] <= voi[:evpi] + 1.0e-10
        @test voi[:evsi_h2_outplant_pilot] > voi[:evsi_tank_only]
        @test voi[:evsi_h2_outplant_pilot] <= voi[:evpi] + 1.0e-10
        @test res.recommended_action in res.stages.decision.problem.payoff.actions

        ra = res.stages.resilience_audit
        @test ra isa ResilienceSideEffectAudit
        @test ra.naive_action === :extreme_top10_donor_propagation
        @test ra.divergence_class === :active_erosion
        @test ra.coerced_resilience_detected === true
        @test ra.guardrailed_feasible === true
        @test ra.proxy_channels[1].is_garbling_of_reference === true
    end

    @testset "Case 21: mexico_pes_targeting provenance & scenario" begin
        spec = mexico_pes_targeting_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :mexico_pes_targeting
        @test spec.slug == "21_mexico_pes_targeting"
        @test spec.category === :published
        @test case_study_category(spec) === :published
        @test :mexico_pes_targeting in list_case_studies()
        @test :mexico_pes_targeting in published_case_studies()
        @test case_study_spec(:mexico_pes_targeting).slug == spec.slug

        audit = verify_provenance(spec)
        @test audit.id === :mexico_pes_targeting
        @test audit.n_parameters >= 12
        @test audit.n_gaps >= 4
        @test "AlixGarcia2015" in spec.key_citations

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("psah_deforestation_reduction_frac", etab)
        @test occursin("gap_psah_normative_targeting_weight", gtab)

        scen_default = mexico_pes_targeting_scenario()
        @test scen_default.deforestation_reduction_frac ≈ 0.455
        @test scen_default.poverty_wealth_gain_sd ≈ 0.035
        @test scen_default.contract_duration_yr ≈ 5.0

        scen_custom = mexico_pes_targeting_scenario(;
            deforestation_reduction_frac = 0.5,
            slippage_leakage_fraction = 0.2,
            equity_vs_forest_weight = 0.6
        )
        @test scen_custom.deforestation_reduction_frac ≈ 0.5
        @test scen_custom.slippage_leakage_fraction ≈ 0.2
        @test scen_custom.equity_vs_forest_weight ≈ 0.6
    end

    @testset "Case 21: run_mexico_pes_targeting live pipeline & invariants" begin
        res = run_mexico_pes_targeting(; seed = 2026)
        res2 = run_mexico_pes_targeting(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :mexico_pes_targeting
        @test res.spec.category === :published
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Stage 1: EcologicalCausalInference (40-51% deforestation reduction, OVB, E-value)
        caus = res.stages.causal_inference
        @test 0.35 < caus.implied_reduction_frac < 0.56
        @test caus.mbaci.estimate > 0.0
        @test caus.staggered_did.overall_att > 0.0
        @test caus.ovb_sensitivity.rv_q > 0.4
        @test caus.e_value.point > 2.0
        @test caus.causal_design_voi.evpi >= 0.0

        # Stage 2: SocioEcologicalGames Stackelberg & Nash compliance game
        gm = res.stages.socio_ecological_game
        @test gm.leader_action_name === :pareto_community_contract
        @test gm.follower_action_name === :comply_conserve
        @test gm.sse.leader_payoff > 75.0
        @test !isempty(gm.pure_nash)

        # Stage 3: EcologicalSensitivity priority inversion
        sens = res.stages.sensitivity
        @test sens.sensitivity_vs_voi.has_priority_inversion

        # Stage 4: Plural-value targeting frontier (ConceptionSet + value_frame_voi + VOI)
        pvd = res.stages.plural_value_decision
        @test DecisionAnalysis.first_choice(pvd.meu_environmental) === :deforestation_risk_targeting
        @test DecisionAnalysis.first_choice(pvd.meu_poverty) === :poverty_first_targeting
        @test pvd.value_frame_voi isa DecisionAnalysis.ValueFrameVOIReport
        @test pvd.value_frame_voi.all_frames_agree === false
        @test isempty(pvd.conception_audit.unanimous_actions)
        @test pvd.conception_audit.residual_normative_conflict > 0.0

        voi = res.voi_summary
        @test voi[:evpi] > 0.0
        @test 0.0 <= voi[:evppi_additionality] <= voi[:evpi] + 1.0e-10
        @test 0.0 <= voi[:evppi_leakage] <= voi[:evpi] + 1.0e-10
        @test 0.0 <= voi[:evppi_poverty_elasticity] <= voi[:evpi] + 1.0e-10
        @test voi[:evsi_panel_eval] > voi[:evsi_canopy_audit]
        @test voi[:evsi_panel_eval] <= voi[:evpi] + 1.0e-10
        @test res.recommended_action in pvd.problem_balanced.payoff.actions

        ra = res.stages.resilience_audit
        @test ra isa ResilienceSideEffectAudit
        @test ra.naive_action === :deforestation_risk_targeting
        @test ra.guardrailed_pure_action === :constrained_pareto_targeting
        @test ra.divergence_class === :active_erosion
        @test ra.coerced_resilience_detected === true
        @test ra.guardrailed_feasible === true
        @test ra.proxy_channels[1].is_garbling_of_reference === true
    end
end
