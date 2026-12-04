module EcologicalCaseStudies

using LinearAlgebra
using Random
using Statistics

using AdaptiveManagement: AdaptiveManagement
using BayesianNetworkLearning: BayesianNetworkLearning
using BiodiversityMetrics: BiodiversityMetrics
using BipartiteEcologicalNetworks: BipartiteEcologicalNetworks
using CellularAutomataCore: CellularAutomataCore
using CommunityMatrices: CommunityMatrices
using ConservationPlanning: ConservationPlanning
using DecisionAnalysis: DecisionAnalysis, shadow_cost_curve
using Distributions: Distributions
using DynamicalResilience: DynamicalResilience
using EcologicalDistributionModels: EcologicalDistributionModels
using EcologicalInterfaces: EcologicalInterfaces
using EcologicalMonitoring: EcologicalMonitoring
using EcosystemEnergetics: EcosystemEnergetics
using EffectivePopulationSize: EffectivePopulationSize
using ExpertElicitation: ExpertElicitation
using FoodWebDynamics: FoodWebDynamics
using HiGHS: HiGHS
using LandscapeConnectivity: LandscapeConnectivity
using LandscapeDisturbance: LandscapeDisturbance
using MatrixProjectionModels: MatrixProjectionModels
using ModelProvenance: ModelProvenance, VALID_EVIDENCE_GRADES, VALID_GAP_CLASSES,
    VALID_UNCERTAINTY_AXES, LiteratureParameter, KnowledgeGap, EvidenceLedger,
    verify_provenance, parameter_value, parameter_interval, knowledge_gaps_for,
    evidence_table, knowledge_gap_table
using PopulationViability: PopulationViability
using ResilienceCore: ResilienceCore
using SocioEcologicalGames: SocioEcologicalGames
using WildlifeEpidemiology: WildlifeEpidemiology

include("provenance.jl")
include("resilience_audit.jl")

include("cases/case01_wildfire_watershed.jl")
include("cases/case02_wildlife_disease_shield.jl")
include("cases/case03_transboundary_fisheries.jl")
include("cases/case04_pollinator_tipping.jl")
include("cases/case05_ash_dieback.jl")
include("cases/case06_bumblebee_microbiome.jl")
include("cases/case07_octopus_blue_crab.jl")
include("cases/case08_yellowstone_wolves.jl")
include("cases/case09_uk_beavers.jl")
include("cases/case10_oak_woodlands.jl")
include("cases/case11_futuremoss_peatlands.jl")
include("cases/case12_marram_dunes.jl")
include("cases/case13_aquaadapt_charr.jl")
include("cases/case14_portfolio_governance.jl")
include("cases/case15_resilience_side_effects.jl")

# Optional extension hook stubs (implemented in ext/ when optional packages are loaded)
"""
    certify_case_study(result::CaseStudyResult; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesCategoricalEcologyExt`
when `CategoricalEcology.jl` is loaded. Exports exact rational certificates and checks
compositional invariants against the audited Lean 4.30 kernel where applicable.
"""
function certify_case_study end

"""
    couple_ash_dieback_simulator(args...; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesAshDiebackExt` when
`AshDieback.jl` (CeCILL v2.1) is loaded, coupling the live stand-scale *Hymenoscyphus
fraxineus* epidemic simulator into Case Study 05.
"""
function couple_ash_dieback_simulator end

"""
    couple_aeolis_dune_simulator(args...; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesAeolisExt` when
`Aeolis.jl` (GPLv3+) is loaded, coupling live aeolian sediment transport into Case Study 12.
"""
function couple_aeolis_dune_simulator end

"""
    couple_powdery_mildew_simulator(args...; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesPowderyMildewExt` when
`PowderyMildew.jl` is loaded, coupling the live *Erysiphe alphitoides* ODE simulator into
Case Study 10.
"""
function couple_powdery_mildew_simulator end

"""
    couple_chytrid_simulator(args...; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesChytridiomycosisExt` when
`Chytridiomycosis.jl` is loaded, coupling live *Bd*/*Bsal* epidemiological models into
Case Study 02.
"""
function couple_chytrid_simulator end

"""
    couple_qtlsim_genetics(args...; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesQTLSimExt` when
`QTLSim.jl` (GPLv3+) is loaded, coupling individual-based quantitative genetics and
minimum-kinship captive pairing into conservation-genetics case studies.
"""
function couple_qtlsim_genetics end

"""
    case_meta_transfer_audit(case_id::Symbol = :futuremoss_peatlands; kwargs...)
    case_meta_transfer_audit(result::CaseStudyResult; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesMetaAnalysisExt` when
`EcologicalMetaAnalysis.jl` is loaded. Audits site-level random-effects prediction intervals,
cross-taxon proxy transfer envelopes, and Ioannidis Positive Predictive Value (`ioannidis_ppv`)
on verified case-study parameters (notably Case 11 and Case 14).
"""
function case_meta_transfer_audit end

"""
    case_causal_trial_audit(case_id::Symbol = :portfolio_governance; kwargs...)
    case_causal_trial_audit(result::CaseStudyResult; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesCausalInferenceExt` when
`EcologicalCausalInference.jl` is loaded. Calibrates Control–Impact (`:ci`), BACI (`:baci`),
Synthetic Control (`:synthetic_control`), and Randomised Controlled Trial (`:rct`) designs
into `DecisionAnalysis.Experiment` channels via `causal_design_experiment` and evaluates
exact `evsi`, `enbs`, and Blackwell deficiency (notably for Case 14).
"""
function case_causal_trial_audit end

"""
    case_breeding_design_audit(case_id::Symbol = :aquaadapt_charr; kwargs...)
    case_breeding_design_audit(result::CaseStudyResult; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesAssistedAdaptationExt` when
`AssistedAdaptationDesign.jl` is loaded. Links conservation-breeding case studies (notably
Case 13 AquaAdapt and Case 11 FutureMoss) to multi-generation `SelectionProgramme` dynamics
(with Bulmer variance erosion and Falconer ``G \\times E`` captive-to-wild attenuation) and
Ryman–Laikre `optimal_broodstock_split` refuge optimisation.
"""
function case_breeding_design_audit end

"""
    case_sensitivity_vs_voi_audit(case_id::Symbol = :futuremoss_peatlands; kwargs...)
    case_sensitivity_vs_voi_audit(result::CaseStudyResult; kwargs...)

Optional weak-dependency hook implemented by `EcologicalCaseStudiesSensitivityExt` when
`EcologicalSensitivity.jl` is loaded. Runs `compare_sensitivity_vs_voi` and second-order
`mc2d_sensitivity` on Case 11 / Case 13 two-dimensional Monte Carlo outputs to expose
variance-sensitivity versus Value-of-Information priority inversions.
"""
function case_sensitivity_vs_voi_audit end

export VALID_EVIDENCE_GRADES, VALID_GAP_CLASSES, VALID_UNCERTAINTY_AXES,
    LiteratureParameter, KnowledgeGap, EvidenceLedger, CaseStudySpec,
    CaseStudyResult, list_case_studies, case_study_spec, parameter_value,
    parameter_interval, knowledge_gaps_for, evidence_table, knowledge_gap_table,
    verify_provenance, ResilienceGuardrail, ProxyChannelSpec, ProxyChannelReport,
    ResilienceSideEffectAudit, audit_resilience_side_effects, shadow_cost_curve,
    resilience_audit_table, export_resilience_guardrail_certificate, certify_case_study,
    couple_ash_dieback_simulator, couple_aeolis_dune_simulator,
    couple_powdery_mildew_simulator, couple_chytrid_simulator, couple_qtlsim_genetics,
    case_meta_transfer_audit, case_causal_trial_audit, case_breeding_design_audit,
    case_sensitivity_vs_voi_audit,
    # Case 01
    wildfire_watershed_spec, wildfire_watershed_scenario, run_wildfire_watershed,
    # Case 02
    wildlife_disease_shield_spec, wildlife_disease_shield_scenario,
    run_wildlife_disease_shield,
    # Case 03
    transboundary_fisheries_spec, transboundary_fisheries_scenario,
    run_transboundary_fisheries,
    # Case 04
    pollinator_tipping_spec, pollinator_tipping_scenario, run_pollinator_tipping,
    # Case 05
    ash_dieback_spec, ash_dieback_scenario, run_ash_dieback,
    # Case 06
    bumblebee_microbiome_spec, bumblebee_microbiome_scenario, run_bumblebee_microbiome,
    # Case 07
    octopus_blue_crab_spec, octopus_blue_crab_scenario, run_octopus_blue_crab,
    # Case 08
    yellowstone_wolves_spec, yellowstone_wolves_scenario, run_yellowstone_wolves,
    # Case 09
    uk_beavers_spec, uk_beavers_scenario, run_uk_beavers,
    # Case 10
    oak_woodlands_spec, oak_woodlands_scenario, run_oak_woodlands,
    # Case 11
    futuremoss_peatlands_spec, futuremoss_peatlands_scenario, run_futuremoss_peatlands,
    # Case 12
    marram_dunes_spec, marram_dunes_scenario, run_marram_dunes,
    # Case 13
    aquaadapt_charr_spec, aquaadapt_charr_scenario, run_aquaadapt_charr,
    # Case 14
    portfolio_governance_spec, portfolio_governance_scenario, run_portfolio_governance,
    # Case 15
    resilience_side_effects_spec, resilience_side_effects_scenario,
    run_resilience_side_effects

end # module EcologicalCaseStudies
