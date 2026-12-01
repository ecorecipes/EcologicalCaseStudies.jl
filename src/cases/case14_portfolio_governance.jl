# Case Study 14: Governing an Accelerated Adaptation Portfolio Under Plural Value Frames,
# Verification Capacity & Trial Design (ARIA TA3 MERGE / TA4 Verification / TA5 Plural Values)

"""
    portfolio_governance_spec() -> CaseStudySpec

Return the complete literature-backed [`CaseStudySpec`](@ref) for Case Study 14:
programme-level portfolio selection, plural value-frame governance, CVaR tail-risk
management, field-trial design (BACI versus RCT versus CI), and verification triage
under finite reviewer capacity across UK accelerated-adaptation intervention classes.

All 17 parameters (3 `:empirical`, 6 `:meta_analysis`, 3 `:proxy_taxon`, 1
`:expert_elicitation`, and 4 `:knowledge_gap`) and 5 explicit [`KnowledgeGap`](@ref)
entries trace to verified primary sources in `vignettes/references.bib`.
"""
function portfolio_governance_spec()
    params = LiteratureParameter[LiteratureParameter(:cvar_tail_alpha,
                                                     "Portfolio CVaR_alpha tail-risk confidence level",
                                                     0.95, 0.80, 0.99, "dimensionless",
                                                     :expert_elicitation,
                                                     ["RockafellarUryasev2000",
                                                      "AndoMallory2012"],
                                                     "Convex CVaR portfolio governance standard",
                                                     "Governs expected ecological and legitimacy loss over the worst (1 - alpha) tail; varied across risk-appetite charters."),
                                 LiteratureParameter(:portfolio_risk_reduction_benchmark,
                                                     "Diversified portfolio uncertainty reduction versus status quo",
                                                     0.21, 0.21, 0.50, "dimensionless",
                                                     :empirical,
                                                     ["AndoMallory2012"],
                                                     "US Prairie Pothole wetland conservation portfolio",
                                                     "Modern Portfolio Theory achieved 21% lower benefit uncertainty versus status quo and over 50% lower variance versus naive targeting (~4% mean-benefit trade-off)."),
                                 LiteratureParameter(:conservation_primary_evidence_share,
                                                     "Historical share of UK conservation actions using primary scientific literature",
                                                     0.024, 0.02, 0.23, "dimensionless",
                                                     :empirical,
                                                     ["Pullin2004", "Sutherland2004",
                                                      "PullinKnight2009"],
                                                     "UK conservation management plans (Pullin2004)",
                                                     "Roughly 2.4% of management decisions cited primary scientific evidence versus 77% anecdote, experience, and common sense."),
                                 LiteratureParameter(:ecology_qrp_cherry_picking_rate,
                                                     "Self-reported selective non-reporting (cherry-picking) in ecology and evolution",
                                                     0.64, 0.42, 0.64, "dimensionless",
                                                     :empirical,
                                                     ["Fraser2018"],
                                                     "Ecology and evolutionary biology researchers (n = 807)",
                                                     "64% reported cherry-picking, 51% HARKing, and 42% optional stopping or p-hacking at least once."),
                                 LiteratureParameter(:replication_success_proxy,
                                                     "Large-scale systematic replication rate (cross-discipline proxy)",
                                                     0.36, 0.36, 0.47, "dimensionless",
                                                     :proxy_taxon,
                                                     ["OpenScienceCollaboration2015",
                                                      "Baker2016"],
                                                     "Proxy domain: psychological science (n = 100 replications) and 1,500-scientist survey",
                                                     "36% statistically significant replication (39% subjective replication; 47% original effect inside replication 95% CI); over 70% of surveyed scientists failed to reproduce another's study (Baker2016)."),
                                 LiteratureParameter(:underpowered_study_median_power_proxy,
                                                     "Median statistical power (1 - beta) in complex empirical biology proxy",
                                                     0.21, 0.08, 0.50, "dimensionless",
                                                     :proxy_taxon,
                                                     ["Button2013", "Ioannidis2005"],
                                                     "Proxy domain: neuroscience (49 meta-analyses, 730 studies)",
                                                     "Median power is 21% (down to 8% in low-power subfields), inflating false-positive proportions and effect-size exaggeration."),
                                 LiteratureParameter(:ioannidis_bias_u_proxy,
                                                     "Analytical and selective-reporting bias parameter (u)",
                                                     0.30, 0.10, 0.80, "dimensionless",
                                                     :proxy_taxon,
                                                     ["Ioannidis2005", "Fraser2018"],
                                                     "Proxy domain: biomedical and epidemiological PPV simulations (Ioannidis2005 Table 4)",
                                                     "Proportion of null relationships reported significant via design or reporting bias (u = 0.10 pre-registered RCTs to u = 0.80 conflicted exploratory studies)."),
                                 LiteratureParameter(:baci_vs_rct_accuracy_ratio,
                                                     "Accuracy multiplier of BACI versus RCT ecological designs (within +/-30%)",
                                                     1.45, 1.10, 1.80, "dimensionless",
                                                     :meta_analysis,
                                                     ["Christie2019"],
                                                     "Global ecological study-design simulation synthesis",
                                                     "Probability of estimating true biodiversity response direction and magnitude within +/-30% is 1.1-1.8x higher for BACI than RCT."),
                                 LiteratureParameter(:baci_vs_ci_accuracy_ratio,
                                                     "Accuracy multiplier of BACI versus Control-Impact (CI) designs (within +/-30%)",
                                                     4.40, 3.20, 5.60, "dimensionless",
                                                     :meta_analysis,
                                                     ["Christie2019", "Rassweiler2021"],
                                                     "Global ecological study-design synthesis and kelp-forest BACI test",
                                                     "BACI outperforms CI by 3.2-5.6x (BA by 2.9-4.2x, After-only by 6.8-10.1x), subject to serial autocorrelation false-positive inflation (Rassweiler2021)."),
                                 LiteratureParameter(:plural_value_frame_count,
                                                     "Number of canonical biodiversity valuation and conservation life frames",
                                                     4.0, 3.0, 4.0, "frames",
                                                     :meta_analysis,
                                                     ["IPBES2022", "Pascual2023",
                                                      "Mace2014", "KeeneyRaiffa1993",
                                                      "Gregory2012"],
                                                     "IPBES Values Assessment and global conservation framing synthesis",
                                                     "Three core value dimensions (intrinsic, instrumental, relational) operationalised into four conservation life framings (Mace2014, IPBES2022)."),
                                 LiteratureParameter(:baseline_type1_alpha,
                                                     "Nominal Type I error rate (alpha) for field trials",
                                                     0.05, 0.01, 0.10, "dimensionless",
                                                     :meta_analysis,
                                                     ["Ioannidis2005", "Rassweiler2021",
                                                      "LeggNagy2006",
                                                      "GuilleraArroita2012"],
                                                     "Ecological monitoring and statistical hypothesis testing",
                                                     "Nominal alpha before temporal autocorrelation or pseudoreplication inflates realised false-detection rates (Rassweiler2021)."),
                                 LiteratureParameter(:info_gap_robustness_horizon,
                                                     "Info-gap uncertainty horizon (alpha_hat) around nominal efficacy and harm models",
                                                     0.25, 0.05, 0.50, "dimensionless",
                                                     :meta_analysis,
                                                     ["BenHaim2006", "Regan2005"],
                                                     "Info-gap conservation decision theory",
                                                     "Fractional parameter misspecification radius within which a portfolio must satisfy minimum ecological and safety thresholds."),
                                 LiteratureParameter(:voi_monitoring_cost_fraction,
                                                     "Trial and monitoring budget share cap relative to total intervention budget",
                                                     0.15, 0.02, 0.30, "dimensionless",
                                                     :meta_analysis,
                                                     ["Runge2011", "Canessa2015",
                                                      "Maxwell2015",
                                                      "McDonaldMadden2010"],
                                                     "Applied ecology VOI and adaptive management literature",
                                                     "Field trials and monitoring improve expected portfolio outcomes only when EVSI exceeds direct cost plus deployment delay."),
                                 LiteratureParameter(:uk_biotech_value_frame_weights,
                                                     "Cross-stakeholder value-frame weight simplex for UK ecological biotechnology",
                                                     0.25, 0.0, 1.0, "dimensionless",
                                                     :knowledge_gap,
                                                     ["IPBES2022", "Pascual2023",
                                                      "Mace2014", "Stirling2008",
                                                      "Redford2013"],
                                                     "Unmeasured for UK publics, land managers, and regulators regarding accelerated adaptation",
                                                     "Exploratory simplex centre (0.25 per frame across 4 frames); real-world distributions and non-compensatory vetoes are unknown; paired with :gap_uk_plural_value_weights."),
                                 LiteratureParameter(:complex_eco_claim_unsound_rate,
                                                     "Baseline failure and irreproducibility rate of multi-scale ecological intervention claims",
                                                     0.30, 0.10, 0.65, "dimensionless",
                                                     :knowledge_gap,
                                                     ["Ioannidis2005",
                                                      "OpenScienceCollaboration2015",
                                                      "Fraser2018",
                                                      "Wilkinson2016", "Nosek2015"],
                                                     "Unmeasured for multi-scale lab-to-field ecological biotechnology pipelines",
                                                     "Combines computational non-reproducibility and lab-to-field external validity failure; paired with :gap_multiscale_claim_irreproducibility."),
                                 LiteratureParameter(:portfolio_tail_risk_correlation,
                                                     "Cross-intervention tail ecological and socio-political risk correlation (rho_tail)",
                                                     0.35, 0.0, 0.85, "dimensionless",
                                                     :knowledge_gap,
                                                     ["AndoMallory2012",
                                                      "RockafellarUryasev2000",
                                                      "Donohue2016",
                                                      "Stirling2010", "Meurisse2022"],
                                                     "Unmeasured across simultaneous national accelerated-adaptation deployments",
                                                     "Positive tail correlation erodes portfolio diversification and raises CVaR_0.95; paired with :gap_portfolio_tail_risk_correlation."),
                                 LiteratureParameter(:automated_screen_gaming_decay,
                                                     "Goodhart informativeness decay of automated upload checks per review cycle",
                                                     0.25, 0.0, 0.70, "cycle^-1",
                                                     :knowledge_gap,
                                                     ["Wilkinson2016", "Michener2015",
                                                      "Morey2016", "Nosek2015"],
                                                     "Unmeasured in federated ecological data and verification portals (TA4)",
                                                     "Captures degradation of automated manifest and container checks as proxies for scientific soundness when submitters optimise for screen passage; paired with :gap_verification_screen_goodhart.")]

    gaps = KnowledgeGap[KnowledgeGap(:gap_uk_plural_value_weights,
                                     :uk_biotech_value_frame_weights,
                                     "Empirical distributions of weights across instrumental, intrinsic, relational, and precautionary value frames — and where stakeholders hold non-compensatory red lines against gene editing or transmissible agents — are unmeasured across UK publics, landowners, and regulators.",
                                     "Different value frames reverse optimal go/no-go gates and mitigation spending; imposing a single assumed weight vector risks loss of social licence.",
                                     "Plural-frame PROMETHEE/ELECTRE I outranking and Schulze aggregation (SocioEcologicalGames) paired with DecisionAnalysis CredalSet opening-up appraisal.",
                                     "Nationally stratified UK deliberative Q-methodology, discrete-choice experiments, and citizens' assemblies conducted by ARIA TA5 across intervention classes (molecular, planting, editing, stocking).",
                                     :high),
                        KnowledgeGap(:gap_multiscale_claim_irreproducibility,
                                     :complex_eco_claim_unsound_rate,
                                     "No empirical benchmark exists for the baseline rate at which complex multi-scale ecological-biotechnology claims fail independent code-and-data re-analysis or lab-to-field translation.",
                                     "Underestimating the unsound-claim rate leads to under-investment in TA4 independent re-analysis and advances unviable interventions into costly field trials; overestimating it bottlenecks viable conservation tools.",
                                     "Cooke Classical Model expert elicitation (ExpertElicitation) coupled with Bayesian PPV and verification-triage EVSI sweeping prior unsoundness across [0.10, 0.65].",
                                     "Prospective randomised audit of a stratified sample of ARIA TA1/TA2/TA3 submissions executing independent containerised re-analysis plus blinded external-validity checks against subsequent contained and field trials.",
                                     :high),
                        KnowledgeGap(:gap_portfolio_tail_risk_correlation,
                                     :portfolio_tail_risk_correlation,
                                     "The correlation of ecological and regulatory tail risks (rho_tail) across simultaneous interventions deployed across UK landscapes has never been empirically estimated.",
                                     "High positive tail correlation collapses portfolio diversification gains (AndoMallory2012), causing CVaR_0.95 losses to spike and shifting the optimal mix toward low-correlation, reversible interventions.",
                                     "Parametric Gaussian-copula tail-correlation sweep over rho_tail in [0.0, 0.85] inside the ConservationPlanning + HiGHS CVaR portfolio optimiser and info-gap robustness curve.",
                                     "Structured expert elicitation (IDEA protocol) paired with coupled UK climate-extreme and trophic-overlap scenario modelling across candidate intervention pairs (ARIA TA3/TA5 joint systemic risk register).",
                                     :high),
                        KnowledgeGap(:gap_verification_screen_goodhart,
                                     :automated_screen_gaming_decay,
                                     "The rate at which Goodhart-style adaptation erodes the diagnostic value of automated FAIR metadata and container-execution checks for underlying scientific soundness over repeated programme cycles is unquantified.",
                                     "Over-reliance on automated checks after teams adapt to pass them creates a false sense of verification while unsound claims pass into portfolio decisions.",
                                     "Dynamic multi-cycle decay of automated upload-screen likelihood ratio coupled with Blackwell garbling checks and verification-triage EVSI over cycles 1 to 5.",
                                     "Longitudinal tracking of discrepancy rates between automated TA4 upload validation passes and randomised blinded independent re-analyses across successive ARIA milestone gates.",
                                     :medium),
                        KnowledgeGap(:gap_social_licence_precedent_coupling,
                                     :structural,
                                     "Structural uncertainty over cross-project precedent coupling: how an unanticipated non-target harm or contested deployment in one intervention class alters regulatory approval and public acceptance for unrelated classes.",
                                     "Strong cross-project precedent coupling transforms independent project go/no-go gates into a coupled systemic-risk game where one premature deployment can halt the entire national portfolio.",
                                     "Competing structural models (independent project legitimacy versus coupled portfolio-wide social-licence shock) evaluated via HiGHS CVaR stress scenarios and DecisionAnalysis EVPPI.",
                                     "Comparative policy-process tracing of UK and EU biotechnology controversies combined with longitudinal public-trust vignette experiments testing spillover across ecological intervention classes (ARIA TA5).",
                                     :high)]

    key_cites = ["IPBES2022", "Pascual2023", "Mace2014", "Stirling2008", "Stirling2010",
                 "Redford2013", "Donohue2016", "KeeneyRaiffa1993", "Gregory2012",
                 "AndoMallory2012", "RockafellarUryasev2000", "BenHaim2006", "Regan2005",
                 "Runge2011", "Canessa2015", "Maxwell2015", "McDonaldMadden2010",
                 "Christie2019", "GuilleraArroita2012", "LeggNagy2006", "Rassweiler2021",
                 "Button2013", "Meurisse2022", "Ioannidis2005", "Nosek2015",
                 "OpenScienceCollaboration2015", "Baker2016", "Fraser2018", "Wilkinson2016",
                 "Michener2015", "Morey2016", "Sutherland2004", "Pullin2004",
                 "PullinKnight2009"]

    return CaseStudySpec(:portfolio_governance,
                         "14_adaptation_portfolio_governance",
                         "Governing an Accelerated Adaptation Portfolio Under Plural Value Frames, Verification Capacity & Trial Design",
                         "Programme-level portfolio selection, plural stakeholder value-frame governance, CVaR tail-risk optimisation, field-trial VOI design, and verification triage across ecological intervention classes (molecular, planting, editing, stocking)",
                         "United Kingdom national programme scale (transferable across temperate conservation governance regimes)",
                         ["ARIA TA3 MERGE (portfolio & trade-off modelling)",
                          "ARIA TA4 Shared Data & Verification Infrastructure",
                          "ARIA TA5 Plural Value Frames & Systemic Risk"],
                         [:ExpertElicitation, :SocioEcologicalGames,
                          :ConservationPlanning, :HiGHS, :EcologicalMonitoring,
                          :DecisionAnalysis],
                         [:CategoricalEcology],
                         params,
                         gaps,
                         key_cites,
                         "Integrates Cooke Classical Model expert elicitation and credal sets over unmeasured claim irreproducibility and tail correlation, plural value-frame PROMETHEE/ELECTRE/Schulze MCDA exposing rank reversals across IPBES value frames, HiGHS convex CVaR and minimax portfolio optimisation under correlated tail shocks, BACI-versus-RCT-versus-CI VOI trial design, Ioannidis PPV and Bayesian verification-triage EVSI under Goodhart decay, and info-gap robustness.")
end

_register_case_study!(:portfolio_governance, portfolio_governance_spec)

# Exact Ioannidis (2005) Positive Predictive Value for a claimed statistically significant finding.
function _ioannidis_ppv(pre_study_odds::Real, power::Real, alpha::Real, bias_u::Real)
    R = Float64(pre_study_odds)
    beta = 1.0 - Float64(power)
    a = Float64(alpha)
    u = Float64(bias_u)
    num = (1.0 - beta) * R + u * beta * R
    den = R + a - beta * R + u - u * a + u * beta * R
    return num / den
end

# Generate S correlated N x M ecological representation scenario matrices using a Gaussian
# copula with cross-intervention tail correlation `rho_tail` and optional precedent shock.
function _generate_portfolio_scenarios(base_R::Matrix{Float64}, rho_tail::Real,
                                       n_scenarios::Integer, rng::Random.AbstractRNG;
                                       precedent_coupling::Bool=false)
    N, M = size(base_R)
    S = Int(n_scenarios)
    rho = clamp(Float64(rho_tail), 0.0, 0.95)
    # Build equicorrelated N x N correlation matrix (PSD for rho >= 0)
    Sigma = fill(rho, N, N)
    for i in 1:N
        Sigma[i, i] = 1.0
    end
    L = cholesky(Symmetric(Sigma)).L

    # Project-specific downside volatility: reversible planting/stocking < molecular < editing
    vols = Float64[0.14, 0.16, 0.18, 0.19, 0.28, 0.30, 0.40, 0.44]
    @assert length(vols) == N

    scenarios = Vector{Matrix{Float64}}(undef, S)
    for s in 1:S
        z = L * randn(rng, N)
        # Occasional systemic climate / regulatory shock in lower tail
        shock_trigger = minimum(z) < -1.65
        Rs = Matrix{Float64}(undef, N, M)
        for i in 1:N
            # Skewed downside realisation in adverse tail
            mult = exp(vols[i] * z[i] - 0.5 * vols[i]^2)
            if precedent_coupling && shock_trigger && i >= 5
                # Coupled social-licence shock penalises biotech/editing classes when one fails
                mult *= 0.45
            end
            mult = clamp(mult, 0.12, 1.45)
            for j in 1:M
                Rs[i, j] = base_R[i, j] * mult
            end
        end
        scenarios[s] = Rs
    end
    return scenarios
end

"""
    portfolio_governance_scenario(; kwargs...) -> NamedTuple

Construct the parameterised programme-governance scenario for Case Study 14
(`:portfolio_governance`), initialised from [`portfolio_governance_spec`](@ref).

# Keyword Arguments
- `portfolio_budget`: programme capital budget in GBP millions (default `22.0`).
- `cvar_tail_alpha`: CVaR confidence level (default `0.95`).
- `rho_tail`: baseline cross-intervention tail-risk correlation (default `0.35`).
- `n_scenarios`: number of correlated scenario realisations in HiGHS CVaR LP (default `40`).
- `unsound_rate`: baseline prior failure/irreproducibility rate of multi-scale claims (default `0.30`).
- `gaming_decay`: Goodhart informativeness decay per review cycle (default `0.25`).
- `baci_vs_rct_ratio`: BACI versus RCT accuracy ratio (default `1.45`).
- `baci_vs_ci_ratio`: BACI versus CI accuracy ratio (default `4.40`).
- `alpha_type1`: nominal Type I error rate (default `0.05`).
- `median_power_proxy`: empirical underpowered biology median power proxy (default `0.21`).
- `bias_u_proxy`: Ioannidis selective-reporting bias parameter `u` (default `0.30`).
"""
function portfolio_governance_scenario(;
                                       portfolio_budget::Real=22.0,
                                       cvar_tail_alpha::Union{Nothing,Real}=nothing,
                                       rho_tail::Union{Nothing,Real}=nothing,
                                       n_scenarios::Integer=40,
                                       unsound_rate::Union{Nothing,Real}=nothing,
                                       gaming_decay::Union{Nothing,Real}=nothing,
                                       baci_vs_rct_ratio::Union{Nothing,Real}=nothing,
                                       baci_vs_ci_ratio::Union{Nothing,Real}=nothing,
                                       alpha_type1::Union{Nothing,Real}=nothing,
                                       median_power_proxy::Union{Nothing,Real}=nothing,
                                       bias_u_proxy::Union{Nothing,Real}=nothing)
    spec = portfolio_governance_spec()
    return (;
            spec,
            portfolio_budget=Float64(portfolio_budget),
            cvar_tail_alpha=cvar_tail_alpha === nothing ?
                            parameter_value(spec, :cvar_tail_alpha) :
                            Float64(cvar_tail_alpha),
            rho_tail=rho_tail === nothing ?
                     parameter_value(spec, :portfolio_tail_risk_correlation) :
                     Float64(rho_tail),
            n_scenarios=Int(n_scenarios),
            unsound_rate=unsound_rate === nothing ?
                         parameter_value(spec, :complex_eco_claim_unsound_rate) :
                         Float64(unsound_rate),
            gaming_decay=gaming_decay === nothing ?
                         parameter_value(spec, :automated_screen_gaming_decay) :
                         Float64(gaming_decay),
            baci_vs_rct_ratio=baci_vs_rct_ratio === nothing ?
                              parameter_value(spec, :baci_vs_rct_accuracy_ratio) :
                              Float64(baci_vs_rct_ratio),
            baci_vs_ci_ratio=baci_vs_ci_ratio === nothing ?
                             parameter_value(spec, :baci_vs_ci_accuracy_ratio) :
                             Float64(baci_vs_ci_ratio),
            alpha_type1=alpha_type1 === nothing ?
                        parameter_value(spec, :baseline_type1_alpha) : Float64(alpha_type1),
            median_power_proxy=median_power_proxy === nothing ?
                               parameter_value(spec,
                                               :underpowered_study_median_power_proxy) :
                               Float64(median_power_proxy),
            bias_u_proxy=bias_u_proxy === nothing ?
                         parameter_value(spec, :ioannidis_bias_u_proxy) :
                         Float64(bias_u_proxy),
            info_gap_horizon=parameter_value(spec, :info_gap_robustness_horizon),
            voi_budget_cap=parameter_value(spec, :voi_monitoring_cost_fraction))
end

"""
    run_portfolio_governance(; seed::Integer=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 14 (`:portfolio_governance`) workflow combining:

1. **Structured expert elicitation & credal priors** (`ExpertElicitation` +
   `DecisionAnalysis`): Cooke's Classical Model with 6 verified empirical seed questions
   scoring 5 experts on unmeasured claim irreproducibility and cross-project tail
   correlation, plus leave-one-seed-out cross-validation, linear/logarithmic opinion
   pooling, `experts_to_credal_set`, and IPBES value-frame swing weights.
2. **Plural value-frame outranking MCDA & social choice** (`SocioEcologicalGames`):
   PROMETHEE II and ELECTRE I rankings across four IPBES/Mace conservation value frames
   exposing genuine rank reversals and precautionary discordance vetoes, aggregated via
   Condorcet, Borda count, and Schulze beatpath rankings.
3. **Correlated-tail CVaR & minimax portfolio optimisation** (`ConservationPlanning` +
   `HiGHS`): exact linear/MILP selection across 8 UK intervention projects and 40
   correlated tail-risk scenarios comparing risk-neutral, CVaR, and robust worst-case
   portfolios across `rho_tail` in `{0.0, 0.35, 0.75}` and precedent-shock stress tests.
4. **VOI field-trial design & Bayesian verification triage** (`EcologicalMonitoring` +
   `DecisionAnalysis`): BACI versus RCT versus CI power and EVSI/ENBS, Ioannidis PPV
   under empirical ecology QRP parameters, verification-triage EVSI comparing automated
   upload screening (with Goodhart decay over cycles 1–5) against deep analytical
   re-analysis, Blackwell garbling checks, credal robustness, and info-gap horizons.
"""
function run_portfolio_governance(; seed::Integer=2026, kwargs...)
    scen = portfolio_governance_scenario(; kwargs...)
    spec = scen.spec
    rng = Random.Xoshiro(seed)

    # ------------------------------------------------------------------
    # Stage 1: Cooke Classical Model expert elicitation & credal priors
    # ------------------------------------------------------------------
    seeds = ExpertElicitation.SeedQuestion[ExpertElicitation.SeedQuestion(:primary_evidence_share,
                                                                          0.024;
                                                                          support_low=0.0,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:qrp_cherry_picking,
                                                                          0.64;
                                                                          support_low=0.0,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:replication_rate,
                                                                          0.36;
                                                                          support_low=0.0,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:median_power,
                                                                          0.21;
                                                                          support_low=0.0,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:mpt_risk_reduction,
                                                                          0.21;
                                                                          support_low=0.0,
                                                                          support_high=1.0),
                                           ExpertElicitation.SeedQuestion(:baci_vs_ci_ratio,
                                                                          4.40;
                                                                          support_low=1.0,
                                                                          support_high=12.0)]
    targets = ExpertElicitation.TargetQuestion[ExpertElicitation.TargetQuestion(:unsound_claim_rate;
                                                                                support_low=0.0,
                                                                                support_high=1.0),
                                               ExpertElicitation.TargetQuestion(:tail_risk_correlation;
                                                                                support_low=0.0,
                                                                                support_high=1.0)]

    # 5 multidisciplinary experts: 2 well-calibrated quantitative ecologists/statisticians,
    # 1 moderately calibrated conservation planner, 2 overconfident domain advocates.
    experts = ExpertElicitation.ExpertAssessment[ExpertElicitation.ExpertAssessment(:quant_ecologist,
                                                                                    [0.015 0.04 0.14;
                                                                                     0.42 0.60 0.78;
                                                                                     0.24 0.38 0.56;
                                                                                     0.12 0.24 0.42;
                                                                                     0.14 0.25 0.45;
                                                                                     3.0 4.3 6.2],
                                                                                    [0.14 0.32 0.54;
                                                                                     0.18 0.38 0.64]),
                                                 ExpertElicitation.ExpertAssessment(:meta_scientist,
                                                                                    [0.01 0.03 0.10;
                                                                                     0.48 0.65 0.80;
                                                                                     0.25 0.35 0.50;
                                                                                     0.10 0.20 0.36;
                                                                                     0.15 0.26 0.42;
                                                                                     3.2 4.6 6.0],
                                                                                    [0.18 0.36 0.58;
                                                                                     0.15 0.34 0.60]),
                                                 ExpertElicitation.ExpertAssessment(:policy_planner,
                                                                                    [0.02 0.08 0.25;
                                                                                     0.30 0.52 0.72;
                                                                                     0.28 0.45 0.68;
                                                                                     0.15 0.32 0.55;
                                                                                     0.12 0.22 0.40;
                                                                                     2.5 3.8 5.5],
                                                                                    [0.12 0.26 0.48;
                                                                                     0.20 0.45 0.74]),
                                                 ExpertElicitation.ExpertAssessment(:biotech_optimist,
                                                                                    [0.12 0.25 0.42;
                                                                                     0.15 0.28 0.45;
                                                                                     0.52 0.66 0.80;
                                                                                     0.45 0.60 0.78;
                                                                                     0.28 0.38 0.52;
                                                                                     1.8 2.4 3.2],
                                                                                    [0.06 0.12 0.22;
                                                                                     0.05 0.15 0.28]),
                                                 ExpertElicitation.ExpertAssessment(:precautionary_skeptic,
                                                                                    [0.005 0.015 0.05;
                                                                                     0.66 0.78 0.90;
                                                                                     0.10 0.20 0.32;
                                                                                     0.05 0.12 0.20;
                                                                                     0.05 0.10 0.18;
                                                                                     5.0 6.5 8.5],
                                                                                    [0.35 0.52 0.68;
                                                                                     0.45 0.65 0.84])]

    cooke_res = ExpertElicitation.cooke_classical_model(seeds, experts; targets)
    cooke_cv = ExpertElicitation.cooke_cross_validate(seeds, experts)

    # Fit Beta-PERT distributions on unsound_claim_rate for each expert and pool / credalise
    pert_unsound = [ExpertElicitation.fit_beta_pert(0.10, 0.32, 0.58;
                                                    expert=:quant_ecologist,
                                                    variable=:unsound_claim_rate),
                    ExpertElicitation.fit_beta_pert(0.14, 0.36, 0.62;
                                                    expert=:meta_scientist,
                                                    variable=:unsound_claim_rate),
                    ExpertElicitation.fit_beta_pert(0.10, 0.26, 0.52;
                                                    expert=:policy_planner,
                                                    variable=:unsound_claim_rate),
                    ExpertElicitation.fit_beta_pert(0.05, 0.12, 0.28;
                                                    expert=:biotech_optimist,
                                                    variable=:unsound_claim_rate),
                    ExpertElicitation.fit_beta_pert(0.30, 0.52, 0.72;
                                                    expert=:precautionary_skeptic,
                                                    variable=:unsound_claim_rate)]
    lin_pool = ExpertElicitation.pool_experts(pert_unsound, cooke_res.global_weights;
                                              method=:linear)
    log_pool = ExpertElicitation.pool_experts(pert_unsound, cooke_res.global_weights;
                                              method=:logarithmic)
    unsound_credal = ExpertElicitation.experts_to_credal_set(pert_unsound,
                                                             [0.0, 0.22, 0.42, 1.0];
                                                             state_labels=[:low_unsound,
                                                                           :moderate_unsound,
                                                                           :high_unsound])

    # Elicit IPBES/Mace 4-frame criterion swing weights
    criteria_names = [:ecological_persistence, :ecosystem_service_value,
                      :reversibility_precaution, :relational_stewardship,
                      :cost_efficiency]
    w_instrumental = ExpertElicitation.swing_weights([55.0, 100.0, 20.0, 25.0, 85.0];
                                                     criteria=criteria_names)
    w_nature_centric = ExpertElicitation.swing_weights([100.0, 25.0, 45.0, 35.0, 30.0];
                                                       criteria=criteria_names)
    w_precautionary = ExpertElicitation.swing_weights([45.0, 20.0, 100.0, 95.0, 35.0];
                                                      criteria=criteria_names)
    w_balanced = ExpertElicitation.swing_weights([80.0, 65.0, 75.0, 75.0, 60.0];
                                                 criteria=criteria_names)

    stage_elicitation = (;
                         cooke=cooke_res,
                         cooke_cv,
                         linear_pool_unsound=lin_pool,
                         log_pool_unsound=log_pool,
                         unsound_credal,
                         frame_weights=(; instrumental=w_instrumental,
                                        nature_centric=w_nature_centric,
                                        precautionary=w_precautionary,
                                        balanced=w_balanced))

    # ------------------------------------------------------------------
    # Stage 2: Plural Value-Frame MCDA (PROMETHEE, ELECTRE I, Schulze)
    # ------------------------------------------------------------------
    # 5 candidate programme archetypes spanning ARIA intervention classes:
    mcda_alts = [:editing_high_leverage,
                 :molecular_foliar_antiviral,
                 :stocking_surrogate_refuge,
                 :planting_restoration_only,
                 :diversified_gated_portfolio]
    # Performance matrix (rows = alternatives, cols = 5 criteria on 0..100 scale):
    # [eco_persistence, eco_services, reversibility_precaution, relational_stewardship, cost_efficiency]
    mcda_matrix = Float64[92.0 88.0 22.0 28.0 86.0;  # editing_high_leverage: high upside/efficiency, low reversibility & legitimacy
                          80.0 78.0 54.0 52.0 76.0;  # molecular_foliar_antiviral: strong upside, moderate containment risk
                          70.0 60.0 76.0 78.0 58.0;  # stocking_surrogate_refuge: good stewardship, higher unit cost
                          58.0 54.0 94.0 92.0 50.0;  # planting_restoration_only: maximal precaution/legitimacy, slower/lower persistence
                          85.0 79.0 82.0 84.0 74.0   # diversified_gated_portfolio: balanced multi-class compromise
                          ]

    frame_map = [(:instrumental, w_instrumental.weights),
                 (:nature_centric, w_nature_centric.weights),
                 (:precautionary, w_precautionary.weights),
                 (:balanced, w_balanced.weights)]

    promethee_by_frame = Dict{Symbol,SocioEcologicalGames.PROMETHEEResult}()
    electre_by_frame = Dict{Symbol,SocioEcologicalGames.ELECTREResult}()
    frame_score_mat = Matrix{Float64}(undef, length(frame_map), length(mcda_alts))
    for (idx, (fname, fw)) in enumerate(frame_map)
        pr = SocioEcologicalGames.promethee(mcda_matrix, fw;
                                            preference_fn=:vshape,
                                            p=:range,
                                            maximize=true,
                                            alternatives=mcda_alts,
                                            criteria=criteria_names)
        # Precautionary frame enforces tighter discordance veto (d_threshold = 0.28)
        d_thr = fname === :precautionary ? 0.28 : 0.45
        el = SocioEcologicalGames.electre_i(mcda_matrix, fw;
                                            c_threshold=0.65,
                                            d_threshold=d_thr,
                                            maximize=true,
                                            alternatives=mcda_alts,
                                            criteria=criteria_names)
        promethee_by_frame[fname] = pr
        electre_by_frame[fname] = el
        frame_score_mat[idx, :] .= pr.phi_net
    end

    # Detect rank reversals across frames
    top_by_frame = Dict(fname => promethee_by_frame[fname].ranked_alternatives[1]
                        for (fname, _) in frame_map)
    n_distinct_frame_winners = length(unique(values(top_by_frame)))
    editing_rank_instrumental = findfirst(==(:editing_high_leverage),
                                          promethee_by_frame[:instrumental].ranked_alternatives)
    editing_rank_precautionary = findfirst(==(:editing_high_leverage),
                                           promethee_by_frame[:precautionary].ranked_alternatives)
    has_rank_reversal = (top_by_frame[:instrumental] !== top_by_frame[:precautionary]) ||
                        (editing_rank_instrumental != editing_rank_precautionary)

    # Multi-stakeholder social choice aggregation over the 4 value frames
    pairwise_d = SocioEcologicalGames.pairwise_preferences_from_scores(frame_score_mat)
    cw = SocioEcologicalGames.condorcet_winner(pairwise_d; alternatives=mcda_alts)
    borda_res = SocioEcologicalGames.borda_count(pairwise_d; alternatives=mcda_alts)
    schulze_res = SocioEcologicalGames.schulze_ranking(pairwise_d; alternatives=mcda_alts)

    stage_mcda = (;
                  alternatives=mcda_alts,
                  criteria=criteria_names,
                  decision_matrix=mcda_matrix,
                  promethee_by_frame,
                  electre_by_frame,
                  top_by_frame,
                  n_distinct_frame_winners,
                  editing_rank_instrumental,
                  editing_rank_precautionary,
                  has_rank_reversal,
                  condorcet_winner=cw,
                  borda=borda_res,
                  schulze=schulze_res)

    # ------------------------------------------------------------------
    # Stage 3: Correlated-tail CVaR & robust portfolio selection (HiGHS)
    # ------------------------------------------------------------------
    project_names = [:sphagnum_microprop,
                     :marram_dune_planting,
                     :charr_split_surrogate,
                     :beaver_riparian_stocking,
                     :ash_dsrna_foliar,
                     :bee_antiviral_symbiont,
                     :oak_crispr_tolerance,
                     :biocontrol_gene_payload]
    feature_names = [:upland_carbon_peat,
                     :coastal_protection,
                     :woodland_canopy,
                     :freshwater_cold_refugia]
    project_costs = Float64[4.2, 4.0, 4.8, 3.8, 5.2, 4.6, 5.8, 5.5]
    # 8 x 4 baseline resilience contribution matrix
    base_R = Float64[0.55 0.05 0.08 0.22;  # sphagnum_microprop (planting)
                     0.08 0.62 0.05 0.06;  # marram_dune_planting (planting)
                     0.12 0.04 0.06 0.60;  # charr_split_surrogate (stocking)
                     0.24 0.14 0.16 0.42;  # beaver_riparian_stocking (stocking)
                     0.06 0.08 0.62 0.10;  # ash_dsrna_foliar (molecular)
                     0.18 0.12 0.36 0.16;  # bee_antiviral_symbiont (molecular)
                     0.14 0.10 0.72 0.14;  # oak_crispr_tolerance (editing)
                     0.26 0.24 0.48 0.38   # biocontrol_gene_payload (editing)
                     ]
    targets_abs = ConservationPlanning.AbsoluteTarget([0.85, 0.80, 1.15, 0.95])
    tail_alpha = clamp(1.0 - scen.cvar_tail_alpha, 0.05, 0.25)

    function _solve_portfolio_at_rho(rho_val::Real, p_seed::UInt64;
                                     precedent_coupling::Bool=false)
        scens = _generate_portfolio_scenarios(base_R, rho_val, scen.n_scenarios,
                                              Random.Xoshiro(p_seed);
                                              precedent_coupling)
        prob = ConservationPlanning.ConservationProblem(project_costs, base_R;
                                                        unit_names=project_names,
                                                        feature_names=feature_names,
                                                        targets=targets_abs,
                                                        scenarios=scens)
        sol_rn = ConservationPlanning.solve_plan(prob,
                                                 ConservationPlanning.CVaRPortfolioObjective(scen.portfolio_budget;
                                                                                             alpha=tail_alpha,
                                                                                             lambda=0.0);
                                                 optimizer=HiGHS.Optimizer,
                                                 decision_type=:proportion,
                                                 silent=true)
        sol_bal = ConservationPlanning.solve_plan(prob,
                                                  ConservationPlanning.CVaRPortfolioObjective(scen.portfolio_budget;
                                                                                              alpha=tail_alpha,
                                                                                              lambda=0.5);
                                                  optimizer=HiGHS.Optimizer,
                                                  decision_type=:proportion,
                                                  silent=true)
        sol_cvar = ConservationPlanning.solve_plan(prob,
                                                   ConservationPlanning.CVaRPortfolioObjective(scen.portfolio_budget;
                                                                                               alpha=tail_alpha,
                                                                                               lambda=1.0);
                                                   optimizer=HiGHS.Optimizer,
                                                   decision_type=:proportion,
                                                   silent=true)
        sol_rob = ConservationPlanning.solve_plan(prob,
                                                  ConservationPlanning.RobustMinShortfallObjective(scen.portfolio_budget);
                                                  optimizer=HiGHS.Optimizer,
                                                  decision_type=:proportion,
                                                  silent=true)
        # Compute scenario shortfalls for risk-neutral vs CVaR solution
        Tvec = targets_abs.amounts
        function _scenario_losses(x_vec)
            return Float64[sum(max(0.0, Tvec[j] - dot(view(Rs, :, j), x_vec)) / Tvec[j]
                               for j in 1:length(Tvec)) for Rs in scens]
        end
        losses_rn = _scenario_losses(sol_rn.selected)
        losses_cvar = _scenario_losses(sol_cvar.selected)
        k_tail = max(1, ceil(Int, tail_alpha * length(scens)))
        cvar_rn = mean(sort(losses_rn; rev=true)[1:k_tail])
        cvar_opt = mean(sort(losses_cvar; rev=true)[1:k_tail])
        return (;
                rho=Float64(rho_val),
                precedent_coupling,
                sol_risk_neutral=sol_rn,
                sol_cvar_balanced=sol_bal,
                sol_cvar_pure=sol_cvar,
                sol_robust_minimax=sol_rob,
                expected_loss_rn=mean(losses_rn),
                expected_loss_cvar=mean(losses_cvar),
                tail_cvar_rn=cvar_rn,
                tail_cvar_opt=cvar_opt,
                cvar_tail_reduction=cvar_rn > 0.0 ? (cvar_rn - cvar_opt) / cvar_rn : 0.0,
                worst_loss_rn=maximum(losses_rn),
                worst_loss_rob=sol_rob.objective_value)
    end

    port_seed = rand(rng, UInt64)
    port_rho_0 = _solve_portfolio_at_rho(0.0, port_seed)
    port_rho_base = _solve_portfolio_at_rho(scen.rho_tail, port_seed)
    port_rho_high = _solve_portfolio_at_rho(0.75, port_seed)
    port_precedent_shock = _solve_portfolio_at_rho(scen.rho_tail, port_seed;
                                                   precedent_coupling=true)

    stage_portfolio = (;
                       project_names,
                       feature_names,
                       project_costs,
                       budget=scen.portfolio_budget,
                       tail_alpha,
                       rho_zero=port_rho_0,
                       rho_baseline=port_rho_base,
                       rho_high=port_rho_high,
                       precedent_shock=port_precedent_shock)

    # ------------------------------------------------------------------
    # Stage 4: VOI Field-Trial Design (BACI vs RCT vs CI) & TA4 Triage
    # ------------------------------------------------------------------
    # 4A. EcologicalMonitoring BACI vs RCT vs CI statistical power + Christie2019 accuracy
    pwr_baci = EcologicalMonitoring.baci_power(; effect_size=0.45, sigma_obs=0.40,
                                               sigma_site=0.55, n_control=8, n_impact=8,
                                               n_before=4, n_after=4,
                                               alpha=scen.alpha_type1, paired=true)
    pwr_rct = EcologicalMonitoring.baci_power(; effect_size=0.45, sigma_obs=0.40,
                                              sigma_site=0.55, n_control=8, n_impact=8,
                                              n_before=1, n_after=4,
                                              alpha=scen.alpha_type1, paired=false)
    # Trial-design DecisionProblem over efficacy states (:effective, :marginal, :harmful)
    trial_actions = [:deploy_full_scale, :deploy_with_mitigation, :reject_intervention]
    trial_states = [:effective, :marginal, :harmful]
    Q_trial = Float64[80.0 15.0 -95.0;  # deploy_full_scale
                      62.0 34.0 -22.0;  # deploy_with_mitigation
                      0.0 5.0 10.0   # reject_intervention
                      ]
    trial_prior = Float64[0.42, 0.33, 0.25]
    dp_trial = DecisionAnalysis.DecisionProblem(DecisionAnalysis.PayoffTable(trial_actions,
                                                                             trial_states,
                                                                             Q_trial),
                                                DecisionAnalysis.FiniteBelief(trial_states,
                                                                              trial_prior);
                                                baseline=:reject_intervention)

    # Likelihood matrices calibrated to Christie2019 accuracy ordering: BACI > RCT > CI > After-only
    exp_baci = DecisionAnalysis.Experiment([0.84 0.14 0.05;
                                            0.12 0.72 0.15;
                                            0.04 0.14 0.80];
                                           signals=[:sig_pos, :sig_null, :sig_neg],
                                           states=trial_states, cost=4.5)
    exp_rct = DecisionAnalysis.Experiment([0.72 0.22 0.10;
                                           0.20 0.56 0.24;
                                           0.08 0.22 0.66];
                                          signals=[:sig_pos, :sig_null, :sig_neg],
                                          states=trial_states, cost=4.2)
    exp_ci = DecisionAnalysis.Experiment([0.52 0.34 0.26;
                                          0.32 0.38 0.34;
                                          0.16 0.28 0.40];
                                         signals=[:sig_pos, :sig_null, :sig_neg],
                                         states=trial_states, cost=1.8)
    exp_after = DecisionAnalysis.Experiment([0.42 0.38 0.35;
                                             0.36 0.34 0.35;
                                             0.22 0.28 0.30];
                                            signals=[:sig_pos, :sig_null, :sig_neg],
                                            states=trial_states, cost=0.8)

    evpi_trial = max(0.0, Float64(DecisionAnalysis.evpi(dp_trial)))
    evsi_baci = max(0.0, Float64(DecisionAnalysis.evsi(dp_trial, exp_baci)))
    evsi_rct = max(0.0, Float64(DecisionAnalysis.evsi(dp_trial, exp_rct)))
    evsi_ci = max(0.0, Float64(DecisionAnalysis.evsi(dp_trial, exp_ci)))
    evsi_after = max(0.0, Float64(DecisionAnalysis.evsi(dp_trial, exp_after)))

    # 4B. Ioannidis PPV & TA4 Verification Triage EVSI under Goodhart Decay
    ppv_underpowered_qrp = _ioannidis_ppv(0.5, scen.median_power_proxy, scen.alpha_type1,
                                          scen.bias_u_proxy)
    ppv_prereg_ta4 = _ioannidis_ppv(0.5, 0.80, scen.alpha_type1, 0.10)

    triage_actions = [:advance_to_field, :require_revision, :reject_claim]
    triage_states = [:sound_scalable, :fragile_lab_only, :unsound_qrp]
    Q_triage = Float64[75.0 -18.0 -85.0;  # advance_to_field
                       52.0 26.0 -12.0;  # require_revision
                       0.0 8.0 15.0   # reject_claim
                       ]
    p_uns = clamp(scen.unsound_rate, 0.05, 0.80)
    triage_prior = Float64[(1.0 - p_uns) * 0.62, (1.0 - p_uns) * 0.38, p_uns]
    dp_triage = DecisionAnalysis.DecisionProblem(DecisionAnalysis.PayoffTable(triage_actions,
                                                                              triage_states,
                                                                              Q_triage),
                                                 DecisionAnalysis.FiniteBelief(triage_states,
                                                                               triage_prior);
                                                 baseline=:reject_claim)

    # Fine channel: deep independent TA4 analytical re-analysis
    L_deep = Float64[0.88 0.20 0.06;
                     0.10 0.64 0.18;
                     0.02 0.16 0.76]
    # Coarse channel: automated FAIR metadata/container upload check (exact garbling of deep)
    G_garble = Float64[0.75 0.45 0.25;
                       0.20 0.40 0.35;
                       0.05 0.15 0.40]
    L_auto_c1 = G_garble * L_deep

    exp_deep = DecisionAnalysis.Experiment(L_deep;
                                           signals=[:pass_sound, :flag_fragile,
                                                    :fail_unsound],
                                           states=triage_states, cost=3.5)
    exp_auto_c1 = DecisionAnalysis.Experiment(L_auto_c1;
                                              signals=[:pass_sound, :flag_fragile,
                                                       :fail_unsound],
                                              states=triage_states, cost=0.3)

    evpi_triage = max(0.0, Float64(DecisionAnalysis.evpi(dp_triage)))
    evsi_deep = max(0.0, Float64(DecisionAnalysis.evsi(dp_triage, exp_deep)))
    evsi_auto_c1 = max(0.0, Float64(DecisionAnalysis.evsi(dp_triage, exp_auto_c1)))
    garbling_witness = DecisionAnalysis.is_garbling_of(exp_auto_c1, exp_deep)
    auto_is_garbling = garbling_witness !== nothing

    # Goodhart gaming decay of automated screen across review cycles 1..5
    uninformative = fill(1.0 / 3.0, 3, 3)
    goodhart_cycles = collect(1:5)
    evsi_auto_by_cycle = Float64[]
    for c in goodhart_cycles
        w_info = exp(-scen.gaming_decay * (c - 1))
        Lc = w_info .* L_auto_c1 .+ (1.0 - w_info) .* uninformative
        exp_c = DecisionAnalysis.Experiment(Lc;
                                            signals=[:pass_sound, :flag_fragile,
                                                     :fail_unsound],
                                            states=triage_states, cost=0.3)
        push!(evsi_auto_by_cycle,
              max(0.0, Float64(DecisionAnalysis.evsi(dp_triage, exp_c))))
    end

    stage_verification = (;
                          baci_power=pwr_baci,
                          rct_power=pwr_rct,
                          trial_problem=dp_trial,
                          evpi_trial,
                          evsi_baci,
                          evsi_rct,
                          evsi_ci,
                          evsi_after,
                          enbs_baci=evsi_baci - exp_baci.cost,
                          enbs_rct=evsi_rct - exp_rct.cost,
                          enbs_ci=evsi_ci - exp_ci.cost,
                          enbs_after=evsi_after - exp_after.cost,
                          ppv_underpowered_qrp,
                          ppv_prereg_ta4,
                          triage_problem=dp_triage,
                          exp_deep_reanalysis=exp_deep,
                          exp_automated_screen=exp_auto_c1,
                          garbling_matrix=G_garble,
                          garbling_witness,
                          auto_is_garbling_of_deep=auto_is_garbling,
                          evpi_triage,
                          evsi_deep_reanalysis=evsi_deep,
                          evsi_automated_cycle1=evsi_auto_c1,
                          enbs_deep_reanalysis=evsi_deep - exp_deep.cost,
                          goodhart_cycles,
                          evsi_auto_by_cycle)

    # ------------------------------------------------------------------
    # Stage 5: Top-Level Programme Governance Decision & Info-Gap
    # ------------------------------------------------------------------
    gov_actions = [:status_quo_unverified,
                   :instrumental_high_leverage,
                   :precautionary_moratorium,
                   :cvar_diversified_baci_triage,
                   :plural_adaptive_gated_portfolio]

    # 4 systemic governance uncertainty states combining tail correlation & precedent coupling:
    gov_states = [:low_corr_independent,
                  :high_corr_independent,
                  :low_corr_precedent_shock,
                  :high_corr_precedent_shock]
    corr_part = [:low_corr, :high_corr, :low_corr, :high_corr]
    prec_part = [:independent, :independent, :coupled_shock, :coupled_shock]

    # Utilities grounded in portfolio CVaR performance, BACI/TA4 verification gain, and plural legitimacy
    Q_gov = Float64[44.0 26.0 18.0 4.0;   # status_quo_unverified (Pullin2004 anecdote + upload-only)
                    82.0 58.0 24.0 -6.0;   # instrumental_high_leverage (high return if calm, severe shock failure)
                    56.0 52.0 54.0 48.0;   # precautionary_moratorium (safe floor, forfeits ecological persistence)
                    74.0 66.0 60.0 50.0;   # cvar_diversified_baci_triage (diversified + verified, single-frame risk)
                    77.0 71.0 69.0 62.0    # plural_adaptive_gated_portfolio (CVaR + BACI + TA4 triage + TA5 plural gates)
                    ]

    gov_payoff = DecisionAnalysis.PayoffTable(gov_actions, gov_states, Q_gov)
    gov_prior = Float64[0.30, 0.25, 0.20, 0.25]
    gov_belief = DecisionAnalysis.FiniteBelief(gov_states, gov_prior)
    gov_credal = DecisionAnalysis.CredalSet(gov_states,
                                            [gov_prior,
                                             [0.55, 0.25, 0.12, 0.08],
                                             [0.10, 0.20, 0.25, 0.45],
                                             [0.20, 0.45, 0.10, 0.25]])

    dp_gov = DecisionAnalysis.DecisionProblem(gov_payoff, gov_belief;
                                              baseline=:status_quo_unverified)
    dp_gov_credal = DecisionAnalysis.DecisionProblem(gov_payoff, gov_credal;
                                                     baseline=:status_quo_unverified)

    gov_meu = DecisionAnalysis.decide(dp_gov, DecisionAnalysis.MaxExpectedUtility())
    gov_mmr = DecisionAnalysis.decide(dp_gov, DecisionAnalysis.MinimaxRegret())
    gov_gmm = DecisionAnalysis.decide(dp_gov_credal, DecisionAnalysis.GammaMaximin())
    gov_eadm = DecisionAnalysis.decide(dp_gov_credal, DecisionAnalysis.EAdmissible())
    gov_cvar = DecisionAnalysis.decide(dp_gov,
                                       DecisionAnalysis.DecisionRule(DecisionAnalysis.CVaR(0.25);
                                                                     name=:CVaR25))
    gov_infogap = DecisionAnalysis.info_gap_robustness(dp_gov, 60.0)

    evpi_gov = max(0.0, Float64(DecisionAnalysis.evpi(dp_gov)))
    evppi_corr = max(0.0, Float64(DecisionAnalysis.evppi(dp_gov, corr_part)))
    evppi_prec = max(0.0, Float64(DecisionAnalysis.evppi(dp_gov, prec_part)))

    stage_governance = (;
                        payoff=gov_payoff,
                        belief=gov_belief,
                        credal=gov_credal,
                        problem=dp_gov,
                        credal_problem=dp_gov_credal,
                        meu=gov_meu,
                        minimax_regret=gov_mmr,
                        gamma_maximin=gov_gmm,
                        e_admissible=gov_eadm,
                        cvar25=gov_cvar,
                        info_gap=gov_infogap)

    rec_action = DecisionAnalysis.first_choice(gov_meu)

    metrics = Dict{Symbol,Float64}(:cooke_dm_calibration => cooke_res.dm_calibration,
                                   :cooke_dm_information => cooke_res.dm_information_seed,
                                   :cooke_dm_combined_score => cooke_res.dm_combined_score,
                                   :cooke_ew_combined_score => cooke_res.ew_combined_score,
                                   :cooke_unsound_median =>
                                       cooke_res.dm_target_quantiles[1, 2],
                                   :cooke_tail_corr_median =>
                                       cooke_res.dm_target_quantiles[2, 2],
                                   :mcda_distinct_frame_winners =>
                                       Float64(n_distinct_frame_winners),
                                   :mcda_rank_reversal => has_rank_reversal ? 1.0 : 0.0,
                                   :cvar_tail_loss_rho0 => port_rho_0.tail_cvar_opt,
                                   :cvar_tail_loss_baseline => port_rho_base.tail_cvar_opt,
                                   :cvar_tail_loss_rho_high => port_rho_high.tail_cvar_opt,
                                   :cvar_tail_loss_precedent_shock =>
                                       port_precedent_shock.tail_cvar_opt,
                                   :cvar_tail_reduction_baseline =>
                                       port_rho_base.cvar_tail_reduction,
                                   :baci_analytical_power => pwr_baci.power,
                                   :rct_analytical_power => pwr_rct.power,
                                   :ioannidis_ppv_underpowered_qrp => ppv_underpowered_qrp,
                                   :ioannidis_ppv_prereg_ta4 => ppv_prereg_ta4,
                                   :goodhart_evsi_cycle1 => evsi_auto_by_cycle[1],
                                   :goodhart_evsi_cycle5 => evsi_auto_by_cycle[end],
                                   :gov_meu_utility => maximum(gov_meu.scores),
                                   :gov_info_gap_best_horizon =>
                                       maximum(gov_infogap.robustness))

    voi_summary = Dict{Symbol,Float64}(:evpi_governance => evpi_gov,
                                       :evppi_tail_correlation => evppi_corr,
                                       :evppi_precedent_coupling => evppi_prec,
                                       :evpi_trial_design => evpi_trial,
                                       :evsi_baci_trial => evsi_baci,
                                       :evsi_rct_trial => evsi_rct,
                                       :evsi_ci_trial => evsi_ci,
                                       :evsi_after_only_trial => evsi_after,
                                       :enbs_baci_trial => evsi_baci - exp_baci.cost,
                                       :enbs_rct_trial => evsi_rct - exp_rct.cost,
                                       :enbs_ci_trial => evsi_ci - exp_ci.cost,
                                       :evpi_verification_triage => evpi_triage,
                                       :evsi_deep_reanalysis => evsi_deep,
                                       :evsi_automated_upload_c1 => evsi_auto_c1,
                                       :evsi_automated_upload_c5 => evsi_auto_by_cycle[end],
                                       :enbs_deep_reanalysis => evsi_deep - exp_deep.cost)

    stages = (;
              scenario=scen,
              elicitation=stage_elicitation,
              mcda=stage_mcda,
              portfolio=stage_portfolio,
              verification=stage_verification,
              governance=stage_governance)

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end
