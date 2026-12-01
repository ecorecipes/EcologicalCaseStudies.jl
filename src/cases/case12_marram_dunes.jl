# ============================================================================
# Case Study 12 — ARIA Climate-Resilient Coastal Dunes & Marram Grass
#                 (Calamagrostis arenaria / Ammophila arenaria) & TA5 Governance
# ============================================================================

const _CASE12_CITATIONS = String["Aase2025",
                                 "AitkenWhitlock2013",
                                 "Aptekar2000",
                                 "DeBattisti2020",
                                 "DeLaPena2006",
                                 "DelgadoFernandez2019",
                                 "Dixon2004",
                                 "DuranMoore2013",
                                 "Figlus2014",
                                 "Homberger2024",
                                 "Homberger2026",
                                 "HoonhoutDeVries2016",
                                 "Huiskes1979",
                                 "Keijsers2015",
                                 "Kosmalla2025",
                                 "LaporteFauret2024",
                                 "Maun1998",
                                 "Maun2009",
                                 "MaunLapierre1984",
                                 "Meuwissen2001",
                                 "Nolet2018",
                                 "Provoost2011",
                                 "Pye2014",
                                 "Reijers2019",
                                 "Reijers2021",
                                 "Strypsteen2024",
                                 "Temmerman2013",
                                 "VanDeWalle2023",
                                 "VanDerPutten1993",
                                 "VanDerStoel2002"]

"""
    marram_dunes_spec() -> CaseStudySpec

Return the literature-provenanced specification for Case Study 12: UK and northwest European
coastal foredunes engineered by marram grass (*Calamagrostis arenaria*, syn. *Ammophila
arenaria*), evaluating ARIA TA1 accelerated-adaptation planting stock (local, drought- and
burial-selected, and genomic-selected hybrids) alongside ARIA TA5 plural value-frame
governance (coastal flood-defence utility versus dynamic bare-sand biodiversity).

Every parameter and explicit knowledge gap (including the structural root-tensile-strength
prior) carries verified BibTeX provenance keys checked by `verify_provenance`. Core
execution is 100% pure MIT without `Aeolis.jl` (GPLv3+); live aeolian transport coupling is
bridged via the optional `couple_aeolis_dune_simulator` extension hook.
"""
function marram_dunes_spec()::CaseStudySpec
    params = LiteratureParameter[LiteratureParameter(:burial_opt_seasonal,
                                                     "Seasonal sand burial rate maximising marram shoot growth",
                                                     0.31,
                                                     0.27,
                                                     0.35,
                                                     "m season^-1",
                                                     :empirical,
                                                     ["Nolet2018", "Huiskes1979"],
                                                     "Dutch coastal foredunes (UAV-imaging field fit, C. arenaria)",
                                                     "Peak growth stimulation measured at 0.31 m per growing season (1 Apr - 30 Sep, 183 days; Nolet2018)."),
                                 LiteratureParameter(:burial_lethal_annual,
                                                     "Upper annual sand burial threshold triggering smothering mortality",
                                                     0.90,
                                                     0.80,
                                                     1.00,
                                                     "m yr^-1",
                                                     :meta_analysis,
                                                     ["Maun1998", "Maun2009", "Huiskes1979",
                                                      "MaunLapierre1984"],
                                                     "Ammophila spp. coastal foredunes",
                                                     "Mature Ammophila tolerates gradual accretion up to ~0.8-1.0 m yr^-1 (~78-96 cm yr^-1); rapid/instantaneous burial exceeding exposed canopy height (~0.10 m) smothers shoots (MaunLapierre1984)."),
                                 LiteratureParameter(:levy_expansion_exponent,
                                                     "Clonal rhizome step-size Levy exponent mu of A. arenaria",
                                                     1.98,
                                                     1.50,
                                                     2.20,
                                                     "dimensionless",
                                                     :empirical,
                                                     ["Reijers2019", "Reijers2021"],
                                                     "European foredunes (C. arenaria; lower bound A. breviligulata mu=1.5)",
                                                     "Heavy-tailed Levy-like clonal expansion (mu = 1.98) creates patchy shoot clusters that optimise early sand trapping and vertical dune building (Reijers2019); shifts toward Brownian under abundant sediment (Reijers2021)."),
                                 LiteratureParameter(:shoot_density_max,
                                                     "Closed-stand shoot density N_max of mature marram",
                                                     470.0,
                                                     250.0,
                                                     1000.0,
                                                     "shoots m^-2",
                                                     :empirical,
                                                     ["Kosmalla2025", "Huiskes1979"],
                                                     "North Sea coastal foredunes (C. arenaria)",
                                                     "Biomechanical field measurements of mature C. arenaria stands (Kosmalla2025); canopy height h_max = 0.80 m [0.65, 1.00] m."),
                                 LiteratureParameter(:shoot_rgr,
                                                     "Relative growth rate of shoot density during full growing season",
                                                     6.3,
                                                     4.0,
                                                     8.0,
                                                     "yr^-1",
                                                     :empirical,
                                                     ["Reijers2021", "Strypsteen2024"],
                                                     "C. arenaria mesocosm & planted Belgian foredune",
                                                     "Derived from 1-year mesocosm shoot expansion (Reijers2021); planted marram measurably builds foredune volume over 3 yr (Strypsteen2024)."),
                                 LiteratureParameter(:root_shoot_ratio_buried,
                                                     "Root:shoot mass ratio under heavy burial (0.52 m season^-1)",
                                                     2.5,
                                                     0.5,
                                                     3.2,
                                                     "kg kg^-1",
                                                     :empirical,
                                                     ["Reijers2021", "DeBattisti2020",
                                                      "Figlus2014"],
                                                     "C. arenaria burial mesocosm",
                                                     "Shifts plastically from 0.5 (no burial) to 1.0 (0.26 m/season) to 2.5 (0.52 m/season) (Reijers2021); buried shoots and fine roots increase wave-swash erosion resistance (DeBattisti2020; root reinforcement c_max <= 5.0 kPa, Figlus2014)."),
                                 LiteratureParameter(:lateral_spread_speed,
                                                     "Front expansion speed of spreading marram patch",
                                                     0.40,
                                                     0.30,
                                                     0.50,
                                                     "m season^-1",
                                                     :empirical,
                                                     ["Keijsers2015"],
                                                     "Dutch barrier-island foredunes",
                                                     "Measured lateral expansion rate of foredune marram patches (Keijsers2015)."),
                                 LiteratureParameter(:wilting_soil_moisture,
                                                     "Relative root-zone soil moisture at marram wilting (s_w)",
                                                     0.096,
                                                     0.024,
                                                     0.114,
                                                     "dimensionless",
                                                     :empirical,
                                                     ["Homberger2024", "Homberger2026",
                                                      "Dixon2004"],
                                                     "C. arenaria root-zone ecohydrology (Z_r = 0.5 m, porosity 0.42)",
                                                     "Stomatal closure starts at s* = 0.145 [0.120, 0.155], field capacity s_fc = 0.16; marram sustains leaf water for ~21 d below wilting (Dixon2004)."),
                                 LiteratureParameter(:seawater_submergence_d50,
                                                     "Continuous seawater submergence duration halving rhizome bud survival (D_50)",
                                                     9.1,
                                                     1.0,
                                                     20.0,
                                                     "days",
                                                     :empirical,
                                                     ["Aptekar2000"],
                                                     "Ammophila arenaria rhizome fragments (California)",
                                                     "80% survival after 7 d and 13% after 13 d relative to controls; measured on rhizome fragments rather than intact adult tussocks (Aptekar2000)."),
                                 LiteratureParameter(:pathogen_vigour_loss_max,
                                                     "Fractional biomass/vigour reduction under accumulated root-zone soil pathogens without fresh burial (p_max)",
                                                     0.70,
                                                     0.40,
                                                     0.90,
                                                     "fraction",
                                                     :empirical,
                                                     ["VanDerPutten1993", "VanDerStoel2002",
                                                      "DeLaPena2006", "VanDeWalle2023"],
                                                     "Dutch & European foredunes (A. arenaria live vs sterilised sand)",
                                                     "Live home-rhizosphere sand (root-feeding nematodes and soil pathogens) reduces marram biomass by >50-70% vs gamma-irradiated controls (VanDerPutten1993); nematodes colonise fresh sand within ~1 month (VanDerStoel2002) while AMF partially suppress them (DeLaPena2006)."),
                                 LiteratureParameter(:aeolian_frontal_width,
                                                     "Shoot frontal width per unit canopy height (a_f) for drag partitioning",
                                                     0.026,
                                                     0.013,
                                                     0.026,
                                                     "m",
                                                     :empirical,
                                                     ["LaporteFauret2024",
                                                      "HoonhoutDeVries2016",
                                                      "DuranMoore2013"],
                                                     "Ammophila wind-tunnel & AeoLiS ecomorphodynamic models",
                                                     "Governs frontal area index and shear-stress reduction in aeolian transport models (HoonhoutDeVries2016) and maximum foredune height scaling (DuranMoore2013)."),
                                 LiteratureParameter(:gp_cross_pop_accuracy_decay,
                                                     "Genomic-prediction accuracy (r) decay with genetic distance (F_ST) from training panel in wild C. arenaria",
                                                     0.25,
                                                     0.05,
                                                     0.65,
                                                     "correlation",
                                                     :knowledge_gap,
                                                     ["Aase2025", "Meuwissen2001",
                                                      "AitkenWhitlock2013"],
                                                     "Wild UK/European C. arenaria populations (unmeasured; proxy evidence from wild Passer domesticus in Aase2025)",
                                                     "Across-population GP accuracy in wild house sparrows drops sharply and becomes highly variable as F_ST rises (Aase2025); no wild marram GP training panel or cross-population decay curve yet exists. Scoping prior interval only."),
                                 LiteratureParameter(:vigour_specialist_guild_tradeoff,
                                                     "Loss rate of open-sand specialist guild occupancy per unit increase in marram sward cover/vigour above mosaic optimum",
                                                     0.45,
                                                     0.15,
                                                     0.85,
                                                     "fraction",
                                                     :knowledge_gap,
                                                     ["Provoost2011", "Pye2014",
                                                      "DelgadoFernandez2019"],
                                                     "UK coastal dune systems (sand lizard, natterjack toad, open-sand flora vs dune-slack specialists)",
                                                     "Over-stabilisation is documented across NW Europe (Provoost2011; Pye2014), but the quantitative dose-response linking enhanced/repatriated marram clonal vigour to open-sand vs dune-slack specialist persistence is unmeasured. Scoping prior interval only."),
                                 LiteratureParameter(:enhanced_clone_pathogen_feedback,
                                                     "Rate modifier of root-zone nematode/pathogen accumulation on repatriated Australian or hybrid marram genotypes in UK dune sands",
                                                     1.00,
                                                     0.40,
                                                     1.60,
                                                     "dimensionless",
                                                     :knowledge_gap,
                                                     ["VanDerPutten1993", "VanDerStoel2002",
                                                      "VanDeWalle2023", "DeLaPena2006"],
                                                     "Repatriated/hybrid C. arenaria in UK dune soils (unmeasured)",
                                                     "Whether faster-growing Australian/hybrid genotypes escape UK local nematodes (enemy release) or rapidly accumulate higher root-antagonist loads (VanDeWalle2023) is empirically unknown. Scoping prior interval only."),
                                 LiteratureParameter(:plural_value_frame_weight_defence,
                                                     "Relative governance weight on coastal flood-defence utility vs dynamic bare-sand biodiversity (TA5 plural value frames)",
                                                     0.50,
                                                     0.10,
                                                     0.90,
                                                     "weight",
                                                     :knowledge_gap,
                                                     ["Temmerman2013",
                                                      "DelgadoFernandez2019",
                                                      "Provoost2011"],
                                                     "UK coastal dune governance (Environment Agency, Natural England, local communities, TA5 Briel/Davey)",
                                                     "Flood-defence engineering values tall, dense, stabilised dunes (Temmerman2013), whereas biodiversity conservation and nature-centric frames value dynamic bare-sand mosaics (DelgadoFernandez2019). Structurally normative uncertainty.")]

    gaps = KnowledgeGap[KnowledgeGap(:marram_gp_distance_decay,
                                     :gp_cross_pop_accuracy_decay,
                                     "Rate at which genomic prediction accuracy for sedimentation and heat tolerance decays with genetic differentiation (F_ST) between the training panel and target UK dune populations is unmeasured (Aase2025; Meuwissen2001).",
                                     "Overconfident GP scores on genetically distant dunes risk propagating maladapted genotypes or inducing outbreeding depression (AitkenWhitlock2013) while incurring propagation cost.",
                                     "Metapopulation F_ST accuracy decay curve and latent GP-accuracy states in 8-state DecisionProblem; EVSI for local validation plots before bulk propagation.",
                                     "Cross-validation across geographically and genetically stratified UK/European C. arenaria populations (low vs high F_ST) phenotyped for burial and heat tolerance in common-garden dune mesocosms.",
                                     :high),
                        KnowledgeGap(:marram_vigour_biodiversity_tradeoff,
                                     :vigour_specialist_guild_tradeoff,
                                     "Quantitative trade-off curve between enhanced marram dune-building vigour/sward closure and joint persistence of open-sand specialists vs damp dune-slack specialists is unmeasured (Provoost2011; Pye2014; DelgadoFernandez2019).",
                                     "Maximising foredune volume via vigorous clonal stock can over-stabilise dunes, eliminating mobile bare sand required by >70 UK priority species even while raising coastal flood protection.",
                                     "Three-guild BiodiversityMetrics community matrix (open-sand, foredune, dune-slack) coupled to vigour-trade-off states in DecisionAnalysis and TA5 PROMETHEE/ELECTRE governance.",
                                     "Multi-year BACI field trials comparing standard local vs enhanced/mixed marram planting densities, measuring sand mobility, blowout frequency, slack hydrology, and specialist flora/invertebrate/herptile occupancy.",
                                     :high),
                        KnowledgeGap(:marram_clone_pathogen_interaction,
                                     :enhanced_clone_pathogen_feedback,
                                     "Interaction between enhanced clonal growth (repatriated Australian or hybrid ssp. australis stock) and UK root-zone nematode/fungal pathogen build-up (p_max) is untested (VanDerPutten1993; VanDeWalle2023).",
                                     "Temporary enemy release could confer rapid initial dominance (raising invasiveness and over-stabilisation risk), whereas accelerated pathogen accumulation could cause sudden stand collapse once accretion slows.",
                                     "Pathogen feedback modifier in [0.40, 1.60] scaling DynamicalResilience vigour stability and enemy-release vs rapid-buildup states; EVSI for plant-soil-feedback bioassays.",
                                     "Multi-generation plant-soil feedback (PSF) greenhouse and field-soil bioassays testing UK-native, Australian-repatriated, and hybrid C. arenaria in live vs sterilised UK foredune soils with nematode/AMF quantification (DeLaPena2006).",
                                     :high),
                        KnowledgeGap(:marram_plural_value_frames,
                                     :plural_value_frame_weight_defence,
                                     "No single consensus trade-off weight exists between human-centred coastal flood-defence utility (Temmerman2013) and nature-centric dynamic bare-sand ecosystem integrity (DelgadoFernandez2019), the central governance problem of ARIA TA5.",
                                     "Optimal planting material and intervention scale invert across value frames (vigorous genomic/hybrid stock under flood-defence framing vs dynamic native mosaic under nature-centric framing).",
                                     "Exact policy_regions, one_way_thresholds, weight_sweep, rank_reversals, ParetoFront, PROMETHEE II, and Nash bargaining across w_defence in [0.10, 0.90].",
                                     "Participatory TA5 governance co-design (public dialogues, statutory coastal authorities, conservation NGOs) eliciting acceptable risk-appetite thresholds and nature-aligned charter criteria across UK dune sites.",
                                     :high),
                        KnowledgeGap(:marram_root_tensile_strength,
                                     :structural,
                                     "Root tensile strength (T_r, default prior 15 MPa [10, 40]) and live-canopy overlap factor (kappa) have not been directly measured for C. arenaria, creating structural uncertainty in wave-collision scarp failure.",
                                     "Directly scales root-reinforcement cohesion (c_r) during extreme storm surges and wave collision (DeBattisti2020; Figlus2014).",
                                     "Flagged as an explicit structural prior gap outside the core MIT reduced-order model; resolved in live wave-scarp simulations via the optional Aeolis.jl extension hook.",
                                     "Direct biomechanical root tensile testing across root diameter classes and rhizome burial ages in UK C. arenaria stands using Kosmalla2025 methodology.",
                                     :low)]

    return CaseStudySpec(:marram_dunes,
                         "12_marram_coastal_dunes",
                         "ARIA Climate-Resilient Coastal Dunes: Marram Grass Adaptation & TA5 Plural Governance",
                         "UK and northwest European coastal foredunes engineered by marram grass (Calamagrostis arenaria / Ammophila arenaria)",
                         "UK & NW European coastal foredunes (~10% of UK coastline; >70 UK priority specialist species)",
                         String["ARIA TA1 Accelerating marram grass adaptation for climate-resilient dunes (Dunning & Osborne, Sheffield; Reijers, Utrecht)",
                                "ARIA TA5 Governance — Nature's big gamble: Charting the risks, unlocking the rewards (Briel & Oliver, Reading; Davey, RBGE; Sussex)"],
                         [:DynamicalResilience,
                          :BiodiversityMetrics,
                          :EffectivePopulationSize,
                          :PopulationViability,
                          :SocioEcologicalGames,
                          :DecisionAnalysis],
                         [:Aeolis, :CategoricalEcology],
                         params,
                         gaps,
                         copy(_CASE12_CITATIONS),
                         "Evaluate local native marram stock, drought- and burial-selected stock, and genomic-selected hybrids across nonlinear sand-burial tipping dynamics, root-pathogen degeneration, cross-population genomic-prediction accuracy decay, and conflicting TA5 coastal flood-defence versus dynamic bare-sand biodiversity value frames.")
end

_register_case_study!(:marram_dunes, marram_dunes_spec)

# Internal helper: nonlinear marram vigour dynamics f(V; B, p_max, path_mod, b_opt, b_lethal, vigour_boost)
# V in [0, 1] is normalised shoot density (N / N_max, N_max = 470 shoots m^-2; Kosmalla2025)
function _case12_marram_rhs(V::Real,
                            burial_m_yr::Real;
                            p_max::Real=0.70,
                            path_mod::Real=1.0,
                            b_opt::Real=0.31,
                            b_lethal::Real=0.90,
                            vigour_boost::Real=1.0)
    v = max(zero(V), V)
    # Burial stimulation peaks at b_opt (0.31 m/season; Nolet2018) and vanishes near b_lethal (0.90 m/yr; Maun1998)
    stim = if burial_m_yr >= b_lethal
        0.0
    elseif burial_m_yr >= b_opt
        max(0.0, 1.0 - ((burial_m_yr - b_opt) / max(b_lethal - b_opt, 0.05))^1.7)
    else
        0.52 + 0.48 * exp(-((burial_m_yr - b_opt) / 0.22)^2)
    end
    # Soil-borne root pathogen degeneration accumulates rapidly when fresh sand burial ceases (VanDerPutten1993)
    d_path = 0.56 * p_max * path_mod * exp(-max(0.0, burial_m_yr) / 0.11)
    # Smothering mortality kicks in sharply as burial approaches/exceeds lethal threshold ~0.9-1.0 m/yr
    excess = max(0.0, burial_m_yr - (b_lethal - 0.06))
    d_smoth = 2.4 * (excess / 0.25)^1.5
    kv = 0.36
    growth = 1.75 * vigour_boost * stim * v * (1.0 - v) * (v * v / (kv * kv + v * v))
    loss = (0.24 + d_path + d_smoth) * v
    return growth - loss + 0.010
end

# Internal helper: relax scalar marram vigour to steady state via fixed-step integration from v0
function _case12_steady_vigour(burial_m_yr::Real;
                               v0::Float64=0.75,
                               p_max::Real=0.70,
                               path_mod::Real=1.0,
                               b_opt::Real=0.31,
                               b_lethal::Real=0.90,
                               vigour_boost::Real=1.0)
    v = v0
    dt = 0.15
    for _ in 1:600
        dv = _case12_marram_rhs(v,
                                burial_m_yr;
                                p_max=p_max,
                                path_mod=path_mod,
                                b_opt=b_opt,
                                b_lethal=b_lethal,
                                vigour_boost=vigour_boost)
        v = clamp(v + dt * dv, 0.0, 1.0)
        abs(dv) < 1e-10 && break
    end
    return v
end

"""
    marram_dunes_scenario(; burial_rate_m_yr=0.31,
                            value_frame_weight_defence=0.50,
                            pathogen_feedback_modifier=1.0,
                            vigour_guild_tradeoff=0.45,
                            target_migration_rate=0.015,
                            distant_migration_rate=0.002,
                            outbreeding_penalty=0.14,
                            validation_cost=0.025) -> NamedTuple

Construct a typed, literature-grounded parameter scenario for Case Study 12 combining
*Calamagrostis arenaria* burial and root-pathogen dynamics, 3-guild coastal dune
biodiversity trade-offs, cross-population genomic-prediction accuracy decay (`F_ST`), and
ARIA TA5 plural value-frame weighting (`value_frame_weight_defence ∈ [0.10, 0.90]`).
"""
function marram_dunes_scenario(;
                               burial_rate_m_yr::Real=0.31,
                               value_frame_weight_defence::Real=0.50,
                               pathogen_feedback_modifier::Real=1.0,
                               vigour_guild_tradeoff::Real=0.45,
                               target_migration_rate::Real=0.015,
                               distant_migration_rate::Real=0.002,
                               outbreeding_penalty::Real=0.14,
                               validation_cost::Real=0.025)
    burial_rate_m_yr >= 0.0 ||
        throw(ArgumentError("burial_rate_m_yr must be nonnegative, got $burial_rate_m_yr"))
    0.0 <= value_frame_weight_defence <= 1.0 ||
        throw(ArgumentError("value_frame_weight_defence must lie in [0, 1], got $value_frame_weight_defence"))
    0.1 <= pathogen_feedback_modifier <= 2.5 ||
        throw(ArgumentError("pathogen_feedback_modifier must lie in [0.1, 2.5], got $pathogen_feedback_modifier"))
    0.0 <= vigour_guild_tradeoff <= 1.0 ||
        throw(ArgumentError("vigour_guild_tradeoff must lie in [0, 1], got $vigour_guild_tradeoff"))
    0.0 < target_migration_rate < 0.5 ||
        throw(ArgumentError("target_migration_rate must lie in (0, 0.5), got $target_migration_rate"))
    0.0 < distant_migration_rate < 0.5 ||
        throw(ArgumentError("distant_migration_rate must lie in (0, 0.5), got $distant_migration_rate"))
    0.0 <= outbreeding_penalty <= 0.8 ||
        throw(ArgumentError("outbreeding_penalty must lie in [0, 0.8], got $outbreeding_penalty"))
    validation_cost >= 0.0 ||
        throw(ArgumentError("validation_cost must be nonnegative, got $validation_cost"))

    spec = marram_dunes_spec()
    return (spec=spec,
            burial_rate_m_yr=Float64(burial_rate_m_yr),
            burial_opt=parameter_value(spec, :burial_opt_seasonal),
            burial_lethal=parameter_value(spec, :burial_lethal_annual),
            shoot_density_max=parameter_value(spec, :shoot_density_max),
            pathogen_pmax=parameter_value(spec, :pathogen_vigour_loss_max),
            wilting_moisture=parameter_value(spec, :wilting_soil_moisture),
            submergence_d50=parameter_value(spec, :seawater_submergence_d50),
            value_frame_weight_defence=Float64(value_frame_weight_defence),
            pathogen_feedback_modifier=Float64(pathogen_feedback_modifier),
            vigour_guild_tradeoff=Float64(vigour_guild_tradeoff),
            target_migration_rate=Float64(target_migration_rate),
            distant_migration_rate=Float64(distant_migration_rate),
            outbreeding_penalty=Float64(outbreeding_penalty),
            validation_cost=Float64(validation_cost))
end

"""
    run_marram_dunes(; seed=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 12 multi-package workflow for ARIA climate-resilient
coastal marram dunes and TA5 plural value-frame governance across five coupled stages:

1. **Burial-stimulation, pathogen-degeneration & smothering tipping (`DynamicalResilience`)**:
   nonlinear *C. arenaria* foredune vigour comparing zero-burial root-pathogen degeneration
   (`VanDerPutten1993`), optimal seasonal burial (`0.31 m/yr`, `Nolet2018`), and lethal
   smothering (`1.15 m/yr > 1.0 m/yr`, `Maun1998`/`2009`), with `fixed_point`,
   `potential_1d` bistable barrier depth, `kramers_escape_time`, and burial-ramp
   `early_warning` indicators.
2. **Three-guild dune mosaic biodiversity trade-off (`BiodiversityMetrics`)**: Hill numbers
   (``q = 0, 1, 2``), Pielou evenness, multiplicative alpha-beta-gamma decomposition, and
   Baselga multisite turnover across open-sand pioneers, foredune specialists, and damp
   dune-slack species (`Provoost2011`).
3. **Genomic-prediction accuracy decay & eco-evo viability (`EffectivePopulationSize`,
   `PopulationViability`)**: structured metapopulation ``F_{ST}`` governing GP accuracy decay
   (`Aase2025`), `genetic_rescue_effect` outbreeding trade-off (`AitkenWhitlock2013`), and
   `MovingOptimumPVAModel` persistence under coastal heat/sedimentation stress.
4. **TA5 plural value-frame outranking & bargaining (`SocioEcologicalGames`)**: PROMETHEE II
   under coastal-defence, balanced, and nature-centric frames, ELECTRE I outranking kernel,
   and two-player `nash_bargaining` between coastal flood authority and dune biodiversity
   guardians.
5. **Plural-frame sensitivity, rank reversals & VOI (`DecisionAnalysis`)**: exact
   `policy_regions`, `one_way_thresholds`, `weight_sweep`, `rank_reversals`, `ParetoFront`,
   `MaxExpectedUtility`, `MinimaxRegret`, `GammaMaximin`, `evpi`, `evppi` (GP accuracy decay,
   root-pathogen feedback, vigour-guild trade-off), and `evsi`/`enbs` for local GP validation
   and plant-soil-feedback bioassays.

All stochastic steps use deterministic seeded `Xoshiro(seed)` RNGs.
"""
function run_marram_dunes(; seed::Integer=2026, kwargs...)::CaseStudyResult
    sc = marram_dunes_scenario(; kwargs...)
    spec = sc.spec
    rng = Random.Xoshiro(UInt64(seed))

    # ------------------------------------------------------------------------
    # Stage 1: DynamicalResilience — Nonlinear burial, pathogens & bistability
    # ------------------------------------------------------------------------
    # Evaluate equilibrium marram vigour across 3 canonical regimes:
    # (a) zero burial (0.0 m/yr) -> root-pathogen degeneration (VanDerPutten1993)
    # (b) scenario / optimal burial (0.31 m/yr; Nolet2018) -> tall persistent foredune
    # (c) extreme storm smothering (1.15 m/yr > 1.0 m/yr; Maun1998/2009) -> collapse
    vigour_zero_burial = _case12_steady_vigour(0.0;
                                               p_max=sc.pathogen_pmax,
                                               path_mod=sc.pathogen_feedback_modifier,
                                               b_opt=sc.burial_opt,
                                               b_lethal=sc.burial_lethal)
    vigour_optimal_burial = _case12_steady_vigour(sc.burial_rate_m_yr;
                                                  p_max=sc.pathogen_pmax,
                                                  path_mod=sc.pathogen_feedback_modifier,
                                                  b_opt=sc.burial_opt,
                                                  b_lethal=sc.burial_lethal)
    vigour_smothering = _case12_steady_vigour(1.15;
                                              p_max=sc.pathogen_pmax,
                                              path_mod=sc.pathogen_feedback_modifier,
                                              b_opt=sc.burial_opt,
                                              b_lethal=sc.burial_lethal)
    vigour_hybrid_opt = _case12_steady_vigour(sc.burial_rate_m_yr;
                                              p_max=sc.pathogen_pmax,
                                              path_mod=sc.pathogen_feedback_modifier,
                                              b_opt=sc.burial_opt,
                                              b_lethal=sc.burial_lethal,
                                              vigour_boost=1.22)

    fp_opt = DynamicalResilience.fixed_point(u -> [_case12_marram_rhs(u[1],
                                                                      sc.burial_opt;
                                                                      p_max=sc.pathogen_pmax,
                                                                      path_mod=sc.pathogen_feedback_modifier,
                                                                      b_opt=sc.burial_opt,
                                                                      b_lethal=sc.burial_lethal)],
                                             [0.80])
    jac_opt = DynamicalResilience.map_jacobian(u -> [_case12_marram_rhs(u[1],
                                                                        sc.burial_opt;
                                                                        p_max=sc.pathogen_pmax,
                                                                        path_mod=sc.pathogen_feedback_modifier,
                                                                        b_opt=sc.burial_opt,
                                                                        b_lethal=sc.burial_lethal)],
                                               fp_opt.u)

    # 1D potential landscape at moderate-high burial (b = 0.55 m/yr) demonstrating bistable
    # tall-dune vs eroded-foredune attractors separated by a potential barrier
    prob_local = DynamicalResilience.SciMLBase.ODEProblem((u, p, t) -> [_case12_marram_rhs(u[1],
                                                                                           p[1];
                                                                                           p_max=sc.pathogen_pmax,
                                                                                           path_mod=sc.pathogen_feedback_modifier,
                                                                                           b_opt=sc.burial_opt,
                                                                                           b_lethal=sc.burial_lethal,
                                                                                           vigour_boost=p[2])],
                                                          [0.75],
                                                          (0.0, 50.0),
                                                          (0.45, 1.0))
    prob_hybrid = DynamicalResilience.SciMLBase.ODEProblem((u, p, t) -> [_case12_marram_rhs(u[1],
                                                                                            p[1];
                                                                                            p_max=sc.pathogen_pmax,
                                                                                            path_mod=sc.pathogen_feedback_modifier,
                                                                                            b_opt=sc.burial_opt,
                                                                                            b_lethal=sc.burial_lethal,
                                                                                            vigour_boost=p[2])],
                                                           [0.82],
                                                           (0.0, 50.0),
                                                           (0.45, 1.22))
    pot_local = DynamicalResilience.potential_1d(prob_local, (0.0, 1.0); n=400, sigma=0.06)
    pot_hybrid = DynamicalResilience.potential_1d(prob_hybrid, (0.0, 1.0); n=400,
                                                  sigma=0.06)

    bar_local_vec = filter(b -> b.direction === :left && b.attractor > 0.35,
                           pot_local.barriers)
    bar_hybrid_vec = filter(b -> b.direction === :left && b.attractor > 0.35,
                            pot_hybrid.barriers)
    barrier_local = isempty(bar_local_vec) ? 0.0 : bar_local_vec[1].barrier
    barrier_hybrid = isempty(bar_hybrid_vec) ? 0.0 : bar_hybrid_vec[1].barrier
    kramers_local = isempty(bar_local_vec) ? 0.0 : bar_local_vec[1].kramers_time
    kramers_hybrid = isempty(bar_hybrid_vec) ? 0.0 : bar_hybrid_vec[1].kramers_time

    # Seeded burial ramp from optimal (0.31 m/yr) toward smothering fold (~0.88 m/yr) for EWS
    n_ews = 180
    dt_ews = 0.25
    t_ews = collect(1:n_ews)
    x_ews = Vector{Float64}(undef, n_ews)
    x_ews[1] = fp_opt.u[1]
    for k in 2:n_ews
        b_k = sc.burial_opt + 0.56 * ((k - 1) / (n_ews - 1))
        drift = _case12_marram_rhs(x_ews[k - 1],
                                   b_k;
                                   p_max=sc.pathogen_pmax,
                                   path_mod=sc.pathogen_feedback_modifier,
                                   b_opt=sc.burial_opt,
                                   b_lethal=sc.burial_lethal)
        x_ews[k] = clamp(x_ews[k - 1] + dt_ews * drift + 0.015 * sqrt(dt_ews) * randn(rng),
                         0.01,
                         0.99)
    end
    ews_dune = DynamicalResilience.early_warning(x_ews;
                                                 t=t_ews,
                                                 window=0.40,
                                                 detrend=:gaussian,
                                                 bandwidth=0.12)

    dynamics_stage = (vigour_zero_burial=vigour_zero_burial,
                      vigour_optimal_burial=vigour_optimal_burial,
                      vigour_smothering=vigour_smothering,
                      vigour_hybrid_optimal=vigour_hybrid_opt,
                      shoot_density_optimal=vigour_optimal_burial * sc.shoot_density_max,
                      jacobian_slope_optimal=jac_opt.J[1, 1],
                      n_attractors_local=length(pot_local.attractors),
                      potential_barrier_local=barrier_local,
                      potential_barrier_hybrid=barrier_hybrid,
                      kramers_escape_local=kramers_local,
                      kramers_escape_hybrid=kramers_hybrid,
                      ews_tau_variance=ews_dune.tau_variance,
                      ews_tau_ac1=ews_dune.tau_ac1)

    # ------------------------------------------------------------------------
    # Stage 2: BiodiversityMetrics — 3-guild open-sand / foredune / slack trade-off
    # ------------------------------------------------------------------------
    # 10 dune specialist species across 3 guilds:
    #   spp 1-4: open-sand pioneers (sand lizard, bare-sand bees, Viola curtisii, grey hair-grass)
    #   spp 5-7: foredune marram associates (sea holly, sea spurge, marram moths)
    #   spp 8-10: damp dune-slack specialists (natterjack toad, fen orchid, marsh helleborine)
    t_loss = sc.vigour_guild_tradeoff
    # 4 sites x 10 species community abundance matrices under dynamic mosaic (local) vs
    # over-stabilised tall vigorous hybrid sward
    comm_local_mosaic = [24.0 20.0 18.0 15.0 14.0 12.0 10.0 4.0 3.0 2.0;  # embryo / mobile blowout
                         16.0 14.0 12.0 10.0 22.0 18.0 16.0 6.0 5.0 4.0;  # mobile foredune crest
                         10.0 9.0 8.0 7.0 16.0 14.0 12.0 16.0 14.0 12.0;  # semi-fixed dune transition
                         6.0 5.0 4.0 4.0 8.0 6.0 5.0 24.0 20.0 18.0]
    open_keep = max(0.05, 1.0 - 1.15 * t_loss)
    slack_keep = max(0.15, 1.0 - 0.65 * t_loss)
    comm_vigorous_hybrid = [24.0*open_keep 20.0*open_keep 18.0*open_keep 15.0*open_keep 28.0 24.0 20.0 2.0*slack_keep 1.0*slack_keep 1.0*slack_keep;
                            16.0*open_keep 14.0*open_keep 12.0*open_keep 10.0*open_keep 38.0 34.0 28.0 4.0*slack_keep 3.0*slack_keep 2.0*slack_keep;
                            2.0*open_keep 1.0*open_keep 0.0 0.0 34.0 30.0 24.0 12.0*slack_keep 10.0*slack_keep 8.0*slack_keep;
                            0.0 0.0 0.0 0.0 22.0 18.0 16.0 18.0*slack_keep 14.0*slack_keep 12.0*slack_keep]

    abg_local = BiodiversityMetrics.alpha_beta_gamma(comm_local_mosaic, 1.0)
    abg_hybrid = BiodiversityMetrics.alpha_beta_gamma(comm_vigorous_hybrid, 1.0)

    pooled_local = vec(sum(comm_local_mosaic; dims=1))
    pooled_hybrid = vec(sum(comm_vigorous_hybrid; dims=1))
    hill_q0_local = BiodiversityMetrics.hill_number(pooled_local, 0)
    hill_q1_local = BiodiversityMetrics.hill_number(pooled_local, 1)
    hill_q2_local = BiodiversityMetrics.hill_number(pooled_local, 2)
    hill_q1_hybrid = BiodiversityMetrics.hill_number(pooled_hybrid, 1)
    evenness_local = BiodiversityMetrics.pielou_evenness(pooled_local)
    evenness_hybrid = BiodiversityMetrics.pielou_evenness(pooled_hybrid)

    pa_local = Float64.(comm_local_mosaic .>= 4.0)
    pa_hybrid = Float64.(comm_vigorous_hybrid .>= 4.0)
    baselga_local = BiodiversityMetrics.baselga_multisite(pa_local; family=:sorensen)
    baselga_hybrid = BiodiversityMetrics.baselga_multisite(pa_hybrid; family=:sorensen)

    open_sand_abund_local = sum(comm_local_mosaic[:, 1:4])
    open_sand_abund_hybrid = sum(comm_vigorous_hybrid[:, 1:4])

    biodiversity_stage = (hill_q0_local=hill_q0_local,
                          hill_q1_local=hill_q1_local,
                          hill_q2_local=hill_q2_local,
                          hill_q1_hybrid=hill_q1_hybrid,
                          evenness_local=evenness_local,
                          evenness_hybrid=evenness_hybrid,
                          beta_diversity_local=abg_local.beta,
                          beta_diversity_hybrid=abg_hybrid.beta,
                          baselga_sor_local=baselga_local.total,
                          baselga_sor_hybrid=baselga_hybrid.total,
                          open_sand_guild_local=open_sand_abund_local,
                          open_sand_guild_hybrid=open_sand_abund_hybrid)

    # ------------------------------------------------------------------------
    # Stage 3: EffectivePopulationSize & PopulationViability — GP decay & PVA
    # ------------------------------------------------------------------------
    # 3-deme structured metapopulation:
    #   [:uk_north_sea_training, :uk_atlantic_target, :aus_repatriated_lineage]
    # Row-stochastic backward migration matrix (EffectivePopulationSize convention!)
    m_near = sc.target_migration_rate
    m_far = sc.distant_migration_rate
    M_near = [1.0-m_near m_near;
              m_near 1.0-m_near]
    M_far = [1.0-m_far m_far;
             m_far 1.0-m_far]
    meta_near = EffectivePopulationSize.StructuredPopulationSpec([450.0, 450.0],
                                                                 M_near;
                                                                 local_ne=[180.0, 180.0],
                                                                 deme_names=[:uk_training_panel,
                                                                             :uk_regional_dune])
    meta_far = EffectivePopulationSize.StructuredPopulationSpec([450.0, 450.0],
                                                                M_far;
                                                                local_ne=[180.0, 180.0],
                                                                deme_names=[:uk_training_panel,
                                                                            :distant_or_hybrid_lineage])
    ne_near = EffectivePopulationSize.metapopulation_ne(meta_near)
    ne_far = EffectivePopulationSize.metapopulation_ne(meta_far)

    # Cross-population genomic prediction accuracy decays exponentially with F_ST (Aase2025)
    r_within = 0.65
    gp_decay_rate = 5.5
    gp_acc_near = r_within * exp(-gp_decay_rate * ne_near.fst)
    gp_acc_far = r_within * exp(-gp_decay_rate * ne_far.fst)

    # Outbreeding depression vs genetic rescue trade-off (AitkenWhitlock2013)
    rescue_regional = PopulationViability.genetic_rescue_effect(0.12,
                                                                0.15;
                                                                B=2.5,
                                                                outbreeding_penalty=0.02)
    rescue_hybrid = PopulationViability.genetic_rescue_effect(0.12,
                                                              0.35;
                                                              B=2.5,
                                                              outbreeding_penalty=sc.outbreeding_penalty)

    # Moving-optimum eco-evolutionary PVA under coastal warming + sea-level-rise stress
    pva_local_mod = PopulationViability.MovingOptimumPVAModel(;
                                                              r_max=0.32,
                                                              carrying_capacity=400.0,
                                                              omega2=4.5,
                                                              V_E=0.45,
                                                              V_A0=0.14,
                                                              V_M=0.002,
                                                              optimum_speed=0.048,
                                                              initial_lag=0.25,
                                                              env_sd=0.08,
                                                              lethal_equivalents=2.0,
                                                              ne_definition=EcologicalInterfaces.ProportionalEffectiveSize(0.30))
    pva_selected_mod = PopulationViability.MovingOptimumPVAModel(;
                                                                 r_max=0.35,
                                                                 carrying_capacity=450.0,
                                                                 omega2=4.5,
                                                                 V_E=0.45,
                                                                 V_A0=0.24,
                                                                 V_M=0.002,
                                                                 optimum_speed=0.048,
                                                                 initial_lag=0.05,  # selected for UK burial & drought tolerance
                                                                 env_sd=0.08,
                                                                 lethal_equivalents=2.0,
                                                                 ne_definition=EcologicalInterfaces.ProportionalEffectiveSize(0.30))
    pva_hybrid_mod = PopulationViability.MovingOptimumPVAModel(;
                                                               r_max=0.38 -
                                                                     0.15 *
                                                                     sc.outbreeding_penalty,
                                                               carrying_capacity=520.0,
                                                               omega2=4.5,
                                                               V_E=0.45,
                                                               V_A0=0.32 * max(0.25,
                                                                               gp_acc_far /
                                                                               r_within),
                                                               V_M=0.002,
                                                               optimum_speed=0.048,
                                                               initial_lag=0.08 +
                                                                           0.30 * (1.0 -
                                                                                   gp_acc_far /
                                                                                   r_within),
                                                               env_sd=0.09,
                                                               lethal_equivalents=2.5,
                                                               ne_definition=EcologicalInterfaces.ProportionalEffectiveSize(0.30))

    rng_p1 = Random.Xoshiro(rand(rng, UInt64))
    rng_p2 = Random.Xoshiro(rand(rng, UInt64))
    rng_p3 = Random.Xoshiro(rand(rng, UInt64))
    pva_local = PopulationViability.simulate_moving_optimum(pva_local_mod;
                                                            n0=220.0,
                                                            horizon=35,
                                                            n_reps=120,
                                                            quasi_extinction_threshold=15.0,
                                                            include_counterfactual=false,
                                                            rng=rng_p1)
    pva_selected = PopulationViability.simulate_moving_optimum(pva_selected_mod;
                                                               n0=220.0,
                                                               horizon=35,
                                                               n_reps=120,
                                                               quasi_extinction_threshold=15.0,
                                                               include_counterfactual=false,
                                                               rng=rng_p2)
    pva_hybrid = PopulationViability.simulate_moving_optimum(pva_hybrid_mod;
                                                             n0=220.0,
                                                             horizon=35,
                                                             n_reps=120,
                                                             quasi_extinction_threshold=15.0,
                                                             include_counterfactual=false,
                                                             rng=rng_p3)

    genetics_pva_stage = (fst_regional=ne_near.fst,
                          fst_distant=ne_far.fst,
                          ne_global_regional=ne_near.global_eigenvalue_ne.value,
                          ne_global_distant=ne_far.global_eigenvalue_ne.value,
                          gp_accuracy_regional=gp_acc_near,
                          gp_accuracy_distant=gp_acc_far,
                          rescue_delta_fitness_regional=rescue_regional.fitness_ratio,
                          rescue_delta_fitness_hybrid=rescue_hybrid.fitness_ratio,
                          pva_persistence_local=pva_local.persistence_prob,
                          pva_persistence_selected=pva_selected.persistence_prob,
                          pva_persistence_hybrid=pva_hybrid.persistence_prob,
                          pva_critical_speed_local=pva_local.critical_speed,
                          pva_critical_speed_selected=pva_selected.critical_speed)

    # ------------------------------------------------------------------------
    # Stage 4: SocioEcologicalGames — TA5 Plural Value Frames & Bargaining
    # ------------------------------------------------------------------------
    actions = [:no_intervention,
               :local_marram_stock,
               :selected_burial_drought,
               :genomic_hybrid_vigorous]
    criteria = [:coastal_flood_defence,
                :open_sand_biodiversity,
                :dune_slack_integrity,
                :ecological_precaution]
    # 4 actions x 4 criteria normalised in [0, 1] anchored to Stage 1-3 outputs
    mcda_mat = [0.38 0.86 0.72 0.95;  # :no_intervention (eroding mobile mosaic, low defence)
                0.64 0.82 0.84 0.88;  # :local_marram_stock (balanced dynamic foredune)
                0.82 0.60 0.74 0.64;  # :selected_burial_drought (strong defence, moderate mobility)
                0.95 0.24 0.46 0.28]

    prom_defence = SocioEcologicalGames.promethee(mcda_mat,
                                                  [0.65, 0.12, 0.13, 0.10];
                                                  preference_fn=:linear,
                                                  q=0.05,
                                                  p=:range,
                                                  maximize=true,
                                                  alternatives=actions,
                                                  criteria=criteria)
    prom_balanced = SocioEcologicalGames.promethee(mcda_mat,
                                                   [0.35, 0.25, 0.20, 0.20];
                                                   preference_fn=:linear,
                                                   q=0.05,
                                                   p=:range,
                                                   maximize=true,
                                                   alternatives=actions,
                                                   criteria=criteria)
    prom_nature = SocioEcologicalGames.promethee(mcda_mat,
                                                 [0.10, 0.38, 0.24, 0.28];
                                                 preference_fn=:linear,
                                                 q=0.05,
                                                 p=:range,
                                                 maximize=true,
                                                 alternatives=actions,
                                                 criteria=criteria)
    electre_bal = SocioEcologicalGames.electre_i(mcda_mat,
                                                 [0.35, 0.25, 0.20, 0.20];
                                                 c_threshold=0.65,
                                                 d_threshold=0.45,
                                                 maximize=true,
                                                 alternatives=actions,
                                                 criteria=criteria)

    # 2-player TA5 Nash bargaining: [:coastal_flood_authority, :dune_biodiversity_guardian]
    # Disagreement point = unmanaged erosion / degraded compromise below managed options
    bargain_payoffs = [0.38 0.80;  # no_intervention
                       0.66 0.84;  # local_marram_stock
                       0.82 0.66;  # selected_burial_drought
                       0.95 0.30]
    nash_ta5 = SocioEcologicalGames.nash_bargaining([0.35, 0.55],
                                                    bargain_payoffs;
                                                    weights=[sc.value_frame_weight_defence,
                                                             1.0 -
                                                             sc.value_frame_weight_defence],
                                                    convex_hull=true,
                                                    player_names=[:coastal_flood_authority,
                                                                  :dune_biodiversity_guardian])

    governance_stage = (promethee_defence_top=prom_defence.ranked_alternatives[1],
                        promethee_balanced_top=prom_balanced.ranked_alternatives[1],
                        promethee_nature_top=prom_nature.ranked_alternatives[1],
                        promethee_defence_ranking=prom_defence.ranked_alternatives,
                        promethee_nature_ranking=prom_nature.ranked_alternatives,
                        electre_kernel=electre_bal.kernel_alternatives,
                        nash_bargaining_payoffs=nash_ta5.payoffs,
                        nash_bargaining_product=nash_ta5.nash_product)

    # ------------------------------------------------------------------------
    # Stage 5: DecisionAnalysis — Plural Value Frames, Rank Reversals & VOI
    # ------------------------------------------------------------------------
    # 8 states = (gp_accuracy in {low_r=0.10, high_r=0.55})
    #          x (pathogen_feedback in {enemy_release=0.50, rapid_buildup=1.50})
    #          x (vigour_guild_tradeoff in {mild=0.20, steep=0.75})
    state_specs = [(:low_gp_release_mild, 0.10, 0.50, 0.20),
                   (:low_gp_release_steep, 0.10, 0.50, 0.75),
                   (:low_gp_buildup_mild, 0.10, 1.50, 0.20),
                   (:low_gp_buildup_steep, 0.10, 1.50, 0.75),
                   (:high_gp_release_mild, 0.55, 0.50, 0.20),
                   (:high_gp_release_steep, 0.55, 0.50, 0.75),
                   (:high_gp_buildup_mild, 0.55, 1.50, 0.20),
                   (:high_gp_buildup_steep, 0.55, 1.50, 0.75)]
    states = [s[1] for s in state_specs]

    p_high_gp = clamp(gp_acc_near / 0.85, 0.25, 0.75)
    p_buildup = clamp(0.50 * sc.pathogen_feedback_modifier, 0.20, 0.80)
    p_steep = clamp(sc.vigour_guild_tradeoff, 0.20, 0.80)
    probs = Float64[]
    for (_, gp_r, path_m, trade_v) in state_specs
        pg = gp_r > 0.30 ? p_high_gp : (1.0 - p_high_gp)
        pp = path_m > 1.0 ? p_buildup : (1.0 - p_buildup)
        pt = trade_v > 0.45 ? p_steep : (1.0 - p_steep)
        push!(probs, pg * pp * pt)
    end
    probs ./= sum(probs)

    Q_def = Matrix{Float64}(undef, length(actions), length(states))
    Q_bio = Matrix{Float64}(undef, length(actions), length(states))

    for (j, (_, gp_r, path_m, trade_v)) in enumerate(state_specs)
        # Coastal flood-defence utility (Temmerman2013): wave-attenuating foredune crest volume
        # Local stock is steady; selected stock is strong; genomic hybrids depend sharply on GP accuracy & pathogen buildup
        def_none = 0.34
        def_local = 0.62 - 0.05 * (path_m - 1.0)
        def_sel = 0.78 - 0.09 * (path_m - 1.0) - 0.03
        def_hyb = 0.56 + 0.96 * gp_r - 0.20 * (path_m - 0.50) - 0.06

        # Dynamic bare-sand & dune-slack biodiversity utility (DelgadoFernandez2019; Provoost2011)
        # Enemy release of vigorous hybrids worsens over-stabilisation and bare-sand loss!
        enemy_release_extra = path_m < 1.0 ? 0.14 : 0.0
        bio_none = 0.78
        bio_local = 0.85 - 0.06 * trade_v
        bio_sel = 0.74 - 0.28 * trade_v - 0.04
        bio_hyb = 0.62 - 0.56 * trade_v - enemy_release_extra - 0.10 * (1.0 - gp_r) - 0.06

        Q_def[1, j] = def_none
        Q_def[2, j] = def_local
        Q_def[3, j] = def_sel
        Q_def[4, j] = def_hyb

        Q_bio[1, j] = bio_none
        Q_bio[2, j] = bio_local
        Q_bio[3, j] = bio_sel
        Q_bio[4, j] = bio_hyb
    end

    w_def = sc.value_frame_weight_defence
    Q_comb = w_def .* Q_def .+ (1.0 - w_def) .* Q_bio

    payoff_def = DecisionAnalysis.PayoffTable(actions, states, Q_def)
    payoff_bio = DecisionAnalysis.PayoffTable(actions, states, Q_bio)
    payoff_diff = DecisionAnalysis.PayoffTable(actions, states, Q_def .- Q_bio)
    payoff_comb = DecisionAnalysis.PayoffTable(actions, states, Q_comb)
    belief = DecisionAnalysis.FiniteBelief(states, probs)

    dp_comb = DecisionAnalysis.DecisionProblem(payoff_comb,
                                               belief;
                                               baseline=:no_intervention)
    dp_bio_base = DecisionAnalysis.DecisionProblem(payoff_bio,
                                                   belief;
                                                   baseline=:no_intervention)
    dp_defence_frame = DecisionAnalysis.DecisionProblem(DecisionAnalysis.PayoffTable(actions,
                                                                                     states,
                                                                                     0.85 .*
                                                                                     Q_def .+
                                                                                     0.15 .*
                                                                                     Q_bio),
                                                        belief;
                                                        baseline=:no_intervention)
    dp_nature_frame = DecisionAnalysis.DecisionProblem(DecisionAnalysis.PayoffTable(actions,
                                                                                    states,
                                                                                    0.15 .*
                                                                                    Q_def .+
                                                                                    0.85 .*
                                                                                    Q_bio),
                                                       belief;
                                                       baseline=:no_intervention)

    # Exact policy regions and switch thresholds over plural value-frame weight w_def in [0.10, 0.90]
    regions = DecisionAnalysis.policy_regions(dp_bio_base,
                                              payoff_diff;
                                              from=0.10,
                                              to=0.90)
    thresholds = DecisionAnalysis.one_way_thresholds(dp_bio_base,
                                                     payoff_diff;
                                                     from=0.10,
                                                     to=0.90)
    sweep = DecisionAnalysis.weight_sweep(w -> DecisionAnalysis.DecisionProblem(DecisionAnalysis.PayoffTable(actions,
                                                                                                             states,
                                                                                                             w .*
                                                                                                             Q_def .+
                                                                                                             (1.0 -
                                                                                                              w) .*
                                                                                                             Q_bio),
                                                                                belief;
                                                                                baseline=:no_intervention),
                                          collect(0.10:0.15:0.85))
    reversals_sweep = DecisionAnalysis.rank_reversals(sweep)
    reversals_frames = DecisionAnalysis.rank_reversals(dp_defence_frame, dp_nature_frame)
    pareto_res = DecisionAnalysis.decide([dp_defence_frame, dp_nature_frame],
                                         DecisionAnalysis.ParetoFront())

    res_eu = DecisionAnalysis.decide(dp_comb, DecisionAnalysis.MaxExpectedUtility())
    res_mr = DecisionAnalysis.decide(dp_comb, DecisionAnalysis.MinimaxRegret())
    res_def_frame = DecisionAnalysis.decide(dp_defence_frame,
                                            DecisionAnalysis.MaxExpectedUtility())
    res_nat_frame = DecisionAnalysis.decide(dp_nature_frame,
                                            DecisionAnalysis.MaxExpectedUtility())

    # Credal set over deep epistemic uncertainty on GP decay and pathogen feedback
    p_pess = Float64[(s[2] < 0.30 ? 0.72 : 0.28) *
                     (s[3] > 1.0 ? 0.70 : 0.30) *
                     (s[4] > 0.45 ? 0.70 : 0.30) for s in state_specs]
    p_pess ./= sum(p_pess)
    p_opt = Float64[(s[2] > 0.30 ? 0.72 : 0.28) *
                    (s[3] < 1.0 ? 0.70 : 0.30) *
                    (s[4] < 0.45 ? 0.70 : 0.30) for s in state_specs]
    p_opt ./= sum(p_opt)
    credal = DecisionAnalysis.CredalSet(states, [probs, p_pess, p_opt])
    dp_credal = DecisionAnalysis.DecisionProblem(payoff_comb,
                                                 credal;
                                                 baseline=:no_intervention)
    res_gmm = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())

    # VOI evaluated at balanced frame AND defence frame (where GP accuracy & pathogen uncertainty bite hardest)
    val_evpi = DecisionAnalysis.evpi(dp_comb)
    val_evpi_defence = DecisionAnalysis.evpi(dp_defence_frame)
    part_gp = Symbol[s[2] > 0.30 ? :high_gp : :low_gp for s in state_specs]
    part_pathogen = Symbol[s[3] > 1.0 ? :rapid_buildup : :enemy_release
                           for s in state_specs]
    part_tradeoff = Symbol[s[4] > 0.45 ? :steep_tradeoff : :mild_tradeoff
                           for s in state_specs]
    val_evppi_gp = DecisionAnalysis.evppi(dp_defence_frame, part_gp)
    val_evppi_pathogen = DecisionAnalysis.evppi(dp_defence_frame, part_pathogen)
    val_evppi_tradeoff = DecisionAnalysis.evppi(dp_comb, part_tradeoff)

    # Cross-population GP validation plot experiment (diagnosing low vs high GP accuracy r)
    L_gp = [0.85 0.85 0.85 0.85 0.15 0.15 0.15 0.15;
            0.15 0.15 0.15 0.15 0.85 0.85 0.85 0.85]
    exp_gp = DecisionAnalysis.Experiment(L_gp;
                                         signals=[:low_transfer_r, :high_transfer_r],
                                         states=states,
                                         cost=sc.validation_cost)
    val_evsi_gp_defence = DecisionAnalysis.evsi(dp_defence_frame, exp_gp)
    val_enbs_gp_defence = DecisionAnalysis.enbs(dp_defence_frame, exp_gp)

    # Plant-soil feedback (PSF) greenhouse bioassay diagnosing enemy release vs rapid pathogen buildup
    L_psf = [0.84 0.84 0.16 0.16 0.84 0.84 0.16 0.16;
             0.16 0.16 0.84 0.84 0.16 0.16 0.84 0.84]
    exp_psf = DecisionAnalysis.Experiment(L_psf;
                                          signals=[:enemy_release_signal,
                                                   :rapid_pathogen_signal],
                                          states=states,
                                          cost=0.020)
    val_evsi_psf_defence = DecisionAnalysis.evsi(dp_defence_frame, exp_psf)
    val_enbs_psf_defence = DecisionAnalysis.enbs(dp_defence_frame, exp_psf)
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal;
                                            rule=DecisionAnalysis.GammaMaximin())

    decision_stage = (payoff_combined=payoff_comb,
                      payoff_defence=payoff_def,
                      payoff_biodiversity=payoff_bio,
                      belief=belief,
                      eu_result=res_eu,
                      minimax_regret_result=res_mr,
                      gamma_maximin_result=res_gmm,
                      eu_choice=DecisionAnalysis.first_choice(res_eu),
                      minimax_regret_choice=DecisionAnalysis.first_choice(res_mr),
                      gamma_maximin_choice=DecisionAnalysis.first_choice(res_gmm),
                      defence_frame_choice=DecisionAnalysis.first_choice(res_def_frame),
                      nature_frame_choice=DecisionAnalysis.first_choice(res_nat_frame),
                      policy_regions=regions,
                      one_way_thresholds=thresholds,
                      weight_sweep=sweep,
                      rank_reversals_sweep=reversals_sweep,
                      rank_reversals_frames=reversals_frames,
                      pareto_actions=pareto_res.chosen,
                      expected_utilities=Dict(zip(actions, res_eu.scores)),
                      evpi=val_evpi,
                      evpi_defence_frame=val_evpi_defence,
                      evppi_gp_accuracy_defence=val_evppi_gp,
                      evppi_pathogen_defence=val_evppi_pathogen,
                      evppi_guild_tradeoff=val_evppi_tradeoff,
                      evsi_gp_validation=val_evsi_gp_defence,
                      enbs_gp_validation=val_enbs_gp_defence,
                      evsi_psf_bioassay=val_evsi_psf_defence,
                      enbs_psf_bioassay=val_enbs_psf_defence,
                      robust_evpi=rob_evpi)

    metrics = Dict{Symbol,Float64}(:vigour_zero_burial => vigour_zero_burial,
                                   :vigour_optimal_burial => vigour_optimal_burial,
                                   :vigour_smothering => vigour_smothering,
                                   :vigour_hybrid_optimal => vigour_hybrid_opt,
                                   :potential_barrier_local => barrier_local,
                                   :potential_barrier_hybrid => barrier_hybrid,
                                   :ews_tau_variance => ews_dune.tau_variance,
                                   :ews_tau_ac1 => ews_dune.tau_ac1,
                                   :hill_q1_local_mosaic => hill_q1_local,
                                   :hill_q1_hybrid_sward => hill_q1_hybrid,
                                   :open_sand_guild_local => open_sand_abund_local,
                                   :open_sand_guild_hybrid => open_sand_abund_hybrid,
                                   :beta_diversity_local => abg_local.beta,
                                   :beta_diversity_hybrid => abg_hybrid.beta,
                                   :fst_regional => ne_near.fst,
                                   :fst_distant => ne_far.fst,
                                   :gp_accuracy_regional => gp_acc_near,
                                   :gp_accuracy_distant => gp_acc_far,
                                   :pva_persistence_local => pva_local.persistence_prob,
                                   :pva_persistence_selected =>
                                       pva_selected.persistence_prob,
                                   :pva_persistence_hybrid => pva_hybrid.persistence_prob,
                                   :n_policy_regions => Float64(length(regions)),
                                   :n_rank_reversals_frames =>
                                       Float64(length(reversals_frames)),
                                   :nash_bargaining_product => nash_ta5.nash_product,
                                   :expected_utility_recommended => maximum(res_eu.scores))

    voi_summary = Dict{Symbol,Float64}(:evpi => Float64(val_evpi),
                                       :evpi_defence_frame => Float64(val_evpi_defence),
                                       :evppi_gp_accuracy_defence => Float64(val_evppi_gp),
                                       :evppi_pathogen_defence =>
                                           Float64(val_evppi_pathogen),
                                       :evppi_guild_tradeoff => Float64(val_evppi_tradeoff),
                                       :evsi_gp_validation => Float64(val_evsi_gp_defence),
                                       :enbs_gp_validation => Float64(val_enbs_gp_defence),
                                       :evsi_psf_bioassay => Float64(val_evsi_psf_defence),
                                       :enbs_psf_bioassay => Float64(val_enbs_psf_defence),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    stages = (scenario=sc,
              dynamics=dynamics_stage,
              biodiversity=biodiversity_stage,
              genetics_pva=genetics_pva_stage,
              governance=governance_stage,
              decision=decision_stage)

    return CaseStudyResult(spec,
                           DecisionAnalysis.first_choice(res_eu),
                           metrics,
                           stages,
                           voi_summary)
end
