# ==============================================================================
# Case Study 04: Pollinator-Network Tipping, Viral Spillover, Haplodiploid
# Extinction Vortices and Evolutionary Rescue (ARIA TA1 HLA & DWV DIPs)
# ==============================================================================

"""
    pollinator_tipping_spec() -> CaseStudySpec

Return the audited provenance specification for Case Study 04
(`04_pollinator_tipping_rescue`), modelling temperate UK agricultural plant–pollinator
mutualistic networks under floral habitat loss, neonicotinoid exposure, Deformed Wing
Virus (DWV) spillover from managed *Apis mellifera* to wild *Bombus* spp., haplodiploid
complementary-sex-determination (CSD) extinction vortices, and prospective ARIA TA1
interventions (HLA HIVE/LEAP immune/resistance alleles and Archetti transmissible
defective interfering particles against DWV).

All 13 literature parameters, evidence grades, verified BibTeX keys, and 5 explicit
knowledge gaps are validated via [`verify_provenance`](@ref).
"""
function pollinator_tipping_spec()
    params = LiteratureParameter[LiteratureParameter(:mutualism_handling_time,
                                                     "Holling type-II mutualistic saturation handling time (h)",
                                                     0.25, 0.10, 0.40, "time units",
                                                     :meta_analysis,
                                                     ["Bastolla2009", "Lever2014"],
                                                     "Empirical plant-pollinator mutualistic networks",
                                                     "Lever et al. (2014) benchmark handling time H = 0.25 in the saturating Bastolla et al. (2009) ODE framework; range 0.10-0.40 spans standard BipartiteEcologicalNetworks.jl calibrations."),
                                 LiteratureParameter(:mutualism_degree_tradeoff,
                                                     "Degree-strength mutualistic trade-off exponent (delta)",
                                                     0.50, 0.0, 1.0, "dimensionless",
                                                     :meta_analysis, ["Rohr2014"],
                                                     "Global empirical plant-pollinator networks",
                                                     "Rohr, Saavedra & Bascompte (2014) scale per-link mutualism as gamma_0 W_ij / k_i^delta, with delta = 0.5 separating weak (<0.5) and strong (>0.5) generalism-strength trade-off regimes governing feasibility domains."),
                                 LiteratureParameter(:dwv_prevalence_apis_uk,
                                                     "Field prevalence of Deformed Wing Virus (DWV) in managed UK honeybees",
                                                     0.36, 0.20, 0.65, "fraction",
                                                     :empirical,
                                                     ["Furst2014", "Wilfert2016",
                                                      "Manley2019"],
                                                     "Managed Apis mellifera across 26 Great Britain sites",
                                                     "Furst et al. (2014) measured 36% DWV prevalence in UK A. mellifera; prevalence reaches higher levels in Varroa-infested apiaries dominated by virulent DWV-B (Wilfert et al. 2016; Manley et al. 2019)."),
                                 LiteratureParameter(:dwv_prevalence_bombus_uk,
                                                     "Field prevalence of DWV in sympatric wild UK bumblebees",
                                                     0.11, 0.03, 0.25, "fraction",
                                                     :empirical,
                                                     ["Furst2014", "Alger2019",
                                                      "Manley2019", "Manley2015"],
                                                     "Wild Bombus spp. across 26 Great Britain sites",
                                                     "Furst et al. (2014) recorded 11% DWV prevalence in wild British bumblebees, positively linked to local Apis prevalence (also supported near apiaries by Alger et al. 2019 and Manley et al. 2019)."),
                                 LiteratureParameter(:dwv_bombus_longevity_loss,
                                                     "Reduction in mean Bombus terrestris worker survival following DWV infection",
                                                     6.0, 3.0, 9.0, "days", :empirical,
                                                     ["Furst2014", "McMahon2016"],
                                                     "Bombus terrestris experimental DWV inoculation (21-day assay)",
                                                     "Furst et al. (2014) found oral DWV infection reduced mean B. terrestris worker lifespan by 6 days over a 21-day trial; range spans genotype virulence differences between DWV-A and elevated-virulence DWV-B (McMahon et al. 2016)."),
                                 LiteratureParameter(:neonicotinoid_initiation_reduction,
                                                     "Fractional reduction in Bombus queen colony initiation under field-realistic neonicotinoid exposure",
                                                     0.26, 0.10, 0.45, "fraction",
                                                     :empirical,
                                                     ["Baron2017", "Goulson2015",
                                                      "Botias2021"],
                                                     "Bombus terrestris queens exposed to field-realistic thiamethoxam",
                                                     "Baron et al. (2017) measured a 26% reduction in queen egg-laying / colony initiation under field-realistic thiamethoxam, interacting synergistically with parasite and floral-dearth stressors (Goulson et al. 2015; Botias et al. 2021)."),
                                 LiteratureParameter(:bombus_fragmented_ne,
                                                     "Effective population size (N_e) of a threatened bumblebee in fragmented UK landscapes",
                                                     45.0, 21.0, 72.0, "individuals",
                                                     :empirical,
                                                     ["Ellis2006", "Zayed2009",
                                                      "ZayedPacker2005"],
                                                     "Shrill carder bee (Bombus sylvarum), UK fragmented populations",
                                                     "Ellis et al. (2006) estimated critically low N_e = 21-72 across fragmented UK B. sylvarum populations, exposing haplodiploid populations with single-locus complementary sex determination to sterile diploid male production and the diploid-male extinction vortex (Zayed & Packer 2005; Zayed 2009)."),
                                 LiteratureParameter(:bombus_male_flight_range,
                                                     "Male dispersal distance setting genetic neighbourhood and allele spread scale",
                                                     6.2, 2.6, 9.9, "km", :empirical,
                                                     ["Kraus2009"],
                                                     "Bombus terrestris male flight distances",
                                                     "Kraus et al. (2009) measured male B. terrestris flight distances of 2.6-9.9 km, exceeding worker foraging ranges and setting the spatial scale of gene flow and non-target introgression for engineered alleles."),
                                 LiteratureParameter(:evo_rescue_critical_rate,
                                                     "Critical rate of continuous environmental shift for quantitative-genetic evolutionary tracking (k_c)",
                                                     0.10, 0.05, 0.20, "phenotypic SD/gen",
                                                     :meta_analysis,
                                                     ["BurgerLynch1995",
                                                      "GomulkiewiczHolt1995"],
                                                     "Quantitative-genetic moving-optimum evolutionary rescue theory",
                                                     "Burger & Lynch (1995) showed populations generally fail to track continuous phenotypic-optimum shifts exceeding ~0.10-0.20 phenotypic standard deviations per generation; abrupt shifts also require staying above critical demographic size N_c (Gomulkiewicz & Holt 1995)."),
                                 LiteratureParameter(:dip_wild_transmission_persistence,
                                                     "Untreated nestmate carriage fraction of transmissible defective interfering particles (DIPs) in wild Bombus",
                                                     0.35, 0.05, 0.90, "fraction",
                                                     :knowledge_gap,
                                                     ["Vignuzzi2019", "Chaturvedi2021",
                                                      "Rast2016", "Nuismer2020"],
                                                     "Wild Bombus colonies (unmeasured — no published bee DIP study)",
                                                     "Genuine empirical gap: DIP proof-of-concept comes from non-bee viral systems (e.g., SARS-CoV-2 TIPs, Chaturvedi et al. 2021); ARIA TA1 targets >=90% untreated nestmate carriage and >=10x titre drop in contained arenas, but in-wild transmission/persistence is unknown. Scoping interval."),
                                 LiteratureParameter(:dip_virulence_evolution_risk,
                                                     "Per-passage probability of DWV recombination, escape, or virulence escalation under DIP selection",
                                                     0.10, 0.0, 0.35, "probability/passage",
                                                     :knowledge_gap,
                                                     ["Rast2016", "Vignuzzi2019",
                                                      "Nuismer2020"],
                                                     "DWV-DIP co-replication in Bombus and sympatric bees (unmeasured)",
                                                     "Genuine biosafety/evolutionary gap: although Rast et al. (2016) argue conflicting selection pressures constrain viral escape in theory, empirical passage-chain recombination and virulence-shift probabilities in bee RNA viruses remain unmeasured. Scoping interval."),
                                 LiteratureParameter(:engineered_allele_fitness_cost,
                                                     "Per-generation baseline fitness cost (s) of engineered immune or insecticide-resistance alleles in stressor-free years",
                                                     0.12, 0.02, 0.35, "selective cost",
                                                     :knowledge_gap,
                                                     ["KliotGhanim2012",
                                                      "HansonLemaitre2020", "Manjon2018"],
                                                     "Wild Bombus carrying HIVE AMP or LEAP P450/sodium-channel edits (unmeasured)",
                                                     "Genuine empirical gap: Manjon et al. (2018) showed >1,000-fold P450 (CYP9Q3/CYP9Q4) sensitivity differences across neonicotinoids, and Kliot & Ghanim (2012) / Hanson & Lemaitre (2020) document widespread resistance and AMP trade-offs in other insects, but per-generation colony fitness cost in wild Bombus is unmeasured. Scoping interval."),
                                 LiteratureParameter(:network_rewiring_rate,
                                                     "Fraction of lost plant-pollinator links successfully rewired as specialist/generalist partners decline",
                                                     0.20, 0.0, 0.60, "fraction",
                                                     :knowledge_gap,
                                                     ["Memmott2004", "Lever2014",
                                                      "Rohr2014"],
                                                     "Temperate plant-pollinator communities approaching tipping points (unmeasured)",
                                                     "Genuine community-ecology gap: static topology models predict linear tolerance to random loss (Memmott et al. 2004) but abrupt hysteretic collapse under press mortality (Lever et al. 2014); real-world behavioural rewiring rates near fold bifurcations remain empirically unquantified. Scoping interval.")]

    gaps = KnowledgeGap[KnowledgeGap(:gap_dip_wild_transmission,
                                     :dip_wild_transmission_persistence,
                                     "In-wild horizontal transmission, colony persistence, and cross-species spread of engineered defective interfering particles (DIPs) against DWV in Bombus are unmeasured.",
                                     "Onward transmission is simultaneously the mechanism (reaching undosed wild colonies) and the biosafety hazard (escape beyond target populations or into managed Apis); low carriage renders seeding ineffective whereas high uncontained spread triggers regulatory failure.",
                                     "Two-way sensitivity sweep over [0.05, 0.90] in coupled WildlifeEpidemiology.jl + DecisionAnalysis.jl seeding-and-stopping model, computing EVPI and optimal containment thresholds.",
                                     "Contained flight-arena serial-passage transmission trials across B. terrestris microcolonies and shared artificial flowers comparing oral feeding versus haemocoel delivery with quantitative RT-qPCR tracking.",
                                     :high),
                        KnowledgeGap(:gap_dip_virulence_evolution,
                                     :dip_virulence_evolution_risk,
                                     "Empirical rates of DWV-DIP recombination, escape-mutant emergence, and virulence evolution across serial bee passages are unknown.",
                                     "Any shift toward higher DWV virulence during co-replication would reverse intervention utility and trigger mandatory programme pause and stopping rules.",
                                     "Stochastic passage-chain risk term over [0.0, 0.35] per passage in DecisionAnalysis.jl, paired with EVSI of deep-sequencing surveillance between passages to derive optimal stopping rules.",
                                     "Pre-registered multi-passage experimental evolution in contained Bombus arenas with whole-genome deep sequencing of viral mutant spectra, recombination breakpoints, and blinded worker-longevity virulence bioassays at every passage.",
                                     :high),
                        KnowledgeGap(:gap_engineered_allele_fitness_cost,
                                     :engineered_allele_fitness_cost,
                                     "Per-generation colony-level fitness trade-offs of HIVE antimicrobial-peptide variants or LEAP P450/sodium-channel resistance alleles in wild Bombus during stressor-free seasons are unmeasured.",
                                     "Because genetic fitness costs are paid every generation while protection is realised only when pesticides or pathogens arrive, high s causes engineered alleles to be purged or depress colony founding and N_e, potentially worsening the diploid-male vortex.",
                                     "Coupled eco-evolutionary moving-optimum and haplodiploid PVA sweep (EffectivePopulationSize.jl + PopulationViability.jl) over s in [0.02, 0.35] across stressor-incidence frequencies, comparing inheritable edits versus habitat and pesticide interventions.",
                                     "Multi-generation semi-field cage trials comparing edited/introgressed versus wild-type Bombus queens under factorial stressor-present and stressor-absent regimes, measuring colony founding, worker output, gyne production, and overwinter survival.",
                                     :high),
                        KnowledgeGap(:gap_network_rewiring_under_tipping,
                                     :network_rewiring_rate,
                                     "Real-world behavioural interaction rewiring rates by wild pollinators and plants as mutualistic networks approach fold-bifurcation tipping points are empirically unmeasured.",
                                     "Higher rewiring expands the feasibility domain (Rohr et al. 2014) and delays abrupt collapse (Lever et al. 2014), shifting optimal conservation allocation between targeted focal-species rescue and landscape-scale floral-habitat restoration.",
                                     "Sensitivity sweep over [0.0, 0.60] link rewiring in BipartiteEcologicalNetworks.jl forward-backward tipping continuation (pollinator_decline_tipping) and structural stability diagnostics.",
                                     "Manipulative multi-season field exclusion and floral-addition experiments tracking individual pollinator diet shifts (pollen-load metabarcoding and visitation webs) across agricultural pesticide and habitat gradients.",
                                     :medium),
                        KnowledgeGap(:gap_floral_spillover_route_structure, :structural,
                                     "Direct conflict in the primary literature over whether shared flowers constitute an efficient oral transmission route for DWV from managed Apis to healthy wild Bombus (field correlations in Furst et al. 2014, Alger et al. 2019, Manley et al. 2019 vs negative reverse-genetic oral-acquisition experiment in Gusachenko et al. 2020).",
                                     "If floral oral spillover is minor compared with direct nest robbing, vector-mediated contact, or co-infection-gated entry, apiary-capping or flower-level interventions will deliver far less DWV reduction than predicted by naive spillover models.",
                                     "Competing structural transmission hypotheses in WildlifeEpidemiology.jl + DecisionAnalysis.jl (floral-spillover-dominant vs direct/co-infection-gated spillover), quantified with EVPPI and Gamma-maximin robustness.",
                                     "Reverse-genetic barcoded DWV-A and DWV-B transmission experiments in multi-species flight arenas comparing clean vs Crithidia-co-infected Bombus visiting flowers actively foraged by Varroa-infested Apis.",
                                     :high)]

    summary = "Pollinator-network tipping and ARIA TA1 HLA / DWV-DIP prospective decision benchmark coupling bipartite mutualistic topology (NODF, WNODF, H2', DIRTLPAwb+ modularity) and Lever (2014) hysteretic tipping, Apis-Bombus DWV spillover and DIP co-infection interference, haplodiploid N_e and CSD diploid-male moving-optimum evolutionary rescue, early-warning tipping diagnostics, and dual-objective Pareto / EVPI / EVSI valuation."

    return CaseStudySpec(:pollinator_tipping, "04_pollinator_tipping_rescue",
                         "Pollinator-Network Tipping, Viral Spillover, Haplodiploid Extinction Vortices and Evolutionary Rescue",
                         "Temperate agricultural plant-pollinator mutualistic communities under habitat/pesticide decline and Deformed Wing Virus (DWV) spillover from managed Apis mellifera to wild Bombus spp.",
                         "United Kingdom and Western Europe",
                         ["ARIA TA1 HLA consortium — HIVE & LEAP pollinator immune/resistance alleles (Mark Hanson / Exeter, Luke Alphey / York, Bartek Troczka / Exeter)",
                          "ARIA TA1 Engineering viral resilience in wild pollinators — transmissible defective interfering particles against DWV (Marco Archetti / Penn State, Mark Brown / Cambridge, Eugene Ryabov / JHI)"],
                         [:BipartiteEcologicalNetworks, :WildlifeEpidemiology,
                          :EffectivePopulationSize, :PopulationViability,
                          :DynamicalResilience, :DecisionAnalysis],
                         [:BayesianNetworks, :InfluenceDiagrams, :ResilienceCore], params,
                         gaps,
                         ["Bastolla2009", "Rohr2014", "Lever2014", "Memmott2004",
                          "Furst2014", "Manley2015", "Manley2019", "Alger2019",
                          "Gusachenko2020", "Wilfert2016", "McMahon2016", "Goulson2015",
                          "Baron2017", "Botias2021", "GomulkiewiczHolt1995",
                          "BurgerLynch1995", "Zayed2009", "ZayedPacker2005", "Ellis2006",
                          "Kraus2009", "Vignuzzi2019", "Chaturvedi2021", "Rast2016",
                          "Nuismer2020", "KliotGhanim2012", "HansonLemaitre2020",
                          "Manjon2018"], summary)
end

"""
    pollinator_tipping_scenario(; n_queens=26.0, n_males=52.0, csd_alleles=12.0,
                                tipping_steps=25, pva_horizon=35, pva_reps=160,
                                seed=2026) -> NamedTuple

Construct the empirical bundled pollination network (`:weboflife_pollination`), mutualistic
ODE parameters, *Apis*–*Bombus* DWV spillover parameters, haplodiploid CSD genetics
settings, and moving-optimum PVA horizons for Case Study 04 (`04_pollinator_tipping_rescue`).
"""
function pollinator_tipping_scenario(; n_queens::Real=26.0, n_males::Real=52.0,
                                     csd_alleles::Real=12.0, tipping_steps::Int=25,
                                     pva_horizon::Int=35, pva_reps::Int=160,
                                     seed::Integer=2026)
    spec = pollinator_tipping_spec()
    net = BipartiteEcologicalNetworks.load_bundled_network(:weboflife_pollination)

    return (; spec, network=net, n_queens=Float64(n_queens), n_males=Float64(n_males),
            csd_alleles=Float64(csd_alleles), tipping_steps, pva_horizon, pva_reps,
            seed=Int(seed))
end

# Exact haplodiploid effective population size (Wright 1933; Zayed & Packer 2005):
# N_e = 9 N_f N_m / (4 N_f + 2 N_m)
_haplodiploid_ne(nf::Float64, nm::Float64) = (9.0 * nf * nm) / (4.0 * nf + 2.0 * nm)

# Add behavioural link rewiring redundancy to a mutualistic network's weight matrix
function _rewire_mutualistic_model(model::BipartiteEcologicalNetworks.MutualisticModel,
                                   rewire_frac::Float64)
    rewire_frac <= 0.0 && return model
    p = model.params
    gP = copy(p.gamma_P)
    gA = copy(p.gamma_A)
    R, C = size(gP)
    mean_gP = mean(gP[gP .> 0.0])
    mean_gA = mean(gA[gA .> 0.0])
    # Specialist pollinators/plants (lowest degree) gain modest fallback visitation links to top generalists
    plant_deg = vec(sum(gP .> 0.0; dims=2))
    anim_deg = vec(sum(gA .> 0.0; dims=2))
    top_plants = sortperm(plant_deg; rev=true)[1:min(3, R)]
    top_anims = sortperm(anim_deg; rev=true)[1:min(3, C)]
    for j in 1:C
        for i in top_plants
            if gP[i, j] == 0.0
                gP[i, j] = 0.35 * rewire_frac * mean_gP
                gA[j, i] = 0.35 * rewire_frac * mean_gA
            end
        end
    end
    for i in 1:R
        for j in top_anims
            if gP[i, j] == 0.0
                gP[i, j] = 0.25 * rewire_frac * mean_gP
                gA[j, i] = 0.25 * rewire_frac * mean_gA
            end
        end
    end
    p_new = BipartiteEcologicalNetworks.MutualisticODEParams(copy(p.alpha_P),
                                                             copy(p.alpha_A),
                                                             copy(p.beta_P),
                                                             copy(p.beta_A), gP, gA,
                                                             copy(p.h_P), copy(p.h_A))
    return BipartiteEcologicalNetworks.MutualisticModel(model.network, p_new;
                                                        u0=copy(model.u0),
                                                        tspan=model.tspan,
                                                        extinction_threshold=model.extinction_threshold)
end

"""
    run_pollinator_tipping(; seed=2026, kwargs...) -> CaseStudyResult

Execute the full Case Study 04 (`04_pollinator_tipping_rescue`) multi-package pipeline:

1. `BipartiteEcologicalNetworks` & `ResilienceCore`: Bundled empirical pollination network
   (`:weboflife_pollination`, 10 × 12), binary/weighted nestedness (`nodf`, `wnodf`),
   network specialisation (`h2_prime`), DIRTLPAwb+ modularity (`detect_bipartite_modules`,
   `bipartite_modularity`), Bastolla/Rohr Holling-II saturating ODE (`h = 0.25`,
   `delta = 0.50`), forward–backward hysteretic tipping continuation
   (`pollinator_decline_tipping`) under no-intervention, `PollinatorHabitatRestoration`,
   `PesticideReduction`, and behavioural link rewiring, plus all four pluggable
   `EcologicalInterfaces.evaluate_resilience` metrics and `ResilienceCore.jacobian_profile`.
2. `WildlifeEpidemiology`: Two-species *Apis mellifera* → wild *Bombus* DWV spillover model
   (`MultiHostEnvModel` contrasting floral-spillover-dominant vs direct/co-infection-gated
   transmission routes, `Gusachenko2020`), plus `CoinfectionModel` for DWV–DIP viral
   interference (`coinfection_r0`, `coinfection_invasion_r0`, `simulate_coinfection`).
3. `EffectivePopulationSize` & `PopulationViability`: Diploid Wright (`sex_ratio_ne`) vs
   exact haplodiploid ``N_e = 9 N_f N_m / (4 N_f + 2 N_m)`` (`ZayedPacker2005`,
   `Ellis2006`), exact bottleneck ``N_e`` (`bottleneck_ne`), single-locus CSD sterile
   diploid-male colony-growth feedback propagated into `MovingOptimumPVAModel`
   (`simulate_moving_optimum`, `EvolutionaryRescueResilience`, `CriticalSpeedResilience`)
   contrasting wild-type, habitat/pesticide relief, and ARIA HLA immune/resistance alleles
   across `:engineered_allele_fitness_cost`.
4. `DynamicalResilience`: Rolling variance and lag-1 autocorrelation (`early_warning`) on a
   stochastic pollinator-decline tipping trajectory approaching the Lever (2014) fold.
5. `DecisionAnalysis`: Six-strategy, 16-state knowledge-gap `DecisionProblem` evaluated on
   TWO distinct objectives — **focal wild *Bombus* persistence** vs **total community
   pollination service** (`ParetoFront`) — plus `MaxExpectedUtility`, `GammaMaximin`,
   `MinimaxRegret`, `evpi`, per-gap `evppi`, `evsi` / `enbs` of contained flight-arena
   passage + semi-field fitness-cost screening, and `robust_evpi`.

All stochastic stages use deterministic seeded `Xoshiro` streams derived from `seed`.
"""
function run_pollinator_tipping(; seed::Integer=2026, kwargs...)
    sc = pollinator_tipping_scenario(; seed, kwargs...)
    spec = sc.spec
    net = sc.network

    # Verified literature parameters
    h_mut = parameter_value(spec, :mutualism_handling_time)
    delta_deg = parameter_value(spec, :mutualism_degree_tradeoff)
    dwv_apis_uk = parameter_value(spec, :dwv_prevalence_apis_uk)
    dwv_bombus_uk = parameter_value(spec, :dwv_prevalence_bombus_uk)
    dwv_longevity_loss = parameter_value(spec, :dwv_bombus_longevity_loss)
    neonic_loss = parameter_value(spec, :neonicotinoid_initiation_reduction)
    bombus_ne_ref = parameter_value(spec, :bombus_fragmented_ne)
    evo_kc = parameter_value(spec, :evo_rescue_critical_rate)
    dip_carriage_base = parameter_value(spec, :dip_wild_transmission_persistence)
    dip_escape_base = parameter_value(spec, :dip_virulence_evolution_risk)
    allele_cost_base = parameter_value(spec, :engineered_allele_fitness_cost)
    rewire_base = parameter_value(spec, :network_rewiring_rate)

    # ==========================================================================
    # Stage 1: BipartiteEcologicalNetworks & ResilienceCore — Topology & Tipping
    # ==========================================================================
    nodf_res = BipartiteEcologicalNetworks.nodf(net)
    wnodf_res = BipartiteEcologicalNetworks.wnodf(net)
    h2_res = BipartiteEcologicalNetworks.h2_prime(net; rng=Xoshiro(UInt64(seed) + 11))
    mod_res = BipartiteEcologicalNetworks.detect_bipartite_modules(net; n_starts=8,
                                                                   rng=Xoshiro(UInt64(seed) +
                                                                               12))
    mod_check = BipartiteEcologicalNetworks.bipartite_modularity(net, mod_res.row_modules,
                                                                 mod_res.col_modules)

    # Bastolla/Rohr mutualistic ODE calibrated to Lever (2014) h=0.25 and Rohr (2014) delta=0.50
    # Slightly negative baseline pollinator intrinsic growth alpha_A < 0 makes pollinators
    # obligately dependent on floral mutualism, creating genuine fold tipping & hysteresis.
    params_base = BipartiteEcologicalNetworks.MutualisticODEParams(net; alpha_P=0.22,
                                                                   alpha_A=-0.06,
                                                                   beta_intra=1.0,
                                                                   beta_inter=0.05,
                                                                   gamma0=0.72,
                                                                   delta=delta_deg,
                                                                   h=h_mut)
    model_base = BipartiteEcologicalNetworks.MutualisticModel(net, params_base;
                                                              tspan=(0.0, 140.0))
    model_hab = EcologicalInterfaces.apply_action(model_base,
                                                  BipartiteEcologicalNetworks.PollinatorHabitatRestoration(;
                                                                                                           alpha_P_boost=0.20,
                                                                                                           alpha_A_boost=0.24,
                                                                                                           gamma_scale=1.18))
    model_pest = EcologicalInterfaces.apply_action(model_base,
                                                   BipartiteEcologicalNetworks.PesticideReduction(;
                                                                                                  decay_reduction=0.26,
                                                                                                  handling_scale=0.88))
    model_rewire = _rewire_mutualistic_model(model_base, rewire_base)

    eq_base = BipartiteEcologicalNetworks.mutualistic_equilibrium(model_base)
    eq_hab = BipartiteEcologicalNetworks.mutualistic_equilibrium(model_hab)
    eq_pest = BipartiteEcologicalNetworks.mutualistic_equilibrium(model_pest)

    driver_grid = collect(range(0.0, 1.5; length=sc.tipping_steps))
    tip_base = BipartiteEcologicalNetworks.pollinator_decline_tipping(model_base;
                                                                      driver_values=driver_grid,
                                                                      tspan=(0.0, 120.0),
                                                                      recovery_seed=1e-3)
    tip_hab = BipartiteEcologicalNetworks.pollinator_decline_tipping(model_hab;
                                                                     driver_values=driver_grid,
                                                                     tspan=(0.0, 120.0),
                                                                     recovery_seed=1e-3)
    tip_pest = BipartiteEcologicalNetworks.pollinator_decline_tipping(model_pest;
                                                                      driver_values=driver_grid,
                                                                      tspan=(0.0, 120.0),
                                                                      recovery_seed=1e-3)
    tip_rewire = BipartiteEcologicalNetworks.pollinator_decline_tipping(model_rewire;
                                                                        driver_values=driver_grid,
                                                                        tspan=(0.0, 120.0),
                                                                        recovery_seed=1e-3)

    # Pluggable ResilienceCore + EcologicalInterfaces resilience metrics
    res_struct_base = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.StructuralStabilityResilience(),
                                                               model_base; n_samples=2000,
                                                               rng=Xoshiro(UInt64(seed) +
                                                                           15))
    res_struct_hab = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.StructuralStabilityResilience(),
                                                              model_hab; n_samples=2000,
                                                              rng=Xoshiro(UInt64(seed) + 15))
    res_asym_base = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.AsymptoticResilience(),
                                                             model_base; eq=eq_base.u)
    res_react_base = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.TransientReactivity(),
                                                              model_base; eq=eq_base.u)
    res_debt_base = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.RecoveryDebtResilience(;
                                                                                                         horizon=40.0,
                                                                                                         normalized=true),
                                                             model_base; eq=eq_base.u)

    cjac_base = BipartiteEcologicalNetworks.to_community_jacobian(model_base, eq_base.u)
    rc_jac = ResilienceCore.ContinuousJacobian(cjac_base.J, eq_base.u)
    jprof_net = ResilienceCore.jacobian_profile(rc_jac)

    # ==========================================================================
    # Stage 2: WildlifeEpidemiology — DWV Spillover & Archetti Transmissible DIPs
    # ==========================================================================
    # Worker baseline daily mortality ~ 1/21 d^-1; DWV longevity loss = 6 d out of 21 d
    # => infected lifespan 15 d => excess disease mortality alpha_bombus = 1/15 - 1/21 = 0.0190 d^-1
    mu_worker = 1.0 / 21.0
    alpha_dwv_bombus = (1.0 / max(5.0, 21.0 - dwv_longevity_loss)) - mu_worker

    # Structural hypothesis A: floral-spillover-dominant (Furst 2014 / Alger 2019 / Manley 2019)
    dwv_floral = WildlifeEpidemiology.MultiHostEnvModel(;
                                                        beta=[0.00024 0.00004;
                                                              0.00004 0.00018],
                                                        gamma=[0.015, 0.025],
                                                        species_names=[:apis_mellifera,
                                                                       :bombus_wild],
                                                        compartment_type=:SIRS,
                                                        omega=[0.04, 0.04],
                                                        transmission_mode=:density,
                                                        N0=[400.0, 120.0],
                                                        mu=[0.035, mu_worker],
                                                        recruitment=[400.0 * 0.035,
                                                                     120.0 * mu_worker],
                                                        alpha=[0.010, alpha_dwv_bombus],
                                                        shedding=[0.28, 0.06],
                                                        env_transmission=[0.00014,
                                                                          0.00016],
                                                        env_decay=0.50, W0=15.0,
                                                        has_environment=true,
                                                        I0=[400.0 * dwv_apis_uk,
                                                            120.0 * dwv_bombus_uk])
    # Structural hypothesis B: direct / co-infection-gated spillover (Gusachenko 2020)
    dwv_direct = WildlifeEpidemiology.MultiHostEnvModel(;
                                                        beta=[0.00028 0.00003;
                                                              0.00016 0.00020],
                                                        gamma=[0.015, 0.025],
                                                        species_names=[:apis_mellifera,
                                                                       :bombus_wild],
                                                        compartment_type=:SIRS,
                                                        omega=[0.04, 0.04],
                                                        transmission_mode=:density,
                                                        N0=[400.0, 120.0],
                                                        mu=[0.035, mu_worker],
                                                        recruitment=[400.0 * 0.035,
                                                                     120.0 * mu_worker],
                                                        alpha=[0.010, alpha_dwv_bombus],
                                                        shedding=[0.02, 0.01],
                                                        env_transmission=[0.00001,
                                                                          0.00001],
                                                        env_decay=0.50, W0=1.0,
                                                        has_environment=true,
                                                        I0=[400.0 * dwv_apis_uk,
                                                            120.0 * dwv_bombus_uk])

    ngm_dwv_floral = WildlifeEpidemiology.multihost_ngm(dwv_floral)
    ngm_dwv_direct = WildlifeEpidemiology.multihost_ngm(dwv_direct)
    sim_dwv_floral = WildlifeEpidemiology.simulate_multihost(dwv_floral; tspan=(0.0, 90.0),
                                                             dt=0.5)
    sim_dwv_direct = WildlifeEpidemiology.simulate_multihost(dwv_direct; tspan=(0.0, 90.0),
                                                             dt=0.5)
    bombus_prev_floral = sim_dwv_floral.I[end, 2] /
                         max(sim_dwv_floral.total_population[end, 2], 1e-9)
    bombus_prev_direct = sim_dwv_direct.I[end, 2] /
                         max(sim_dwv_direct.total_population[end, 2], 1e-9)

    # Archetti DWV + transmissible DIP co-infection interference model (WildlifeEpidemiology.CoinfectionModel)
    # Pathogen 1 = DWV; Pathogen 2 = transmissible DIP (suppresses DWV transmission kappa1=0.22 & virulence alpha12)
    function _eval_dip_coinfection(dip_trans::Float64, escape_risk::Float64)
        beta_dwv = 0.22
        beta_dip = 0.06 + 0.34 * dip_trans
        # Recombination/virulence-escalation risk raises co-infected mortality alpha12
        alpha12_eff = alpha_dwv_bombus * (0.22 + 2.8 * escape_risk)
        cm = WildlifeEpidemiology.CoinfectionModel(; variant=:SIS,
                                                   transmission_mode=:frequency,
                                                   beta1=beta_dwv, beta2=beta_dip,
                                                   gamma1=0.030, gamma2=0.045,
                                                   sigma12=1.25, sigma21=0.28,
                                                   kappa1=0.22 + 0.65 * escape_risk,
                                                   kappa2=1.15, mu=mu_worker,
                                                   recruitment=120.0 * mu_worker,
                                                   alpha1=alpha_dwv_bombus, alpha2=0.0,
                                                   alpha12=alpha12_eff, N0=120.0,
                                                   I1_0=120.0 * dwv_bombus_uk, I2_0=18.0,
                                                   I12_0=4.0)
        r0s = WildlifeEpidemiology.coinfection_r0(cm)
        inv_dip = WildlifeEpidemiology.coinfection_invasion_r0(cm; resident=1)
        sim = WildlifeEpidemiology.simulate_coinfection(cm; tspan=(0.0, 90.0), dt=0.5)
        dwv_prev_end = sim.I1_total[end] / max(sim.total_population[end], 1e-9)
        dip_prev_end = sim.I2_total[end] / max(sim.total_population[end], 1e-9)
        pop_retention = sim.total_population[end] / 120.0
        return (; model=cm, r0s, inv_dip, sim, dwv_prev_end, dip_prev_end, pop_retention)
    end

    dip_base = _eval_dip_coinfection(dip_carriage_base, dip_escape_base)
    dip_nodip = _eval_dip_coinfection(0.0, 0.0)
    # Reference without DIP (I2_0 = 0, beta2 = 0)
    cm_dwv_only = WildlifeEpidemiology.CoinfectionModel(; variant=:SIS,
                                                        transmission_mode=:frequency,
                                                        beta1=0.22, beta2=0.0, gamma1=0.030,
                                                        gamma2=0.05, mu=mu_worker,
                                                        recruitment=120.0 * mu_worker,
                                                        alpha1=alpha_dwv_bombus, alpha2=0.0,
                                                        alpha12=alpha_dwv_bombus, N0=120.0,
                                                        I1_0=120.0 * dwv_bombus_uk,
                                                        I2_0=0.0, I12_0=0.0)
    sim_dwv_only = WildlifeEpidemiology.simulate_coinfection(cm_dwv_only; tspan=(0.0, 90.0),
                                                             dt=0.5)
    dwv_only_prev_end = sim_dwv_only.I1_total[end] /
                        max(sim_dwv_only.total_population[end], 1e-9)

    # ==========================================================================
    # Stage 3: EffectivePopulationSize & PopulationViability — Haplodiploid CSD & HLA
    # ==========================================================================
    ne_diploid = EffectivePopulationSize.sex_ratio_ne(sc.n_queens, sc.n_males; ploidy=2)
    ne_haplodiploid_val = _haplodiploid_ne(sc.n_queens, sc.n_males)
    # Ratio of haplodiploid N_e to diploid census N = N_f + N_m (Zayed & Packer 2005)
    haplo_ne_ratio = clamp(ne_haplodiploid_val / (sc.n_queens + sc.n_males), 0.15, 0.85)
    # 6-generation bottleneck N_e following pesticide + DWV stressor pulse
    bn_bombus = EffectivePopulationSize.bottleneck_ne(Float64[ne_haplodiploid_val,
                                                              0.48 * ne_haplodiploid_val,
                                                              0.42 * ne_haplodiploid_val,
                                                              0.55 * ne_haplodiploid_val,
                                                              0.68 * ne_haplodiploid_val,
                                                              0.80 * ne_haplodiploid_val];
                                                      generation_length=1.0, ploidy=2)

    # Single-locus CSD sterile diploid-male production at fragmented N_e (Zayed & Packer 2005):
    # Effective allelic richness k_eff scales down as N_e drops below Ellis (2006) reference 45
    k_csd_eff = max(3.0, sc.csd_alleles * (bn_bombus.exact_estimate.value / bombus_ne_ref))
    diploid_male_frac = 1.0 / k_csd_eff # matched-mating probability -> 50% diploid eggs sterile males
    # Propagate diploid-male worker load + neonicotinoid initiation loss into MovingOptimumPVAModel
    ne_def_haplo = EcologicalInterfaces.ProportionalEffectiveSize(haplo_ne_ratio)

    # Baseline wild-type Bombus under neonicotinoid + DWV moving optimum (v_opt = 0.13 > k_c = 0.10)
    # Queen-to-queen annual intrinsic growth potential r_0 ~ 0.64 minus CSD diploid-male load & neonicotinoid loss
    r_max_wild = max(0.15, 0.62 - 0.55 * diploid_male_frac - 0.38 * neonic_loss)
    mo_wild = PopulationViability.MovingOptimumPVAModel(; r_max=r_max_wild,
                                                        carrying_capacity=150.0, omega2=4.5,
                                                        V_E=0.45, V_A0=0.32, V_M=0.004,
                                                        optimum_speed=1.35 * evo_kc,
                                                        initial_lag=0.55, env_sd=0.14,
                                                        lethal_equivalents=1.8 +
                                                                           3.0 *
                                                                           diploid_male_frac,
                                                        ne_definition=ne_def_haplo)
    # Habitat + pesticide reduction: raises K, reduces neonicotinoid mortality & environmental shift speed
    mo_hab_pest = PopulationViability.MovingOptimumPVAModel(;
                                                            r_max=max(0.25,
                                                                      0.64 -
                                                                      0.30 *
                                                                      diploid_male_frac -
                                                                      0.08 * neonic_loss),
                                                            carrying_capacity=230.0,
                                                            omega2=4.5, V_E=0.45, V_A0=0.40,
                                                            V_M=0.005,
                                                            optimum_speed=0.70 * evo_kc,
                                                            initial_lag=0.25, env_sd=0.11,
                                                            lethal_equivalents=1.5 +
                                                                               2.0 *
                                                                               diploid_male_frac,
                                                            ne_definition=ne_def_haplo)
    # ARIA HLA immune/P450-resistance allele release: boosts V_A0 & reduces initial lag,
    # minus baseline per-generation fitness cost :engineered_allele_fitness_cost
    function _build_hla_mo(s_cost::Float64)
        return PopulationViability.MovingOptimumPVAModel(;
                                                         r_max=max(0.10,
                                                                   0.66 -
                                                                   0.35 *
                                                                   diploid_male_frac -
                                                                   0.08 * neonic_loss -
                                                                   1.25 * s_cost),
                                                         carrying_capacity=190.0,
                                                         omega2=4.5, V_E=0.45, V_A0=0.72,
                                                         V_M=0.005,
                                                         optimum_speed=1.25 * evo_kc,
                                                         initial_lag=0.65, env_sd=0.12,
                                                         lethal_equivalents=1.6 +
                                                                            2.5 *
                                                                            diploid_male_frac,
                                                         ne_definition=ne_def_haplo)
    end
    mo_hla_base = _build_hla_mo(allele_cost_base)

    sim_mo_wild = PopulationViability.simulate_moving_optimum(mo_wild; n0=78.0,
                                                              horizon=sc.pva_horizon,
                                                              n_reps=sc.pva_reps,
                                                              quasi_extinction_threshold=14.0,
                                                              rng=Xoshiro(UInt64(seed) +
                                                                          201))
    sim_mo_hab = PopulationViability.simulate_moving_optimum(mo_hab_pest; n0=90.0,
                                                             horizon=sc.pva_horizon,
                                                             n_reps=sc.pva_reps,
                                                             quasi_extinction_threshold=14.0,
                                                             rng=Xoshiro(UInt64(seed) + 201))
    sim_mo_hla = PopulationViability.simulate_moving_optimum(mo_hla_base; n0=78.0,
                                                             horizon=sc.pva_horizon,
                                                             n_reps=sc.pva_reps,
                                                             quasi_extinction_threshold=14.0,
                                                             rng=Xoshiro(UInt64(seed) + 201))

    crit_speed_wild = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.CriticalSpeedResilience(),
                                                               mo_wild)
    crit_speed_hla = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.CriticalSpeedResilience(),
                                                              mo_hla_base)
    evo_rescue_hla = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.EvolutionaryRescueResilience(;
                                                                                                                horizon=Float64(sc.pva_horizon),
                                                                                                                threshold=14.0),
                                                              mo_hla_base; n0=78.0,
                                                              n_reps=sc.pva_reps,
                                                              rng=Xoshiro(UInt64(seed) +
                                                                          202))

    # ==========================================================================
    # Stage 4: DynamicalResilience — Early Warning Signals Approaching Network Fold
    # ==========================================================================
    # Stochastic total-pollinator trajectory as mortality driver d_A ramps slowly toward tip_base.collapse_threshold
    ews_rng = Xoshiro(UInt64(seed) + 301)
    n_ews = 240
    dt_ews = 0.20
    d_crit = isfinite(tip_base.collapse_threshold) ? tip_base.collapse_threshold : 0.90
    u_vec = copy(eq_base.u)
    n_p = length(model_base.params.alpha_P)
    n_a = length(model_base.params.alpha_A)
    poll_series = Vector{Float64}(undef, n_ews)
    t_ews = collect(0.0:dt_ews:((n_ews - 1) * dt_ews))
    du_buf = similar(u_vec)
    p0 = model_base.params
    for k in 1:n_ews
        poll_series[k] = sum(view(u_vec, (n_p + 1):(n_p + n_a)))
        frac = (k - 1) / (n_ews - 1)
        d_t = d_crit * (0.20 + 0.74 * frac)
        # Evaluate mutualistic ODE drift with ramped pollinator mortality d_t
        P_v = view(u_vec, 1:n_p)
        A_v = view(u_vec, (n_p + 1):(n_p + n_a))
        for i in 1:n_p
            mut = 0.0
            for j in 1:n_a
                mut += p0.gamma_P[i, j] * A_v[j]
            end
            comp = dot(view(p0.beta_P, i, :), P_v)
            du_buf[i] = P_v[i] * (p0.alpha_P[i] - comp + mut / (1.0 + p0.h_P[i] * mut))
        end
        for j in 1:n_a
            mut = 0.0
            for i in 1:n_p
                mut += p0.gamma_A[j, i] * P_v[i]
            end
            comp = dot(view(p0.beta_A, j, :), A_v)
            du_buf[n_p + j] = A_v[j] *
                              ((p0.alpha_A[j] - d_t) - comp + mut / (1.0 + p0.h_A[j] * mut))
        end
        for idx in eachindex(u_vec)
            u_vec[idx] = max(1e-3,
                             u_vec[idx] + dt_ews * du_buf[idx] +
                             0.020 * sqrt(dt_ews) * randn(ews_rng))
        end
    end
    ews_poll = DynamicalResilience.early_warning(poll_series; t=t_ews, window=0.45,
                                                 detrend=:gaussian, bandwidth=0.12)

    # ==========================================================================
    # Stage 5: DecisionAnalysis — Dual-Objective Pareto Front + 16-State VOI
    # ==========================================================================
    actions = Symbol[:no_intervention, :floral_habitat_restoration, :pesticide_reduction,
                     :dip_viral_suppression, :hla_immune_allele_release,
                     :integrated_habitat_and_biosecurity]

    # 16 states crossing the 4 explicit Case 04 knowledge-gap axes
    dip_t_levels = ((:low_dip_trans, 0.10), (:high_dip_trans, 0.85))
    dip_e_levels = ((:safe_dip, 0.01), (:escape_dip, 0.30))
    hla_s_levels = ((:low_allele_cost, 0.03), (:high_allele_cost, 0.32))
    route_levels = ((:floral_spill_low_rewire, (true, 0.05)),
                    (:direct_spill_high_rewire, (false, 0.50)))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_dip_t = Symbol[]
    part_dip_e = Symbol[]
    part_hla_s = Symbol[]
    part_route = Symbol[]

    for (dtl, dtv) in dip_t_levels, (del, dev) in dip_e_levels, (hsl, hsv) in hla_s_levels,
        (rl, rv) in route_levels
        sname = Symbol(dtl, :_, del, :_, hsl, :_, rl)
        push!(state_names, sname)
        push!(state_meta,
              (; name=sname, dip_trans=dtv, dip_escape=dev, allele_cost=hsv,
               floral_dominant=rv[1], rewire=rv[2]))
        push!(part_dip_t, dtl)
        push!(part_dip_e, del)
        push!(part_hla_s, hsl)
        push!(part_route, rl)
    end

    # Precompute HLA moving-optimum persistence for low vs high allele fitness cost (fast & exact)
    sim_hla_low = PopulationViability.simulate_moving_optimum(_build_hla_mo(0.03); n0=78.0,
                                                              horizon=sc.pva_horizon,
                                                              n_reps=90,
                                                              quasi_extinction_threshold=14.0,
                                                              rng=Xoshiro(UInt64(seed) +
                                                                          401))
    sim_hla_high = PopulationViability.simulate_moving_optimum(_build_hla_mo(0.32); n0=78.0,
                                                               horizon=sc.pva_horizon,
                                                               n_reps=90,
                                                               quasi_extinction_threshold=14.0,
                                                               rng=Xoshiro(UInt64(seed) +
                                                                           401))

    # Precompute DIP co-infection outcomes for the 4 (dip_trans, dip_escape) pairs
    dip_cache = Dict{Tuple{Float64,Float64},Any}()
    for (_, dtv) in dip_t_levels, (_, dev) in dip_e_levels
        dip_cache[(dtv, dev)] = _eval_dip_coinfection(dtv, dev)
    end

    # Precompute network collapse thresholds for low vs high rewiring
    tip_rw_low = BipartiteEcologicalNetworks.pollinator_decline_tipping(_rewire_mutualistic_model(model_base,
                                                                                                  0.05);
                                                                        driver_values=driver_grid,
                                                                        tspan=(0.0, 100.0))
    tip_rw_high = BipartiteEcologicalNetworks.pollinator_decline_tipping(_rewire_mutualistic_model(model_base,
                                                                                                   0.50);
                                                                         driver_values=driver_grid,
                                                                         tspan=(0.0, 100.0))
    cthr_base = isfinite(tip_base.collapse_threshold) ? tip_base.collapse_threshold : 1.0
    cthr_hab = isfinite(tip_hab.collapse_threshold) ? tip_hab.collapse_threshold : 1.3
    cthr_pest = isfinite(tip_pest.collapse_threshold) ? tip_pest.collapse_threshold : 1.25

    # TWO PayoffTables contrasting:
    # 1. Q_bombus: Focal wild Bombus persistence & genetic viability (primary conservation objective)
    # 2. Q_service: Total agricultural & wild pollination service (where managed Apis contributes yield!)
    Q_bombus = Matrix{Float64}(undef, length(actions), length(state_names))
    Q_service = Matrix{Float64}(undef, length(actions), length(state_names))

    for (j, st) in enumerate(state_meta)
        dip_out = dip_cache[(st.dip_trans, st.dip_escape)]
        hla_persist = st.allele_cost < 0.15 ? sim_hla_low.persistence_prob :
                      sim_hla_high.persistence_prob
        net_thr_st = st.rewire < 0.25 ?
                     (isfinite(tip_rw_low.collapse_threshold) ?
                      tip_rw_low.collapse_threshold : cthr_base) :
                     (isfinite(tip_rw_high.collapse_threshold) ?
                      tip_rw_high.collapse_threshold : cthr_base)

        # DWV spillover severity differs by structural route (floral vs direct/co-infection)
        dwv_prev_st = st.floral_dominant ? bombus_prev_floral : bombus_prev_direct
        # Habitat & apiary-buffer floral biosecurity strongly mitigates DWV if floral-dominant,
        # but delivers less DWV reduction if direct/nest-robbing dominates (Gusachenko 2020)
        floral_biosec_dwv_gain = st.floral_dominant ? 16.0 : 4.5
        rewire_bonus = 14.0 * (net_thr_st - cthr_base)

        # Action 1: No intervention (managed Apis retained at full crop density -> decent short-term service, poor Bombus)
        Q_bombus[1, j] = 72.0 * sim_mo_wild.persistence_prob - 55.0 * dwv_prev_st +
                         rewire_bonus
        Q_service[1, j] = 68.0 + 18.0 * sim_mo_wild.persistence_prob + rewire_bonus

        # Action 2: Floral habitat restoration (strong network tipping buffer + wild forage)
        hab_thr_gain = 28.0 * (cthr_hab - cthr_base)
        Q_bombus[2, j] = 74.0 * sim_mo_hab.persistence_prob + hab_thr_gain -
                         38.0 * dwv_prev_st + 0.5 * rewire_bonus - 14.0
        Q_service[2, j] = 78.0 + 22.0 * sim_mo_hab.persistence_prob + hab_thr_gain - 10.0

        # Action 3: Pesticide reduction (removes neonicotinoid queen loss; slight agricultural crop-protection cost)
        pest_thr_gain = 24.0 * (cthr_pest - cthr_base)
        Q_bombus[3, j] = 76.0 * sim_mo_hab.persistence_prob + pest_thr_gain -
                         42.0 * dwv_prev_st + 0.5 * rewire_bonus - 15.5
        Q_service[3, j] = 66.0 + 24.0 * sim_mo_hab.persistence_prob + pest_thr_gain - 13.5

        # Action 4: Archetti transmissible DIP viral suppression
        # Strong DWV suppression & worker survival when dip_trans is high & safe_dip holds;
        # severe biosafety/virulence penalty under escape_dip
        dwv_drop = max(0.0, dwv_only_prev_end - dip_out.dwv_prev_end)
        dip_containment_pen = 65.0 * st.dip_escape * (1.0 + 1.6 * st.dip_trans) +
                              (st.dip_trans > 0.60 ? 5.0 : 0.0)
        Q_bombus[4, j] = 68.0 * sim_mo_wild.persistence_prob + 135.0 * dwv_drop +
                         38.0 * dip_out.pop_retention - dip_containment_pen - 12.0
        # Also protects managed Apis from DWV when safe, severely hurts Apis if escape/recombination occurs
        Q_service[4, j] = 74.0 + 55.0 * dwv_drop - 1.45 * dip_containment_pen - 12.0

        # Action 5: ARIA HLA immune/resistance allele release
        # Strong evolutionary rescue when allele fitness cost s is low; eroded by CSD + genetic load when s is high
        Q_bombus[5, j] = 88.0 * hla_persist - 16.0 * dwv_prev_st -
                         36.0 * st.allele_cost + 0.6 * rewire_bonus - 9.5
        Q_service[5, j] = 70.0 + 22.0 * hla_persist - 22.0 * st.allele_cost - 12.0

        # Action 6: Integrated habitat restoration + apiary biosecurity buffer (capping managed Apis near Bombus sites)
        # Robust Bombus protection when floral spillover dominates, at higher landscape + apiary-offset cost;
        # capping Apis lowers crop pollination service score relative to pure floral habitat restoration!
        Q_bombus[6, j] = 76.0 * sim_mo_hab.persistence_prob + hab_thr_gain +
                         floral_biosec_dwv_gain - 18.0 * dwv_prev_st - 27.5
        Q_service[6, j] = 63.0 + 20.0 * sim_mo_hab.persistence_prob + 0.8 * hab_thr_gain -
                          14.0
    end

    pt_bombus = DecisionAnalysis.PayoffTable(actions, state_names, Q_bombus)
    pt_service = DecisionAnalysis.PayoffTable(actions, state_names, Q_service)

    # Prior & credal set over the 16 states (baseline science, precautionary biosafety, optimistic R&D)
    function _case04_prior(p_hi_dip::Float64, p_esc::Float64, p_hi_cost::Float64,
                           p_floral::Float64)
        w = Vector{Float64}(undef, length(state_meta))
        for (j, st) in enumerate(state_meta)
            w1 = st.dip_trans > 0.5 ? p_hi_dip : (1.0 - p_hi_dip)
            w2 = st.dip_escape > 0.15 ? p_esc : (1.0 - p_esc)
            w3 = st.allele_cost > 0.15 ? p_hi_cost : (1.0 - p_hi_cost)
            w4 = st.floral_dominant ? p_floral : (1.0 - p_floral)
            w[j] = w1 * w2 * w3 * w4
        end
        return w ./ sum(w)
    end

    prior_base = _case04_prior(0.45, 0.30, 0.45, 0.60)
    prior_precaut = _case04_prior(0.30, 0.55, 0.70, 0.40)
    prior_opt = _case04_prior(0.75, 0.12, 0.22, 0.75)

    belief_base = DecisionAnalysis.FiniteBelief(state_names, prior_base)
    credal = DecisionAnalysis.CredalSet(state_names, [prior_base, prior_precaut, prior_opt])

    dp_bombus = DecisionAnalysis.DecisionProblem(pt_bombus, belief_base;
                                                 baseline=:no_intervention)
    dp_service = DecisionAnalysis.DecisionProblem(pt_service, belief_base;
                                                  baseline=:no_intervention)
    dp_credal = DecisionAnalysis.DecisionProblem(pt_bombus, credal;
                                                 baseline=:no_intervention)

    meu_bombus = DecisionAnalysis.decide(dp_bombus, DecisionAnalysis.MaxExpectedUtility())
    meu_service = DecisionAnalysis.decide(dp_service,
                                          DecisionAnalysis.MaxExpectedUtility())
    pareto_res = DecisionAnalysis.decide([dp_bombus, dp_service],
                                         DecisionAnalysis.ParetoFront();
                                         objectives=[:wild_bombus_persistence,
                                                     :pollination_service])
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = DecisionAnalysis.first_choice(meu_bombus)

    evpi_val = Float64(DecisionAnalysis.evpi(dp_bombus))
    evppi_dip_t = Float64(DecisionAnalysis.evppi(dp_bombus, part_dip_t))
    evppi_dip_e = Float64(DecisionAnalysis.evppi(dp_bombus, part_dip_e))
    evppi_hla_s = Float64(DecisionAnalysis.evppi(dp_bombus, part_hla_s))
    evppi_route = Float64(DecisionAnalysis.evppi(dp_bombus, part_route))
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal;
                                            rule=DecisionAnalysis.GammaMaximin())

    # Contained flight-arena serial passage (DIP transmission & escape) + semi-field HLA cage fitness-cost experiment
    # 8 composite signals resolving (dip_trans x dip_escape x allele_cost) with 79% accuracy
    L_arena = zeros(Float64, 8, length(state_names))
    for (j, st) in enumerate(state_meta)
        true_sig = (st.dip_trans > 0.50 ? 4 : 0) + (st.dip_escape > 0.15 ? 2 : 0) +
                   (st.allele_cost > 0.15 ? 1 : 0) + 1
        for z in 1:8
            L_arena[z, j] = (z == true_sig) ? 0.79 : 0.03
        end
    end
    arena_sigs = Symbol[:loT_safe_loS, :loT_safe_hiS, :loT_esc_loS, :loT_esc_hiS,
                        :hiT_safe_loS, :hiT_safe_hiS, :hiT_esc_loS, :hiT_esc_hiS]
    exp_arena = DecisionAnalysis.Experiment(L_arena; signals=arena_sigs, states=state_names,
                                            cost=1.10)
    evsi_arena = Float64(DecisionAnalysis.evsi(dp_bombus, exp_arena))
    enbs_arena = Float64(DecisionAnalysis.enbs(dp_bombus, exp_arena))

    metrics = Dict{Symbol,Float64}(:network_nodf => nodf_res.total,
                                   :network_wnodf => wnodf_res.total,
                                   :network_h2_prime => h2_res.H2_prime,
                                   :network_modularity_qb => mod_check,
                                   :tipping_collapse_base => cthr_base,
                                   :tipping_collapse_habitat => cthr_hab,
                                   :tipping_collapse_pesticide => cthr_pest,
                                   :tipping_hysteresis_area_base =>
                                       tip_base.hysteresis_area,
                                   :tipping_hysteresis_area_habitat =>
                                       tip_hab.hysteresis_area,
                                   :tipping_has_hysteresis_base =>
                                       tip_base.has_hysteresis ?
                                       1.0 : 0.0,
                                   :structural_stability_omega_base =>
                                       res_struct_base.value,
                                   :structural_stability_omega_habitat =>
                                       res_struct_hab.value,
                                   :asymptotic_resilience_base => res_asym_base.value,
                                   :transient_reactivity_base => res_react_base.value,
                                   :recovery_debt_base => res_debt_base.value,
                                   :dwv_r0_floral => ngm_dwv_floral.r0,
                                   :dwv_r0_direct => ngm_dwv_direct.r0,
                                   :dwv_bombus_prev_floral => bombus_prev_floral,
                                   :dwv_bombus_prev_direct => bombus_prev_direct,
                                   :dwv_only_prev_end => dwv_only_prev_end,
                                   :dip_suppressed_dwv_prev => dip_base.dwv_prev_end,
                                   :dip_invasion_r0 => dip_base.inv_dip.invasion_r0,
                                   :ne_diploid_wright => ne_diploid.value,
                                   :ne_haplodiploid => ne_haplodiploid_val,
                                   :ne_bottleneck_exact => bn_bombus.exact_estimate.value,
                                   :csd_diploid_male_fraction => diploid_male_frac,
                                   :mo_persistence_wild => sim_mo_wild.persistence_prob,
                                   :mo_persistence_hab_pest => sim_mo_hab.persistence_prob,
                                   :mo_persistence_hla_base => sim_mo_hla.persistence_prob,
                                   :mo_persistence_hla_low_cost =>
                                       sim_hla_low.persistence_prob,
                                   :mo_persistence_hla_high_cost =>
                                       sim_hla_high.persistence_prob,
                                   :critical_speed_wild => crit_speed_wild.value,
                                   :critical_speed_hla => crit_speed_hla.value,
                                   :evo_rescue_benefit_hla => evo_rescue_hla.value,
                                   :ews_poll_tau_variance => ews_poll.tau_variance,
                                   :ews_poll_tau_ac1 => ews_poll.tau_ac1,
                                   :pareto_front_size => Float64(length(pareto_res.chosen)),
                                   :service_objective_differs =>
                                       (DecisionAnalysis.first_choice(meu_service) !=
                                        recommended) ? 1.0 : 0.0,
                                   :expected_utility_recommended =>
                                       maximum(meu_bombus.scores),
                                   :expected_utility_service_best =>
                                       maximum(meu_service.scores),
                                   :expected_gain_over_baseline =>
                                       maximum(DecisionAnalysis.expected_gain_over_baseline(dp_bombus)))

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :evppi_dip_wild_transmission => evppi_dip_t,
                                       :evppi_dip_virulence_evolution => evppi_dip_e,
                                       :evppi_allele_fitness_cost => evppi_hla_s,
                                       :evppi_floral_spillover_and_rewiring => evppi_route,
                                       :evsi_flight_arena_and_cage_trials => evsi_arena,
                                       :enbs_flight_arena_and_cage_trials => enbs_arena,
                                       :robust_evpi_gamma_maximin =>
                                           Float64(rob_evpi.value),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    stages = (;
              network=(; net, nodf_res, wnodf_res, h2_res, mod_res, model_base, model_hab,
                       model_pest, model_rewire, eq_base, eq_hab, eq_pest, tip_base,
                       tip_hab, tip_pest, tip_rewire, res_struct_base, res_struct_hab,
                       res_asym_base, res_react_base, res_debt_base, cjac_base, jprof_net),
              epidemiology=(; dwv_floral, dwv_direct, ngm_dwv_floral, ngm_dwv_direct,
                            sim_dwv_floral, sim_dwv_direct, dip_base, sim_dwv_only),
              genetics_pva=(; ne_diploid, ne_haplodiploid_val, bn_bombus,
                            diploid_male_frac, mo_wild, mo_hab_pest, mo_hla_base,
                            sim_mo_wild, sim_mo_hab, sim_mo_hla, sim_hla_low, sim_hla_high,
                            crit_speed_wild, crit_speed_hla, evo_rescue_hla),
              ews=(; t_ews, poll_series, ews_poll),
              decision=(; payoff_bombus=pt_bombus, payoff_service=pt_service,
                        problem_bombus=dp_bombus, problem_service=dp_service,
                        credal_problem=dp_credal, meu_bombus, meu_service, pareto_res,
                        gamma_res, regret_res, exp_arena, rob_evpi))

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end

_register_case_study!(:pollinator_tipping, pollinator_tipping_spec)
