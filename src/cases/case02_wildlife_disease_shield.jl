# ==============================================================================
# Case Study 02: Wildlife Disease Surveillance, Expert Elicitation and
# Engineered Holobiont Immunity against Amphibian Chytridiomycosis (ARIA SHIELD)
# ==============================================================================

"""
    wildlife_disease_shield_spec() -> CaseStudySpec

Return the audited provenance specification for Case Study 02
(`02_wildlife_disease_shield`), covering emerging amphibian chytridiomycosis
(*Batrachochytrium salamandrivorans* and *B. dendrobatidis*) in European fire
salamanders (*Salamandra salamandra*) and UK native newts (*Triturus cristatus*,
*Lissotriton* spp.) with prospective decision-analytic stress tests for ARIA TA1
SHIELD engineered skin-holobiont immunity.

All 13 literature parameters, evidence grades, verified BibTeX keys, and 5
explicit knowledge gaps are validated via [`verify_provenance`](@ref).
"""
function wildlife_disease_shield_spec()
    params = LiteratureParameter[LiteratureParameter(:bsal_thermal_optimum,
                                                     "Optimal temperature for Batrachochytrium salamandrivorans growth",
                                                     12.5, 10.0, 15.0, "degC", :empirical,
                                                     ["Martel2013"],
                                                     "Batrachochytrium salamandrivorans in vitro culture",
                                                     "Martel et al. (2013) measured optimal Bsal growth at 10-15 degC; growth ceases >=24 degC and thalli die at 25 degC within 5 days."),
                                 LiteratureParameter(:bsal_uninfected_survival_3d,
                                                     "Uninfected salamander 3-day survival probability (S_0)",
                                                     0.9955, 0.9885, 0.9988,
                                                     "probability/3d", :expert_elicitation,
                                                     ["Canessa2018"],
                                                     "Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws)",
                                                     "Exact median (0.9955) and 95% quantile interval ([0.9885, 0.9988]) computed directly from archived Canessa_JAPPL_2017_00978_SI2.xls (parameter_draws.csv in Chytridiomycosis.jl)."),
                                 LiteratureParameter(:bsal_highload_survival_3d,
                                                     "Infected salamander 3-day survival probability at 10,000 GE Bsal load (S_10000)",
                                                     0.1985, 0.0814, 0.3312,
                                                     "probability/3d", :expert_elicitation,
                                                     ["Canessa2018"],
                                                     "Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws)",
                                                     "Exact median (0.1985) and 95% interval ([0.0814, 0.3312]) from archived structured expert elicitation draws (S_10000; intermediate medians: S_10 = 0.9759, S_100 = 0.8954, S_1000 = 0.6437)."),
                                 LiteratureParameter(:bsal_transmission_prob_100ge,
                                                     "Per-contact Bsal transmission probability at 100 GE infection load (T_100)",
                                                     0.8815, 0.7620, 0.9724,
                                                     "probability/contact",
                                                     :expert_elicitation, ["Canessa2018"],
                                                     "Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws)",
                                                     "Exact median (0.8815) and 95% interval ([0.7620, 0.9724]) from archived draws (T_10 = 0.5680, T_1000 = 0.9572, T_10000 = 0.9860)."),
                                 LiteratureParameter(:bsal_within_host_growth_5d,
                                                     "Within-host Bsal 5-day zoospore multiplication factor (L_growth)",
                                                     55.74, 23.53, 86.14, "fold/5d",
                                                     :expert_elicitation, ["Canessa2018"],
                                                     "Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws)",
                                                     "Exact median (55.74) and 95% interval ([23.53, 86.14]) of zoospores produced per zoospore in 5 days; archived maximum host load L_max has median 10,808 GE ([6,172, 16,435])."),
                                 LiteratureParameter(:salamander_contact_rate,
                                                     "Host contact rate (beta0) derived from field Bsal outbreak",
                                                     0.0070, 0.0037, 0.0125, "ha/3d",
                                                     :proxy_taxon,
                                                     ["Stegen2017", "Canessa2018"],
                                                     "Salamandra salamandra (Belgium/Netherlands), proxy for UK Triturus / Lissotriton",
                                                     "Exact median (0.0070) and 95% interval ([0.0037, 0.0125]) from Canessa et al. (2018) draws derived from Stegen et al. (2017) (host density S0 median 490.5 ind/ha). Tagged :proxy_taxon for UK pond-breeding newts."),
                                 LiteratureParameter(:bsal_environmental_spore_persistence,
                                                     "Viable persistence of encysted Bsal spores in pond water",
                                                     31.0, 14.0, 60.0, "days", :empirical,
                                                     ["Stegen2017"],
                                                     "Bsal encysted spores in pond water / soil microcosms",
                                                     "Stegen et al. (2017) demonstrated environmentally resistant non-motile encysted spores remain viable and infectious in pond water for at least 31 days and persist in soil, enabling density-independent host extirpation."),
                                 LiteratureParameter(:newt_time_to_death_bsal,
                                                     "Post-exposure survival time to death in Bsal-infected great crested newts",
                                                     38.0, 25.0, 57.0, "days", :empirical,
                                                     ["Martel2014"],
                                                     "Great crested newt (Triturus cristatus) experimental challenge",
                                                     "Martel et al. (2014) demonstrated lethal susceptibility in T. cristatus (death at 25-57 days post-exposure) and Lissotriton vulgaris, whereas L. helveticus showed high tolerance/resistance and potential carrier status."),
                                 LiteratureParameter(:swab_lowload_detection_threshold,
                                                     "Skin-swab load below which single-swab qPCR detection falls below 95%",
                                                     10.0, 1.0, 100.0, "zoospore GE",
                                                     :proxy_taxon,
                                                     ["Boyle2004", "DiRenzo2018",
                                                      "SabinoPinto2019", "Chestnut2014",
                                                      "MacKenzie2002"],
                                                     "Neotropical frog Bd skin swabs (proxy for UK newt Bsal swabs)",
                                                     "DiRenzo et al. (2018) found single-swab qPCR detection drops below 95% under 10 GE (biasing naive prevalence by up to 71%); Sabino-Pinto et al. (2019) showed pooling up to 4 swabs retains detection except at 1 GE; Chestnut et al. (2014) required four 600 mL water eDNA samples for 95% site detection."),
                                 LiteratureParameter(:shield_symbiont_persistence_halflife,
                                                     "In-situ skin persistence half-life of an engineered antifungal symbiont on wild UK newts",
                                                     21.0, 3.0, 90.0, "days",
                                                     :knowledge_gap,
                                                     ["Bletz2013", "Woodhams2016",
                                                      "Kueneman2016"],
                                                     "Wild UK Triturus / Lissotriton skin microbiome (unmeasured)",
                                                     "Genuine empirical gap: SHIELD work is contained (no field release); laboratory probiotic persistence on captive amphibians does not predict persistence under wild skin sloughing, seasonal aquatic-terrestrial shifts, and colonisation resistance. Scoping interval."),
                                 LiteratureParameter(:shield_horizontal_transmission_rate,
                                                     "Spontaneous horizontal transfer rate of engineered skin symbiont among wild newts",
                                                     0.05, 0.0, 0.30, "day^-1",
                                                     :knowledge_gap,
                                                     ["Woodhams2016", "Bates2018"],
                                                     "Wild UK pond-breeding newt assemblages (unmeasured)",
                                                     "Genuine empirical gap: whether engineered protective bacteria self-disseminate between cohabiting amphibians or require repeated capture-and-bath dosing is unknown. Scoping interval."),
                                 LiteratureParameter(:shield_cross_genotype_efficacy,
                                                     "In-vivo fractional fungal-load reduction of SHIELD payload across Bd and Bsal lineages",
                                                     0.50, 0.10, 0.90, "fraction",
                                                     :knowledge_gap,
                                                     ["MuletzWolz2017", "Farrer2017"],
                                                     "Engineered binder payloads (M36 metalloproteinase / chitin synthase / CBM18 targets) vs wild chytrid lineages (unmeasured)",
                                                     "Genuine mechanistic gap: Muletz-Wolz et al. (2017) found genotype-by-temperature interactions for every wild skin bacterium tested (e.g., Acinetobacter rhizosphaerae inhibited Bsal by 46-53% but failed against Bd). Cross-lineage efficacy of AI-designed conserved-target binders is unmeasured in vivo. Scoping interval."),
                                 LiteratureParameter(:shield_thermal_colonisation_sensitivity,
                                                     "Fractional loss of probiotic colonisation/inhibition under UK pond thermal mismatch",
                                                     0.40, 0.05, 0.85, "fraction",
                                                     :knowledge_gap,
                                                     ["MuletzWolz2017", "Woodhams2014"],
                                                     "Temperate UK ponds (6-20 degC, unmeasured)",
                                                     "Genuine empirical gap: Muletz-Wolz et al. (2017) showed contrasting bacterial inhibition at 12 degC vs 18 degC (with Janthinobacterium lividum peaking near 22 degC), above Bsal's 10-15 degC optimum. Scoping interval.")]

    gaps = KnowledgeGap[KnowledgeGap(:gap_insitu_persistence,
                                     :shield_symbiont_persistence_halflife,
                                     "In-situ persistence half-life of engineered antifungal symbionts on wild UK newt skin (subject to sloughing, pond-to-land transitions, and resident competition) is unknown.",
                                     "Short persistence requires frequent re-application within a breeding season, potentially making bioaugmentation logistically infeasible compared with biosecurity or ex-situ assurance colonies.",
                                     "Sensitivity sweep and EVPI over [3, 90] days within the coupled WildlifeEpidemiology.jl + DecisionAnalysis.jl outbreak-response model, paired with Cooke (1991) expert-elicitation credal priors.",
                                     "Contained outdoor mesocosm longitudinal swabbing trials tracking engineered-chassis CFU/qPCR decay across aquatic and terrestrial phases on native UK newts (under containment licence).",
                                     :high),
                        KnowledgeGap(:gap_horizontal_transmission,
                                     :shield_horizontal_transmission_rate,
                                     "Horizontal transmission of engineered skin symbionts between treated and untreated wild amphibians in breeding ponds is unmeasured.",
                                     "Positive horizontal transfer lowers the critical treatment coverage needed to push R_0 < 1, whereas zero transfer restricts protection strictly to directly handled individuals; simultaneously, uncontrolled spread raises regulatory containment risks.",
                                     "Two-way sensitivity and EVPPI over [0.0, 0.30] day^-1 comparing self-disseminating versus non-transmissible deployment regimes in DecisionAnalysis.jl.",
                                     "Paired co-housing mesocosm transmission assays with marked donor and naive recipient newts plus pond-water eDNA tracking under biosecure containment.",
                                     :high),
                        KnowledgeGap(:gap_cross_genotype_efficacy,
                                     :shield_cross_genotype_efficacy,
                                     "Cross-lineage efficacy of SHIELD AI-designed protein binders (against conserved M36/CBM18/chitin-synthase targets) versus native protective alleles across Bd and Bsal genotypes is unmeasured in vivo.",
                                     "If a single engineered payload fails against one chytrid species or emergent lineage (as observed in wild isolates by Muletz-Wolz et al. 2017), the one-chassis two-systems platform breaks down and requires lineage-specific screening before deployment.",
                                     "Competing efficacy states [0.10, 0.90] evaluated via EVSI of a pre-deployment in vitro / skin-explant inhibition screen (ExpertElicitation.jl + DecisionAnalysis.jl).",
                                     "Factorial challenge panel testing candidate chassis-payload constructs across multiple Bd (GPL, Cape, Asia) and Bsal isolates in S. salamandra skin explants and Alytes / Triturus contained models.",
                                     :high),
                        KnowledgeGap(:gap_thermal_probiotic_colonisation,
                                     :shield_thermal_colonisation_sensitivity,
                                     "Thermal performance mismatch between Bsal (10-15 degC optimum) and engineered probiotic colonisation or antifungal metabolite expression across cool UK spring breeding temperatures is unmeasured.",
                                     "Probiotics effective at 18-22 degC may fail to colonise or express payloads precisely when Bsal transmission peaks in cool temperate ponds (8-14 degC).",
                                     "Thermal performance curve coupling in WildlifeEpidemiology.jl with sensitivity sweep over [0.05, 0.85] fractional efficacy loss across 6-20 degC.",
                                     "Multi-temperature (6, 10, 14, 18, 22 degC) host-colonisation and qPCR payload-expression assays on wild-isolated cold-adapted amphibian skin chassis.",
                                     :medium),
                        KnowledgeGap(:gap_nontarget_microbiome_disruption, :structural,
                                     "Ecological effects of introducing an engineered dominant skin bacterium on native protective skin microbiota (colonisation resistance, antimicrobial peptides, and non-target amphibian commensals) are unknown.",
                                     "Displacing diverse resident commensals (which Bates et al. 2018 linked to enzootic coexistence rather than epizootic collapse) could inadvertently destabilise host immunity or increase susceptibility to secondary pathogens.",
                                     "Structural uncertainty scenario comparing protective-addition versus resident-displacement feedback in DecisionAnalysis.jl Gamma-maximin evaluation, plus explicit biosafety penalty attribute.",
                                     "16S rRNA / shotgun metagenomic perturbation experiments in contained multi-species amphibian mesocosms measuring Shannon diversity, mucosome function (Woodhams et al. 2014), and non-target transfer.",
                                     :high)]

    summary = "End-to-end wildlife disease surveillance and ARIA TA1 SHIELD prospective decision benchmark coupling Cooke (1991) structured expert elicitation, Bayesian network surveillance learning, multi-host plus encysted-spore Bsal epidemiology and thermal performance mismatch, false-positive and eDNA occupancy channels, stochastic newt PVA, partially observed outbreak POMDP control, and EVPI/EVSI valuation of contained pre-release R&D."

    return CaseStudySpec(:wildlife_disease_shield, "02_wildlife_disease_shield",
                         "Wildlife Disease Surveillance, Expert Elicitation and Engineered Holobiont Immunity against Amphibian Chytridiomycosis",
                         "Emerging amphibian chytridiomycosis (Batrachochytrium salamandrivorans and B. dendrobatidis) in European fire salamanders (Salamandra salamandra) and UK native newts (Triturus cristatus, Lissotriton spp.)",
                         "United Kingdom and north-western Europe",
                         ["ARIA TA1 SHIELD — Skin holobiont immunity via engineered lineages and design for amphibian chytrid resistance (Henry Lee / Cultivarium, Kieran Bates / QMUL, Matthew Fisher / Imperial)"],
                         [:WildlifeEpidemiology, :EcologicalMonitoring, :ExpertElicitation,
                          :BayesianNetworkLearning, :AdaptiveManagement,
                          :PopulationViability, :DecisionAnalysis],
                         [:Chytridiomycosis, :BayesianNetworks, :InfluenceDiagrams,
                          :ResilienceCore], params, gaps,
                         ["Martel2013", "Martel2014", "Stegen2017", "Canessa2018",
                          "Scheele2019", "Fisher2020", "Bates2018", "Woodhams2014",
                          "Woodhams2016", "Harris2009", "Bletz2013", "MuletzWolz2017",
                          "Kueneman2016", "Fitzpatrick2018", "MacKenzie2002", "Cooke1991",
                          "Boyle2004", "DiRenzo2018", "Chestnut2014", "SabinoPinto2019",
                          "Farrer2017", "Runge2011", "Canessa2015"], summary)
end

"""
    wildlife_disease_shield_scenario(; n_ponds_bn=240, n_sites_occ=45, n_visits_occ=4,
                                     pond_temp_c=12.5, n_triturus=180.0,
                                     n_lissotriton=260.0, pva_horizon=25, pva_reps=160,
                                     pomdp_horizon=12, seed=2026) -> NamedTuple

Construct the parameterised UK newt–*Bsal* surveillance, expert-elicitation,
epidemiological, and ARIA SHIELD R&D scenario for Case Study 02
(`02_wildlife_disease_shield`).

Returns a `NamedTuple` containing the audited [`CaseStudySpec`](@ref), Cooke (1991)
calibration seed questions and 5-expert panel assessments, multi-host epidemiological
settings, thermal-performance parameters, monitoring design dimensions, and PVA/POMDP
horizons.
"""
function wildlife_disease_shield_scenario(; n_ponds_bn::Int=240, n_sites_occ::Int=45,
                                          n_visits_occ::Int=4, pond_temp_c::Real=12.5,
                                          n_triturus::Real=180.0, n_lissotriton::Real=260.0,
                                          pva_horizon::Int=25, pva_reps::Int=160,
                                          pomdp_horizon::Int=12, seed::Integer=2026)
    spec = wildlife_disease_shield_spec()

    # 8 empirical Cooke (1991) seed questions anchored directly to verified literature values
    seeds = ExpertElicitation.SeedQuestion[ExpertElicitation.SeedQuestion(:bsal_topt,
                                                                          parameter_value(spec,
                                                                                          :bsal_thermal_optimum);
                                                                          support_low=0.0,
                                                                          support_high=30.0),
                                           ExpertElicitation.SeedQuestion(:s0_3d,
                                                                          parameter_value(spec,
                                                                                          :bsal_uninfected_survival_3d);
                                                                          support_low=0.90,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:s10000_3d,
                                                                          parameter_value(spec,
                                                                                          :bsal_highload_survival_3d);
                                                                          support_low=0.0,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:t100,
                                                                          parameter_value(spec,
                                                                                          :bsal_transmission_prob_100ge);
                                                                          support_low=0.0,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:lgrowth_5d,
                                                                          parameter_value(spec,
                                                                                          :bsal_within_host_growth_5d);
                                                                          support_low=1.0,
                                                                          support_high=150.0),
                                           ExpertElicitation.SeedQuestion(:spore_days,
                                                                          parameter_value(spec,
                                                                                          :bsal_environmental_spore_persistence);
                                                                          support_low=1.0,
                                                                          support_high=120.0),
                                           ExpertElicitation.SeedQuestion(:newt_ttd,
                                                                          parameter_value(spec,
                                                                                          :newt_time_to_death_bsal);
                                                                          support_low=5.0,
                                                                          support_high=120.0),
                                           ExpertElicitation.SeedQuestion(:contact_beta0,
                                                                          parameter_value(spec,
                                                                                          :salamander_contact_rate);
                                                                          support_low=0.0005,
                                                                          support_high=0.05)]

    # 3 unknown ARIA SHIELD target questions corresponding to high-priority :knowledge_gap parameters
    targets = ExpertElicitation.TargetQuestion[ExpertElicitation.TargetQuestion(:shield_persistence_days;
                                                                                support_low=1.0,
                                                                                support_high=120.0),
                                               ExpertElicitation.TargetQuestion(:shield_horiz_transfer;
                                                                                support_low=0.0,
                                                                                support_high=0.40),
                                               ExpertElicitation.TargetQuestion(:shield_cross_efficacy;
                                                                                support_low=0.0,
                                                                                support_high=1.0)]

    # Five structured expert assessments (0.05, 0.50, 0.95 quantiles):
    # - e1_field_epi & e2_microbiome_eco: well-calibrated across the 8 empirical seeds
    # - e3_vet_diag: moderately calibrated, cautious on engineered persistence
    # - e4_synbio_opt: overconfident on seeds, optimistic on SHIELD efficacy & spread
    # - e5_herpetologist_caut: shifted/narrow on seeds, pessimistic on wild probiotics
    e1_seeds = [9.5 12.2 15.5;
                0.988 0.995 0.999;
                0.08 0.21 0.36;
                0.74 0.87 0.97;
                22.0 54.0 88.0;
                14.0 33.0 62.0;
                24.0 37.0 58.0;
                0.0035 0.0072 0.0130]
    e1_targets = [7.0 24.0 65.0;
                  0.01 0.06 0.20;
                  0.22 0.54 0.82]

    e2_seeds = [10.0 12.8 15.8;
                0.987 0.996 0.999;
                0.09 0.19 0.34;
                0.76 0.89 0.98;
                25.0 58.0 90.0;
                15.0 30.0 58.0;
                25.0 40.0 60.0;
                0.0038 0.0068 0.0128]
    e2_targets = [5.0 19.0 55.0;
                  0.005 0.045 0.18;
                  0.18 0.48 0.78]

    e3_seeds = [8.5 13.5 17.5;
                0.982 0.994 0.998;
                0.12 0.28 0.45;
                0.68 0.84 0.95;
                18.0 45.0 78.0;
                12.0 26.0 52.0;
                20.0 34.0 52.0;
                0.0030 0.0060 0.0110]
    e3_targets = [4.0 14.0 42.0;
                  0.005 0.03 0.12;
                  0.15 0.42 0.72]

    e4_seeds = [14.0 16.5 18.5;
                0.992 0.996 0.998;
                0.28 0.38 0.48;
                0.62 0.74 0.82;
                68.0 85.0 105.0;
                8.0 15.0 24.0;
                16.0 22.0 30.0;
                0.0110 0.0160 0.0220]
    e4_targets = [30.0 60.0 90.0;
                  0.08 0.18 0.30;
                  0.58 0.78 0.92]

    e5_seeds = [6.5 9.0 11.2;
                0.975 0.985 0.992;
                0.04 0.09 0.15;
                0.90 0.95 0.98;
                8.0 18.0 28.0;
                42.0 58.0 75.0;
                48.0 62.0 78.0;
                0.0015 0.0028 0.0045]
    e5_targets = [3.0 7.0 16.0;
                  0.002 0.012 0.04;
                  0.10 0.24 0.45]

    experts = ExpertElicitation.ExpertAssessment[ExpertElicitation.ExpertAssessment(:e1_field_epi,
                                                                                    e1_seeds,
                                                                                    e1_targets),
                                                 ExpertElicitation.ExpertAssessment(:e2_microbiome_eco,
                                                                                    e2_seeds,
                                                                                    e2_targets),
                                                 ExpertElicitation.ExpertAssessment(:e3_vet_diag,
                                                                                    e3_seeds,
                                                                                    e3_targets),
                                                 ExpertElicitation.ExpertAssessment(:e4_synbio_opt,
                                                                                    e4_seeds,
                                                                                    e4_targets),
                                                 ExpertElicitation.ExpertAssessment(:e5_herpetologist_caut,
                                                                                    e5_seeds,
                                                                                    e5_targets)]

    return (; spec, seeds, targets, experts, n_ponds_bn, n_sites_occ, n_visits_occ,
            pond_temp_c=Float64(pond_temp_c), n_triturus=Float64(n_triturus),
            n_lissotriton=Float64(n_lissotriton), pva_horizon, pva_reps, pomdp_horizon,
            seed=Int(seed))
end

# Build a 2-host (*T. cristatus* + *L. helveticus*) + environmental spore-pool *Bsal* model
function _build_bsal_multihost_model(; n_triturus::Float64, n_lissotriton::Float64,
                                     ttd_newt::Float64, spore_days::Float64,
                                     temp_scale::Float64=1.0,
                                     biosecurity_reduction::Float64=0.0,
                                     probiotic_vacc::Float64=0.0,
                                     probiotic_treat::Float64=0.0,
                                     microbiome_penalty::Float64=0.0)
    # Species 1: Triturus cristatus (highly susceptible); Species 2: Lissotriton helveticus (tolerant carrier)
    # Direct transmission scaled by thermal performance curve & microbiome disruption vulnerability
    # Calibrated so baseline field R_0 ~ 3.6-4.2 (Stegen 2017 / Canessa 2018)
    sus_mult = 1.0 + 0.45 * microbiome_penalty
    beta_mat = temp_scale .* sus_mult .* [0.00011 0.000085;
                                          0.000055 0.000105]
    # Disease-induced mortality: 1 / 38 days for T. cristatus (Martel 2014), low for tolerant L. helveticus
    alpha_vec = Float64[(1.0 / ttd_newt) * (1.0 + 0.35 * microbiome_penalty), 0.0020]
    # Natural recovery low in T. cristatus, higher clearance in tolerant carrier
    gamma_vec = Float64[0.005, 0.022]
    # Natural background daily mortality & small baseline recruitment during breeding season
    mu_vec = Float64[0.0007, 0.0009]
    rec_vec = Float64[0.05, 0.10]
    # Environmental encysted spore shedding & uptake (Stegen 2017: 31-day viable water persistence)
    shed_vec = temp_scale .* Float64[0.14, 0.12]
    env_tr_vec = temp_scale .* sus_mult .* Float64[0.000095, 0.000055]
    env_decay = 1.0 / spore_days

    return WildlifeEpidemiology.MultiHostEnvModel(; beta=beta_mat, gamma=gamma_vec,
                                                  species_names=[:triturus_cristatus,
                                                                 :lissotriton_helveticus],
                                                  compartment_type=:SIR,
                                                  transmission_mode=:density,
                                                  N0=[n_triturus, n_lissotriton],
                                                  mu=mu_vec, recruitment=rec_vec,
                                                  alpha=alpha_vec,
                                                  vaccination_rate=[probiotic_vacc,
                                                                    0.5 * probiotic_vacc],
                                                  treatment_rate=[probiotic_treat,
                                                                  0.6 * probiotic_treat],
                                                  shedding=shed_vec,
                                                  env_transmission=env_tr_vec,
                                                  env_decay=env_decay,
                                                  biosecurity_reduction=biosecurity_reduction,
                                                  W0=2.5, has_environment=true,
                                                  I0=[2.0, 5.0])
end

"""
    run_wildlife_disease_shield(; seed=2026, kwargs...) -> CaseStudyResult

Execute the full Case Study 02 (`02_wildlife_disease_shield`) multi-package pipeline:

1. `ExpertElicitation`: Cooke (1991) Classical Model across 8 verified empirical seed
   questions and 3 ARIA SHIELD target parameters for 5 domain experts, parametric quantile
   fitting, performance-weighted `LinearPool` vs `LogarithmicPool`, exact law-of-total-
   variance decomposition, and `experts_to_credal_set` bridge into `DecisionAnalysis`.
2. `BayesianNetworkLearning`: Structure learning (`learn_hc`, BDeu score) and Dirichlet
   Bayesian CPT estimation (`fit_bn_bayes`) on simulated UK multi-pond *Bsal* surveillance
   records, plus exact variable-elimination posterior infection risk (`bn_marginal`) under
   positive and false-negative swab evidence.
3. `WildlifeEpidemiology`: Two-host (*Triturus cristatus* + tolerant carrier *Lissotriton
   helveticus*) plus encysted environmental spore-pool (`env_decay = 1/31 day^-1`)
   `MultiHostEnvModel`, exact Next-Generation Matrix (`multihost_ngm`), outbreak simulation
   across four interventions, and Brière thermal-performance coupling (`BriereTPC`,
   `GaussianTPC`, `thermal_mismatch`, `thermal_mismatch_curve`, `thermal_r0_curve`)
   quantifying the cool-pond *Bsal* vs probiotic mismatch.
4. `EcologicalMonitoring`: Royle–Link / Miller false-positive skin-swab occupancy fitting
   (correcting low-load naive prevalence bias), MacKenzie multi-season dynamic occupancy,
   and multi-scale water eDNA (`4` samples × `3` qPCR replicates) vs swab
   `ObservationChannel` mutual information and `to_experiment` conversion.
5. `PopulationViability`: Three-stage *T. cristatus* stochastic PVA comparing unmitigated
   *Bsal* epizootic collapse against biosecurity and SHIELD protection, with pluggable
   `EcologicalInterfaces.evaluate_resilience(PersistenceResilience(...), ...)`.
6. `AdaptiveManagement`: Four-state *Bsal* outbreak `EcologicalMDP` (`value_iteration`) and
   partially observed `EcologicalPOMDP` (`solve_qmdp`, `solve_pbvi`, `simulate_pomdp`) with
   imperfect swab/eDNA observation kernels.
7. `DecisionAnalysis`: Five-strategy ARIA SHIELD R&D & outbreak-response `DecisionProblem`
   over a 16-state knowledge-gap grid (`:shield_symbiont_persistence_halflife`,
   `:shield_horizontal_transmission_rate`, `:shield_cross_genotype_efficacy`, and
   structural microbiome disruption), computing `MaxExpectedUtility`, `GammaMaximin`,
   `MinimaxRegret`, `evpi`, per-gap `evppi`, `evsi` / `enbs` of contained explant +
   mesocosm screening trials, and `robust_evpi`.

All stochastic components use deterministic seeded `Xoshiro` streams derived from `seed`.
"""
function run_wildlife_disease_shield(; seed::Integer=2026, kwargs...)
    sc = wildlife_disease_shield_scenario(; seed, kwargs...)
    spec = sc.spec
    rng = Xoshiro(UInt64(seed))

    # Verified literature parameters
    bsal_topt = parameter_value(spec, :bsal_thermal_optimum)
    spore_days = parameter_value(spec, :bsal_environmental_spore_persistence)
    ttd_newt = parameter_value(spec, :newt_time_to_death_bsal)
    pers_base = parameter_value(spec, :shield_symbiont_persistence_halflife)
    horiz_base = parameter_value(spec, :shield_horizontal_transmission_rate)
    eff_base = parameter_value(spec, :shield_cross_genotype_efficacy)
    therm_loss_base = parameter_value(spec, :shield_thermal_colonisation_sensitivity)

    # ==========================================================================
    # Stage 1: ExpertElicitation — Cooke (1991) Classical Model & Opinion Pooling
    # ==========================================================================
    cooke_res = ExpertElicitation.cooke_classical_model(sc.seeds, sc.experts;
                                                        targets=sc.targets, overshoot=0.10,
                                                        alpha_grid=:auto)
    pw_weights = cooke_res.global_weights
    ew_weights = cooke_res.equal_weights

    # Fit parametric Beta/PERT distributions to each expert's cross-genotype efficacy quantiles
    eff_judgements = [ExpertElicitation.QuantileJudgement([0.05, 0.50, 0.95],
                                                          vec(e.target_quantiles[3, :]);
                                                          expert=e.expert, lower=0.0,
                                                          upper=1.0,
                                                          variable=:shield_cross_genotype_efficacy)
                      for e in sc.experts]
    eff_fitted = [ExpertElicitation.fit_elicited_distribution(j; family=:beta)
                  for j in eff_judgements]

    lin_pool_pw = ExpertElicitation.LinearPool(eff_fitted, pw_weights)
    lin_pool_ew = ExpertElicitation.LinearPool(eff_fitted, ew_weights)
    log_pool_pw = ExpertElicitation.LogarithmicPool(eff_fitted, pw_weights)
    vdecomp_pw = ExpertElicitation.variance_decomposition(lin_pool_pw)
    credal_eff = ExpertElicitation.experts_to_credal_set(eff_fitted, [0.20, 0.50, 0.80];
                                                         state_labels=[:low_eff, :mid_eff,
                                                                       :high_eff])

    # ==========================================================================
    # Stage 2: BayesianNetworkLearning — Pond Surveillance DAG & Posterior Risk
    # ==========================================================================
    bn_rng = Xoshiro(UInt64(seed) + 101)
    n_bn = sc.n_ponds_bn
    bn_names = Symbol[:pond_temp, :carrier_present, :bsal_present, :swab_positive,
                      :mortality_event]
    bn_states = Vector{Symbol}[[:cool_opt, :warm], [:absent, :present], [:absent, :present],
                               [:neg, :pos], [:none, :dieoff]]
    codes = Matrix{Int}(undef, n_bn, 5)
    for i in 1:n_bn
        # 1 = cool_opt (10-15 degC UK spring), 2 = warm (>17 degC)
        t_code = rand(bn_rng) < 0.65 ? 1 : 2
        # 1 = absent, 2 = L. helveticus carrier present
        c_code = rand(bn_rng) < 0.55 ? 2 : 1
        # Bsal establishment probability elevated in cool ponds with tolerant carriers
        p_bsal = if t_code == 1 && c_code == 2
            0.52
        elseif t_code == 1 && c_code == 1
            0.22
        elseif t_code == 2 && c_code == 2
            0.18
        else
            0.06
        end
        b_code = rand(bn_rng) < p_bsal ? 2 : 1
        # Imperfect swab sensitivity (DiRenzo 2018) & small false-positive contamination
        p_swab = b_code == 2 ? 0.68 : 0.04
        s_code = rand(bn_rng) < p_swab ? 2 : 1
        # Observable die-off strongly driven by Bsal presence & cool optimal temperature
        p_mort = b_code == 2 ? (t_code == 1 ? 0.78 : 0.35) : 0.03
        m_code = rand(bn_rng) < p_mort ? 2 : 1

        codes[i, 1] = t_code
        codes[i, 2] = c_code
        codes[i, 3] = b_code
        codes[i, 4] = s_code
        codes[i, 5] = m_code
    end

    bn_data = BayesianNetworkLearning.DiscreteDataset(bn_names, bn_states, codes)
    # Causal temporal blacklist: observations cannot cause temperature or carrier presence
    bn_blacklist = Pair{Symbol,Symbol}[:swab_positive => :bsal_present,
                                       :mortality_event => :bsal_present,
                                       :bsal_present => :pond_temp,
                                       :bsal_present => :carrier_present,
                                       :swab_positive => :pond_temp,
                                       :mortality_event => :pond_temp]
    bn_struct = BayesianNetworkLearning.learn_hc(bn_data; score=:bdeu, iss=2.0,
                                                 blacklist=bn_blacklist,
                                                 rng=Xoshiro(UInt64(seed) + 102))
    bn_fit = BayesianNetworkLearning.fit_bn_bayes(bn_struct, bn_data; iss=2.0)

    post_bsal_given_pos = BayesianNetworkLearning.bn_marginal(bn_fit, :bsal_present;
                                                              evidence=Dict(:swab_positive =>
                                                                                :pos,
                                                                            :pond_temp =>
                                                                                :cool_opt))
    post_bsal_given_neg = BayesianNetworkLearning.bn_marginal(bn_fit, :bsal_present;
                                                              evidence=Dict(:swab_positive =>
                                                                                :neg,
                                                                            :pond_temp =>
                                                                                :cool_opt,
                                                                            :carrier_present =>
                                                                                :present))

    # ==========================================================================
    # Stage 3: WildlifeEpidemiology — Multi-Host + Spore Pool & Thermal R_0(T)
    # ==========================================================================
    # Brière TPC for Bsal calibrated to Martel et al. (2013): optimal ~12.5 degC, Tmax = 24.0 degC
    bsal_tpc_raw = WildlifeEpidemiology.BriereTPC(1.0, 0.5, 24.0; m=0.52)
    bsal_topt_curve = WildlifeEpidemiology.tpc_optimum(bsal_tpc_raw)
    bsal_tpc_norm = bsal_topt_curve.rmax
    # Mesophilic probiotic TPC (Muletz-Wolz 2017 J. lividum peaking near 20 degC)
    probiotic_tpc = WildlifeEpidemiology.GaussianTPC(1.0, 20.0, 5.2)

    thermal_mismatch_pond = WildlifeEpidemiology.thermal_mismatch(bsal_tpc_raw,
                                                                  probiotic_tpc,
                                                                  sc.pond_temp_c)
    temp_scale_pond = thermal_mismatch_pond.relative_pathogen
    probiotic_perf_pond = thermal_mismatch_pond.probiotic_performance
    thermal_eff_mult = clamp(1.0 - therm_loss_base * (1.0 - probiotic_perf_pond), 0.15, 1.0)

    epi_none = _build_bsal_multihost_model(; n_triturus=sc.n_triturus,
                                           n_lissotriton=sc.n_lissotriton,
                                           ttd_newt=ttd_newt, spore_days=spore_days,
                                           temp_scale=temp_scale_pond)
    epi_biosec = _build_bsal_multihost_model(; n_triturus=sc.n_triturus,
                                             n_lissotriton=sc.n_lissotriton,
                                             ttd_newt=ttd_newt, spore_days=spore_days,
                                             temp_scale=temp_scale_pond,
                                             biosecurity_reduction=0.65)
    # Native probiotic: low persistence (7 d), no horizontal transfer, strong thermal mismatch
    native_vacc = 0.010 * thermal_eff_mult
    native_treat = 0.008 * thermal_eff_mult
    epi_native = _build_bsal_multihost_model(; n_triturus=sc.n_triturus,
                                             n_lissotriton=sc.n_lissotriton,
                                             ttd_newt=ttd_newt, spore_days=spore_days,
                                             temp_scale=temp_scale_pond,
                                             biosecurity_reduction=0.30,
                                             probiotic_vacc=native_vacc,
                                             probiotic_treat=native_treat)
    # Baseline SHIELD engineered holobiont: scaled by persistence, horizontal transfer, efficacy, thermal match
    shield_cov_base = clamp((pers_base / (pers_base + 14.0)) * (1.0 + 3.0 * horiz_base) *
                            eff_base * thermal_eff_mult, 0.0, 1.0)
    epi_shield = _build_bsal_multihost_model(; n_triturus=sc.n_triturus,
                                             n_lissotriton=sc.n_lissotriton,
                                             ttd_newt=ttd_newt, spore_days=spore_days,
                                             temp_scale=temp_scale_pond,
                                             biosecurity_reduction=0.45,
                                             probiotic_vacc=0.050 * shield_cov_base,
                                             probiotic_treat=0.042 * shield_cov_base)

    ngm_none = WildlifeEpidemiology.multihost_ngm(epi_none)
    ngm_biosec = WildlifeEpidemiology.multihost_ngm(epi_biosec)
    ngm_native = WildlifeEpidemiology.multihost_ngm(epi_native)
    ngm_shield = WildlifeEpidemiology.multihost_ngm(epi_shield)

    sim_none = WildlifeEpidemiology.simulate_multihost(epi_none; tspan=(0.0, 180.0), dt=0.5)
    sim_biosec = WildlifeEpidemiology.simulate_multihost(epi_biosec; tspan=(0.0, 180.0),
                                                         dt=0.5)
    sim_native = WildlifeEpidemiology.simulate_multihost(epi_native; tspan=(0.0, 180.0),
                                                         dt=0.5)
    sim_shield = WildlifeEpidemiology.simulate_multihost(epi_shield; tspan=(0.0, 180.0),
                                                         dt=0.5)

    # Full thermal R0(T) curve across UK seasonal pond temperatures (4-26 degC)
    temps_grid = collect(4.0:0.5:26.0)
    r0_temp_fn = T -> begin
        sc_t = WildlifeEpidemiology.evaluate_tpc(bsal_tpc_raw, T) /
               max(bsal_tpc_norm, 1e-9)
        sc_t <= 1e-8 && return 0.0
        m_t = _build_bsal_multihost_model(; n_triturus=sc.n_triturus,
                                          n_lissotriton=sc.n_lissotriton,
                                          ttd_newt=ttd_newt, spore_days=spore_days,
                                          temp_scale=sc_t)
        return WildlifeEpidemiology.multihost_ngm(m_t).r0
    end
    thermal_curve = WildlifeEpidemiology.thermal_r0_curve(r0_temp_fn, temps_grid)
    thermal_mismatch_profile = WildlifeEpidemiology.thermal_mismatch_curve(bsal_tpc_raw,
                                                                           probiotic_tpc,
                                                                           temps_grid)

    # Surviving T. cristatus fraction at day 180 (MultiHostSimulation matrices are n_times x n_species)
    _trit_surv(sim) = sim.total_population[end, 1] / sc.n_triturus
    surv_trit_none = _trit_surv(sim_none)
    surv_trit_biosec = _trit_surv(sim_biosec)
    surv_trit_native = _trit_surv(sim_native)
    surv_trit_shield = _trit_surv(sim_shield)

    # ==========================================================================
    # Stage 4: EcologicalMonitoring — False-Positive Swabs, Dynamic Occ & eDNA
    # ==========================================================================
    occ_rng = Xoshiro(UInt64(seed) + 201)
    # True pond occupancy 0.30, low-load single-swab detection p11 = 0.58 (DiRenzo 2018),
    # cross-contamination false-positive rate p10 = 0.04, confirmation rate b = 0.30
    fp_sim = EcologicalMonitoring.simulate_false_positive_occupancy(occ_rng, sc.n_sites_occ,
                                                                    sc.n_visits_occ, 0.30,
                                                                    0.58, 0.04; b=0.30)
    fp_fit = EcologicalMonitoring.fit_false_positive_occupancy(fp_sim.data)

    dyn_sim = EcologicalMonitoring.simulate_dynamic_occupancy(Xoshiro(UInt64(seed) + 202),
                                                              36, 4, 3, 0.24, 0.16, 0.10,
                                                              0.65)
    dyn_fit = EcologicalMonitoring.fit_dynamic_occupancy(dyn_sim.data)

    # Chestnut et al. (2014): 4 water eDNA samples x 3 qPCR replicates vs 2-visit skin swabs
    edna_ch = EcologicalMonitoring.multiscale_edna_channel(0.65, 0.85, 4, 3; fp_pcr=0.01)
    swab_ch = EcologicalMonitoring.occupancy_channel(0.58, 2; fp_rate=0.04)
    prior_pond = Float64[0.70, 0.30]
    mi_edna_bits = EcologicalMonitoring.shannon_mutual_information(prior_pond, edna_ch;
                                                                   base=2.0)
    mi_swab_bits = EcologicalMonitoring.shannon_mutual_information(prior_pond, swab_ch;
                                                                   base=2.0)
    edna_exp = EcologicalMonitoring.to_experiment(edna_ch; cost=0.80)

    # ==========================================================================
    # Stage 5: PopulationViability — Great Crested Newt PVA under Bsal Risk
    # ==========================================================================
    # 3-stage T. cristatus demography (juvenile/eft, subadult, breeding adult)
    U_newt = [0.22 0.0 0.0;
              0.38 0.32 0.0;
              0.0 0.54 0.78]
    F_newt = [0.0 0.0 1.45;
              0.0 0.0 0.0;
              0.0 0.0 0.0]

    pva_none = PopulationViability.StochasticPVAModel(U_newt, F_newt;
                                                      stage_names=[:juvenile, :subadult,
                                                                   :adult],
                                                      env_sd_survival=0.22,
                                                      env_sd_fecundity=0.25,
                                                      catastrophe_prob=0.28,
                                                      catastrophe_survival_mult=clamp(surv_trit_none,
                                                                                      0.08,
                                                                                      0.85),
                                                      catastrophe_fecundity_mult=0.40,
                                                      density_dependence=:beverton_holt,
                                                      carrying_capacity=260.0,
                                                      allee_threshold=15.0,
                                                      allee_type=:weak)
    pva_biosec = PopulationViability.StochasticPVAModel(U_newt, F_newt;
                                                        stage_names=[:juvenile, :subadult,
                                                                     :adult],
                                                        env_sd_survival=0.20,
                                                        env_sd_fecundity=0.22,
                                                        catastrophe_prob=0.12,
                                                        catastrophe_survival_mult=clamp(surv_trit_biosec,
                                                                                        0.20,
                                                                                        0.92),
                                                        catastrophe_fecundity_mult=0.65,
                                                        density_dependence=:beverton_holt,
                                                        carrying_capacity=260.0,
                                                        allee_threshold=12.0,
                                                        allee_type=:weak)
    pva_shield = PopulationViability.StochasticPVAModel(U_newt, F_newt;
                                                        stage_names=[:juvenile, :subadult,
                                                                     :adult],
                                                        env_sd_survival=0.18,
                                                        env_sd_fecundity=0.20,
                                                        catastrophe_prob=0.07,
                                                        catastrophe_survival_mult=clamp(surv_trit_shield,
                                                                                        0.35,
                                                                                        0.96),
                                                        catastrophe_fecundity_mult=0.80,
                                                        density_dependence=:beverton_holt,
                                                        carrying_capacity=260.0,
                                                        allee_threshold=10.0,
                                                        allee_type=:weak)

    pva_res_none = PopulationViability.simulate_pva(pva_none; n0=sc.n_triturus,
                                                    horizon=sc.pva_horizon,
                                                    n_reps=sc.pva_reps,
                                                    quasi_extinction_threshold=20.0,
                                                    rng=Xoshiro(UInt64(seed) + 301))
    pva_res_biosec = PopulationViability.simulate_pva(pva_biosec; n0=sc.n_triturus,
                                                      horizon=sc.pva_horizon,
                                                      n_reps=sc.pva_reps,
                                                      quasi_extinction_threshold=20.0,
                                                      rng=Xoshiro(UInt64(seed) + 301))
    pva_res_shield = PopulationViability.simulate_pva(pva_shield; n0=sc.n_triturus,
                                                      horizon=sc.pva_horizon,
                                                      n_reps=sc.pva_reps,
                                                      quasi_extinction_threshold=20.0,
                                                      rng=Xoshiro(UInt64(seed) + 301))

    persist_none = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.PersistenceResilience(;
                                                                                                       horizon=Float64(sc.pva_horizon),
                                                                                                       threshold=20.0),
                                                            pva_res_none)
    persist_shield = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.PersistenceResilience(;
                                                                                                         horizon=Float64(sc.pva_horizon),
                                                                                                         threshold=20.0),
                                                              pva_res_shield)

    # ==========================================================================
    # Stage 6: AdaptiveManagement — Imperfect-Detection Outbreak MDP & POMDP
    # ==========================================================================
    pomdp_states = Symbol[:bsal_free, :cryptic_low_load, :active_outbreak, :host_collapse]
    pomdp_actions = Symbol[:no_action, :biosecurity, :swab_probiotic, :shield_dosing]
    pomdp_obs = Symbol[:all_negative, :suspect_edna_swab, :confirmed_dieoff]

    # Column-stochastic transition matrices T[a][s', s] grounded in outbreak simulations
    T_no = [0.88 0.03 0.00 0.00;
            0.10 0.32 0.05 0.00;
            0.02 0.55 0.35 0.05;
            0.00 0.10 0.60 0.95]
    T_bio = [0.95 0.14 0.02 0.00;
             0.05 0.52 0.18 0.02;
             0.00 0.30 0.52 0.10;
             0.00 0.04 0.28 0.88]
    T_prob = [0.94 0.28 0.08 0.00;
              0.06 0.50 0.32 0.05;
              0.00 0.20 0.45 0.15;
              0.00 0.02 0.15 0.80]
    T_shld = [0.96 0.48 0.22 0.02;
              0.04 0.42 0.44 0.10;
              0.00 0.09 0.28 0.22;
              0.00 0.01 0.06 0.66]

    # Rewards R[a, s] balancing host persistence vs biosecurity / dosing effort
    R_mdp = [22.0 12.0 -18.0 -42.0;
             18.5 10.0 -12.0 -38.0;
             15.5 11.5 -6.0 -34.0;
             13.0 13.5 -1.0 -30.0]

    # Column-stochastic observation kernels O[a][o, s] (more active surveillance raises detection)
    O_passive = [0.96 0.72 0.18 0.05;
                 0.04 0.26 0.42 0.15;
                 0.00 0.02 0.40 0.80]
    O_active = [0.95 0.32 0.06 0.02;
                0.05 0.64 0.44 0.13;
                0.00 0.04 0.50 0.85]

    mdp = AdaptiveManagement.EcologicalMDP(pomdp_states, pomdp_actions,
                                           [T_no, T_bio, T_prob, T_shld], R_mdp;
                                           discount=0.92, baseline=:no_action)
    mdp_pol = AdaptiveManagement.value_iteration(mdp)
    pomdp = AdaptiveManagement.EcologicalPOMDP(mdp, pomdp_obs,
                                               [O_passive, O_active, O_active, O_active];
                                               signal_of=:next)

    b0 = Float64[0.55, 0.30, 0.12, 0.03]
    qmdp_pol = AdaptiveManagement.solve_qmdp(pomdp; b0=b0)
    pbvi_pol = AdaptiveManagement.solve_pbvi(pomdp; b0=b0, n_beliefs=36, max_iter=60,
                                             expansion_steps=3,
                                             rng=Xoshiro(UInt64(seed) + 401))
    pomdp_sim = AdaptiveManagement.simulate_pomdp(pomdp, pbvi_pol, b0;
                                                  horizon=sc.pomdp_horizon,
                                                  rng=Xoshiro(UInt64(seed) + 402))
    qmdp_val_b0 = Float64(AdaptiveManagement.alpha_value(qmdp_pol, b0))
    pbvi_val_b0 = Float64(AdaptiveManagement.alpha_value(pbvi_pol, b0))
    pbvi_action_b0 = AdaptiveManagement.alpha_action(pbvi_pol, b0)

    # ==========================================================================
    # Stage 7: DecisionAnalysis — 5 Actions × 16 SHIELD Knowledge-Gap States + VOI
    # ==========================================================================
    actions = Symbol[:no_intervention, :strict_biosecurity_only, :ex_situ_assurance_colony,
                     :swab_triggered_native_probiotic, :shield_engineered_holobiont]

    # 16 states crossing the 4 core SHIELD uncertainty axes
    pers_levels = ((:short_pers, 5.0), (:long_pers, 60.0))
    horiz_levels = ((:no_horiz, 0.0), (:pos_horiz, 0.18))
    eff_levels = ((:low_eff, 0.18), (:high_eff, 0.85))
    disr_levels = ((:benign_micro, 0.0), (:disrupt_micro, 0.38))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_pers = Symbol[]
    part_horiz = Symbol[]
    part_eff = Symbol[]
    part_disr = Symbol[]

    for (pl, pv) in pers_levels, (hl, hv) in horiz_levels, (el, ev) in eff_levels,
        (dl, dv) in disr_levels
        sname = Symbol(pl, :_, hl, :_, el, :_, dl)
        push!(state_names, sname)
        push!(state_meta,
              (; name=sname, pers_days=pv, horiz_rate=hv, efficacy=ev, disruption=dv))
        push!(part_pers, pl)
        push!(part_horiz, hl)
        push!(part_eff, el)
        push!(part_disr, dl)
    end

    # Evaluate genuine MultiHostEnvModel outcomes for each SHIELD uncertainty state
    Q = Matrix{Float64}(undef, length(actions), length(state_names))
    # Precompute non-SHIELD strategies (independent of engineered SHIELD parameters)
    u_none_base = 100.0 * surv_trit_none - 18.0 * max(0.0, ngm_none.r0 - 1.0)
    u_biosec_base = 100.0 * surv_trit_biosec - 15.0 * max(0.0, ngm_biosec.r0 - 1.0) - 11.5
    # Ex-situ assurance colony preserves genetic lineage (high insurance floor) at higher ongoing cost
    u_exsitu_base = 100.0 * (0.45 * surv_trit_biosec + 0.45) - 24.0
    u_native_base = 100.0 * surv_trit_native - 14.0 * max(0.0, ngm_native.r0 - 1.0) - 14.5

    for (j, st) in enumerate(state_meta)
        # Thermal mismatch penalty coupled to persistence regime (cool spring pond 12.5 degC)
        therm_mult_s = st.pers_days > 20.0 ?
                       clamp(1.0 - 0.25 * (1.0 - probiotic_perf_pond), 0.3, 1.0) :
                       clamp(1.0 - 0.70 * (1.0 - probiotic_perf_pond), 0.15, 1.0)
        # Effective prophylactic & treatment rates of SHIELD under state (pers, horiz, eff)
        cov_s = clamp((st.pers_days / (st.pers_days + 18.0)) *
                      (1.0 + 3.2 * st.horiz_rate) * st.efficacy * therm_mult_s, 0.0, 1.15)
        m_s = _build_bsal_multihost_model(; n_triturus=sc.n_triturus,
                                          n_lissotriton=sc.n_lissotriton,
                                          ttd_newt=ttd_newt, spore_days=spore_days,
                                          temp_scale=temp_scale_pond,
                                          biosecurity_reduction=0.40,
                                          probiotic_vacc=0.075 * cov_s,
                                          probiotic_treat=0.060 * cov_s,
                                          microbiome_penalty=st.disruption)
        ngm_s = WildlifeEpidemiology.multihost_ngm(m_s)
        sim_s = WildlifeEpidemiology.simulate_multihost(m_s; tspan=(0.0, 180.0), dt=1.0)
        surv_s = _trit_surv(sim_s)
        # Re-application logistics cost higher when persistence is short; biosafety penalty if both
        # horizontal transfer is active and resident microbiome disruption occurs
        redose_cost = st.pers_days < 15.0 ? 11.0 : 3.5
        biosafety_pen = 26.0 * st.disruption * (1.0 + 3.0 * st.horiz_rate)
        shield_score = 100.0 * surv_s - 14.0 * max(0.0, ngm_s.r0 - 1.0) - 10.5 -
                       redose_cost - biosafety_pen

        # Native probiotic also slightly sensitive to efficacy/thermal regime
        native_adj = st.efficacy > 0.5 ? 2.5 : -2.0

        Q[1, j] = u_none_base
        Q[2, j] = u_biosec_base
        Q[3, j] = u_exsitu_base
        Q[4, j] = u_native_base + native_adj
        Q[5, j] = shield_score
    end

    # Construct 16-state beliefs from Cooke PW-DM, Equal-Weight DM, cautious herpetologist, and optimistic engineer
    function _product_prior(p_long::Float64, p_horiz::Float64, p_eff::Float64,
                            p_disr::Float64)
        w = Vector{Float64}(undef, length(state_meta))
        for (j, st) in enumerate(state_meta)
            wp = st.pers_days > 20.0 ? p_long : (1.0 - p_long)
            wh = st.horiz_rate > 0.05 ? p_horiz : (1.0 - p_horiz)
            we = st.efficacy > 0.50 ? p_eff : (1.0 - p_eff)
            wd = st.disruption > 0.10 ? p_disr : (1.0 - p_disr)
            w[j] = wp * wh * we * wd
        end
        return w ./ sum(w)
    end

    # Anchor PW-DM probabilities directly to Cooke dm_target_quantiles medians
    pw_med_pers = cooke_res.dm_target_quantiles[1, 2]
    pw_med_horiz = cooke_res.dm_target_quantiles[2, 2]
    pw_med_eff = cooke_res.dm_target_quantiles[3, 2]
    ew_med_pers = cooke_res.ew_target_quantiles[1, 2]
    ew_med_horiz = cooke_res.ew_target_quantiles[2, 2]
    ew_med_eff = cooke_res.ew_target_quantiles[3, 2]

    prior_pw = _product_prior(clamp(pw_med_pers / 50.0, 0.20, 0.80),
                              clamp(pw_med_horiz / 0.15, 0.20, 0.80),
                              clamp(pw_med_eff, 0.20, 0.80), 0.35)
    prior_ew = _product_prior(clamp(ew_med_pers / 50.0, 0.20, 0.80),
                              clamp(ew_med_horiz / 0.15, 0.20, 0.80),
                              clamp(ew_med_eff, 0.20, 0.80), 0.40)
    prior_cautious = _product_prior(0.20, 0.20, 0.25, 0.65)
    prior_optimistic = _product_prior(0.78, 0.72, 0.80, 0.15)

    pt = DecisionAnalysis.PayoffTable(actions, state_names, Q)
    dp = DecisionAnalysis.DecisionProblem(pt,
                                          DecisionAnalysis.FiniteBelief(state_names,
                                                                        prior_pw);
                                          baseline=:no_intervention)
    credal = DecisionAnalysis.CredalSet(state_names,
                                        [prior_pw, prior_ew, prior_cautious,
                                         prior_optimistic])
    dp_credal = DecisionAnalysis.DecisionProblem(pt, credal; baseline=:no_intervention)

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = DecisionAnalysis.first_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp))
    evppi_pers = Float64(DecisionAnalysis.evppi(dp, part_pers))
    evppi_horiz = Float64(DecisionAnalysis.evppi(dp, part_horiz))
    evppi_eff = Float64(DecisionAnalysis.evppi(dp, part_eff))
    evppi_disr = Float64(DecisionAnalysis.evppi(dp, part_disr))
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal;
                                            rule=DecisionAnalysis.GammaMaximin())

    # Contained pre-release R&D battery: skin-explant cross-lineage screen + mesocosm persistence/microbiome assay
    # 8 composite lab signals resolving (persistence x efficacy x microbiome disruption) with 82% accuracy
    L_lab = zeros(Float64, 8, length(state_names))
    for (j, st) in enumerate(state_meta)
        true_sig = (st.pers_days > 20.0 ? 4 : 0) + (st.efficacy > 0.50 ? 2 : 0) +
                   (st.disruption > 0.10 ? 1 : 0) + 1
        for z in 1:8
            L_lab[z, j] = (z == true_sig) ? 0.79 : 0.03
        end
    end
    lab_signals = Symbol[:short_low_benign, :short_low_disr, :short_high_benign,
                         :short_high_disr, :long_low_benign, :long_low_disr,
                         :long_high_benign, :long_high_disr]
    exp_contained_screen = DecisionAnalysis.Experiment(L_lab; signals=lab_signals,
                                                       states=state_names, cost=1.20)
    evsi_contained = Float64(DecisionAnalysis.evsi(dp, exp_contained_screen))
    enbs_contained = Float64(DecisionAnalysis.enbs(dp, exp_contained_screen))

    metrics = Dict{Symbol,Float64}(:cooke_pw_combined_score => cooke_res.dm_combined_score,
                                   :cooke_ew_combined_score => cooke_res.ew_combined_score,
                                   :cooke_pw_efficacy_median => pw_med_eff,
                                   :cooke_ew_efficacy_median => ew_med_eff,
                                   :linear_pool_mean_efficacy => mean(lin_pool_pw),
                                   :log_pool_mean_efficacy => mean(log_pool_pw),
                                   :expert_variance_within => vdecomp_pw.within,
                                   :expert_variance_between => vdecomp_pw.between,
                                   :bn_posterior_bsal_pos_swab => post_bsal_given_pos[2],
                                   :bn_posterior_bsal_neg_swab => post_bsal_given_neg[2],
                                   :bsal_r0_no_action => ngm_none.r0,
                                   :bsal_r0_biosecurity => ngm_biosec.r0,
                                   :bsal_r0_native_probiotic => ngm_native.r0,
                                   :bsal_r0_shield => ngm_shield.r0,
                                   :bsal_thermal_topt_c => thermal_curve.Topt,
                                   :bsal_thermal_r0_max => thermal_curve.r0_max,
                                   :probiotic_thermal_perf_at_pond => probiotic_perf_pond,
                                   :probiotic_thermal_mismatch_index =>
                                       thermal_mismatch_pond.mismatch_index,
                                   :bsal_cold_refuge_fraction =>
                                       thermal_mismatch_profile.refuge_fraction,
                                   :triturus_survival_180d_no_action => surv_trit_none,
                                   :triturus_survival_180d_biosecurity => surv_trit_biosec,
                                   :triturus_survival_180d_native => surv_trit_native,
                                   :triturus_survival_180d_shield => surv_trit_shield,
                                   :swab_naive_occupancy => fp_fit.naive_occupancy,
                                   :swab_corrected_occupancy => fp_fit.psi,
                                   :swab_false_positive_rate => fp_fit.p10,
                                   :dynamic_occ_colonisation => dyn_fit.gamma[1],
                                   :edna_mutual_info_bits => mi_edna_bits,
                                   :swab_mutual_info_bits => mi_swab_bits,
                                   :pva_extinction_prob_no_action =>
                                       pva_res_none.final_extinction_prob,
                                   :pva_extinction_prob_biosecurity =>
                                       pva_res_biosec.final_extinction_prob,
                                   :pva_extinction_prob_shield =>
                                       pva_res_shield.final_extinction_prob,
                                   :persistence_resilience_no_action => persist_none.value,
                                   :persistence_resilience_shield => persist_shield.value,
                                   :pomdp_qmdp_value => qmdp_val_b0,
                                   :pomdp_pbvi_value => pbvi_val_b0,
                                   :pomdp_observability_gap => max(0.0,
                                                                   qmdp_val_b0 -
                                                                   pbvi_val_b0),
                                   :expected_utility_recommended => maximum(meu_res.scores),
                                   :expected_gain_over_baseline =>
                                       maximum(DecisionAnalysis.expected_gain_over_baseline(dp)))

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :evppi_insitu_persistence => evppi_pers,
                                       :evppi_horizontal_transmission => evppi_horiz,
                                       :evppi_cross_genotype_efficacy => evppi_eff,
                                       :evppi_microbiome_disruption => evppi_disr,
                                       :evsi_contained_explant_mesocosm => evsi_contained,
                                       :enbs_contained_explant_mesocosm => enbs_contained,
                                       :robust_evpi_gamma_maximin =>
                                           Float64(rob_evpi.value),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    stages = (;
              elicitation=(; cooke_res, eff_fitted, lin_pool_pw, lin_pool_ew, log_pool_pw,
                           vdecomp_pw, credal_eff),
              bn=(; bn_data, bn_struct, bn_fit, post_bsal_given_pos, post_bsal_given_neg),
              epidemiology=(; epi_none, epi_biosec, epi_native, epi_shield, ngm_none,
                            ngm_biosec, ngm_native, ngm_shield, sim_none, sim_biosec,
                            sim_native, sim_shield, bsal_tpc_raw, probiotic_tpc,
                            thermal_mismatch_pond, thermal_mismatch_profile,
                            thermal_curve),
              monitoring=(; fp_sim, fp_fit, dyn_sim, dyn_fit, edna_ch, swab_ch, edna_exp),
              pva=(; pva_none, pva_biosec, pva_shield, pva_res_none, pva_res_biosec,
                   pva_res_shield, persist_none, persist_shield),
              adaptive=(; mdp, mdp_pol, pomdp, qmdp_pol, pbvi_pol, pomdp_sim,
                        pbvi_action_b0),
              decision=(; payoff_table=pt, problem=dp, credal_problem=dp_credal, meu_res,
                        gamma_res, regret_res, exp_contained_screen, rob_evpi))

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end

_register_case_study!(:wildlife_disease_shield, wildlife_disease_shield_spec)
