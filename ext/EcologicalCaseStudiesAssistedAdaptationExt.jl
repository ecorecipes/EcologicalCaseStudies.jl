module EcologicalCaseStudiesAssistedAdaptationExt

using AssistedAdaptationDesign: AssistedAdaptationDesign
using EcologicalCaseStudies: EcologicalCaseStudies, CaseStudyResult,
    aquaadapt_charr_scenario, case_study_spec, futuremoss_peatlands_scenario

function EcologicalCaseStudies.case_breeding_design_audit(
        case_id::Symbol = :aquaadapt_charr;
        n_generations::Int = 10,
        truncation_fraction::Real = 0.2,
        min_ne_ratio::Real = 0.5
    )
    case_study_spec(case_id) # validates case_id

    if case_id === :aquaadapt_charr
        scen = aquaadapt_charr_scenario()
        # 2-trait salmonid quantitative-genetic architecture:
        #   trait 1 = thermal CTmax tolerance, trait 2 = wild juvenile survival
        #   negative genetic correlation captures hatchery domestication trade-off
        h2_lab = scen.h2_proxy
        h2_wild = scen.h2_wild
        G_mat = Float64[
            h2_lab -0.06;
            -0.06 0.22
        ]
        P_mat = Float64[
            1.0 -0.04;
            -0.04 1.0
        ]
        prog_bulmer = AssistedAdaptationDesign.SelectionProgramme(
            G_mat, P_mat;
            trait_names = [:thermal_ctmax, :wild_juvenile_survival],
            economic_weights = [1.0, 0.35],
            truncation_fraction = truncation_fraction,
            n_generations = n_generations,
            ne = scen.donor_ne,
            ploidy = 2,
            bulmer = true,
            r_G_wild = 0.65,
            wild_h2_ratio = clamp(h2_wild / max(h2_lab, 1.0e-3), 0.1, 1.0),
            target_traits = [1]
        )
        prog_no_bulmer = AssistedAdaptationDesign.SelectionProgramme(
            G_mat, P_mat;
            trait_names = [:thermal_ctmax, :wild_juvenile_survival],
            economic_weights = [1.0, 0.35],
            truncation_fraction = truncation_fraction,
            n_generations = n_generations,
            ne = scen.donor_ne,
            ploidy = 2,
            bulmer = false,
            r_G_wild = 0.65,
            wild_h2_ratio = clamp(h2_wild / max(h2_lab, 1.0e-3), 0.1, 1.0),
            target_traits = [1]
        )
        traj_bulmer = AssistedAdaptationDesign.simulate_selection_response(prog_bulmer)
        traj_no_bulmer = AssistedAdaptationDesign.simulate_selection_response(prog_no_bulmer)

        # Split-loch wild refuge + supportive-breeding stocking optimisation under Ryman-Laikre guardrail
        gain_fn = x_eff -> 1.0 - exp(-2.4 * x_eff) - 0.18 * x_eff^2
        split_opt = AssistedAdaptationDesign.optimal_broodstock_split(
            scen.wild_ne, scen.donor_ne, gain_fn;
            min_ne_ratio = min_ne_ratio,
            refuge_fractions = 0.0:0.1:0.7,
            stocking_grid = 0.0:0.02:1.0
        )

        cum_captive = traj_bulmer.mean_phenotype[end, 1]
        cum_wild = traj_bulmer.cumulative_wild_response[end, 1]
        cum_no_bulmer = traj_no_bulmer.mean_phenotype[end, 1]
        return (;
            case_id,
            programme = prog_bulmer,
            trajectory = traj_bulmer,
            trajectory_no_bulmer = traj_no_bulmer,
            broodstock_split = split_opt,
            cumulative_captive_gain = cum_captive,
            cumulative_wild_gain = cum_wild,
            gxe_retention_ratio = cum_captive > 0.0 ? cum_wild / cum_captive : 0.0,
            bulmer_erosion_fraction = cum_no_bulmer > 0.0 ?
                1.0 - cum_captive / cum_no_bulmer : 0.0,
            final_variance_retention = traj_bulmer.variance_retention[end],
            optimal_refuge_fraction = split_opt.optimal_refuge_fraction,
            optimal_stocking_fraction = split_opt.optimal_stocking_fraction,
            combined_ne = split_opt.combined_ne,
            ne_ratio = split_opt.ne_ratio,
        )
    elseif case_id === :futuremoss_peatlands
        sc = futuremoss_peatlands_scenario()
        # Haploid Sphagnum gametophyte selective breeding (ploidy = 1):
        #   trait 1 = drought tolerance (within-species h^2), trait 2 = peatland carpet growth
        G_mat = Float64[
            sc.h2_mid -0.04;
            -0.04 0.24
        ]
        P_mat = Float64[
            1.0 -0.03;
            -0.03 1.0
        ]
        prog_bulmer = AssistedAdaptationDesign.SelectionProgramme(
            G_mat, P_mat;
            trait_names = [:drought_tolerance, :carpet_growth],
            economic_weights = [1.0, 0.25],
            truncation_fraction = truncation_fraction,
            n_generations = n_generations,
            ne = 40.0,
            ploidy = 1,
            bulmer = true,
            r_G_wild = 0.6,
            wild_h2_ratio = 0.85,
            target_traits = [1]
        )
        prog_no_bulmer = AssistedAdaptationDesign.SelectionProgramme(
            G_mat, P_mat;
            trait_names = [:drought_tolerance, :carpet_growth],
            economic_weights = [1.0, 0.25],
            truncation_fraction = truncation_fraction,
            n_generations = n_generations,
            ne = 40.0,
            ploidy = 1,
            bulmer = false,
            r_G_wild = 0.6,
            wild_h2_ratio = 0.85,
            target_traits = [1]
        )
        traj_bulmer = AssistedAdaptationDesign.simulate_selection_response(prog_bulmer)
        traj_no_bulmer = AssistedAdaptationDesign.simulate_selection_response(prog_no_bulmer)

        gain_fn = x_eff -> 1.0 - exp(-2.2 * x_eff) - 0.15 * x_eff^2
        split_opt = AssistedAdaptationDesign.optimal_broodstock_split(
            400.0, 40.0, gain_fn;
            min_ne_ratio = min_ne_ratio,
            refuge_fractions = 0.0:0.1:0.7,
            stocking_grid = 0.0:0.02:1.0
        )

        cum_captive = traj_bulmer.mean_phenotype[end, 1]
        cum_wild = traj_bulmer.cumulative_wild_response[end, 1]
        cum_no_bulmer = traj_no_bulmer.mean_phenotype[end, 1]
        return (;
            case_id,
            programme = prog_bulmer,
            trajectory = traj_bulmer,
            trajectory_no_bulmer = traj_no_bulmer,
            broodstock_split = split_opt,
            cumulative_captive_gain = cum_captive,
            cumulative_wild_gain = cum_wild,
            gxe_retention_ratio = cum_captive > 0.0 ? cum_wild / cum_captive : 0.0,
            bulmer_erosion_fraction = cum_no_bulmer > 0.0 ?
                1.0 - cum_captive / cum_no_bulmer : 0.0,
            final_variance_retention = traj_bulmer.variance_retention[end],
            optimal_refuge_fraction = split_opt.optimal_refuge_fraction,
            optimal_stocking_fraction = split_opt.optimal_stocking_fraction,
            combined_ne = split_opt.combined_ne,
            ne_ratio = split_opt.ne_ratio,
        )
    else
        G_mat = Float64[0.3 -0.05; -0.05 0.2]
        P_mat = Float64[1.0 -0.03; -0.03 1.0]
        prog = AssistedAdaptationDesign.SelectionProgramme(
            G_mat, P_mat;
            trait_names = [:adaptive_trait, :background_fitness],
            economic_weights = [1.0, 0.3],
            truncation_fraction = truncation_fraction,
            n_generations = n_generations,
            ne = 50.0,
            bulmer = true,
            r_G_wild = 0.7,
            wild_h2_ratio = 0.8,
            target_traits = [1]
        )
        traj = AssistedAdaptationDesign.simulate_selection_response(prog)
        split_opt = AssistedAdaptationDesign.optimal_broodstock_split(
            200.0, 40.0, x_eff -> 1.0 - exp(-2.0 * x_eff);
            min_ne_ratio = min_ne_ratio,
            refuge_fractions = 0.0:0.1:0.7,
            stocking_grid = 0.0:0.02:1.0
        )
        cum_captive = traj.mean_phenotype[end, 1]
        cum_wild = traj.cumulative_wild_response[end, 1]
        return (;
            case_id,
            programme = prog,
            trajectory = traj,
            trajectory_no_bulmer = nothing,
            broodstock_split = split_opt,
            cumulative_captive_gain = cum_captive,
            cumulative_wild_gain = cum_wild,
            gxe_retention_ratio = cum_captive > 0.0 ? cum_wild / cum_captive : 0.0,
            bulmer_erosion_fraction = 0.0,
            final_variance_retention = traj.variance_retention[end],
            optimal_refuge_fraction = split_opt.optimal_refuge_fraction,
            optimal_stocking_fraction = split_opt.optimal_stocking_fraction,
            combined_ne = split_opt.combined_ne,
            ne_ratio = split_opt.ne_ratio,
        )
    end
end

function EcologicalCaseStudies.case_breeding_design_audit(result::CaseStudyResult; kwargs...)
    return EcologicalCaseStudies.case_breeding_design_audit(result.spec.id; kwargs...)
end

end # module EcologicalCaseStudiesAssistedAdaptationExt
