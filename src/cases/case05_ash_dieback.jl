# Case Study 05: Ash Dieback (Hymenoscyphus fraxineus) Multi-Scale Management
#
# Pure-MIT core pipeline coupling WildlifeEpidemiology, MatrixProjectionModels,
# ResilienceCore, EffectivePopulationSize, PopulationViability, BiodiversityMetrics,
# SocioEcologicalGames, and DecisionAnalysis. Optional CeCILL v2.1 AshDieback.jl
# coupling lives strictly in ext/EcologicalCaseStudiesAshDiebackExt.jl.

const _CASE05_KEY_CITATIONS = String["Hill2019", "Mitchell2014", "Gross2014", "Stocks2019",
                                     "Metheringham2025", "Pliura2011", "Coker2019",
                                     "Harper2016", "Combes2024", "Marcais2023",
                                     "Laubray2024", "Fritsch2026", "Wang2016", "Koch2016",
                                     "Qiao2021", "Dalakouras2020", "Dubelman2014",
                                     "Parker2019", "Roberts2015", "Cross2017",
                                     "Kosawang2023", "WeigelNilsson1995", "Pena2001",
                                     "Flachowsky2011", "Capuana2007", "Turczanski2021",
                                     "Pascual2023", "Redford2013"]

const _CASE05_ACTIONS = Symbol[:no_intervention, :litter_removal, :dsrna_spray,
                               :tolerant_replanting, :fast_flowering_breeding,
                               :mature_tree_ribozyme_graft]

"""
    ash_dieback_spec() -> CaseStudySpec

Return the complete literature-backed specification for Case Study 05
(`05_ash_dieback_interventions`): European ash (*Fraxinus excelsior*) woodland management
under *Hymenoscyphus fraxineus* dieback, covering foliar/litter dsRNA vaccination,
reversible fast-flowering polygenic breeding, standing mature-tree RNA grafts, and ARIA TA5
plural value-frame governance.

All 17 [`LiteratureParameter`](@ref) entries and 7 [`KnowledgeGap`](@ref) entries trace to
verified primary sources in `vignettes/references.bib`.
"""
function ash_dieback_spec()
    params = LiteratureParameter[LiteratureParameter(:uk_100yr_cost_gbp_bn,
                                                     "UK 100-year economic cost of ash dieback",
                                                     14.8, 12.3, 15.0, "GBP billion",
                                                     :empirical, ["Hill2019"],
                                                     "Great Britain Fraxinus excelsior woodlands and trees outside woodland",
                                                     "Hill et al. (2019) estimate £14.8 bn over 100 yr (~£15 bn headline; £7.6 bn in first 10 yr); lower bound £12.3 bn reflects £2.5 bn replanting mitigation."),
                                 LiteratureParameter(:ash_associated_species,
                                                     "UK ash-associated species richness",
                                                     955.0, 953.0, 955.0, "species",
                                                     :meta_analysis, ["Mitchell2014"],
                                                     "Great Britain ash-associated biota",
                                                     "953 species in initial JNCC synthesis updated to 955 ash-associated fungi, bryophytes, lichens, and invertebrates."),
                                 LiteratureParameter(:ash_obligate_species,
                                                     "UK obligate and highly ash-dependent species",
                                                     44.0, 44.0, 106.0, "species",
                                                     :meta_analysis, ["Mitchell2014"],
                                                     "Great Britain ash-associated biota",
                                                     "44 strictly obligate species (11 fungi, 29 invertebrates, 4 lichens); upper bound 106 adds 62 highly associated species."),
                                 LiteratureParameter(:european_max_mortality,
                                                     "Recorded epidemic mortality across European stands",
                                                     0.70, 0.69, 0.85, "proportion",
                                                     :meta_analysis, ["Coker2019"],
                                                     "Continental Europe Fraxinus excelsior stands",
                                                     "Up to 69-70% maximum mortality in semi-natural woodlands, 82% in naturally regenerated saplings, and 85% in plantations."),
                                 LiteratureParameter(:annual_symptomatic_mortality,
                                                     "Annual mortality hazard of symptomatic adult ash",
                                                     0.04, 0.02, 0.10, "yr^-1",
                                                     :meta_analysis,
                                                     ["Coker2019", "Fritsch2026"],
                                                     "European Fraxinus excelsior survival synthesis",
                                                     "Central symptomatic adult mortality hazard 0.04 yr^-1 spanning [0.02, 0.10] yr^-1 across European stands."),
                                 LiteratureParameter(:resistance_heritability,
                                                     "Narrow-sense heritability of dieback resistance",
                                                     0.45, 0.40, 0.49, "dimensionless",
                                                     :empirical,
                                                     ["Pliura2011", "Stocks2019",
                                                      "Harper2016"],
                                                     "Lithuanian progeny trials (24 European populations) and UK GWAS trials",
                                                     "h^2 = 0.40-0.49 +/- 0.03 for crown damage; polygenic architecture across 3,149 GWAS SNPs."),
                                 LiteratureParameter(:native_tolerant_fraction,
                                                     "Standing frequency of strongly tolerant wild trees",
                                                     0.03, 0.01, 0.05, "proportion",
                                                     :empirical,
                                                     ["Pliura2011", "Stocks2019"],
                                                     "European and UK wild ash stands",
                                                     "Approximately 1-5% of wild F. excelsior trees display robust tolerance under severe infection pressure."),
                                 LiteratureParameter(:gebv_prediction_accuracy,
                                                     "Genomic prediction accuracy for tree health",
                                                     0.67, 0.67, 0.90, "proportion",
                                                     :empirical, ["Stocks2019"],
                                                     "UK ash GWAS trials (1,250 pooled + 150 validation trees)",
                                                     "67% cross-validated accuracy with 10,000 SNPs; >90% accuracy for top 20% GEBVs from 200 SNPs."),
                                 LiteratureParameter(:wild_juvenile_selection_loss,
                                                     "Single-generation juvenile elimination by natural selection",
                                                     0.31, 0.25, 0.40, "proportion",
                                                     :empirical, ["Metheringham2025"],
                                                     "Marden Park Wood, UK (580 WGS trees: 128 adults, 452 juveniles)",
                                                     "Documented upward polygenic GEBV shift consistent with ~31% juvenile elimination."),
                                 LiteratureParameter(:spore_diffusion_coeff,
                                                     "Landscape spore diffusion coefficient (D)",
                                                     18.51, 10.0, 30.0, "km^2 yr^-1",
                                                     :empirical,
                                                     ["Fritsch2026", "Gross2014"],
                                                     "Mainland France national forest health survey (2008-2019)",
                                                     "PEOC MLE D = 18.51 km^2 yr^-1 with overdispersion refit uncertainty across [10, 30]."),
                                 LiteratureParameter(:summer_heat_cutoff_days,
                                                     "Summer heat threshold halting symptom progression",
                                                     21.5, 20.0, 23.0, "days yr^-1",
                                                     :empirical,
                                                     ["Fritsch2026", "Marcais2023"],
                                                     "France July-August days > 28 C",
                                                     "Above ~21.5 hot days per summer, new symptom progression halts; pathogen reproduction and host damage have distinct thermal niches."),
                                 LiteratureParameter(:dsrna_soil_dt50_days,
                                                     "Environmental half-life (DT50) of applied dsRNA in soil",
                                                     0.80, 0.60, 1.20, "days", :proxy_taxon,
                                                     ["Dubelman2014", "Parker2019"],
                                                     "US agricultural soils (DvSnf7 dsRNA proxy transferred to woodland ash litter)",
                                                     "DT50 = 14-29 h (0.58-1.21 d), DT90 < 35 h in silt loam, loamy sand, and clay loam; clay/organic adsorption slows microbial decay."),
                                 LiteratureParameter(:dsrna_in_planta_duration_yr,
                                                     "Duration of active in-planta dsRNA silencing in F. excelsior",
                                                     0.25, 0.04, 1.00, "yr", :knowledge_gap,
                                                     ["Qiao2021", "Dalakouras2020",
                                                      "Dubelman2014"],
                                                     "Unmeasured in field F. excelsior canopies",
                                                     "Exogenous SIGS persistence in herbaceous crops is days to weeks and uptake-limited, decoupling efficacy duration from soil DT50 assays."),
                                 LiteratureParameter(:nontarget_saprotroph_suppression,
                                                     "Fractional suppression of ash-litter saprotroph guild by dsRNA",
                                                     0.15, 0.00, 0.50, "proportion",
                                                     :knowledge_gap,
                                                     ["Cross2017", "Kosawang2023",
                                                      "Laubray2024", "Roberts2015"],
                                                     "Unmeasured in woodland field spray trials",
                                                     "Off-target silencing of rachis saprotrophs and native H. albidus slows litter breakdown and can inadvertently preserve H. fraxineus apothecial substrate."),
                                 LiteratureParameter(:tolerant_stock_rel_susceptibility,
                                                     "Relative field susceptibility of bred tolerant ash stock",
                                                     0.20, 0.05, 0.50, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Stocks2019", "Metheringham2025",
                                                      "Combes2024"],
                                                     "Unmeasured over multi-decade stand rotations",
                                                     "UK tolerant ash remains at archive/seed-orchard stage; multi-decade field durability against pathogen evolution is unmeasured."),
                                 LiteratureParameter(:natural_regeneration_rate,
                                                     "Long-term natural ash regeneration rate under dieback and browsing",
                                                     0.03, 0.01, 0.10, "yr^-1",
                                                     :knowledge_gap,
                                                     ["Turczanski2021", "Combes2024"],
                                                     "Unmeasured over multi-decade epidemic stand dynamics",
                                                     "Deer browsing and soil competition strongly suppress short-term recruitment; long-term stand-scale rate can reverse vaccine vs planting rankings."),
                                 LiteratureParameter(:rna_graft_field_efficacy,
                                                     "Protective efficacy of RNA-vaccination grafts in mature wild ash",
                                                     0.60, 0.10, 0.90, "proportion",
                                                     :knowledge_gap,
                                                     ["Wang2016", "Koch2016", "Combes2024"],
                                                     "Unmeasured ARIA TA1 concept in standing mature F. excelsior",
                                                     "Systemic phloem translocation, multi-year stability, and lesion suppression in mature wild trees lack field measurements.")]

    gaps = KnowledgeGap[KnowledgeGap(:ash_dsrna_in_planta_decay,
                                     :dsrna_in_planta_duration_yr,
                                     "Persistence of active RNAi silencing in mature F. excelsior foliage and shoots versus rapid soil microbial degradation (DT50 ~ 14-29 h).",
                                     "Sets re-application frequency, programme cost, and whether vaccination beats tolerant planting; soil persistence dossiers are uninformative about in-planta efficacy duration.",
                                     "EVPI/EVSI contrasting regulatory soil-DT50 assay against field in-planta persistence assay over an 8-state mechanistic decision problem.",
                                     "Time-series qPCR / sRNA sequencing and H. fraxineus lesion-challenge bioassays across 1-12 months post-application in sapling and mature ash canopies.",
                                     :high),
                        KnowledgeGap(:ash_nontarget_litter_feedback,
                                     :nontarget_saprotroph_suppression,
                                     "Realised field off-target silencing of ash-litter saprotrophs and harmless native H. albidus after woodland dsRNA sprays.",
                                     "Damaging litter decomposers slows rachis turnover, extending H. fraxineus apothecial persistence and feeding back positively onto next-season inoculum.",
                                     "Coupled environmental-reservoir MultiHostEnvModel reducing env_decay under saprotroph suppression, plus BiodiversityMetrics intactness penalty and EVPPI.",
                                     "Replicated woodland microplot spray trials combining ITS2 fungal metabarcoding of rachis succession, mass-loss litterbags, and apothecial counts.",
                                     :high),
                        KnowledgeGap(:ash_tolerant_stock_field_durability,
                                     :tolerant_stock_rel_susceptibility,
                                     "Multi-decade field survival, durable polygenic resistance against pathogen evolution, and nursery supply rate of genomic-selected vs fast-flowered ash stock.",
                                     "Determines the crossover decade where tolerant replanting overtakes standing-tree vaccination, and whether tissue-culture recalcitrance delays supply by >10 yr.",
                                     "Coupled MPM, EcoEvoMovingOptimumModel, and breeding-cycle bottleneck comparison contrasting conventional and fast-flowering timelines.",
                                     "Multi-site provenance and progeny field trials tracking crown health, stem collar lesions, and pathogen isolate virulence across 10+ years.",
                                     :high),
                        KnowledgeGap(:ash_longterm_regeneration, :natural_regeneration_rate,
                                     "Long-term natural regeneration rate of F. excelsior in dieback-affected woodlands under deer browsing and canopy-gap competition.",
                                     "High natural regeneration accelerates endogenous polygenic rescue and can shift optimal allocation from replanting toward protecting existing seed-bearing mature trees.",
                                     "MPM stage fecundity/recruitment parameterisation and stochastic PVA persistence across natural regeneration rates.",
                                     "Repeat permanent-plot seedling and sapling recruitment censuses paired with deer exclosures across British woodland soil and canopy-gap gradients.",
                                     :high),
                        KnowledgeGap(:ash_rna_graft_mature_trees, :rna_graft_field_efficacy,
                                     "Systemic phloem transport, multi-year stability, and dieback-protection efficacy of RNA-vaccination grafts or standing-tree RNA devices in mature wild F. excelsior.",
                                     "Only standing-tree interventions can safeguard veteran trees hosting the 44 obligate ash species before canopy collapse; failure reverts protection to slow next-generation replacement.",
                                     "Explicit uncertainty axis in the 8-state decision problem, EVPPI ranking, and credal-set sensitivity against dsRNA spray and tolerant breeding.",
                                     "Contained greenhouse grafting trials on mature F. excelsior scions tracking systemic sRNA titres, vascular spread, and challenge-inoculation lesion progression across dormancy cycles.",
                                     :high),
                        KnowledgeGap(:ash_fast_flowering_segregant_bottleneck, :structural,
                                     "Genotype-by-regenerability trade-off and residual linkage drag or T-DNA screening false negatives in reversible fast-flowering ash breeding cycles.",
                                     "Selecting parents for tissue-culture regenerability rather than genomic breeding value erodes genetic gain per cycle and compresses breeding-cycle Ne.",
                                     "EffectivePopulationSize bottleneck_ne and bottleneck_calendar_retention comparing conventional wide-pool breeding against fast-flowering compressed cycles.",
                                     "Parallel transformation and somatic-embryogenesis regeneration screen across GEBV-ranked ash genotypes paired with whole-genome T-DNA junction sequencing verification.",
                                     :medium),
                        KnowledgeGap(:ash_plural_value_frames, :structural,
                                     "Normative disagreement across woodland stakeholders (ARIA TA5) weighting instrumental timber/safety costs, obligate biodiversity preservation, and relational/naturalness objections to molecular interventions.",
                                     "Preference weights alone reverse optimal policies between dsRNA spraying, RNA grafts, conventional selective breeding, and assisted natural regeneration even with fixed ecological parameters.",
                                     "SocioEcologicalGames PROMETHEE II under three plural value frames plus Condorcet and Schulze social-choice aggregation across stakeholder profiles.",
                                     "Structured deliberative multicriteria value elicitation (Q-methodology and discrete choice experiments) across UK woodland owners, forestry agencies, conservation NGOs, and local communities.",
                                     :high)]

    return CaseStudySpec(:ash_dieback, "05_ash_dieback_interventions",
                         "Ash Dieback (Hymenoscyphus fraxineus) Multi-Scale Management",
                         "European ash (Fraxinus excelsior) woodlands and trees outside woodland infected by invasive Hymenoscyphus fraxineus, interacting with leaf-litter saprotrophic fungi (including native H. albidus), obligate ash-associated biota, and vertebrate browsers.",
                         "Great Britain and continental Europe (UK woodland inventories, Marden Park Wood, Lithuanian progeny trials, French national forest health survey).",
                         String["ARIA TA1 — Vaccinating trees: engineering RNAi-based protection against emerging fungal diseases (Cardiff University)",
                                "ARIA TA1 — Accelerated adaptation via reversible modification of flowering time in trees (Rothamsted Research & RBG Kew)",
                                "ARIA TA1 — Pathogen-resistant mature wild trees via RNA-vaccination grafts / standing-tree RNA devices (Syntato)",
                                "ARIA TA5 — Ethics + Social Responsibility: Governing novel conservation through plural value frames (University of Reading & RBGE)"],
                         Symbol[:MatrixProjectionModels, :WildlifeEpidemiology,
                                :EffectivePopulationSize, :PopulationViability,
                                :BiodiversityMetrics, :SocioEcologicalGames,
                                :DecisionAnalysis, :ResilienceCore, :EcologicalInterfaces],
                         Symbol[:AshDieback, :CategoricalEcology], params, gaps,
                         copy(_CASE05_KEY_CITATIONS),
                         "Evaluates multi-scale interventions against ash dieback across fungal inoculum dynamics, litter-saprotroph feedback, stage-structured woodland demography, fast-flowering breeding bottlenecks, obligate biodiversity intactness, ARIA TA5 plural value frames, and value of information distinguishing in-planta dsRNA longevity from regulatory soil DT50 proxies.")
end

"""
    ash_dieback_scenario(; horizon=50, initial_stems=1000.0, summer_hot_days=10.0,
                           pva_reps=120, in_planta_duration_yr=nothing,
                           saprotroph_suppression=nothing,
                           tolerant_rel_susceptibility=nothing,
                           natural_regeneration=nothing,
                           rna_graft_efficacy=nothing) -> NamedTuple

Build a validated parameter configuration for Case Study 05 (`ash_dieback`), defaulting
every empirical, proxy, and knowledge-gap parameter to its baseline value in
[`ash_dieback_spec`](@ref). Keyword overrides allow stress-testing key unresolved gaps
(in-planta dsRNA duration, litter saprotroph suppression, tolerant-stock durability, natural
regeneration rate, and mature-tree RNA-graft efficacy).
"""
function ash_dieback_scenario(; horizon::Integer=50, initial_stems::Real=1000.0,
                              summer_hot_days::Real=10.0, pva_reps::Integer=120,
                              in_planta_duration_yr::Union{Nothing,Real}=nothing,
                              saprotroph_suppression::Union{Nothing,Real}=nothing,
                              tolerant_rel_susceptibility::Union{Nothing,Real}=nothing,
                              natural_regeneration::Union{Nothing,Real}=nothing,
                              rna_graft_efficacy::Union{Nothing,Real}=nothing)
    spec = ash_dieback_spec()
    H = Int(horizon)
    H >= 5 || throw(ArgumentError("horizon must be >= 5 years, got $horizon"))
    N0 = Float64(initial_stems)
    N0 > 0.0 || throw(ArgumentError("initial_stems must be positive, got $initial_stems"))
    reps = Int(pva_reps)
    reps >= 20 || throw(ArgumentError("pva_reps must be >= 20, got $pva_reps"))

    mu_symp = parameter_value(spec, :annual_symptomatic_mortality)
    h2 = parameter_value(spec, :resistance_heritability)
    tol_frac = parameter_value(spec, :native_tolerant_fraction)
    gebv_acc = parameter_value(spec, :gebv_prediction_accuracy)
    juv_sel = parameter_value(spec, :wild_juvenile_selection_loss)
    heat_cut = parameter_value(spec, :summer_heat_cutoff_days)
    soil_dt50 = parameter_value(spec, :dsrna_soil_dt50_days)
    in_planta = in_planta_duration_yr === nothing ?
                parameter_value(spec, :dsrna_in_planta_duration_yr) :
                Float64(in_planta_duration_yr)
    sap_supp = saprotroph_suppression === nothing ?
               parameter_value(spec, :nontarget_saprotroph_suppression) :
               Float64(saprotroph_suppression)
    tol_susc = tolerant_rel_susceptibility === nothing ?
               parameter_value(spec, :tolerant_stock_rel_susceptibility) :
               Float64(tolerant_rel_susceptibility)
    nat_regen = natural_regeneration === nothing ?
                parameter_value(spec, :natural_regeneration_rate) :
                Float64(natural_regeneration)
    graft_eff = rna_graft_efficacy === nothing ?
                parameter_value(spec, :rna_graft_field_efficacy) :
                Float64(rna_graft_efficacy)

    (0.01 <= in_planta <= 2.0) ||
        throw(ArgumentError("in_planta_duration_yr must lie in [0.01, 2.0]"))
    (0.0 <= sap_supp <= 1.0) ||
        throw(ArgumentError("saprotroph_suppression must lie in [0, 1]"))
    (0.01 <= tol_susc <= 1.0) ||
        throw(ArgumentError("tolerant_rel_susceptibility must lie in [0.01, 1.0]"))
    (0.0 <= nat_regen <= 0.3) ||
        throw(ArgumentError("natural_regeneration must lie in [0, 0.3]"))
    (0.0 <= graft_eff <= 1.0) ||
        throw(ArgumentError("rna_graft_efficacy must lie in [0, 1]"))

    # Thermal modulation factor f(T) = max(0, 1 - T / gamma)^kappa (Fritsch2026, kappa = 0.056)
    heat_factor = summer_hot_days >= heat_cut ? 0.05 :
                  max(0.05, (1.0 - Float64(summer_hot_days) / heat_cut)^0.056)

    return (; spec, horizon=H, initial_stems=N0, summer_hot_days=Float64(summer_hot_days),
            heat_factor, pva_reps=reps, annual_symptomatic_mortality=mu_symp,
            resistance_heritability=h2, native_tolerant_fraction=tol_frac,
            gebv_prediction_accuracy=gebv_acc, wild_juvenile_selection_loss=juv_sel,
            summer_heat_cutoff_days=heat_cut, dsrna_soil_dt50_days=soil_dt50,
            dsrna_in_planta_duration_yr=in_planta,
            nontarget_saprotroph_suppression=sap_supp,
            tolerant_stock_rel_susceptibility=tol_susc,
            natural_regeneration_rate=nat_regen, rna_graft_field_efficacy=graft_eff,
            uk_100yr_cost_gbp_bn=parameter_value(spec, :uk_100yr_cost_gbp_bn),
            ash_associated_species=parameter_value(spec, :ash_associated_species),
            ash_obligate_species=parameter_value(spec, :ash_obligate_species))
end

# Build environmental-reservoir fungal transmission model for one intervention & parameter state.
function _case05_epi_model(action::Symbol, scen;
                           in_planta_dur::Float64=scen.dsrna_in_planta_duration_yr,
                           sap_supp::Float64=scen.nontarget_saprotroph_suppression,
                           tol_susc::Float64=scen.tolerant_stock_rel_susceptibility,
                           graft_eff::Float64=scen.rna_graft_field_efficacy)
    # Two host classes: susceptible wild stock and tolerant/bred stock, plus rachis spore pool W.
    base_tol_share = scen.native_tolerant_fraction
    tol_share = if action === :tolerant_replanting
        0.28
    elseif action === :fast_flowering_breeding
        0.48
    else
        base_tol_share
    end
    N_s = 1.0 - tol_share
    N_t = tol_share

    # Environmental uptake and apothecial rachis turnover (Laubray2024; Kosawang2023)
    base_env_trans = 0.42 * scen.heat_factor
    base_env_decay = 0.85  # yr^-1 baseline rachis decomposition
    base_shedding = 0.72
    biosec = 0.0
    vacc_s = 0.0
    mu_dis_s = scen.annual_symptomatic_mortality
    mu_dis_t = scen.annual_symptomatic_mortality * tol_susc

    if action === :litter_removal
        # Mechanical rachis clearance cuts inoculum shedding and speeds litter removal
        biosec = 0.48
        base_env_decay *= 1.35
    elseif action === :dsrna_spray
        # Foliar SIGS efficacy scales saturatingly with in-planta persistence duration;
        # off-target saprotroph suppression slows rachis decomposition (positive inoculum feedback!)
        silencing_eff = clamp(in_planta_dur / (in_planta_dur + 0.35), 0.05, 0.78)
        base_env_trans *= (1.0 - 0.80 * silencing_eff)
        base_env_decay *= (1.0 - 0.65 * sap_supp)
        mu_dis_s *= (1.0 - 0.45 * silencing_eff)
    elseif action === :mature_tree_ribozyme_graft
        # Standing-tree RNA vaccination protects mature trees without litter-saprotroph off-target harm
        vacc_s = 0.14 * graft_eff
        base_env_trans *= (1.0 - 0.55 * graft_eff)
        mu_dis_s *= (1.0 - 0.65 * graft_eff)
    end

    beta_direct = [0.04 0.02; 0.02*tol_susc 0.01*tol_susc] .* scen.heat_factor
    env_tr = Float64[base_env_trans, base_env_trans * tol_susc]
    shed = Float64[base_shedding, base_shedding * (0.35 + 0.65 * tol_susc)]

    return WildlifeEpidemiology.MultiHostEnvModel(;
                                                  species_names=[:susceptible_ash,
                                                                 :tolerant_ash],
                                                  compartment_type=:SIRS,
                                                  transmission_mode=:density,
                                                  beta=beta_direct,
                                                  gamma=[0.04, 0.12],
                                                  omega=[0.08, 0.04],
                                                  mu=[0.012, 0.012],
                                                  recruitment=[0.012 * N_s, 0.012 * N_t],
                                                  alpha=[mu_dis_s, mu_dis_t],
                                                  vaccination_rate=[vacc_s, 0.0],
                                                  shedding=shed,
                                                  env_transmission=env_tr,
                                                  env_decay=max(0.15, base_env_decay),
                                                  biosecurity_reduction=biosec,
                                                  W0=0.25,
                                                  has_environment=true,
                                                  S0=[0.88 * N_s, 0.94 * N_t],
                                                  I0=[0.10 * N_s, 0.04 * N_t],
                                                  R0=[0.02 * N_s, 0.02 * N_t])
end

# Build 4-stage Fraxinus excelsior woodland MPM: [:seedling, :sapling, :mature_healthy, :mature_symptomatic]
function _case05_woodland_mpm(action::Symbol, epi_r0::Float64, mean_inf::Float64, scen;
                              in_planta_dur::Float64=scen.dsrna_in_planta_duration_yr,
                              tol_susc::Float64=scen.tolerant_stock_rel_susceptibility,
                              nat_regen::Float64=scen.natural_regeneration_rate,
                              graft_eff::Float64=scen.rna_graft_field_efficacy)
    # Disease infection hazard from healthy mature -> symptomatic mature
    h_inf = clamp(0.03 + 0.18 * mean_inf + 0.015 * max(0.0, epi_r0 - 1.0), 0.01, 0.40)
    mu_symp = scen.annual_symptomatic_mortality
    juv_loss = scen.wild_juvenile_selection_loss

    # Intervention-specific demographic modifications
    planting_boost = 0.0
    sapling_mort_mod = 1.0
    adult_symp_mod = 1.0
    recov = 0.02

    if action === :litter_removal
        h_inf *= 0.72
        sapling_mort_mod = 0.85
    elseif action === :dsrna_spray
        silencing_eff = clamp(in_planta_dur / (in_planta_dur + 0.22), 0.05, 0.82)
        h_inf *= (1.0 - 0.78 * silencing_eff)
        sapling_mort_mod = 1.0 - 0.55 * silencing_eff
        adult_symp_mod = 1.0 - 0.65 * silencing_eff
        recov = 0.02 + 0.09 * silencing_eff
    elseif action === :tolerant_replanting
        planting_boost = 0.16
        sapling_mort_mod = 0.45 + 0.55 * tol_susc
        h_inf *= (0.76 + 0.24 * tol_susc)
    elseif action === :fast_flowering_breeding
        planting_boost = 0.26
        sapling_mort_mod = 0.35 + 0.65 * tol_susc
        h_inf *= (0.66 + 0.34 * tol_susc)
    elseif action === :mature_tree_ribozyme_graft
        h_inf *= (1.0 - 0.76 * graft_eff)
        adult_symp_mod = 1.0 - 0.80 * graft_eff
        recov = 0.02 + 0.12 * graft_eff
    end

    # Stage survival & transitions (columns sum <= 1)
    s_seed = clamp(0.62 * (1.0 - 0.45 * juv_loss * sapling_mort_mod), 0.20, 0.75)
    g_seed = 0.22 * s_seed
    p_seed = s_seed - g_seed

    s_sap = clamp(0.84 * (1.0 - 0.38 * juv_loss * sapling_mort_mod), 0.35, 0.90)
    g_sap = 0.12 * s_sap
    p_sap = s_sap - g_sap

    s_mh = 0.975
    stay_mh = s_mh * (1.0 - h_inf)
    inf_mh = s_mh * h_inf

    s_ms = clamp(1.0 - 0.015 - mu_symp * adult_symp_mod, 0.55, 0.98)
    rec_ms = s_ms * recov
    stay_ms = s_ms - rec_ms

    U = [p_seed 0.0 0.0 0.0;
         g_seed p_sap 0.0 0.0;
         0.0 g_sap stay_mh rec_ms;
         0.0 0.0 inf_mh stay_ms]

    # Effective seedling recruitment per mature tree (natural regeneration + nursery planting)
    f_healthy = 4.2 * nat_regen + planting_boost
    f_symp = 1.4 * nat_regen + 0.35 * planting_boost
    F = zeros(Float64, 4, 4)
    F[1, 3] = f_healthy
    F[1, 4] = f_symp

    return MatrixProjectionModels.MatrixProjectionModel(U, F;
                                                        stage_names=[:seedling, :sapling,
                                                                     :mature_healthy,
                                                                     :mature_symptomatic])
end

# Compute ecological & socioeconomic evaluation for a single (action, parameter state) pair.
function _case05_evaluate_action(action::Symbol, scen;
                                 in_planta_dur::Float64=scen.dsrna_in_planta_duration_yr,
                                 sap_supp::Float64=scen.nontarget_saprotroph_suppression,
                                 tol_susc::Float64=scen.tolerant_stock_rel_susceptibility,
                                 nat_regen::Float64=scen.natural_regeneration_rate,
                                 graft_eff::Float64=scen.rna_graft_field_efficacy)
    epi = _case05_epi_model(action, scen; in_planta_dur, sap_supp, tol_susc, graft_eff)
    ngm = WildlifeEpidemiology.multihost_ngm(epi)
    sim = WildlifeEpidemiology.simulate_multihost(epi; tspan=(0.0, 25.0), dt=0.25)
    mean_inf = mean(sum(sim.I; dims=2))

    mpm = _case05_woodland_mpm(action, ngm.r0, mean_inf, scen; in_planta_dur, tol_susc,
                               nat_regen, graft_eff)
    n0 = scen.initial_stems .* Float64[0.25, 0.20, 0.45, 0.10]
    prob_mpm = MatrixProjectionModels.MPMProblem(mpm, n0, (0, scen.horizon))
    sol_mpm = MatrixProjectionModels.solve(prob_mpm,
                                           MatrixProjectionModels.DirectIteration())

    mature_traj = Float64[u[3] + 0.55 * u[4] for u in sol_mpm.u]
    ref_mature = mature_traj[1]
    canopy_ret = clamp(mature_traj[end] / ref_mature, 0.0, 1.5)
    veteran_healthy_frac = clamp(sol_mpm.u[end][3] / max(ref_mature, 1e-9), 0.0, 1.5)

    # ResilienceCore recovery debt over the 50-year mature canopy trajectory
    rec_traj = ResilienceCore.RecoveryTrajectory(Float64.(sol_mpm.t), mature_traj,
                                                 ref_mature)
    debt_est = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.RecoveryDebtResilience(;
                                                                                                    normalized=true),
                                                        rec_traj)

    # BiodiversityMetrics: 4 Mitchell2014 + saprotroph guilds across 2 woodland strata
    # Guild richness weights: obligate (44), highly associated (62), other associated (849), saprotrophs (120)
    sap_intact = action === :dsrna_spray ? clamp(1.0 - sap_supp, 0.25, 1.0) :
                 (action === :litter_removal ? 0.72 : 0.96)
    # Obligate species strongly require surviving standing mature/veteran ash canopies (Mitchell2014).
    # Next-generation planting/breeding faces a multi-decade veteran-habitat gap before saplings
    # develop mature bark/deadwood microhabitats, whereas standing-tree protection preserves veterans.
    obligate_mature_surv = if action === :mature_tree_ribozyme_graft
        clamp(0.24 + 0.40 * min(1.0, veteran_healthy_frac) + 0.46 * graft_eff, 0.15, 0.98)
    elseif action === :dsrna_spray
        silencing_eff = clamp(in_planta_dur / (in_planta_dur + 0.22), 0.05, 0.82)
        clamp(0.22 + 0.40 * min(1.0, veteran_healthy_frac) + 0.42 * silencing_eff -
              0.28 * sap_supp, 0.15, 0.96)
    elseif action === :fast_flowering_breeding || action === :tolerant_replanting
        clamp(0.22 + 0.36 * min(1.0, veteran_healthy_frac), 0.15, 0.62)
    else
        clamp(0.20 + 0.65 * min(1.0, veteran_healthy_frac), 0.15, 0.90)
    end
    highly_assoc_surv = clamp(0.35 + 0.65 * min(1.0, canopy_ret), 0.25, 1.0)
    other_assoc_surv = clamp(0.60 + 0.40 * min(1.0, canopy_ret), 0.50, 1.0)

    # Impact ratios across [core_woodland (70% area), hedgerow_trees_outside_woodland (30% area)]
    impact_ratios = [obligate_mature_surv 0.85*obligate_mature_surv;
                     highly_assoc_surv 0.90*highly_assoc_surv;
                     other_assoc_surv 0.95*other_assoc_surv;
                     sap_intact 0.95*sap_intact]
    richness_weights = Float64[scen.ash_obligate_species, 62.0,
                               scen.ash_associated_species - scen.ash_obligate_species - 62.0,
                               120.0]
    bii_res = BiodiversityMetrics.biodiversity_intactness_index(impact_ratios, [0.70, 0.30],
                                                                richness_weights;
                                                                cap_at_one=true,
                                                                group_labels=[:obligate_ash,
                                                                              :highly_associated,
                                                                              :general_associated,
                                                                              :litter_saprotrophs],
                                                                landuse_labels=[:woodland,
                                                                                :trees_outside_woodland])
    guild_abund = Float64[obligate_mature_surv * 44.0, highly_assoc_surv * 62.0,
                          other_assoc_surv * 849.0, sap_intact * 120.0]
    hill_q1 = BiodiversityMetrics.hill_number(guild_abund, 1.0)

    # Programme economic cost (scaled relative to UK £14.8bn baseline; Hill2019) & social acceptability
    # Re-application frequency for dsRNA spray rises inversely with in-planta persistence!
    reapps_per_yr = clamp(0.5 / max(in_planta_dur, 0.04), 0.5, 6.0)
    cost_index = if action === :no_intervention
        0.0
    elseif action === :litter_removal
        0.16
    elseif action === :dsrna_spray
        0.08 + 0.085 * reapps_per_yr
    elseif action === :tolerant_replanting
        0.20
    elseif action === :fast_flowering_breeding
        0.24
    else # :mature_tree_ribozyme_graft
        0.34
    end

    acceptability = if action === :no_intervention
        0.65
    elseif action === :litter_removal
        0.82
    elseif action === :dsrna_spray
        clamp(0.56 - 0.30 * sap_supp, 0.20, 0.70)
    elseif action === :tolerant_replanting
        0.90
    elseif action === :fast_flowering_breeding
        0.74
    else # :mature_tree_ribozyme_graft
        0.52
    end

    # Composite net ecological-economic payoff (higher is better)
    # Balances canopy preservation, veteran obligate biodiversity, saprotroph integrity, minus programme cost
    payoff = 34.0 * min(1.15, canopy_ret) + 46.0 * obligate_mature_surv +
             24.0 * sap_intact + 10.0 * bii_res.bii - 32.0 * cost_index

    return (; action, r0=ngm.r0, mean_infection=mean_inf, final_W=sim.W[end],
            mpm, lambda=MatrixProjectionModels.lambda(mpm),
            net_repro=MatrixProjectionModels.net_repro_rate(mpm),
            gen_time=MatrixProjectionModels.gen_time(mpm.U, mpm.F; method=:R0),
            damping_ratio=MatrixProjectionModels.damping_ratio(mpm),
            canopy_retention=canopy_ret, veteran_healthy_frac,
            recovery_debt=debt_est.value, bii=bii_res.bii, hill_q1,
            obligate_intactness=obligate_mature_surv, saprotroph_intactness=sap_intact,
            cost_index, acceptability, payoff, mpm_solution=sol_mpm, epi_sim=sim)
end

"""
    run_ash_dieback(; seed=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 05 analysis for European ash dieback across 6 management
portfolios (`:no_intervention`, `:litter_removal`, `:dsrna_spray`, `:tolerant_replanting`,
`:fast_flowering_breeding`, `:mature_tree_ribozyme_graft`), integrating:

1. `WildlifeEpidemiology`: environmental-reservoir fungal transmission (`MultiHostEnvModel`,
   `multihost_ngm`) with explicit off-target litter-saprotroph decay feedback.
2. `MatrixProjectionModels` & `ResilienceCore`: 4-stage *Fraxinus excelsior* woodland MPM,
   asymptotic growth, generation time, and 50-year canopy recovery debt.
3. `EffectivePopulationSize` & `PopulationViability`: polygenic resistance `lande_response`,
   fast-flowering vs conventional breeding bottleneck (`bottleneck_ne`), eco-evolutionary
   `EcoEvoMovingOptimumModel`, and stochastic PVA persistence.
4. `BiodiversityMetrics`: Scholes–Biggs Biodiversity Intactness Index across `Mitchell2014`
   obligate/associated ash guilds and rachis saprotrophs.
5. `SocioEcologicalGames`: ARIA TA5 plural value-frame PROMETHEE II outranking and
   Condorcet / Schulze social-choice aggregation.
6. `DecisionAnalysis`: 8-state uncertainty payoff table, `MaxExpectedUtility`,
   `MinimaxRegret`, `GammaMaximin` over a `CredalSet`, `evpi`, `evppi`, and `evsi`
   contrasting a regulatory soil-`DT50` dossier against a field in-planta dsRNA longevity
   and saprotroph bioassay.
"""
function run_ash_dieback(; seed::Integer=2026, kwargs...)
    scen = ash_dieback_scenario(; kwargs...)
    spec = scen.spec

    # Stage 1 & 2 & 4: Evaluate all 6 actions at baseline scenario parameters
    action_evals = Dict{Symbol,Any}()
    for a in _CASE05_ACTIONS
        action_evals[a] = _case05_evaluate_action(a, scen)
    end
    base_eval = action_evals[:no_intervention]
    base_op = ResilienceCore.linearise(base_eval.mpm)
    base_asymp_res = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.AsymptoticResilience(),
                                                              base_op)

    # Saprotroph feedback diagnostic: dsRNA spray with zero vs high saprotroph suppression
    spray_clean = _case05_evaluate_action(:dsrna_spray, scen; sap_supp=0.0)
    spray_harm = _case05_evaluate_action(:dsrna_spray, scen; sap_supp=0.45)

    # Stage 3: Polygenic resistance response, fast-flowering breeding bottleneck, & PVA
    # 2-trait G-matrix: [crown_health_tolerance, growth_vigour] (h^2 = 0.45, Pliura2011; Stocks2019)
    h2 = scen.resistance_heritability
    G_ash = [h2 -0.06; -0.06 0.32]
    beta_sel = [0.65 * scen.gebv_prediction_accuracy, 0.15]
    cov_spec = EffectivePopulationSize.GeneticCovarianceSpec(G_ash, beta_sel;
                                                             trait_names=[:dieback_tolerance,
                                                                          :stem_vigour],
                                                             environment=:epidemic_woodland)
    delta_z = EffectivePopulationSize.lande_response(cov_spec)
    evolv = EffectivePopulationSize.evolvability(cov_spec)

    # Compare conventional breeding (15-yr gen time, wide parent pool Ne=60) vs
    # fast-flowering breeding (Flachowsky2011; Capuana2007: 2.5-yr gen time, regenerability bottleneck Ne=14)
    conv_bn = EffectivePopulationSize.bottleneck_ne([60.0, 58.0, 55.0];
                                                    generation_length=15.0)
    ff_bn = EffectivePopulationSize.bottleneck_ne([14.0, 14.0, 16.0, 18.0, 22.0, 28.0];
                                                  generation_length=2.5)
    ff_cal_ret = EffectivePopulationSize.bottleneck_calendar_retention(ff_bn.exact_estimate.value,
                                                                       15.0;
                                                                       generation_length=2.5)

    # Coupled eco-evolutionary resistance tracking (wild natural selection vs fast-flowering assisted)
    ecoevo_wild = EffectivePopulationSize.EcoEvoMovingOptimumModel(; r_max=0.22, omega2=4.5,
                                                                   V_E=0.55, V_M=0.004,
                                                                   carrying_capacity=scen.initial_stems,
                                                                   optimum_speed=0.12,
                                                                   theta0=1.2, N0=450.0,
                                                                   z0=0.0, V_A0=h2,
                                                                   ne_definition=EffectivePopulationSize.ProportionalEffectiveSize(0.25),
                                                                   tspan=(0.0,
                                                                          Float64(scen.horizon)))
    ecoevo_traj_wild = EffectivePopulationSize.simulate_eco_evo(ecoevo_wild; dt=0.5)
    ecoevo_assisted = EcologicalInterfaces.apply_action(ecoevo_wild,
                                                        EffectivePopulationSize.AssistedGeneFlowAction(;
                                                                                                       V_A_boost=0.08,
                                                                                                       lag_reduction=0.65,
                                                                                                       N0_boost=80.0))
    ecoevo_traj_assisted = EffectivePopulationSize.simulate_eco_evo(ecoevo_assisted; dt=0.5)

    # Stochastic PVA comparing no_intervention vs fast_flowering_breeding vs mature_tree_ribozyme_graft
    pva_results = Dict{Symbol,PopulationViability.PVAResult}()
    for (idx, a) in enumerate((:no_intervention, :dsrna_spray, :fast_flowering_breeding,
                               :mature_tree_ribozyme_graft))
        ev = action_evals[a]
        pva_model = PopulationViability.StochasticPVAModel(ev.mpm.U, ev.mpm.F;
                                                           stage_names=ev.mpm.stage_names,
                                                           demographic_stochasticity=true,
                                                           env_sd_survival=0.18,
                                                           env_sd_fecundity=0.25,
                                                           catastrophe_prob=0.03,
                                                           catastrophe_survival_mult=0.75,
                                                           density_dependence=:beverton_holt,
                                                           carrying_capacity=1.6 *
                                                                             scen.initial_stems)
        n0_pva = scen.initial_stems .* Float64[0.25, 0.20, 0.45, 0.10]
        pva_results[a] = PopulationViability.simulate_pva(pva_model; n0=n0_pva,
                                                          horizon=scen.horizon,
                                                          n_reps=scen.pva_reps,
                                                          quasi_extinction_threshold=150.0,
                                                          rng=Xoshiro(Int(seed) + 100 * idx))
    end

    # Stage 5: ARIA TA5 Plural Value Frames via SocioEcologicalGames PROMETHEE II & Schulze
    # Criteria: [canopy_retention, obligate_intactness, saprotroph_intactness, acceptability_net_cost]
    mcda_mat = Matrix{Float64}(undef, length(_CASE05_ACTIONS), 4)
    for (i, a) in enumerate(_CASE05_ACTIONS)
        ev = action_evals[a]
        mcda_mat[i, 1] = ev.canopy_retention
        mcda_mat[i, 2] = ev.obligate_intactness
        mcda_mat[i, 3] = ev.saprotroph_intactness
        mcda_mat[i, 4] = ev.acceptability - 0.55 * ev.cost_index
    end
    criteria = [:canopy_retention, :obligate_biodiversity, :saprotroph_safety,
                :social_cost_acceptability]

    prom_forestry = SocioEcologicalGames.promethee(mcda_mat, [0.55, 0.15, 0.10, 0.20];
                                                   preference_fn=:linear, q=0.02, p=:range,
                                                   alternatives=_CASE05_ACTIONS,
                                                   criteria=criteria)
    prom_biodiv = SocioEcologicalGames.promethee(mcda_mat, [0.20, 0.55, 0.15, 0.10];
                                                 preference_fn=:linear, q=0.02, p=:range,
                                                 alternatives=_CASE05_ACTIONS,
                                                 criteria=criteria)
    prom_precaut = SocioEcologicalGames.promethee(mcda_mat, [0.10, 0.20, 0.30, 0.40];
                                                  preference_fn=:linear, q=0.02, p=:range,
                                                  alternatives=_CASE05_ACTIONS,
                                                  criteria=criteria)

    stakeholder_scores = vcat(permutedims(prom_forestry.phi_net),
                              permutedims(prom_biodiv.phi_net),
                              permutedims(prom_precaut.phi_net))
    d_pair = SocioEcologicalGames.pairwise_preferences_from_scores(stakeholder_scores;
                                                                   weights=[0.35, 0.35,
                                                                            0.30])
    cond_win = SocioEcologicalGames.condorcet_winner(d_pair; alternatives=_CASE05_ACTIONS)
    schulze_res = SocioEcologicalGames.schulze_ranking(d_pair; alternatives=_CASE05_ACTIONS)

    # Stage 6: DecisionAnalysis across the 8 joint knowledge-gap states
    # Axes: in_planta_duration (short 0.08 vs long 0.80), saprotroph_harm (low 0.04 vs high 0.42),
    #       graft_efficacy (low 0.20 vs high 0.82)
    dur_levels = [(:short_dur, 0.08), (:long_dur, 0.80)]
    sap_levels = [(:low_sap_harm, 0.04), (:high_sap_harm, 0.42)]
    graft_levels = [(:low_graft, 0.20), (:high_graft, 0.82)]

    state_labels = Symbol[]
    part_dur = Symbol[]
    part_sap = Symbol[]
    part_graft = Symbol[]
    state_params = NamedTuple[]
    for (dl, dv) in dur_levels, (sl, sv) in sap_levels, (gl, gv) in graft_levels
        push!(state_labels, Symbol(dl, :_, sl, :_, gl))
        push!(part_dur, dl)
        push!(part_sap, sl)
        push!(part_graft, gl)
        push!(state_params, (; dur=dv, sap=sv, graft=gv))
    end

    n_act = length(_CASE05_ACTIONS)
    n_st = length(state_labels)
    Q = Matrix{Float64}(undef, n_act, n_st)
    for (j, sp) in enumerate(state_params)
        for (i, a) in enumerate(_CASE05_ACTIONS)
            ev = _case05_evaluate_action(a, scen; in_planta_dur=sp.dur, sap_supp=sp.sap,
                                         graft_eff=sp.graft)
            Q[i, j] = ev.payoff
        end
    end

    # Baseline prior: uncertain across the 3 unresolved gaps (slightly skewed toward shorter in-planta duration)
    p_dur = Dict(:short_dur => 0.60, :long_dur => 0.40)
    p_sap = Dict(:low_sap_harm => 0.55, :high_sap_harm => 0.45)
    p_graft = Dict(:low_graft => 0.45, :high_graft => 0.55)
    prior_probs = Float64[p_dur[part_dur[j]] * p_sap[part_sap[j]] * p_graft[part_graft[j]]
                          for j in 1:n_st]
    prior_probs ./= sum(prior_probs)

    pt = DecisionAnalysis.PayoffTable(_CASE05_ACTIONS, state_labels, Q)
    dp = DecisionAnalysis.DecisionProblem(pt,
                                          DecisionAnalysis.FiniteBelief(state_labels,
                                                                        prior_probs);
                                          baseline=:no_intervention)

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    mmr_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    # Credal set contrasting biotech-optimistic vs precautionary-ecological priors
    p_opt = Float64[(part_dur[j] === :long_dur ? 0.75 : 0.25) *
                    (part_sap[j] === :low_sap_harm ? 0.80 : 0.20) *
                    (part_graft[j] === :high_graft ? 0.80 : 0.20) for j in 1:n_st]
    p_opt ./= sum(p_opt)
    p_prec = Float64[(part_dur[j] === :short_dur ? 0.85 : 0.15) *
                     (part_sap[j] === :high_sap_harm ? 0.75 : 0.25) *
                     (part_graft[j] === :low_graft ? 0.75 : 0.25) for j in 1:n_st]
    p_prec ./= sum(p_prec)
    credal = DecisionAnalysis.CredalSet(state_labels, [prior_probs, p_opt, p_prec])
    dp_credal = DecisionAnalysis.DecisionProblem(pt, credal; baseline=:no_intervention)
    gmax_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    eadm_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.EAdmissible())
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal)

    # Exact VOI: EVPI, EVPPI per knowledge gap, and EVSI contrasting soil-DT50 vs field in-planta assay
    evpi_val = DecisionAnalysis.evpi(dp)
    evppi_dur = DecisionAnalysis.evppi(dp, part_dur)
    evppi_sap = DecisionAnalysis.evppi(dp, part_sap)
    evppi_graft = DecisionAnalysis.evppi(dp, part_graft)

    # Experiment 1: Standard regulatory soil DT50 assay (Dubelman2014) — nearly uninformative
    # about in-planta foliage longevity or graft efficacy (0.52 / 0.48 near-noise split).
    L_soil = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_fast = part_dur[j] === :short_dur ? 0.52 : 0.48
        L_soil[1, j] = p_fast
        L_soil[2, j] = 1.0 - p_fast
    end
    exp_soil_dt50 = DecisionAnalysis.Experiment(L_soil;
                                                signals=[:soil_dt50_fast,
                                                         :soil_dt50_moderate],
                                                states=state_labels, cost=0.15)

    # Experiment 2: Field in-planta sRNA persistence + rachis litterbag metabarcoding trial
    # (Qiao2021; Kosawang2023) — directly informative about in-planta longevity and saprotroph impact.
    L_inplanta = Matrix{Float64}(undef, 4, n_st)
    for j in 1:n_st
        p_d = part_dur[j] === :short_dur ? (0.86, 0.14) : (0.14, 0.86)
        p_s = part_sap[j] === :low_sap_harm ? (0.84, 0.16) : (0.16, 0.84)
        L_inplanta[1, j] = p_d[1] * p_s[1]
        L_inplanta[2, j] = p_d[1] * p_s[2]
        L_inplanta[3, j] = p_d[2] * p_s[1]
        L_inplanta[4, j] = p_d[2] * p_s[2]
    end
    exp_inplanta_litter = DecisionAnalysis.Experiment(L_inplanta;
                                                      signals=[:short_clean, :short_harm,
                                                               :long_clean, :long_harm],
                                                      states=state_labels, cost=0.45)

    # Experiment 3: Contained greenhouse mature-scion RNA-graft challenge trial
    L_graft = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_hi = part_graft[j] === :high_graft ? 0.88 : 0.12
        L_graft[1, j] = 1.0 - p_hi
        L_graft[2, j] = p_hi
    end
    exp_graft_trial = DecisionAnalysis.Experiment(L_graft;
                                                  signals=[:graft_weak, :graft_protective],
                                                  states=state_labels, cost=0.50)

    evsi_soil = DecisionAnalysis.evsi(dp, exp_soil_dt50)
    evsi_inplanta = DecisionAnalysis.evsi(dp, exp_inplanta_litter)
    evsi_graft = DecisionAnalysis.evsi(dp, exp_graft_trial)

    rec_action = DecisionAnalysis.first_choice(meu_res)
    rec_eval = action_evals[rec_action]

    metrics = Dict{Symbol,Float64}(:baseline_r0 => base_eval.r0,
                                   :baseline_lambda => base_eval.lambda,
                                   :baseline_canopy_retention => base_eval.canopy_retention,
                                   :baseline_recovery_debt => base_eval.recovery_debt,
                                   :baseline_asymptotic_resilience => base_asymp_res.value,
                                   :recommended_canopy_retention =>
                                       rec_eval.canopy_retention,
                                   :recommended_bii => rec_eval.bii,
                                   :recommended_obligate_intactness =>
                                       rec_eval.obligate_intactness,
                                   :spray_clean_r0 => spray_clean.r0,
                                   :spray_saprotroph_harm_r0 => spray_harm.r0,
                                   :polygenic_lande_response => delta_z[1],
                                   :polygenic_evolvability => evolv,
                                   :conventional_breeding_ne =>
                                       conv_bn.exact_estimate.value,
                                   :fast_flowering_breeding_ne =>
                                       ff_bn.exact_estimate.value,
                                   :fast_flowering_15yr_retention => ff_cal_ret.retention,
                                   :ecoevo_wild_final_N => ecoevo_traj_wild.final_abundance,
                                   :ecoevo_assisted_final_N =>
                                       ecoevo_traj_assisted.final_abundance,
                                   :pva_no_intervention_ext_prob =>
                                       pva_results[:no_intervention].final_extinction_prob,
                                   :pva_fast_flowering_ext_prob =>
                                       pva_results[:fast_flowering_breeding].final_extinction_prob,
                                   :pva_graft_ext_prob =>
                                       pva_results[:mature_tree_ribozyme_graft].final_extinction_prob,
                                   :expected_utility_recommended => maximum(meu_res.scores),
                                   :evpi => evpi_val,
                                   :evsi_soil_dt50 => evsi_soil,
                                   :evsi_inplanta_litter => evsi_inplanta,
                                   :evsi_graft_trial => evsi_graft)

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :evppi_in_planta_duration => evppi_dur,
                                       :evppi_saprotroph_suppression => evppi_sap,
                                       :evppi_rna_graft_efficacy => evppi_graft,
                                       :evsi_soil_dt50 => evsi_soil,
                                       :evsi_inplanta_litter => evsi_inplanta,
                                       :evsi_graft_trial => evsi_graft,
                                       :robust_evpi_lower => rob_evpi.lower,
                                       :robust_evpi_upper => rob_evpi.upper)

    stages = (; scenario=scen,
              epidemiology=(;
                            action_r0=Dict(a => action_evals[a].r0
                                           for a in _CASE05_ACTIONS),
                            spray_clean_r0=spray_clean.r0, spray_harm_r0=spray_harm.r0),
              demography=(; action_evals, baseline_asymptotic_resilience=base_asymp_res),
              genetics=(; cov_spec, lande_response=delta_z, evolvability=evolv,
                        conventional_bottleneck=conv_bn, fast_flowering_bottleneck=ff_bn,
                        fast_flowering_calendar=ff_cal_ret, ecoevo_wild=ecoevo_traj_wild,
                        ecoevo_assisted=ecoevo_traj_assisted, pva_results),
              biodiversity=(; bii=Dict(a => action_evals[a].bii for a in _CASE05_ACTIONS),
                            obligate=Dict(a => action_evals[a].obligate_intactness
                                          for a in _CASE05_ACTIONS),
                            saprotroph=Dict(a => action_evals[a].saprotroph_intactness
                                            for a in _CASE05_ACTIONS),
                            hill_q1=Dict(a => action_evals[a].hill_q1
                                         for a in _CASE05_ACTIONS)),
              governance=(; promethee_forestry=prom_forestry,
                          promethee_biodiversity=prom_biodiv,
                          promethee_precautionary=prom_precaut, condorcet_winner=cond_win,
                          schulze=schulze_res),
              decision=(; problem=dp, credal_problem=dp_credal, meu=meu_res,
                        minimax_regret=mmr_res, gamma_maximin=gmax_res,
                        eadmissible=eadm_res, robust_evpi=rob_evpi,
                        experiments=(; soil_dt50=exp_soil_dt50,
                                     inplanta_litter=exp_inplanta_litter,
                                     graft_trial=exp_graft_trial)))

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:ash_dieback, ash_dieback_spec)
