# Built-in Wave 7 Cross-Case Audit Helpers
#
# Promoted from weak-dependency extensions into pure-MIT core in v0.3.0 alongside
# `EcologicalMetaAnalysis.jl`, `EcologicalCausalInference.jl`,
# `AssistedAdaptationDesign.jl`, and `EcologicalSensitivity.jl`, preserving full
# API backwards compatibility for v0.2.0 callers.

function _synthetic_site_panel(val::Float64, lo::Float64, hi::Float64)
    half_lo = max(1.0e-3, val - lo)
    half_hi = max(1.0e-3, hi - val)
    span = max(1.0e-3, hi - lo)
    yi = Float64[
        lo + 0.15 * half_lo,
        val - 0.45 * half_lo,
        val - 0.12 * half_lo,
        val + 0.05 * half_hi,
        val + 0.35 * half_hi,
        hi - 0.15 * half_hi,
    ]
    se_base = max(1.0e-3, 0.14 * span)
    vi = Float64[
        (1.15 * se_base)^2,
        (0.95 * se_base)^2,
        (0.85 * se_base)^2,
        (0.9 * se_base)^2,
        (1.05 * se_base)^2,
        (1.2 * se_base)^2,
    ]
    return yi, vi
end

function _find_spec_param(spec::CaseStudySpec, name::Symbol)::LiteratureParameter
    for p in spec.parameters
        p.name === name && return p
    end
    throw(ArgumentError("parameter :$name not found in case study :$(spec.id)"))
end

"""
    case_meta_transfer_audit(case_id::Symbol = :futuremoss_peatlands; kwargs...)
    case_meta_transfer_audit(result::CaseStudyResult; kwargs...)

Audit site-level random-effects prediction intervals, cross-taxon proxy transfer envelopes,
and Ioannidis Positive Predictive Value (`ioannidis_ppv`) on verified case-study parameters
via `EcologicalMetaAnalysis.jl` (notably Case 11, Case 14, and Case 16).
"""
function case_meta_transfer_audit(
        case_id::Symbol = :futuremoss_peatlands;
        method::Symbol = :REML,
        level::Real = 0.95,
        pre_study_odds::Real = 0.5
    )
    spec = case_study_spec(case_id)

    if case_id === :futuremoss_peatlands
        p = _find_spec_param(spec, :wtd_ghg_slope_per_10cm)
        yi, vi = _synthetic_site_panel(p.value, p.lower, p.upper)
        labels = [
            "FlowCountry_flux", "Pennines_flux", "Wales_blanket",
            "Boreal_raised", "Lowland_fen", "Atlantic_bog",
        ]
        meta = EcologicalMetaAnalysis.fit_meta_analysis(
            yi, vi;
            method = method,
            hksj = true,
            level = level,
            study_labels = labels
        )
        pi_site = EcologicalMetaAnalysis.prediction_interval(
            meta; level = level, method = :hts
        )
        transfer = EcologicalMetaAnalysis.apply_proxy_transfer(
            meta, -0.45, 0.25;
            variance_inflation = 1.25,
            source_taxon = "temperate/boreal managed peatlands",
            target_taxon = "UK degraded upland blanket bogs",
            level = level,
            notes = "Directional drawdown and drought-heterogeneity transfer adjustment (Evans2021)"
        )
        lit_param = EcologicalMetaAnalysis.to_literature_parameter(
            transfer,
            :wtd_ghg_slope_uk_transfer,
            p.label,
            p.units,
            p.citation_keys,
            p.source_system
        )
        ppv_underpowered = EcologicalMetaAnalysis.ioannidis_ppv(
            pre_study_odds, 0.25, 0.05, 0.3
        )
        ppv_preregistered = EcologicalMetaAnalysis.ioannidis_ppv(
            pre_study_odds, 0.8, 0.05, 0.1
        )
        return (;
            case_id,
            parameter_name = p.name,
            meta_analysis = meta,
            prediction_interval = pi_site,
            proxy_transfer = transfer,
            transferred_parameter = lit_param,
            ci_width = meta.ci_upper - meta.ci_lower,
            prediction_interval_width = pi_site.upper - pi_site.lower,
            transfer_envelope_width = transfer.interval_upper - transfer.interval_lower,
            ioannidis_ppv_underpowered = ppv_underpowered,
            ioannidis_ppv_preregistered = ppv_preregistered,
        )
    elseif case_id === :portfolio_governance
        p = _find_spec_param(spec, :baci_vs_ci_accuracy_ratio)
        power_proxy = parameter_value(spec, :underpowered_study_median_power_proxy)
        alpha = parameter_value(spec, :baseline_type1_alpha)
        bias_u = parameter_value(spec, :ioannidis_bias_u_proxy)
        yi, vi = _synthetic_site_panel(p.value, p.lower, p.upper)
        labels = [
            "Christie_terrestrial", "Christie_freshwater", "Christie_marine",
            "Rassweiler_kelp", "UK_woodland_trial", "UK_wetland_trial",
        ]
        meta = EcologicalMetaAnalysis.fit_meta_analysis(
            yi, vi;
            method = method,
            hksj = true,
            level = level,
            study_labels = labels
        )
        pi_site = EcologicalMetaAnalysis.prediction_interval(
            meta; level = level, method = :hts
        )
        transfer = EcologicalMetaAnalysis.apply_proxy_transfer(
            meta, -0.6, 0.3;
            variance_inflation = 1.3,
            source_taxon = "published biodiversity monitoring trials (Christie2019)",
            target_taxon = "ARIA multi-scale accelerated-adaptation field trials",
            level = level,
            notes = "Autocorrelation and lab-to-field external-validity inflation (Rassweiler2021)"
        )
        lit_param = EcologicalMetaAnalysis.to_literature_parameter(
            transfer,
            :baci_vs_ci_aria_transfer,
            p.label,
            p.units,
            p.citation_keys,
            p.source_system
        )
        ppv_underpowered = EcologicalMetaAnalysis.ioannidis_ppv(
            pre_study_odds, power_proxy, alpha, bias_u
        )
        ppv_preregistered = EcologicalMetaAnalysis.ioannidis_ppv(
            pre_study_odds, 0.8, alpha, 0.1
        )
        wc = EcologicalMetaAnalysis.winners_curse_shrinkage(0.45, 0.18; alpha = alpha)
        rep_pw = EcologicalMetaAnalysis.replication_power(
            wc.shrunk_estimate, 0.18; tau2 = 0.04, alpha = alpha
        )
        return (;
            case_id,
            parameter_name = p.name,
            meta_analysis = meta,
            prediction_interval = pi_site,
            proxy_transfer = transfer,
            transferred_parameter = lit_param,
            ci_width = meta.ci_upper - meta.ci_lower,
            prediction_interval_width = pi_site.upper - pi_site.lower,
            transfer_envelope_width = transfer.interval_upper - transfer.interval_lower,
            ioannidis_ppv_underpowered = ppv_underpowered,
            ioannidis_ppv_preregistered = ppv_preregistered,
            winners_curse = wc,
            replication_power = rep_pw,
        )
    else
        idx = findfirst(
            p -> (p.grade === :meta_analysis || p.grade === :proxy_taxon) && p.upper > p.lower,
            spec.parameters
        )
        idx === nothing && (idx = findfirst(p -> p.upper > p.lower, spec.parameters))
        idx === nothing &&
            throw(ArgumentError("case study :$case_id has no parameter with positive interval width"))
        p = spec.parameters[idx]
        yi, vi = _synthetic_site_panel(p.value, p.lower, p.upper)
        meta = EcologicalMetaAnalysis.fit_meta_analysis(
            yi, vi; method = method, hksj = true, level = level
        )
        pi_site = EcologicalMetaAnalysis.prediction_interval(
            meta; level = level, method = :hts
        )
        span = p.upper - p.lower
        transfer = EcologicalMetaAnalysis.apply_proxy_transfer(
            meta, -0.1 * span, 0.1 * span;
            variance_inflation = 1.2,
            source_taxon = p.source_system,
            target_taxon = spec.system,
            level = level
        )
        cites = isempty(p.citation_keys) ? spec.key_citations[1:1] : p.citation_keys
        lit_param = EcologicalMetaAnalysis.to_literature_parameter(
            transfer,
            Symbol(p.name, :_transfer),
            p.label,
            p.units,
            cites,
            p.source_system
        )
        ppv_underpowered = EcologicalMetaAnalysis.ioannidis_ppv(
            pre_study_odds, 0.25, 0.05, 0.3
        )
        ppv_preregistered = EcologicalMetaAnalysis.ioannidis_ppv(
            pre_study_odds, 0.8, 0.05, 0.1
        )
        return (;
            case_id,
            parameter_name = p.name,
            meta_analysis = meta,
            prediction_interval = pi_site,
            proxy_transfer = transfer,
            transferred_parameter = lit_param,
            ci_width = meta.ci_upper - meta.ci_lower,
            prediction_interval_width = pi_site.upper - pi_site.lower,
            transfer_envelope_width = transfer.interval_upper - transfer.interval_lower,
            ioannidis_ppv_underpowered = ppv_underpowered,
            ioannidis_ppv_preregistered = ppv_preregistered,
        )
    end
end

function case_meta_transfer_audit(result::CaseStudyResult; kwargs...)
    return case_meta_transfer_audit(result.spec.id; kwargs...)
end

function _case14_trial_problem()
    trial_actions = Symbol[:deploy_full_scale, :deploy_with_mitigation, :reject_intervention]
    trial_states = Symbol[:effective, :marginal, :harmful]
    Q_trial = Float64[
        80.0 15.0 -95.0;
        62.0 34.0 -22.0;
        0.0 5.0 10.0
    ]
    trial_prior = Float64[0.42, 0.33, 0.25]
    dp = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(trial_actions, trial_states, Q_trial),
        DecisionAnalysis.FiniteBelief(trial_states, trial_prior);
        baseline = :reject_intervention
    )
    state_effects = Float64[0.7, 0.15, -0.6]
    costs = Dict{Symbol, Float64}(
        :ci => 1.8,
        :baci => 3.5,
        :synthetic_control => 3.2,
        :rct => 4.2,
        :mbaci => 4.5,
    )
    return dp, state_effects, costs
end

"""
    case_causal_trial_audit(case_id::Symbol = :portfolio_governance; kwargs...)
    case_causal_trial_audit(result::CaseStudyResult; kwargs...)

Calibrate Control–Impact (`:ci`), BACI (`:baci`), Synthetic Control (`:synthetic_control`),
and Randomised Controlled Trial (`:rct`) designs into `DecisionAnalysis.Experiment` channels
via `EcologicalCausalInference.causal_design_experiment` and evaluate exact `evsi`, `enbs`,
and Blackwell deficiency (notably for Case 14 and Case 16).
"""
function case_causal_trial_audit(
        case_id::Symbol = :portfolio_governance;
        designs::AbstractVector{Symbol} = Symbol[:ci, :baci, :synthetic_control, :rct],
        reference::Symbol = :rct,
        sigma_noise::Real = 0.55,
        n_sites::Int = 10,
        n_pre::Int = 4,
        n_post::Int = 4,
        confounding_bias::Real = 0.4,
        confounding_sd::Real = 0.85,
        bins::Int = 25,
        optimizer = HiGHS.Optimizer
    )
    case_study_spec(case_id)
    dp, state_effects, costs = _case14_trial_problem()
    states = DecisionAnalysis.state_labels(dp)

    experiments = Dict{Symbol, DecisionAnalysis.Experiment}()
    for d in designs
        experiments[d] = EcologicalCausalInference.causal_design_experiment(
            d, state_effects;
            states = states,
            sigma_noise = sigma_noise,
            n_sites = n_sites,
            n_pre = n_pre,
            n_post = n_post,
            confounding_bias = confounding_bias,
            confounding_sd = confounding_sd,
            bins = bins,
            cost = get(costs, d, 0.0)
        )
    end

    voi_table = EcologicalCausalInference.compare_causal_designs_voi(
        dp, designs, state_effects;
        costs = costs,
        reference = reference,
        sigma_noise = sigma_noise,
        n_sites = n_sites,
        n_pre = n_pre,
        n_post = n_post,
        confounding_bias = confounding_bias,
        confounding_sd = confounding_sd,
        bins = bins,
        optimizer = optimizer
    )

    by_design = Dict(r.design => r for r in voi_table.rows)
    best_enbs_row = voi_table.rows[argmax([r.enbs for r in voi_table.rows])]

    return (;
        case_id,
        decision_problem = dp,
        state_effects,
        reference,
        experiments,
        voi_table,
        by_design,
        evpi = voi_table.evpi,
        best_enbs_design = best_enbs_row.design,
        best_enbs = best_enbs_row.enbs,
    )
end

function case_causal_trial_audit(result::CaseStudyResult; kwargs...)
    return case_causal_trial_audit(result.spec.id; kwargs...)
end

"""
    case_breeding_design_audit(case_id::Symbol = :aquaadapt_charr; kwargs...)
    case_breeding_design_audit(result::CaseStudyResult; kwargs...)

Link conservation-breeding case studies (notably Case 13 AquaAdapt, Case 11 FutureMoss,
and Case 16) to multi-generation `AssistedAdaptationDesign.SelectionProgramme` dynamics
(with Bulmer variance erosion and Falconer ``G \\times E`` captive-to-wild attenuation) and
Ryman–Laikre `optimal_broodstock_split` refuge optimisation.
"""
function case_breeding_design_audit(
        case_id::Symbol = :aquaadapt_charr;
        n_generations::Int = 10,
        truncation_fraction::Real = 0.2,
        min_ne_ratio::Real = 0.5
    )
    case_study_spec(case_id)

    if case_id === :aquaadapt_charr
        scen = aquaadapt_charr_scenario()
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

function case_breeding_design_audit(result::CaseStudyResult; kwargs...)
    return case_breeding_design_audit(result.spec.id; kwargs...)
end

function _audit_from_mc2d(
        case_id::Symbol,
        em;
        rank_by::Symbol = :abs_spearman,
        shapley_method::Symbol = :knn,
        seed::Integer = 2026
    )
    sb = em.sample_belief
    if case_id === :futuremoss_peatlands
        u_samples = (;
            h2_drought = sb.draws.h2_drought,
            plug_survival = sb.draws.plug_survival,
            crossing_feas = sb.draws.crossing_feas,
        )
        y_focal = sb.draws.u_wild_plugs
        focal_output = :u_wild_plugs
        v_inputs = Symbol[:summer_drought, :wtd_drawdown]
        u_inputs = Symbol[:h2_drought, :plug_survival, :crossing_feas]
    elseif case_id === :aquaadapt_charr
        u_samples = (;
            h2_wild = sb.draws.h2_wild,
            f2_outbreeding = sb.draws.f2_outbreeding,
            surrogate_fry_survival = sb.draws.surrogate_fry_survival,
        )
        y_focal = sb.draws.u_single_loch
        focal_output = :u_single_loch
        v_inputs = Symbol[:summer_warm, :hypoxia]
        u_inputs = Symbol[:h2_wild, :f2_outbreeding, :surrogate_fry_survival]
    else
        throw(
            ArgumentError(
                "case_sensitivity_vs_voi_audit supports :futuremoss_peatlands and :aquaadapt_charr (cases with mc2d stages); got :$case_id"
            )
        )
    end

    comparison = EcologicalSensitivity.compare_sensitivity_vs_voi(
        em.dp_sub,
        u_samples,
        y_focal;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = rank_by,
        shapley_method = shapley_method,
        rng = Random.Xoshiro(UInt64(seed))
    )
    mc2d_sens = EcologicalSensitivity.mc2d_sensitivity(
        em.mc_model,
        focal_output;
        v_inputs = v_inputs,
        u_inputs = u_inputs,
        method = :prcc,
        rng = Random.Xoshiro(UInt64(seed) + 1)
    )

    return (;
        case_id,
        focal_output,
        comparison,
        mc2d_sensitivity = mc2d_sens,
        evpi = comparison.evpi,
        has_priority_inversion = comparison.has_priority_inversion,
        n_inversions = length(comparison.priority_inversions),
        kendall_tau = comparison.kendall_tau,
        v_variance_share = mc2d_sens.v_variance_share,
        u_variance_share = mc2d_sens.u_variance_share,
    )
end

"""
    case_sensitivity_vs_voi_audit(case_id::Symbol = :futuremoss_peatlands; kwargs...)
    case_sensitivity_vs_voi_audit(result::CaseStudyResult; kwargs...)

Run `EcologicalSensitivity.compare_sensitivity_vs_voi` and second-order `mc2d_sensitivity`
on Case 11 / Case 13 two-dimensional Monte Carlo outputs (or Case 16's sensitivity stage)
to expose variance-sensitivity versus Value-of-Information priority inversions.
"""
function case_sensitivity_vs_voi_audit(
        result::CaseStudyResult;
        rank_by::Symbol = :abs_spearman,
        shapley_method::Symbol = :knn,
        seed::Integer = 2026
    )
    if result.spec.id === :causal_meta_voi_synthesis && hasproperty(result.stages, :sensitivity)
        s = result.stages.sensitivity
        return (;
            case_id = result.spec.id,
            focal_output = :u_kpi_scaleup,
            comparison = s.sensitivity_vs_voi,
            mc2d_sensitivity = s.mc2d_sensitivity,
            evpi = s.sensitivity_vs_voi.evpi,
            has_priority_inversion = s.sensitivity_vs_voi.has_priority_inversion,
            n_inversions = length(s.sensitivity_vs_voi.priority_inversions),
            kendall_tau = s.sensitivity_vs_voi.kendall_tau,
            v_variance_share = s.mc2d_sensitivity.v_variance_share,
            u_variance_share = s.mc2d_sensitivity.u_variance_share,
        )
    end
    hasproperty(result.stages, :elicitation_mc2d) ||
        throw(
        ArgumentError(
            "case study :$(result.spec.id) does not expose stages.elicitation_mc2d; pass :futuremoss_peatlands, :aquaadapt_charr, or :causal_meta_voi_synthesis"
        )
    )
    return _audit_from_mc2d(
        result.spec.id,
        result.stages.elicitation_mc2d;
        rank_by = rank_by,
        shapley_method = shapley_method,
        seed = seed
    )
end

function case_sensitivity_vs_voi_audit(
        case_id::Symbol = :futuremoss_peatlands;
        seed::Integer = 2026,
        rank_by::Symbol = :abs_spearman,
        shapley_method::Symbol = :knn
    )
    res = if case_id === :futuremoss_peatlands
        run_futuremoss_peatlands(; seed = seed)
    elseif case_id === :aquaadapt_charr
        run_aquaadapt_charr(; seed = seed, n_pva_reps = 40, n_rescue_reps = 40)
    elseif case_id === :causal_meta_voi_synthesis
        run_causal_meta_voi_synthesis(; seed = seed)
    else
        throw(
            ArgumentError(
                "case_sensitivity_vs_voi_audit supports :futuremoss_peatlands, :aquaadapt_charr, and :causal_meta_voi_synthesis; got :$case_id"
            )
        )
    end
    return case_sensitivity_vs_voi_audit(
        res;
        rank_by = rank_by,
        shapley_method = shapley_method,
        seed = seed
    )
end
