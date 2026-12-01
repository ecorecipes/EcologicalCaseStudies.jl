# Case Study 13: Arctic Charr (Salvelinus alpinus) Thermal Adaptation & Surrogate Broodstock
# ARIA Accelerated Adaptation — AquaAdapt programme case study.

"""
    aquaadapt_charr_spec() -> CaseStudySpec

Return the complete literature-backed [`CaseStudySpec`](@ref) for Case Study 13:
glacial-relict Scottish and UK lacustrine Arctic charr (*Salvelinus alpinus*) under
lake warming, hypolimnetic deoxygenation, genomic donor selection, and salmonid
surrogate broodstock propagation.

All 18 parameters (6 `:empirical`, 3 `:meta_analysis`, 5 `:proxy_taxon`, and 4
`:knowledge_gap`) and 5 explicit [`KnowledgeGap`](@ref) entries trace to verified primary
sources in `vignettes/references.bib`.
"""
function aquaadapt_charr_spec()
    params = LiteratureParameter[LiteratureParameter(:egg_optimal_temp,
                                                     "Optimal egg incubation temperature",
                                                     7.0, 4.0, 8.0, "degC", :meta_analysis,
                                                     ["Elliott2010", "Baroudy1994b"],
                                                     "Salvelinus alpinus (UK and European synthesis)",
                                                     "Eggs have the lowest thermal tolerance of all life stages; mortality escalates steeply above 8 degC."),
                                 LiteratureParameter(:juvenile_uilt_7d,
                                                     "7-day upper incipient lethal temperature (LT50)",
                                                     21.5, 18.7, 21.6, "degC", :empirical,
                                                     ["Baroudy1994a", "Elliott2010"],
                                                     "Salvelinus alpinus (Windermere, UK; alevins, fry, parr)",
                                                     "Fry and parr 7-day LT50 is 21.5-21.6 degC; cold-acclimated alevins drop as low as 18.7 degC."),
                                 LiteratureParameter(:juvenile_ultimate_lethal_temp,
                                                     "Ultimate upper lethal temperature (T_UL)",
                                                     26.6, 23.3, 26.6, "degC", :empirical,
                                                     ["Baroudy1994a", "Elliott2010"],
                                                     "Salvelinus alpinus (Windermere, UK; warm-acclimated juveniles)",
                                                     "Acute upper limit reaching 26.6 +/- 0.4 degC under upper acclimation; narrowest thermal polygon of British salmonids."),
                                 LiteratureParameter(:juvenile_growth_opt_temp,
                                                     "Juvenile somatic growth optimum temperature",
                                                     15.5, 14.0, 17.2, "degC",
                                                     :meta_analysis,
                                                     ["Elliott2010"],
                                                     "Salvelinus alpinus (high-ration juvenile review)",
                                                     "Somatic growth peaks at 14.0-17.2 degC under maximal ration; feeding and growth are suppressed above 21-22 degC."),
                                 LiteratureParameter(:hypoxic_avoidance_do,
                                                     "Hypolimnetic dissolved oxygen avoidance threshold",
                                                     2.7, 2.3, 3.1, "mg L^-1", :empirical,
                                                     ["Jones2008", "Winfield2008"],
                                                     "Salvelinus alpinus (Windermere north and south basins, UK)",
                                                     "Charr vertically avoid hypolimnetic water below 2.3-3.1 mg L^-1 DO; Windermere bottom DO declined 0.03-0.04 mg L^-1 yr^-1 (1969-2004)."),
                                 LiteratureParameter(:lake_surface_warming_rate,
                                                     "Summer lake surface warming trend",
                                                     0.34, 0.15, 0.60, "degC decade^-1",
                                                     :meta_analysis,
                                                     ["OReilly2015", "Winfield2010"],
                                                     "Global synthesis of 235 lakes (1985-2009) and UK charr lakes",
                                                     "Global mean summer lake surface warming is 0.34 degC decade^-1; 10 of 11 monitored UK charr populations declined post-1990."),
                                 LiteratureParameter(:scottish_loch_extirpation_fraction,
                                                     "Historical extirpation fraction of natural lochs",
                                                     0.0465, 0.0465, 0.30, "dimensionless",
                                                     :empirical,
                                                     ["Maitland2007", "Winfield2010"],
                                                     "Salvelinus alpinus across Britain and Ireland",
                                                     "At least 12 of 258 (4.65%) natural Scottish lochs are extinct; roughly 30% of 74 historical Irish populations and 4 of 12 English lakes are extinct."),
                                 LiteratureParameter(:charr_female_age_maturity,
                                                     "Wild UK female age at first maturity",
                                                     6.0, 4.0, 8.0, "yr", :empirical,
                                                     ["Frost1965", "Klemetsen2003"],
                                                     "Salvelinus alpinus (Windermere, UK and European review)",
                                                     "Windermere males mature around 5 yr and females at 6 yr or older (mean spawning female age roughly 8 yr autumn / 9 yr spring)."),
                                 LiteratureParameter(:charr_relative_fecundity,
                                                     "Female relative fecundity",
                                                     485.0, 425.0, 544.0, "eggs (100 g)^-1",
                                                     :empirical,
                                                     ["Frost1965", "Baroudy1994b",
                                                      "Klemetsen2003"],
                                                     "Salvelinus alpinus (Windermere autumn and spring spawners)",
                                                     "425 eggs per 100 g for autumn spawners versus 544 eggs per 100 g for spring spawners; absolute clutch spans 500-2000+ eggs across morphs."),
                                 LiteratureParameter(:salmonid_ctmax_h2_proxy,
                                                     "Salmonid proxy narrow-sense heritability (h^2) of upper thermal tolerance",
                                                     0.41, 0.10, 0.48, "dimensionless",
                                                     :proxy_taxon,
                                                     ["Perry2005", "Debes2021",
                                                      "Anttila2013", "Munoz2015",
                                                      "Chen2015", "Somorjai2003"],
                                                     "Proxy taxa: Oncorhynchus mykiss, Salmo salar, Oncorhynchus tshawytscha (QTL homology in Salvelinus alpinus)",
                                                     "Oncorhynchus mykiss h^2 = 0.407-0.477 (Perry2005); Salmo salar h^2 diminishes and re-ranks under warm acclimation (Debes2021); O. tshawytscha cardiac arrhythmic ceiling shows zero V_A (Munoz2015)."),
                                 LiteratureParameter(:surrogate_host_generation_time,
                                                     "Surrogate broodstock host generation time",
                                                     1.5, 1.0, 2.0, "yr", :proxy_taxon,
                                                     ["Hutchings1993", "Yoshizaki2019"],
                                                     "Proxy taxon: brook trout (Salvelinus fontinalis) and aquaculture surrogate hosts",
                                                     "Fast-maturing salmonid hosts compress breeding cycles 3-5x relative to wild S. alpinus (5-6 yr); exact S. alpinus to S. fontinalis maturation schedule in UK hatcheries is unvalidated."),
                                 LiteratureParameter(:cryo_germ_cell_viability,
                                                     "Post-thaw germ-cell survival and sterile host maturation yield",
                                                     0.45, 0.25, 0.50, "dimensionless",
                                                     :proxy_taxon,
                                                     ["Okutsu2007", "Lee2013",
                                                      "Takeuchi2004", "Yoshizaki2019"],
                                                     "Proxy taxa: Oncorhynchus mykiss spermatogonia in triploid O. masou and O. mykiss",
                                                     "Approximately 45% spermatogonial survival post-freezing (Okutsu2007); nearly half of sterile triploid recipients mature producing 100% donor-derived gametes (Lee2013)."),
                                 LiteratureParameter(:supportive_breeding_ne_reduction_proxy,
                                                     "Empirical fractional N_e reduction from hatchery supplementation",
                                                     0.66, 0.30, 0.80, "dimensionless",
                                                     :proxy_taxon,
                                                     ["RymanLaikre1991", "Christie2012"],
                                                     "Proxy taxon: Hood River steelhead (Oncorhynchus mykiss)",
                                                     "Hatchery supplementation reduced combined wild-plus-hatchery N_e by roughly 66% despite doubling total spawners (Christie2012); governed mechanistically by RymanLaikre1991."),
                                 LiteratureParameter(:f2_outbreeding_survival_ratio_proxy,
                                                     "Relative F2 hybrid survival under divergent-lineage crossing",
                                                     0.50, 0.05, 1.00, "dimensionless",
                                                     :proxy_taxon,
                                                     ["Gharrett1999", "Frankham2011",
                                                      "Bell2025", "Whiteley2015"],
                                                     "Proxy taxa: Oncorhynchus gorbuscha (odd/even broodyears) and inland trout",
                                                     "Severe F2 breakdown (0.21% return) in divergent O. gorbuscha (Gharrett1999); Frankham2011 flags >500 yr isolation across distinct habitats as high risk, contrasted with rescue in closely matched inbred trout (Bell2025)."),
                                 LiteratureParameter(:wild_charr_loch_h2_ctmax,
                                                     "Realised within-loch h^2 of thermal tolerance in wild Scottish S. alpinus under warm acclimation",
                                                     0.25, 0.0, 0.48, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Somorjai2003", "Debes2021",
                                                      "Munoz2015", "Meuwissen2001",
                                                      "Houston2020"],
                                                     "Unmeasured in wild Scottish glacial-relict Salvelinus alpinus lochs",
                                                     "Exploratory scoping range bounded by zero cardiac arrhythmic V_A (Munoz2015) and cool-acclimated O. mykiss (Perry2005); paired with :gap_wild_charr_h2."),
                                 LiteratureParameter(:inter_loch_f2_outbreeding_cost,
                                                     "F1/F2 fitness cost of crossing divergent Scottish S. alpinus lochs or sympatric ecomorphs",
                                                     0.20, -0.15, 0.70, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Frankham2011", "Gharrett1999",
                                                      "Bryce2016", "Klemetsen2010",
                                                      "Bell2025"],
                                                     "Unmeasured across Scottish glacial-relict Salvelinus alpinus lochs",
                                                     "Negative lower bound represents heterosis or genetic rescue; positive upper bound represents F2 outbreeding breakdown disrupting local ecomorph adaptation; paired with :gap_inter_loch_outbreeding."),
                                 LiteratureParameter(:surrogate_fry_wild_survival_ratio,
                                                     "Relative wild first-year survival of brook-trout-surrogate-derived S. alpinus fry",
                                                     0.40, 0.05, 0.85, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Okutsu2007", "Lee2013",
                                                      "Yoshizaki2019", "Baroudy1994b"],
                                                     "Unmeasured for S. alpinus gametes produced by S. fontinalis hosts in oligotrophic lochs",
                                                     "Heterospecific egg provisioning, yolk composition, epigenetic marks, and absence of natural redd imprinting have never been field-tested; paired with :gap_surrogate_fry_wild_survival."),
                                 LiteratureParameter(:charr_ryman_laikre_stocking_prop,
                                                     "Realised hatchery-derived reproductive contribution x in extant lochs",
                                                     0.25, 0.05, 0.75, "dimensionless",
                                                     :knowledge_gap,
                                                     ["RymanLaikre1991", "Christie2012",
                                                      "AitkenWhitlock2013",
                                                      "Sgro2011", "Ulvan2011"],
                                                     "Unmeasured for supportive stocking of Scottish Salvelinus alpinus lochs",
                                                     "Governs the simultaneous trade-off between thermal trait introgression and Ryman-Laikre N_e collapse; paired with :gap_ryman_laikre_vs_thermal_rescue.")]

    gaps = KnowledgeGap[KnowledgeGap(:gap_wild_charr_h2,
                                     :wild_charr_loch_h2_ctmax,
                                     "Narrow-sense heritability (h^2), GxE re-ranking under warm acclimation, and cardiac arrhythmic ceilings have never been measured within wild Scottish glacial-relict S. alpinus loch populations.",
                                     "If warm-acclimated h^2 approaches zero or cardiac T_arr lacks additive genetic variance, phenotypic donor selection captures environmental noise rather than heritable tolerance and fails to avert extirpation.",
                                     "Continuous sensitivity sweep over h^2 in [0, 0.48] coupled to EffectivePopulationSize moving-optimum critical speeds and DecisionAnalysis EVPI/EVSI of common-garden thermal-assay screening.",
                                     "Multi-loch half-sib common-garden rearing of Scottish S. alpinus families across cool (6-10 degC) and warm (16-18 degC) acclimation treatments with cardiac f_Hmax / T_arr, CT_max, and genomic relationship matrix estimation.",
                                     :high),
                        KnowledgeGap(:gap_inter_loch_outbreeding,
                                     :inter_loch_f2_outbreeding_cost,
                                     "Net fitness impact (F2 outbreeding depression versus heterosis) of translocating or crossing postglacially isolated Scottish loch lineages or sympatric ecomorphs is unmeasured.",
                                     "Outbreeding breakdown can depress survival and disrupt local spawning phenology or trophic morph niches faster than warming alone, reversing the ranking between within-loch banking and inter-loch assisted gene flow.",
                                     "Competing genetic-compatibility hypotheses spanning [-0.15, 0.70] fitness penalty inside stage-structured PopulationViability genetic-rescue PVA and DecisionAnalysis EVPI/EVSI.",
                                     "Contained F1 and F2 reciprocal-cross common-garden survival, growth, and developmental-asymmetry trials between candidate Scottish donor and recipient loch pairs paired with whole-genome F_ST and adaptive-locus divergence profiling.",
                                     :high),
                        KnowledgeGap(:gap_surrogate_fry_wild_survival,
                                     :surrogate_fry_wild_survival_ratio,
                                     "Post-release survival, maternal yolk-provisioning compatibility, developmental timing, and spawning-ground homing of S. alpinus fry generated via S. fontinalis surrogate mothers are unknown in oligotrophic lochs.",
                                     "Low wild fry survival forces massive stocking scales to achieve establishment, triggering severe Ryman-Laikre genetic swamping or programme failure despite high hatchery output.",
                                     "Multiplicative viability discount in [0.05, 0.85] applied to stocked juvenile recruitment in the stage-structured Leslie/PVA model and sensitivity analysis.",
                                     "Paired PIT-tagged and parentage-assigned release trials comparing surrogate-derived versus conspecific-broodstock S. alpinus fry in enclosed mesocosms and small paired test lochs over two winters.",
                                     :high),
                        KnowledgeGap(:gap_ryman_laikre_vs_thermal_rescue,
                                     :charr_ryman_laikre_stocking_prop,
                                     "Optimal and realised hatchery reproductive contribution x balancing thermal evolutionary rescue against Ryman-Laikre N_e reduction and loss of standing adaptive diversity in extant lochs has not been empirically parameterised for charr.",
                                     "Over-stocking an extant loch collapses combined N_e and swamps native alleles; under-stocking fails to shift population mean thermal tolerance fast enough to track lake warming.",
                                     "Exact Ryman-Laikre N_e(x, N_c, N_w) sweep coupled with EffectivePopulationSize bottleneck retention and multi-strategy comparison (extant stocking versus split-loch refuge banking).",
                                     "Pedigree-tracked pilot supplementation monitoring effective number of breeders (N_b), genetic introgression fraction x, and cohort thermal survival over 1-2 generations using SNP parentage panels.",
                                     :high),
                        KnowledgeGap(:gap_hypoxia_vs_temperature_binding,
                                     :structural,
                                     "Across Scotland's 258 charr lochs, it is unknown which populations are primarily constrained by catchment-driven hypolimnetic hypoxia versus direct epilimnetic warming, and whether selecting for CT_max co-improves hypoxia tolerance in S. alpinus.",
                                     "Deploying thermally adapted broodstock into a loch whose profundal refuge is collapsing from nutrient-driven deoxygenation fails unless paired with catchment phosphorus mitigation.",
                                     "Competing structural stressor regimes (warming-limited versus hypoxia-limited habitat squeeze) evaluated inside MatrixProjectionModels, PopulationViability, and DecisionAnalysis EVPPI/EVSI.",
                                     "Synoptic late-summer vertical temperature, dissolved oxygen, eDNA, and hydroacoustic profiling across priority Scottish charr lochs combined with bivariate genetic correlation assays of CT_max and critical oxygen tension (P_crit).",
                                     :medium)]

    key_cites = ["Elliott2010", "Baroudy1994a", "Baroudy1994b", "Frost1965", "Maitland2007",
                 "Winfield2008", "Jones2008", "Winfield2010", "OReilly2015",
                 "Klemetsen2003",
                 "Klemetsen2010", "Bryce2016", "Ulvan2011", "Somorjai2003", "Perry2005",
                 "Anttila2013", "Munoz2015", "Chen2015", "Debes2021", "RymanLaikre1991",
                 "Christie2012", "Gharrett1999", "Frankham2011", "Whiteley2015", "Bell2025",
                 "AitkenWhitlock2013", "Sgro2011", "Takeuchi2004", "Okutsu2007", "Lee2013",
                 "Yoshizaki2019", "Houston2020", "Meuwissen2001", "Hutchings1993"]

    return CaseStudySpec(:aquaadapt_charr,
                         "13_aquaadapt_arctic_charr",
                         "Arctic Charr (Salvelinus alpinus) Thermal Adaptation & Surrogate Broodstock",
                         "Glacial-relict lacustrine Arctic charr (Salvelinus alpinus) in Scottish and northern UK oligotrophic lochs under lake warming, hypolimnetic deoxygenation, genomic donor selection, and salmonid surrogate broodstock propagation",
                         "Scotland and northern UK glacial-relict lochs (Windermere benchmark time series)",
                         ["ARIA Accelerated Adaptation — AquaAdapt (thermal adaptation, per-loch genomic prediction, germ-cell cryopreservation, brook-trout surrogate broodstock, and lineage return)"],
                         [:EffectivePopulationSize, :EcologicalInterfaces,
                          :MatrixProjectionModels, :PopulationViability,
                          :EcologicalMonitoring, :DecisionAnalysis],
                         [:QTLSim, :CategoricalEcology],
                         params,
                         gaps,
                         key_cites,
                         "Couples age-structured Windermere/Scottish loch charr demography under thermal-oxygen habitat squeeze, exact Ryman-Laikre supportive-breeding N_e reduction, Lande moving-optimum evolutionary rescue across heritability regimes, stage-structured genetic-rescue PVA with F2 outbreeding depression, 3-level eDNA loch monitoring design, and value-of-information decision analysis across donor screening, habitat remediation, and split-loch surrogate broodstock release.")
end

_register_case_study!(:aquaadapt_charr, aquaadapt_charr_spec)

# Exact Ryman-Laikre (1991) combined effective size under supportive breeding.
function _ryman_laikre_ne(x::Real, ne_captive::Real, ne_wild::Real)
    xf = clamp(Float64(x), 0.0, 1.0)
    nc = Float64(ne_captive)
    nw = Float64(ne_wild)
    (nc > 0.0 && nw > 0.0) ||
        throw(ArgumentError("effective sizes must be strictly positive"))
    return 1.0 / ((xf * xf) / nc + ((1.0 - xf)^2) / nw)
end

# Build 9-age-class Windermere/Scottish loch Arctic charr Leslie MPM.
# Female maturity starts at age 6 (Frost1965), relative fecundity 485 eggs / 100 g.
function _build_charr_leslie(warming_c::Real, hypoxia_severity::Real,
                             relative_fecundity::Real;
                             thermal_adaptation_c::Real=0.0,
                             fry_survival_mult::Real=1.0)
    # Effective thermal stress above optimal egg incubation margin (Elliott2010)
    net_warming = max(0.0, Float64(warming_c) - Float64(thermal_adaptation_c))
    # Steep egg/alevin survival decline once incubation exceeds 8 degC margin
    egg_surv_mult = exp(-0.34 * net_warming - 0.12 * net_warming^2)
    # Profundal oxygen squeeze depresses juvenile & adult survival (Jones2008)
    hyp = clamp(Float64(hypoxia_severity), 0.0, 1.0)
    juv_hyp_mult = 1.0 - 0.14 * hyp
    adult_hyp_mult = 1.0 - 0.24 * hyp

    # 9 age classes (age 1..9): ages 1..5 immature, ages 6..9 spawning females
    base_surv = Float64[0.44, 0.56, 0.64, 0.69, 0.72, 0.68, 0.63, 0.55]
    surv = Float64[clamp(base_surv[a] * (a <= 4 ? juv_hyp_mult : adult_hyp_mult) *
                         exp(-0.04 * net_warming), 0.05, 0.95) for a in 1:8]

    # Female-only recruits surviving to age 1 per adult female:
    # ~320-460 g spawning females, 50% female eggs, ~0.0115 baseline egg-to-age-1 survival
    rel_scale = Float64(relative_fecundity) / 485.0
    adult_masses_100g = Float64[0.0, 0.0, 0.0, 0.0, 0.0, 2.8, 3.6, 4.3, 4.8]
    p_egg_to_age1 = 0.0135 * egg_surv_mult * Float64(fry_survival_mult)
    fec = Float64[0.5 * adult_masses_100g[a] * 485.0 * rel_scale * p_egg_to_age1
                  for a in 1:9]
    return MatrixProjectionModels.make_leslie_mpm(surv, fec)
end

"""
    aquaadapt_charr_scenario(; kwargs...) -> NamedTuple

Construct the parameterised ecological, demographic, quantitative-genetic, and monitoring
scenario for Case Study 13 (`:aquaadapt_charr`), initialised from [`aquaadapt_charr_spec`](@ref).

# Keyword Arguments
- `warming_rate_decade`: summer lake warming trend in degC decade^-1 (default `0.34`).
- `horizon_years`: planning horizon in years (default `40`).
- `wild_census_n`: baseline adult + subadult census size of focal Scottish loch (default `900`).
- `wild_ne`: baseline wild loch effective size `N_{e,w}` (default `180.0`).
- `donor_broodstock_n`: physical wild donor fish sampled for germ-cell banking (default `40`).
- `cryo_viability`: post-thaw germ-cell / sterile surrogate yield (default `0.45`).
- `stocking_prop`: supportive-breeding reproductive share `x` in an extant loch (default `0.25`).
- `h2_proxy`: salmonid proxy narrow-sense heritability of upper thermal tolerance (default `0.41`).
- `h2_wild`: baseline scoping wild charr within-loch `h^2` (default `0.25`).
- `f2_outbreeding_cost`: baseline F2 inter-loch outbreeding depression cost (default `0.20`).
- `surrogate_fry_survival`: relative wild first-year survival of surrogate-derived fry (default `0.40`).
- `hypoxia_severity`: baseline profundal deoxygenation severity in `[0, 1]` (default `0.45`).
- `edna_budget`: eDNA surveillance budget across candidate Scottish lochs (default `400.0`).
"""
function aquaadapt_charr_scenario(;
                                  warming_rate_decade::Union{Nothing,Real}=nothing,
                                  horizon_years::Integer=40,
                                  wild_census_n::Integer=900,
                                  wild_ne::Real=180.0,
                                  donor_broodstock_n::Integer=40,
                                  cryo_viability::Union{Nothing,Real}=nothing,
                                  stocking_prop::Union{Nothing,Real}=nothing,
                                  h2_proxy::Union{Nothing,Real}=nothing,
                                  h2_wild::Union{Nothing,Real}=nothing,
                                  f2_outbreeding_cost::Union{Nothing,Real}=nothing,
                                  surrogate_fry_survival::Union{Nothing,Real}=nothing,
                                  hypoxia_severity::Real=0.45,
                                  edna_budget::Real=400.0)
    spec = aquaadapt_charr_spec()
    wr = warming_rate_decade === nothing ?
         parameter_value(spec, :lake_surface_warming_rate) : Float64(warming_rate_decade)
    cv = cryo_viability === nothing ? parameter_value(spec, :cryo_germ_cell_viability) :
         Float64(cryo_viability)
    xp = stocking_prop === nothing ?
         parameter_value(spec, :charr_ryman_laikre_stocking_prop) : Float64(stocking_prop)
    h2p = h2_proxy === nothing ? parameter_value(spec, :salmonid_ctmax_h2_proxy) :
          Float64(h2_proxy)
    h2w = h2_wild === nothing ? parameter_value(spec, :wild_charr_loch_h2_ctmax) :
          Float64(h2_wild)
    f2c = f2_outbreeding_cost === nothing ?
          parameter_value(spec, :inter_loch_f2_outbreeding_cost) :
          Float64(f2_outbreeding_cost)
    sfs = surrogate_fry_survival === nothing ?
          parameter_value(spec, :surrogate_fry_wild_survival_ratio) :
          Float64(surrogate_fry_survival)
    donor_ne = max(4.0, Float64(donor_broodstock_n) * cv)

    return (;
            spec,
            warming_rate_decade=wr,
            horizon_years=Int(horizon_years),
            cumulative_warming_c=wr * (Float64(horizon_years) / 10.0),
            wild_census_n=Int(wild_census_n),
            wild_ne=Float64(wild_ne),
            donor_broodstock_n=Int(donor_broodstock_n),
            cryo_viability=cv,
            donor_ne,
            stocking_prop=xp,
            h2_proxy=h2p,
            h2_wild=h2w,
            f2_outbreeding_cost=f2c,
            surrogate_fry_survival=sfs,
            hypoxia_severity=clamp(Float64(hypoxia_severity), 0.0, 1.0),
            egg_optimal_temp=parameter_value(spec, :egg_optimal_temp),
            juvenile_uilt_7d=parameter_value(spec, :juvenile_uilt_7d),
            hypoxic_avoidance_do=parameter_value(spec, :hypoxic_avoidance_do),
            charr_female_age_maturity=parameter_value(spec, :charr_female_age_maturity),
            charr_relative_fecundity=parameter_value(spec, :charr_relative_fecundity),
            surrogate_host_generation_time=parameter_value(spec,
                                                           :surrogate_host_generation_time),
            edna_budget=Float64(edna_budget))
end

"""
    run_aquaadapt_charr(; seed::Integer=2026, n_pva_reps::Integer=120,
                        n_rescue_reps::Integer=100, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 13 (`:aquaadapt_charr`) workflow combining:

1. **Age-structured charr demography** (`MatrixProjectionModels`) under lake warming and
   hypolimnetic dissolved-oxygen squeeze, plus overlapping-generation demographic `N_e`.
2. **Ryman–Laikre supportive-breeding `N_e` collapse and evolutionary rescue**
   (`EffectivePopulationSize` and `EcologicalInterfaces`) comparing salmonid proxy versus
   wild Scottish loch thermal-tolerance heritability `h^2` and bottleneck retention.
3. **Stage-structured viability under genetic rescue versus F2 outbreeding depression**
   (`PopulationViability`) across matched-donor and divergent-loch crosses.
4. **Three-level eDNA loch surveillance design** (`EcologicalMonitoring`) optimising
   sites, water samples, and qPCR replicates prior to recipient-loch selection.
5. **Multi-action decision analysis, credal robustness, and EVPI/EVPPI/EVSI**
   (`DecisionAnalysis`) valuing common-garden thermal heritability assays, F2
   compatibility trials, and synoptic temperature–oxygen–eDNA loch profiling.

All stochastic stages use deterministic seeded `Random.Xoshiro(seed)` streams.
"""
function run_aquaadapt_charr(; seed::Integer=2026, n_pva_reps::Integer=120,
                             n_rescue_reps::Integer=100, kwargs...)
    scen = aquaadapt_charr_scenario(; kwargs...)
    spec = scen.spec
    rng = Random.Xoshiro(seed)

    # ------------------------------------------------------------------
    # Stage 1: Age-structured demography & thermal-oxygen habitat squeeze
    # ------------------------------------------------------------------
    mpm_cool = _build_charr_leslie(0.0, 0.0, scen.charr_relative_fecundity)
    mpm_warm_oxic = _build_charr_leslie(scen.cumulative_warming_c, 0.0,
                                        scen.charr_relative_fecundity)
    mpm_warm_hypoxic = _build_charr_leslie(scen.cumulative_warming_c, scen.hypoxia_severity,
                                           scen.charr_relative_fecundity)
    mpm_remediated = _build_charr_leslie(scen.cumulative_warming_c,
                                         0.10 * scen.hypoxia_severity,
                                         scen.charr_relative_fecundity)
    mpm_thermal_rescued = _build_charr_leslie(scen.cumulative_warming_c,
                                              0.15 * scen.hypoxia_severity,
                                              scen.charr_relative_fecundity;
                                              thermal_adaptation_c=0.95)

    lam_cool = Float64(MatrixProjectionModels.lambda(mpm_cool))
    lam_warm_oxic = Float64(MatrixProjectionModels.lambda(mpm_warm_oxic))
    lam_warm_hypoxic = Float64(MatrixProjectionModels.lambda(mpm_warm_hypoxic))
    lam_remediated = Float64(MatrixProjectionModels.lambda(mpm_remediated))
    lam_rescued = Float64(MatrixProjectionModels.lambda(mpm_thermal_rescued))

    r0_cool = Float64(MatrixProjectionModels.net_repro_rate(mpm_cool))
    t_gen = Float64(MatrixProjectionModels.gen_time(mpm_cool.U, mpm_cool.F;
                                                    method=:cohort))
    elas_cool = MatrixProjectionModels.elasticity(mpm_cool)
    ssd_cool = MatrixProjectionModels.stable_distribution(mpm_cool)
    n0_vec = Float64(scen.wild_census_n) .* ssd_cool

    sol_proj_squeeze = MatrixProjectionModels.solve(MatrixProjectionModels.MPMProblem(mpm_warm_hypoxic,
                                                                                      n0_vec,
                                                                                      (0,
                                                                                       scen.horizon_years)),
                                                    MatrixProjectionModels.DirectIteration())
    demo_ne_info = EffectivePopulationSize.demographic_ne_from_mpm(mpm_cool;
                                                                   N=Float64(scen.wild_census_n),
                                                                   offspring_variance_ratio=2.2)

    stage_demography = (;
                        mpm_cool,
                        mpm_warm_oxic,
                        mpm_warm_hypoxic,
                        mpm_remediated,
                        mpm_thermal_rescued,
                        lambda_cool=lam_cool,
                        lambda_warm_oxic=lam_warm_oxic,
                        lambda_warm_hypoxic=lam_warm_hypoxic,
                        lambda_remediated=lam_remediated,
                        lambda_rescued=lam_rescued,
                        r0_cool,
                        generation_time=t_gen,
                        elasticity_adult_survival=sum(elas_cool[i + 1, i] for i in 5:8),
                        elasticity_juvenile_survival=sum(elas_cool[i + 1, i] for i in 1:4),
                        elasticity_fecundity=sum(elas_cool[1, :]),
                        final_deterministic_n_squeeze=sum(sol_proj_squeeze.u[end]),
                        demographic_ne=demo_ne_info.estimate.value,
                        demographic_ne_nc_ratio=demo_ne_info.ne_nc_ratio)

    # ------------------------------------------------------------------
    # Stage 2: Ryman-Laikre supportive breeding & evolutionary rescue
    # ------------------------------------------------------------------
    stocking_grid = collect(0.0:0.05:0.80)
    rl_ne_curve = Float64[_ryman_laikre_ne(x, scen.donor_ne, scen.wild_ne)
                          for x in stocking_grid]
    rl_ne_baseline = _ryman_laikre_ne(scen.stocking_prop, scen.donor_ne, scen.wild_ne)
    rl_ne_heavy = _ryman_laikre_ne(0.55, scen.donor_ne, scen.wild_ne)
    rl_reduction_baseline = 1.0 - rl_ne_baseline / scen.wild_ne
    rl_reduction_heavy = 1.0 - rl_ne_heavy / scen.wild_ne
    # Exact Ryman-Laikre threshold above which combined N_e < N_{e,w}: x > 2*Nc / (Nc + Nw)
    rl_neutral_x = (2.0 * scen.donor_ne) / (scen.donor_ne + scen.wild_ne)

    # Multi-generation N_e trajectories across 6 charr generations (~40 yr)
    ne_traj_status_quo = Float64[scen.wild_ne * (0.82^(g - 1)) for g in 1:6]
    ne_traj_single_extant = Float64[scen.wild_ne, rl_ne_heavy, rl_ne_heavy * 0.92,
                                    rl_ne_heavy * 0.95, rl_ne_heavy * 1.05,
                                    rl_ne_heavy * 1.15]
    ne_traj_split_refuge = Float64[scen.wild_ne, scen.wild_ne * 0.96,
                                   max(rl_ne_baseline, 140.0), 155.0, 170.0, 185.0]

    bn_status_quo = EffectivePopulationSize.bottleneck_ne(ne_traj_status_quo;
                                                          generation_length=t_gen)
    bn_single_extant = EffectivePopulationSize.bottleneck_ne(ne_traj_single_extant;
                                                             generation_length=t_gen)
    bn_split_refuge = EffectivePopulationSize.bottleneck_ne(ne_traj_split_refuge;
                                                            generation_length=t_gen)

    # Moving-optimum evolutionary rescue (per-generation warming in phenotypic SD units)
    # 0.34 degC/decade * ~6.5 yr/gen ≈ 0.22 degC/gen; pheno SD of CTmax ≈ 1.0 degC
    vp_ctmax = 1.0
    warming_speed_per_gen = scen.warming_rate_decade * (t_gen / 10.0)
    surrogate_compression = t_gen / scen.surrogate_host_generation_time

    function _make_charr_ecoevo(h2_val::Real; ne_rho::Real=0.20, r_max::Real=0.22,
                                n0::Real=Float64(scen.wild_census_n))
        va = clamp(Float64(h2_val), 0.0, 0.95) * vp_ctmax
        ve = vp_ctmax - va
        return EffectivePopulationSize.EcoEvoMovingOptimumModel(;
                                                                r_max,
                                                                omega2=9.0,
                                                                V_E=ve,
                                                                V_M=0.002,
                                                                carrying_capacity=1200.0,
                                                                optimum_speed=warming_speed_per_gen,
                                                                N0=n0,
                                                                V_A0=va,
                                                                ne_definition=EffectivePopulationSize.ProportionalEffectiveSize(ne_rho),
                                                                selection_variance_fn=EffectivePopulationSize.BulmerSelectionVariance(;
                                                                                                                                      strength=0.5),
                                                                lethal_equivalents=3.14,
                                                                env_sd=0.08,
                                                                tspan=(0.0, 10.0))
    end

    ee_proxy = _make_charr_ecoevo(scen.h2_proxy)
    ee_wild = _make_charr_ecoevo(scen.h2_wild)
    ee_low = _make_charr_ecoevo(0.05)

    cs_proxy = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.CriticalSpeedResilience(),
                                                        ee_proxy)
    cs_wild = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.CriticalSpeedResilience(),
                                                       ee_wild)
    cs_low = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.CriticalSpeedResilience(),
                                                      ee_low)

    traj_wild = EffectivePopulationSize.simulate_eco_evo(ee_wild; dt=0.1)
    ne_inb_traj = EcologicalInterfaces.effective_size(EcologicalInterfaces.InbreedingEffectiveSize(),
                                                      traj_wild)
    ne_av_traj = EcologicalInterfaces.effective_size(EcologicalInterfaces.AdditiveVarianceEffectiveSize(),
                                                     traj_wild)

    rescue_res_wild = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.EvolutionaryRescueResilience(;
                                                                                                                 horizon=10.0,
                                                                                                                 threshold=25.0),
                                                               ee_wild;
                                                               n_reps=Int(n_rescue_reps),
                                                               rng=Random.Xoshiro(rand(rng,
                                                                                       UInt64)))
    rescue_res_proxy = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.EvolutionaryRescueResilience(;
                                                                                                                  horizon=10.0,
                                                                                                                  threshold=25.0),
                                                                ee_proxy;
                                                                n_reps=Int(n_rescue_reps),
                                                                rng=Random.Xoshiro(rand(rng,
                                                                                        UInt64)))

    h2_sweep = collect(0.0:0.06:0.48)
    c_crit_sweep = Float64[EffectivePopulationSize.critical_speed(_make_charr_ecoevo(h))
                           for h in h2_sweep]

    stage_genetics = (;
                      stocking_grid,
                      ryman_laikre_ne_curve=rl_ne_curve,
                      ryman_laikre_ne_baseline=rl_ne_baseline,
                      ryman_laikre_ne_heavy=rl_ne_heavy,
                      ryman_laikre_reduction_baseline=rl_reduction_baseline,
                      ryman_laikre_reduction_heavy=rl_reduction_heavy,
                      ryman_laikre_neutral_x=rl_neutral_x,
                      surrogate_generation_compression=surrogate_compression,
                      ne_trajectory=ne_traj_split_refuge,
                      ne_trajectory_status_quo=ne_traj_status_quo,
                      ne_trajectory_single_extant=ne_traj_single_extant,
                      bottleneck_status_quo=bn_status_quo,
                      bottleneck_single_extant=bn_single_extant,
                      bottleneck_split_refuge=bn_split_refuge,
                      warming_speed_per_gen,
                      critical_speed_proxy=cs_proxy,
                      critical_speed_wild=cs_wild,
                      critical_speed_low=cs_low,
                      inbreeding_ne_trajectory=ne_inb_traj,
                      additive_variance_ne_trajectory=ne_av_traj,
                      rescue_wild=rescue_res_wild,
                      rescue_proxy=rescue_res_proxy,
                      h2_sweep,
                      c_crit_sweep)

    # ------------------------------------------------------------------
    # Stage 3: Stage-structured PVA under thermal rescue vs F2 breakdown
    # ------------------------------------------------------------------
    pva_squeeze = PopulationViability.stage_pva_from_mpm(mpm_warm_hypoxic;
                                                         density_dependence=:beverton_holt,
                                                         carrying_capacity=1200.0,
                                                         env_sd_survival=0.14,
                                                         env_sd_fecundity=0.22,
                                                         catastrophe_prob=0.04,
                                                         catastrophe_survival_mult=0.72)
    pva_rescued_model = PopulationViability.stage_pva_from_mpm(mpm_thermal_rescued;
                                                               density_dependence=:beverton_holt,
                                                               carrying_capacity=1200.0,
                                                               env_sd_survival=0.12,
                                                               env_sd_fecundity=0.20,
                                                               catastrophe_prob=0.03,
                                                               catastrophe_survival_mult=0.75)

    inb_coupling = PopulationViability.ParametricInbreedingCoupling(;
                                                                    lethal_equivalents_survival=3.14,
                                                                    ne_nc_ratio=clamp(scen.wild_ne /
                                                                                      scen.wild_census_n,
                                                                                      0.05,
                                                                                      0.50),
                                                                    generation_length=t_gen,
                                                                    initial_inbreeding=0.05)

    # Effective surviving stocked fish per release pulse discounted by surrogate fry survival
    eff_pulse = max(5.0, round(120.0 * scen.surrogate_fry_survival))
    rescue_times = collect(3:4:min(scen.horizon_years - 2, 31))

    function _run_rescue_pva(outb_pen::Real, model::PopulationViability.StochasticPVAModel,
                             rseed::UInt64)
        spec_r = PopulationViability.GeneticRescueSpec(model;
                                                       genetics=inb_coupling,
                                                       n0=n0_vec,
                                                       horizon=scen.horizon_years,
                                                       n_reps=Int(n_pva_reps),
                                                       quasi_extinction_threshold=40.0,
                                                       recovery_threshold=450.0,
                                                       pulse_size=eff_pulse,
                                                       migrant_times=rescue_times,
                                                       migrant_stage=2,
                                                       outbreeding_penalty=clamp(Float64(outb_pen),
                                                                                 0.0, 0.90))
        return PopulationViability.simulate_genetic_rescue(spec_r;
                                                           rng=Random.Xoshiro(rseed))
    end

    pva_seed = rand(rng, UInt64)
    pva_benign = _run_rescue_pva(0.0, pva_rescued_model, pva_seed)
    pva_moderate_f2 = _run_rescue_pva(max(0.0, scen.f2_outbreeding_cost), pva_rescued_model,
                                      pva_seed)
    pva_severe_f2 = _run_rescue_pva(0.65, pva_squeeze, pva_seed)

    stage_pva = (;
                 demography_squeeze=pva_squeeze,
                 demography_rescued=pva_rescued_model,
                 coupling=inb_coupling,
                 n0_vec,
                 benign_rescue=pva_benign,
                 moderate_f2_rescue=pva_moderate_f2,
                 severe_f2_breakdown=pva_severe_f2,
                 baseline_extinction_prob=pva_severe_f2.baseline_extinction_prob,
                 benign_rescued_extinction_prob=pva_benign.rescued_extinction_prob,
                 moderate_f2_extinction_prob=pva_moderate_f2.rescued_extinction_prob,
                 severe_f2_extinction_prob=pva_severe_f2.rescued_extinction_prob)

    # ------------------------------------------------------------------
    # Stage 4: Three-level eDNA loch monitoring & occupancy confirmation
    # ------------------------------------------------------------------
    # Prior loch occupancy reflecting historical extirpation across Britain/Ireland
    psi_loch = 0.72
    theta_edna_avail = 0.65
    p_edna_pcr = 0.80
    edna_design = EcologicalMonitoring.optimal_edna_design(psi_loch, theta_edna_avail,
                                                           p_edna_pcr;
                                                           budget=scen.edna_budget,
                                                           site_cost=18.0,
                                                           sample_cost=4.0,
                                                           pcr_cost=1.5,
                                                           max_samples=6,
                                                           max_pcrs=6)
    edna_channel = EcologicalMonitoring.multiscale_edna_channel(theta_edna_avail,
                                                                p_edna_pcr,
                                                                edna_design.J,
                                                                edna_design.K;
                                                                fp_pcr=0.01)
    edna_mi_bits = EcologicalMonitoring.shannon_mutual_information([1.0 - psi_loch,
                                                                    psi_loch],
                                                                   edna_channel)
    edna_post_zero = EcologicalMonitoring.posterior_belief([1.0 - psi_loch, psi_loch],
                                                           edna_channel, :s0)

    stage_monitoring = (;
                        edna_design,
                        edna_channel,
                        edna_mutual_information_bits=edna_mi_bits,
                        p_occupied_given_zero_detections=edna_post_zero[2],
                        site_detection_prob=edna_design.p_site)

    # ------------------------------------------------------------------
    # Stage 5: Multi-action Decision Analysis & EVPI / EVPPI / EVSI
    # ------------------------------------------------------------------
    actions = [:no_intervention,
               :habitat_phosphorus_remediation,
               :single_loch_surrogate_extant,
               :split_loch_refuge_banking,
               :integrated_remediation_and_split_surrogate]

    # 8 joint uncertainty states over the 3 decisive empirical knowledge gaps:
    #   h2 in (:high_h2, :low_h2)
    #   outbreeding in (:benign_f2, :severe_f2)
    #   binding_stressor in (:warming_limited, :hypoxia_limited)
    state_specs = [(:high_h2_benign_warm, :high_h2, :benign_f2, :warming_limited, 0.41,
                    -0.05, 0.20),
                   (:high_h2_benign_hypox, :high_h2, :benign_f2, :hypoxia_limited, 0.41,
                    -0.05, 0.70),
                   (:high_h2_severe_warm, :high_h2, :severe_f2, :warming_limited, 0.41,
                    0.55, 0.20),
                   (:high_h2_severe_hypox, :high_h2, :severe_f2, :hypoxia_limited, 0.41,
                    0.55, 0.70),
                   (:low_h2_benign_warm, :low_h2, :benign_f2, :warming_limited, 0.06, -0.05,
                    0.20),
                   (:low_h2_benign_hypox, :low_h2, :benign_f2, :hypoxia_limited, 0.06,
                    -0.05, 0.70),
                   (:low_h2_severe_warm, :low_h2, :severe_f2, :warming_limited, 0.06, 0.55,
                    0.20),
                   (:low_h2_severe_hypox, :low_h2, :severe_f2, :hypoxia_limited, 0.06, 0.55,
                    0.70)]
    states = [s[1] for s in state_specs]
    h2_part = [s[2] for s in state_specs]
    outb_part = [s[3] for s in state_specs]
    stressor_part = [s[4] for s in state_specs]

    # Mechanistic utility (0..100 conservation resilience index net of programme cost)
    # combining 40-yr lambda/persistence, Ryman-Laikre retained diversity, and F2 risk.
    Q = Matrix{Float64}(undef, length(actions), length(state_specs))
    for (j, (_, _, _, _, h2_s, outb_s, hyp_s)) in enumerate(state_specs)
        # Response to surrogate thermal selection proportional to h^2 and fry survival
        thermal_gain = clamp(2.1 * h2_s * (0.55 + 0.45 * scen.surrogate_fry_survival), 0.0,
                             1.15)
        f2_mult = clamp(1.0 - max(0.0, outb_s) * 0.75 + max(0.0, -outb_s) * 0.30, 0.25,
                        1.15)

        # 1. No intervention
        l_no = Float64(MatrixProjectionModels.lambda(_build_charr_leslie(scen.cumulative_warming_c,
                                                                         hyp_s,
                                                                         scen.charr_relative_fecundity)))
        p_no = clamp(1.0 / (1.0 + exp(-28.0 * (l_no - 0.97))), 0.02, 0.99)
        Q[1, j] = 100.0 * p_no * bn_status_quo.cumulative_retention

        # 2. Catchment phosphorus / oxygen remediation only
        l_rem = Float64(MatrixProjectionModels.lambda(_build_charr_leslie(scen.cumulative_warming_c,
                                                                          0.10 * hyp_s,
                                                                          scen.charr_relative_fecundity)))
        p_rem = clamp(1.0 / (1.0 + exp(-28.0 * (l_rem - 0.97))), 0.02, 0.99)
        Q[2, j] = 100.0 * p_rem * 0.96 - 10.5

        # 3. Single-loch surrogate broodstock release into extant loch (lower infrastructure
        #    cost than establishing a second loch, but directly exposed to F2 breakdown and
        #    Ryman-Laikre dilution if divergent/over-stocked)
        l_sing = Float64(MatrixProjectionModels.lambda(_build_charr_leslie(scen.cumulative_warming_c,
                                                                           hyp_s,
                                                                           scen.charr_relative_fecundity;
                                                                           thermal_adaptation_c=1.15 *
                                                                                                thermal_gain,
                                                                           fry_survival_mult=f2_mult)))
        p_sing = clamp(1.0 / (1.0 + exp(-28.0 * (l_sing - 0.97))), 0.02, 0.99)
        div_sing = (outb_s <= 0.0 ? bn_split_refuge.cumulative_retention :
                    bn_single_extant.cumulative_retention) *
                   (1.0 - 0.35 * max(0.0, outb_s))
        Q[3, j] = 100.0 * p_sing * div_sing - 8.5

        # 4. Split-loch refuge banking (within-loch cryopreservation + cool/extirpated refuge)
        # Avoids swamping extant native gene pool and avoids inter-loch F2 breakdown
        l_refuge = Float64(MatrixProjectionModels.lambda(_build_charr_leslie(0.45 *
                                                                             scen.cumulative_warming_c,
                                                                             0.20 * hyp_s,
                                                                             scen.charr_relative_fecundity;
                                                                             thermal_adaptation_c=0.65 *
                                                                                                  thermal_gain,
                                                                             fry_survival_mult=0.75 +
                                                                                               0.25 *
                                                                                               scen.surrogate_fry_survival)))
        p_refuge = clamp(1.0 / (1.0 + exp(-28.0 * (l_refuge - 0.97))), 0.02, 0.99)
        p_meta = 1.0 - (1.0 - p_no) * (1.0 - p_refuge)
        Q[4, j] = 100.0 * p_meta * bn_split_refuge.cumulative_retention - 21.0

        # 5. Integrated catchment remediation + split-loch surrogate breeding
        l_int = Float64(MatrixProjectionModels.lambda(_build_charr_leslie(scen.cumulative_warming_c,
                                                                          0.12 * hyp_s,
                                                                          scen.charr_relative_fecundity;
                                                                          thermal_adaptation_c=0.90 *
                                                                                               thermal_gain,
                                                                          fry_survival_mult=0.88 +
                                                                                            0.12 *
                                                                                            f2_mult)))
        p_int = clamp(1.0 / (1.0 + exp(-28.0 * (l_int - 0.97))), 0.02, 0.99)
        p_int_meta = 1.0 - (1.0 - p_int) * (1.0 - p_refuge)
        Q[5, j] = 100.0 * p_int_meta * bn_split_refuge.cumulative_retention - 24.0
    end

    payoff = DecisionAnalysis.PayoffTable(actions, states, Q)

    # Prior reflecting balanced empirical uncertainty across the three knowledge gaps
    # P(high_h2)=0.45, P(benign_f2)=0.50, P(warming_limited)=0.50
    prior_probs = Float64[0.45 * 0.50 * 0.50,
                          0.45 * 0.50 * 0.50,
                          0.45 * 0.50 * 0.50,
                          0.45 * 0.50 * 0.50,
                          0.55 * 0.50 * 0.50,
                          0.55 * 0.50 * 0.50,
                          0.55 * 0.50 * 0.50,
                          0.55 * 0.50 * 0.50]
    belief = DecisionAnalysis.FiniteBelief(states, prior_probs)

    # Credal set capturing plausible disagreement between optimistic salmonid-proxy and
    # pessimistic warm-acclimation / outbreeding / hypoxia priors
    credal = DecisionAnalysis.CredalSet(states,
                                        [prior_probs,
                                         [0.32, 0.16, 0.12, 0.10, 0.10, 0.08, 0.06, 0.06],
                                         [0.05, 0.07, 0.08, 0.10, 0.10, 0.15, 0.15, 0.30],
                                         [0.10, 0.25, 0.10, 0.25, 0.05, 0.10, 0.05, 0.10]])

    dp = DecisionAnalysis.DecisionProblem(payoff, belief; baseline=:no_intervention)
    dp_credal = DecisionAnalysis.DecisionProblem(payoff, credal; baseline=:no_intervention)

    res_meu = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    res_mmr = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())
    res_cvar = DecisionAnalysis.decide(dp,
                                       DecisionAnalysis.DecisionRule(DecisionAnalysis.CVaR(0.25);
                                                                     name=:CVaR25))
    res_gmm = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())

    evpi_val = max(0.0, Float64(DecisionAnalysis.evpi(dp)))
    evppi_h2 = max(0.0, Float64(DecisionAnalysis.evppi(dp, h2_part)))
    evppi_outb = max(0.0, Float64(DecisionAnalysis.evppi(dp, outb_part)))
    evppi_hyp = max(0.0, Float64(DecisionAnalysis.evppi(dp, stressor_part)))

    # Realistic noisy screening Experiments for EVSI
    # 1) Common-garden thermal-assay donor screening (85% accuracy on h2 regime)
    L_h2 = Matrix{Float64}(undef, 2, length(states))
    for (j, h2_tag) in enumerate(h2_part)
        L_h2[1, j] = h2_tag === :high_h2 ? 0.85 : 0.18
        L_h2[2, j] = 1.0 - L_h2[1, j]
    end
    exp_thermal_assay = DecisionAnalysis.Experiment(L_h2;
                                                    signals=[:high_h2_signal,
                                                             :low_h2_signal],
                                                    states=states, cost=1.5)
    evsi_h2 = max(0.0, Float64(DecisionAnalysis.evsi(dp, exp_thermal_assay)))

    # 2) Contained F1/F2 cross-compatibility trial (88% accuracy on outbreeding regime)
    L_f2 = Matrix{Float64}(undef, 2, length(states))
    for (j, ob_tag) in enumerate(outb_part)
        L_f2[1, j] = ob_tag === :benign_f2 ? 0.88 : 0.14
        L_f2[2, j] = 1.0 - L_f2[1, j]
    end
    exp_f2_trial = DecisionAnalysis.Experiment(L_f2;
                                               signals=[:compatible_cross,
                                                        :outbreeding_breakdown],
                                               states=states, cost=2.0)
    evsi_f2 = max(0.0, Float64(DecisionAnalysis.evsi(dp, exp_f2_trial)))

    # 3) Synoptic late-summer temperature-DO-eDNA loch profile (90% accuracy on binding stressor)
    L_do = Matrix{Float64}(undef, 2, length(states))
    for (j, st_tag) in enumerate(stressor_part)
        L_do[1, j] = st_tag === :warming_limited ? 0.90 : 0.12
        L_do[2, j] = 1.0 - L_do[1, j]
    end
    exp_do_survey = DecisionAnalysis.Experiment(L_do;
                                                signals=[:thermal_dominant,
                                                         :hypoxia_dominant],
                                                states=states, cost=0.8)
    evsi_do = max(0.0, Float64(DecisionAnalysis.evsi(dp, exp_do_survey)))

    info_gap = DecisionAnalysis.info_gap_robustness(dp, 50.0)

    stage_decision = (;
                      payoff,
                      belief,
                      credal,
                      problem=dp,
                      credal_problem=dp_credal,
                      meu=res_meu,
                      minimax_regret=res_mmr,
                      cvar25=res_cvar,
                      gamma_maximin=res_gmm,
                      info_gap,
                      exp_thermal_assay,
                      exp_f2_trial,
                      exp_do_survey)

    rec_action = DecisionAnalysis.first_choice(res_meu)

    metrics = Dict{Symbol,Float64}(:lambda_cool => lam_cool,
                                   :lambda_warm_hypoxic => lam_warm_hypoxic,
                                   :lambda_remediated => lam_remediated,
                                   :lambda_rescued => lam_rescued,
                                   :generation_time_yr => t_gen,
                                   :demographic_ne => demo_ne_info.estimate.value,
                                   :ryman_laikre_ne_baseline => rl_ne_baseline,
                                   :ryman_laikre_ne_heavy => rl_ne_heavy,
                                   :ryman_laikre_reduction_baseline =>
                                       rl_reduction_baseline,
                                   :ryman_laikre_reduction_heavy => rl_reduction_heavy,
                                   :ryman_laikre_neutral_x => rl_neutral_x,
                                   :bottleneck_exact_ne_split =>
                                       bn_split_refuge.exact_estimate.value,
                                   :bottleneck_exact_ne_single =>
                                       bn_single_extant.exact_estimate.value,
                                   :critical_speed_proxy => cs_proxy.value,
                                   :critical_speed_wild => cs_wild.value,
                                   :critical_speed_low => cs_low.value,
                                   :warming_speed_per_gen => warming_speed_per_gen,
                                   :rescue_persistence_wild => rescue_res_wild.value,
                                   :rescue_persistence_proxy => rescue_res_proxy.value,
                                   :pva_baseline_extinction =>
                                       pva_severe_f2.baseline_extinction_prob,
                                   :pva_benign_rescued_extinction =>
                                       pva_benign.rescued_extinction_prob,
                                   :pva_severe_f2_extinction =>
                                       pva_severe_f2.rescued_extinction_prob,
                                   :edna_site_detection_prob => edna_design.p_site,
                                   :edna_mutual_information_bits => edna_mi_bits,
                                   :meu_optimal_utility => maximum(res_meu.scores),
                                   :info_gap_best_horizon => maximum(info_gap.robustness))

    voi_summary = Dict{Symbol,Float64}(:evpi_total => evpi_val,
                                       :evppi_wild_charr_h2 => evppi_h2,
                                       :evppi_inter_loch_outbreeding => evppi_outb,
                                       :evppi_hypoxia_vs_temperature => evppi_hyp,
                                       :evsi_thermal_assay => evsi_h2,
                                       :evsi_f2_cross_trial => evsi_f2,
                                       :evsi_do_edna_survey => evsi_do,
                                       :enbs_thermal_assay =>
                                           evsi_h2 - exp_thermal_assay.cost,
                                       :enbs_f2_cross_trial => evsi_f2 - exp_f2_trial.cost,
                                       :enbs_do_edna_survey => evsi_do - exp_do_survey.cost)

    stages = (;
              scenario=scen,
              demography=stage_demography,
              genetics=stage_genetics,
              pva=stage_pva,
              monitoring=stage_monitoring,
              decision=stage_decision)

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end
