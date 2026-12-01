# ============================================================================
# Case Study 10 — Temperate Oak Woodland Resilience: IMPULSA Defence Priming
#                 & SPEED Drought Seed Priming
# ============================================================================

const _CASE10_CITATIONS = String["Barres2024",
                                 "Conrath2015",
                                 "CrawleyLong1995",
                                 "Dantec2015",
                                 "DesprezLoustau2011",
                                 "DesprezLoustau2018",
                                 "FinchSavage1992",
                                 "Flachowsky2011",
                                 "Hamelin2016",
                                 "Huot2014",
                                 "Hussain2015",
                                 "Luna2012",
                                 "Luna2014",
                                 "Marcais2009",
                                 "Marcais2014",
                                 "MauchMani2017",
                                 "Paparella2015",
                                 "Pena2001",
                                 "Pritchard2022",
                                 "Puertolas2024",
                                 "SanchezLucas2025",
                                 "VanHulten2006",
                                 "Wilkinson2019"]

"""
    oak_woodlands_spec() -> CaseStudySpec

Return the literature-provenanced specification for Case Study 10: UK pedunculate oak
(*Quercus robur* L.) woodland resilience under invasive oak powdery mildew (*Erysiphe
alphitoides* / *E. quercicola*) and intensifying summer drought, evaluating ARIA TA1
Accelerated Adaptation interventions (IMPULSA immune defence priming, SPEED drought seed
priming, and fast-flowering breeding compression).

Every parameter and explicit knowledge gap carries verified BibTeX provenance keys checked
by `verify_provenance`. Core execution is 100% pure MIT without `PowderyMildew.jl` or
`OrdinaryDiffEq`; live stand-scale ODE mildew coupling is bridged via the optional
`couple_powdery_mildew_simulator` extension hook.
"""
function oak_woodlands_spec()::CaseStudySpec
    params = LiteratureParameter[LiteratureParameter(:mildew_beta_alphitoides,
                                                     "Within-season transmission rate beta1 of Erysiphe alphitoides",
                                                     0.181,
                                                     0.181,
                                                     0.316,
                                                     "day^-1",
                                                     :empirical,
                                                     ["Hamelin2016"],
                                                     "Quercus robur stands, Cestas, France (2009 & 2014, Table 2)",
                                                     "Fitted daily within-season transmission rate across 4 Cestas model fits: 0.181-0.196 d^-1 (2014) and 0.312-0.316 d^-1 (2009), roughly 2-3x faster than E. quercicola (beta2 = 0.083-0.112 d^-1)."),
                                 LiteratureParameter(:mildew_topt_conidia,
                                                     "Optimal temperature for E. alphitoides conidial germination",
                                                     21.5,
                                                     20.0,
                                                     23.0,
                                                     "degC",
                                                     :empirical,
                                                     ["Marcais2014"],
                                                     "Erysiphe alphitoides on Quercus robur",
                                                     "Conidial germination high across 15-25 degC, optimal at 20-23 degC, falling to zero at 30 degC."),
                                 LiteratureParameter(:mildew_tmax_conidia,
                                                     "Upper lethal/zero-germination temperature for E. alphitoides conidia",
                                                     30.0,
                                                     28.0,
                                                     32.0,
                                                     "degC",
                                                     :empirical,
                                                     ["Marcais2014"],
                                                     "Erysiphe alphitoides conidial assays",
                                                     "No conidial germination at >= 30 degC (Marcais2014)."),
                                 LiteratureParameter(:ascospore_peak_doy,
                                                     "Peak spring chasmothecial ascospore release timing",
                                                     140.0,
                                                     120.0,
                                                     160.0,
                                                     "day_of_year",
                                                     :empirical,
                                                     ["Marcais2009", "Dantec2015",
                                                      "DesprezLoustau2011",
                                                      "DesprezLoustau2018"],
                                                     "European E. alphitoides populations (France/Czech Republic)",
                                                     "Logit-quadratic chasmothecial ascospore release peaks in May (~DOY 130-150); phenological synchrony with oak budburst and frost-induced lammas flushes controls epidemic severity across the cryptic E. alphitoides/E. quercicola complex."),
                                 LiteratureParameter(:acorn_shed_moisture_fw,
                                                     "Fresh-weight moisture content of freshly shed Q. robur acorns",
                                                     45.0,
                                                     40.0,
                                                     50.0,
                                                     "% fresh_weight",
                                                     :empirical,
                                                     ["FinchSavage1992", "Pritchard2022",
                                                      "CrawleyLong1995"],
                                                     "Quercus robur recalcitrant acorns (UK)",
                                                     "Classic recalcitrant seed shed at 40-50% moisture content during alternate-bearing mast years; requires hydrated storage (~40-46% MC at -3 to +3 degC) with gas exchange."),
                                 LiteratureParameter(:acorn_critical_moisture_fw,
                                                     "Critical moisture content below which Q. robur viability declines sharply",
                                                     39.0,
                                                     38.0,
                                                     40.0,
                                                     "% fresh_weight",
                                                     :empirical,
                                                     ["FinchSavage1992", "Pritchard2022"],
                                                     "Quercus robur embryos & acorns",
                                                     "Non-linear viability drop below 38-40% MC, reaching complete mortality below ~22-30% MC regardless of drying rate (FinchSavage1992)."),
                                 LiteratureParameter(:constitutive_defence_growth_cost,
                                                     "Relative growth rate (RGR) reduction under high-dose / constitutive chemical defence activation",
                                                     0.41,
                                                     0.39,
                                                     0.44,
                                                     "fraction",
                                                     :proxy_taxon,
                                                     ["VanHulten2006", "Huot2014",
                                                      "Luna2014"],
                                                     "Arabidopsis thaliana (40 mg/L BABA or 200 mg/L BTH)",
                                                     "High-dose BABA (44% RGR drop) and BTH direct induction (39% RGR drop) severely reduce growth and fitness, whereas low-dose BABA priming (5-10 mg/L) causes negligible RGR penalty (VanHulten2006). Transferred as proxy for constitutive over-induction in oak."),
                                 LiteratureParameter(:seed_priming_ambient_shelf_life,
                                                     "Ambient-storage duration (25 degC) before seed-priming advantage reverses into net viability loss",
                                                     15.0,
                                                     7.0,
                                                     21.0,
                                                     "days",
                                                     :proxy_taxon,
                                                     ["Hussain2015", "Paparella2015"],
                                                     "Oryza sativa (orthodox cereal proxy)",
                                                     "Priming benefits survived <= 15 days at 25 degC ambient storage, reversing below unprimed controls thereafter; -4 degC cold storage preserved viability up to 210 d (Hussain2015). Orthodox proxy only; Q. robur acorns are recalcitrant."),
                                 LiteratureParameter(:drought_hardening_mean_effect,
                                                     "Global mean main effect of nursery drought hardening on plantation survival",
                                                     0.00,
                                                     -0.10,
                                                     0.15,
                                                     "log_response_ratio",
                                                     :meta_analysis,
                                                     ["Puertolas2024"],
                                                     "Global forest plantation drought-hardening meta-analysis",
                                                     "No significant unconditional average effect on survival or growth across all studies; positive effects emerge specifically on arid sites and erode sharply with longer hardening-to-planting time lags (Puertolas2024)."),
                                 LiteratureParameter(:fast_flowering_cycle_years,
                                                     "Compressed breeding cycle time using transgenic early-flowering parents",
                                                     1.5,
                                                     1.0,
                                                     2.0,
                                                     "yr",
                                                     :proxy_taxon,
                                                     ["Flachowsky2011", "Pena2001"],
                                                     "Malus x domestica (apple) & Citrus spp.",
                                                     "Constitutive LEAFY/APETALA1/BpMADS4 expression compressed multi-year woody juvenile periods to ~1-2 yr per generation, enabling rapid introgression and GM-free null segregant recovery versus >15-25 yr natural oak maturity."),
                                 LiteratureParameter(:primedmax_field_durability_yr,
                                                     "Multi-year field half-life / persistence of nursery-installed primed-max immune state in outplanted Q. robur seedlings",
                                                     1.0,
                                                     0.25,
                                                     3.0,
                                                     "yr",
                                                     :knowledge_gap,
                                                     ["SanchezLucas2025", "Conrath2015",
                                                      "MauchMani2017", "Luna2012",
                                                      "Wilkinson2019"],
                                                     "Outplanted UK Quercus robur seedlings (unmeasured beyond greenhouse/short-term assays)",
                                                     "Short-term oak priming by BABA (callose) and SA against E. alphitoides is demonstrated (SanchezLucas2025), and epigenetic priming occurs in Arabidopsis (Luna2012), but multi-year field durability across winter dormancy and lammas flushes in oak is unmeasured. Scoping prior interval only."),
                                 LiteratureParameter(:recalcitrant_acorn_priming_survival,
                                                     "Post-priming survival fraction of recalcitrant Q. robur acorns after ambient nursery transit/storage delay",
                                                     0.50,
                                                     0.10,
                                                     0.85,
                                                     "probability",
                                                     :knowledge_gap,
                                                     ["Pritchard2022", "FinchSavage1992",
                                                      "Paparella2015", "Hussain2015"],
                                                     "Quercus robur primed acorns (unmeasured)",
                                                     "Orthodox seed priming relies on controlled dehydration after imbibition (Paparella2015), which risks desiccation injury below 38-40% MC in recalcitrant Q. robur acorns (FinchSavage1992). Post-priming storage decay in acorns is unmeasured. Scoping prior interval only."),
                                 LiteratureParameter(:mildew_drought_priming_interaction,
                                                     "Interaction modifier between biotic defence priming (IMPULSA) and abiotic drought priming (SPEED) on seedling establishment",
                                                     0.00,
                                                     -0.35,
                                                     0.30,
                                                     "dimensionless",
                                                     :knowledge_gap,
                                                     ["Wilkinson2019", "Huot2014",
                                                      "Barres2024", "Marcais2014"],
                                                     "Co-stressed UK Quercus robur seedlings (unmeasured)",
                                                     "ABA-mediated drought signalling and SA/BABA biotic defence pathways exhibit hormonal cross-talk in model plants (Huot2014; Wilkinson2019), and mildew drives delayed overwintering mortality (Barres2024), but combined IMPULSA x SPEED effects in oak are unmeasured. Scoping prior interval only."),
                                 LiteratureParameter(:phyllosphere_nontarget_shift,
                                                     "Non-target shift in oak phyllosphere/ectomycorrhizal symbiont diversity following landscape-scale elicitor priming",
                                                     0.10,
                                                     0.00,
                                                     0.40,
                                                     "Bray_Curtis_dissimilarity",
                                                     :knowledge_gap,
                                                     ["SanchezLucas2025", "MauchMani2017",
                                                      "Wilkinson2019"],
                                                     "UK oak woodland phyllosphere & rhizosphere microbiome (unmeasured)",
                                                     "Elicitor priming alters phenylpropanoid/lignan/alkaloid chemistry (SanchezLucas2025), with unmeasured consequences for non-target beneficial foliar endophytes, ectomycorrhizae, and specialist oak herbivores. Scoping prior interval only.")]

    gaps = KnowledgeGap[KnowledgeGap(:oak_primedmax_durability,
                                     :primedmax_field_durability_yr,
                                     "Multi-year field persistence of nursery-induced primed-max resistance across winter dormancy, spring budburst, and summer lammas flushes in outplanted Q. robur is unmeasured (SanchezLucas2025; Conrath2015; MauchMani2017).",
                                     "If priming decays before year 2-3 when mildew-driven overwinter mortality peaks (Barres2024), nursery priming cannot replace standing fungicides or genetic resistance without re-application.",
                                     "Exponential decay over 3-season field establishment and 2-model AdaptiveModelPOMDP + 8-state DecisionProblem; EVPI/EVPPI over [0.25, 3.0] yr half-life.",
                                     "Multi-year longitudinal field outplanting trial of BABA/SA/microbial-primed vs control Q. robur seedlings across UK woodlands tracking callose/chromatin inducibility markers and natural E. alphitoides epidemics over 3-5 growing seasons.",
                                     :high),
                        KnowledgeGap(:oak_recalcitrant_priming_storage,
                                     :recalcitrant_acorn_priming_survival,
                                     "Viability retention of primed recalcitrant Q. robur acorns after realistic nursery handling and ambient storage delays (days to weeks before sowing) has not been empirically measured (FinchSavage1992; Pritchard2022; Hussain2015).",
                                     "Standard dehydration-based priming risks crossing the 38-40% MC lethal threshold or accelerating pre-germinative radicle deterioration, causing batch failure if sowing is delayed by weather.",
                                     "Hydration-decay batch survival factor across ambient vs cold-chain transit states in portfolio payoff table; EVPPI over [0.10, 0.85] survival.",
                                     "Factorial imbibition/osmopriming x hydration-preserving storage duration (0-30 days at 2 degC vs 15 degC) assay on Q. robur acorns tracking embryonic-axis moisture, ROS mobilisation, and emergence.",
                                     :high),
                        KnowledgeGap(:oak_mildew_drought_crosstalk,
                                     :mildew_drought_priming_interaction,
                                     "Whether concurrent biotic defence priming (IMPULSA: BABA/SA) and abiotic drought seed priming (SPEED: ABA/osmotic stress memory) act synergistically or antagonistically in Q. robur is unknown (Huot2014; Wilkinson2019).",
                                     "SA-ABA hormonal antagonism could nullify either mildew resistance or stomatal drought tolerance under compound summer heat-drought + mildew stress, reversing optimal portfolio selection.",
                                     "Interaction term gamma_IxS in [-0.35, +0.30] modulating joint establishment probability; EVPPI and factorial glasshouse screening EVSI.",
                                     "Fully factorial IMPULSA x SPEED challenge experiment on Q. robur seedlings exposed to combined controlled drought cycles and E. alphitoides inoculation.",
                                     :high),
                        KnowledgeGap(:oak_phyllosphere_nontarget,
                                     :phyllosphere_nontarget_shift,
                                     "Landscape-scale impacts of BABA/SA/NHP-primed secondary-metabolite induction on non-target oak phyllosphere microbes, ectomycorrhizal fungi, and oak-associated invertebrates are unquantified (SanchezLucas2025; Wilkinson2019).",
                                     "Disrupting ectomycorrhizal mutualists or specialist herbivore guilds could impair long-term woodland biodiversity targets and stakeholder acceptance relative to targeted fungicide phase-out.",
                                     "Ecological disutility penalty on elicitor and fungicide actions in portfolio utility and credal sensitivity evaluation.",
                                     "Metabarcoding (ITS/16S) and invertebrate-guild monitoring on primed vs untreated vs fungicide-treated Q. robur field plots over 3+ years.",
                                     :medium)]

    return CaseStudySpec(:oak_woodlands,
                         "10_oak_impulsa_speed_woodlands",
                         "UK Temperate Oak Woodland Resilience: IMPULSA Defence Priming & SPEED Drought Seed Priming",
                         "UK pedunculate oak (Quercus robur L.) regeneration under powdery mildew (Erysiphe alphitoides / E. quercicola) and summer drought",
                         "UK temperate woodlands (England 16.5% 2050 canopy cover target; BIFoR, Kew MSB, Rothamsted)",
                         String["ARIA TA1 IMPULSA — Tree immunisation platform for urgent landscape-scale adaptation (Luna-Diez, Birmingham/BIFoR)",
                                "ARIA TA1 SPEED — Seed priming to engineer early drought-tolerance in trees (Seal, RBG Kew)",
                                "ARIA TA1 Reversible modification of flowering time in trees (Hanley, Rothamsted Research)"],
                         [:MatrixProjectionModels,
                          :WildlifeEpidemiology,
                          :EffectivePopulationSize,
                          :ResilienceCore,
                          :EcologicalMonitoring,
                          :AdaptiveManagement,
                          :DecisionAnalysis],
                         [:PowderyMildew, :CategoricalEcology],
                         params,
                         gaps,
                         copy(_CASE10_CITATIONS),
                         "Evaluate whether nursery immune priming (IMPULSA), recalcitrant acorn drought priming (SPEED), their QC-gated combination, or standard fungicide maximises multi-year UK oak cohort establishment under invasive powdery mildew (Erysiphe alphitoides / E. quercicola), summer drought, and four explicit knowledge gaps.")
end

_register_case_study!(:oak_woodlands, oak_woodlands_spec)

# Internal helper: build 4-stage Quercus robur MPM for a given masting regime and seedling modifiers
function _case10_oak_mpm(mast_fecundity::Float64,
                         seedling_survival::Float64,
                         seedling_growth::Float64)
    # Stages: [:acorn, :seedling, :sapling, :canopy]
    U = [0.00 0.00 0.00 0.00;
         0.18 seedling_survival 0.00 0.00;
         0.00 seedling_growth 0.86 0.00;
         0.00 0.00 0.06 0.985]
    F = [0.0 0.0 0.0 mast_fecundity;
         0.0 0.0 0.0 0.0;
         0.0 0.0 0.0 0.0;
         0.0 0.0 0.0 0.0]
    return MatrixProjectionModels.MatrixProjectionModel(U,
                                                        F;
                                                        stage_names=[:acorn, :seedling,
                                                                     :sapling, :canopy])
end

# Internal helper: deterministic cohort vigour trajectory over 3 growing seasons (months 0..36)
function _case10_vigour_trajectory(mildew_burden::Float64,
                                   drought_shock::Float64,
                                   rgr_penalty::Float64,
                                   priming_protection::Float64,
                                   durability_yr::Float64,
                                   drought_protection::Float64)
    t = collect(0.0:1.0:36.0)
    y = Vector{Float64}(undef, length(t))
    baseline = 1.0
    y[1] = baseline
    for k in 2:length(t)
        month = t[k]
        yr = month / 12.0
        # Exponential decay of nursery-installed immune state (gap: primedmax_field_durability_yr)
        p_eff = priming_protection * exp(-log(2.0) * yr / max(durability_yr, 0.05))
        # Summer mildew + drought pulse peaks in months 5..9 of each growing season
        m_in_yr = mod(month - 1.0, 12.0) + 1.0
        seasonal_pulse = (5.0 <= m_in_yr <= 9.0) ? 1.0 : 0.15
        stress = seasonal_pulse * (mildew_burden * (1.0 - 0.72 * p_eff) +
                                   drought_shock * (1.0 - 0.55 * drought_protection))
        growth_recovery = 0.14 * (1.0 - rgr_penalty) * (baseline - y[k - 1])
        y[k] = clamp(y[k - 1] + growth_recovery - 0.095 * stress, 0.12, 1.05)
    end
    return ResilienceCore.RecoveryTrajectory(t, y, baseline)
end

"""
    oak_woodlands_scenario(; site_aridity=0.55,
                             priming_durability_yr=1.0,
                             recalcitrant_storage_survival=0.50,
                             crosstalk_interaction=0.0,
                             constitutive_rgr_cost=0.41,
                             mildew_beta1=0.181,
                             fast_flowering_broodstock=12,
                             nursery_overdose_risk=0.28,
                             qc_diagnostic_cost=0.035,
                             nontarget_penalty_weight=0.18) -> NamedTuple

Construct a typed, literature-grounded parameter scenario for Case Study 10 combining
*Quercus robur* mast-seeding demography, *Erysiphe alphitoides* / *E. quercicola* thermal
and seasonal epidemic rates, nursery priming QC diagnostics, fast-flowering breeding
compression, and explicit knowledge-gap settings.
"""
function oak_woodlands_scenario(;
                                site_aridity::Real=0.55,
                                priming_durability_yr::Real=1.0,
                                recalcitrant_storage_survival::Real=0.50,
                                crosstalk_interaction::Real=0.0,
                                constitutive_rgr_cost::Real=0.41,
                                mildew_beta1::Real=0.181,
                                fast_flowering_broodstock::Integer=12,
                                nursery_overdose_risk::Real=0.28,
                                qc_diagnostic_cost::Real=0.035,
                                nontarget_penalty_weight::Real=0.18)
    0.0 <= site_aridity <= 1.0 ||
        throw(ArgumentError("site_aridity must lie in [0, 1], got $site_aridity"))
    priming_durability_yr > 0.0 ||
        throw(ArgumentError("priming_durability_yr must be positive, got $priming_durability_yr"))
    0.0 <= recalcitrant_storage_survival <= 1.0 ||
        throw(ArgumentError("recalcitrant_storage_survival must lie in [0, 1], got $recalcitrant_storage_survival"))
    -0.5 <= crosstalk_interaction <= 0.5 ||
        throw(ArgumentError("crosstalk_interaction must lie in [-0.5, 0.5], got $crosstalk_interaction"))
    0.0 <= constitutive_rgr_cost < 1.0 ||
        throw(ArgumentError("constitutive_rgr_cost must lie in [0, 1), got $constitutive_rgr_cost"))
    mildew_beta1 > 0.0 ||
        throw(ArgumentError("mildew_beta1 must be positive, got $mildew_beta1"))
    fast_flowering_broodstock >= 2 ||
        throw(ArgumentError("fast_flowering_broodstock must be >= 2, got $fast_flowering_broodstock"))
    0.0 <= nursery_overdose_risk <= 1.0 ||
        throw(ArgumentError("nursery_overdose_risk must lie in [0, 1], got $nursery_overdose_risk"))
    qc_diagnostic_cost >= 0.0 ||
        throw(ArgumentError("qc_diagnostic_cost must be nonnegative, got $qc_diagnostic_cost"))
    nontarget_penalty_weight >= 0.0 ||
        throw(ArgumentError("nontarget_penalty_weight must be nonnegative, got $nontarget_penalty_weight"))

    spec = oak_woodlands_spec()
    return (spec=spec,
            site_aridity=Float64(site_aridity),
            priming_durability_yr=Float64(priming_durability_yr),
            recalcitrant_storage_survival=Float64(recalcitrant_storage_survival),
            crosstalk_interaction=Float64(crosstalk_interaction),
            constitutive_rgr_cost=Float64(constitutive_rgr_cost),
            mildew_beta1=Float64(mildew_beta1),
            mildew_beta2=0.095,  # E. quercicola median of 0.083-0.112 d^-1 (Hamelin2016)
            mildew_topt=parameter_value(spec, :mildew_topt_conidia),
            mildew_tmax=parameter_value(spec, :mildew_tmax_conidia),
            ascospore_peak_doy=parameter_value(spec, :ascospore_peak_doy),
            acorn_shed_mc=parameter_value(spec, :acorn_shed_moisture_fw),
            acorn_critical_mc=parameter_value(spec, :acorn_critical_moisture_fw),
            ambient_shelf_life_d=parameter_value(spec, :seed_priming_ambient_shelf_life),
            fast_flowering_cycle_yr=parameter_value(spec, :fast_flowering_cycle_years),
            fast_flowering_broodstock=Int(fast_flowering_broodstock),
            nursery_overdose_risk=Float64(nursery_overdose_risk),
            qc_diagnostic_cost=Float64(qc_diagnostic_cost),
            nontarget_penalty_weight=Float64(nontarget_penalty_weight),
            phyllosphere_shift=parameter_value(spec, :phyllosphere_nontarget_shift))
end

"""
    run_oak_woodlands(; seed=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 10 multi-package workflow for UK *Quercus robur* woodland
resilience across seven coupled stages:

1. **Mast-seeding oak demography (`MatrixProjectionModels`)**: 4-stage *Q. robur* MPM
   across a 3-state alternate-bearing Markov environment comparing untreated, IMPULSA
   `primed_max`, and constitutive high-dose growth-penalised cohorts.
2. **Seasonal oak powdery mildew epidemiology (`WildlifeEpidemiology`)**: *E. alphitoides*
   conidial thermal performance curve (`Topt = 21.5 degC`, `Tmax = 30.0 degC`), seasonal
   Floquet ``R_0`` forced by spring ascospore release (`DOY ~ 140`), and two-species
   *E. alphitoides* / *E. quercicola* co-infection dynamics.
3. **Breeding genetics & pulse resilience (`EffectivePopulationSize`, `ResilienceCore`)**:
   natural stand demographic ``N_e``, fast-flowering breeding compression bottleneck
   (`1.5 yr` vs `20 yr` cycle), and 3-season post-outplanting cohort `RecoveryTrajectory`
   recovery debt and resistance indices.
4. **Nursery priming QC diagnostics (`EcologicalMonitoring`)**: pre-dispatch
   `ObservationChannel` separating genuine `primed_max` from constitutive growth-stunted
   batches (`shannon_mutual_information`, `to_experiment`) plus multi-year field BACI power.
5. **Adaptive multi-season management (`AdaptiveManagement`)**: two-model
   `AdaptiveModelPOMDP` resolving short (`0.5 yr`) vs persistent (`2.5 yr`) priming
   durability via `evpi_structural_uncertainty`.
6. **Portfolio decision analysis & Value of Information (`DecisionAnalysis`)**: 6-action x
   8-state portfolio evaluation across `MaxExpectedUtility`, `MinimaxRegret`,
   `GammaMaximin` (credal set), `evpi`, `evppi` (durability, recalcitrant storage, SA-ABA
   cross-talk), and `evsi`/`enbs` for both nursery QC and factorial glasshouse trials.

All stochastic steps use deterministic seeded `Xoshiro(seed)` RNGs.
"""
function run_oak_woodlands(; seed::Integer=2026, kwargs...)::CaseStudyResult
    sc = oak_woodlands_scenario(; kwargs...)
    spec = sc.spec
    rng = Random.Xoshiro(UInt64(seed))

    # ------------------------------------------------------------------------
    # Stage 1: MatrixProjectionModels — Mast-seeding Q. robur demography
    # ------------------------------------------------------------------------
    # Row-stochastic alternate-bearing masting Markov chain (CrawleyLong1995):
    # [:mast_year, :moderate_year, :lean_year]; mast rarely repeats consecutively.
    P_mast = [0.05 0.30 0.65;
              0.35 0.35 0.30;
              0.55 0.35 0.10]
    env_mast = MatrixProjectionModels.MarkovEnvironment(P_mast;
                                                        state_names=[:mast_year,
                                                                     :moderate_year,
                                                                     :lean_year])

    # Untreated oak cohort depressed by mildew overwinter mortality (Barres2024)
    mpm_base_mast = _case10_oak_mpm(18.0, 0.34, 0.055)
    mpm_base_mod = _case10_oak_mpm(4.5, 0.30, 0.048)
    mpm_base_lean = _case10_oak_mpm(0.6, 0.28, 0.042)
    mpms_base = [mpm_base_mast, mpm_base_mod, mpm_base_lean]

    # IMPULSA primed_max: raises seedling survival & transition without RGR penalty
    mpm_primed_mast = _case10_oak_mpm(18.0, 0.46, 0.088)
    mpm_primed_mod = _case10_oak_mpm(4.5, 0.43, 0.080)
    mpm_primed_lean = _case10_oak_mpm(0.6, 0.40, 0.074)
    mpms_primed = [mpm_primed_mast, mpm_primed_mod, mpm_primed_lean]

    # Constitutive high-dose induction: 41% RGR penalty (VanHulten2006) slows sapling growth
    rgr_keep = 1.0 - sc.constitutive_rgr_cost
    mpm_const_mast = _case10_oak_mpm(18.0, 0.41, 0.088 * rgr_keep)
    mpm_const_mod = _case10_oak_mpm(4.5, 0.38, 0.080 * rgr_keep)
    mpm_const_lean = _case10_oak_mpm(0.6, 0.35, 0.074 * rgr_keep)
    mpms_const = [mpm_const_mast, mpm_const_mod, mpm_const_lean]

    rng_base = Random.Xoshiro(rand(rng, UInt64))
    rng_primed = Random.Xoshiro(rand(rng, UInt64))
    rng_const = Random.Xoshiro(rand(rng, UInt64))

    sgr_base = MatrixProjectionModels.stochastic_growth_rate(mpms_base,
                                                             env_mast;
                                                             n_steps=450,
                                                             burn_in=100,
                                                             rng=rng_base)
    sgr_primed = MatrixProjectionModels.stochastic_growth_rate(mpms_primed,
                                                               env_mast;
                                                               n_steps=450,
                                                               burn_in=100,
                                                               rng=rng_primed)
    sgr_const = MatrixProjectionModels.stochastic_growth_rate(mpms_const,
                                                              env_mast;
                                                              n_steps=450,
                                                              burn_in=100,
                                                              rng=rng_const)

    lam_base_mod = MatrixProjectionModels.lambda(mpm_base_mod)
    lam_primed_mod = MatrixProjectionModels.lambda(mpm_primed_mod)
    lam_const_mod = MatrixProjectionModels.lambda(mpm_const_mod)
    elast_base = MatrixProjectionModels.elasticity(mpm_base_mod)
    damping_base = MatrixProjectionModels.damping_ratio(mpm_base_mod)
    # Exact fundamental-matrix net reproductive rate and generation times (Caswell 2011)
    stand_ne = EffectivePopulationSize.demographic_ne_from_mpm(mpm_base_mod; N=500.0)
    net_repro_rate_oak = MatrixProjectionModels.net_repro_rate(mpm_base_mod)
    gen_time_oak = MatrixProjectionModels.gen_time(mpm_base_mod.U,
                                                   mpm_base_mod.F;
                                                   method=:R0)
    gen_time_mpm_cohort = MatrixProjectionModels.gen_time(mpm_base_mod.U,
                                                          mpm_base_mod.F;
                                                          method=:cohort)

    demography_stage = (env_mast=env_mast,
                        lambda_untreated=lam_base_mod,
                        lambda_primed_max=lam_primed_mod,
                        lambda_constitutive=lam_const_mod,
                        stochastic_log_lambda_untreated=sgr_base,
                        stochastic_log_lambda_primed_max=sgr_primed,
                        stochastic_log_lambda_constitutive=sgr_const,
                        stochastic_lambda_untreated=exp(sgr_base),
                        stochastic_lambda_primed_max=exp(sgr_primed),
                        stochastic_lambda_constitutive=exp(sgr_const),
                        elasticity_untreated=elast_base,
                        damping_ratio=damping_base,
                        net_repro_rate=net_repro_rate_oak,
                        generation_time_yr=gen_time_oak,
                        generation_time_mpm_cohort_yr=gen_time_mpm_cohort)

    # ------------------------------------------------------------------------
    # Stage 2: WildlifeEpidemiology — Pure-MIT E. alphitoides / E. quercicola
    # ------------------------------------------------------------------------
    # Conidial germination TPC (Marcais2014): Tmin=5 degC, Tmax=30 degC, peak near 21.5-24 degC
    tpc_conidia = WildlifeEpidemiology.GaussianTPC(1.0, sc.mildew_topt, 4.2)
    tpc_briere = WildlifeEpidemiology.BriereTPC(1.0e-4, 5.0, sc.mildew_tmax; m=2.0)
    topt_eval = WildlifeEpidemiology.tpc_optimum(tpc_conidia)
    germ_at_21_5 = WildlifeEpidemiology.evaluate_tpc(tpc_conidia, sc.mildew_topt)
    germ_at_30_0 = WildlifeEpidemiology.evaluate_tpc(tpc_briere, sc.mildew_tmax)

    # Seasonal Floquet R0 over 365-day year driven by ascospore peak around DOY 140 (Marcais2009)
    # and susceptible flush availability (spring budburst + summer lammas flushes)
    recovery_rate = 0.065  # foliar senescence / lesion turnover (day^-1)
    function ascospore_pulse(t)
        return 0.15 + 0.85 * exp(-0.5 * ((t - sc.ascospore_peak_doy) / 28.0)^2) +
               0.38 * exp(-0.5 * ((t - (sc.ascospore_peak_doy + 65.0)) / 22.0)^2)
    end

    floquet_untreated = WildlifeEpidemiology.seasonal_floquet_r0(t -> sc.mildew_beta1 *
                                                                      ascospore_pulse(t),
                                                                 _ -> recovery_rate,
                                                                 365.0;
                                                                 n_steps=200)
    # IMPULSA primed_max suppresses foliar susceptibility (~52% lower effective beta)
    floquet_primed = WildlifeEpidemiology.seasonal_floquet_r0(t -> 0.48 * sc.mildew_beta1 *
                                                                   ascospore_pulse(t),
                                                              _ -> recovery_rate,
                                                              365.0;
                                                              n_steps=200)
    # Fungicide spray suppresses foliar transmission (~68% reduction)
    floquet_fungicide = WildlifeEpidemiology.seasonal_floquet_r0(t -> 0.32 *
                                                                      sc.mildew_beta1 *
                                                                      ascospore_pulse(t),
                                                                 _ -> recovery_rate,
                                                                 365.0;
                                                                 n_steps=200)

    # Two-species co-infection (E. alphitoides beta1=0.181 vs E. quercicola beta2=0.095; Hamelin2016)
    coinf_untreated = WildlifeEpidemiology.CoinfectionModel(;
                                                            variant=:SIS,
                                                            transmission_mode=:frequency,
                                                            beta1=sc.mildew_beta1,
                                                            beta2=sc.mildew_beta2,
                                                            gamma1=recovery_rate,
                                                            gamma2=recovery_rate,
                                                            sigma12=0.55,
                                                            sigma21=0.55,
                                                            N0=1.0,
                                                            I1_0=0.02,
                                                            I2_0=0.015)
    coinf_primed = WildlifeEpidemiology.CoinfectionModel(;
                                                         variant=:SIS,
                                                         transmission_mode=:frequency,
                                                         beta1=0.48 * sc.mildew_beta1,
                                                         beta2=0.52 * sc.mildew_beta2,
                                                         gamma1=recovery_rate,
                                                         gamma2=recovery_rate,
                                                         sigma12=0.55,
                                                         sigma21=0.55,
                                                         N0=1.0,
                                                         I1_0=0.02,
                                                         I2_0=0.015)
    r0_coinf_untreated = WildlifeEpidemiology.coinfection_r0(coinf_untreated)
    r0_coinf_primed = WildlifeEpidemiology.coinfection_r0(coinf_primed)
    sim_untreated = WildlifeEpidemiology.simulate_coinfection(coinf_untreated;
                                                              tspan=(0.0, 120.0),
                                                              dt=0.5)
    sim_primed = WildlifeEpidemiology.simulate_coinfection(coinf_primed;
                                                           tspan=(0.0, 120.0),
                                                           dt=0.5)

    prev_untreated = sim_untreated.I1_total .+ sim_untreated.I2_total .- sim_untreated.I12
    prev_primed = sim_primed.I1_total .+ sim_primed.I2_total .- sim_primed.I12
    burden_untreated = mean(prev_untreated)
    burden_primed = mean(prev_primed)

    epidemiology_stage = (tpc_optimum_degC=topt_eval.Topt,
                          tpc_rmax=topt_eval.rmax,
                          germination_at_topt=germ_at_21_5,
                          germination_at_tmax=germ_at_30_0,
                          floquet_r0_untreated=floquet_untreated.r0,
                          floquet_r0_primed=floquet_primed.r0,
                          floquet_r0_fungicide=floquet_fungicide.r0,
                          coinfection_r0_untreated=r0_coinf_untreated.r0_community,
                          coinfection_r0_primed=r0_coinf_primed.r0_community,
                          mean_mildew_burden_untreated=burden_untreated,
                          mean_mildew_burden_primed=burden_primed,
                          peak_mildew_untreated=maximum(prev_untreated),
                          peak_mildew_primed=maximum(prev_primed))

    # ------------------------------------------------------------------------
    # Stage 3: EffectivePopulationSize & ResilienceCore — Genetics & Recovery
    # ------------------------------------------------------------------------
    # Fast-flowering breeding: 5 cycles at 1.5 yr/cycle = 7.5 yr vs 100 yr natural (Flachowsky2011)
    ne_narrow_broodstock = fill(Float64(sc.fast_flowering_broodstock), 5)
    ne_broad_broodstock = fill(Float64(max(40, 4 * sc.fast_flowering_broodstock)), 5)
    bn_narrow = EffectivePopulationSize.bottleneck_ne(ne_narrow_broodstock;
                                                      generation_length=sc.fast_flowering_cycle_yr)
    bn_broad = EffectivePopulationSize.bottleneck_ne(ne_broad_broodstock;
                                                     generation_length=sc.fast_flowering_cycle_yr)
    cal_ret_fast = EffectivePopulationSize.bottleneck_calendar_retention(bn_narrow.exact_estimate.value,
                                                                         5.0 *
                                                                         sc.fast_flowering_cycle_yr;
                                                                         generation_length=sc.fast_flowering_cycle_yr)
    cal_ret_natural = EffectivePopulationSize.bottleneck_calendar_retention(bn_narrow.exact_estimate.value,
                                                                            5.0 *
                                                                            sc.fast_flowering_cycle_yr;
                                                                            generation_length=20.0)

    # 3-season post-outplanting oak cohort vigour trajectories
    drought_shock = 0.25 + 0.55 * sc.site_aridity
    traj_untreated = _case10_vigour_trajectory(burden_untreated,
                                               drought_shock,
                                               0.0,
                                               0.0,
                                               sc.priming_durability_yr,
                                               0.0)
    traj_impulsa = _case10_vigour_trajectory(burden_untreated,
                                             drought_shock,
                                             0.02,
                                             0.85,
                                             sc.priming_durability_yr,
                                             0.0)
    traj_constitutive = _case10_vigour_trajectory(burden_untreated,
                                                  drought_shock,
                                                  sc.constitutive_rgr_cost,
                                                  0.85,
                                                  sc.priming_durability_yr,
                                                  0.0)
    traj_speed = _case10_vigour_trajectory(burden_untreated,
                                           drought_shock,
                                           0.0,
                                           0.0,
                                           sc.priming_durability_yr,
                                           0.70 * sc.recalcitrant_storage_survival)
    eff_combined_drought = clamp(0.70 * sc.recalcitrant_storage_survival *
                                 (1.0 + sc.crosstalk_interaction),
                                 0.0,
                                 1.0)
    traj_combined = _case10_vigour_trajectory(burden_untreated,
                                              drought_shock,
                                              0.02,
                                              clamp(0.85 *
                                                    (1.0 + 0.5 * sc.crosstalk_interaction),
                                                    0.1, 1.0),
                                              sc.priming_durability_yr,
                                              eff_combined_drought)

    rd_metric = EcologicalInterfaces.RecoveryDebtResilience(; normalized=true)
    rd_untreated = ResilienceCore.recovery_debt(traj_untreated).fractional
    rd_impulsa = ResilienceCore.recovery_debt(traj_impulsa).fractional
    rd_constitutive = ResilienceCore.recovery_debt(traj_constitutive).fractional
    rd_combined = ResilienceCore.recovery_debt(traj_combined).fractional
    rd_norm_untreated = EcologicalInterfaces.evaluate_resilience(rd_metric,
                                                                 traj_untreated).value
    rd_norm_impulsa = EcologicalInterfaces.evaluate_resilience(rd_metric,
                                                               traj_impulsa).value
    res_idx_untreated = ResilienceCore.resistance_index(traj_untreated)
    res_idx_impulsa = ResilienceCore.resistance_index(traj_impulsa)
    proj_summary = ResilienceCore.transient_summary(ResilienceCore.ProjectionMatrix(mpm_base_mod.U +
                                                                                    mpm_base_mod.F))

    genetics_resilience_stage = (stand_demographic_ne=stand_ne.ne,
                                 stand_ne_over_n=stand_ne.ne_nc_ratio,
                                 fast_flowering_ne_narrow=bn_narrow.exact_estimate.value,
                                 fast_flowering_ne_broad=bn_broad.exact_estimate.value,
                                 fast_flowering_het_retention_narrow=bn_narrow.cumulative_retention,
                                 fast_flowering_het_retention_broad=bn_broad.cumulative_retention,
                                 calendar_retention_fast_cycle=cal_ret_fast.retention,
                                 calendar_retention_natural_cycle=cal_ret_natural.retention,
                                 recovery_debt_untreated=rd_untreated,
                                 recovery_debt_impulsa=rd_impulsa,
                                 recovery_debt_constitutive=rd_constitutive,
                                 recovery_debt_combined=rd_combined,
                                 recovery_debt_norm_untreated=rd_norm_untreated,
                                 recovery_debt_norm_impulsa=rd_norm_impulsa,
                                 resistance_untreated=res_idx_untreated,
                                 resistance_impulsa=res_idx_impulsa,
                                 transient_first_step_amplification=proj_summary.first_step_amplification,
                                 transient_max_attenuation=proj_summary.max_attenuation,
                                 trajectories=(untreated=traj_untreated,
                                               impulsa=traj_impulsa,
                                               constitutive=traj_constitutive,
                                               speed=traj_speed,
                                               combined=traj_combined))

    # ------------------------------------------------------------------------
    # Stage 4: EcologicalMonitoring — Nursery QC diagnostic & field BACI power
    # ------------------------------------------------------------------------
    # Latent nursery batch immune state:
    #   [:unprimed, :primed_max, :constitutive_stunted]
    # Assay readout (column-stochastic: L[obs, state] = P(obs | state)):
    #   [:callose_basal, :callose_inducible_no_stunt, :sa_constitutive_stunted]
    qc_states = [:unprimed, :primed_max, :constitutive_stunted]
    qc_obs = [:callose_basal, :callose_inducible_no_stunt, :sa_constitutive_stunted]
    L_qc = [0.86 0.08 0.04;
            0.10 0.84 0.10;
            0.04 0.08 0.86]
    qc_channel = EcologicalMonitoring.ObservationChannel(qc_states, qc_obs, L_qc)
    p_stunt = sc.nursery_overdose_risk
    qc_prior = [0.12, max(0.05, 0.88 - p_stunt), p_stunt]
    qc_prior ./= sum(qc_prior)
    qc_mi_bits = EcologicalMonitoring.shannon_mutual_information(qc_prior, qc_channel)
    qc_post_inducible = EcologicalMonitoring.posterior_belief(qc_prior,
                                                              qc_channel,
                                                              :callose_inducible_no_stunt)
    qc_post_stunted = EcologicalMonitoring.posterior_belief(qc_prior,
                                                            qc_channel,
                                                            :sa_constitutive_stunted)
    qc_experiment = EcologicalMonitoring.to_experiment(qc_channel;
                                                       cost=sc.qc_diagnostic_cost)

    # Field BACI power to detect primed_max survival lift across 3 seasons (closing gap 1)
    baci_field = EcologicalMonitoring.baci_power(;
                                                 effect_size=0.14,
                                                 sigma_obs=0.18,
                                                 n_control=12,
                                                 n_impact=12,
                                                 n_before=1,
                                                 n_after=3)

    monitoring_stage = (qc_channel=qc_channel,
                        qc_prior=qc_prior,
                        qc_mutual_information_bits=qc_mi_bits,
                        qc_posterior_primed_given_inducible=qc_post_inducible[2],
                        qc_posterior_stunted_given_stunted_readout=qc_post_stunted[3],
                        qc_experiment=qc_experiment,
                        field_baci_power=baci_field.power)

    # ------------------------------------------------------------------------
    # Stage 5: AdaptiveManagement — Structural uncertainty on priming durability
    # ------------------------------------------------------------------------
    # Physical states: [:stressed_regeneration, :recovering_cohort, :established_canopy]
    # Actions: [:monitor_only, :nursery_priming, :priming_plus_reapply]
    am_states = [:stressed_regeneration, :recovering_cohort, :established_canopy]
    am_actions = [:monitor_only, :nursery_priming, :priming_plus_reapply]

    # Column-stochastic transitions T[s', s] = P(s' | s, a)
    T_mon = [0.72 0.32 0.08;
             0.24 0.54 0.18;
             0.04 0.14 0.74]
    # Under short durability (0.5 yr), single nursery priming loses protection quickly
    T_prime_short = [0.58 0.24 0.06;
                     0.34 0.56 0.14;
                     0.08 0.20 0.80]
    T_reapply_short = [0.24 0.08 0.02;
                       0.52 0.44 0.08;
                       0.24 0.48 0.90]
    # Under persistent priming (2.5 yr), single nursery priming achieves near-full lift
    T_prime_long = [0.22 0.07 0.02;
                    0.50 0.43 0.08;
                    0.28 0.50 0.90]
    T_reapply_long = [0.20 0.06 0.02;
                      0.48 0.42 0.07;
                      0.32 0.52 0.91]

    # Rewards (n_actions x n_states): canopy establishment value minus management cost
    R_am = [0.15 0.55 1.00;
            0.08 0.48 0.93;
            -0.02 0.38 0.83]

    mdp_short = AdaptiveManagement.EcologicalMDP(am_states,
                                                 am_actions,
                                                 [T_mon, T_prime_short, T_reapply_short],
                                                 R_am;
                                                 discount=0.92,
                                                 baseline=:monitor_only)
    mdp_long = AdaptiveManagement.EcologicalMDP(am_states,
                                                am_actions,
                                                [T_mon, T_prime_long, T_reapply_long],
                                                R_am;
                                                discount=0.92,
                                                baseline=:monitor_only)
    sol_short = AdaptiveManagement.value_iteration(mdp_short)
    sol_long = AdaptiveManagement.value_iteration(mdp_long)
    fh_short = AdaptiveManagement.finite_horizon_mdp(mdp_short; horizon=10)
    am_pomdp = AdaptiveManagement.AdaptiveModelPOMDP([:short_durability,
                                                      :persistent_priming],
                                                     [mdp_short, mdp_long])
    am_evpi = AdaptiveManagement.evpi_structural_uncertainty(am_pomdp,
                                                             :stressed_regeneration,
                                                             [0.55, 0.45])

    adaptive_stage = (short_durability_policy=AdaptiveManagement.policy_actions(sol_short),
                      persistent_priming_policy=AdaptiveManagement.policy_actions(sol_long),
                      finite_horizon_initial_action=AdaptiveManagement.policy_actions(fh_short,
                                                                                      1)[1],
                      structural_evpi=am_evpi.evpi,
                      perfect_value=am_evpi.perfect_value,
                      no_learning_value=am_evpi.no_learning_value)

    # ------------------------------------------------------------------------
    # Stage 6: DecisionAnalysis — 6-action x 8-state portfolio & VOI
    # ------------------------------------------------------------------------
    actions = [:no_intervention,
               :speed_seed_priming,
               :impulsa_defence_priming,
               :combined_priming_no_qc,
               :combined_priming_with_qc,
               :fungicide_standard]

    # 8 states = (durability in {short=0.4yr, long=2.5yr})
    #          x (recalcitrant storage in {decay=0.20, viable=0.80})
    #          x (crosstalk in {antagonistic=-0.30, positive=+0.20})
    state_specs = [(:short_decay_antag, 0.40, 0.20, -0.30),
                   (:short_decay_syn, 0.40, 0.20, 0.20),
                   (:short_viable_antag, 0.40, 0.80, -0.30),
                   (:short_viable_syn, 0.40, 0.80, 0.20),
                   (:long_decay_antag, 2.50, 0.20, -0.30),
                   (:long_decay_syn, 2.50, 0.20, 0.20),
                   (:long_viable_antag, 2.50, 0.80, -0.30),
                   (:long_viable_syn, 2.50, 0.80, 0.20)]
    states = [s[1] for s in state_specs]

    # Prior probabilities reflecting knowledge gaps & scenario defaults
    p_long = clamp((sc.priming_durability_yr - 0.25) / (3.0 - 0.25), 0.15, 0.85)
    p_viable = clamp(sc.recalcitrant_storage_survival, 0.15, 0.85)
    p_syn = clamp((sc.crosstalk_interaction + 0.35) / 0.65, 0.20, 0.80)

    probs = Float64[]
    for (_, dur, stor, xtalk) in state_specs
        pd = dur > 1.0 ? p_long : (1.0 - p_long)
        ps = stor > 0.5 ? p_viable : (1.0 - p_viable)
        px = xtalk > 0.0 ? p_syn : (1.0 - p_syn)
        push!(probs, pd * ps * px)
    end
    probs ./= sum(probs)

    Q = Matrix{Float64}(undef, length(actions), length(states))
    drought_lift_aridity = 0.08 + 0.24 * sc.site_aridity  # Puertolas2024 aridity conditioning
    stunt_expected_drag = sc.nursery_overdose_risk * 0.42 * sc.constitutive_rgr_cost
    nontarget_elicitor = sc.nontarget_penalty_weight * sc.phyllosphere_shift
    nontarget_fungicide = sc.nontarget_penalty_weight * 0.45

    for (j, (_, dur, stor, xtalk)) in enumerate(state_specs)
        # Compute 3-year survival & cohort establishment scores driven by mechanistic recovery
        t_none = _case10_vigour_trajectory(burden_untreated, drought_shock, 0.0, 0.0, dur,
                                           0.0)
        surv_none = clamp(t_none.y[end] * 0.72, 0.05, 0.98)

        # SPEED seed priming: gated by recalcitrant storage survival
        drought_prot_speed = 0.75 * stor
        t_speed = _case10_vigour_trajectory(burden_untreated,
                                            drought_shock,
                                            0.0,
                                            0.0,
                                            dur,
                                            drought_prot_speed)
        surv_speed = clamp(t_speed.y[end] * 0.72 + drought_lift_aridity * (stor - 0.35) -
                           0.16 * (1.0 - stor),
                           0.05,
                           0.98)

        # IMPULSA defence priming (with basic dosage control)
        t_imp = _case10_vigour_trajectory(burden_untreated, drought_shock, 0.02, 0.85, dur,
                                          0.0)
        surv_imp = clamp(t_imp.y[end] * 0.78 - 0.25 * stunt_expected_drag, 0.05, 0.98)

        # Combined IMPULSA + SPEED without QC: suffers full overdose risk + cross-talk
        t_comb_noqc = _case10_vigour_trajectory(burden_untreated,
                                                drought_shock,
                                                0.02 +
                                                sc.nursery_overdose_risk *
                                                sc.constitutive_rgr_cost,
                                                clamp(0.85 * (1.0 + 0.45 * xtalk), 0.10,
                                                      1.0),
                                                dur,
                                                clamp(0.75 * stor * (1.0 + 0.75 * xtalk),
                                                      0.0, 1.0))
        surv_comb_noqc = clamp(t_comb_noqc.y[end] * 0.80 +
                               drought_lift_aridity * (stor - 0.30) +
                               0.18 * xtalk - 0.14 * (1.0 - stor) - stunt_expected_drag,
                               0.05,
                               0.98)

        # Combined IMPULSA + SPEED with pre-dispatch QC: screens out constitutive-stunted batches
        # and avoids deploying spoiled recalcitrant seed lots
        t_comb_qc = _case10_vigour_trajectory(burden_untreated,
                                              drought_shock,
                                              0.015,
                                              clamp(0.88 * (1.0 + 0.40 * xtalk), 0.15, 1.0),
                                              dur,
                                              clamp(0.82 * stor * (1.0 + 0.70 * xtalk), 0.0,
                                                    1.0))
        surv_comb_qc = clamp(t_comb_qc.y[end] * 0.84 +
                             drought_lift_aridity * (stor - 0.20) +
                             0.16 * xtalk - 0.05 * (1.0 - stor),
                             0.05,
                             0.98)

        # Fungicide standard: strong mildew control independent of durability/storage, higher cost & ecological impact
        t_fung = _case10_vigour_trajectory(0.35 * burden_untreated,
                                           drought_shock,
                                           0.0,
                                           0.0,
                                           3.0,
                                           0.0)
        surv_fung = clamp(t_fung.y[end] * 0.78, 0.05, 0.98)

        Q[1, j] = surv_none
        Q[2, j] = surv_speed - 0.045
        Q[3, j] = surv_imp - 0.055 - nontarget_elicitor
        Q[4, j] = surv_comb_noqc - 0.085 - nontarget_elicitor
        Q[5, j] = surv_comb_qc - 0.085 - sc.qc_diagnostic_cost - 0.75 * nontarget_elicitor
        Q[6, j] = surv_fung - 0.11 - nontarget_fungicide
    end

    payoff = DecisionAnalysis.PayoffTable(actions, states, Q)
    belief = DecisionAnalysis.FiniteBelief(states, probs)
    dp = DecisionAnalysis.DecisionProblem(payoff, belief; baseline=:no_intervention)

    res_eu = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    res_mr = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    # Credal set capturing deep uncertainty across the 4 knowledge gaps
    p_pessimistic = Float64[(s[2] < 1.0 ? 0.75 : 0.25) *
                            (s[3] < 0.5 ? 0.70 : 0.30) *
                            (s[4] < 0.0 ? 0.70 : 0.30) for s in state_specs]
    p_pessimistic ./= sum(p_pessimistic)
    p_optimistic = Float64[(s[2] > 1.0 ? 0.75 : 0.25) *
                           (s[3] > 0.5 ? 0.75 : 0.25) *
                           (s[4] > 0.0 ? 0.75 : 0.25) for s in state_specs]
    p_optimistic ./= sum(p_optimistic)
    credal = DecisionAnalysis.CredalSet(states, [probs, p_pessimistic, p_optimistic])
    dp_credal = DecisionAnalysis.DecisionProblem(payoff, credal; baseline=:no_intervention)
    res_gmm = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())

    val_evpi = DecisionAnalysis.evpi(dp)
    part_durability = Symbol[s[2] > 1.0 ? :long : :short for s in state_specs]
    part_storage = Symbol[s[3] > 0.5 ? :viable : :decay for s in state_specs]
    part_crosstalk = Symbol[s[4] > 0.0 ? :positive : :antagonistic for s in state_specs]
    val_evppi_durability = DecisionAnalysis.evppi(dp, part_durability)
    val_evppi_storage = DecisionAnalysis.evppi(dp, part_storage)
    val_evppi_crosstalk = DecisionAnalysis.evppi(dp, part_crosstalk)

    # Factorial glasshouse + storage assay experiment resolving storage & crosstalk before roll-out
    # 4 signals: [:decay_antag, :decay_syn, :viable_antag, :viable_syn], column-stochastic (4 x 8)
    L_trial = zeros(Float64, 4, 8)
    for (j, (_, _, stor, xtalk)) in enumerate(state_specs)
        true_sig = (stor > 0.5 ? 2 : 0) + (xtalk > 0.0 ? 2 : 1)
        for s in 1:4
            L_trial[s, j] = s == true_sig ? 0.82 : 0.06
        end
    end
    exp_factorial = DecisionAnalysis.Experiment(L_trial;
                                                signals=[:decay_antag, :decay_syn,
                                                         :viable_antag, :viable_syn],
                                                states=states,
                                                cost=0.015)
    val_evsi_factorial = DecisionAnalysis.evsi(dp, exp_factorial)
    val_enbs_factorial = DecisionAnalysis.enbs(dp, exp_factorial)

    # Field durability Gaussian assay (multi-year callose/chromatin marker)
    dur_means = [s[2] for s in state_specs]
    exp_durability = DecisionAnalysis.gaussian_experiment(dur_means,
                                                          0.65;
                                                          states=states,
                                                          bins=80,
                                                          cost=0.018)
    val_evsi_durability = DecisionAnalysis.evsi(dp, exp_durability)
    val_enbs_durability = DecisionAnalysis.enbs(dp, exp_durability)

    # Nursery QC decision subproblem using ObservationChannel -> Experiment bridge
    Q_qc = [0.54 0.76 0.42;  # dispatch_as_is
            0.60 0.74 0.64;  # re_treat_or_cull
            0.54 0.54 0.54]
    dp_qc = DecisionAnalysis.DecisionProblem(DecisionAnalysis.PayoffTable([:dispatch_as_is,
                                                                           :re_treat_or_cull,
                                                                           :hold_unprimed_control],
                                                                          qc_states,
                                                                          Q_qc),
                                             DecisionAnalysis.FiniteBelief(qc_states,
                                                                           qc_prior);
                                             baseline=:hold_unprimed_control)
    val_evsi_qc = DecisionAnalysis.evsi(dp_qc, qc_experiment)
    val_enbs_qc = DecisionAnalysis.enbs(dp_qc, qc_experiment)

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
                      evppi_durability=val_evppi_durability,
                      evppi_recalcitrant_storage=val_evppi_storage,
                      evppi_crosstalk=val_evppi_crosstalk,
                      evsi_factorial_trial=val_evsi_factorial,
                      enbs_factorial_trial=val_enbs_factorial,
                      evsi_durability_monitoring=val_evsi_durability,
                      enbs_durability_monitoring=val_enbs_durability,
                      evsi_nursery_qc=val_evsi_qc,
                      enbs_nursery_qc=val_enbs_qc,
                      robust_evpi=rob_evpi)

    metrics = Dict{Symbol,Float64}(:lambda_untreated => lam_base_mod,
                                   :lambda_primed_max => lam_primed_mod,
                                   :lambda_constitutive => lam_const_mod,
                                   :stochastic_lambda_untreated => exp(sgr_base),
                                   :stochastic_lambda_primed_max => exp(sgr_primed),
                                   :generation_time_yr => gen_time_oak,
                                   :floquet_r0_untreated => floquet_untreated.r0,
                                   :floquet_r0_primed => floquet_primed.r0,
                                   :floquet_r0_fungicide => floquet_fungicide.r0,
                                   :mean_mildew_burden_untreated => burden_untreated,
                                   :mean_mildew_burden_primed => burden_primed,
                                   :recovery_debt_untreated => rd_untreated,
                                   :recovery_debt_impulsa => rd_impulsa,
                                   :recovery_debt_constitutive => rd_constitutive,
                                   :recovery_debt_combined => rd_combined,
                                   :resistance_untreated => res_idx_untreated,
                                   :resistance_impulsa => res_idx_impulsa,
                                   :stand_demographic_ne => stand_ne.ne,
                                   :fast_flowering_ne_narrow =>
                                       bn_narrow.exact_estimate.value,
                                   :fast_flowering_ne_broad =>
                                       bn_broad.exact_estimate.value,
                                   :qc_mutual_information_bits => qc_mi_bits,
                                   :field_baci_power => baci_field.power,
                                   :adaptive_structural_evpi => am_evpi.evpi,
                                   :expected_utility_recommended => maximum(res_eu.scores))

    voi_summary = Dict{Symbol,Float64}(:evpi => Float64(val_evpi),
                                       :evppi_durability => Float64(val_evppi_durability),
                                       :evppi_recalcitrant_storage =>
                                           Float64(val_evppi_storage),
                                       :evppi_crosstalk => Float64(val_evppi_crosstalk),
                                       :evsi_factorial_trial => Float64(val_evsi_factorial),
                                       :enbs_factorial_trial => Float64(val_enbs_factorial),
                                       :evsi_durability_monitoring =>
                                           Float64(val_evsi_durability),
                                       :enbs_durability_monitoring =>
                                           Float64(val_enbs_durability),
                                       :evsi_nursery_qc => Float64(val_evsi_qc),
                                       :enbs_nursery_qc => Float64(val_enbs_qc),
                                       :adaptive_structural_evpi => Float64(am_evpi.evpi),
                                       :robust_evpi_lower => Float64(rob_evpi.lower),
                                       :robust_evpi_upper => Float64(rob_evpi.upper))

    stages = (scenario=sc,
              demography=demography_stage,
              epidemiology=epidemiology_stage,
              genetics_resilience=genetics_resilience_stage,
              monitoring=monitoring_stage,
              adaptive=adaptive_stage,
              decision=decision_stage)

    return CaseStudyResult(spec,
                           DecisionAnalysis.first_choice(res_eu),
                           metrics,
                           stages,
                           voi_summary)
end
