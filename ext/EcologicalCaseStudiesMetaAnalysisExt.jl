module EcologicalCaseStudiesMetaAnalysisExt

using EcologicalCaseStudies: EcologicalCaseStudies, CaseStudyResult, case_study_spec,
    parameter_interval, parameter_value
using EcologicalMetaAnalysis: EcologicalMetaAnalysis
using ModelProvenance: LiteratureParameter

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

function _find_param(spec, name::Symbol)::LiteratureParameter
    for p in spec.parameters
        p.name === name && return p
    end
    throw(ArgumentError("parameter :$name not found in case study :$(spec.id)"))
end

function EcologicalCaseStudies.case_meta_transfer_audit(
        case_id::Symbol = :futuremoss_peatlands;
        method::Symbol = :REML,
        level::Real = 0.95,
        pre_study_odds::Real = 0.5
    )
    spec = case_study_spec(case_id)

    if case_id === :futuremoss_peatlands
        p = _find_param(spec, :wtd_ghg_slope_per_10cm)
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
        pi_site = EcologicalMetaAnalysis.prediction_interval(meta; level = level, method = :hts)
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
        ppv_underpowered = EcologicalMetaAnalysis.ioannidis_ppv(pre_study_odds, 0.25, 0.05, 0.3)
        ppv_preregistered = EcologicalMetaAnalysis.ioannidis_ppv(pre_study_odds, 0.8, 0.05, 0.1)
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
        p = _find_param(spec, :baci_vs_ci_accuracy_ratio)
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
        pi_site = EcologicalMetaAnalysis.prediction_interval(meta; level = level, method = :hts)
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
        # General fallback: first :meta_analysis or :proxy_taxon parameter with positive span
        idx = findfirst(
            p -> (p.grade === :meta_analysis || p.grade === :proxy_taxon) && p.upper > p.lower,
            spec.parameters
        )
        idx === nothing && (idx = findfirst(p -> p.upper > p.lower, spec.parameters))
        idx === nothing &&
            throw(ArgumentError("case study :$case_id has no parameter with positive interval width"))
        p = spec.parameters[idx]
        yi, vi = _synthetic_site_panel(p.value, p.lower, p.upper)
        meta = EcologicalMetaAnalysis.fit_meta_analysis(yi, vi; method = method, hksj = true, level = level)
        pi_site = EcologicalMetaAnalysis.prediction_interval(meta; level = level, method = :hts)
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
        ppv_underpowered = EcologicalMetaAnalysis.ioannidis_ppv(pre_study_odds, 0.25, 0.05, 0.3)
        ppv_preregistered = EcologicalMetaAnalysis.ioannidis_ppv(pre_study_odds, 0.8, 0.05, 0.1)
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

function EcologicalCaseStudies.case_meta_transfer_audit(result::CaseStudyResult; kwargs...)
    return EcologicalCaseStudies.case_meta_transfer_audit(result.spec.id; kwargs...)
end

end # module EcologicalCaseStudiesMetaAnalysisExt
