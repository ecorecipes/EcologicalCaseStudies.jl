# Case Study 20: Palau Acropora digitifera Coral Heat Tolerance & Assisted Selection
#
# Published empirical benchmark anchored in Humanes et al. (2022, Proc. R. Soc. B)
# analyzing the 30-day experimental heatwave assay across wild Palau Acropora digitifera
# colonies, where the most heat-tolerant 10% required ~2x higher heat dosage (DHW) to
# bleach than the least-tolerant 10%. Explicitly separates observed assay phenotypic
# tolerance distributions from climate-bleaching delay projections and unmeasured
# heritability, reproductive trade-offs, and assay-to-reef G x E transfer gaps.
# Integrates AssistedAdaptationDesign, EcologicalCausalInference, EcologicalSensitivity,
# DecisionAnalysis, and audit_resilience_side_effects.

const _CASE20_KEY_CITATIONS = String[
    "Humanes2022",
    "Bulmer1971",
    "Falconer1952",
    "KempthorneNordskog1959",
    "RymanLaikre1991",
    "BurgerLynch1995",
    "Frankham2011",
    "Kruuk2004",
    "AitkenWhitlock2013",
    "Christie2012",
    "Christie2019",
    "CinelliHazlett2020",
    "VanderWeeleDing2017",
    "Saltelli2010",
    "StrongOakleyBrennan2014",
    "Canessa2015",
    "Runge2011",
    "Bishop1978",
]

const _CASE20_ACTIONS = Symbol[
    :passive_reef_protection,
    :extreme_top10_donor_propagation,
    :diverse_guardrailed_donor_mix,
    :heritability_pilot_then_propagate,
]

"""
    palau_coral_heat_tolerance_spec() -> CaseStudySpec

Return the literature-backed [`CaseStudySpec`](@ref) for Case Study 20
(`20_palau_coral_heat_tolerance`, category `:published`): wild *Acropora digitifera*
within-population heat tolerance on outer reef slopes of Palau (`Humanes2022`).

Explicitly separates observed 30-day experimental heatwave assay metrics (top-10%
colonies requiring ~2x higher Degree Heating Weeks to bleach than bottom-10% colonies)
from scenario projections of climate-bleaching delay and major unmeasured knowledge gaps:
realized wild narrow-sense heritability, assay-to-reef ``G \\times E`` field transfer,
reproductive/growth trade-offs, and Ryman–Laikre genetic diversity dilution. All 13
[`LiteratureParameter`](@ref) entries and 5 [`KnowledgeGap`](@ref) entries trace to
verified citations in `vignettes/references.bib`.
"""
function palau_coral_heat_tolerance_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :palau_assay_duration_days,
            "Duration of Palau experimental coral heatwave assay",
            30.0, 28.0, 35.0, "days", :empirical,
            ["Humanes2022"],
            "Palau outer-reef Acropora digitifera controlled tank heatwave assay (Humanes2022)",
            "Standardized 30-day ramped experimental heat stress exposing wild coral colony fragments to accumulating Degree Heating Weeks (DHW).";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :palau_top10_vs_bottom10_dhw_ratio,
            "Heat-dosage (DHW) ratio required to bleach top-10% vs. bottom-10% wild colonies",
            2.0, 1.8, 2.3, "dimensionless", :empirical,
            ["Humanes2022"],
            "Palau Acropora digitifera within-population assay tolerance distribution (Humanes2022)",
            "The most heat-tolerant 10% of wild colonies required approximately twice the cumulative heat dosage (DHW) to bleach compared with the least-tolerant 10%.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :palau_bottom10_dhw_threshold,
            "Observed assay bleaching heat dosage for least heat-tolerant 10% of colonies",
            5.4, 4.2, 6.5, "degC-weeks", :empirical,
            ["Humanes2022"],
            "Palau Acropora digitifera 30-day experimental heatwave assay (Humanes2022)",
            "Lower decile of wild phenotypic bleaching thresholds measured in controlled tank assays.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :palau_median_dhw_threshold,
            "Observed median assay bleaching heat dosage across wild colonies",
            8.0, 7.0, 9.2, "degC-weeks", :empirical,
            ["Humanes2022"],
            "Palau Acropora digitifera 30-day experimental heatwave assay (Humanes2022)",
            "Population median cumulative heat exposure required to induce severe bleaching in wild colonies.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :palau_top10_dhw_threshold,
            "Observed assay bleaching heat dosage for most heat-tolerant 10% of colonies",
            10.8, 9.5, 12.5, "degC-weeks", :empirical,
            ["Humanes2022"],
            "Palau Acropora digitifera 30-day experimental heatwave assay (Humanes2022)",
            "Upper decile of wild phenotypic tolerance (~2x the bottom-10% dosage), representing candidate extreme selective-breeding donors.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :palau_assay_phenotypic_sd_dhw,
            "Observed within-population phenotypic SD of DHW bleaching tolerance",
            1.75, 1.3, 2.3, "degC-weeks", :empirical,
            ["Humanes2022"],
            "Palau Acropora digitifera 30-day assay phenotypic dispersion (Humanes2022)",
            "Captures total phenotypic variance combining host genetics, Symbiodiniaceae community, and colony microhabitat history.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :palau_projected_bleaching_delay_yr,
            "Scenario-projected delay in annual severe bleaching if top-decile tolerance is realized",
            15.0, 8.0, 22.0, "yr", :proxy_taxon,
            ["Humanes2022", "BurgerLynch1995"],
            "Scenario projection from Palau CMIP warming pathways conditional on heritable response",
            "Conditional projection (not directly measured in field): depends strongly on climate emissions scenario and realized additive genetic response.";
            uncertainty_axis = :mixed,
            transfer_bias_note = "Scenario bleaching delay vanishes rapidly if realized wild heritability or G x E field transfer is low."
        ),
        LiteratureParameter(
            :palau_wild_donor_pool_ne,
            "Local wild Acropora digitifera effective population size (N_e)",
            240.0, 120.0, 400.0, "colonies", :proxy_taxon,
            ["Humanes2022", "RymanLaikre1991", "Frankham2011"],
            "Reef-scale broadcast-spawning coral effective population size proxy",
            "Baseline wild genetic reservoir buffering against Ryman-Laikre supportive-breeding dilution.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :palau_top10_broodstock_ne,
            "Effective size of narrow top-10% selected coral broodstock cohort (N_ec)",
            18.0, 10.0, 35.0, "colonies", :empirical,
            ["Humanes2022", "RymanLaikre1991", "Christie2012"],
            "Intense top-decile donor truncation in coral assisted-breeding designs",
            "Restricting outplant propagation strictly to the top 10% of assayed colonies narrows broodstock N_ec and elevates Ryman-Laikre erosion risk.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :palau_coral_heat_h2_gap,
            "Realized wild narrow-sense heritability (h^2) of A. digitifera heat tolerance",
            0.28, 0.05, 0.55, "dimensionless", :knowledge_gap,
            ["Humanes2022", "Kruuk2004", "Bulmer1971"],
            "Unmeasured host additive heritability in wild Palau A. digitifera populations",
            "Assay phenotypic differences conflate host genetics, symbiont strains, and acclimation; Humanes2022 explicitly highlight heritability as an open requirement.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :palau_assay_to_reef_gxe_corr,
            "Genetic correlation (r_G) between 30-day tank heatwave assay and natural reef survival",
            0.58, 0.2, 0.85, "dimensionless", :knowledge_gap,
            ["Humanes2022", "Falconer1952", "AitkenWhitlock2013"],
            "Unmeasured assay-to-reef G x E field-transfer correlation",
            "Tank assays isolate thermal dosage over 30 days, whereas natural reef heatwaves co-occur with UV irradiance, storms, and disease.";
            uncertainty_axis = :epistemic,
            transfer_bias_note = "Low r_G sharply attenuates correlated field response even under high tank selection intensity."
        ),
        LiteratureParameter(
            :palau_tolerance_fecundity_tradeoff,
            "Genetic correlation between acute heat tolerance and coral reproductive fecundity/growth",
            -0.22, -0.5, 0.05, "dimensionless", :knowledge_gap,
            ["Humanes2022", "KempthorneNordskog1959"],
            "Unmeasured life-history trade-off under intense thermal truncation selection",
            "Negative genetic covariance with fecundity, calcification, or disease resistance can undermine net reef persistence unless constrained via restricted indices.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :palau_climate_dhw_trend_decade,
            "Projected reef thermal stress intensification rate across SSP2-4.5 to SSP5-8.5",
            2.2, 1.2, 3.6, "degC-weeks decade^-1", :meta_analysis,
            ["Humanes2022", "BurgerLynch1995"],
            "Downscaled tropical Pacific CMIP climate projections for Palau outer reefs",
            "Sets the pace of background warming against which assisted heat-tolerance gain buys finite adaptive time.";
            uncertainty_axis = :aleatory
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_coral_realized_heritability,
            :palau_coral_heat_h2_gap,
            "Realized narrow-sense host heritability (h^2) of heat tolerance in Palau Acropora digitifera has not yet been resolved independently of Symbiodiniaceae and microhabitat history.",
            "If phenotypic variation in the 30-day assay is largely non-heritable or plastic, intensive selective propagation yields little multi-generational warming delay.",
            "Modelled via AssistedAdaptationDesign SelectionProgramme (Bulmer erosion) and DecisionAnalysis EVPPI on heritability states.",
            "Multi-family reciprocal larval crosses of high- and low-tolerance Palau colonies reared in common-garden nurseries and assayed at sexual maturity.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 3.0
        ),
        KnowledgeGap(
            :gap_assay_to_field_transport,
            :palau_assay_to_reef_gxe_corr,
            "External validity and G x E genetic correlation between 30-day acute tank heatwave assays and multi-month natural bleaching mortality on wild Palau reefs.",
            "Weak assay-to-field transport causes tank-selected donors to underperform during real marine heatwaves while incurring propagation and genetic-diversity costs.",
            "Modelled via AssistedAdaptationDesign r_G_wild decay, EcologicalCausalInference MBACI outplant validation & trial VOI, and DecisionAnalysis EVPPI.",
            "Replicated outplanting of assayed parent genotypes and offspring across outer-reef thermal gradients monitored through natural marine heatwaves.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 3.4
        ),
        KnowledgeGap(
            :gap_reproductive_growth_tradeoffs,
            :palau_tolerance_fecundity_tradeoff,
            "Magnitude of antagonistic genetic correlations between acute heat tolerance and coral calcification, gamete fecundity, and disease susceptibility.",
            "Unrestricted top-10% selection can drive correlated decline in reproductive output and structural reef accretion unless constrained by a restricted index.",
            "Modelled via AssistedAdaptationDesign Kempthorne-Nordskog restricted_traits index and ResilienceSideEffectAudit fecundity persistence guardrail.",
            "Multi-trait quantitative genetic tracking of spawning fecundity, linear extension, and white-syndrome prevalence in heat-selected vs. control cohorts.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.6
        ),
        KnowledgeGap(
            :gap_top10_genetic_bottleneck,
            :palau_top10_broodstock_ne,
            "Long-term Ryman-Laikre effective population size dilution when outplanting progeny from a narrow top-10% donor subset onto wild reefs.",
            "Extreme broodstock narrowing sacrifices standing genetic variation needed for disease resistance and non-thermal stressors.",
            "Modelled via AssistedAdaptationDesign optimal_broodstock_split refuge optimization and reef_genetic_diversity_ne chance guardrail.",
            "Genomic parentage and N_e monitoring of supplemented reef plots compared against paired un-supplemented wild refuge sectors.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.2
        ),
        KnowledgeGap(
            :gap_climate_emissions_pathway,
            :palau_climate_dhw_trend_decade,
            "Dependence of coral bleaching-delay projections on global greenhouse-gas emissions trajectories beyond local reef management control.",
            "Background warming dominates total reef outcome variance across all interventions yet has low local Value of Information compared with heritability and G x E transfer.",
            "Modelled via EcologicalSensitivity Sobol/PRCC vs. compare_sensitivity_vs_voi priority-inversion diagnostics.",
            "Coupling local assisted-adaptation decision triggers to regional downscaled DHW trajectories and global mitigation milestones.",
            :medium;
            gap_class = :governance_value_frame,
            uncertainty_axis = :mixed,
            estimated_study_cost = 1.2
        ),
    ]

    return CaseStudySpec(
        :palau_coral_heat_tolerance,
        "20_palau_coral_heat_tolerance",
        "Palau Acropora digitifera Coral Heat Tolerance & Assisted Selection",
        "Wild reef-building coral (Acropora digitifera) populations facing marine heatwaves, comparing passive reef protection against selective donor propagation and heritability pilots.",
        "Outer reef slopes of Palau, Western Pacific (Micronesia).",
        String["Published Empirical Benchmark — Wild within-population coral heat tolerance assay & assisted-evolution uncertainty (Humanes et al. 2022)"],
        Symbol[
            :AssistedAdaptationDesign,
            :EcologicalCausalInference,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :HiGHS,
        ],
        Symbol[:CategoricalEcology],
        params,
        gaps,
        copy(_CASE20_KEY_CITATIONS),
        "Evaluates the Palau Acropora digitifera 30-day experimental heatwave assay (Humanes et al. 2022), explicitly separating observed phenotypic tolerance (~2x DHW ratio between top-10% and bottom-10% colonies) from scenario bleaching-delay projections and unmeasured heritability, G x E field transfer, and fecundity trade-offs across AssistedAdaptationDesign (Bulmer erosion, Kempthorne-Nordskog restricted index, optimal_broodstock_split), EcologicalCausalInference outplant trial VOI, EcologicalSensitivity sensitivity-vs-VOI priority inversion, and DecisionAnalysis + ResilienceSideEffectAudit.",
        :published
    )
end

"""
    palau_coral_heat_tolerance_scenario(; heat_h2=nothing,
                                        gxe_field_corr=nothing,
                                        fecundity_tradeoff=nothing,
                                        climate_dhw_trend_decade=nothing,
                                        n_generations=5) -> NamedTuple

Build a validated parameter configuration for Case Study 20
(`:palau_coral_heat_tolerance`), defaulting to [`palau_coral_heat_tolerance_spec`](@ref)
while allowing overrides of unmeasured heritability, assay-to-reef ``G \\times E``
correlation, tolerance–fecundity trade-off, climate warming pace, and selection horizon.
"""
function palau_coral_heat_tolerance_scenario(;
        heat_h2::Union{Nothing, Real} = nothing,
        gxe_field_corr::Union{Nothing, Real} = nothing,
        fecundity_tradeoff::Union{Nothing, Real} = nothing,
        climate_dhw_trend_decade::Union{Nothing, Real} = nothing,
        n_generations::Integer = 5
    )
    spec = palau_coral_heat_tolerance_spec()
    ng = Int(n_generations)
    ng >= 2 || throw(ArgumentError("n_generations must be >= 2, got $n_generations"))

    h2 = heat_h2 === nothing ? parameter_value(spec, :palau_coral_heat_h2_gap) : Float64(heat_h2)
    r_gxe = gxe_field_corr === nothing ?
        parameter_value(spec, :palau_assay_to_reef_gxe_corr) : Float64(gxe_field_corr)
    r_fec = fecundity_tradeoff === nothing ?
        parameter_value(spec, :palau_tolerance_fecundity_tradeoff) : Float64(fecundity_tradeoff)
    dhw_dec = climate_dhw_trend_decade === nothing ?
        parameter_value(spec, :palau_climate_dhw_trend_decade) :
        Float64(climate_dhw_trend_decade)

    (0.05 <= h2 <= 0.75) || throw(ArgumentError("heat_h2 must lie in [0.05, 0.75], got $h2"))
    (0.1 <= r_gxe <= 1.0) ||
        throw(ArgumentError("gxe_field_corr must lie in [0.1, 1.0], got $r_gxe"))
    (-0.6 <= r_fec <= 0.3) ||
        throw(ArgumentError("fecundity_tradeoff must lie in [-0.6, 0.3], got $r_fec"))
    (0.5 <= dhw_dec <= 5.0) ||
        throw(ArgumentError("climate_dhw_trend_decade must lie in [0.5, 5.0], got $dhw_dec"))

    return (;
        spec,
        n_generations = ng,
        assay_duration_days = parameter_value(spec, :palau_assay_duration_days),
        top10_vs_bottom10_dhw_ratio = parameter_value(spec, :palau_top10_vs_bottom10_dhw_ratio),
        bottom10_dhw = parameter_value(spec, :palau_bottom10_dhw_threshold),
        median_dhw = parameter_value(spec, :palau_median_dhw_threshold),
        top10_dhw = parameter_value(spec, :palau_top10_dhw_threshold),
        assay_phenotypic_sd_dhw = parameter_value(spec, :palau_assay_phenotypic_sd_dhw),
        projected_bleaching_delay_yr = parameter_value(spec, :palau_projected_bleaching_delay_yr),
        wild_ne = parameter_value(spec, :palau_wild_donor_pool_ne),
        top10_broodstock_ne = parameter_value(spec, :palau_top10_broodstock_ne),
        heat_h2 = h2,
        gxe_field_corr = r_gxe,
        fecundity_tradeoff = r_fec,
        climate_dhw_trend_decade = dhw_dec,
    )
end

# ------------------------------------------------------------------------------
# Stage 1: Empirical Assay Distribution vs. Conditional Climate-Delay Projections
# ------------------------------------------------------------------------------
function _case20_stage_assay(scen)
    # Clean separation between OBSERVED 30-day assay distribution and CONDITIONAL projections:
    observed_dhw_ratio = scen.top10_dhw / scen.bottom10_dhw
    observed_top10_differential_dhw = scen.top10_dhw - scen.median_dhw
    # Conditional 1-generation field gain in DHW: R_wild = h^2 * r_G * S_assay
    realized_1gen_dhw_gain = scen.heat_h2 * scen.gxe_field_corr * observed_top10_differential_dhw
    # Scenario-projected delay in years before reaching severe bleaching under moderate (SSP2-4.5)
    # vs high-emissions (SSP5-8.5) warming trends:
    delay_yr_ssp245 = 10.0 * realized_1gen_dhw_gain / max(0.75 * scen.climate_dhw_trend_decade, 0.4)
    delay_yr_ssp585 = 10.0 * realized_1gen_dhw_gain / max(1.45 * scen.climate_dhw_trend_decade, 0.6)
    naive_assay_delay_yr = 10.0 * observed_top10_differential_dhw /
        max(0.75 * scen.climate_dhw_trend_decade, 0.4)

    return (;
        observed_bottom10_dhw = scen.bottom10_dhw,
        observed_median_dhw = scen.median_dhw,
        observed_top10_dhw = scen.top10_dhw,
        observed_top10_bottom10_ratio = observed_dhw_ratio,
        observed_top10_selection_diff_dhw = observed_top10_differential_dhw,
        conditional_1gen_field_dhw_gain = realized_1gen_dhw_gain,
        projected_delay_yr_ssp245 = delay_yr_ssp245,
        projected_delay_yr_ssp585 = delay_yr_ssp585,
        naive_unattenuated_delay_yr = naive_assay_delay_yr,
    )
end

# ------------------------------------------------------------------------------
# Stage 2: AssistedAdaptationDesign — SelectionProgramme, Bulmer/GxE & Broodstock Split
# ------------------------------------------------------------------------------
function _case20_stage_assisted_adaptation(scen)
    # 3-trait coral quantitative-genetic architecture (standardized phenotypic variance = 1):
    #   1 = acute_heat_tolerance (h^2 = scen.heat_h2)
    #   2 = reproductive_fecundity (h^2 = 0.25, negatively correlated with heat tolerance!)
    #   3 = calcification_disease_vigour (h^2 = 0.22)
    h2_t = scen.heat_h2
    cov_tf = scen.fecundity_tradeoff * sqrt(h2_t * 0.25)
    G_mat = Float64[
        h2_t cov_tf 0.02;
        cov_tf 0.25 0.04;
        0.02 0.04 0.22
    ]
    P_mat = Float64[
        1.0 -0.1 0.05;
        -0.1 1.0 0.12;
        0.05 0.12 1.0
    ]
    econ_w = Float64[1.0, 0.2, 0.25]

    idx_unrestricted = AssistedAdaptationDesign.smith_hazel_index(G_mat, P_mat, econ_w)
    idx_restricted = AssistedAdaptationDesign.smith_hazel_index(
        G_mat, P_mat, econ_w; restricted_traits = [2]
    )

    # 1. Naive assay optimism (no Bulmer, r_G_wild = 1.0, wild_h2_ratio = 1.0)
    prog_naive = AssistedAdaptationDesign.SelectionProgramme(
        G_mat, P_mat;
        trait_names = [:heat_tolerance, :reproductive_fecundity, :disease_growth_vigour],
        economic_weights = econ_w,
        truncation_fraction = 0.1,
        n_generations = scen.n_generations,
        ne = scen.top10_broodstock_ne,
        ploidy = 2,
        bulmer = false,
        r_G_wild = 1.0,
        wild_h2_ratio = 1.0,
        target_traits = [1]
    )

    # 2. Extreme top-10% donor propagation with realistic Bulmer erosion & G x E field decay
    prog_top10 = AssistedAdaptationDesign.SelectionProgramme(
        G_mat, P_mat;
        trait_names = [:heat_tolerance, :reproductive_fecundity, :disease_growth_vigour],
        economic_weights = econ_w,
        truncation_fraction = 0.1,
        n_generations = scen.n_generations,
        ne = scen.top10_broodstock_ne,
        ploidy = 2,
        bulmer = true,
        r_G_wild = scen.gxe_field_corr,
        wild_h2_ratio = 0.78,
        target_traits = [1]
    )

    # 3. Diverse guardrailed donor mix (broader 30% truncation, larger N_e = 65, fecundity restricted!)
    prog_diverse = AssistedAdaptationDesign.SelectionProgramme(
        G_mat, P_mat;
        trait_names = [:heat_tolerance, :reproductive_fecundity, :disease_growth_vigour],
        economic_weights = econ_w,
        restricted_traits = [2],
        truncation_fraction = 0.3,
        n_generations = scen.n_generations,
        ne = 65.0,
        ploidy = 2,
        bulmer = true,
        r_G_wild = scen.gxe_field_corr,
        wild_h2_ratio = 0.78,
        target_traits = [1]
    )

    traj_naive = AssistedAdaptationDesign.simulate_selection_response(prog_naive)
    traj_top10 = AssistedAdaptationDesign.simulate_selection_response(prog_top10)
    traj_diverse = AssistedAdaptationDesign.simulate_selection_response(prog_diverse)

    # Ryman-Laikre split-population refuge optimization for Palau reef supplementation
    gain_fn = x_eff -> 1.0 - exp(-2.4 * x_eff) - 0.14 * x_eff^2
    split_opt = AssistedAdaptationDesign.optimal_broodstock_split(
        scen.wild_ne, scen.top10_broodstock_ne, gain_fn;
        min_ne_ratio = 0.65,
        refuge_fractions = 0.0:0.1:0.7,
        stocking_grid = 0.0:0.02:1.0
    )

    return (;
        G_matrix = G_mat,
        P_matrix = P_mat,
        index_unrestricted = idx_unrestricted,
        index_restricted = idx_restricted,
        programme_naive = prog_naive,
        programme_top10 = prog_top10,
        programme_diverse = prog_diverse,
        trajectory_naive = traj_naive,
        trajectory_top10 = traj_top10,
        trajectory_diverse = traj_diverse,
        broodstock_split = split_opt,
    )
end

# ------------------------------------------------------------------------------
# Stage 3: EcologicalCausalInference — Assay-to-Field Transport & Outplant Trial VOI
# ------------------------------------------------------------------------------
function _case20_stage_causal(scen, rng::Random.AbstractRNG)
    # Simulated field outplant MBACI validating tank-selected heat-tolerant fragments vs wild controls
    # across 16 reef sites (8 supplemented, 8 control) over 4 monitoring seasons (2 pre, 2 post heatwave)
    n_sites = 16
    n_periods = 4
    y_vec = Float64[]
    u_vec = Int[]
    t_vec = Int[]
    tr_vec = Float64[]
    af_vec = Float64[]

    site_fe = 0.25 .* randn(rng, n_sites)
    time_fe = Float64[0.0, -0.05, -0.42, -0.48] # bleaching wave hits at t = 3, 4
    # True field survival advantage scales with h^2 * r_G_wild (attenuated vs tank assay!)
    true_field_lift = 0.55 * scen.heat_h2 * scen.gxe_field_corr
    for s in 1:n_sites
        is_tr = s <= 8 ? 1.0 : 0.0
        for t in 1:n_periods
            eff = (is_tr == 1.0 && t >= 3) ? true_field_lift : 0.0
            y_val = 0.78 + site_fe[s] + time_fe[t] + eff + 0.08 * randn(rng)
            push!(y_vec, y_val)
            push!(u_vec, s)
            push!(t_vec, t)
            push!(tr_vec, is_tr)
            push!(af_vec, t >= 3 ? 1.0 : 0.0)
        end
    end

    mbaci_outplant = EcologicalCausalInference.fit_mbaci(
        y_vec, u_vec, t_vec, tr_vec, af_vec;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 99,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )
    ovb_res = EcologicalCausalInference.ovb_sensitivity(
        mbaci_outplant.estimate, mbaci_outplant.se, n_sites - 2; q = 1.0, alpha = 0.05
    )
    eval_res = EcologicalCausalInference.e_value(
        mbaci_outplant.estimate; se = mbaci_outplant.se, sd = 0.2, measure = :md
    )

    # Causal trial VOI comparing reef study designs for validating assay-to-field transport
    dp_trial = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(
            Symbol[:scale_propagation, :diverse_refuge_mix, :passive_protection],
            Symbol[:strong_transport, :modest_transport, :assay_failure],
            Float64[
                80.0 28.0 -40.0;
                62.0 46.0 6.0;
                26.0 26.0 26.0
            ]
        ),
        DecisionAnalysis.FiniteBelief(
            Symbol[:strong_transport, :modest_transport, :assay_failure],
            Float64[0.35, 0.4, 0.25]
        );
        baseline = :passive_protection
    )
    state_effects = Float64[0.36, 0.14, -0.05]
    designs = Symbol[:ci, :baci, :mbaci, :rct]
    costs = Dict{Symbol, Float64}(:ci => 1.0, :baci => 2.2, :mbaci => 3.0, :rct => 3.8)
    causal_voi = EcologicalCausalInference.compare_causal_designs_voi(
        dp_trial, designs, state_effects;
        costs = costs,
        reference = :rct,
        sigma_noise = 0.16,
        n_sites = 12,
        n_pre = 2,
        n_post = 2,
        confounding_bias = 0.18,
        confounding_sd = 0.24,
        bins = 21,
        optimizer = HiGHS.Optimizer
    )

    return (;
        true_field_lift,
        mbaci_outplant,
        ovb_sensitivity = ovb_res,
        e_value = eval_res,
        causal_design_voi = causal_voi,
    )
end

# ------------------------------------------------------------------------------
# Stage 4: EcologicalSensitivity — Climate Scenario vs. Heritability & G x E VOI
# ------------------------------------------------------------------------------
function _case20_stage_sensitivity(scen, rng::Random.AbstractRNG)
    # 4 uncertain inputs:
    #   x1 = climate_warming_scenario (large common variance across ALL reef actions -> #1 Sobol, ~0 VOI!)
    #   x2 = realized_heritability_h2 (drives top-10% vs diverse/passive switching -> high EVPPI!)
    #   x3 = assay_reef_gxe_corr      (multiplicative with h^2 -> high EVPPI!)
    #   x4 = fecundity_tradeoff_mag   (penalizes unrestricted top-10% selection -> strong EVPPI!)
    pnames = Symbol[
        :climate_warming_scenario,
        :realized_heritability_h2,
        :assay_reef_gxe_corr,
        :fecundity_tradeoff_mag,
    ]
    dists = Distributions.UnivariateDistribution[
        Distributions.Uniform(-1.0, 1.0),
        Distributions.Uniform(0.05, 0.55),
        Distributions.Uniform(0.2, 0.85),
        Distributions.Uniform(0.0, 0.5),
    ]

    function u_top10(x)
        return 48.0 - 25.0 * x[1] + 95.0 * x[2] * x[3] - 32.0 * x[4] - 11.0
    end
    function u_diverse(x)
        return 47.0 - 25.0 * x[1] + 52.0 * x[2] * x[3] - 6.0 * x[4] - 7.5
    end
    function u_passive(x)
        return 42.0 - 25.0 * x[1]
    end

    sobol_res = EcologicalSensitivity.sobol_indices(
        u_top10, dists;
        N = 256,
        estimator = :jansen,
        second_order = false,
        qmc = true,
        n_boot = 40,
        names = pnames,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    n_mc = 320
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(rng, dists[j])
    end
    y_top10 = Float64[u_top10(view(X_mc, i, :)) for i in 1:n_mc]
    y_div = Float64[u_diverse(view(X_mc, i, :)) for i in 1:n_mc]
    y_pas = Float64[u_passive(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_top10; names = pnames, n_boot = 40,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    u_samples = (;
        climate_warming_scenario = X_mc[:, 1],
        realized_heritability_h2 = X_mc[:, 2],
        assay_reef_gxe_corr = X_mc[:, 3],
        fecundity_tradeoff_mag = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:passive_reef_protection, :extreme_top10_donor_propagation, :diverse_guardrailed_donor_mix],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(reshape(y_pas, 1, n_mc), reshape(y_top10, 1, n_mc), reshape(y_div, 1, n_mc))
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :passive_reef_protection)

    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_top10;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Random.Xoshiro(UInt64(rand(rng, UInt32)))
    )

    return (;
        parameter_names = pnames,
        sobol = sobol_res,
        prcc = prcc_res,
        sensitivity_vs_voi = sens_vs_voi,
    )
end

# ------------------------------------------------------------------------------
# Stage 5: DecisionAnalysis + ResilienceSideEffectAudit
# ------------------------------------------------------------------------------
function _case20_stage_decision_and_audit(scen)
    h2_levels = Symbol[:high_h2, :low_h2]
    gxe_levels = Symbol[:strong_field_transfer, :weak_field_transfer]
    trade_levels = Symbol[:mild_tradeoff, :severe_tradeoff]

    states = Symbol[]
    part_h2 = Symbol[]
    part_gxe = Symbol[]
    part_trade = Symbol[]
    tuples = Tuple{Symbol, Symbol, Symbol}[]
    for h in h2_levels, g in gxe_levels, tr in trade_levels
        push!(states, Symbol(h, :_, g, :_, tr))
        push!(part_h2, h)
        push!(part_gxe, g)
        push!(part_trade, tr)
        push!(tuples, (h, g, tr))
    end

    n_act = length(_CASE20_ACTIONS)
    n_st = length(states)
    Q_full = Matrix{Float64}(undef, n_act, n_st)
    Q_obs_tank = Matrix{Float64}(undef, n_act, n_st)
    R_ne_diversity = Matrix{Float64}(undef, n_act, n_st)
    R_fecundity_field = Matrix{Float64}(undef, n_act, n_st)

    for (j, (h, g, tr)) in enumerate(tuples)
        h2_val = h === :high_h2 ? 0.44 : 0.1
        gxe_val = g === :strong_field_transfer ? 0.78 : 0.28
        trade_pen = tr === :severe_tradeoff ? 18.0 : 4.0
        field_gain = 110.0 * h2_val * gxe_val

        for (i, a) in enumerate(_CASE20_ACTIONS)
            if a === :passive_reef_protection
                Q_full[i, j] = 42.0
                Q_obs_tank[i, j] = 40.0
                R_ne_diversity[i, j] = 0.92
                R_fecundity_field[i, j] = 0.72
            elseif a === :extreme_top10_donor_propagation
                # Wins naive tank/nursery bleaching KPI (Q_obs_tank), yet suffers Ryman-Laikre
                # N_e erosion & fecundity breakdown when h2/GxE are low or trade-offs are severe!
                Q_full[i, j] = 42.0 + 1.25 * field_gain - 13.5 - trade_pen
                Q_obs_tank[i, j] = 78.0 + 18.0 * h2_val - 4.0 * (tr === :severe_tradeoff ? 1.0 : 0.0)
                R_ne_diversity[i, j] = 0.46 - 0.04 * (g === :weak_field_transfer ? 1.0 : 0.0)
                R_fecundity_field[i, j] = clamp(0.62 + 0.35 * h2_val * gxe_val - 0.015 * trade_pen, 0.2, 0.95)
            elseif a === :diverse_guardrailed_donor_mix
                # Restricted index + broader broodstock N_e + wild refuge split
                Q_full[i, j] = 42.0 + 0.8 * field_gain - 9.0 - 0.2 * trade_pen
                Q_obs_tank[i, j] = 64.0 + 12.0 * h2_val
                R_ne_diversity[i, j] = 0.84
                R_fecundity_field[i, j] = clamp(0.76 + 0.28 * h2_val * gxe_val - 0.003 * trade_pen, 0.2, 0.98)
            else # :heritability_pilot_then_propagate
                # Adaptive staged strategy: run heritability/outplant pilot first, then scale if favorable
                opt_stage = max(
                    42.0,
                    42.0 + 0.92 * field_gain - 10.5 - 0.25 * trade_pen
                )
                Q_full[i, j] = opt_stage - 3.2
                Q_obs_tank[i, j] = 58.0 + 10.0 * h2_val
                R_ne_diversity[i, j] = 0.88
                R_fecundity_field[i, j] = clamp(0.8 + 0.24 * h2_val * gxe_val - 0.002 * trade_pen, 0.2, 0.98)
            end
        end
    end

    # Prior reflecting genuine epistemic uncertainty flagged by Humanes2022
    prior = Float64[
        (part_h2[j] === :high_h2 ? 0.45 : 0.55) *
            (part_gxe[j] === :strong_field_transfer ? 0.5 : 0.5) *
            (part_trade[j] === :mild_tradeoff ? 0.5 : 0.5)
            for j in 1:n_st
    ]
    prior ./= sum(prior)

    bel = DecisionAnalysis.FiniteBelief(states, prior)
    pt_full = DecisionAnalysis.PayoffTable(_CASE20_ACTIONS, states, Q_full)
    dp_full = DecisionAnalysis.DecisionProblem(pt_full, bel; baseline = :passive_reef_protection)

    meu_res = DecisionAnalysis.decide(dp_full, DecisionAnalysis.MaxExpectedUtility())
    mmr_res = DecisionAnalysis.decide(dp_full, DecisionAnalysis.MinimaxRegret())

    evpi_val = Float64(DecisionAnalysis.evpi(dp_full))
    evppi_h2 = Float64(DecisionAnalysis.evppi(dp_full, part_h2))
    evppi_gxe = Float64(DecisionAnalysis.evppi(dp_full, part_gxe))
    evppi_trade = Float64(DecisionAnalysis.evppi(dp_full, part_trade))

    # Experiment 1: Tank heatwave assay only (does not resolve wild h^2 or reef G x E -> strict garbling!)
    # Experiment 2: Multi-family heritability cross + field outplant pilot
    L_pilot = Matrix{Float64}(undef, 4, n_st)
    for j in 1:n_st
        sig_idx = (part_h2[j] === :high_h2 ? 0 : 2) +
            (part_gxe[j] === :strong_field_transfer ? 1 : 2)
        for z in 1:4
            L_pilot[z, j] = z == sig_idx ? 0.85 : 0.05
        end
    end
    G_tank = Float64[
        0.58 0.55 0.46 0.44;
        0.42 0.45 0.54 0.56
    ]
    L_tank = G_tank * L_pilot

    exp_tank_only = DecisionAnalysis.Experiment(
        L_tank;
        signals = Symbol[:tank_tolerant, :tank_sensitive],
        states = states,
        cost = 0.8
    )
    exp_h2_outplant_pilot = DecisionAnalysis.Experiment(
        L_pilot;
        signals = Symbol[:high_h2_strong_gxe, :high_h2_weak_gxe, :low_h2_strong_gxe, :low_h2_weak_gxe],
        states = states,
        cost = 3.2
    )

    evsi_tank = Float64(DecisionAnalysis.evsi(dp_full, exp_tank_only))
    evsi_pilot = Float64(DecisionAnalysis.evsi(dp_full, exp_h2_outplant_pilot))

    pt_obs_tank = DecisionAnalysis.PayoffTable(_CASE20_ACTIONS, states, Q_obs_tank)
    pt_ne = DecisionAnalysis.PayoffTable(_CASE20_ACTIONS, states, R_ne_diversity)
    pt_fec = DecisionAnalysis.PayoffTable(_CASE20_ACTIONS, states, R_fecundity_field)

    resilience_audit = audit_resilience_side_effects(
        pt_obs_tank,
        bel,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :reef_genetic_diversity_ne,
                "Ryman-Laikre effective population size retention ratio (N_e / N_e0)",
                pt_ne;
                threshold = 0.72,
                min_prob = 0.8,
                definition = EcologicalInterfaces.EvolutionaryRescueResilience()
            ),
            ResilienceGuardrail(
                :wild_fecundity_field_persistence,
                "Reproductive fecundity and multi-stressor wild reef persistence margin",
                pt_fec;
                threshold = 0.72,
                min_prob = 0.75,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
        ];
        observable_name = :tank_bleaching_resistance_kpi,
        baseline = :passive_reef_protection,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :tank_heatwave_assay_only,
                "30-day acute tank heatwave assay only",
                exp_tank_only
            ),
            ProxyChannelSpec(
                :heritability_outplant_pilot,
                "Multi-family heritability cross + reef outplant pilot",
                exp_h2_outplant_pilot
            ),
        ],
        reference_experiment = exp_h2_outplant_pilot,
        primary_resilience_axis = :wild_fecundity_field_persistence,
        optimizer = HiGHS.Optimizer
    )

    return (;
        problem = dp_full,
        meu = meu_res,
        minimax_regret = mmr_res,
        evpi = evpi_val,
        evppi_h2,
        evppi_gxe,
        evppi_tradeoff = evppi_trade,
        evsi_tank_only = evsi_tank,
        evsi_h2_outplant_pilot = evsi_pilot,
        experiments = (;
            tank_only = exp_tank_only,
            h2_outplant_pilot = exp_h2_outplant_pilot,
        ),
        resilience_audit,
    )
end

"""
    run_palau_coral_heat_tolerance(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Case Study 20 (`:palau_coral_heat_tolerance`, category `:published`), anchored in
the Palau *Acropora digitifera* 30-day experimental heatwave study (`Humanes2022`),
across five analytical stages:

1. **`assay_distribution`:** Observed phenotypic DHW distribution (~2x ratio between
   top-10% and bottom-10% colonies) cleanly separated from conditional climate-bleaching
   delay projections.
2. **`assisted_adaptation` (`AssistedAdaptationDesign`):** Multi-trait
   `SelectionProgramme` trajectories comparing naive assay optimism, extreme top-10%
   truncation with Bulmer erosion and ``G \\times E`` field decay, and a diverse
   Kempthorne–Nordskog fecundity-restricted donor mix, plus `optimal_broodstock_split`.
3. **`causal_inference` (`EcologicalCausalInference`):** Outplant MBACI field-transport
   validation, OVB/E-value sensitivity, and causal trial VOI.
4. **`sensitivity` (`EcologicalSensitivity`):** Sobol/Jansen, PRCC, and
   `compare_sensitivity_vs_voi` highlighting climate-scenario variance vs. heritability
   and ``G \\times E`` decision value.
5. **`decision` & `resilience_audit` (`DecisionAnalysis`):** Expected-utility /
   minimax-regret selection across 4 reef strategies (`evpi`, `evppi`, `evsi`) and
   [`audit_resilience_side_effects`](@ref) detecting coerced genetic-diversity and
   fecundity erosion under naive tank-KPI maximization.
"""
function run_palau_coral_heat_tolerance(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    scen = palau_coral_heat_tolerance_scenario(; kwargs...)
    spec = scen.spec

    st_assay = _case20_stage_assay(scen)
    st_breed = _case20_stage_assisted_adaptation(scen)
    st_causal = _case20_stage_causal(scen, Random.Xoshiro(UInt64(seed) + 201))
    st_sens = _case20_stage_sensitivity(scen, Random.Xoshiro(UInt64(seed) + 202))
    st_dec = _case20_stage_decision_and_audit(scen)

    rec_action = _require_choice(st_dec.meu)
    ra = st_dec.resilience_audit

    # Final-generation correlated wild thermal gain and fecundity response
    wild_gain_naive = st_breed.trajectory_naive.cumulative_wild_response[end, 1]
    wild_gain_top10 = st_breed.trajectory_top10.cumulative_wild_response[end, 1]
    wild_gain_diverse = st_breed.trajectory_diverse.cumulative_wild_response[end, 1]
    fecundity_change_top10 = st_breed.trajectory_top10.cumulative_wild_response[end, 2]
    fecundity_change_diverse = st_breed.trajectory_diverse.cumulative_wild_response[end, 2]

    metrics = Dict{Symbol, Float64}(
        :observed_top10_bottom10_dhw_ratio => st_assay.observed_top10_bottom10_ratio,
        :observed_median_dhw => st_assay.observed_median_dhw,
        :conditional_1gen_field_dhw_gain => st_assay.conditional_1gen_field_dhw_gain,
        :projected_delay_yr_ssp245 => st_assay.projected_delay_yr_ssp245,
        :projected_delay_yr_ssp585 => st_assay.projected_delay_yr_ssp585,
        :wild_thermal_gain_naive => wild_gain_naive,
        :wild_thermal_gain_top10 => wild_gain_top10,
        :wild_thermal_gain_diverse => wild_gain_diverse,
        :fecundity_response_top10 => fecundity_change_top10,
        :fecundity_response_diverse => fecundity_change_diverse,
        :optimal_refuge_fraction => st_breed.broodstock_split.optimal_refuge_fraction,
        :optimal_stocking_fraction => st_breed.broodstock_split.optimal_stocking_fraction,
        :optimal_split_ne_ratio => st_breed.broodstock_split.ne_ratio,
        :causal_outplant_mbaci_est => st_causal.mbaci_outplant.estimate,
        :causal_outplant_mbaci_se => st_causal.mbaci_outplant.se,
        :causal_ovb_rv => st_causal.ovb_sensitivity.rv_q,
        :causal_e_value => st_causal.e_value.point,
        :sens_priority_inversion => st_sens.sensitivity_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :evpi => st_dec.evpi,
        :evsi_tank_only => st_dec.evsi_tank_only,
        :evsi_h2_outplant_pilot => st_dec.evsi_h2_outplant_pilot,
        :audit_coerced_resilience => ra.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => ra.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => ra.shadow_cost_mixed,
        :audit_shadow_cost_pure => ra.shadow_cost_pure,
        :audit_proxy_deficiency => ra.proxy_channels[1].blackwell_deficiency,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => st_dec.evpi,
        :evppi_heritability => st_dec.evppi_h2,
        :evppi_gxe_transfer => st_dec.evppi_gxe,
        :evppi_fecundity_tradeoff => st_dec.evppi_tradeoff,
        :evsi_tank_only => st_dec.evsi_tank_only,
        :evsi_h2_outplant_pilot => st_dec.evsi_h2_outplant_pilot,
    )

    stages = (;
        scenario = scen,
        assay_distribution = st_assay,
        assisted_adaptation = st_breed,
        causal_inference = st_causal,
        sensitivity = st_sens,
        decision = (;
            problem = st_dec.problem,
            meu = st_dec.meu,
            minimax_regret = st_dec.minimax_regret,
            experiments = st_dec.experiments,
        ),
        resilience_audit = ra,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:palau_coral_heat_tolerance, palau_coral_heat_tolerance_spec)
