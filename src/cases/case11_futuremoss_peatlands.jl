# ============================================================================
# Case Study 11 — ARIA FutureMoss UK Peatland Sphagnum Restoration Under
#                 Warming & Drought
# ============================================================================

const _CASE11_CITATIONS = String["Artz2019a",
                                 "Artz2019b",
                                 "Bengtsson2016",
                                 "Bengtsson2020",
                                 "Bengtsson2021",
                                 "Bragazza2008",
                                 "Caporn2018",
                                 "Clymo1984",
                                 "Dieleman2015",
                                 "Evans2021",
                                 "FennerFreeman2011",
                                 "Freeman2001",
                                 "GallegoSala2010",
                                 "GallegoSala2013",
                                 "Gaudig2018",
                                 "Hajek2014",
                                 "HajekBeckett2008",
                                 "Keane2025a",
                                 "Keane2025b",
                                 "Lees2019",
                                 "Mannisto2024",
                                 "RydinJeglum2013",
                                 "Sundberg2002",
                                 "Turetsky2025"]

"""
    futuremoss_peatlands_spec() -> CaseStudySpec

Return the literature-provenanced specification for Case Study 11: ARIA TA1 FutureMoss
*Sphagnum* peatland restoration across UK blanket bogs and lowland raised mires under
projected climate warming and summer drought.

Every parameter and explicit knowledge gap carries verified BibTeX provenance keys checked
by `verify_provenance`. In particular, `:within_species_drought_h2` documents the critical
empirical gap identified by `Turetsky2025`: published *Sphagnum* drought-tolerance assays
compare species rather than populations within a species, directly bounding the Value of
Information of UK-wide phenotyping and genomic/VOC triage markers.
"""
function futuremoss_peatlands_spec()::CaseStudySpec
    params = LiteratureParameter[LiteratureParameter(:catotelm_input_rate_pc,
                                                     "Organic matter input passing from acrotelm base into catotelm (p_c)",
                                                     50.0,
                                                     20.0,
                                                     100.0,
                                                     "g m^-2 yr^-1",
                                                     :empirical,
                                                     ["Clymo1984", "RydinJeglum2013"],
                                                     "Temperate/boreal raised & blanket bogs",
                                                     "Approximately 90% of surface NPP decays in the aerobic acrotelm (10-50 cm deep); ~50 g m^-2 yr^-1 enters the anaerobic catotelm (Clymo1984)."),
                                 LiteratureParameter(:catotelm_decay_alpha_c,
                                                     "Anaerobic catotelm proportional decay rate (alpha_c)",
                                                     1.0e-4,
                                                     0.5e-4,
                                                     2.5e-4,
                                                     "yr^-1",
                                                     :empirical,
                                                     ["Clymo1984", "RydinJeglum2013"],
                                                     "Boreal/temperate peat bog cores",
                                                     "Classic Clymo bog-limit constant (~1e-4 yr^-1), bounding asymptotic bog depth to ~5-10 m where cumulative catotelm decay balances p_c."),
                                 LiteratureParameter(:wtd_ghg_slope_per_10cm,
                                                     "Net GHG warming reduction per 10 cm rise in effective water table depth (WTD_e)",
                                                     3.0,
                                                     2.5,
                                                     4.5,
                                                     "t CO2e ha^-1 yr^-1 (10cm)^-1",
                                                     :meta_analysis,
                                                     ["Evans2021"],
                                                     "UK & temperate/boreal managed peatlands (eddy-covariance synthesis)",
                                                     "Every 10 cm reduction in WTD_e cuts net CO2+CH4 warming impact (GWP100) by at least 3 t CO2e ha^-1 yr^-1 down to ~30 cm WTD; overrides other management variables."),
                                 LiteratureParameter(:wtd_net_cooling_optimum,
                                                     "Effective water table depth below surface maximising net GHG cooling",
                                                     10.0,
                                                     5.0,
                                                     15.0,
                                                     "cm",
                                                     :meta_analysis,
                                                     ["Evans2021"],
                                                     "UK & managed peatlands",
                                                     "Raising water tables continues to deliver net climate cooling until WTD_e is within ~10 cm of the peat surface, balancing reduced CO2 oxidation against rising CH4 flux."),
                                 LiteratureParameter(:uk_peatland_emissions_baseline,
                                                     "Annual GHG emissions from degraded UK peatlands",
                                                     20.0,
                                                     18.0,
                                                     23.0,
                                                     "Mt CO2e yr^-1",
                                                     :meta_analysis,
                                                     ["Artz2019a", "Evans2021"],
                                                     "UK national peatland inventory (England, Scotland, Wales, NI)",
                                                     "Degraded UK peatlands act as a net GHG source exceeding 20 Mt CO2e yr^-1 (Artz2019a)."),
                                 LiteratureParameter(:gb_blanket_bioclimate_loss,
                                                     "Projected contraction of Great Britain blanket-peat bioclimatic envelope (2071-2100 high emissions)",
                                                     0.84,
                                                     0.45,
                                                     0.84,
                                                     "fraction",
                                                     :empirical,
                                                     ["GallegoSala2010", "GallegoSala2013"],
                                                     "Great Britain blanket peatland bioclimatic envelope model",
                                                     "~84% shrinkage under UKCIP02 high-emissions scenario relative to 1961-1990 baseline (GallegoSala2010), consistent with global blanket-peat endangerment (GallegoSala2013)."),
                                 LiteratureParameter(:sphagnum_moisture_threshold_palustre,
                                                     "Critical biomass water-to-dry-mass threshold for photosynthetic recovery (S. palustre vs S. squarrosum)",
                                                     12.0,
                                                     10.0,
                                                     18.0,
                                                     "g H2O g^-1 dry_mass",
                                                     :empirical,
                                                     ["Keane2025b", "Keane2025a",
                                                      "Lees2019", "Mannisto2024"],
                                                     "UK Sphagnum drought-recovery experiments",
                                                     "Below 12 g g^-1 (S. palustre) and 18 g g^-1 (S. squarrosum), irreversible photosynthetic damage occurred (Keane2025b); spectral reflectance (Lees2019) and biogenic VOC shifts (Mannisto2024) track drought stress."),
                                 LiteratureParameter(:sphagnum_cellwall_elasticity,
                                                     "Bulk cell-wall elastic modulus epsilon (hummock vs hollow species)",
                                                     355.0,
                                                     193.0,
                                                     355.0,
                                                     "MPa",
                                                     :empirical,
                                                     ["HajekBeckett2008", "Hajek2014",
                                                      "Bengtsson2020"],
                                                     "Sphagnum fuscum / S. magellanicum (hummock) vs wet-habitat species",
                                                     "Hummock species have stiffer cell walls (~355 MPa vs ~193 MPa in wet-habitat species), trigger earlier turgor loss, and recover more completely from -20 to -40 MPa desiccation (HajekBeckett2008; Hajek2014)."),
                                 LiteratureParameter(:plug_establishment_survival,
                                                     "Short-term field survival of micropropagated Sphagnum plugs on UK degraded bogs",
                                                     0.99,
                                                     0.80,
                                                     0.99,
                                                     "probability",
                                                     :empirical,
                                                     ["Caporn2018", "Gaudig2018"],
                                                     "UK degraded upland blanket bog & lowland cut-over raised bog trials",
                                                     "Mixed-species micropropagated plugs achieved ~99% establishment survival vs 0-12% for beads on bare/stabilised peat; Sphagnum gel reached 95% cover in 2 yr on lowland cut-over peat (Caporn2018)."),
                                 LiteratureParameter(:within_species_drought_h2,
                                                     "Within-species narrow-sense heritability (h^2) and between-population genetic variance of drought tolerance across UK/Ireland Sphagnum populations",
                                                     0.25,
                                                     0.02,
                                                     0.60,
                                                     "dimensionless",
                                                     :knowledge_gap,
                                                     ["Turetsky2025", "Keane2025a",
                                                      "Bengtsson2016", "Bengtsson2021"],
                                                     "UK/Ireland intraspecific Sphagnum populations (unmeasured)",
                                                     "Published Sphagnum drought literature compares species (HajekBeckett2008; Bengtsson2016; Bengtsson2020; Keane2025a; Keane2025b), NOT populations within a species. Turetsky2025 flags natural intraspecific variance and lack of controlled crosses as major gaps. Scoping prior interval only."),
                                 LiteratureParameter(:plug_longterm_drought_survival,
                                                     "Multi-year field establishment & persistence of restoration plugs under recurrent future severe heatwaves/droughts",
                                                     0.55,
                                                     0.15,
                                                     0.90,
                                                     "probability",
                                                     :knowledge_gap,
                                                     ["Caporn2018", "Bragazza2008",
                                                      "Dieleman2015", "FennerFreeman2011",
                                                      "Freeman2001"],
                                                     "Restored UK blanket bogs under 2030-2050 climate stress (unmeasured)",
                                                     "Caporn2018 measured short-term establishment under contemporary UK weather, whereas extreme heatwaves cause threshold Sphagnum die-off (Bragazza2008), enzymic-latch carbon release (Freeman2001; FennerFreeman2011), and shrub shifts (Dieleman2015). Scoping prior interval only."),
                                 LiteratureParameter(:sporophyte_crossing_feasibility_drying,
                                                     "Feasibility of completing controlled Sphagnum sexual crosses (sporophyte maturation & spore viability) under drying summers",
                                                     0.28,
                                                     0.05,
                                                     0.65,
                                                     "probability",
                                                     :knowledge_gap,
                                                     ["Sundberg2002", "Turetsky2025"],
                                                     "Sphagnum breeding/crossing programme under drying climates (unmeasured)",
                                                     "Sporophyte maturation depends critically on summer moisture and aborts in drought (Sundberg2002); routine controlled crosses are not yet established for Sphagnum (Turetsky2025). Scoping prior interval only."),
                                 LiteratureParameter(:mutagenesis_conservation_acceptability,
                                                     "Stakeholder & statutory conservation acceptability of mutagenised vs wild-selected Sphagnum plugs on protected UK peatlands (SSSIs/SACs)",
                                                     0.40,
                                                     0.10,
                                                     0.85,
                                                     "probability",
                                                     :knowledge_gap,
                                                     ["Turetsky2025", "Artz2019a",
                                                      "Artz2019b"],
                                                     "UK peatland conservation governance (NatureScot, Natural England, landowners)",
                                                     "Mutagenesis bypasses low standing variance and sporophyte bottlenecks but incurs mutational load and untested ethical/regulatory scrutiny on designated UK peatland habitats. Scoping prior interval only.")]

    gaps = KnowledgeGap[KnowledgeGap(:sphagnum_intraspecific_h2,
                                     :within_species_drought_h2,
                                     "Virtually all published Sphagnum drought-tolerance data compare between species (hummock vs hollow), leaving within-species genetic variance and narrow-sense heritability (h^2) across UK/Ireland populations unmeasured (Turetsky2025; Keane2025a; Bengtsson2016).",
                                     "Between-population spread bounds the maximum Value of Information of population phenotyping and genomic/VOC triage markers; if intraspecific variance is narrow, selecting donor populations yields negligible gain over mixed local stock.",
                                     "Latent within-species h^2 spread parameter modulating response to wild selection in EcoEvoMovingOptimumModel and 8-state DecisionProblem; EVPI/EVPPI/EVSI on UK common-garden screening.",
                                     "Reciprocal-transplant and controlled wet-drought-rewet common-garden trial across >= 20 UK/Ireland populations per focal species (S. capillifolium, S. papillosum, S. medium) paired with RAD-seq/WGS relatedness estimation.",
                                     :high),
                        KnowledgeGap(:sphagnum_drying_plug_viability,
                                     :plug_longterm_drought_survival,
                                     "Long-term field establishment of micropropagated plugs (Caporn2018) and natural sporophyte maturation (Sundberg2002) under projected UK summer heatwaves and drawdown regimes are unquantified (Bragazza2008; Dieleman2015).",
                                     "Plug failure during early drought years leaves bare peat vulnerable to oxidation, enzymic-latch carbon release (Freeman2001; FennerFreeman2011), erosion, and irreversible vascular shrub encroachment.",
                                     "Bistable carpet-moisture drying potential landscape with Kramers escape time, critical slowing down EWS, and drought-regime payoffs across moderate vs severe warming.",
                                     "Multi-site rainfall-exclusion (rainout shelter) field trials on restored UK blanket bogs monitoring plug survival, capillary water content, VOC/spectral early-warning markers (Lees2019; Mannisto2024), and carbon fluxes over >= 5 yr.",
                                     :high),
                        KnowledgeGap(:sphagnum_controlled_cross_bottleneck,
                                     :sporophyte_crossing_feasibility_drying,
                                     "Controlled Sphagnum sexual crossing protocols remain unestablished (Turetsky2025) and summer drought aborts field sporophyte maturation (Sundberg2002), creating a climate-coupled feasibility bottleneck.",
                                     "If drying climate disables sexual breeding cycles, breeding-based improvement stalls unless axenic indoor crossing succeeds or the programme pivots to wild selection or mutagenesis.",
                                     "Climate-coupled crossing success probability gating assisted_crossing payoffs under moderate vs severe drying states.",
                                     "Controlled-environment axenic gametangia-induction and spore-viability trials across moisture/photoperiod regimes for priority UK bog-forming Sphagnum species.",
                                     :high),
                        KnowledgeGap(:sphagnum_mutagenesis_governance,
                                     :mutagenesis_conservation_acceptability,
                                     "Regulatory, ethical, and land-manager acceptability of deploying chemically/radiation-mutagenised Sphagnum lineages onto designated UK peatlands (SSSIs, SACs, National Parks) is unassessed.",
                                     "Even when mutagenesis dominates biologically (low h^2 + failed crossing), governance rejection or statutory opposition can block deployment, leaving hydrological rewetting + wild selection as the robust optimum.",
                                     "Explicit restricted vs accepted statutory governance state in 8-state DecisionProblem and credal robust_evpi analysis.",
                                     "Structured TA5 stakeholder dialogue and regulatory scoping with NatureScot, Natural England, IUCN UK Peatland Programme, and upland estates comparing wild-selected, bred, and mutagenised plug options.",
                                     :medium)]

    return CaseStudySpec(:futuremoss_peatlands,
                         "11_futuremoss_peatland_restoration",
                         "ARIA FutureMoss UK Peatland Sphagnum Restoration Under Warming & Drought",
                         "UK blanket bogs and lowland raised mires (Sphagnum spp. keystone peat-formers)",
                         "UK upland blanket bogs & lowland mires (Flow Country, Pennines, Wales, Somerset/Lancashire)",
                         String["ARIA TA1 FutureMoss — Future-proofing peat moss for a changing climate (Parker & Hancock, James Hutton Institute; Bischoff, UHI; Langford, UKCEH)"],
                         [:EcologicalDistributionModels,
                          :EcosystemEnergetics,
                          :DynamicalResilience,
                          :EffectivePopulationSize,
                          :ConservationPlanning,
                          :DecisionAnalysis],
                         [:CategoricalEcology],
                         params,
                         gaps,
                         copy(_CASE11_CITATIONS),
                         "Evaluate whether hydrological rewetting alone, wild-selected drought-tolerant Sphagnum plugs, assisted sexual crossing, or mutagenesis maximises long-term UK peatland carbon retention and carpet persistence under warming, drying thresholds, and the unmeasured within-species drought-tolerance variance gap.")
end

_register_case_study!(:futuremoss_peatlands, futuremoss_peatlands_spec)

# Internal helper: Evans et al. (2021) net GHG emission (t CO2e ha^-1 yr^-1; positive = net source)
# as a function of effective water table depth WTD_e (cm below surface) and Sphagnum carpet integrity
function _case11_net_ghg_flux(wtd_cm::Float64,
                              carpet_cover::Float64;
                              slope_per_10cm::Float64=3.0,
                              wtd_opt_cm::Float64=10.0)
    # CO2 oxidation increases linearly with WTD drawdown (Evans2021: >=3 t CO2e/ha/yr per 10 cm)
    # plus modest enzymic-latch acceleration beyond 30 cm WTD when peat aerates (FennerFreeman2011)
    co2_term = slope_per_10cm * ((wtd_cm - wtd_opt_cm) / 10.0)
    latch_extra = wtd_cm > 30.0 ? 0.08 * (wtd_cm - 30.0) * (1.15 - 0.5 * carpet_cover) : 0.0
    # Methane rises when water table is flooded shallower than ~10 cm (Evans2021)
    ch4_penalty = wtd_cm < wtd_opt_cm ? 0.35 * (wtd_opt_cm - wtd_cm) : 0.0
    # Intact Sphagnum carpet drives net C uptake (~ -2.2 t CO2e ha^-1 yr^-1 at WTD = 10 cm)
    sink_offset = -2.2 * clamp(carpet_cover, 0.0, 1.0)
    return sink_offset + max(0.0, co2_term) + latch_extra + ch4_penalty
end

# Internal helper: bistable Sphagnum carpet-moisture dynamics f(M; D, Km)
# M in [0, 1] maps to water content ~ 4 + 18*M g H2O / g DM (M=0.44 -> 12 g/g threshold; Keane2025b)
function _case11_carpet_rhs(M::Real, D::Real, Km::Real)
    m = max(zero(M), M)
    return 1.60 * m * (1.0 - m) * (m * m / (Km * Km + m * m)) -
           0.24 * (1.0 + D) * m + 0.012
end

"""
    futuremoss_peatlands_scenario(; warming_degC=3.5,
                                    within_species_h2_spread=1.0,
                                    carbon_price_gbp_tco2=80.0,
                                    rewetted_wtd_cm=10.0,
                                    degraded_wtd_cm=45.0,
                                    drought_stress_index=0.35,
                                    conservation_budget=360.0,
                                    phenotyping_cost=0.04) -> NamedTuple

Construct a typed, literature-grounded parameter scenario for Case Study 11 combining UK
blanket-bog bioclimatic warming, Clymo/Evans peat carbon fluxes, bistable *Sphagnum*
drying thresholds, within-species heritability spread (`within_species_h2_spread ∈ [0, 1]`),
and UK peatland triage budget.

Setting `within_species_h2_spread` near `0.0` compresses the unmeasured within-species
heritability interval `[0.02, 0.60]` around its midpoint, directly illustrating how
intraspecific variance bounds the Value of Information of population phenotyping.
"""
function futuremoss_peatlands_scenario(;
                                       warming_degC::Real=3.5,
                                       within_species_h2_spread::Real=1.0,
                                       carbon_price_gbp_tco2::Real=80.0,
                                       rewetted_wtd_cm::Real=10.0,
                                       degraded_wtd_cm::Real=45.0,
                                       drought_stress_index::Real=0.35,
                                       conservation_budget::Real=360.0,
                                       phenotyping_cost::Real=0.04)
    warming_degC >= 0.0 ||
        throw(ArgumentError("warming_degC must be nonnegative, got $warming_degC"))
    0.0 <= within_species_h2_spread <= 1.0 ||
        throw(ArgumentError("within_species_h2_spread must lie in [0, 1], got $within_species_h2_spread"))
    carbon_price_gbp_tco2 > 0.0 ||
        throw(ArgumentError("carbon_price_gbp_tco2 must be positive, got $carbon_price_gbp_tco2"))
    0.0 <= rewetted_wtd_cm <= 80.0 ||
        throw(ArgumentError("rewetted_wtd_cm must lie in [0, 80], got $rewetted_wtd_cm"))
    0.0 <= degraded_wtd_cm <= 120.0 ||
        throw(ArgumentError("degraded_wtd_cm must lie in [0, 120], got $degraded_wtd_cm"))
    0.0 <= drought_stress_index <= 1.5 ||
        throw(ArgumentError("drought_stress_index must lie in [0, 1.5], got $drought_stress_index"))
    conservation_budget > 0.0 ||
        throw(ArgumentError("conservation_budget must be positive, got $conservation_budget"))
    phenotyping_cost >= 0.0 ||
        throw(ArgumentError("phenotyping_cost must be nonnegative, got $phenotyping_cost"))

    spec = futuremoss_peatlands_spec()
    h2_mid = parameter_value(spec, :within_species_drought_h2)
    h2_lo_full, h2_hi_full = parameter_interval(spec, :within_species_drought_h2)
    h2_low = h2_mid - within_species_h2_spread * (h2_mid - h2_lo_full)
    h2_high = h2_mid + within_species_h2_spread * (h2_hi_full - h2_mid)

    return (spec=spec,
            warming_degC=Float64(warming_degC),
            within_species_h2_spread=Float64(within_species_h2_spread),
            h2_mid=h2_mid,
            h2_low=h2_low,
            h2_high=h2_high,
            catotelm_pc=parameter_value(spec, :catotelm_input_rate_pc),
            catotelm_alpha_c=parameter_value(spec, :catotelm_decay_alpha_c),
            wtd_ghg_slope=parameter_value(spec, :wtd_ghg_slope_per_10cm),
            wtd_opt_cm=parameter_value(spec, :wtd_net_cooling_optimum),
            moisture_threshold_gg=parameter_value(spec,
                                                  :sphagnum_moisture_threshold_palustre),
            cellwall_elasticity_mpa=parameter_value(spec, :sphagnum_cellwall_elasticity),
            plug_short_survival=parameter_value(spec, :plug_establishment_survival),
            crossing_feasibility_drying=parameter_value(spec,
                                                        :sporophyte_crossing_feasibility_drying),
            mutagenesis_acceptability=parameter_value(spec,
                                                      :mutagenesis_conservation_acceptability),
            carbon_price_gbp_tco2=Float64(carbon_price_gbp_tco2),
            rewetted_wtd_cm=Float64(rewetted_wtd_cm),
            degraded_wtd_cm=Float64(degraded_wtd_cm),
            drought_stress_index=Float64(drought_stress_index),
            conservation_budget=Float64(conservation_budget),
            phenotyping_cost=Float64(phenotyping_cost))
end

"""
    run_futuremoss_peatlands(; seed=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 11 multi-package workflow for ARIA FutureMoss UK peatland
*Sphagnum* restoration across six coupled stages:

1. **Blanket-bog bioclimatic envelope (`EcologicalDistributionModels`)**: logistic-quadratic
   presence-absence SDM over a UK climatic gradient comparing baseline vs warming via
   `range_metrics` (AOO contraction approaching Gallego-Sala et al. 2010) and `mess_surface`
   extrapolation novelty.
2. **Peatland carbon energetics & natural capital (`EcosystemEnergetics`)**: Clymo (1984)
   acrotelm-catotelm carbon limit, Evans et al. (2021) water-table-depth GHG response,
   4-compartment peat `FlowNetwork` ENA metrics, and 50-year `natural_capital_npv` comparing
   `ConstantDiscountSchedule` vs `WeitzmanSchedule` declining discounting.
3. **Peatland drying tipping point & EWS (`DynamicalResilience`)**: bistable *Sphagnum*
   carpet-moisture dynamics around the `12 g H2O / g DM` photosynthetic damage threshold,
   evaluating `fixed_point`, `potential_1d` barrier depth, `kramers_escape_time`, and
   critical slowing down `early_warning` along a drying ramp.
4. **Within-species genetic variance & eco-evolutionary tracking (`EffectivePopulationSize`)**:
   `EcoEvoMovingOptimumModel` comparing `critical_speed` and `simulate_eco_evo` under low vs
   high intraspecific heritability (`within_species_drought_h2`) plus plug-bank `bottleneck_ne`.
5. **Spatial UK peatland triage (`ConservationPlanning`)**: 12-unit UK blanket-bog & lowland
   mire portfolio across wet/marginal/degraded sites solved with `HiGHS.Optimizer` under
   `MinShortfallObjective`, `RobustMinShortfallObjective`, `CVaRPortfolioObjective`, and
   `ferrier_irreplaceability`.
6. **Breeding-route portfolio & phenotyping VOI (`DecisionAnalysis`)**: 5-action x 8-state
   analysis across `MaxExpectedUtility`, `MinimaxRegret`, `GammaMaximin`, `evpi`, `evppi`
   (within-species ``h^2``, climate drying / sporophyte window, statutory governance), and
   `evsi`/`enbs` quantifying how unmeasured intraspecific drought variance bounds phenotyping
   Value of Information (`Turetsky2025`).

All stochastic steps use deterministic seeded `Xoshiro(seed)` RNGs.
"""
function run_futuremoss_peatlands(; seed::Integer=2026, kwargs...)::CaseStudyResult
    sc = futuremoss_peatlands_scenario(; kwargs...)
    spec = sc.spec
    rng = Random.Xoshiro(UInt64(seed))

    # ------------------------------------------------------------------------
    # Stage 1: EcologicalDistributionModels — UK blanket-bog bioclimatic shift
    # ------------------------------------------------------------------------
    xs = collect(range(1.0, 12.0; length=12))  # West (oceanic) -> East (continental)
    ys = collect(range(1.0, 16.0; length=16))  # South (England) -> North (Flow Country)
    ny, nx = length(ys), length(xs)

    temp_base = Matrix{Float64}(undef, ny, nx)
    precip_base = Matrix{Float64}(undef, ny, nx)
    moisture_base = Matrix{Float64}(undef, ny, nx)
    for j in 1:nx, i in 1:ny
        lat_frac = (ys[i] - ys[1]) / (ys[end] - ys[1])
        lon_frac = (xs[j] - xs[1]) / (xs[end] - xs[1])
        # Cool/wet oceanic NW highlands vs warmer/drier SE lowlands
        upland_ridge = 1.4 * exp(-((lon_frac - 0.35) / 0.28)^2) * (0.35 + 0.65 * lat_frac)
        temp_base[i, j] = 16.4 - 4.4 * lat_frac + 1.1 * lon_frac - 0.85 * upland_ridge
        precip_base[i, j] = 680.0 + 620.0 * (1.0 - lon_frac) + 460.0 * lat_frac +
                            380.0 * upland_ridge
        pet = max(250.0, 460.0 + 36.0 * (temp_base[i, j] - 10.0))
        moisture_base[i, j] = precip_base[i, j] / pet
    end

    grid_base = EcologicalDistributionModels.EnvironmentalGrid(xs,
                                                               ys,
                                                               (summer_temp=temp_base,
                                                                precip_mm=precip_base,
                                                                moisture_index=moisture_base);
                                                               crs="UK_synthetic_bioclimate")

    # Warming projection (e.g. 2071-2100 high emissions; GallegoSala2010)
    temp_warm = temp_base .+ sc.warming_degC
    precip_warm = precip_base .* max(0.60, 1.0 - 0.04 * sc.warming_degC)
    moisture_warm = similar(moisture_base)
    for j in 1:nx, i in 1:ny
        pet_w = max(250.0, 460.0 + 36.0 * (temp_warm[i, j] - 10.0))
        moisture_warm[i, j] = precip_warm[i, j] / pet_w
    end
    grid_warm = EcologicalDistributionModels.EnvironmentalGrid(xs,
                                                               ys,
                                                               (summer_temp=temp_warm,
                                                                precip_mm=precip_warm,
                                                                moisture_index=moisture_warm);
                                                               crs="UK_synthetic_bioclimate")

    # Generate seeded presence-absence training observations matching blanket-bog envelope
    # (cool summers < 14.5 degC, high moisture index > 2.2; GallegoSala2010)
    n_obs = ny * nx
    coords = Matrix{Float64}(undef, n_obs, 2)
    covs = Matrix{Float64}(undef, n_obs, 3)
    y_pa = Vector{Float64}(undef, n_obs)
    idx = 0
    for j in 1:nx, i in 1:ny
        idx += 1
        coords[idx, 1] = xs[j]
        coords[idx, 2] = ys[i]
        t_ij = temp_base[i, j]
        p_ij = precip_base[i, j]
        m_ij = moisture_base[i, j]
        covs[idx, 1] = t_ij
        covs[idx, 2] = p_ij
        covs[idx, 3] = m_ij
        eta = -1.8 * (t_ij - 13.6) + 2.8 * (m_ij - 2.35) + 0.0025 * (p_ij - 1250.0)
        p_occ = 1.0 / (1.0 + exp(-eta))
        y_pa[idx] = rand(rng) < p_occ ? 1.0 : 0.0
    end

    pa_data = EcologicalDistributionModels.OccurrenceDataset(:presence_absence,
                                                             coords,
                                                             covs;
                                                             response=y_pa,
                                                             covariate_names=[:summer_temp,
                                                                              :precip_mm,
                                                                              :moisture_index])
    sdm_fit = EcologicalDistributionModels.fit_pa_sdm(pa_data;
                                                      link=:logit,
                                                      classes=[:linear, :quadratic],
                                                      lambda=0.05)
    pred_base = EcologicalDistributionModels.spatial_predict(sdm_fit,
                                                             grid_base;
                                                             type=:response)
    pred_warm = EcologicalDistributionModels.spatial_predict(sdm_fit,
                                                             grid_warm;
                                                             type=:response)
    rm = EcologicalDistributionModels.range_metrics(pred_base, pred_warm; threshold=0.5)
    mess = EcologicalDistributionModels.mess_surface(grid_base, grid_warm)

    bioclimate_stage = (aoo_baseline=rm.current.aoo,
                        aoo_warming=rm.future.aoo,
                        aoo_ratio=rm.aoo_ratio,
                        bioclimate_loss_fraction=1.0 - rm.aoo_ratio,
                        centroid_shift_distance=rm.centroid_shift_distance,
                        niche_overlap_D=rm.overlap.D,
                        mess_fraction_novel=mess.fraction_novel,
                        mean_suitability_baseline=mean(pred_base.values),
                        mean_suitability_warming=mean(pred_warm.values))

    # ------------------------------------------------------------------------
    # Stage 2: EcosystemEnergetics — Clymo + Evans GHG & Natural Capital NPV
    # ------------------------------------------------------------------------
    # Clymo (1984) asymptotic dry-mass peat limit: M_inf = p_c / alpha_c (kg m^-2)
    clymo_asymptotic_mass_kg_m2 = (sc.catotelm_pc / sc.catotelm_alpha_c) / 1000.0
    # 1000-yr cumulative catotelm peat mass: (p_c / alpha_c) * (1 - exp(-alpha_c * 1000))
    clymo_1000yr_mass_kg_m2 = clymo_asymptotic_mass_kg_m2 *
                              (1.0 - exp(-sc.catotelm_alpha_c * 1000.0))

    ghg_degraded = _case11_net_ghg_flux(sc.degraded_wtd_cm,
                                        0.15;
                                        slope_per_10cm=sc.wtd_ghg_slope,
                                        wtd_opt_cm=sc.wtd_opt_cm)
    ghg_rewetted_native = _case11_net_ghg_flux(sc.rewetted_wtd_cm,
                                               0.72;
                                               slope_per_10cm=sc.wtd_ghg_slope,
                                               wtd_opt_cm=sc.wtd_opt_cm)
    ghg_futuremoss = _case11_net_ghg_flux(sc.rewetted_wtd_cm,
                                          0.92;
                                          slope_per_10cm=sc.wtd_ghg_slope,
                                          wtd_opt_cm=sc.wtd_opt_cm)

    # 4-compartment peatland carbon FlowNetwork (g C m^-2 yr^-1):
    # [:sphagnum_carpet, :vascular_shrubs, :acrotelm_peat, :catotelm_peat]
    comp_names = [:sphagnum_carpet, :vascular_shrubs, :acrotelm_peat, :catotelm_peat]
    living_flags = [true, true, false, false]

    # Degraded drained bog: shrub dominance, rapid aerobic acrotelm decay, negligible catotelm input
    F_deg = [0.0 0.0 20.0 0.0;
             0.0 0.0 110.0 0.0;
             0.0 0.0 0.0 6.0;
             0.0 0.0 15.0 0.0]
    net_degraded = EcosystemEnergetics.FlowNetwork(F_deg,
                                                   [28.0, 145.0, 0.0, 0.0],
                                                   [0.0, 0.0, 22.0, 2.0],
                                                   [8.0, 35.0, 138.0, 8.0];
                                                   names=comp_names,
                                                   living=living_flags)
    # Rewetted Sphagnum bog: strong moss NPP, Clymo p_c ~ 50 g m^-2 yr^-1 (~25 g C) into catotelm
    F_rewet = [0.0 0.0 185.0 0.0;
               0.0 0.0 35.0 0.0;
               0.0 0.0 0.0 28.0;
               0.0 0.0 2.0 0.0]
    net_rewetted = EcosystemEnergetics.FlowNetwork(F_rewet,
                                                   [210.0, 45.0, 0.0, 0.0],
                                                   [0.0, 0.0, 12.0, 24.0],
                                                   [25.0, 10.0, 182.0, 2.0];
                                                   names=comp_names,
                                                   living=living_flags)
    ena_degraded = EcosystemEnergetics.ena_metrics(net_degraded)
    ena_rewetted = EcosystemEnergetics.ena_metrics(net_rewetted)

    # 50-year EcosystemServiceAccount per hectare (GBP ha^-1 yr^-1)
    times_50 = collect(0.0:1.0:50.0)
    # Avoided emissions benefit relative to degraded baseline + DOC water filtration + flood attenuation
    carbon_deg = fill(-ghg_degraded * sc.carbon_price_gbp_tco2, length(times_50))
    carbon_rewet = [-(ghg_degraded +
                      (ghg_rewetted_native - ghg_degraded) * (1.0 - exp(-t / 6.0))) *
                    sc.carbon_price_gbp_tco2 for t in times_50]
    carbon_fm = [-(ghg_degraded + (ghg_futuremoss - ghg_degraded) * (1.0 - exp(-t / 4.5))) *
                 sc.carbon_price_gbp_tco2 for t in times_50]
    # Co-benefits (drinking-water DOC reduction & upland flood storage; GBP ha^-1 yr^-1)
    hydro_deg = fill(45.0, length(times_50))
    hydro_rewet = [45.0 + 185.0 * (1.0 - exp(-t / 5.0)) for t in times_50]
    hydro_fm = [45.0 + 230.0 * (1.0 - exp(-t / 4.0)) for t in times_50]

    acct_degraded = EcosystemEnergetics.EcosystemServiceAccount([EcosystemEnergetics.EcosystemServiceFlow(:net_carbon_value,
                                                                                                          :regulating,
                                                                                                          times_50,
                                                                                                          carbon_deg;
                                                                                                          unit="GBP/ha/yr"),
                                                                 EcosystemEnergetics.EcosystemServiceFlow(:water_flood_regulation,
                                                                                                          :regulating,
                                                                                                          times_50,
                                                                                                          hydro_deg;
                                                                                                          unit="GBP/ha/yr")];
                                                                name=:degraded_bog)
    acct_rewetted = EcosystemEnergetics.EcosystemServiceAccount([EcosystemEnergetics.EcosystemServiceFlow(:net_carbon_value,
                                                                                                          :regulating,
                                                                                                          times_50,
                                                                                                          carbon_rewet;
                                                                                                          unit="GBP/ha/yr"),
                                                                 EcosystemEnergetics.EcosystemServiceFlow(:water_flood_regulation,
                                                                                                          :regulating,
                                                                                                          times_50,
                                                                                                          hydro_rewet;
                                                                                                          unit="GBP/ha/yr")];
                                                                name=:rewetted_native_bog)
    acct_futuremoss = EcosystemEnergetics.EcosystemServiceAccount([EcosystemEnergetics.EcosystemServiceFlow(:net_carbon_value,
                                                                                                            :regulating,
                                                                                                            times_50,
                                                                                                            carbon_fm;
                                                                                                            unit="GBP/ha/yr"),
                                                                   EcosystemEnergetics.EcosystemServiceFlow(:water_flood_regulation,
                                                                                                            :regulating,
                                                                                                            times_50,
                                                                                                            hydro_fm;
                                                                                                            unit="GBP/ha/yr")];
                                                                  name=:futuremoss_bog)

    sched_const = EcosystemEnergetics.ConstantDiscountSchedule(0.035; name=:uk_green_book)
    sched_weitz = EcosystemEnergetics.WeitzmanSchedule([0.01, 0.035, 0.06],
                                                       [0.45, 0.35, 0.20];
                                                       name=:weitzman_declining)

    npv_deg_const = EcosystemEnergetics.natural_capital_npv(acct_degraded, sched_const)
    npv_rewet_const = EcosystemEnergetics.natural_capital_npv(acct_rewetted, sched_const)
    npv_fm_const = EcosystemEnergetics.natural_capital_npv(acct_futuremoss, sched_const)
    npv_fm_weitz = EcosystemEnergetics.natural_capital_npv(acct_futuremoss, sched_weitz)

    energetics_stage = (clymo_asymptotic_mass_kg_m2=clymo_asymptotic_mass_kg_m2,
                        clymo_1000yr_mass_kg_m2=clymo_1000yr_mass_kg_m2,
                        ghg_degraded_tco2e_ha_yr=ghg_degraded,
                        ghg_rewetted_tco2e_ha_yr=ghg_rewetted_native,
                        ghg_futuremoss_tco2e_ha_yr=ghg_futuremoss,
                        ena_throughflow_degraded=ena_degraded.total_throughflow,
                        ena_throughflow_rewetted=ena_rewetted.total_throughflow,
                        ena_ascendency_rewetted=ena_rewetted.ascendency,
                        ena_fci_rewetted=ena_rewetted.finn_cycling_index,
                        npv_degraded_const_gbp_ha=npv_deg_const.total_npv,
                        npv_rewetted_const_gbp_ha=npv_rewet_const.total_npv,
                        npv_futuremoss_const_gbp_ha=npv_fm_const.total_npv,
                        npv_futuremoss_weitzman_gbp_ha=npv_fm_weitz.total_npv)

    # ------------------------------------------------------------------------
    # Stage 3: DynamicalResilience — Peatland drying tipping point & EWS
    # ------------------------------------------------------------------------
    km_native = 0.45      # standard carpet capillary retention threshold
    km_tolerant = 0.38    # higher cell-wall elasticity / water retention (HajekBeckett2008)
    D_curr = sc.drought_stress_index

    fp_native = DynamicalResilience.fixed_point(u -> [_case11_carpet_rhs(u[1], D_curr,
                                                                         km_native)],
                                                [0.78])
    fp_tolerant = DynamicalResilience.fixed_point(u -> [_case11_carpet_rhs(u[1], D_curr,
                                                                           km_tolerant)],
                                                  [0.82])
    jac_native = DynamicalResilience.map_jacobian(u -> [_case11_carpet_rhs(u[1], D_curr,
                                                                           km_native)],
                                                  fp_native.u)

    prob_native = DynamicalResilience.SciMLBase.ODEProblem((u, p, t) -> [_case11_carpet_rhs(u[1],
                                                                                            p[1],
                                                                                            p[2])],
                                                           [0.75],
                                                           (0.0, 50.0),
                                                           (D_curr, km_native))
    prob_tolerant = DynamicalResilience.SciMLBase.ODEProblem((u, p, t) -> [_case11_carpet_rhs(u[1],
                                                                                              p[1],
                                                                                              p[2])],
                                                             [0.80],
                                                             (0.0, 50.0),
                                                             (D_curr, km_tolerant))
    pot_native = DynamicalResilience.potential_1d(prob_native,
                                                  (0.0, 1.0);
                                                  n=400,
                                                  sigma=0.055)
    pot_tolerant = DynamicalResilience.potential_1d(prob_tolerant,
                                                    (0.0, 1.0);
                                                    n=400,
                                                    sigma=0.055)

    # Extract escape barrier from the high Sphagnum-carpet attractor toward degraded bare peat
    high_bar_native = filter(b -> b.direction === :left && b.attractor > 0.4,
                             pot_native.barriers)
    high_bar_tolerant = filter(b -> b.direction === :left && b.attractor > 0.4,
                               pot_tolerant.barriers)
    barrier_native = isempty(high_bar_native) ? 0.0 : high_bar_native[1].barrier
    barrier_tolerant = isempty(high_bar_tolerant) ? 0.0 : high_bar_tolerant[1].barrier
    kramers_native = isempty(high_bar_native) ? 0.0 : high_bar_native[1].kramers_time
    kramers_tolerant = isempty(high_bar_tolerant) ? 0.0 : high_bar_tolerant[1].kramers_time

    # Seeded Euler-Maruyama drying ramp approaching the fold bifurcation for EWS
    n_ews = 180
    dt_ews = 0.25
    t_ews = collect(1:n_ews)
    x_ews = Vector{Float64}(undef, n_ews)
    x_ews[1] = fp_native.u[1]
    for k in 2:n_ews
        D_k = 0.15 + 0.62 * ((k - 1) / (n_ews - 1))
        drift = _case11_carpet_rhs(x_ews[k - 1], D_k, km_native)
        x_ews[k] = clamp(x_ews[k - 1] + dt_ews * drift + 0.014 * sqrt(dt_ews) * randn(rng),
                         0.01,
                         0.99)
    end
    ews = DynamicalResilience.early_warning(x_ews;
                                            t=t_ews,
                                            window=0.40,
                                            detrend=:gaussian,
                                            bandwidth=0.12)

    tipping_stage = (high_attractor_native=fp_native.u[1],
                     high_attractor_tolerant=fp_tolerant.u[1],
                     jacobian_slope_native=jac_native.J[1, 1],
                     n_attractors_native=length(pot_native.attractors),
                     n_saddles_native=length(pot_native.saddles),
                     potential_barrier_native=barrier_native,
                     potential_barrier_tolerant=barrier_tolerant,
                     kramers_escape_native=kramers_native,
                     kramers_escape_tolerant=kramers_tolerant,
                     ews_tau_variance=ews.tau_variance,
                     ews_tau_ac1=ews.tau_ac1)

    # ------------------------------------------------------------------------
    # Stage 4: EffectivePopulationSize — Intraspecific h^2 & Climate Tracking
    # ------------------------------------------------------------------------
    # Map within-species h^2 into additive genetic variance V_A0 (phenotypic V_E = 0.50)
    ve_trait = 0.50
    va_low = ve_trait * sc.h2_low / max(1.0 - sc.h2_low, 0.05)
    va_high = ve_trait * sc.h2_high / max(1.0 - sc.h2_high, 0.05)
    # Mutagenesis creates de novo trait variance regardless of low standing h^2
    va_mut = va_low + 0.35
    c_drying = 0.035 * (sc.warming_degC / 3.5)

    eco_low = EffectivePopulationSize.EcoEvoMovingOptimumModel(;
                                                               r_max=0.28,
                                                               omega2=4.0,
                                                               V_E=ve_trait,
                                                               V_M=0.002,
                                                               carrying_capacity=1000.0,
                                                               optimum_speed=c_drying,
                                                               N0=600.0,
                                                               z0=0.0,
                                                               V_A0=va_low,
                                                               F0=0.02,
                                                               ne_definition=EcologicalInterfaces.ProportionalEffectiveSize(0.25),
                                                               lethal_equivalents=1.5,
                                                               tspan=(0.0, 40.0))
    eco_high = EffectivePopulationSize.EcoEvoMovingOptimumModel(;
                                                                r_max=0.28,
                                                                omega2=4.0,
                                                                V_E=ve_trait,
                                                                V_M=0.002,
                                                                carrying_capacity=1000.0,
                                                                optimum_speed=c_drying,
                                                                N0=600.0,
                                                                z0=0.45,  # donor selection head-start when high intraspecific variance exists
                                                                V_A0=va_high,
                                                                F0=0.02,
                                                                ne_definition=EcologicalInterfaces.ProportionalEffectiveSize(0.25),
                                                                lethal_equivalents=1.5,
                                                                tspan=(0.0, 40.0))
    eco_mut = EffectivePopulationSize.EcoEvoMovingOptimumModel(;
                                                               r_max=0.25,  # mild mutational load
                                                               omega2=4.0,
                                                               V_E=ve_trait,
                                                               V_M=0.004,
                                                               carrying_capacity=1000.0,
                                                               optimum_speed=c_drying,
                                                               N0=600.0,
                                                               z0=0.40,
                                                               V_A0=va_mut,
                                                               F0=0.04,
                                                               ne_definition=EcologicalInterfaces.ProportionalEffectiveSize(0.25),
                                                               lethal_equivalents=2.0,
                                                               tspan=(0.0, 40.0))

    ccrit_low = EffectivePopulationSize.critical_speed(eco_low)
    ccrit_high = EffectivePopulationSize.critical_speed(eco_high)
    ccrit_mut = EffectivePopulationSize.critical_speed(eco_mut)
    traj_eco_low = EffectivePopulationSize.simulate_eco_evo(eco_low; dt=0.5)
    traj_eco_high = EffectivePopulationSize.simulate_eco_evo(eco_high; dt=0.5)
    traj_eco_mut = EffectivePopulationSize.simulate_eco_evo(eco_mut; dt=0.5)

    # Donor clone micropropagation bottleneck: narrow (8 clones) vs diverse UK panel (40 clones)
    bn_narrow_clones = EffectivePopulationSize.bottleneck_ne([8.0, 8.0, 12.0, 20.0])
    bn_diverse_clones = EffectivePopulationSize.bottleneck_ne([40.0, 40.0, 50.0, 60.0])

    genetics_stage = (h2_low=sc.h2_low,
                      h2_high=sc.h2_high,
                      critical_speed_low_h2=ccrit_low,
                      critical_speed_high_h2=ccrit_high,
                      critical_speed_mutagenesis=ccrit_mut,
                      final_abundance_low_h2=traj_eco_low.final_abundance,
                      final_abundance_high_h2=traj_eco_high.final_abundance,
                      final_abundance_mutagenesis=traj_eco_mut.final_abundance,
                      donor_ne_narrow=bn_narrow_clones.exact_estimate.value,
                      donor_ne_diverse=bn_diverse_clones.exact_estimate.value)

    # ------------------------------------------------------------------------
    # Stage 5: ConservationPlanning — HiGHS UK Peatland Site Triage
    # ------------------------------------------------------------------------
    # 12 UK peatland management units:
    #   1-4: Wet northern core blanket bogs (Flow Country / Highlands)
    #   5-8: Climate-marginal upland bogs (Pennines / Wales / Dartmoor)
    #   9-12: Heavily drained degraded lowland/upland bogs (high GHG abatement potential)
    unit_names = [:flow_country_west,
                  :flow_country_east,
                  :rannoch_moor,
                  :cairngorms_bog,
                  :north_pennines,
                  :peak_district_moss,
                  :migneint_wales,
                  :dartmoor_blanket,
                  :fens_cutover,
                  :lancashire_moss,
                  :somerset_peat,
                  :yorkshire_degraded]
    # Restoration cost (GBP thousands per unit block)
    costs = [42.0, 46.0, 50.0, 48.0, 62.0, 68.0, 58.0, 65.0, 78.0, 72.0, 75.0, 70.0]

    # Features (12 units x 3 features): [:carbon_abatement, :sphagnum_refugia, :hydrological_buffering]
    # Moderate warming scenario
    rep_mod = Matrix{Float64}(transpose([55.0 52.0 48.0 44.0 78.0 86.0 72.0 64.0 125.0 115.0 110.0 105.0;
                                         95.0 90.0 88.0 84.0 66.0 58.0 68.0 52.0 28.0 32.0 24.0 35.0;
                                         70.0 66.0 64.0 60.0 82.0 88.0 78.0 74.0 58.0 62.0 55.0 65.0]))
    # High warming scenario: marginal southern/upland refugia shrink sharply (GallegoSala2010)
    rep_high = Matrix{Float64}(transpose([52.0 48.0 46.0 42.0 62.0 64.0 58.0 42.0 120.0 108.0 100.0 96.0;
                                          82.0 76.0 74.0 70.0 34.0 24.0 38.0 14.0 10.0 12.0 8.0 14.0;
                                          64.0 60.0 58.0 56.0 68.0 70.0 64.0 52.0 50.0 52.0 46.0 54.0]))
    targets = ConservationPlanning.AbsoluteTarget([480.0, 340.0, 420.0])

    cp_prob = ConservationPlanning.ConservationProblem(costs,
                                                       rep_mod;
                                                       unit_names=unit_names,
                                                       feature_names=[:carbon_abatement,
                                                                      :sphagnum_refugia,
                                                                      :hydrological_buffering],
                                                       targets=targets,
                                                       scenarios=[rep_mod, rep_high],
                                                       scenario_names=[:moderate_warming,
                                                                       :high_warming],
                                                       scenario_weights=[0.45, 0.55])
    sol_minshort = ConservationPlanning.solve_plan(cp_prob,
                                                   ConservationPlanning.MinShortfallObjective(sc.conservation_budget);
                                                   optimizer=HiGHS.Optimizer)
    sol_robust = ConservationPlanning.solve_plan(cp_prob,
                                                 ConservationPlanning.RobustMinShortfallObjective(sc.conservation_budget);
                                                 optimizer=HiGHS.Optimizer)
    sol_cvar = ConservationPlanning.solve_plan(cp_prob,
                                               ConservationPlanning.CVaRPortfolioObjective(sc.conservation_budget;
                                                                                           alpha=0.5);
                                               optimizer=HiGHS.Optimizer)
    irrep = ConservationPlanning.ferrier_irreplaceability(cp_prob)

    planning_stage = (selected_min_shortfall=unit_names[sol_minshort.selected .> 0.5],
                      selected_robust=unit_names[sol_robust.selected .> 0.5],
                      selected_cvar=unit_names[sol_cvar.selected .> 0.5],
                      cost_min_shortfall=sol_minshort.cost,
                      cost_robust=sol_robust.cost,
                      shortfall_min_shortfall=sol_minshort.objective_value,
                      shortfall_robust=sol_robust.objective_value,
                      irreplaceability=Dict(zip(unit_names, irrep.scores)),
                      max_irreplaceability_unit=unit_names[argmax(irrep.scores)])

    # ------------------------------------------------------------------------
    # Stage 6: DecisionAnalysis — Breeding Routes & Within-Species h^2 VOI
    # ------------------------------------------------------------------------
    actions = [:no_intervention,
               :rewetting_only,
               :wild_selected_plugs,
               :assisted_crossing,
               :mutagenesis_plugs]

    # 8 states = (intraspecific h^2 in {h2_low, h2_high})
    #          x (climate drying in {moderate, severe_drying})
    #          x (mutagenesis statutory acceptability in {restricted, accepted})
    state_specs = [(:low_h2_mod_restricted, sc.h2_low, :moderate, :restricted),
                   (:low_h2_mod_accepted, sc.h2_low, :moderate, :accepted),
                   (:low_h2_dry_restricted, sc.h2_low, :severe_drying, :restricted),
                   (:low_h2_dry_accepted, sc.h2_low, :severe_drying, :accepted),
                   (:high_h2_mod_restricted, sc.h2_high, :moderate, :restricted),
                   (:high_h2_mod_accepted, sc.h2_high, :moderate, :accepted),
                   (:high_h2_dry_restricted, sc.h2_high, :severe_drying, :restricted),
                   (:high_h2_dry_accepted, sc.h2_high, :severe_drying, :accepted)]
    states = [s[1] for s in state_specs]

    p_high_h2 = 0.48
    p_severe = clamp(sc.warming_degC / 5.5, 0.25, 0.80)
    p_accepted = sc.mutagenesis_acceptability

    probs = Float64[]
    for (_, h2_v, clim, gov) in state_specs
        ph = (h2_v >= sc.h2_mid && sc.within_species_h2_spread > 0.0) ? p_high_h2 :
             (sc.within_species_h2_spread == 0.0 ? 0.5 : (1.0 - p_high_h2))
        pc = clim === :severe_drying ? p_severe : (1.0 - p_severe)
        pg = gov === :accepted ? p_accepted : (1.0 - p_accepted)
        push!(probs, ph * pc * pg)
    end
    # Exact symmetry when within_species_h2_spread == 0.0
    if sc.within_species_h2_spread == 0.0
        for k in 1:4
            probs[k] = 0.5 * (probs[k] + probs[k + 4])
            probs[k + 4] = probs[k]
        end
    end
    probs ./= sum(probs)

    # Normalised utility scale (1.0 ~ £25k/ha 50-yr natural-capital gain over degraded bog)
    npv_scale = max(1.0, npv_fm_const.total_npv - npv_deg_const.total_npv)
    rewet_base_gain = clamp((npv_rewet_const.total_npv - npv_deg_const.total_npv) /
                            npv_scale,
                            0.2,
                            0.95)

    Q = Matrix{Float64}(undef, length(actions), length(states))
    for (j, (_, h2_v, clim, gov)) in enumerate(state_specs)
        severe = clim === :severe_drying
        # Selection lift depends strictly on within-species h^2 (Turetsky2025 core mechanism)
        sel_gain = 0.72 * h2_v
        # Assisted sexual crossing needs standing h^2 AND open sporophyte window (Sundberg2002)
        p_cross = severe ? sc.crossing_feasibility_drying : 0.78
        cross_gain = p_cross * (0.20 + 0.85 * h2_v)

        # Drought survival discount under severe drying (Bragazza2008; Dieleman2015)
        # Note: when h^2 -> 0, wild-selected plugs confer no drought advantage over local rewetting
        drought_drag_rewet = severe ? 0.34 : 0.06
        drought_drag_sel = severe ? max(0.05, 0.34 - 0.45 * h2_v) : 0.06
        drought_drag_cross = severe ? max(0.06, 0.34 - 0.40 * cross_gain) : 0.05
        drought_drag_mut = severe ? 0.08 : 0.04

        # Statutory governance penalty when deploying mutagenised lineages on protected SSSIs/SACs
        gov_penalty = gov === :restricted ? 0.58 : 0.04

        Q[1, j] = 0.0
        Q[2, j] = rewet_base_gain - drought_drag_rewet - 0.14
        Q[3, j] = rewet_base_gain + sel_gain - drought_drag_sel - 0.31
        Q[4, j] = rewet_base_gain + cross_gain - drought_drag_cross - 0.36
        Q[5, j] = rewet_base_gain + 0.38 - drought_drag_mut - 0.32 - gov_penalty
    end

    payoff = DecisionAnalysis.PayoffTable(actions, states, Q)
    belief = DecisionAnalysis.FiniteBelief(states, probs)
    dp = DecisionAnalysis.DecisionProblem(payoff, belief; baseline=:no_intervention)

    res_eu = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    res_mr = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    # Credal set over deep uncertainty in h^2, warming severity, and governance acceptability
    p_low_h2_dom = copy(probs)
    p_low_h2_dom[1:4] .*= 1.6
    p_low_h2_dom[5:8] .*= 0.4
    p_low_h2_dom ./= sum(p_low_h2_dom)

    p_high_h2_dom = copy(probs)
    p_high_h2_dom[1:4] .*= 0.4
    p_high_h2_dom[5:8] .*= 1.6
    p_high_h2_dom ./= sum(p_high_h2_dom)

    credal = DecisionAnalysis.CredalSet(states, [probs, p_low_h2_dom, p_high_h2_dom])
    dp_credal = DecisionAnalysis.DecisionProblem(payoff, credal; baseline=:no_intervention)
    res_gmm = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())

    val_evpi = DecisionAnalysis.evpi(dp)
    # EVPPI on the Turetsky (2025) within-species genetic variance gap!
    part_h2 = Symbol[k <= 4 ? :low_h2 : :high_h2 for k in 1:8]
    part_climate = Symbol[s[3] for s in state_specs]
    part_governance = Symbol[s[4] for s in state_specs]
    val_evppi_h2 = DecisionAnalysis.evppi(dp, part_h2)
    val_evppi_climate = DecisionAnalysis.evppi(dp, part_climate)
    val_evppi_governance = DecisionAnalysis.evppi(dp, part_governance)

    # UK-wide common-garden + VOC/genomic phenotyping experiment diagnosing within-species h^2
    # Signal 1 = :narrow_intraspecific_variance, Signal 2 = :broad_intraspecific_variance
    L_pheno = [0.86 0.86 0.86 0.86 0.14 0.14 0.14 0.14;
               0.14 0.14 0.14 0.14 0.86 0.86 0.86 0.86]
    exp_pheno = DecisionAnalysis.Experiment(L_pheno;
                                            signals=[:narrow_intraspecific_variance,
                                                     :broad_intraspecific_variance],
                                            states=states,
                                            cost=sc.phenotyping_cost)
    val_evsi_pheno = DecisionAnalysis.evsi(dp, exp_pheno)
    val_enbs_pheno = DecisionAnalysis.enbs(dp, exp_pheno)

    # TA5 statutory stakeholder consultation experiment diagnosing mutagenesis acceptability
    L_gov = [0.88 0.12 0.88 0.12 0.88 0.12 0.88 0.12;
             0.12 0.88 0.12 0.88 0.12 0.88 0.12 0.88]
    exp_gov = DecisionAnalysis.Experiment(L_gov;
                                          signals=[:statutory_opposition,
                                                   :statutory_approval],
                                          states=states,
                                          cost=0.02)
    val_evsi_gov = DecisionAnalysis.evsi(dp, exp_gov)
    val_enbs_gov = DecisionAnalysis.enbs(dp, exp_gov)
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal;
                                            rule=DecisionAnalysis.GammaMaximin())

    decision_stage = (payoff=payoff,
                      belief=belief,
                      eu_result=res_eu,
                      minimax_regret_result=res_mr,
                      gamma_maximin_result=res_gmm,
                      eu_choice=DecisionAnalysis.first_choice(res_eu),
                      minimax_regret_choice=DecisionAnalysis.first_choice(res_mr),
                      gamma_maximin_choice=DecisionAnalysis.first_choice(res_gmm),
                      expected_utilities=Dict(zip(actions, res_eu.scores)),
                      evpi=val_evpi,
                      evppi_within_species_h2=val_evppi_h2,
                      evppi_climate_drying=val_evppi_climate,
                      evppi_mutagenesis_governance=val_evppi_governance,
                      evsi_uk_phenotyping=val_evsi_pheno,
                      enbs_uk_phenotyping=val_enbs_pheno,
                      evsi_governance_dialogue=val_evsi_gov,
                      enbs_governance_dialogue=val_enbs_gov,
                      robust_evpi=rob_evpi)

    metrics = Dict{Symbol,Float64}(:aoo_baseline => rm.current.aoo,
                                   :aoo_warming => rm.future.aoo,
                                   :aoo_ratio => rm.aoo_ratio,
                                   :bioclimate_loss_fraction => 1.0 - rm.aoo_ratio,
                                   :mess_fraction_novel => mess.fraction_novel,
                                   :clymo_asymptotic_mass_kg_m2 =>
                                       clymo_asymptotic_mass_kg_m2,
                                   :ghg_degraded_tco2e_ha_yr => ghg_degraded,
                                   :ghg_rewetted_tco2e_ha_yr => ghg_rewetted_native,
                                   :ghg_futuremoss_tco2e_ha_yr => ghg_futuremoss,
                                   :ena_throughflow_rewetted =>
                                       ena_rewetted.total_throughflow,
                                   :npv_degraded_const_gbp_ha => npv_deg_const.total_npv,
                                   :npv_rewetted_const_gbp_ha => npv_rewet_const.total_npv,
                                   :npv_futuremoss_const_gbp_ha => npv_fm_const.total_npv,
                                   :npv_futuremoss_weitzman_gbp_ha =>
                                       npv_fm_weitz.total_npv,
                                   :potential_barrier_native => barrier_native,
                                   :potential_barrier_tolerant => barrier_tolerant,
                                   :kramers_escape_native => kramers_native,
                                   :kramers_escape_tolerant => kramers_tolerant,
                                   :ews_tau_variance => ews.tau_variance,
                                   :ews_tau_ac1 => ews.tau_ac1,
                                   :critical_speed_low_h2 => ccrit_low,
                                   :critical_speed_high_h2 => ccrit_high,
                                   :donor_ne_narrow =>
                                       bn_narrow_clones.exact_estimate.value,
                                   :donor_ne_diverse =>
                                       bn_diverse_clones.exact_estimate.value,
                                   :planning_shortfall_robust => sol_robust.objective_value,
                                   :expected_utility_recommended => maximum(res_eu.scores))

    voi_summary = Dict{Symbol,Float64}(:evpi => Float64(val_evpi),
                                       :evppi_within_species_h2 => Float64(val_evppi_h2),
                                       :evppi_climate_drying => Float64(val_evppi_climate),
                                       :evppi_mutagenesis_governance =>
                                           Float64(val_evppi_governance),
                                       :evsi_uk_phenotyping => Float64(val_evsi_pheno),
                                       :enbs_uk_phenotyping => Float64(val_enbs_pheno),
                                       :evsi_governance_dialogue => Float64(val_evsi_gov),
                                       :enbs_governance_dialogue => Float64(val_enbs_gov),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    stages = (scenario=sc,
              bioclimate=bioclimate_stage,
              energetics=energetics_stage,
              tipping=tipping_stage,
              genetics=genetics_stage,
              planning=planning_stage,
              decision=decision_stage)

    return CaseStudyResult(spec,
                           DecisionAnalysis.first_choice(res_eu),
                           metrics,
                           stages,
                           voi_summary)
end
