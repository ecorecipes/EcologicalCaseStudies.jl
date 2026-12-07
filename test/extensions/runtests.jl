using Test
using LinearAlgebra
using EcologicalCaseStudies
using Aeolis
using AshDieback
using CategoricalEcology
using Chytridiomycosis
using PowderyMildew
using QTLSim

# Minimal synthetic CaseStudyResult builder so extension certificate dispatch can be tested
# across every case ID without depending on optional sibling cases.
function _dummy_result(id::Symbol; metrics = Dict{Symbol, Float64}(), stages = (;))
    spec = CaseStudySpec(
        id, String(id), String(id), "test system", "UK", String[],
        Symbol[], Symbol[], LiteratureParameter[], KnowledgeGap[],
        String[], "synthetic test spec"
    )
    return CaseStudyResult(spec, :baseline, metrics, stages, Dict{Symbol, Float64}())
end

@testset "EcologicalCaseStudies Optional Weak-Dependency Extensions" begin
    @testset "Extension loading checks" begin
        for ext_name in (
                :EcologicalCaseStudiesCategoricalEcologyExt,
                :EcologicalCaseStudiesAshDiebackExt,
                :EcologicalCaseStudiesAeolisExt,
                :EcologicalCaseStudiesPowderyMildewExt,
                :EcologicalCaseStudiesChytridiomycosisExt,
                :EcologicalCaseStudiesQTLSimExt,
            )
            @test Base.get_extension(EcologicalCaseStudies, ext_name) !== nothing
        end
    end

    moss_res = run_futuremoss_peatlands(; seed = 2026)
    charr_res = run_aquaadapt_charr(; seed = 2026, n_pva_reps = 40, n_rescue_reps = 40)
    gov_res = run_portfolio_governance(; seed = 2026)
    syn_res = run_causal_meta_voi_synthesis(; seed = 2026)
    c17_res = run_contested_biodiversity_trolley(; seed = 2026)
    c18_res = run_logical_dryland_and_marsh_resilience(; seed = 2026)

    @testset "1. CategoricalEcologyExt: exact rational certificates & laws" begin
        # Zero ⋅ clash when both LinearAlgebra and CategoricalEcology are loaded
        @test ([1.0, 2.0] ⋅ [3.0, 4.0]) == 11.0

        # Live Case 13 (bottleneck-ne-bound/1 + Loewner drift)
        c13 = certify_case_study(charr_res)
        @test c13.case_id === :aquaadapt_charr
        @test c13.all_verified
        @test CategoricalEcology.BOTTLENECK_NE_CERTIFICATE_SCHEMA in c13.schemas
        @test c13.compositional_checks.bottleneck_checks.monoid_homomorphism_exact
        @test c13.compositional_checks.bottleneck_checks.retention_bound_holds
        @test c13.compositional_checks.bottleneck_checks.all_pass
        @test c13.compositional_checks.loewner_psd
        @test c13.compositional_checks.adaptive_monotone
        @test c13.compositional_checks.loewner_all_pass

        # Live Case 14 (blackwell-monitoring-certificate/1 + pooling-bayesianity-certificate/1)
        c14 = certify_case_study(gov_res)
        @test c14.case_id === :portfolio_governance
        @test c14.all_verified
        @test CategoricalEcology.BLACKWELL_MONITORING_CERTIFICATE_SCHEMA in c14.schemas
        @test CategoricalEcology.POOLING_BAYESIANITY_CERTIFICATE_SCHEMA in c14.schemas
        @test c14.compositional_checks.blackwell_garbling_exact
        @test c14.compositional_checks.external_bayesianity_exact

        # Dedicated dispatch: :wildfire_watershed (MTT + VCG + Lawvere)
        c_wf = certify_case_study(_dummy_result(:wildfire_watershed))
        @test c_wf.all_verified
        @test CategoricalEcology.MTT_MONOTONICITY_CERTIFICATE_SCHEMA in c_wf.schemas
        @test CategoricalEcology.VCG_CERTIFICATE_SCHEMA in c_wf.schemas
        @test c_wf.compositional_checks.lawvere_axioms_hold
        @test c_wf.compositional_checks.mtt_monotone
        @test c_wf.compositional_checks.vcg_individually_rational

        # Dedicated dispatch: :pollinator_tipping (bipartite modularity + bottleneck)
        c_pol = certify_case_study(_dummy_result(:pollinator_tipping))
        @test c_pol.all_verified
        @test CategoricalEcology.BIPARTITE_MODULARITY_CERTIFICATE_SCHEMA in c_pol.schemas
        @test CategoricalEcology.BOTTLENECK_NE_CERTIFICATE_SCHEMA in c_pol.schemas

        # Dedicated dispatch: :transboundary_fisheries (Shapley + Core)
        c_fish = certify_case_study(_dummy_result(:transboundary_fisheries))
        @test c_fish.all_verified
        @test CategoricalEcology.SHAPLEY_CORE_CERTIFICATE_SCHEMA in c_fish.schemas
        @test c_fish.compositional_checks.shapley_efficiency
        @test c_fish.compositional_checks.in_core

        # Dedicated dispatch: :futuremoss_peatlands & :marram_dunes (Faith PD + bottleneck)
        for cid in (:futuremoss_peatlands, :marram_dunes)
            c_pd = certify_case_study(_dummy_result(cid))
            @test c_pd.all_verified
            @test CategoricalEcology.FAITH_PD_CERTIFICATE_SCHEMA in c_pd.schemas
            @test CategoricalEcology.BOTTLENECK_NE_CERTIFICATE_SCHEMA in c_pd.schemas
            @test c_pd.compositional_checks.polymatroid_submodular
            @test c_pd.compositional_checks.submodularity_all_pass
            @test c_pd.compositional_checks.bottleneck_checks.all_pass
        end

        # Dedicated conservation-genetics IDs & general fallback
        for cid in (:ash_dieback, :yellowstone_wolves, :uk_beavers)
            c_gen = certify_case_study(_dummy_result(cid))
            @test c_gen.all_verified
            @test CategoricalEcology.BOTTLENECK_NE_CERTIFICATE_SCHEMA in c_gen.schemas
        end
        c_fb = certify_case_study(_dummy_result(:wildlife_disease_shield))
        @test c_fb.all_verified
        @test CategoricalEcology.BLACKWELL_MONITORING_CERTIFICATE_SCHEMA in c_fb.schemas

        # Live Case 16 co-loading with CategoricalEcology
        c16 = certify_case_study(syn_res)
        @test c16.case_id === :causal_meta_voi_synthesis
        @test c16.all_verified

        # Live Case 17 (ConceptionPresheaf + commitment_presheaf_audit + "conception-slippage/1")
        c17 = certify_case_study(c17_res)
        @test c17.case_id === :contested_biodiversity_trolley
        @test c17.all_verified
        @test CategoricalEcology.CONCEPTION_SLIPPAGE_CERTIFICATE_SCHEMA in c17.schemas
        @test c17.presheaf isa CategoricalEcology.ConceptionPresheaf
        @test !c17.compositional_checks.has_global_section
        @test c17.compositional_checks.slippage_detected
        @test c17.compositional_checks.max_slippage > 0.0
        @test c17.compositional_checks.n_slipping_pairs >= 1
        @test c17.compositional_checks.certificate_global_section_exact
        @test c17.compositional_checks.certificate_max_slippage_exact
        @test c17.commitment_presheaf_audit !== nothing
        @test c17.compositional_checks.commitment_n_consequential >= 1

        # Synthetic fallback dispatch for :contested_biodiversity_trolley
        c17_fb = certify_case_study(_dummy_result(:contested_biodiversity_trolley))
        @test c17_fb.all_verified
        @test CategoricalEcology.CONCEPTION_SLIPPAGE_CERTIFICATE_SCHEMA in c17_fb.schemas
        @test !c17_fb.compositional_checks.has_global_section

        # Live Case 18 (OpenPetriCospan + minterm vs. clause commutation + sign naturality
        # + "boolean-petri-correspondence/1")
        c18 = certify_case_study(c18_res)
        @test c18.case_id === :logical_dryland_and_marsh_resilience
        @test c18.all_verified
        @test CategoricalEcology.BOOLEAN_PETRI_CERTIFICATE_SCHEMA in c18.schemas
        @test c18.cospan isa CategoricalEcology.OpenPetriCospan
        @test c18.compositional_checks.minterm_commutation_exact
        @test c18.compositional_checks.minterm_max_defect == 0.0
        @test c18.compositional_checks.minterm_pinvariant_pass
        @test c18.compositional_checks.minterm_vertex_correspondence
        @test c18.compositional_checks.clause_syntax_defect_detected
        @test c18.compositional_checks.clause_max_defect > 0.0
        @test c18.compositional_checks.sign_functor_natural
        @test c18.compositional_checks.n_unate_edges >= 3

        # Synthetic fallback dispatch for :logical_dryland_and_marsh_resilience
        c18_fb = certify_case_study(_dummy_result(:logical_dryland_and_marsh_resilience))
        @test c18_fb.all_verified
        @test CategoricalEcology.BOOLEAN_PETRI_CERTIFICATE_SCHEMA in c18_fb.schemas
        @test c18_fb.compositional_checks.minterm_commutation_exact

        # Live Lean 4.30 "conception-slippage/1" & "boolean-petri-correspondence/1" verification
        # + tamper rejections when binary exists
        cat_bin = normpath(
            joinpath(
                @__DIR__, "..", "..", "..", "CategoricalEcology.jl",
                "proofs", ".lake", "build", "bin", "check_certificate"
            )
        )
        if isfile(cat_bin)
            mktempdir() do tmp
                slip_schema = CategoricalEcology.CONCEPTION_SLIPPAGE_CERTIFICATE_SCHEMA
                p_valid = joinpath(tmp, "case17_slippage.json")
                write(p_valid, c17.certificate_json[slip_schema])
                out = read(`$cat_bin $p_valid`, String)
                @test occursin("schema: conception-slippage/1", out)
                @test occursin("accepted: yes", out)

                # Tamper negative control: claim zero max slippage on a strictly slipping presheaf
                tampered = replace(
                    c17.certificate_json[slip_schema],
                    r"\"claimed_max_slippage\"\s*:\s*\"[^\"]+\"" => "\"claimed_max_slippage\": \"0/1\"";
                    count = 1
                )
                p_bad = joinpath(tmp, "case17_slippage_bad.json")
                write(p_bad, tampered)
                io_out = IOBuffer()
                proc = run(pipeline(ignorestatus(`$cat_bin $p_bad`); stdout = io_out, stderr = devnull))
                @test proc.exitcode == 1
                @test occursin("accepted: no", String(take!(io_out)))

                # Case 18 "boolean-petri-correspondence/1" live Lean 4.30 check + tamper control
                bp_schema = CategoricalEcology.BOOLEAN_PETRI_CERTIFICATE_SCHEMA
                p_bp_valid = joinpath(tmp, "case18_boolean_petri.json")
                write(p_bp_valid, c18.certificate_json[bp_schema])
                out_bp = read(`$cat_bin $p_bp_valid`, String)
                @test occursin("schema: boolean-petri-correspondence/1", out_bp)
                @test occursin("accepted: yes", out_bp)

                tampered_bp = replace(
                    c18.certificate_json[bp_schema],
                    r"\"petri_rhs\"\s*:\s*\[\s*\"[^\"]+\"" => "\"petri_rhs\": [\"999/1\"";
                    count = 1
                )
                @test tampered_bp != c18.certificate_json[bp_schema]
                p_bp_bad = joinpath(tmp, "case18_boolean_petri_bad.json")
                write(p_bp_bad, tampered_bp)
                io_bp_out = IOBuffer()
                proc_bp = run(
                    pipeline(
                        ignorestatus(`$cat_bin $p_bp_bad`);
                        stdout = io_bp_out, stderr = devnull
                    )
                )
                @test proc_bp.exitcode == 1
                @test occursin("accepted: no", String(take!(io_bp_out)))
            end
        end
    end

    @testset "2. AshDiebackExt: live stand-scale epidemic coupling" begin
        ash_out = couple_ash_dieback_simulator()
        @test length(ash_out.years) == 10
        @test ash_out.baseline_solution isa AshDieback.HostSolution
        @test ash_out.managed_solution isa AshDieback.HostSolution
        @test ash_out.managed_problem isa AshDieback.ManagedHostProblem
        @test ash_out.managed_live_host[end] > ash_out.baseline_live_host[end]
        @test ash_out.canopy_saved_fraction > 0.0
        @test ash_out.cumulative_deaths_managed < ash_out.cumulative_deaths_baseline
        @test ash_out.management_cost > 0.0

        # Custom scenario NamedTuple override
        ash_custom = couple_ash_dieback_simulator(
            (;
                tolerant_fraction = 0.08,
                annual_mortality_rate = 0.18,
            );
            horizon_years = 8
        )
        @test length(ash_custom.years) == 8
        @test ash_custom.canopy_saved_fraction > 0.0
    end

    @testset "3. AeolisExt: live marram burial & sediment-transport coupling" begin
        aeo_out = couple_aeolis_dune_simulator()
        @test aeo_out.traits isa Aeolis.MarramTraits
        @test aeo_out.stepped_cell isa Aeolis.MarramCell
        @test aeo_out.aeolis_solution isa Aeolis.AeolisSolution
        @test aeo_out.aeolis_retcode == Aeolis.ReturnCode.Success
        @test aeo_out.aeolis_total_pickup > 0.0
        # Optimal accretion relieves soil-biota pressure & deepens rooted reinforcement layer
        @test aeo_out.optimal_final_shoots > aeo_out.static_final_shoots
        @test aeo_out.static_final_pressure > aeo_out.optimal_final_pressure
        @test aeo_out.optimal_final_rooted_depth_m > aeo_out.static_final_rooted_depth_m
        @test aeo_out.optimal_integrated_resistance_kn_m >
            aeo_out.static_integrated_resistance_kn_m
        @test aeo_out.optimal_integrated_resistance_kn_m ≈
            Aeolis.integrated_shear_resistance(aeo_out.optimal_final_cell, aeo_out.traits)
        @test aeo_out.static_integrated_resistance_kn_m ≈
            Aeolis.integrated_shear_resistance(aeo_out.static_final_cell, aeo_out.traits)

        aeo_custom = couple_aeolis_dune_simulator(
            (;
                optimal_burial_rate = 0.33,
                max_shoot_density = 500.0,
            ); days = 365
        )
        @test aeo_custom.traits.burial_opt ≈ 0.33
        @test aeo_custom.traits.N_max ≈ 500.0
        @test aeo_custom.optimal_final_shoots > 0.0
    end

    @testset "4. PowderyMildewExt: live E. alphitoides ODE coupling" begin
        pm_out = couple_powdery_mildew_simulator()
        @test pm_out.n_seasons == 3
        @test pm_out.baseline_solution isa PowderyMildew.MildewSolution
        @test pm_out.managed_solution isa PowderyMildew.MildewSolution
        @test pm_out.managed_problem isa PowderyMildew.ManagedMildewProblem
        @test pm_out.peak_incidence_managed < pm_out.peak_incidence_baseline
        @test pm_out.peak_infected_area_managed < pm_out.peak_infected_area_baseline
        @test pm_out.severity_reduction_spray > 0.0
        @test pm_out.peak_infected_area_early_flush < pm_out.peak_infected_area_baseline
        @test length(pm_out.winter_inoculum_baseline) == 3
        @test pm_out.spray_cost > 0.0

        pm_custom = couple_powdery_mildew_simulator((; summer_temp_c = 20.0); n_seasons = 2)
        @test pm_custom.n_seasons == 2
        @test pm_custom.severity_reduction_spray > 0.0
    end

    @testset "5. ChytridiomycosisExt: live Bsal & probiotic ODE coupling" begin
        ch_out = couple_chytrid_simulator()
        @test ch_out.schmidt_parameters isa Chytridiomycosis.SchmidtParameters
        @test ch_out.larval_stage isa Chytridiomycosis.BsalLarvalStage
        @test ch_out.treatment isa Chytridiomycosis.MicrobiomeTreatment
        @test ch_out.bsal_r0_staged >= ch_out.bsal_r0_adult > 1.0
        @test ch_out.microbiome_r0 > 1.0
        @test 0.0 < ch_out.microbiome_equilibrium_coverage < 1.0
        @test ch_out.effective_r0_treated < ch_out.bsal_r0_adult
        @test ch_out.both_treated_min_adults > ch_out.untreated_min_adults
        @test ch_out.both_treated_final_adults > ch_out.untreated_final_adults
        @test ch_out.averted_decline_both > 0.0

        ch_custom = couple_chytrid_simulator((; probiotic_efficacy = 0.8); horizon_years = 6.0)
        @test ch_custom.averted_decline_both > 0.0
    end

    @testset "6. QTLSimExt: live IBM genetics, GEBV, MK pairing & coupled PVA" begin
        # Directly couple live QTLSim onto live Case 13 CaseStudyResult
        qtl_charr = couple_qtlsim_genetics(
            charr_res; pva_horizon = 14, pva_reps = 12,
            seed = 2026
        )
        @test qtl_charr.genomic_model isa QTLSim.GenomicModel
        @test qtl_charr.minimum_kinship_pairing isa QTLSim.MinimumKinshipPairing
        @test isfinite(qtl_charr.genomic_prediction_accuracy)
        @test qtl_charr.genomic_prediction_accuracy > 0.0
        @test qtl_charr.n_selected_pairs > 0
        @test qtl_charr.mean_pair_kinship <= qtl_charr.random_expected_kinship + 1.0e-12
        @test qtl_charr.inbreeding_avoidance >= -1.0e-12
        @test 0.0 <= qtl_charr.baseline_extinction_prob <= 1.0
        @test 0.0 <= qtl_charr.rescued_extinction_prob <= 1.0
        @test isfinite(qtl_charr.inbreeding_reduction)

        # Fallback scenario dict/NamedTuple
        qtl_fb = couple_qtlsim_genetics(
            (; heritability = 0.35); pop_size = 40,
            n_generations = 8, pva_horizon = 12, pva_reps = 10,
            seed = 101
        )
        @test qtl_fb.n_selected_pairs > 0
        @test isfinite(qtl_fb.genomic_prediction_accuracy)
    end

    @testset "7. Wave 7 core audit functions co-load cleanly with all 6 optional extensions" begin
        m11 = case_meta_transfer_audit(:futuremoss_peatlands)
        @test m11.prediction_interval_width > m11.ci_width

        ca14 = case_causal_trial_audit(gov_res)
        @test ca14.by_design[:rct].blackwell_deficiency == 0.0
        @test ca14.best_enbs > 0.0

        b13 = case_breeding_design_audit(charr_res)
        @test b13.broodstock_split.feasible
        @test b13.cumulative_captive_gain > b13.cumulative_wild_gain > 0.0

        s11 = case_sensitivity_vs_voi_audit(moss_res)
        @test s11.has_priority_inversion
        s16 = case_sensitivity_vs_voi_audit(syn_res)
        @test s16.has_priority_inversion
    end
end
