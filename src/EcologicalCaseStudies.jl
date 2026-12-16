module EcologicalCaseStudies

using LinearAlgebra
using Random
using Statistics

using AdaptiveManagement: AdaptiveManagement
using AssistedAdaptationDesign: AssistedAdaptationDesign
using BayesianNetworkLearning: BayesianNetworkLearning
using BiodiversityMetrics: BiodiversityMetrics
using BipartiteEcologicalNetworks: BipartiteEcologicalNetworks
using CausalLoopDiagrams: CausalLoopDiagrams
using CellularAutomataCore: CellularAutomataCore
using CommunityMatrices: CommunityMatrices
using ConservationPlanning: ConservationPlanning
using DecisionAnalysis: DecisionAnalysis, shadow_cost_curve
using Distributions: Distributions
using DynamicalResilience: DynamicalResilience
using EcologicalCausalInference: EcologicalCausalInference
using EcologicalDistributionModels: EcologicalDistributionModels
using EcologicalInterfaces: EcologicalInterfaces
using EcologicalMetaAnalysis: EcologicalMetaAnalysis
using EcologicalMonitoring: EcologicalMonitoring
using EcologicalSensitivity: EcologicalSensitivity
using EcosystemEnergetics: EcosystemEnergetics
using EffectivePopulationSize: EffectivePopulationSize
using ExpertElicitation: ExpertElicitation
using FoodWebDynamics: FoodWebDynamics
using HiGHS: HiGHS
using LandscapeConnectivity: LandscapeConnectivity
using LandscapeDisturbance: LandscapeDisturbance
using LogicalEcologicalNetworks: LogicalEcologicalNetworks
using MatrixProjectionModels: MatrixProjectionModels
using ModelProvenance: ModelProvenance, VALID_EVIDENCE_GRADES, VALID_GAP_CLASSES,
    VALID_UNCERTAINTY_AXES, VALID_COMMITMENT_LAYERS, VALID_CONTESTATION_DIMENSIONS,
    LiteratureParameter, KnowledgeGap, EvidenceLedger, ConceptualCommitment,
    CommitmentLedger, verify_provenance, verify_commitments, parameter_value,
    parameter_interval, knowledge_gaps_for, evidence_table, knowledge_gap_table,
    commitments_table, render_commitments_markdown, annotate_consequential_commitments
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
include("cases/case16_causal_meta_voi_synthesis.jl")
include("cases/case17_contested_biodiversity_trolley.jl")
include("cases/case18_logical_dryland_and_marsh_resilience.jl")
include("cases/case19_srs_corridor_colonization_credits.jl")
include("cases/case20_palau_coral_heat_tolerance.jl")
include("cases/case21_mexico_pes_targeting.jl")
include("cases/case22_elwha_riparian_dam_removal.jl")
include("cases/case23_pygmy_possum_genetic_rescue.jl")
include("cases/case24_palmyra_eradication_plant_release.jl")
include("cases/case25_bef_china_host_parasitoid.jl")
include("cases/case26_virginia_eelgrass_service_recovery.jl")
include("cases/case27_wns_probiotic_field_trial.jl")
include("cases/case28_mallard_adaptive_harvest_learning.jl")
include("cases/case29_restoration_mean_variability.jl")
include("cases/case30_puget_sound_qualitative_watershed.jl")
include("wave7_audits.jl")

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

export VALID_EVIDENCE_GRADES, VALID_GAP_CLASSES, VALID_UNCERTAINTY_AXES,
    VALID_COMMITMENT_LAYERS, VALID_CONTESTATION_DIMENSIONS, VALID_CASE_CATEGORIES,
    LiteratureParameter, KnowledgeGap, EvidenceLedger, ConceptualCommitment,
    CommitmentLedger, CaseStudySpec,
    CaseStudyResult, list_case_studies, published_case_studies, exploratory_case_studies,
    case_study_category, case_study_spec, parameter_value,
    parameter_interval, knowledge_gaps_for, evidence_table, knowledge_gap_table,
    verify_provenance, verify_commitments, commitments_table, render_commitments_markdown,
    annotate_consequential_commitments,
    ResilienceGuardrail, ProxyChannelSpec, ProxyChannelReport,
    ResilienceSideEffectAudit, audit_resilience_side_effects, shadow_cost_curve,
    resilience_audit_table, export_resilience_guardrail_certificate,
    export_case_voi_certificate, export_case_robust_voi_certificate,
    export_case_conception_certificate,
    certify_case_study,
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
    run_resilience_side_effects,
    # Case 16
    causal_meta_voi_synthesis_spec, causal_meta_voi_synthesis_scenario,
    run_causal_meta_voi_synthesis,
    # Case 17
    contested_biodiversity_trolley_spec, contested_biodiversity_trolley_scenario,
    run_contested_biodiversity_trolley,
    # Case 18
    logical_dryland_and_marsh_resilience_spec, logical_dryland_and_marsh_resilience_scenario,
    run_logical_dryland_and_marsh_resilience,
    # Case 19 (Published)
    srs_corridor_colonization_credits_spec, srs_corridor_colonization_credits_scenario,
    run_srs_corridor_colonization_credits,
    # Case 20 (Published)
    palau_coral_heat_tolerance_spec, palau_coral_heat_tolerance_scenario,
    run_palau_coral_heat_tolerance,
    # Case 21 (Published)
    mexico_pes_targeting_spec, mexico_pes_targeting_scenario,
    run_mexico_pes_targeting,
    # Case 22 (Published)
    elwha_riparian_dam_removal_spec, elwha_riparian_dam_removal_scenario,
    run_elwha_riparian_dam_removal,
    # Case 23 (Published)
    pygmy_possum_genetic_rescue_spec, pygmy_possum_genetic_rescue_scenario,
    run_pygmy_possum_genetic_rescue,
    # Case 24 (Published)
    palmyra_eradication_plant_release_spec, palmyra_eradication_plant_release_scenario,
    run_palmyra_eradication_plant_release,
    # Case 25 (Published)
    bef_china_host_parasitoid_spec, bef_china_host_parasitoid_scenario,
    run_bef_china_host_parasitoid,
    # Case 26 (Published)
    virginia_eelgrass_service_recovery_spec, virginia_eelgrass_service_recovery_scenario,
    run_virginia_eelgrass_service_recovery,
    # Case 27 (Published)
    wns_probiotic_field_trial_spec, wns_probiotic_field_trial_scenario,
    run_wns_probiotic_field_trial,
    # Case 28 (Published)
    mallard_adaptive_harvest_learning_spec, mallard_adaptive_harvest_learning_scenario,
    run_mallard_adaptive_harvest_learning,
    # Case 29 (Published)
    restoration_mean_variability_spec, restoration_mean_variability_scenario,
    run_restoration_mean_variability,
    # Case 30 (Published)
    puget_sound_qualitative_watershed_spec, puget_sound_qualitative_watershed_scenario,
    run_puget_sound_qualitative_watershed

end # module EcologicalCaseStudies
