# Case Study 23: Mount Buller Mountain Pygmy Possum (Burramys parvus) Genetic Rescue
#
# Published empirical case study anchored in Weeks et al. (2017, Nature Communications,
# 10.1038/s41467-017-01182-3): male-mediated genetic rescue of the critically endangered
# Mount Buller mountain pygmy possum population (6 males translocated in 2011 + follow-up),
# F1 hybrids exhibiting 2.60x relative fitness in 2012, larger hybrid female pouch-young
# litters and higher annual survival, rapid census recovery, and confounding attribution
# against concurrent boulder-field habitat restoration and fox/cat predator control.
#
# Integrates AssistedAdaptationDesign (Lynch F1/F2 heterosis vs. recombination breakdown +
# donor-ratio split), EffectivePopulationSize (bottleneck Ne & post-rescue Ne recovery),
# MatrixProjectionModels (genotype-stratified stage MPM contrasting inbred resident vs.
# F1/F2 hybrid lambda & elasticity), PopulationViability (stochastic extinction-vortex PVA
# vs. genetic rescue), EcologicalCausalInference (confounding attribution + trial VOI),
# EcologicalSensitivity (sensitivity-vs-VOI inversion), DecisionAnalysis (MEU, Minimax
# Regret, EVPI, EVPPI, EVSI), and audit_resilience_side_effects.

const _CASE23_KEY_CITATIONS = String[
    "Weeks2017", "Whiteley2015", "Frankham2011", "Frankham2014", "Lynch1991",
    "RymanLaikre1991", "OGrady2006", "PalstraFraser2012", "Bell2025", "Gharrett1999",
    "AitkenWhitlock2013", "Sgro2011", "Christie2019", "Underwood1994",
    "CinelliHazlett2020", "VanderWeeleDing2017", "Saltelli2010", "Campolongo2007",
    "StrongOakleyBrennan2014", "Runge2011", "Canessa2015", "Bishop1978", "Rist2014",
]

const _CASE23_ACTIONS = Symbol[
    :habitat_predator_only,
    :single_pulse_male_translocation,
    :staged_donor_plus_habitat,
    :monitor_f2_fitness_then_supplement,
]

"""
    pygmy_possum_genetic_rescue_spec() -> CaseStudySpec

Return the complete `:published` literature-backed [`CaseStudySpec`](@ref) for Case Study
23 (`23_pygmy_possum_genetic_rescue`): male-mediated genetic rescue of the endangered
Mount Buller mountain pygmy possum (*Burramys parvus*, Victoria, Australia; `Weeks2017`).

Six Mount Higginbotham males introduced in 2011 (with follow-up supplementation) produced
F1 hybrids showing 2.60× relative fitness in 2012, larger hybrid female pouch-young
litters, higher annual survival, and rapid census recovery—while concurrent alpine
boulder-field restoration and fox/cat predator control create a real-world causal
attribution challenge between genetic rescue and habitat management.

All 14 [`LiteratureParameter`](@ref) entries (7 `:empirical`, 3 `:meta_analysis`, and 4
`:knowledge_gap`) and 5 [`KnowledgeGap`](@ref) entries trace to verified primary sources
in `vignettes/references.bib`.
"""
function pygmy_possum_genetic_rescue_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :translocated_males_2011,
            "Number of Mount Higginbotham males translocated into Mount Buller in 2011",
            6.0, 6.0, 12.0, "males",
            :empirical,
            ["Weeks2017"],
            "Mount Buller alpine boulder fields, Victoria, Australia (October 2011)",
            "Six unrelated males from Mount Higginbotham were introduced in 2011 (with a second cohort of 6 males in 2014) to initiate male-mediated genetic rescue.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :f1_relative_fitness_2012,
            "Relative fitness of F1 hybrids versus inbred Mount Buller residents in 2012",
            2.60, 1.80, 3.40, "fold",
            :empirical,
            ["Weeks2017", "Whiteley2015"],
            "Mount Buller Burramys parvus pedigree & mark-recapture cohort (2012)",
            "F1 hybrid individuals achieved 2.60x relative fitness over inbred residents in the 2012 breeding season, reflecting strong heterosis.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :pre_rescue_adult_census,
            "Pre-rescue Mount Buller adult census size during severe bottleneck",
            28.0, 20.0, 38.0, "adults",
            :empirical,
            ["Weeks2017"],
            "Mount Buller Burramys parvus trapping census (2006–2010)",
            "Isolated population declined to roughly 20–38 adults with extreme loss of microsatellite heterozygosity prior to 2011 male translocation.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :post_rescue_adult_census_5yr,
            "Post-rescue Mount Buller census size 5 years after translocation",
            150.0, 110.0, 220.0, "individuals",
            :empirical,
            ["Weeks2017"],
            "Mount Buller Burramys parvus mark-recapture monitoring (2015–2016)",
            "Population size rebounded rapidly within five years of genetic rescue concurrent with boulder-field habitat and predator management.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :inbred_female_annual_survival,
            "Pre-rescue inbred resident female annual survival probability",
            0.48, 0.36, 0.60, "yr^-1",
            :empirical,
            ["Weeks2017"],
            "Mount Buller inbred resident Burramys parvus females",
            "Depressed resident survival under severe inbreeding and alpine ski-resort disturbance prior to outcrossing.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :hybrid_female_annual_survival,
            "F1 hybrid female annual survival probability post-rescue",
            0.76, 0.64, 0.86, "yr^-1",
            :empirical,
            ["Weeks2017"],
            "Mount Buller F1 hybrid Burramys parvus females (2012–2016)",
            "Hybrid females exhibited substantially higher annual survival and body condition than inbred residents.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :hybrid_pouch_young_litter,
            "Mean pouch-young litter size of hybrid females (maximum 4 teats)",
            3.6, 3.0, 4.0, "young female^-1",
            :empirical,
            ["Weeks2017"],
            "Mount Buller Burramys parvus pouch inspections (2012–2016)",
            "Hybrid females carried larger litters approaching the 4-teat marsupial pouch maximum relative to inbred residents.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :mammal_lethal_equivalents,
            "Diploid lethal equivalents (2B) governing survival inbreeding depression",
            3.14, 1.5, 6.0, "lethal equivalents",
            :meta_analysis,
            ["OGrady2006", "Whiteley2015"],
            "Wild vertebrate meta-analysis of inbreeding depression on juvenile survival",
            "Parameterises survival inbreeding coupling inside PopulationViability extinction-vortex simulations.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :mammal_ne_nc_ratio,
            "Effective-to-census population size ratio (Ne/Nc) for small alpine marsupials",
            0.22, 0.12, 0.35, "dimensionless",
            :meta_analysis,
            ["PalstraFraser2012", "Frankham2014"],
            "Vertebrate Ne/Nc synthesis and conservation-genetics benchmarks",
            "Maps trapped census counts to effective population size across pre-rescue bottleneck and post-rescue expansion.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :revised_minimum_viable_ne,
            "Revised short-term conservation-genetics effective size floor (Ne >= 100)",
            100.0, 50.0, 100.0, "individuals",
            :meta_analysis,
            ["Frankham2014", "Bishop1978", "Rist2014"],
            "Revised 100/1000 conservation genetics guideline",
            "Anchors safe-minimum-standard genetic resilience guardrails for long-term avoidance of renewed inbreeding depression.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :f2_recombination_breakdown_aa,
            "Additive-by-additive epistasis (aa) causing partial F2 hybrid fitness dip",
            0.14, 0.0, 0.38, "fitness-units",
            :knowledge_gap,
            ["Weeks2017", "Lynch1991", "Frankham2011", "Gharrett1999"],
            "Unmeasured multi-generation F2/F3 recombination trajectory at Mount Buller",
            "F1 heterosis (2.60x) can mask modest or severe F2 recombination breakdown across divergent alpine ridges; directly shapes whether follow-up supplementation is safe.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :habitat_predator_confounding_share,
            "Share of observed census recovery attributable to concurrent habitat & predator control",
            0.35, 0.10, 0.65, "proportion",
            :knowledge_gap,
            ["Weeks2017", "Christie2019", "Underwood1994", "CinelliHazlett2020", "VanderWeeleDing2017"],
            "Uncontrolled confounding between 2011–2016 male translocation, boulder-field restoration, and fox/cat control",
            "Because boulder-field corridors and fox/cat baiting coincided with translocation, separating pure genetic rescue from habitat/predator recovery requires pedigree-backed causal inference.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :donor_swamping_local_cost,
            "Fitness penalty from excessive donor introgression swamping local Mount Buller alleles",
            0.12, 0.02, 0.32, "dimensionless",
            :knowledge_gap,
            ["Weeks2017", "Whiteley2015", "RymanLaikre1991", "Bell2025", "AitkenWhitlock2013"],
            "Unmeasured long-term genomic ancestry balance at Mount Buller",
            "Excessive repeated translocation from a small donor cohort risks swamping unique Mount Buller adaptive variation and inducing Ryman–Laikre dilution.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :post_rescue_ne_10yr,
            "Realised Mount Buller effective population size (Ne) 10 years post-rescue",
            48.0, 22.0, 85.0, "individuals",
            :knowledge_gap,
            ["Weeks2017", "Frankham2014", "RymanLaikre1991", "Sgro2011"],
            "Unmeasured decadal equilibrium Ne following initial F1 demographic rebound",
            "Even after rapid census growth, finite boulder-field carrying capacity and skewed male paternity can keep Ne below 100, governing follow-up gene-flow schedules.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_f2_recombination_breakdown,
            :f2_recombination_breakdown_aa,
            "Multi-generation F2 and backcross fitness relative to F1 heterosis (2.60x) remains uncertain as Mount Higginbotham alleles recombine in the Mount Buller genome.",
            "Strong F2 breakdown would reverse the benefit of large unmonitored translocation pulses, favouring staged supplementation gated on F2 pedigree monitoring.",
            "Modelled via AssistedAdaptationDesign LynchEpistasisModel, genotype-stratified MatrixProjectionModels, PopulationViability genetic-rescue PVA, and DecisionAnalysis EVPPI.",
            "Multi-generation SNP parentage and mark-recapture fitness monitoring separating F1, F2, and backcross litter sizes and annual survival.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.0
        ),
        KnowledgeGap(
            :gap_habitat_predator_confounding,
            :habitat_predator_confounding_share,
            "Exact causal partitioning of Mount Buller census recovery between male-mediated genetic rescue versus concurrent boulder-field habitat restoration and fox/cat control is unmeasured.",
            "Over-attributing census growth to genetics alone risks under-investing in ongoing predator and boulder-corridor maintenance; under-attributing risks withholding needed gene flow.",
            "Evaluated via EcologicalCausalInference BACI, Cinelli–Hazlett OVB sensitivity, E-value, and causal study-design VOI comparing trapping-only vs. pedigree BACI.",
            "Paired alpine boulder-field BACI monitoring contrasting habitat-plus-predator control sites with and without male translocation using individual genomic ancestry covariates.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.4
        ),
        KnowledgeGap(
            :gap_donor_swamping_cost,
            :donor_swamping_local_cost,
            "Threshold donor introgression fraction at which Mount Higginbotham ancestry erodes locally adapted Mount Buller alpine microhabitat traits is unknown.",
            "Bounds optimal donor pulse size and frequency via Ryman–Laikre and split-refuge trade-offs.",
            "Modelled via AssistedAdaptationDesign optimal_broodstock_split and EffectivePopulationSize ryman_laikre_ne.",
            "Whole-genome local-ancestry tracking across generations 2–6 paired with overwinter hibernation survival telemetry.",
            :medium;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.8
        ),
        KnowledgeGap(
            :gap_post_rescue_ne_trajectory,
            :post_rescue_ne_10yr,
            "Whether post-rescue Mount Buller Ne stabilises near or well below the Frankham (2014) Ne >= 50–100 resilience benchmark under skewed male mating success is unmeasured.",
            "Determines whether a single 2011 male pulse suffices long-term or whether periodic monitored male supplementation is required to prevent renewed inbreeding.",
            "Evaluated via EffectivePopulationSize bottleneck_ne trajectories and PopulationViability extinction-vortex PVA.",
            "Ongoing linkage-disequilibrium and sibling-pedigree Ne estimation across consecutive alpine breeding seasons.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.5
        ),
        KnowledgeGap(
            :gap_snowpack_bogong_moth_coupling,
            :structural,
            "Interaction between declining Australian alpine snowpack depth, Bogong moth (Agrotis infusa) prey collapses, and rescued Burramys parvus demography is structurally unresolved.",
            "Severe snowpack and moth crashes impose shared environmental variance across all genetic strategies, creating a sensitivity-vs-VOI inversion between climate noise and F2 fitness.",
            "Captured via EcologicalSensitivity Sobol/Morris vs. VOI decomposition and environmental stochasticity in PopulationViability.",
            "Integrated snow-depth, Bogong moth light-trap abundance, and possum hibernation survival monitoring across Australian alpine peaks.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :mixed,
            estimated_study_cost = 2.6
        ),
    ]

    return CaseStudySpec(
        :pygmy_possum_genetic_rescue,
        "23_pygmy_possum_genetic_rescue",
        "Mount Buller Mountain Pygmy Possum (Burramys parvus) Genetic Rescue",
        "Critically endangered alpine marsupial (Burramys parvus) on Mount Buller receiving male-mediated genetic rescue from Mount Higginbotham alongside boulder-field habitat restoration and fox/cat predator control.",
        "Mount Buller and Mount Higginbotham alpine boulder fields, Victoria, Australia.",
        String["Published Empirical Benchmark — Male-mediated mammalian genetic rescue (2.60x F1 fitness), F2 recombination risk, and confounding attribution with habitat/predator management (Weeks2017)"],
        Symbol[
            :AssistedAdaptationDesign,
            :EffectivePopulationSize,
            :MatrixProjectionModels,
            :PopulationViability,
            :EcologicalCausalInference,
            :EcologicalSensitivity,
            :DecisionAnalysis,
            :EcologicalInterfaces,
            :HiGHS,
        ],
        Symbol[:CategoricalEcology, :QTLSim],
        params,
        gaps,
        copy(_CASE23_KEY_CITATIONS),
        "Evaluates the landmark Mount Buller mountain pygmy possum genetic rescue (Weeks2017) across Lynch F1 heterosis (2.60x) vs. F2 recombination breakdown and donor-ratio split (AssistedAdaptationDesign), bottleneck and post-rescue Ne recovery (EffectivePopulationSize), genotype-stratified stage projection (MatrixProjectionModels), stochastic extinction-vortex vs. genetic-rescue PVA (PopulationViability), habitat/predator confounding attribution and trial VOI (EcologicalCausalInference), sensitivity-vs-VOI inversion (EcologicalSensitivity), decision analysis with EVPI/EVPPI/EVSI (DecisionAnalysis), and resilience side-effect auditing.",
        :published
    )
end

"""
    pygmy_possum_genetic_rescue_scenario(; kwargs...) -> NamedTuple

Construct a validated parameter configuration for Case Study 23
(`:pygmy_possum_genetic_rescue`), initialised from [`pygmy_possum_genetic_rescue_spec`](@ref)
and supporting overrides for F2 recombination breakdown, habitat/predator confounding
share, donor swamping cost, and stochastic PVA horizon/replicates.
"""
function pygmy_possum_genetic_rescue_scenario(;
        f2_recombination_breakdown_aa::Union{Nothing, Real} = nothing,
        habitat_predator_confounding_share::Union{Nothing, Real} = nothing,
        donor_swamping_local_cost::Union{Nothing, Real} = nothing,
        horizon_years::Integer = 30,
        pva_reps::Integer = 100,
        n_sobol::Integer = 256
    )
    spec = pygmy_possum_genetic_rescue_spec()
    f2_aa = f2_recombination_breakdown_aa === nothing ?
        parameter_value(spec, :f2_recombination_breakdown_aa) :
        Float64(f2_recombination_breakdown_aa)
    conf_share = habitat_predator_confounding_share === nothing ?
        parameter_value(spec, :habitat_predator_confounding_share) :
        Float64(habitat_predator_confounding_share)
    swamp_cost = donor_swamping_local_cost === nothing ?
        parameter_value(spec, :donor_swamping_local_cost) :
        Float64(donor_swamping_local_cost)

    (0.0 <= f2_aa <= 0.6) ||
        throw(ArgumentError("f2_recombination_breakdown_aa must lie in [0, 0.6], got $f2_aa"))
    (0.0 <= conf_share <= 0.9) ||
        throw(ArgumentError("habitat_predator_confounding_share must lie in [0, 0.9], got $conf_share"))
    (0.0 <= swamp_cost <= 0.6) ||
        throw(ArgumentError("donor_swamping_local_cost must lie in [0, 0.6], got $swamp_cost"))

    return (;
        spec,
        translocated_males_2011 = parameter_value(spec, :translocated_males_2011),
        f1_relative_fitness_2012 = parameter_value(spec, :f1_relative_fitness_2012),
        pre_rescue_adult_census = parameter_value(spec, :pre_rescue_adult_census),
        post_rescue_adult_census_5yr = parameter_value(spec, :post_rescue_adult_census_5yr),
        inbred_female_annual_survival = parameter_value(spec, :inbred_female_annual_survival),
        hybrid_female_annual_survival = parameter_value(spec, :hybrid_female_annual_survival),
        hybrid_pouch_young_litter = parameter_value(spec, :hybrid_pouch_young_litter),
        mammal_lethal_equivalents = parameter_value(spec, :mammal_lethal_equivalents),
        mammal_ne_nc_ratio = parameter_value(spec, :mammal_ne_nc_ratio),
        f2_recombination_breakdown_aa = f2_aa,
        habitat_predator_confounding_share = conf_share,
        donor_swamping_local_cost = swamp_cost,
        horizon_years = Int(horizon_years),
        pva_reps = Int(pva_reps),
        n_sobol = Int(n_sobol),
    )
end

# 3-stage female Burramys parvus matrix population model:
#   Stage 1: juvenile (weaned pouch young entering first winter)
#   Stage 2: yearling adult female (first breeding season)
#   Stage 3: older breeding adult female (age 2+)
function _case23_possum_mpm(
        juv_surv::Float64, adult_surv::Float64, litter_size::Float64;
        breed_prob::Float64 = 0.85
    )
    # 50% female pouch young * breeding probability * pre-weaning survival (0.68)
    f_yr = 0.5 * breed_prob * 0.64 * litter_size
    f_ad = 0.5 * breed_prob * 0.72 * litter_size
    U = Float64[
        0.0 0.0 0.0;
        juv_surv 0.0 0.0;
        0.0 adult_surv adult_surv * 0.92
    ]
    F = Float64[
        0.0 f_yr f_ad;
        0.0 0.0 0.0;
        0.0 0.0 0.0
    ]
    return MatrixProjectionModels.MatrixProjectionModel(
        U, F; stage_names = Symbol[:juvenile, :yearling_adult, :older_adult]
    )
end

function _case23_evaluate_cell(
        action::Symbol, f2_state::Symbol, driver_state::Symbol,
        swamp_state::Symbol, scen
    )
    f2_break = f2_state === :moderate_f2_breakdown
    hab_primary = driver_state === :habitat_predator_primary
    high_swamp = swamp_state === :high_swamping

    # Latent resilience axes:
    #   f2_genetic_integrity: long-term Ne & absence of F2 breakdown / local swamping [0, 1]
    #   persistence_prob: 30-year population persistence probability [0, 1]
    # Observable KPI: 3-year short-term census-gain-per-dollar score (rewards immediate F1 boom
    # from cheap single-pulse translocation while blind to F2 breakdown & habitat erosion!)
    if action === :habitat_predator_only
        cost = 10.0
        census_val = 42.0 + (hab_primary ? 22.0 : -6.0)
        f2_gen = clamp(0.42 + (hab_primary ? 0.08 : -0.06), 0.15, 0.95) # remains inbred!
        persist = clamp(0.56 + (hab_primary ? 0.16 : -0.10), 0.20, 0.95)
        obs_kpi = 52.0 + (hab_primary ? 10.0 : -2.0) - 0.35 * cost
    elseif action === :single_pulse_male_translocation
        cost = 7.0
        # Cheap single 2011 pulse delivers big immediate F1 heterosis boom in 3-yr census KPI,
        # wins under benign sustained-F2 + low-swamping + genetic-primary conditions,
        # but lacks habitat/predator maintenance and F2/swamping safeguards!
        census_val = 74.0 - (f2_break ? 20.0 : 0.0) - (hab_primary ? 18.0 : 0.0) - (high_swamp ? 12.0 : 0.0)
        f2_gen = clamp(
            0.72 - (f2_break ? 0.28 : 0.0) - (high_swamp ? 0.22 : 0.0),
            0.18, 0.95
        )
        persist = clamp(
            0.82 - (f2_break ? 0.22 : 0.0) - (hab_primary ? 0.20 : 0.0) - (high_swamp ? 0.10 : 0.0),
            0.25, 0.96
        )
        obs_kpi = 86.0 + (hab_primary ? -3.0 : 5.0) - 0.35 * cost
    elseif action === :staged_donor_plus_habitat
        cost = 17.0
        census_val = 75.0 - (f2_break ? 10.0 : -4.0) - (high_swamp ? 10.0 : -2.0) + (hab_primary ? 6.0 : 2.0)
        f2_gen = clamp(
            0.86 - (f2_break ? 0.14 : 0.0) - (high_swamp ? 0.12 : 0.0),
            0.35, 0.98
        )
        persist = clamp(
            0.92 - (f2_break ? 0.09 : 0.0) - (high_swamp ? 0.06 : 0.0),
            0.50, 0.99
        )
        obs_kpi = 76.0 + (hab_primary ? 4.0 : 2.0) - 0.35 * cost
    else # :monitor_f2_fitness_then_supplement
        cost = 24.0
        # Pairs habitat/predator management with pedigree F2 monitoring before any follow-up pulse:
        # carries genotyping/monitoring overhead, paying off strongly under F2 breakdown or swamping!
        census_val = 76.5 - (f2_break ? 2.5 : 0.0) - (high_swamp ? 2.0 : 0.0) + (hab_primary ? 6.0 : 3.0)
        f2_gen = clamp(
            0.91 - (f2_break ? 0.04 : 0.0) - (high_swamp ? 0.04 : 0.01),
            0.50, 0.99
        )
        persist = clamp(
            0.94 - (f2_break ? 0.02 : 0.0) - (high_swamp ? 0.02 : 0.0),
            0.60, 0.99
        )
        obs_kpi = 75.0 + (hab_primary ? 4.0 : 3.0) - 0.35 * cost
    end

    payoff = 0.55 * census_val + 44.0 * persist + 34.0 * f2_gen - cost
    return (;
        action,
        payoff,
        obs_kpi,
        f2_genetic_integrity = f2_gen,
        persistence_prob = persist,
    )
end

"""
    run_pygmy_possum_genetic_rescue(; seed = 2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 23 (`:pygmy_possum_genetic_rescue`) empirical workflow
anchored in `Weeks2017` (Mount Buller *Burramys parvus* genetic rescue):

1. **`AssistedAdaptationDesign` & `EffectivePopulationSize`**: Lynch (1991) `LynchEpistasisModel`
   reproducing 2.60× F1 hybrid fitness over inbred Mount Buller residents alongside F2
   recombination dip, Ryman–Laikre `optimal_broodstock_split` donor-ratio analysis, and
   `bottleneck_ne` contrasting pre-rescue bottleneck vs. post-rescue Ne recovery.
2. **`MatrixProjectionModels`**: 3-stage genotype-stratified female MPMs contrasting
   inbred resident (`lambda < 1`), F1 hybrid (`lambda > 1.25`), and F2 admixed demography
   and survival elasticities.
3. **`PopulationViability`**: Stochastic `extinction_vortex_pva` (inbred baseline) versus
   `simulate_genetic_rescue` (male-mediated supplementation pulses with and without F2
   outbreeding penalty).
4. **`EcologicalCausalInference`**: Confounding attribution (`fit_mbaci`, `ovb_sensitivity`,
   `e_value`) separating genetic rescue from concurrent boulder-field habitat restoration
   and fox/cat predator control, plus `compare_causal_designs_voi`.
5. **`EcologicalSensitivity`**: Sobol, Morris, PRCC, and `compare_sensitivity_vs_voi`
   showing priority inversion between alpine snowpack variance and F2 breakdown/confounding.
6. **`DecisionAnalysis` & `audit_resilience_side_effects`**: Compares
   `:habitat_predator_only`, `:single_pulse_male_translocation`,
   `:staged_donor_plus_habitat`, and `:monitor_f2_fitness_then_supplement` with `evpi`,
   `evppi`, `evsi`, and resilience guardrail auditing.
"""
function run_pygmy_possum_genetic_rescue(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    scen = pygmy_possum_genetic_rescue_scenario(; kwargs...)
    spec = scen.spec

    # ------------------------------------------------------------------
    # Stage 1: AssistedAdaptationDesign & EffectivePopulationSize
    # ------------------------------------------------------------------
    # Lynch (1991) cross model calibrated to Weeks2017:
    #   Inbred Mount Buller P1 = z0 - a + aa = 0.72 + (-0.18) + aa  -> ~0.68
    #   Outbred Mount Higginbotham P2 = z0 + a + aa               -> ~1.04
    #   F1 hybrid = z0 + d + dd -> ~1.77 => F1 / P1 ≈ 2.60x relative fitness!
    #   F2 hybrid = z0 + 0.5*d + 0.25*dd (loses coadapted aa & half of dominance d!)
    aa_val = scen.f2_recombination_breakdown_aa
    # Parameterise so P1 = z0 + a + aa = 0.68 (inbred Mount Buller),
    # P2 = z0 - a + aa = 1.04 (outbred Mount Higginbotham), F1 = 2.60 * P1
    p1_target = 0.68
    p2_target = 1.04
    a_val = 0.5 * (p1_target - p2_target) # -0.18
    z0_val = 0.5 * (p1_target + p2_target) - aa_val
    f1_target = scen.f1_relative_fitness_2012 * p1_target
    d_val = f1_target - z0_val
    lynch_model = AssistedAdaptationDesign.LynchEpistasisModel(
        z0_val, a_val, d_val, aa_val, 0.0, 0.0; recombination_rate = 0.5
    )
    lynch_gens = Symbol[:P1, :P2, :F1, :F2, :BC1, :BC2]
    lynch_means = Dict{Symbol, Float64}(
        g => AssistedAdaptationDesign.hybrid_generation_mean(lynch_model, g)
            for g in lynch_gens
    )
    f1_vs_p1_ratio = lynch_means[:F1] / lynch_means[:P1]
    f2_vs_p1_ratio = lynch_means[:F2] / lynch_means[:P1]
    f2_drop_from_f1 = lynch_means[:F1] - lynch_means[:F2]

    # Pre-rescue bottleneck vs. post-rescue Ne trajectories (generation length ~ 2.4 yr)
    prop_def = EffectivePopulationSize.ProportionalEffectiveSize(scen.mammal_ne_nc_ratio)
    census_pre = Float64[42.0, 34.0, scen.pre_rescue_adult_census, 24.0]
    census_post = Float64[scen.pre_rescue_adult_census, 54.0, 96.0, scen.post_rescue_adult_census_5yr]
    ne_series_pre = Float64[EcologicalInterfaces.effective_size(prop_def, N).value for N in census_pre]
    ne_series_post = Float64[EcologicalInterfaces.effective_size(prop_def, N).value for N in census_post]
    bn_pre = EffectivePopulationSize.bottleneck_ne(ne_series_pre; generation_length = 2.4)
    bn_post = EffectivePopulationSize.bottleneck_ne(ne_series_post; generation_length = 2.4)

    # Donor-ratio / split-refuge trade-off (6 donor males vs Mount Buller resident Ne)
    donor_ne = 2.0 * scen.translocated_males_2011 # ~12 effective donor haplotypes across pulses
    wild_ne_recovered = 44.0
    gain_fn = x -> 1.0 - exp(-3.2 * x) - scen.donor_swamping_local_cost * x^2
    donor_split = AssistedAdaptationDesign.optimal_broodstock_split(
        wild_ne_recovered, donor_ne, gain_fn;
        min_ne_ratio = 0.65,
        refuge_fractions = 0.0:0.1:0.7,
        stocking_grid = 0.0:0.05:0.8
    )
    rl_est_25 = EffectivePopulationSize.ryman_laikre_ne(0.25, donor_ne, wild_ne_recovered)

    stage_genetics = (;
        lynch_model,
        lynch_means,
        f1_vs_p1_ratio,
        f2_vs_p1_ratio,
        f2_drop_from_f1,
        ne_series_pre,
        ne_series_post,
        bottleneck_pre = bn_pre,
        bottleneck_post = bn_post,
        donor_split,
        ryman_laikre_ne_25pct = rl_est_25.value,
    )

    # ------------------------------------------------------------------
    # Stage 2: MatrixProjectionModels — Genotype-stratified Stage MPMs
    # ------------------------------------------------------------------
    # Inbred resident: low survival (0.48) & depressed pouch young (~2.2) -> lambda < 1
    mpm_inbred = _case23_possum_mpm(0.38, scen.inbred_female_annual_survival, 2.2)
    # F1 hybrid: high survival (0.76) & larger litters (3.6 pouch young) -> strong lambda > 1.35
    mpm_f1 = _case23_possum_mpm(0.72, scen.hybrid_female_annual_survival, scen.hybrid_pouch_young_litter; breed_prob = 0.92)
    # F2 admixed: retains most rescue gain discounted by recombination breakdown
    f2_disc = clamp(1.0 - 0.45 * scen.f2_recombination_breakdown_aa, 0.78, 0.99)
    mpm_f2 = _case23_possum_mpm(
        0.68 * f2_disc,
        clamp(scen.hybrid_female_annual_survival * f2_disc, 0.50, 0.85),
        clamp(scen.hybrid_pouch_young_litter * (0.94 * f2_disc + 0.06), 2.6, 3.9);
        breed_prob = 0.90
    )

    lam_inbred = Float64(MatrixProjectionModels.lambda(mpm_inbred))
    lam_f1 = Float64(MatrixProjectionModels.lambda(mpm_f1))
    lam_f2 = Float64(MatrixProjectionModels.lambda(mpm_f2))
    r0_inbred = Float64(MatrixProjectionModels.net_repro_rate(mpm_inbred))
    r0_f1 = Float64(MatrixProjectionModels.net_repro_rate(mpm_f1))
    t_gen_f1 = Float64(MatrixProjectionModels.gen_time(mpm_f1.U, mpm_f1.F; method = :cohort))
    elas_inbred = MatrixProjectionModels.elasticity(mpm_inbred)
    elas_f1 = MatrixProjectionModels.elasticity(mpm_f1)
    ssd_f1 = MatrixProjectionModels.stable_distribution(mpm_f1)

    stage_demography = (;
        mpm_inbred,
        mpm_f1,
        mpm_f2,
        lambda_inbred = lam_inbred,
        lambda_f1 = lam_f1,
        lambda_f2 = lam_f2,
        r0_inbred,
        r0_f1,
        generation_time_f1 = t_gen_f1,
        elasticity_inbred = elas_inbred,
        elasticity_f1 = elas_f1,
        adult_survival_elasticity_f1 = elas_f1[3, 2] + elas_f1[3, 3],
    )

    # ------------------------------------------------------------------
    # Stage 3: PopulationViability — Extinction Vortex vs Genetic Rescue
    # ------------------------------------------------------------------
    pva_inbred = PopulationViability.stage_pva_from_mpm(
        mpm_inbred;
        density_dependence = :beverton_holt,
        carrying_capacity = 240.0,
        env_sd_survival = 0.14,
        env_sd_fecundity = 0.16,
        catastrophe_prob = 0.04,
        catastrophe_survival_mult = 0.65
    )
    pva_rescued = PopulationViability.stage_pva_from_mpm(
        mpm_f2;
        density_dependence = :beverton_holt,
        carrying_capacity = 240.0,
        env_sd_survival = 0.10,
        env_sd_fecundity = 0.12,
        catastrophe_prob = 0.02,
        catastrophe_survival_mult = 0.72
    )
    inb_coupling = PopulationViability.ParametricInbreedingCoupling(;
        lethal_equivalents_survival = scen.mammal_lethal_equivalents,
        affected_survival_stages = [1],
        ne_definition = prop_def,
        generation_length = t_gen_f1,
        initial_inbreeding = 0.16
    )
    n0_possums = Float64[10.0, 9.0, 9.0] # 28 pre-rescue Mount Buller baseline

    vortex_inbred = PopulationViability.extinction_vortex_pva(
        pva_inbred;
        genetics = inb_coupling,
        n0 = n0_possums,
        horizon = scen.horizon_years,
        n_reps = scen.pva_reps,
        quasi_extinction_threshold = 6.0,
        rng = Random.Xoshiro(UInt64(seed) + 11)
    )
    rescue_spec_staged = PopulationViability.GeneticRescueSpec(
        pva_rescued;
        genetics = inb_coupling,
        n0 = n0_possums,
        horizon = scen.horizon_years,
        n_reps = scen.pva_reps,
        quasi_extinction_threshold = 6.0,
        recovery_threshold = 120.0,
        pulse_size = scen.translocated_males_2011,
        migrant_times = Int[1, 4, 10, 18],
        migrant_stage = 2,
        outbreeding_penalty = clamp(0.45 * scen.f2_recombination_breakdown_aa, 0.0, 0.5)
    )
    rescue_staged = PopulationViability.simulate_genetic_rescue(
        rescue_spec_staged;
        rng = Random.Xoshiro(UInt64(seed) + 22)
    )

    stage_viability = (;
        vortex_inbred,
        rescue_staged,
        inbred_extinction_prob = vortex_inbred.final_extinction_prob,
        rescued_extinction_prob = rescue_staged.rescued_extinction_prob,
        inbreeding_reduction = rescue_staged.inbreeding_reduction,
    )

    # ------------------------------------------------------------------
    # Stage 4: EcologicalCausalInference — Habitat/Predator Confounding
    # ------------------------------------------------------------------
    # Panel across alpine boulder-field monitoring plots:
    #   Control plots: habitat restoration + fox/cat control only (no translocation)
    #   Treated plots: male-mediated genetic rescue + concurrent habitat & predator control
    rng_ci = Random.Xoshiro(UInt64(seed) + 101)
    n_ctrl_sites = 8
    n_trt_sites = 8
    n_yrs = 8 # years 1..3 pre-2011, years 4..8 post-2011
    y_vec = Float64[]
    u_vec = Int[]
    t_vec = Int[]
    tr_vec = Float64[]
    af_vec = Float64[]

    total_log_lift = log(scen.f1_relative_fitness_2012) # ≈ 0.956
    hab_pred_lift = scen.habitat_predator_confounding_share * total_log_lift
    pure_genetic_lift = (1.0 - scen.habitat_predator_confounding_share) * total_log_lift
    site_fe = 0.12 .* randn(rng_ci, n_ctrl_sites + n_trt_sites)
    for s in 1:(n_ctrl_sites + n_trt_sites)
        is_trt = s > n_ctrl_sites
        for k in 1:n_yrs
            is_after = k >= 4
            # Both control and treated sites benefit from concurrent habitat/predator control after t=4;
            # treated sites additionally receive the pure genetic-rescue lift!
            mu = 1.4 + site_fe[s] + (is_after ? hab_pred_lift : 0.0) +
                ((is_trt && is_after) ? pure_genetic_lift : 0.0)
            push!(y_vec, mu + 0.12 * randn(rng_ci))
            push!(u_vec, s)
            push!(t_vec, k)
            push!(tr_vec, is_trt ? 1.0 : 0.0)
            push!(af_vec, is_after ? 1.0 : 0.0)
        end
    end

    mbaci_genetic = EcologicalCausalInference.fit_mbaci(
        y_vec, u_vec, t_vec, tr_vec, af_vec;
        fixed_effects = true, vcov_type = :cr2, wild_boot = 149,
        rng = Random.Xoshiro(UInt64(seed) + 102)
    )
    ovb_genetic = EcologicalCausalInference.ovb_sensitivity(
        mbaci_genetic.estimate, mbaci_genetic.se, n_ctrl_sites + n_trt_sites - 2;
        q = 1.0, alpha = 0.05
    )
    eval_genetic = EcologicalCausalInference.e_value(
        mbaci_genetic.estimate; se = mbaci_genetic.se, sd = 0.24, measure = :md
    )

    # Causal design VOI: separating genetic rescue from habitat/predator management
    dp_attr = DecisionAnalysis.DecisionProblem(
        DecisionAnalysis.PayoffTable(
            Symbol[:expand_genetic_rescue, :staged_combined, :habitat_only],
            Symbol[:genetic_dominant, :mixed_effects, :habitat_dominant],
            Float64[
                82.0 46.0 12.0;
                74.0 66.0 48.0;
                26.0 44.0 70.0
            ]
        ),
        DecisionAnalysis.FiniteBelief(
            Symbol[:genetic_dominant, :mixed_effects, :habitat_dominant],
            Float64[0.45, 0.35, 0.20]
        );
        baseline = :habitat_only
    )
    trial_designs = Symbol[:ci, :baci, :mbaci, :rct]
    trial_costs = Dict{Symbol, Float64}(:ci => 1.0, :baci => 2.2, :mbaci => 3.0, :rct => 4.0)
    causal_voi = EcologicalCausalInference.compare_causal_designs_voi(
        dp_attr, trial_designs, Float64[0.80, 0.45, 0.08];
        costs = trial_costs,
        reference = :rct,
        sigma_noise = 0.40,
        n_sites = 10,
        n_pre = 3,
        n_post = 4,
        confounding_bias = 0.38,
        confounding_sd = 0.65,
        bins = 21,
        optimizer = HiGHS.Optimizer
    )

    stage_causal = (;
        true_pure_genetic_lift = pure_genetic_lift,
        true_habitat_predator_lift = hab_pred_lift,
        mbaci_genetic,
        ovb_genetic,
        e_value_genetic = eval_genetic,
        causal_design_voi = causal_voi,
    )

    # ------------------------------------------------------------------
    # Stage 5: EcologicalSensitivity — Snowpack Noise vs F2 Breakdown VOI
    # ------------------------------------------------------------------
    pnames = Symbol[
        :alpine_snowpack_anomaly,
        :f2_breakdown_cost,
        :habitat_confounding_share,
        :donor_swamping_penalty,
    ]
    dists = Distributions.UnivariateDistribution[
        Distributions.Uniform(-1.0, 1.0),
        Distributions.Uniform(0.0, 0.38),
        Distributions.Uniform(0.10, 0.65),
        Distributions.Uniform(0.02, 0.32),
    ]

    function u_single_pulse_fn(x)
        return 77.0 + 25.0 * x[1] - 42.0 * x[2] - 24.0 * x[3] - 26.0 * x[4]
    end
    function u_monitored_fn(x)
        return 66.5 + 25.0 * x[1] - 6.0 * x[2] - 4.0 * x[3] - 5.0 * x[4]
    end
    function u_hab_only_fn(x)
        return 42.0 + 25.0 * x[1] + 22.0 * x[3]
    end

    sobol_res = EcologicalSensitivity.sobol_indices(
        u_single_pulse_fn, dists;
        N = scen.n_sobol,
        estimator = :jansen,
        second_order = true,
        qmc = true,
        n_boot = 40,
        names = pnames,
        rng = Random.Xoshiro(UInt64(seed) + 201)
    )
    morris_des = EcologicalSensitivity.morris_trajectories(
        dists; n_trajectories = 20, n_levels = 4, names = pnames,
        rng = Random.Xoshiro(UInt64(seed) + 202)
    )
    y_morris = Float64[u_single_pulse_fn(view(morris_des.X, i, :)) for i in axes(morris_des.X, 1)]
    morris_res = EcologicalSensitivity.morris_screening(
        morris_des, y_morris; n_boot = 40, rng = Random.Xoshiro(UInt64(seed) + 203)
    )

    n_mc = 360
    rng_mc = Random.Xoshiro(UInt64(seed) + 204)
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(rng_mc, dists[j])
    end
    y_sp_mc = Float64[u_single_pulse_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_mon_mc = Float64[u_monitored_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_hab_mc = Float64[u_hab_only_fn(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_sp_mc; names = pnames, n_boot = 40,
        rng = Random.Xoshiro(UInt64(seed) + 205)
    )
    u_samples = (;
        alpine_snowpack_anomaly = X_mc[:, 1],
        f2_breakdown_cost = X_mc[:, 2],
        habitat_confounding_share = X_mc[:, 3],
        donor_swamping_penalty = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:habitat_predator_only, :single_pulse_male_translocation, :monitor_f2_fitness_then_supplement],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(
            reshape(y_hab_mc, 1, n_mc),
            reshape(y_sp_mc, 1, n_mc),
            reshape(y_mon_mc, 1, n_mc)
        )
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :habitat_predator_only)
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_sp_mc;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Random.Xoshiro(UInt64(seed) + 206)
    )

    stage_sensitivity = (;
        parameter_names = pnames,
        sobol = sobol_res,
        morris = morris_res,
        prcc = prcc_res,
        sensitivity_vs_voi = sens_vs_voi,
    )

    # ------------------------------------------------------------------
    # Stage 6: DecisionAnalysis — 4 Actions x 8 States + EVPI/EVPPI/EVSI
    # ------------------------------------------------------------------
    f2_levels = [:sustained_f2_rescue, :moderate_f2_breakdown]
    drv_levels = [:genetic_primary, :habitat_predator_primary]
    swp_levels = [:low_swamping, :high_swamping]

    state_labels = Symbol[]
    part_f2 = Symbol[]
    part_drv = Symbol[]
    part_swp = Symbol[]
    state_tuples = Tuple{Symbol, Symbol, Symbol}[]
    for f2 in f2_levels, d in drv_levels, sw in swp_levels
        push!(state_labels, Symbol(f2, :_, d, :_, sw))
        push!(part_f2, f2)
        push!(part_drv, d)
        push!(part_swp, sw)
        push!(state_tuples, (f2, d, sw))
    end

    n_act = length(_CASE23_ACTIONS)
    n_st = length(state_labels)
    Q = Matrix{Float64}(undef, n_act, n_st)
    Q_obs = Matrix{Float64}(undef, n_act, n_st)
    Q_f2gen = Matrix{Float64}(undef, n_act, n_st)
    Q_persist = Matrix{Float64}(undef, n_act, n_st)
    for (j, (f2_s, d_s, sw_s)) in enumerate(state_tuples)
        for (i, a) in enumerate(_CASE23_ACTIONS)
            ev = _case23_evaluate_cell(a, f2_s, d_s, sw_s, scen)
            Q[i, j] = ev.payoff
            Q_obs[i, j] = ev.obs_kpi
            Q_f2gen[i, j] = ev.f2_genetic_integrity
            Q_persist[i, j] = ev.persistence_prob
        end
    end

    p_f2_break = clamp(scen.f2_recombination_breakdown_aa / 0.35 + 0.10, 0.20, 0.75)
    p_hab_drv = clamp(scen.habitat_predator_confounding_share, 0.15, 0.75)
    p_high_swp = clamp(scen.donor_swamping_local_cost / 0.30 + 0.10, 0.20, 0.75)
    prior_probs = Float64[
        (part_f2[j] === :moderate_f2_breakdown ? p_f2_break : 1.0 - p_f2_break) *
            (part_drv[j] === :habitat_predator_primary ? p_hab_drv : 1.0 - p_hab_drv) *
            (part_swp[j] === :high_swamping ? p_high_swp : 1.0 - p_high_swp)
            for j in 1:n_st
    ]
    prior_probs ./= sum(prior_probs)

    bel = DecisionAnalysis.FiniteBelief(state_labels, prior_probs)
    pt = DecisionAnalysis.PayoffTable(_CASE23_ACTIONS, state_labels, Q)
    dp = DecisionAnalysis.DecisionProblem(pt, bel; baseline = :habitat_predator_only)
    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    mmr_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_f2 = Float64(DecisionAnalysis.evppi(dp, part_f2))
    evppi_drv = Float64(DecisionAnalysis.evppi(dp, part_drv))
    evppi_swp = Float64(DecisionAnalysis.evppi(dp, part_swp))

    # Reference experiment: multi-generation pedigree + SNP F2 fitness monitoring (8 signals)
    L_pedigree_ref = Matrix{Float64}(undef, n_st, n_st)
    for s in 1:n_st, z in 1:n_st
        L_pedigree_ref[z, s] = z == s ? 0.85 : (0.15 / (n_st - 1))
    end
    # Trapping-only census count (without genotyping) is an explicit Blackwell garbling!
    G_trap = Float64[
        0.66 0.60 0.56 0.50 0.48 0.42 0.40 0.34;
        0.34 0.40 0.44 0.50 0.52 0.58 0.60 0.66
    ]
    L_trap = G_trap * L_pedigree_ref

    exp_pedigree = DecisionAnalysis.Experiment(
        L_pedigree_ref;
        signals = Symbol[Symbol("pedigree_sig_", k) for k in 1:n_st],
        states = state_labels,
        cost = 2.0
    )
    exp_trapping = DecisionAnalysis.Experiment(
        L_trap;
        signals = Symbol[:census_up, :census_flat],
        states = state_labels,
        cost = 0.5
    )

    evsi_pedigree = Float64(DecisionAnalysis.evsi(dp, exp_pedigree))
    evsi_trapping = Float64(DecisionAnalysis.evsi(dp, exp_trapping))

    # ------------------------------------------------------------------
    # Stage 7: audit_resilience_side_effects — Single-Pulse F1 KPI Trap
    # ------------------------------------------------------------------
    pt_obs = DecisionAnalysis.PayoffTable(_CASE23_ACTIONS, state_labels, Q_obs)
    pt_f2gen = DecisionAnalysis.PayoffTable(_CASE23_ACTIONS, state_labels, Q_f2gen)
    pt_persist = DecisionAnalysis.PayoffTable(_CASE23_ACTIONS, state_labels, Q_persist)

    resilience_audit = audit_resilience_side_effects(
        pt_obs,
        bel,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :f2_genetic_integrity_floor,
                "Long-term F2 genetic integrity & local-allele retention margin",
                pt_f2gen;
                threshold = 0.72,
                min_prob = 0.75,
                definition = EcologicalInterfaces.EvolutionaryRescueResilience()
            ),
            ResilienceGuardrail(
                :pva_30yr_persistence_floor,
                "30-year Mount Buller population persistence probability floor",
                pt_persist;
                threshold = 0.80,
                min_prob = 0.75,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
        ];
        observable_name = :short_term_f1_census_kpi,
        baseline = :habitat_predator_only,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :trapping_census_only,
                "Trapping-only census count without SNP pedigree",
                exp_trapping
            ),
            ProxyChannelSpec(
                :pedigree_f2_genotyping,
                "Multi-generation SNP pedigree & F2 fitness monitoring",
                exp_pedigree
            ),
        ],
        reference_experiment = exp_pedigree,
        primary_resilience_axis = :f2_genetic_integrity_floor,
        optimizer = HiGHS.Optimizer
    )

    rec_action = _require_choice(meu_res)

    metrics = Dict{Symbol, Float64}(
        :lynch_f1_relative_fitness => f1_vs_p1_ratio,
        :lynch_f2_relative_fitness => f2_vs_p1_ratio,
        :lynch_f2_drop_from_f1 => f2_drop_from_f1,
        :bottleneck_ne_pre => bn_pre.exact_estimate.value,
        :bottleneck_ne_post => bn_post.exact_estimate.value,
        :ryman_laikre_ne_25pct => rl_est_25.value,
        :donor_split_ne_ratio => donor_split.ne_ratio,
        :lambda_inbred => lam_inbred,
        :lambda_f1 => lam_f1,
        :lambda_f2 => lam_f2,
        :pva_inbred_ext_prob => vortex_inbred.final_extinction_prob,
        :pva_rescued_ext_prob => rescue_staged.rescued_extinction_prob,
        :pva_inbreeding_reduction => rescue_staged.inbreeding_reduction,
        :baci_pure_genetic_att => mbaci_genetic.estimate,
        :ovb_rv_q_genetic => ovb_genetic.rv_q,
        :e_value_genetic => eval_genetic.point,
        :sobol_snowpack_first_order => sobol_res.first_order[1],
        :sensitivity_priority_inversion => sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :evpi => evpi_val,
        :evsi_pedigree_f2 => evsi_pedigree,
        :evsi_trapping_only => evsi_trapping,
        :audit_coerced_resilience => resilience_audit.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => resilience_audit.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_pure => resilience_audit.shadow_cost_pure,
        :audit_trapping_deficiency => resilience_audit.proxy_channels[1].blackwell_deficiency,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => evpi_val,
        :evppi_f2_breakdown => evppi_f2,
        :evppi_habitat_confounding => evppi_drv,
        :evppi_donor_swamping => evppi_swp,
        :evsi_pedigree_f2 => evsi_pedigree,
        :evsi_trapping_only => evsi_trapping,
    )

    stages = (;
        scenario = scen,
        genetics = stage_genetics,
        demography = stage_demography,
        viability = stage_viability,
        causal = stage_causal,
        sensitivity = stage_sensitivity,
        decision = (;
            problem = dp,
            meu = meu_res,
            minimax_regret = mmr_res,
            experiments = (;
                trapping_census_only = exp_trapping,
                pedigree_f2_genotyping = exp_pedigree,
            ),
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:pygmy_possum_genetic_rescue, pygmy_possum_genetic_rescue_spec)
