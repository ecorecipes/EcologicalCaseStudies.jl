using Test
using EcologicalCaseStudies
using DecisionAnalysis: DecisionAnalysis
using ModelProvenance: ModelProvenance

@testset "Cases 22-24: Elwha Dam Removal, Pygmy Possum Genetic Rescue & Palmyra Eradication" begin
    @testset "Case 22: elwha_riparian_dam_removal provenance & scenario" begin
        spec = elwha_riparian_dam_removal_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :elwha_riparian_dam_removal
        @test spec.slug == "22_elwha_riparian_dam_removal"
        @test spec.category === :published
        @test EcologicalCaseStudies.case_study_category(spec) === :published
        @test :elwha_riparian_dam_removal in list_case_studies()
        @test :elwha_riparian_dam_removal in EcologicalCaseStudies.published_case_studies()
        @test case_study_spec(:elwha_riparian_dam_removal).slug == spec.slug
        @test "Brown2022" in spec.key_citations

        audit = verify_provenance(spec)
        @test audit.id === :elwha_riparian_dam_removal
        @test audit.n_parameters >= 12
        @test audit.n_gaps >= 4
        @test audit.grade_counts[:empirical] >= 6
        @test audit.grade_counts[:knowledge_gap] >= 4

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("pre_dam_native_richness_deficit", etab)
        @test occursin("gap_sediment_pulse_persistence", gtab)

        scen_def = elwha_riparian_dam_removal_scenario()
        @test scen_def.pre_dam_native_richness_deficit ≈ 0.41
        @test scen_def.between_dam_richness_gain_6yr ≈ 0.31
        @test scen_def.floodplain_sediment_lnrr > 0.0
        @test scen_def.lowest_reach_sediment_lnrr < 0.0

        scen_custom = elwha_riparian_dam_removal_scenario(;
            sediment_pulse_persistence_yr = 14.0,
            nonnative_colonization_risk = 0.55
        )
        @test scen_custom.sediment_pulse_persistence_yr ≈ 14.0
        @test scen_custom.nonnative_colonization_risk ≈ 0.55
    end

    @testset "Case 22: run_elwha_riparian_dam_removal pipeline & invariants" begin
        res = run_elwha_riparian_dam_removal(; seed = 2026)
        res2 = run_elwha_riparian_dam_removal(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :elwha_riparian_dam_removal
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Stage 1: LandscapeConnectivity dendritic connectivity restoration
        conn = res.stages.connectivity
        @test conn.dci_diadromous_post > conn.dci_diadromous_single_removed >
            conn.dci_diadromous_pre
        @test conn.dci_potamodromous_post > conn.dci_potamodromous_pre
        @test conn.dci_diadromous_gain > 0.5

        # Stage 2: EcologicalCausalInference reach-specific BACI & OVB
        cau = res.stages.causal
        @test cau.mbaci_between_dam.estimate > 0.1
        @test cau.mbaci_lowest_reach.estimate < -0.05
        @test abs(cau.mbaci_between_dam.estimate - cau.true_between_dam_att) < 0.15
        @test abs(cau.mbaci_lowest_reach.estimate - cau.true_lowest_reach_att) < 0.15
        @test 0.0 < cau.ovb_between_dam.rv_q < 1.0
        @test cau.e_value_between_dam.point > 1.5

        # Stage 3: EcologicalMetaAnalysis — river-wide pooling hides opposite-sign landforms
        ma = res.stages.meta_analysis
        @test ma.meta_floodplain.mu > 0.15
        @test ma.meta_lowest_reach.mu < -0.10
        @test ma.sign_contrast_gap > 0.35
        @test ma.prediction_interval.lower < 0.0 < ma.prediction_interval.upper
        @test ma.cr2_landform.se[1] > 0.0

        # Stage 4: EcologicalSensitivity — flood variance vs sediment-pulse VOI inversion
        sens = res.stages.sensitivity
        @test argmax(sens.sobol.first_order) == 1
        @test argmax(sens.morris.mu_star) == 1
        @test length(sens.prcc.prcc) == 4
        @test sens.sensitivity_vs_voi.has_priority_inversion

        # Stage 5 & 6: DecisionAnalysis + Resilience Side-Effect Audit
        @test res.recommended_action in DecisionAnalysis.action_labels(res.stages.decision.problem.payoff)
        voi = res.voi_summary
        @test voi[:evpi] > 0.0
        @test 0.0 < voi[:evppi_sediment_pulse] <= voi[:evpi] + 1.0e-9
        @test 0.0 <= voi[:evppi_nonnative_invasion] <= voi[:evpi] + 1.0e-9
        @test 0.0 <= voi[:evsi_aerial_cover] < voi[:evsi_landform_baci] <= voi[:evpi] + 1.0e-9

        aud = res.stages.resilience_audit
        @test aud.naive_action === :uniform_riverwide_seeding
        @test aud.coerced_resilience_detected
        @test aud.guardrail_breach_detected
        @test aud.guardrailed_feasible
        @test aud.guardrailed_pure_action === :adaptive_sediment_monitored_restoration
        @test aud.shadow_cost_pure > 0.0
        @test aud.proxy_channels[1].is_garbling_of_reference
        @test aud.proxy_channels[1].blackwell_deficiency > 0.2
    end

    @testset "Case 23: pygmy_possum_genetic_rescue provenance & scenario" begin
        spec = pygmy_possum_genetic_rescue_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :pygmy_possum_genetic_rescue
        @test spec.slug == "23_pygmy_possum_genetic_rescue"
        @test spec.category === :published
        @test EcologicalCaseStudies.case_study_category(spec) === :published
        @test :pygmy_possum_genetic_rescue in list_case_studies()
        @test :pygmy_possum_genetic_rescue in EcologicalCaseStudies.published_case_studies()
        @test case_study_spec(:pygmy_possum_genetic_rescue).slug == spec.slug
        @test "Weeks2017" in spec.key_citations

        audit = verify_provenance(spec)
        @test audit.id === :pygmy_possum_genetic_rescue
        @test audit.n_parameters >= 12
        @test audit.n_gaps >= 4
        @test audit.grade_counts[:empirical] >= 6
        @test audit.grade_counts[:knowledge_gap] >= 4

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("f1_relative_fitness_2012", etab)
        @test occursin("gap_f2_recombination_breakdown", gtab)

        scen_def = pygmy_possum_genetic_rescue_scenario()
        @test scen_def.translocated_males_2011 ≈ 6.0
        @test scen_def.f1_relative_fitness_2012 ≈ 2.60
        @test scen_def.hybrid_female_annual_survival > scen_def.inbred_female_annual_survival

        scen_custom = pygmy_possum_genetic_rescue_scenario(;
            f2_recombination_breakdown_aa = 0.28,
            habitat_predator_confounding_share = 0.50
        )
        @test scen_custom.f2_recombination_breakdown_aa ≈ 0.28
        @test scen_custom.habitat_predator_confounding_share ≈ 0.50
    end

    @testset "Case 23: run_pygmy_possum_genetic_rescue pipeline & invariants" begin
        res = run_pygmy_possum_genetic_rescue(; seed = 2026)
        res2 = run_pygmy_possum_genetic_rescue(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :pygmy_possum_genetic_rescue
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Stage 1: AssistedAdaptationDesign + EffectivePopulationSize
        gen = res.stages.genetics
        @test gen.f1_vs_p1_ratio ≈ 2.60 atol = 0.05
        @test gen.lynch_means[:F1] > gen.lynch_means[:F2] > gen.lynch_means[:P1]
        @test gen.f2_drop_from_f1 > 0.0
        @test gen.bottleneck_post.exact_estimate.value > gen.bottleneck_pre.exact_estimate.value
        @test gen.donor_split.feasible
        @test gen.donor_split.ne_ratio >= 0.65 - 1.0e-9

        # Stage 2: MatrixProjectionModels genotype-stratified demography
        dem = res.stages.demography
        @test dem.lambda_inbred < 1.0 < dem.lambda_f2 < dem.lambda_f1
        @test dem.r0_f1 > dem.r0_inbred
        @test 0.0 < dem.adult_survival_elasticity_f1 < 1.0

        # Stage 3: PopulationViability extinction vortex vs genetic rescue
        via = res.stages.viability
        @test 0.0 <= via.rescued_extinction_prob <= 1.0
        @test 0.0 <= via.inbred_extinction_prob <= 1.0
        @test via.rescued_extinction_prob < via.inbred_extinction_prob
        @test via.inbreeding_reduction > 0.0

        # Stage 4: EcologicalCausalInference confounding attribution & trial VOI
        cau = res.stages.causal
        @test cau.mbaci_genetic.estimate > 0.2
        @test abs(cau.mbaci_genetic.estimate - cau.true_pure_genetic_lift) < 0.25
        @test 0.0 < cau.ovb_genetic.rv_q < 1.0
        @test cau.e_value_genetic.point > 1.5
        @test cau.causal_design_voi.evpi > 0.0

        # Stage 5: EcologicalSensitivity priority inversion
        sens = res.stages.sensitivity
        @test argmax(sens.sobol.first_order) == 1
        @test argmax(sens.morris.mu_star) == 1
        @test sens.sensitivity_vs_voi.has_priority_inversion

        # Stage 6 & 7: DecisionAnalysis + Resilience Side-Effect Audit
        @test res.recommended_action in DecisionAnalysis.action_labels(res.stages.decision.problem.payoff)
        voi = res.voi_summary
        @test voi[:evpi] > 0.0
        @test 0.0 < voi[:evppi_f2_breakdown] <= voi[:evpi] + 1.0e-9
        @test 0.0 <= voi[:evsi_trapping_only] < voi[:evsi_pedigree_f2] <= voi[:evpi] + 1.0e-9

        aud = res.stages.resilience_audit
        @test aud.naive_action === :single_pulse_male_translocation
        @test aud.coerced_resilience_detected
        @test aud.guardrail_breach_detected
        @test aud.guardrailed_feasible
        @test aud.guardrailed_pure_action in
            (:staged_donor_plus_habitat, :monitor_f2_fitness_then_supplement)
        @test aud.shadow_cost_pure > 0.0
        @test aud.proxy_channels[1].is_garbling_of_reference
    end

    @testset "Case 24: palmyra_eradication_plant_release provenance & scenario" begin
        spec = palmyra_eradication_plant_release_spec()
        @test spec isa CaseStudySpec
        @test spec.id === :palmyra_eradication_plant_release
        @test spec.slug == "24_palmyra_eradication_plant_release"
        @test spec.category === :published
        @test EcologicalCaseStudies.case_study_category(spec) === :published
        @test :palmyra_eradication_plant_release in list_case_studies()
        @test :palmyra_eradication_plant_release in EcologicalCaseStudies.published_case_studies()
        @test case_study_spec(:palmyra_eradication_plant_release).slug == spec.slug
        @test "Wolf2018" in spec.key_citations

        audit = verify_provenance(spec)
        @test audit.id === :palmyra_eradication_plant_release
        @test audit.n_parameters >= 12
        @test audit.n_gaps >= 4
        @test audit.grade_counts[:empirical] >= 6
        @test audit.grade_counts[:knowledge_gap] >= 4

        etab = evidence_table(spec)
        gtab = knowledge_gap_table(spec)
        @test occursin("coconut_seedling_surge_fold", etab)
        @test occursin("gap_coconut_canopy_transition", gtab)

        scen_def = palmyra_eradication_plant_release_scenario()
        @test scen_def.coconut_seedling_surge_fold ≈ 13.0
        @test scen_def.native_species_gaining_fraction ≈ 0.833 atol = 0.005
        @test scen_def.native_seedling_gain_fold ≈ 5.2

        scen_custom = palmyra_eradication_plant_release_scenario(;
            coconut_seedling_to_canopy_survival = 0.45,
            coconut_competition_suppression = 0.70
        )
        @test scen_custom.coconut_seedling_to_canopy_survival ≈ 0.45
        @test scen_custom.coconut_competition_suppression ≈ 0.70
    end

    @testset "Case 24: run_palmyra_eradication_plant_release pipeline & invariants" begin
        res = run_palmyra_eradication_plant_release(; seed = 2026)
        res2 = run_palmyra_eradication_plant_release(; seed = 2026)

        @test res isa CaseStudyResult
        @test res.spec.id === :palmyra_eradication_plant_release
        @test res.recommended_action === res2.recommended_action
        @test res.metrics == res2.metrics
        @test res.voi_summary == res2.voi_summary
        @test all(isfinite, values(res.metrics))
        @test all(isfinite, values(res.voi_summary))

        # Stage 1: EcologicalCausalInference — both native (+5.2x) and Cocos (+13x!) surge
        cau = res.stages.causal
        @test cau.mbaci_native.estimate > 1.2
        @test cau.mbaci_cocos.estimate > cau.mbaci_native.estimate
        @test cau.estimated_cocos_fold > 8.0
        @test abs(cau.mbaci_native.estimate - cau.true_native_log_att) < 0.35
        @test abs(cau.mbaci_cocos.estimate - cau.true_cocos_log_att) < 0.35
        @test 0.0 < cau.ovb_cocos.rv_q < 1.0
        @test cau.e_value_cocos.point > 3.0

        # Stage 2: EcologicalSensitivity — ENSO rainfall variance vs Cocos competition VOI
        sens = res.stages.sensitivity
        @test argmax(sens.sobol.first_order) == 1
        @test argmax(sens.morris.mu_star) == 1
        @test length(sens.prcc.prcc) == 4
        @test sens.sensitivity_vs_voi.has_priority_inversion

        # Stage 3: DecisionAnalysis
        @test res.recommended_action in DecisionAnalysis.action_labels(res.stages.decision.problem.payoff)
        @test res.recommended_action in
            (:rat_eradication_plus_coconut_removal, :adaptive_eradication_with_canopy_monitoring)
        voi = res.voi_summary
        @test voi[:evpi] > 0.0
        @test 0.0 < voi[:evppi_cocos_takeover] <= voi[:evpi] + 1.0e-9
        @test 0.0 <= voi[:evsi_native_transect_only] < voi[:evsi_paired_canopy_trial] <= voi[:evpi] + 1.0e-9

        # Stage 4: Empirical :active_erosion ecological side-effect audit!
        aud = res.stages.resilience_audit
        @test aud.naive_action === :rat_eradication_only
        @test aud.divergence_class === :active_erosion
        @test aud.baseline_erosion_detected
        @test aud.guardrail_breach_detected
        @test aud.coerced_resilience_detected
        @test :coconut_release_containment in aud.naive_violates_guardrails
        @test :coconut_release_containment in aud.naive_degrades_baseline
        @test aud.naive_side_effects_vs_baseline[:coconut_release_containment] < -0.10
        @test aud.guardrailed_feasible
        @test aud.guardrailed_pure_action in
            (:rat_eradication_plus_coconut_removal, :adaptive_eradication_with_canopy_monitoring)
        @test aud.shadow_cost_pure > 0.0
        @test aud.proxy_channels[1].is_garbling_of_reference
        @test aud.proxy_channels[1].blackwell_deficiency > 0.2
    end
end
