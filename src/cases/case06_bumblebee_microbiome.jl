# Case Study 06: Engineering the Bumblebee Gut Microbiome Against Neonicotinoids
#
# CRITICAL SCIENTIFIC INTEGRITY NOTE:
# No published laboratory-to-field or semi-field trial has yet demonstrated an engineered
# Snodgrassella alvi (or Gilliamella) strain degrading neonicotinoids inside living
# Bombus terrestris colonies. Every in-vivo detoxification, 12-week colony retention,
# queen-diapause carryover, competitive fitness-cost, floral spillover, and metabolite
# toxicity parameter is explicitly tagged :knowledge_gap and analysed through structured
# expert elicitation, credal ambiguity, info-gap robustness, and EVPI/EVPPI/EVSI.

const _CASE06_KEY_CITATIONS = String["Whitehorn2012", "Gill2012", "Rundlof2015",
                                     "Woodcock2017", "Baron2017", "Botias2021",
                                     "Goulson2015", "Manjon2018", "Kraus2009", "Koch2011",
                                     "Kwong2016", "Rothman2019", "Rothman2020",
                                     "Hotchkiss2022", "Motta2018", "Leonard2018",
                                     "Leonard2020", "Lariviere2024", "Chhun2024",
                                     "Chhun2026", "Zhou2013", "Lu2016", "Phugare2015",
                                     "Mori2021", "Pascual2023", "Redford2013"]

const _CASE06_ACTIONS = Symbol[:no_intervention, :neonic_phaseout_floral_buffer,
                               :native_probiotic_supplement,
                               :engineered_salvi_paratransgenesis]

"""
    bumblebee_microbiome_spec() -> CaseStudySpec

Return the complete literature-backed specification for Case Study 06
(`06_bumblebee_microbiome_neonics`): *Bombus terrestris* colonies and their socially
transmitted gut symbiont *Snodgrassella alvi* under field-realistic neonicotinoid exposure,
comparing hypothetical paratransgenic detoxification against landscape neonicotinoid
phase-out and floral-strip restoration.

All 15 [`LiteratureParameter`](@ref) entries (including 4 `:proxy_taxon` transfers from
*Apis mellifera* and 6 unmeasured `:knowledge_gap` parameters) and 7 [`KnowledgeGap`](@ref)
entries trace to verified primary sources in `vignettes/references.bib`.
"""
function bumblebee_microbiome_spec()
    params = LiteratureParameter[LiteratureParameter(:imidacloprid_queen_reduction,
                                                     "Proportional reduction in B. terrestris queen production under imidacloprid",
                                                     0.85, 0.70, 0.95, "proportion",
                                                     :empirical, ["Whitehorn2012"],
                                                     "Bombus terrestris (UK semi-field experiment)",
                                                     "85% reduction in new queen production following field-realistic imidacloprid exposure prior to field placement."),
                                 LiteratureParameter(:imidacloprid_field_conc_ppb,
                                                     "Field-realistic nectar and pollen imidacloprid concentration",
                                                     6.0, 0.7, 10.0, "ppb (ug/kg)",
                                                     :empirical,
                                                     ["Whitehorn2012", "Gill2012"],
                                                     "Bombus terrestris European agroecosystem exposures",
                                                     "0.7-6 ppb nectar/pollen in Whitehorn2012 and 10 ppb chronic sucrose in Gill2012 impairing foraging and raising colony failure."),
                                 LiteratureParameter(:thiamethoxam_colony_init_reduction,
                                                     "Reduction in B. terrestris queen colony initiation under thiamethoxam",
                                                     0.26, 0.15, 0.40, "proportion",
                                                     :empirical, ["Baron2017"],
                                                     "Bombus terrestris spring queens (UK)",
                                                     "2.4 ppb thiamethoxam reduced proportion of queens laying eggs to initiate colonies by 26%, elevating extinction risk."),
                                 LiteratureParameter(:thiamethoxam_field_conc_ppb,
                                                     "Field-realistic spring queen thiamethoxam exposure",
                                                     2.4, 1.0, 5.0, "ppb (ug/kg)",
                                                     :empirical,
                                                     ["Baron2017", "Woodcock2017",
                                                      "Rundlof2015"],
                                                     "UK, Swedish, German, and Hungarian oilseed-rape agroecosystems",
                                                     "2.4 ppb tested in Baron2017; nest neonicotinoid residues negatively correlated with queen production across three European countries."),
                                 LiteratureParameter(:colony_active_duration_wk,
                                                     "Annual temperate B. terrestris colony active duration",
                                                     12.0, 10.0, 16.0, "weeks", :empirical,
                                                     ["Whitehorn2012", "Rundlof2015",
                                                      "Botias2021"],
                                                     "Temperate European Bombus terrestris",
                                                     "Annual eusocial colony cycle from spring founding through worker build-up to late-summer gyne/male production before diapause."),
                                 LiteratureParameter(:proxy_salvi_dsrna_persistence_d,
                                                     "Demonstrated engineered S. alvi functional persistence in caged bees",
                                                     15.0, 5.0, 15.0, "days", :proxy_taxon,
                                                     ["Leonard2020", "Leonard2018"],
                                                     "Apis mellifera caged laboratory assays (proxy for Bombus)",
                                                     "Engineered S. alvi maintained continuous dsRNA expression for >=15 d in caged honeybees (5 d colonisation in Leonard2018); not a xenobiotic assay."),
                                 LiteratureParameter(:proxy_salvi_dwv_survival_gain,
                                                     "Host survival improvement from engineered S. alvi (antiviral proof of concept)",
                                                     0.365, 0.20, 0.50, "proportion",
                                                     :proxy_taxon, ["Leonard2020"],
                                                     "Apis mellifera caged DWV challenge (proxy for paratransgenic efficacy)",
                                                     "Increased day-10 survival by 36.5% under viral challenge; not a neonicotinoid detoxification measurement."),
                                 LiteratureParameter(:proxy_highcopy_plasmid_ret_7d,
                                                     "High-copy plasmid retention in S. alvi after 7 days in vivo",
                                                     0.28, 0.00, 0.28, "proportion",
                                                     :proxy_taxon,
                                                     ["Chhun2024", "Lariviere2024",
                                                      "Chhun2026"],
                                                     "Apis mellifera biosensor assay (proxy for Bombus)",
                                                     "High-copy pBBR1 plasmids dropped to median 28% at 7 d and 0% by 14 d due to metabolic burden; low-copy or chromosomal integrations are far more stable."),
                                 LiteratureParameter(:proxy_microbiome_pesticide_sensitivity,
                                                     "Vulnerability of core S. alvi to agrochemical dysbiosis",
                                                     0.50, 0.15, 0.80, "proportion",
                                                     :proxy_taxon,
                                                     ["Motta2018", "Rothman2019",
                                                      "Rothman2020", "Hotchkiss2022",
                                                      "Koch2011"],
                                                     "Apis mellifera and Bombus spp. gut microbiota studies",
                                                     "Glyphosate depletes S. alvi via class I EPSPS; selenate and imidacloprid perturb Bombus gut communities while intact microbiota protects against Crithidia bombi."),
                                 LiteratureParameter(:in_vivo_neonic_clearance_frac,
                                                     "In-vivo neonicotinoid clearance fraction by engineered S. alvi before neurotoxicity",
                                                     0.35, 0.00, 0.80, "proportion",
                                                     :knowledge_gap,
                                                     ["Zhou2013", "Lu2016", "Phugare2015",
                                                      "Mori2021", "Kwong2016"],
                                                     "Unmeasured in living Bombus terrestris (soil/fungal enzyme pathways only)",
                                                     "S. alvi colonises the hindgut ileum downstream of midgut absorption into haemolymph; in-vivo clearance kinetics before nAChR binding are unmeasured."),
                                 LiteratureParameter(:colony_construct_retention_12wk,
                                                     "Engineered construct retention across full 12-week B. terrestris colony cycle",
                                                     0.40, 0.05, 0.90, "proportion",
                                                     :knowledge_gap,
                                                     ["Chhun2024", "Lariviere2024",
                                                      "Koch2011"],
                                                     "Unmeasured across a 12-week bumblebee colony cycle",
                                                     "Only 5-15 day caged A. mellifera trials exist; 12-week chromosomal stability and nestmate faecal transmission across worker cohorts remain untested."),
                                 LiteratureParameter(:queen_diapause_transmission_prob,
                                                     "Vertical persistence of engineered S. alvi through overwintering queen diapause",
                                                     0.20, 0.00, 0.70, "probability",
                                                     :knowledge_gap,
                                                     ["Kwong2016", "Koch2011"],
                                                     "Unmeasured in overwintering Bombus terrestris queens",
                                                     "Determines whether paratransgenesis persists across generations or requires costly annual re-inoculation, and sets environmental reversibility."),
                                 LiteratureParameter(:engineered_symbiont_fitness_cost,
                                                     "Competitive fitness penalty of heterologous enzyme expression in S. alvi",
                                                     0.25, 0.05, 0.60, "proportion",
                                                     :knowledge_gap,
                                                     ["Chhun2024", "Lariviere2024"],
                                                     "Unmeasured for heterologous neonicotinoid-degrading payloads",
                                                     "High-copy expression burden eliminated engineered S. alvi within 14 d in Chhun2024; cofactor demand in microaerophilic gut biofilms may allow wild-type takeover."),
                                 LiteratureParameter(:floral_horizontal_spillover_prob,
                                                     "Probability of engineered S. alvi or construct spillover via shared flowers",
                                                     0.10, 0.001, 0.40, "probability",
                                                     :knowledge_gap,
                                                     ["Kwong2016", "Kraus2009",
                                                      "Goulson2015"],
                                                     "Unmeasured in field pollinator networks",
                                                     "Despite Apis-vs-Bombus host specificity, landscape bumblebee foraging and faecal deposition on shared flowers could transfer strains to sympatric wild Bombus."),
                                 LiteratureParameter(:metabolite_residual_toxicity_ratio,
                                                     "Relative toxicity of microbial breakdown metabolites vs parent neonicotinoid",
                                                     0.30, 0.05, 1.20, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Manjon2018", "Zhou2013", "Lu2016",
                                                      "Phugare2015"],
                                                     "Unmeasured in Bombus terrestris",
                                                     "Critical caveat: thiamethoxam metabolises via bee-toxic clothianidin, and partial nitroreduction intermediates can retain or amplify nAChR toxicity (>1.0).")]

    gaps = KnowledgeGap[KnowledgeGap(:bee_in_vivo_detox_kinetics,
                                     :in_vivo_neonic_clearance_frac,
                                     "Whether heterologous neonicotinoid-degrading enzymes expressed in hindgut-resident S. alvi detoxify imidacloprid, clothianidin, or thiamethoxam rapidly enough before midgut absorption causes neurotoxicity in B. terrestris.",
                                     "If midgut uptake precedes hindgut degradation, engineered S. alvi yields zero colony protection despite in-vitro enzyme activity; dominates EVPI over downstream choices.",
                                     "ExpertElicitation multi-expert LinearPool + CredalSet contrasting midgut-bypass vs hindgut-clearance beliefs, EVPPI, and EVSI for caged pharmacokinetic assays.",
                                     "LC-MS/MS time-course quantification of parent neonicotinoid and metabolites in midgut, hindgut, haemolymph, and brain of B. terrestris workers colonised with engineered vs wild-type S. alvi.",
                                     :high),
                        KnowledgeGap(:bee_colony_cycle_retention,
                                     :colony_construct_retention_12wk,
                                     "Chromosomal stability and social transmission fidelity of engineered S. alvi across a full 12-week B. terrestris colony lifecycle under competitive native gut microbiota.",
                                     "Rapid construct loss (as in 14-day pBBR1 loss in Chhun2024) collapses colony protection prior to late-season queen production, favouring pesticide phase-out instead.",
                                     "WildlifeEpidemiology 84-day MultiHostEnvModel contrasting pBBR1 plasmid decay vs chromosomal retention, plus EVPPI and microcolony EVSI.",
                                     "Longitudinal 12-week noninvasive faecal qPCR and amplicon tracking in contained B. terrestris colonies founded with chromosomally engineered S. alvi.",
                                     :high),
                        KnowledgeGap(:bee_queen_diapause_carryover,
                                     :queen_diapause_transmission_prob,
                                     "Survival of engineered S. alvi through 4-6 month overwintering B. terrestris queen diapause and vertical inoculation of first-brood spring workers.",
                                     "Governs multi-year cost-effectiveness (annual re-inoculation vs self-sustaining) and environmental persistence / reversibility for biosafety regulators.",
                                     "Multi-year Bombus demographic MPM and stochastic PVA coupling diapause carryover probability to recurring inoculation cost.",
                                     "Controlled artificial-hibernation trials tracking engineered S. alvi CFU titres and genetic integrity in pre-diapause, post-diapause, and post-founding B. terrestris queens.",
                                     :high),
                        KnowledgeGap(:bee_symbiont_fitness_cost,
                                     :engineered_symbiont_fitness_cost,
                                     "Competitive fitness penalty in S. alvi and host metabolic/immune cost imposed by constitutive or inducible heterologous P450, nitroreductase, or nitrile hydratase expression.",
                                     "High expression burden causes competitive displacement by wild-type S. alvi and can weaken native microbiome protection against Crithidia bombi.",
                                     "WildlifeEpidemiology CoinfectionModel competition between engineered and wild-type S. alvi coupled to 12-week retention decay.",
                                     "In-vivo co-colonisation competition assays (engineered vs barcoded wild-type S. alvi) in germ-free and conventional B. terrestris with and without C. bombi challenge.",
                                     :high),
                        KnowledgeGap(:bee_floral_spillover_containment,
                                     :floral_horizontal_spillover_prob,
                                     "Rate of horizontal transmission of engineered S. alvi or mobile genetic elements via shared flowers to sympatric wild Bombus species, Apis mellifera, and solitary bees.",
                                     "Uncontained horizontal spread triggers severe precautionary penalties and may disqualify open-field deployment unless auxotrophic/kill-switch containment is proven.",
                                     "BipartiteEcologicalNetworks wildflower-pollinator ODE plus MultiHostEnvModel floral reservoir W and GammaMaximin precautionary evaluation.",
                                     "Enclosed flight-cage shared-flower transmission experiments pairing inoculated B. terrestris with sympatric B. pascuorum, B. lapidarius, and A. mellifera.",
                                     :high),
                        KnowledgeGap(:bee_metabolite_toxicity,
                                     :metabolite_residual_toxicity_ratio,
                                     "Toxicity of intermediate microbial transformation products (such as clothianidin from thiamethoxam or desnitro/olefin imidacloprid derivatives) to Bombus nAChRs.",
                                     "Incomplete degradation pathways could convert thiamethoxam into equally or more persistent bee-toxic clothianidin, causing net harm (>1.0 toxicity ratio).",
                                     "Explicit uncertainty axis spanning [0.15, 1.05] in the 16-state decision problem and EVPPI/EVSI safety-gate screening.",
                                     "Acute and chronic oral LD50 and sublethal proboscis-extension and foraging assays on B. terrestris using purified microbial degradation intermediates identified by LC-HRMS.",
                                     :medium),
                        KnowledgeGap(:bee_regulatory_social_licence, :structural,
                                     "Regulatory pathway (GMO vs live microbial product), liability, and public, beekeeper, and farmer acceptability of releasing engineered gut bacteria into wild bumblebees versus neonicotinoid restriction.",
                                     "Regulatory or social veto can render open-field paratransgenesis infeasible regardless of laboratory efficacy, leaving landscape pesticide phase-out and floral strips dominant.",
                                     "CredalSet contrasting synthetic-biology vs precautionary regulatory priors, EAdmissible overlap, and Ben-Haim info-gap robustness.",
                                     "Early regulatory pre-submission scoping (EFSA / UK Defra-ACRE) paired with structured stakeholder deliberation among beekeepers, conservation NGOs, and arable growers.",
                                     :high)]

    return CaseStudySpec(:bumblebee_microbiome, "06_bumblebee_microbiome_neonics",
                         "Engineering the Bumblebee Gut Microbiome Against Neonicotinoids",
                         "Buff-tailed bumblebee (Bombus terrestris) colonies and socially transmitted core gut symbionts (Snodgrassella alvi) under field-realistic systemic neonicotinoid exposure in European agroecosystems, evaluating hypothetical paratransgenesis against neonicotinoid phase-out and floral habitat restoration.",
                         "Temperate European agricultural landscapes (UK, Sweden, Germany, Hungary field studies; Apis and Bombus laboratory microbiome platforms).",
                         String["ARIA TA1 — Conceptual alignment: pollinator-symbiont resilience under agrochemical stress (explicitly noting absence of in-vivo field trials)",
                                "ARIA TA5 — Biosafety, horizontal spillover containment, and regulatory social licence for engineered host-associated microbiomes"],
                         Symbol[:WildlifeEpidemiology, :MatrixProjectionModels,
                                :PopulationViability, :BipartiteEcologicalNetworks,
                                :ExpertElicitation, :DecisionAnalysis, :ResilienceCore,
                                :EcologicalInterfaces],
                         Symbol[:CategoricalEcology], params, gaps,
                         copy(_CASE06_KEY_CITATIONS),
                         "Rigorous decision-analytic evaluation of hypothetical Snodgrassella alvi paratransgenesis against neonicotinoid phase-out and floral buffers for Bombus terrestris, integrating symbiont transmission/plasmid-decay dynamics, multi-year colony viability, wildflower-pollinator network spillover, multi-expert elicitation, credal ambiguity, Ben-Haim info-gap robustness, and per-gap EVPI/EVPPI/EVSI.")
end

"""
    bumblebee_microbiome_scenario(; horizon=20, initial_queens=250.0, pva_reps=120,
                                    in_vivo_clearance=nothing,
                                    colony_retention_12wk=nothing,
                                    diapause_carryover=nothing,
                                    symbiont_fitness_cost=nothing,
                                    floral_spillover=nothing,
                                    metabolite_toxicity=nothing) -> NamedTuple

Build a validated parameter configuration for Case Study 06 (`bumblebee_microbiome`),
drawing baseline values from [`bumblebee_microbiome_spec`](@ref) and allowing direct
stress-testing of the 6 unmeasured `:knowledge_gap` parameters.
"""
function bumblebee_microbiome_scenario(; horizon::Integer=20, initial_queens::Real=250.0,
                                       pva_reps::Integer=120,
                                       in_vivo_clearance::Union{Nothing,Real}=nothing,
                                       colony_retention_12wk::Union{Nothing,Real}=nothing,
                                       diapause_carryover::Union{Nothing,Real}=nothing,
                                       symbiont_fitness_cost::Union{Nothing,Real}=nothing,
                                       floral_spillover::Union{Nothing,Real}=nothing,
                                       metabolite_toxicity::Union{Nothing,Real}=nothing)
    spec = bumblebee_microbiome_spec()
    H = Int(horizon)
    H >= 5 || throw(ArgumentError("horizon must be >= 5 years, got $horizon"))
    Q0 = Float64(initial_queens)
    Q0 > 0.0 || throw(ArgumentError("initial_queens must be positive, got $initial_queens"))
    reps = Int(pva_reps)
    reps >= 20 || throw(ArgumentError("pva_reps must be >= 20, got $pva_reps"))

    clr = in_vivo_clearance === nothing ?
          parameter_value(spec, :in_vivo_neonic_clearance_frac) : Float64(in_vivo_clearance)
    ret12 = colony_retention_12wk === nothing ?
            parameter_value(spec, :colony_construct_retention_12wk) :
            Float64(colony_retention_12wk)
    diap = diapause_carryover === nothing ?
           parameter_value(spec, :queen_diapause_transmission_prob) :
           Float64(diapause_carryover)
    fit_c = symbiont_fitness_cost === nothing ?
            parameter_value(spec, :engineered_symbiont_fitness_cost) :
            Float64(symbiont_fitness_cost)
    spill = floral_spillover === nothing ?
            parameter_value(spec, :floral_horizontal_spillover_prob) :
            Float64(floral_spillover)
    metab = metabolite_toxicity === nothing ?
            parameter_value(spec, :metabolite_residual_toxicity_ratio) :
            Float64(metabolite_toxicity)

    (0.0 <= clr <= 1.0) || throw(ArgumentError("in_vivo_clearance must lie in [0, 1]"))
    (0.0 <= ret12 <= 1.0) ||
        throw(ArgumentError("colony_retention_12wk must lie in [0, 1]"))
    (0.0 <= diap <= 1.0) || throw(ArgumentError("diapause_carryover must lie in [0, 1]"))
    (0.0 <= fit_c <= 1.0) ||
        throw(ArgumentError("symbiont_fitness_cost must lie in [0, 1]"))
    (0.0 <= spill <= 1.0) || throw(ArgumentError("floral_spillover must lie in [0, 1]"))
    (0.0 <= metab <= 2.0) || throw(ArgumentError("metabolite_toxicity must lie in [0, 2]"))

    return (; spec, horizon=H, initial_queens=Q0, pva_reps=reps,
            imidacloprid_queen_reduction=parameter_value(spec,
                                                         :imidacloprid_queen_reduction),
            imidacloprid_field_conc_ppb=parameter_value(spec, :imidacloprid_field_conc_ppb),
            thiamethoxam_colony_init_reduction=parameter_value(spec,
                                                               :thiamethoxam_colony_init_reduction),
            thiamethoxam_field_conc_ppb=parameter_value(spec, :thiamethoxam_field_conc_ppb),
            colony_active_duration_wk=parameter_value(spec, :colony_active_duration_wk),
            proxy_salvi_dsrna_persistence_d=parameter_value(spec,
                                                            :proxy_salvi_dsrna_persistence_d),
            proxy_highcopy_plasmid_ret_7d=parameter_value(spec,
                                                          :proxy_highcopy_plasmid_ret_7d),
            proxy_microbiome_pesticide_sensitivity=parameter_value(spec,
                                                                   :proxy_microbiome_pesticide_sensitivity),
            in_vivo_neonic_clearance_frac=clr, colony_construct_retention_12wk=ret12,
            queen_diapause_transmission_prob=diap, engineered_symbiont_fitness_cost=fit_c,
            floral_horizontal_spillover_prob=spill,
            metabolite_residual_toxicity_ratio=metab)
end

# Simulate 84-day (12-week) symbiont retention & floral spillover using WildlifeEpidemiology.
function _case06_symbiont_dynamics(scen; construct::Symbol=:chromosomal,
                                   fitness_cost::Float64=scen.engineered_symbiont_fitness_cost,
                                   spillover_prob::Float64=scen.floral_horizontal_spillover_prob)
    # Chhun2024: pBBR1 drops to median 0.28 at day 7 (loss rate ~ -log(0.28)/7 ≈ 0.182/day)
    # Lariviere2024: chromosomal integration has low intrinsic loss (~0.008/day) plus fitness displacement
    gamma_loss = construct === :pbbr1_plasmid ?
                 (-log(max(scen.proxy_highcopy_plasmid_ret_7d, 0.05)) / 7.0 +
                  0.04 * fitness_cost) : (0.008 + 0.045 * fitness_cost)

    # Within-colony faecal transmission (Koch2011) vs shared-flower horizontal uptake (Kwong2016)
    beta_mat = [0.055 0.002; 0.004*spillover_prob 0.015]
    env_tr = Float64[0.012, 0.060 * spillover_prob]

    model = WildlifeEpidemiology.MultiHostEnvModel(;
                                                   species_names=[:focal_b_terrestris,
                                                                  :sympatric_wild_bombus],
                                                   compartment_type=:SIRS,
                                                   transmission_mode=:frequency,
                                                   beta=beta_mat,
                                                   gamma=[gamma_loss, gamma_loss * 1.4],
                                                   omega=[0.25, 0.25],
                                                   mu=[0.025, 0.025],
                                                   recruitment=[0.025, 0.025],
                                                   shedding=[0.18, 0.05],
                                                   env_transmission=env_tr,
                                                   env_decay=0.45,
                                                   W0=0.05,
                                                   has_environment=true,
                                                   S0=[0.10, 0.999],
                                                   I0=[0.90, 0.001],
                                                   R0=[0.0, 0.0])
    dur_d = 7.0 * scen.colony_active_duration_wk
    sim = WildlifeEpidemiology.simulate_multihost(model; tspan=(0.0, dur_d), dt=0.5)
    ngm = WildlifeEpidemiology.multihost_ngm(model)

    idx_d7 = clamp(argmin(abs.(sim.times .- 7.0)), 1, length(sim.times))
    idx_d14 = clamp(argmin(abs.(sim.times .- 14.0)), 1, length(sim.times))
    ret_d7 = sim.I[idx_d7, 1] / max(sim.total_population[idx_d7, 1], 1e-9)
    ret_d14 = sim.I[idx_d14, 1] / max(sim.total_population[idx_d14, 1], 1e-9)
    ret_end = sim.I[end, 1] / max(sim.total_population[end, 1], 1e-9)
    mean_ret = mean(sim.I[:, 1] ./ max.(sim.total_population[:, 1], 1e-9))
    spill_peak = maximum(sim.I[:, 2] ./ max.(sim.total_population[:, 2], 1e-9))

    return (; model, sim, r0=ngm.r0, ret_d7, ret_d14, ret_end, mean_ret, spill_peak)
end

# Build 3-stage annual Bombus terrestris MPM:
# [:overwintering_queen, :spring_founding_queen, :producing_colony]
function _case06_colony_mpm(exposure_mult::Float64, floral_boost::Float64,
                            dysbiosis_relief::Float64, scen)
    # Effective neonicotinoid dose severity (0 = pesticide-free, 1 = chronic field-realistic, >1 = toxic metabolite)
    eff_exp = max(0.0, exposure_mult)
    # Spring colony initiation reduced by 26% at field-realistic thiamethoxam (Baron2017)
    init_surv = clamp(0.68 * (1.0 - scen.thiamethoxam_colony_init_reduction * eff_exp) *
                      (1.0 + 0.08 * floral_boost), 0.12, 0.85)
    # Worker build-up to queen-producing colony (Gill2012 foraging loss + Koch2011 microbiome protection)
    col_surv = clamp(0.70 * (1.0 - 0.34 * eff_exp) * (1.0 + 0.12 * floral_boost) *
                     (1.0 + 0.10 * dysbiosis_relief), 0.10, 0.90)
    # Overwintering survival of newly mated gynes
    ow_surv = clamp(0.46 * (1.0 - 0.15 * eff_exp) * (1.0 + 0.06 * floral_boost), 0.12, 0.72)

    # Late-summer gyne/new-queen production per successful colony:
    # Whitehorn2012: 85% queen reduction at field-realistic imidacloprid (effective_exp = 1.0)
    base_gynes = 14.5 * (1.0 + 0.22 * floral_boost)
    neonic_queen_factor = max(0.08, 1.0 - scen.imidacloprid_queen_reduction * eff_exp)
    gynes_per_colony = base_gynes * neonic_queen_factor * (1.0 + 0.08 * dysbiosis_relief)

    # Annual 3-stage life-cycle projection: step = 1/3 of annual cycle (3 steps = 1 yr)
    # OR annualised 3-stage Lefkovitch where overwintering_queen -> founding -> producing -> new queens
    # Use a 2-stage annual cycle [:spring_queen, :autumn_gyne_cohort] for clean annual lambda:
    # Actually 3-stage annual MPM with explicit overwintering + founding + colony stages (step = 1/3 yr)
    # gives λ_annual = λ_step^3, or clean 2-stage annual MPM [:established_queen, :new_gyne] where
    # annual reproductive output is immediately readable as λ per year!
    # Let's use 3 stages where stage 1 = spring_queen, stage 2 = autumn_gyne, stage 3 = managed_reserve_queen:
    # Wait: even cleaner biologically for annual Bombus terrestris:
    # Annual step from Spring Year t to Spring Year t+1 with 2 quality classes of queens
    # ([:low_reserve_queen, :high_reserve_queen]) capturing body-condition carryover!
    p_hi_from_lo = clamp(0.32 * init_surv * col_surv * (1.0 + 0.20 * floral_boost), 0.02,
                         0.60)
    p_hi_from_hi = clamp(0.55 * init_surv * col_surv * (1.0 + 0.20 * floral_boost), 0.04,
                         0.80)

    # Annual survival = 0 (annual eusocial Bombus queens die after 1 cycle; all recruitment enters F)
    # To satisfy PVA/MPM sub-stochastic U with non-zero survival transitions while representing
    # within-year stages (winter diapause -> spring founding -> summer colony), each step = 1 season (4 months)
    # and 3 steps = 1 year, so λ_annual = λ^3!
    U = [0.0 0.0 0.0;
         init_surv 0.0 0.0;
         0.0 col_surv 0.0]
    F = [0.0 0.0 ow_surv*gynes_per_colony;
         0.0 0.0 0.0;
         0.0 0.0 0.0]

    mpm = MatrixProjectionModels.MatrixProjectionModel(U, F;
                                                       stage_names=[:overwintering_queen,
                                                                    :spring_founding_queen,
                                                                    :producing_colony])
    lam_season = MatrixProjectionModels.lambda(mpm)
    lam_annual = lam_season^3
    return (; mpm, lam_season, lam_annual,
            annual_gynes_per_founder=init_surv * col_surv * ow_surv * gynes_per_colony)
end

# Build temperate European agroecosystem wildflower-pollinator network & evaluate action.
function _case06_pollinator_network(action::Symbol, exposure_mult::Float64,
                                    floral_boost::Float64, spillover_prob::Float64)
    # 6 plant taxa x 5 pollinator taxa (Bombus terrestris first)
    # Realistic nested temperate European agroecosystem visitation structure:
    # generalist oilseed rape & knapweed visited by all 5 taxa; deep-corolla clovers/vetches/
    # dead-nettle visited preferentially by long- and medium-tongued bumblebees.
    plants = ["Brassica_napus", "Centaurea_nigra", "Trifolium_pratense",
              "Vicia_cracca", "Lotus_corniculatus", "Lamium_album"]
    pollinators = ["Bombus_terrestris", "Bombus_pascuorum", "Bombus_lapidarius",
                   "Apis_mellifera", "Osmia_bicornis"]
    W = [35.0 14.0 16.0 42.0 12.0;
         24.0 20.0 18.0 12.0 8.0;
         28.0 24.0 18.0 6.0 0.0;
         18.0 22.0 14.0 0.0 0.0;
         14.0 12.0 16.0 0.0 0.0;
         16.0 20.0 0.0 0.0 0.0]
    net = BipartiteEcologicalNetworks.WeightedBipartiteNetwork(W; row_species=plants,
                                                               col_species=pollinators,
                                                               row_guild=:plants,
                                                               col_guild=:pollinators)

    # Pollinator intrinsic growth under neonicotinoid stress vs intervention:
    # Phase-out + floral buffer lifts ALL 5 pollinator taxa and plants;
    # paratransgenesis protects only B. terrestris while potentially perturbing sympatric Bombus via spillover.
    alpha_P = fill(0.65 + 0.25 * floral_boost, 6)
    alpha_A = if action === :no_intervention
        Float64[0.12, 0.14, 0.14, 0.22, 0.10]
    elseif action === :neonic_phaseout_floral_buffer
        Float64[0.52, 0.50, 0.50, 0.54, 0.48]
    elseif action === :native_probiotic_supplement
        Float64[0.24, 0.16, 0.16, 0.22, 0.10]
    else # :engineered_salvi_paratransgenesis
        bt_alpha = clamp(0.54 - 0.42 * exposure_mult, 0.05, 0.58)
        symp_pen = 0.14 * spillover_prob
        Float64[bt_alpha, max(0.05, 0.14 - symp_pen), max(0.05, 0.14 - symp_pen), 0.22,
                0.10]
    end

    model = BipartiteEcologicalNetworks.MutualisticModel(net; alpha_P, alpha_A,
                                                         beta_intra=1.0, beta_inter=0.08,
                                                         gamma0=0.22, delta=0.5, h=0.12,
                                                         tspan=(0.0, 80.0))
    sim = BipartiteEcologicalNetworks.simulate_mutualism(model; method=:dopri5)
    b_terrestris_eq = sim.animals[1, end]
    non_target_poll_eq = mean(sim.animals[2:end, end])
    plant_eq = mean(sim.plants[:, end])
    return (; net, model, sim, b_terrestris_eq, non_target_poll_eq, plant_eq)
end

# Evaluate a single (action, state) cell for DecisionAnalysis payoff table.
function _case06_evaluate_cell(action::Symbol, scen;
                               clearance::Float64=scen.in_vivo_neonic_clearance_frac,
                               retention12::Float64=scen.colony_construct_retention_12wk,
                               metabolite_tox::Float64=scen.metabolite_residual_toxicity_ratio,
                               spillover::Float64=scen.floral_horizontal_spillover_prob,
                               diapause::Float64=scen.queen_diapause_transmission_prob)
    exposure_mult = 1.0
    floral_boost = 0.0
    dysbiosis_relief = 0.0
    cost_penalty = 0.0
    spillover_penalty = 0.0

    if action === :no_intervention
        exposure_mult = 1.0
    elseif action === :neonic_phaseout_floral_buffer
        exposure_mult = 0.24
        floral_boost = 0.70
        cost_penalty = 39.0  # landscape-scale arable transition + floral-margin subsidy cost
    elseif action === :native_probiotic_supplement
        exposure_mult = 0.80
        dysbiosis_relief = 0.65
        cost_penalty = 7.0
    else # :engineered_salvi_paratransgenesis
        # Effective detoxification = clearance * retention * (1 - residual_metabolite_toxicity)
        # Note: if metabolite_tox > 1 (e.g., clothianidin intermediate), net exposure INCREASES!
        net_detox = clearance * retention12 * (1.0 - metabolite_tox)
        exposure_mult = clamp(1.0 - net_detox, 0.08, 1.35)
        dysbiosis_relief = 0.35 * retention12 *
                           (1.0 - scen.engineered_symbiont_fitness_cost)
        # Annual re-inoculation cost falls if engineered symbiont survives queen diapause
        cost_penalty = 3.5 + 5.5 * (1.0 - diapause)
        # Biosafety & social-licence penalty for uncontained floral spillover
        spillover_penalty = 38.0 * spillover
    end

    col = _case06_colony_mpm(exposure_mult, floral_boost, dysbiosis_relief, scen)
    net_eval = _case06_pollinator_network(action, exposure_mult, floral_boost, spillover)

    # Utility balances B. terrestris reproductive viability (lambda_annual), whole-guild
    # pollination service, implementation cost, and horizontal-spillover biosafety hazard.
    viability_score = 42.0 * min(1.45, col.lam_annual)
    guild_score = 14.0 * net_eval.b_terrestris_eq + 12.0 * net_eval.non_target_poll_eq +
                  8.0 * net_eval.plant_eq
    payoff = viability_score + guild_score - cost_penalty - spillover_penalty

    return (; action, exposure_mult, lam_annual=col.lam_annual,
            annual_gynes_per_founder=col.annual_gynes_per_founder, mpm=col.mpm,
            b_terrestris_eq=net_eval.b_terrestris_eq,
            non_target_poll_eq=net_eval.non_target_poll_eq, plant_eq=net_eval.plant_eq,
            cost_penalty, spillover_penalty, payoff)
end

"""
    run_bumblebee_microbiome(; seed=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 06 analysis comparing `:no_intervention`,
`:neonic_phaseout_floral_buffer`, `:native_probiotic_supplement`, and hypothetical
`:engineered_salvi_paratransgenesis` for *Bombus terrestris* under field-realistic
neonicotinoid exposure, integrating:

1. `WildlifeEpidemiology`: 12-week *S. alvi* symbiont persistence (`MultiHostEnvModel`
   contrasting `Chhun2024` pBBR1 plasmid loss vs `Lariviere2024` chromosomal retention
   and shared-flower spillover) plus `CoinfectionModel` competition against wild-type
   symbionts / *Crithidia bombi*.
2. `MatrixProjectionModels` & `PopulationViability`: *B. terrestris* queen–colony MPM
   (`Whitehorn2012`, `Baron2017`, `Gill2012`) and 20-year stochastic PVA.
3. `BipartiteEcologicalNetworks`: temperate wildflower–bumblebee–solitary-bee network
   (`nodf`, `wnodf`, `network_specialization`, and `MutualisticModel` equilibrium contrast).
4. `ExpertElicitation`: structured quantile/PERT elicitation across three expert panels
   for unmeasured in-vivo clearance, 12-week retention, and diapause carryover, with
   `LinearPool`, `variance_decomposition`, `expert_disagreement_matrix`, and
   `experts_to_credal_set`.
5. `DecisionAnalysis`: 16-state knowledge-gap payoff table, `CredalSet`, `GammaMaximin`,
   `EAdmissible`, `info_gap_robustness`, `evpi`, `robust_evpi`, per-gap `evppi`, and
   `evsi` for caged LC-MS/MS pharmacokinetics vs 12-week microcolony qPCR trials.
"""
function run_bumblebee_microbiome(; seed::Integer=2026, kwargs...)
    scen = bumblebee_microbiome_scenario(; kwargs...)
    spec = scen.spec

    # Stage 1: WildlifeEpidemiology — pBBR1 plasmid collapse vs chromosomal retention & coinfection
    sym_plasmid = _case06_symbiont_dynamics(scen; construct=:pbbr1_plasmid)
    sym_chrom = _case06_symbiont_dynamics(scen; construct=:chromosomal)

    coinf = WildlifeEpidemiology.CoinfectionModel(; variant=:SIS,
                                                  transmission_mode=:frequency,
                                                  beta1=0.055 *
                                                        (1.0 -
                                                         scen.engineered_symbiont_fitness_cost),
                                                  beta2=0.068,
                                                  gamma1=0.015 +
                                                         0.04 *
                                                         scen.engineered_symbiont_fitness_cost,
                                                  gamma2=0.012,
                                                  sigma12=0.35,
                                                  sigma21=0.25,
                                                  N0=1.0, I1_0=0.40, I2_0=0.50)
    coinf_r0 = WildlifeEpidemiology.coinfection_r0(coinf)
    coinf_eq = WildlifeEpidemiology.coinfection_resident_equilibrium(coinf; resident=2)

    # Stage 2 & 3: Colony demography, stochastic PVA, & bipartite pollination network across actions
    action_evals = Dict{Symbol,Any}()
    for a in _CASE06_ACTIONS
        action_evals[a] = _case06_evaluate_cell(a, scen)
    end

    # Structural metrics of the wildflower-pollinator network
    base_net_eval = _case06_pollinator_network(:no_intervention, 1.0, 0.0, 0.0)
    net_conn = BipartiteEcologicalNetworks.bipartite_connectance(base_net_eval.net)
    net_nodf = BipartiteEcologicalNetworks.nodf(base_net_eval.net)
    net_wnodf = BipartiteEcologicalNetworks.wnodf(base_net_eval.net)
    net_h2 = BipartiteEcologicalNetworks.network_specialization(base_net_eval.net;
                                                                n_restarts=16,
                                                                rng=Xoshiro(Int(seed)))

    # Stochastic 20-year PVA (horizon = 20 yr * 3 seasonal steps = 60 steps)
    pva_results = Dict{Symbol,PopulationViability.PVAResult}()
    for (idx, a) in enumerate(_CASE06_ACTIONS)
        ev = action_evals[a]
        pva_mod = PopulationViability.StochasticPVAModel(ev.mpm.U, ev.mpm.F;
                                                         stage_names=ev.mpm.stage_names,
                                                         demographic_stochasticity=true,
                                                         env_sd_survival=0.22,
                                                         env_sd_fecundity=0.28,
                                                         catastrophe_prob=0.04,
                                                         catastrophe_survival_mult=0.65,
                                                         density_dependence=:beverton_holt,
                                                         carrying_capacity=4.0 *
                                                                           scen.initial_queens)
        n0_vec = Float64[scen.initial_queens, 0.0, 0.0]
        pva_results[a] = PopulationViability.simulate_pva(pva_mod; n0=n0_vec,
                                                          horizon=3 * scen.horizon,
                                                          n_reps=scen.pva_reps,
                                                          quasi_extinction_threshold=20.0,
                                                          rng=Xoshiro(Int(seed) + 200 * idx))
    end

    # Stage 4: ExpertElicitation for the unmeasured in-vivo clearance & 12-wk retention gaps
    # Three distinct experts: optimistic synthetic biologist, moderate microbiologist,
    # and cautious bee toxicologist worried about midgut absorption preceding hindgut S. alvi.
    j_synbio = ExpertElicitation.QuantileJudgement([0.10, 0.50, 0.90], [0.46, 0.66, 0.80];
                                                   expert=:synthetic_biologist, lower=0.0,
                                                   upper=0.85,
                                                   variable=:in_vivo_neonic_clearance_frac)
    j_micro = ExpertElicitation.QuantileJudgement([0.10, 0.50, 0.90], [0.12, 0.35, 0.60];
                                                  expert=:bee_microbiologist, lower=0.0,
                                                  upper=0.85,
                                                  variable=:in_vivo_neonic_clearance_frac)
    j_toxicol = ExpertElicitation.QuantileJudgement([0.10, 0.50, 0.90], [0.02, 0.12, 0.32];
                                                    expert=:ecotoxicologist, lower=0.0,
                                                    upper=0.85,
                                                    variable=:in_vivo_neonic_clearance_frac)

    fit_synbio = ExpertElicitation.fit_elicited_distribution(j_synbio; family=:beta)
    fit_micro = ExpertElicitation.fit_elicited_distribution(j_micro; family=:beta)
    fit_toxicol = ExpertElicitation.fit_elicited_distribution(j_toxicol; family=:beta)

    clearance_pool = ExpertElicitation.LinearPool([fit_synbio, fit_micro, fit_toxicol],
                                                  [0.30, 0.35, 0.35])
    clearance_vdecomp = ExpertElicitation.variance_decomposition(clearance_pool)
    clearance_disagree = ExpertElicitation.expert_disagreement_matrix([fit_synbio,
                                                                       fit_micro,
                                                                       fit_toxicol];
                                                                      metric=:js)

    # Elicited Beta-PERT priors for retention and queen diapause carryover
    pert_ret = ExpertElicitation.fit_beta_pert(0.05, 0.40, 0.90;
                                               expert=:panel_consensus,
                                               variable=:colony_construct_retention_12wk)
    pert_diap = ExpertElicitation.fit_beta_pert(0.0, 0.20, 0.70;
                                                expert=:panel_consensus,
                                                variable=:queen_diapause_transmission_prob)

    # Discretise the 3 experts' clearance distributions into a 2-state CredalSet via extension bridge
    clearance_credal_1d = ExpertElicitation.experts_to_credal_set([fit_synbio, fit_micro,
                                                                   fit_toxicol],
                                                                  [0.0, 0.35, 0.85];
                                                                  state_labels=[:midgut_bypass,
                                                                                :hindgut_clearance])

    # Stage 5: 16-state DecisionAnalysis over 4 explicit knowledge gaps
    clr_levels = [(:midgut_bypass, 0.05), (:hindgut_clearance, 0.80)]
    ret_levels = [(:construct_lost, 0.10), (:chromosomal_stable, 0.88)]
    met_levels = [(:benign_metabolite, 0.08), (:toxic_intermediate, 1.08)]
    spl_levels = [(:contained_spillover, 0.005), (:high_spillover, 0.35)]

    state_labels = Symbol[]
    part_clr = Symbol[]
    part_ret = Symbol[]
    part_met = Symbol[]
    part_spl = Symbol[]
    state_params = NamedTuple[]
    for (cl, cv) in clr_levels, (rl, rv) in ret_levels, (ml, mv) in met_levels,
        (sl, sv) in spl_levels
        push!(state_labels, Symbol(cl, :_, rl, :_, ml, :_, sl))
        push!(part_clr, cl)
        push!(part_ret, rl)
        push!(part_met, ml)
        push!(part_spl, sl)
        push!(state_params, (; clr=cv, ret=rv, met=mv, spl=sv))
    end

    n_act = length(_CASE06_ACTIONS)
    n_st = length(state_labels)
    Q = Matrix{Float64}(undef, n_act, n_st)
    for (j, sp) in enumerate(state_params)
        for (i, a) in enumerate(_CASE06_ACTIONS)
            Q[i, j] = _case06_evaluate_cell(a, scen; clearance=sp.clr, retention12=sp.ret,
                                            metabolite_tox=sp.met, spillover=sp.spl).payoff
        end
    end

    # Construct 3 expert-grounded 16-state joint CredalSet directly via the multivariate
    # ExpertElicitation.experts_to_credal_set(marginals, grids) bridge.
    # Column-major Cartesian product matches state_labels (spillover varies fastest,
    # clearance varies slowest):
    # Expert 1: synthetic biologist (optimistic on clearance, stability, containment)
    # Expert 2: bee microbiologist (moderate; credits Lariviere2024 chromosomal stability)
    # Expert 3: regulatory ecotoxicologist (cautious on midgut bypass, metabolite toxicity, spillover)
    credal_marginals = (;
                        spillover=[Distributions.Bernoulli(0.10),
                                   Distributions.Bernoulli(0.28),
                                   Distributions.Bernoulli(0.58)],
                        metabolite=[Distributions.Bernoulli(0.10),
                                    Distributions.Bernoulli(0.22),
                                    Distributions.Bernoulli(0.45)],
                        retention=[Distributions.Bernoulli(0.88),
                                   Distributions.Bernoulli(0.66),
                                   Distributions.Bernoulli(0.30)],
                        clearance=[fit_synbio, fit_micro, fit_toxicol])
    credal_grids = (; spillover=[-0.5, 0.5, 1.5], metabolite=[-0.5, 0.5, 1.5],
                    retention=[-0.5, 0.5, 1.5], clearance=[0.0, 0.35, 0.85])
    credal = ExpertElicitation.experts_to_credal_set(credal_marginals, credal_grids;
                                                     state_labels=state_labels)
    joint_priors = DecisionAnalysis.extreme_points(credal)
    pooled_prior = 0.30 .* joint_priors[1] .+ 0.35 .* joint_priors[2] .+
                   0.35 .* joint_priors[3]
    pooled_prior ./= sum(pooled_prior)

    pt = DecisionAnalysis.PayoffTable(_CASE06_ACTIONS, state_labels, Q)
    dp = DecisionAnalysis.DecisionProblem(pt,
                                          DecisionAnalysis.FiniteBelief(state_labels,
                                                                        pooled_prior);
                                          baseline=:no_intervention)
    dp_credal = DecisionAnalysis.DecisionProblem(pt, credal; baseline=:no_intervention)

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    gmax_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    eadm_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.EAdmissible())
    mmr_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    # Info-gap robustness (Ben-Haim 2006): critical requirement set to 90% of nominal MEU
    req_level = 0.90 * maximum(meu_res.scores)
    infogap_res = DecisionAnalysis.info_gap_robustness(dp, req_level)

    # Value of information: EVPI, robust EVPI, EVPPI per explicit knowledge gap, and EVSI
    evpi_val = DecisionAnalysis.evpi(dp)
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal)
    evppi_clr = DecisionAnalysis.evppi(dp, part_clr)
    evppi_ret = DecisionAnalysis.evppi(dp, part_ret)
    evppi_met = DecisionAnalysis.evppi(dp, part_met)
    evppi_spl = DecisionAnalysis.evppi(dp, part_spl)

    # Experiment 1: Caged LC-MS/MS haemolymph pharmacokinetics & metabolite toxicity study
    L_pk = Matrix{Float64}(undef, 4, n_st)
    for j in 1:n_st
        p_c = part_clr[j] === :hindgut_clearance ? (0.88, 0.12) : (0.12, 0.88)
        p_m = part_met[j] === :benign_metabolite ? (0.86, 0.14) : (0.14, 0.86)
        L_pk[1, j] = p_c[1] * p_m[1]
        L_pk[2, j] = p_c[1] * p_m[2]
        L_pk[3, j] = p_c[2] * p_m[1]
        L_pk[4, j] = p_c[2] * p_m[2]
    end
    exp_pk = DecisionAnalysis.Experiment(L_pk;
                                         signals=[:high_clr_benign, :high_clr_toxic,
                                                  :bypass_benign, :bypass_toxic],
                                         states=state_labels, cost=0.35)

    # Experiment 2: 12-week contained microcolony faecal qPCR retention study
    L_ret = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_s = part_ret[j] === :chromosomal_stable ? 0.87 : 0.13
        L_ret[1, j] = p_s
        L_ret[2, j] = 1.0 - p_s
    end
    exp_ret = DecisionAnalysis.Experiment(L_ret;
                                          signals=[:construct_retained_12wk,
                                                   :construct_lost_early],
                                          states=state_labels, cost=0.25)

    evsi_pk = DecisionAnalysis.evsi(dp, exp_pk)
    evsi_ret = DecisionAnalysis.evsi(dp, exp_ret)
    rob_evsi_pk = DecisionAnalysis.robust_evsi(dp_credal, exp_pk)

    rec_action = DecisionAnalysis.first_choice(meu_res)

    idx_phaseout = findfirst(==(:neonic_phaseout_floral_buffer), _CASE06_ACTIONS)
    idx_para = findfirst(==(:engineered_salvi_paratransgenesis), _CASE06_ACTIONS)

    metrics = Dict{Symbol,Float64}(:pbbr1_day7_retention => sym_plasmid.ret_d7,
                                   :pbbr1_day14_retention => sym_plasmid.ret_d14,
                                   :chromosomal_12wk_retention => sym_chrom.ret_end,
                                   :sympatric_spillover_peak => sym_chrom.spill_peak,
                                   :coinfection_engineered_r0 => coinf_r0.r0_1,
                                   :coinfection_wildtype_r0 => coinf_r0.r0_2,
                                   :baseline_annual_lambda =>
                                       action_evals[:no_intervention].lam_annual,
                                   :phaseout_annual_lambda =>
                                       action_evals[:neonic_phaseout_floral_buffer].lam_annual,
                                   :paratransgenesis_baseline_lambda =>
                                       action_evals[:engineered_salvi_paratransgenesis].lam_annual,
                                   :pva_no_intervention_ext_prob =>
                                       pva_results[:no_intervention].final_extinction_prob,
                                   :pva_phaseout_ext_prob =>
                                       pva_results[:neonic_phaseout_floral_buffer].final_extinction_prob,
                                   :pva_paratransgenesis_ext_prob =>
                                       pva_results[:engineered_salvi_paratransgenesis].final_extinction_prob,
                                   :network_connectance => net_conn,
                                   :network_nodf => net_nodf.total,
                                   :network_wnodf => net_wnodf.total,
                                   :network_h2_prime => net_h2.H2_prime,
                                   :phaseout_nontarget_pollinator_eq =>
                                       action_evals[:neonic_phaseout_floral_buffer].non_target_poll_eq,
                                   :paratransgenesis_nontarget_pollinator_eq =>
                                       action_evals[:engineered_salvi_paratransgenesis].non_target_poll_eq,
                                   :expert_disagreement_fraction =>
                                       clearance_vdecomp.disagreement_fraction,
                                   :expert_mean_js_divergence =>
                                       clearance_disagree.mean_off_diagonal,
                                   :n_eadmissible_actions =>
                                       Float64(length(eadm_res.chosen)),
                                   :infogap_robustness_phaseout =>
                                       infogap_res.robustness[idx_phaseout],
                                   :infogap_robustness_paratransgenesis =>
                                       infogap_res.robustness[idx_para],
                                   :evpi => evpi_val,
                                   :evsi_caged_pk_assay => evsi_pk,
                                   :evsi_12wk_retention => evsi_ret)

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :robust_evpi_lower => rob_evpi.lower,
                                       :robust_evpi_upper => rob_evpi.upper,
                                       :evppi_in_vivo_clearance => evppi_clr,
                                       :evppi_colony_retention_12wk => evppi_ret,
                                       :evppi_metabolite_toxicity => evppi_met,
                                       :evppi_floral_spillover => evppi_spl,
                                       :evsi_caged_pk_assay => evsi_pk,
                                       :evsi_12wk_retention => evsi_ret,
                                       :robust_evsi_pk => rob_evsi_pk.value)

    stages = (; scenario=scen,
              symbiont=(; plasmid=sym_plasmid, chromosomal=sym_chrom, coinfection=coinf,
                        coinfection_r0=coinf_r0, coinfection_resident_eq=coinf_eq),
              demography=(; action_evals, pva_results),
              network=(; connectance=net_conn, nodf=net_nodf, wnodf=net_wnodf,
                       h2_prime=net_h2),
              elicitation=(;
                           fits=(; synbio=fit_synbio, microbiologist=fit_micro,
                                 ecotoxicologist=fit_toxicol),
                           clearance_pool, variance_decomposition=clearance_vdecomp,
                           disagreement_matrix=clearance_disagree, pert_retention=pert_ret,
                           pert_diapause=pert_diap, clearance_credal_1d),
              decision=(; problem=dp, credal_problem=dp_credal, meu=meu_res,
                        gamma_maximin=gmax_res, eadmissible=eadm_res,
                        minimax_regret=mmr_res, info_gap=infogap_res,
                        robust_evpi=rob_evpi, robust_evsi_pk=rob_evsi_pk,
                        experiments=(; caged_pk=exp_pk, microcolony_12wk=exp_ret)))

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:bumblebee_microbiome, bumblebee_microbiome_spec)
