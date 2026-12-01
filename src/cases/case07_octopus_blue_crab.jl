# Case Study 07: Adriatic Octopus vulgaris - Callinectes sapidus Biocontrol
#
# Integrates FoodWebDynamics, CommunityMatrices, ResilienceCore, CellularAutomataCore,
# EcologicalMonitoring, AdaptiveManagement, and DecisionAnalysis to evaluate native
# predator protection, artificial reefs, paralarval stocking (Emilia-Romagna Octo-Blu),
# and mechanical crab trapping under Hydra cannibalism rebounds, salinity refuges,
# and MI-vs-EVSI monitoring rank reversal.

const _CASE07_KEY_CITATIONS = String["Falco2025", "Fernandez2025", "ArechavalaLopez2019",
                                     "Zaragoza2026", "RoaUreta2021", "Marchessaux2023",
                                     "Shauer2026", "Grosholz2021", "Abrams2009",
                                     "Prado2024", "Clavero2022", "Mancinelli2017",
                                     "Mancinelli2021", "Mancinelli2024", "Cannarozzi2023",
                                     "Cilenti2024", "Castriota2022", "Castriota2024",
                                     "Katsanevakis2006", "Mangold1983", "Hines2007",
                                     "Livore2025", "Garside2015", "Noe2018", "Baba2024",
                                     "Powell2022", "Raymond2020"]

const _CASE07_ACTIONS = Symbol[:no_intervention, :octopus_fishery_closure,
                               :adult_biased_crab_trapping, :inlet_targeted_combined,
                               :paralarval_stocking]

"""
    octopus_blue_crab_spec() -> CaseStudySpec

Return the complete literature-backed specification for Case Study 07
(`07_octopus_blue_crab_biocontrol`): Adriatic *Octopus vulgaris* protection, inlet den
enhancement, and paralarval stocking versus targeted mechanical trapping for controlling
invasive Atlantic blue crabs (*Callinectes sapidus*) threatening native clam beds
(*Ruditapes* spp.).

All 17 [`LiteratureParameter`](@ref) entries (9 `:empirical`, 2 `:proxy_taxon`, and 6
`:knowledge_gap`) and 6 [`KnowledgeGap`](@ref) entries trace to verified primary sources
in `vignettes/references.bib`.
"""
function octopus_blue_crab_spec()
    params = LiteratureParameter[LiteratureParameter(:octo_adult_soft_intake_g_d,
                                                     "Captive adult O. vulgaris blue-crab soft-tissue intake",
                                                     415.0, 272.0, 415.0, "g day^-1",
                                                     :empirical, ["Falco2025"],
                                                     "Western Mediterranean captive trials (15 octopuses, 18 C, salinity 36.5)",
                                                     "415 g/d in ~2 kg adults; 272 g/d mean in ~1 kg subadults (329/299/190 g/d across small/large/XL crabs). Upper capacity only, not field kill rate."),
                                 LiteratureParameter(:crab_soft_tissue_fraction,
                                                     "Edible soft-tissue fraction of whole C. sapidus wet mass",
                                                     0.539, 0.443, 0.635, "proportion",
                                                     :empirical, ["Falco2025"],
                                                     "Mediterranean Callinectes sapidus",
                                                     "53.9 +/- 9.6% of whole-crab wet mass used to convert soft-tissue consumption into whole-crab equivalents."),
                                 LiteratureParameter(:octo_settled_density_ha,
                                                     "Natural settled O. vulgaris coastal density",
                                                     5.25, 1.4, 10.9, "ind ha^-1",
                                                     :empirical,
                                                     ["ArechavalaLopez2019",
                                                      "Katsanevakis2006"],
                                                     "Mallorca coastal reefs (PIT-tag SCR, 72 tagged) and Eastern Mediterranean SCUBA transects",
                                                     "Declined from 8.0 (5.8-10.9) to 2.5 (1.4-4.2) ind/ha over 6 months; loss confounds mortality and emigration."),
                                 LiteratureParameter(:octo_activity_radius_m,
                                                     "Settled O. vulgaris median activity radius around dens",
                                                     121.8, 94.3, 152.7, "m", :empirical,
                                                     ["ArechavalaLopez2019"],
                                                     "Mallorca PIT-tag open spatial capture-recapture",
                                                     "Median activity radius 121.8 m (95% CI 94.3-152.7 m, ~4.6 ha home range), defining coastal reef foraging scale."),
                                 LiteratureParameter(:octo_semelparous_lifespan_mo,
                                                     "O. vulgaris semelparous lifespan",
                                                     16.0, 12.0, 20.0, "months", :empirical,
                                                     ["Zaragoza2026", "Mangold1983"],
                                                     "Balearic Islands and Western Mediterranean",
                                                     "12-20 month semelparous life cycle (74,985-291,759 oocytes per female); post-brooding senescence dissipates single-pulse stocking gains."),
                                 LiteratureParameter(:octo_diet_shift_ml_cm,
                                                     "O. vulgaris mantle length at ontogenetic diet shift",
                                                     11.0, 10.0, 12.0, "cm ML", :empirical,
                                                     ["Zaragoza2026"],
                                                     "Balearic Islands Western Mediterranean",
                                                     "Ontogenetic diet shift toward finfish and generalist prey near ~11 cm mantle length limits crustacean specialisation."),
                                 LiteratureParameter(:crab_winter_juv_density_m2,
                                                     "Early juvenile C. sapidus winter lagoon density",
                                                     15.0, 7.0, 23.0, "ind m^-2",
                                                     :empirical,
                                                     ["Marchessaux2023", "Shauer2026",
                                                      "Mancinelli2024"],
                                                     "Mediterranean and Adriatic lagoonal surveys (Sicily, Lesina, Northern Adriatic)",
                                                     "15 +/- 8 ind m^-2 winter juvenile recruitment pulses across Mediterranean lagoons with pronounced Adriatic spatial heterogeneity."),
                                 LiteratureParameter(:crab_ovigerous_fecundity_m,
                                                     "Clutch fecundity of migrating ovigerous C. sapidus females",
                                                     1.575, 0.99, 2.16, "million eggs",
                                                     :empirical,
                                                     ["Marchessaux2023", "Hines2007",
                                                      "Fernandez2025"],
                                                     "Mediterranean Sea coastal migration corridors",
                                                     "Sept-Oct seaward-migrating ovigerous females carry 0.99-2.16 million eggs; wild O. vulgaris predation confirmed on 4 migrating females."),
                                 LiteratureParameter(:prado_d15n_fractionation_bias,
                                                     "Experimental delta15N trophic fractionation shift for blue-crab diet",
                                                     -1.1, -1.5, -0.5, "permil", :empirical,
                                                     ["Prado2024"],
                                                     "Ebro Delta open coastal waters",
                                                     "-1.1 permil fractionation shift (opposite to canonical +3.4 permil enrichment), degrading uncorrected stable-isotope diet monitoring EVSI."),
                                 LiteratureParameter(:shepherd_overcomp_beta,
                                                     "Shepherd stock-recruitment overcompensation exponent for O. vulgaris",
                                                     1.8, 1.1, 2.2, "dimensionless",
                                                     :proxy_taxon, ["RoaUreta2021"],
                                                     "Asturias Bay of Biscay 19-season depletion models (Atlantic stock proxy)",
                                                     "Strong overcompensatory Shepherd recruitment indicating shelter/den limitation; transferred as Atlantic stock proxy to Adriatic O. vulgaris."),
                                 LiteratureParameter(:crab_size_refuge_cw_mm,
                                                     "Carapace-width prey size refuge from subadult octopus predation",
                                                     70.0, 60.0, 85.0, "mm CW",
                                                     :proxy_taxon,
                                                     ["Livore2025", "Falco2025"],
                                                     "Octopus tehuelchus-Carcinus maenas experiments (proxy) + Falco2025 XL C. sapidus",
                                                     "~70 mm CW refuge with larger crabs counter-attacking and using sandy burial refuge, corroborated by declining subadult O. vulgaris intake on XL crabs."),
                                 LiteratureParameter(:field_crab_diet_share,
                                                     "Realised field C. sapidus diet share and functional-response curvature",
                                                     0.45, 0.15, 0.85, "proportion",
                                                     :knowledge_gap,
                                                     ["Falco2025", "Fernandez2025",
                                                      "Zaragoza2026", "Baba2024"],
                                                     "Unmeasured in wild Adriatic O. vulgaris populations",
                                                     "Captive trials and 3 wild sightings do not identify field diet fraction, Type-II vs Type-III switching, or non-target clam grazing."),
                                 LiteratureParameter(:salinity_habitat_overlap,
                                                     "Spatio-temporal overlap between marine O. vulgaris and lagoonal C. sapidus",
                                                     0.45, 0.15, 0.85, "proportion",
                                                     :knowledge_gap,
                                                     ["Garside2015", "ArechavalaLopez2019",
                                                      "Marchessaux2023", "Shauer2026"],
                                                     "Unmeasured in northern Adriatic lagoon-barrier complexes",
                                                     "Stenohaline marine O. vulgaris cannot persist inside warm brackish inner-lagoon crab nurseries, restricting contact largely to tidal inlets."),
                                 LiteratureParameter(:paralarval_to_settled_survival,
                                                     "Paralarval-to-benthic-settlement survival of stocked O. vulgaris",
                                                     0.002, 0.0001, 0.02, "probability",
                                                     :knowledge_gap,
                                                     ["Powell2022", "Zaragoza2026",
                                                      "RoaUreta2021"],
                                                     "Unmeasured in Emilia-Romagna 2026 Octo-Blu pilot (~150,000 paralarvae)",
                                                     "No published release-to-settlement survival curve or BACI crab decline exists; paralarval culture carries severe welfare bottlenecks."),
                                 LiteratureParameter(:crab_cannibalism_kappa,
                                                     "Adult-on-juvenile cannibalism coefficient driving Hydra rebounds",
                                                     0.020, 0.004, 0.046, "ha ind^-1",
                                                     :knowledge_gap,
                                                     ["Grosholz2021", "Abrams2009",
                                                      "Hines2007"],
                                                     "Unmeasured in Adriatic C. sapidus (structural warning from Seadrift Lagoon C. maenas)",
                                                     "Strong adult-on-juvenile cannibalism creates a Seadrift-style Hydra rebound under adult-biased baited trapping."),
                                 LiteratureParameter(:illegal_unreported_octo_mort,
                                                     "Illegal or unreported fishing mortality on protected O. vulgaris",
                                                     0.004, 0.001, 0.012, "day^-1",
                                                     :knowledge_gap,
                                                     ["ArechavalaLopez2019", "Noe2018",
                                                      "Katsanevakis2006"],
                                                     "Unmeasured around Adriatic artificial reefs and no-take reserves",
                                                     "PIT-tag loss confounds mortality and emigration; MPA predator control relies critically on enforcement compliance."),
                                 LiteratureParameter(:adriatic_larval_immigration,
                                                     "External open-Adriatic crab larval advection flux",
                                                     0.80, 0.05, 2.50, "ind ha^-1 day^-1",
                                                     :knowledge_gap,
                                                     ["Shauer2026", "Marchessaux2023",
                                                      "Mancinelli2024", "Castriota2024",
                                                      "Clavero2022", "Mancinelli2021"],
                                                     "Unmeasured per lagoon across expanding Adriatic subpopulations",
                                                     "Open coastal megalopal advection can swamp local predator suppression even when local ovigerous females are intercepted.")]

    gaps = KnowledgeGap[KnowledgeGap(:octo_field_functional_response,
                                     :field_crab_diet_share,
                                     "Wild functional response (Holling II vs Type III switching) and realised diet share of O. vulgaris on C. sapidus versus native bivalves and finfish in the Adriatic.",
                                     "Prey switching onto native bivalves can reverse net clam-bed conservation outcomes from positive to negative even when octopus abundance rises.",
                                     "4-compartment trophic ODE with alternative bivalve grazing and FoodWebDynamics ATN community Jacobian analysis.",
                                     "Paired den-midden visual and DNA-metabarcoding diet surveys across local blue-crab and bivalve density gradients (avoiding uncorrected delta15N proxies).",
                                     :high),
                        KnowledgeGap(:octo_salinity_spatial_overlap,
                                     :salinity_habitat_overlap,
                                     "Realised spatial-temporal overlap between stenohaline marine O. vulgaris around coastal barriers and euryhaline C. sapidus inside brackish lagoons.",
                                     "Low overlap leaves the majority of juvenile crabs inside brackish refuges, rendering dispersed offshore reefs weak relative to tidal-inlet siting or balanced lagoon trapping.",
                                     "CellularAutomataCore 2D coastal-reef vs brackish-lagoon CA with GaussianKernel(1.22) matching 121.8 m activity radius, plus DecisionAnalysis overlap axis.",
                                     "Acoustic telemetry of O. vulgaris and C. sapidus paired with continuous salinity and temperature loggers across barrier-spit tidal inlets during Sept-Oct migrations.",
                                     :high),
                        KnowledgeGap(:octo_paralarval_stocking_survival,
                                     :paralarval_to_settled_survival,
                                     "Post-release paralarval-to-settled survival curve of hatchery-stocked O. vulgaris (Octo-Blu pilot) under coastal currents and Shepherd shelter crowding.",
                                     "Paralarval stocking outperforms simple fishery closure only if survival exceeds break-even thresholds under low shelter crowding, while carrying welfare burdens.",
                                     "Explicit Shepherd overcompensatory recruitment term in the 4-compartment ODE comparing stocking against fishery closure and inlet-targeted combined control.",
                                     "Statolith or genetic parentage marking of released Octo-Blu paralarvae coupled with BACI artificial-den PIT-tag capture-recapture over 18 months.",
                                     :high),
                        KnowledgeGap(:crab_hydra_cannibalism, :crab_cannibalism_kappa,
                                     "Strength of adult-on-juvenile cannibalism density dependence in Adriatic C. sapidus populations.",
                                     "Strong cannibalism creates a Seadrift-style Hydra rebound under adult-biased baited trapping, surging juvenile crab density and degrading CVaR(10%); highest single EVSI target.",
                                     "Explicit Ricker cannibalism term exp(-kappa_c * A) in trophic ODE, CVaR(10%) tail risk, EVMI weak-vs-strong Hydra contrast, and JuvenileTrapRatio EVSI.",
                                     "Multi-season size-structured juvenile quadrat surveys paired with controlled adult-removal vs size-balanced BACI trapping plots in Adriatic lagoons.",
                                     :high),
                        KnowledgeGap(:octo_illegal_fishing_mortality,
                                     :illegal_unreported_octo_mort,
                                     "Magnitude of illegal, unreported, or recreational fishing mortality on O. vulgaris occupying nearshore artificial dens and no-take reserves.",
                                     "High poaching erodes settled predator standing stock needed to depress blue-crab abundance and undermines fishery closure relative to mechanical crab harvests.",
                                     "Uncertain octopus loss rate in the trophic ODE and seasonal AdaptiveManagement MDP transition probabilities.",
                                     "Coupled acoustic telemetry (separating emigration from harvest) and anonymised creel and patrol compliance surveys around Adriatic barriers and MPAs.",
                                     :medium),
                        KnowledgeGap(:crab_adriatic_larval_openness,
                                     :adriatic_larval_immigration,
                                     "Relative share of local lagoon juvenile recruitment arriving from open-Adriatic megalopal advection versus locally spawned ovigerous females.",
                                     "High larval openness lowers bivalve returns across all local interventions yet yields lower EVSI than Hydra trap-ratio surveys despite higher Shannon mutual information.",
                                     "Explicit open-vs-closed uncertainty axis in EcologicalMonitoring ObservationChannel comparison demonstrating MI-vs-EVSI rank reversal.",
                                     "Biophysical hydrodynamic particle-tracking validated against genetic parentage and microchemistry of settling megalopae across Adriatic inlets.",
                                     :medium)]

    return CaseStudySpec(:octopus_blue_crab, "07_octopus_blue_crab_biocontrol",
                         "Adriatic Octopus vulgaris-Callinectes sapidus Biocontrol",
                         "Native common octopus (Octopus vulgaris) fishery closure, tidal-inlet reef enhancement, and paralarval stocking (Emilia-Romagna Octo-Blu) versus mechanical trapping for controlling invasive Atlantic blue crabs (Callinectes sapidus) protecting native coastal clam beds (Ruditapes spp.).",
                         "Northern, central, and southern Adriatic Sea (Emilia-Romagna Riccione-Cesenatico, Po Delta, Comacchio, Lesina and Varano lagoons) and comparative Mediterranean coastal lagoons.",
                         String["ARIA TA3/TA5 parallel — Native predator augmentation vs mechanical removal under nonlinear Hydra rebounds, spatial salinity refuges, and value-of-information monitoring triage before scaling"],
                         Symbol[:FoodWebDynamics, :CommunityMatrices, :ResilienceCore,
                                :CellularAutomataCore, :EcologicalMonitoring,
                                :AdaptiveManagement, :DecisionAnalysis,
                                :EcologicalInterfaces],
                         Symbol[:CategoricalEcology], params, gaps,
                         copy(_CASE07_KEY_CITATIONS),
                         "Couples 4-compartment Adriatic trophic and Hydra-cannibalism dynamics, FoodWebDynamics ATN stability, ResilienceCore reactivity and recovery debt, a 2D coastal-reef vs brackish-lagoon CellularAutomataCore spatial refuge model, EcologicalMonitoring observation channels showing MI-vs-EVSI rank reversal, a 4-season AdaptiveManagement MDP, and DecisionAnalysis EVPI/EVSI/EVMI/CVaR.")
end

"""
    octopus_blue_crab_scenario(; horizon_days=360, ca_steps=40,
                                 crab_cannibalism_kappa=nothing,
                                 salinity_overlap=nothing,
                                 larval_immigration=nothing,
                                 field_crab_diet_share=nothing,
                                 paralarval_survival=nothing,
                                 illegal_octo_mort=nothing) -> NamedTuple

Build a validated parameter configuration for Case Study 07 (`octopus_blue_crab`), drawing
defaults from [`octopus_blue_crab_spec`](@ref) and allowing overrides of the 6 explicit
knowledge-gap parameters.
"""
function octopus_blue_crab_scenario(; horizon_days::Integer=360, ca_steps::Integer=40,
                                    crab_cannibalism_kappa::Union{Nothing,Real}=nothing,
                                    salinity_overlap::Union{Nothing,Real}=nothing,
                                    larval_immigration::Union{Nothing,Real}=nothing,
                                    field_crab_diet_share::Union{Nothing,Real}=nothing,
                                    paralarval_survival::Union{Nothing,Real}=nothing,
                                    illegal_octo_mort::Union{Nothing,Real}=nothing)
    spec = octopus_blue_crab_spec()
    H = Int(horizon_days)
    H >= 90 || throw(ArgumentError("horizon_days must be >= 90, got $horizon_days"))
    steps = Int(ca_steps)
    steps >= 10 || throw(ArgumentError("ca_steps must be >= 10, got $ca_steps"))

    kappa = crab_cannibalism_kappa === nothing ?
            parameter_value(spec, :crab_cannibalism_kappa) : Float64(crab_cannibalism_kappa)
    overlap = salinity_overlap === nothing ?
              parameter_value(spec, :salinity_habitat_overlap) : Float64(salinity_overlap)
    imm = larval_immigration === nothing ?
          parameter_value(spec, :adriatic_larval_immigration) : Float64(larval_immigration)
    diet = field_crab_diet_share === nothing ?
           parameter_value(spec, :field_crab_diet_share) : Float64(field_crab_diet_share)
    sp = paralarval_survival === nothing ?
         parameter_value(spec, :paralarval_to_settled_survival) :
         Float64(paralarval_survival)
    poach = illegal_octo_mort === nothing ?
            parameter_value(spec, :illegal_unreported_octo_mort) :
            Float64(illegal_octo_mort)

    (0.0 <= kappa <= 0.2) ||
        throw(ArgumentError("crab_cannibalism_kappa must lie in [0, 0.2]"))
    (0.05 <= overlap <= 1.0) ||
        throw(ArgumentError("salinity_overlap must lie in [0.05, 1.0]"))
    (0.0 <= imm <= 10.0) || throw(ArgumentError("larval_immigration must lie in [0, 10]"))
    (0.05 <= diet <= 1.0) ||
        throw(ArgumentError("field_crab_diet_share must lie in [0.05, 1.0]"))
    (1e-5 <= sp <= 0.2) ||
        throw(ArgumentError("paralarval_survival must lie in [1e-5, 0.2]"))
    (0.0 <= poach <= 0.1) ||
        throw(ArgumentError("illegal_octo_mort must lie in [0, 0.1]"))

    return (; spec, horizon_days=H, ca_steps=steps,
            octo_adult_soft_intake_g_d=parameter_value(spec, :octo_adult_soft_intake_g_d),
            crab_soft_tissue_fraction=parameter_value(spec, :crab_soft_tissue_fraction),
            octo_settled_density_ha=parameter_value(spec, :octo_settled_density_ha),
            octo_activity_radius_m=parameter_value(spec, :octo_activity_radius_m),
            octo_semelparous_lifespan_mo=parameter_value(spec,
                                                         :octo_semelparous_lifespan_mo),
            shepherd_overcomp_beta=parameter_value(spec, :shepherd_overcomp_beta),
            prado_d15n_fractionation_bias=parameter_value(spec,
                                                          :prado_d15n_fractionation_bias),
            crab_cannibalism_kappa=kappa, salinity_habitat_overlap=overlap,
            adriatic_larval_immigration=imm, field_crab_diet_share=diet,
            paralarval_to_settled_survival=sp, illegal_unreported_octo_mort=poach)
end

# Seasonal 4-compartment Adriatic trophic + Hydra cannibalism ODE:
# u = [B (clam biomass kg/ha), J (juvenile crabs ind/ha), A (adult crabs ind/ha), O (octopus ind/ha)]
function _case07_trophic_rhs(u::Vector{Float64}, t::Float64, p)
    B = max(0.0, u[1])
    J = max(0.0, u[2])
    A = max(0.0, u[3])
    O = max(0.0, u[4])

    # Seasonal spawning pulse (peaking in Sept-Oct migration window around t ~ 250-300 d)
    season_spawn = 1.0 + 0.55 * sin(2.0 * pi * (t - 160.0) / 360.0)
    # Effective spatial contact between marine octopus and lagoon/coastal crabs
    contact = p.overlap * p.inlet_boost

    # Octopus Holling-II predation split between adult crabs, juvenile crabs, and minor non-target clams
    c_adult = p.diet_share * 0.65 * contact * 0.028
    c_juv = p.diet_share * 0.35 * contact * 0.020
    c_clam = (1.0 - p.diet_share) * p.overlap * 0.0003
    denom_O = 1.0 + 0.025 * A + 0.008 * J + 0.002 * B
    pred_A = (c_adult * A * O) / denom_O
    pred_J = (c_juv * J * O) / denom_O
    pred_B_octo = (c_clam * B * O) / denom_O

    # Crab grazing on native Ruditapes clam beds
    graz_B = (0.00024 * J + 0.00048 * A) * B / (1.0 + 0.004 * B)

    # Clam dynamics (logistic growth minus crab + minor non-target octopus predation)
    dB = 0.042 * B * (1.0 - B / 420.0) - graz_B - pred_B_octo

    # Juvenile crab recruitment with explicit Ricker adult-on-juvenile cannibalism exp(-kappa * A)
    # (Grosholz2021; Abrams2009; Hines2007) matched to a shared lagoon carrying capacity so weak
    # cannibalism acts as compensatory Beverton-Holt regulation while strong cannibalism produces
    # genuine Ricker overcompensation (Hydra rebound when adult trapping removes large crabs).
    bh_comp = 1.0 + 0.14 * max(0.0, 1.0 - p.kappa / 0.044) * A
    cannibal_surv = exp(-p.kappa * A) / bh_comp
    local_rec = 0.55 * season_spawn * A * cannibal_surv
    ext_rec = p.I_J * (0.35 + 0.65 * cannibal_surv)
    mat_rate = 0.024  # juvenile -> adult maturation
    dJ = local_rec + ext_rec - (mat_rate + 0.022 + p.trap_J) * J - pred_J

    # Adult crab dynamics
    dA = mat_rate * J - (0.008 + p.trap_A) * A - pred_A

    # Octopus dynamics: Shepherd overcompensatory shelter recruitment (RoaUreta2021)
    # + semelparous mortality (1 / (16 mo * 30 d)) + fishing / poaching mortality
    den_K = p.den_cap
    shepherd_rec = (0.040 * O) / (1.0 + (O / den_K)^p.beta_sh)
    # Single-pulse paralarval stocking decays over first 30 days via settlement survival s_p
    stock_flux = (t <= 30.0) ? (p.stock_pulse_ha * p.s_p / 30.0) : 0.0
    semel_mort = 1.0 / (p.lifespan_mo * 30.0)
    dO = shepherd_rec + stock_flux - (semel_mort + p.octo_fish_mort) * O

    return Float64[dB, dJ, dA, dO]
end

function _case07_simulate_ode(action::Symbol, scen;
                              kappa::Float64=scen.crab_cannibalism_kappa,
                              overlap::Float64=scen.salinity_habitat_overlap,
                              I_J::Float64=scen.adriatic_larval_immigration,
                              diet_share::Float64=scen.field_crab_diet_share,
                              s_p::Float64=scen.paralarval_to_settled_survival,
                              poach::Float64=scen.illegal_unreported_octo_mort)
    trap_A = 0.0
    trap_J = 0.0
    octo_fish = 0.008 + poach
    inlet_boost = 1.0
    den_cap = 9.0
    stock_pulse_ha = 0.0
    cost = 0.0

    if action === :octopus_fishery_closure
        octo_fish = poach
        den_cap = 11.5
        cost = 14.0
    elseif action === :adult_biased_crab_trapping
        # Baited traps remove adults selectively -> triggers Hydra rebound when kappa is high!
        trap_A = 0.056
        trap_J = 0.002
        cost = 18.0
    elseif action === :inlet_targeted_combined
        # Fishery closure + inlet den enhancement + size-balanced trapping (both J and A)
        octo_fish = 0.7 * poach
        inlet_boost = 1.65
        den_cap = 15.0
        trap_A = 0.024
        trap_J = 0.042
        cost = 126.0
    elseif action === :paralarval_stocking
        # Emilia-Romagna Octo-Blu pilot (~150,000 paralarvae over ~150 ha => 1000 ind/ha pulse)
        octo_fish = 0.005 + poach
        stock_pulse_ha = 1200.0
        den_cap = 10.5
        cost = 40.0
    end

    p = (; kappa, overlap, I_J, diet_share, s_p, beta_sh=scen.shepherd_overcomp_beta,
         lifespan_mo=scen.octo_semelparous_lifespan_mo, trap_A, trap_J,
         octo_fish_mort=octo_fish, inlet_boost, den_cap, stock_pulse_ha)

    u = Float64[260.0, 48.0, 28.0, scen.octo_settled_density_ha]
    dt = 2.0
    n_steps = div(scen.horizon_days, 2)
    ts = Vector{Float64}(undef, n_steps + 1)
    U = Matrix{Float64}(undef, 4, n_steps + 1)
    ts[1] = 0.0
    U[:, 1] .= u

    for k in 1:n_steps
        t = ts[k]
        k1 = _case07_trophic_rhs(u, t, p)
        k2 = _case07_trophic_rhs(max.(0.0, u .+ 0.5 .* dt .* k1), t + 0.5 * dt, p)
        k3 = _case07_trophic_rhs(max.(0.0, u .+ 0.5 .* dt .* k2), t + 0.5 * dt, p)
        k4 = _case07_trophic_rhs(max.(0.0, u .+ dt .* k3), t + dt, p)
        u = max.(0.0, u .+ (dt / 6.0) .* (k1 .+ 2.0 .* k2 .+ 2.0 .* k3 .+ k4))
        ts[k + 1] = t + dt
        U[:, k + 1] .= u
    end

    clams = vec(U[1, :])
    juv = vec(U[2, :])
    adults = vec(U[3, :])
    octos = vec(U[4, :])

    # Recovery debt of clam biomass relative to intact target (360 kg/ha)
    rec_traj = ResilienceCore.RecoveryTrajectory(ts, clams, 360.0)
    debt_est = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.RecoveryDebtResilience(;
                                                                                                    normalized=true),
                                                        rec_traj)

    # Net clam-bed economic & conservation payoff (penalising juvenile Hydra surges + cost)
    mean_clams = mean(clams)
    final_clams = clams[end]
    peak_juv = maximum(juv)
    hydra_damage = 2.0 * max(0.0, peak_juv - 95.0)
    payoff = 0.55 * mean_clams + 0.45 * final_clams - hydra_damage - cost

    return (; action, ts, clams, juv, adults, octos, mean_clams, final_clams, peak_juv,
            final_adults=adults[end], final_octos=octos[end], recovery_debt=debt_est.value,
            cost, payoff)
end

# 2D coastal-reef vs brackish-lagoon spatial refuge CA using CellularAutomataCore.
# Grid 18 x 24 (each cell ~100 m):
#   Cols 1:12  -> brackish inner lagoon (salinity refuge; octopus survival = 0)
#   Cols 13:14 -> tidal inlet migration corridor (moderate salinity)
#   Cols 15:24 -> open marine coast & reef (high salinity; octopus habitat)
# Cell states: Int8(0) = clam bed, Int8(1) = blue crab occupied, Int8(2) = octopus den/forager
function _case07_run_spatial_ca(mode::Symbol, scen; seed::Integer=2026)
    nrows, ncols = 18, 24
    space = CellularAutomataCore.Grid(nrows, ncols;
                                      boundary=CellularAutomataCore.Reflecting())

    # Static habitat covariates
    salinity_ok = zeros(Float64, nrows, ncols)
    reef_bonus = zeros(Float64, nrows, ncols)
    for r in 1:nrows, c in 1:ncols
        if c >= 15
            salinity_ok[r, c] = 1.0
        elseif c >= 13
            salinity_ok[r, c] = 0.75
        else
            salinity_ok[r, c] = 0.0  # brackish lagoon refuge
        end
    end

    if mode === :dispersed_offshore_reefs
        for r in 3:2:(nrows - 2), c in 20:2:23
            reef_bonus[r, c] = 1.0
        end
    elseif mode === :inlet_bottleneck_reefs
        for r in 2:(nrows - 1), c in 13:16
            reef_bonus[r, c] = 1.0
        end
    end

    # Initial state: crabs abundant in brackish lagoon & spilling into inlet/coast; octos on marine reefs
    rng = Xoshiro(Int(seed) + 77)
    u0 = zeros(Int8, nrows, ncols)
    for r in 1:nrows, c in 1:ncols
        if c <= 12
            u0[r, c] = rand(rng) < 0.65 ? Int8(1) : Int8(0)
        elseif c <= 14
            u0[r, c] = rand(rng) < 0.50 ? Int8(1) : Int8(0)
        else
            p_oct = (mode === :inlet_bottleneck_reefs && c <= 16) ? 0.38 :
                    ((mode === :dispersed_offshore_reefs && c >= 20) ? 0.38 : 0.14)
            u_draw = rand(rng)
            if u_draw < p_oct
                u0[r, c] = Int8(2)
            elseif u_draw < p_oct + 0.30
                u0[r, c] = Int8(1)
            end
        end
    end

    # Gaussian foraging kernel with sigma = 1.22 cells (~121.8 m, ArechavalaLopez2019)
    octo_field = CellularAutomataCore.KernelField(CellularAutomataCore.GaussianKernel(1.22),
                                                  c -> c == Int8(2) ? 1.0 : 0.0)

    rule = CellularAutomataCore.LocalRule(CellularAutomataCore.Moore(1);
                                          states=Int8(0):Int8(2)) do cell, nbrs, ctx
        sal = CellularAutomataCore.covariate(ctx, :salinity_ok)
        reef = CellularAutomataCore.covariate(ctx, :reef_bonus)
        oct_p = CellularAutomataCore.field(ctx, :octo_pressure)
        n_crab = count(==(Int8(1)), nbrs)

        if cell == Int8(2)
            # Stenohaline octopus cannot persist in brackish lagoon
            sal <= 0.05 && return Int8(0)
            p_loss = reef > 0.5 ? 0.04 : 0.22
            return CellularAutomataCore.bernoulli(ctx, p_loss, 1) ? Int8(0) : Int8(2)
        elseif cell == Int8(1)
            # Crabs in brackish lagoon are shielded from marine octopus predation!
            p_pred = sal > 0.1 ? clamp(0.68 * sal * oct_p, 0.0, 0.85) : 0.0
            p_nat = 0.06
            p_clear = clamp(p_pred + p_nat, 0.0, 0.90)
            return CellularAutomataCore.bernoulli(ctx, p_clear, 2) ? Int8(0) : Int8(1)
        else
            # Empty clam-bed cell: either octopus settles (marine only) or crab colonises
            if sal > 0.2
                p_settle = clamp(0.02 * sal + 0.26 * reef + 0.08 * oct_p * sal, 0.0, 0.60)
                if CellularAutomataCore.bernoulli(ctx, p_settle, 3)
                    return Int8(2)
                end
            end
            # Crab colonisation from neighbours + larval settlement (stronger in brackish nursery)
            p_col = clamp(0.065 * n_crab + (sal < 0.1 ? 0.15 : 0.10) - 0.32 * sal * oct_p,
                          0.0, 0.80)
            return CellularAutomataCore.bernoulli(ctx, p_col, 4) ? Int8(1) : Int8(0)
        end
    end

    prob = CellularAutomataCore.CAProblem(rule, u0, scen.ca_steps; space=space,
                                          seed=Int(seed),
                                          covariates=(; salinity_ok, reef_bonus),
                                          fields=(; octo_pressure=octo_field))
    sol = CellularAutomataCore.solve(prob, CellularAutomataCore.Synchronous())
    uf = CellularAutomataCore.final_state(sol)
    counts = CellularAutomataCore.state_counts(uf)

    zones = Matrix{Symbol}(undef, nrows, ncols)
    for r in 1:nrows, c in 1:ncols
        zones[r, c] = c <= 12 ? :lagoon : (c <= 14 ? :inlet : :coast)
    end
    zsum = CellularAutomataCore.zone_summary(uf, zones)
    lagoon_crab_frac = get(zsum[:lagoon].fractions, Int8(1), 0.0)
    inlet_crab_frac = get(zsum[:inlet].fractions, Int8(1), 0.0)
    coast_crab_frac = get(zsum[:coast].fractions, Int8(1), 0.0)
    total_crab_frac = get(counts, Int8(1), 0) / length(uf)
    octo_frac = get(counts, Int8(2), 0) / length(uf)

    crab_indicator = Float64.(uf .== Int8(1))
    moran = std(crab_indicator) > 0.0 ?
            CellularAutomataCore.morans_i(crab_indicator; space=space) : 0.0

    return (; mode, final_state=uf, counts, zone_summary=zsum, lagoon_crab_frac,
            inlet_crab_frac, coast_crab_frac, total_crab_frac, octo_frac, morans_i=moran)
end

"""
    run_octopus_blue_crab(; seed=2026, kwargs...) -> CaseStudyResult

Execute the end-to-end Case Study 07 analysis for Adriatic *Octopus vulgaris*–*Callinectes
sapidus* biocontrol across 5 management strategies (`:no_intervention`,
`:octopus_fishery_closure`, `:adult_biased_crab_trapping`, `:inlet_targeted_combined`,
`:paralarval_stocking`), integrating:

1. `FoodWebDynamics`, `CommunityMatrices`, & `ResilienceCore`: 4-guild Adriatic ATN food web,
   seasonal 4-compartment Hydra-cannibalism ODE, community Jacobian reactivity/resilience,
   and clam-bed `RecoveryDebtResilience`.
2. `CellularAutomataCore`: 2D coastal-reef vs brackish-lagoon spatial refuge CA with
   `GaussianKernel(1.22)` (`ArechavalaLopez2019` 121.8 m foraging radius) showing how
   salinity refuges limit marine octopus predation and favour inlet-sited dens over offshore
   reefs.
3. `EcologicalMonitoring`: exact `ObservationChannel`s contrasting BACI juvenile trap-ratio
   surveys, open-Adriatic plankton tows, and uncorrected `Prado2024` δ¹⁵N proxies, bridged
   via `to_experiment` to prove **Shannon MI vs EVSI rank reversal**.
4. `AdaptiveManagement`: 4-season `EcologicalMDP` solved with `value_iteration` and
   `finite_horizon_mdp` comparing dynamic seasonal policies against static management.
5. `DecisionAnalysis`: 8-state uncertainty payoff table, `MaxExpectedUtility`, `CVaR(0.10)`
   Hydra tail-risk evaluation, `evpi`, `evsi`, and `evmi` across weak-vs-strong Hydra models.
"""
function run_octopus_blue_crab(; seed::Integer=2026, kwargs...)
    scen = octopus_blue_crab_scenario(; kwargs...)
    spec = scen.spec

    # Stage 1A: FoodWebDynamics 4-node Adriatic food web (clams, juv_crab, adult_crab, octopus)
    # Row i eats column j: adult crab eats clams + cannibalises juv crab; octopus eats all 3
    adj = Bool[false false false false;
               true false false false;
               true true false false;
               true true true false]
    fw = FoodWebDynamics.FoodWeb(adj)
    fw_tls = FoodWebDynamics.trophic_levels(fw)
    fw_conn = FoodWebDynamics.connectance(fw)
    atn = FoodWebDynamics.scaled_atn(fw; mass=[1.0, 5.0, 25.0, 120.0], K=15.0, hill=1.2)
    atn_comm, atn_conv = FoodWebDynamics.steady_community(atn, [6.0, 2.0, 1.5, 0.8];
                                                          tmax=2000.0, window=50.0)
    atn_jac_op = ResilienceCore.linearise(atn_comm)
    atn_asymp = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.AsymptoticResilience(),
                                                         atn_jac_op)
    atn_react = EcologicalInterfaces.evaluate_resilience(EcologicalInterfaces.TransientReactivity(),
                                                         atn_jac_op)

    # CommunityMatrices AlphaMatrix & Jacobian linearisation of the 4-guild interaction structure
    taxa_names = ["Ruditapes_clams", "Callinectes_juvenile", "Callinectes_adult",
                  "Octopus_vulgaris"]
    A_glv = [-0.040 -0.015 -0.025 -0.008;
             0.012 -0.050 -0.032 -0.010;
             0.018 0.024 -0.045 -0.028;
             0.004 0.009 0.022 -0.060]
    r_glv = [0.65, 0.22, -0.05, -0.08]
    meta = CommunityMatrices.MatrixMetadata(; taxa=taxa_names,
                                            state_variables="guild biomass / density",
                                            units="day^-1",
                                            derivation="Adriatic clam-crab-octopus interaction matrix")
    alpha_mat = CommunityMatrices.AlphaMatrix(A_glv, r_glv; meta)
    glv_comm = CommunityMatrices.GLVCommunity(alpha_mat, [0.05, 0.08, 0.06, 0.05];
                                              N0=[10.0, 3.0, 2.0, 1.0])
    glv_J = CommunityMatrices.Jacobian(ResilienceCore.jacobian(glv_comm),
                                       ResilienceCore.state(glv_comm); meta)
    glv_resilience = CommunityMatrices.resilience(glv_J)
    glv_reactivity = CommunityMatrices.reactivity(glv_J)

    # Stage 1B: Seasonal Hydra-effect ODE across all 5 actions + explicit Hydra diagnostic
    ode_evals = Dict{Symbol,Any}()
    for a in _CASE07_ACTIONS
        ode_evals[a] = _case07_simulate_ode(a, scen)
    end
    hydra_trap_strong = _case07_simulate_ode(:adult_biased_crab_trapping, scen; kappa=0.044)
    hydra_none_strong = _case07_simulate_ode(:no_intervention, scen; kappa=0.044)
    hydra_trap_weak = _case07_simulate_ode(:adult_biased_crab_trapping, scen; kappa=0.002)

    # Stage 2: CellularAutomataCore 2D coastal-reef vs brackish-lagoon refuge model
    ca_base = _case07_run_spatial_ca(:no_intervention, scen; seed=seed)
    ca_offshore = _case07_run_spatial_ca(:dispersed_offshore_reefs, scen; seed=seed)
    ca_inlet = _case07_run_spatial_ca(:inlet_bottleneck_reefs, scen; seed=seed)

    # Stage 3 & 5: DecisionAnalysis 8-state uncertainty problem & Monitoring MI-vs-EVSI reversal
    # States cross: hydra_strength (weak/strong) x larval_openness (closed/open) x overlap (low/high)
    hydra_levels = [(:weak_hydra, 0.002), (:strong_hydra, 0.044)]
    open_levels = [(:closed_lagoon, 0.10), (:open_adriatic, 2.20)]
    ovlp_levels = [(:low_overlap, 0.18), (:high_overlap, 0.78)]

    state_labels = Symbol[]
    part_hydra = Symbol[]
    part_open = Symbol[]
    part_ovlp = Symbol[]
    state_params = NamedTuple[]
    for (hl, hv) in hydra_levels, (ol, ov) in open_levels, (vl, vv) in ovlp_levels
        push!(state_labels, Symbol(hl, :_, ol, :_, vl))
        push!(part_hydra, hl)
        push!(part_open, ol)
        push!(part_ovlp, vl)
        push!(state_params, (; kappa=hv, I_J=ov, overlap=vv))
    end

    n_act = length(_CASE07_ACTIONS)
    n_st = length(state_labels)
    Q = Matrix{Float64}(undef, n_act, n_st)
    for (j, sp) in enumerate(state_params)
        for (i, a) in enumerate(_CASE07_ACTIONS)
            Q[i, j] = _case07_simulate_ode(a, scen; kappa=sp.kappa, I_J=sp.I_J,
                                           overlap=sp.overlap).payoff
        end
    end

    prior_probs = fill(1.0 / n_st, n_st)
    pt = DecisionAnalysis.PayoffTable(_CASE07_ACTIONS, state_labels, Q)
    dp = DecisionAnalysis.DecisionProblem(pt,
                                          DecisionAnalysis.FiniteBelief(state_labels,
                                                                        prior_probs);
                                          baseline=:no_intervention)

    meu_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MaxExpectedUtility())
    cvar_res = DecisionAnalysis.decide(dp,
                                       DecisionAnalysis.DecisionRule(DecisionAnalysis.CVaR(0.10);
                                                                     name=:CVaR10))
    mmr_res = DecisionAnalysis.decide(dp, DecisionAnalysis.MinimaxRegret())

    # Structural EVMI contrasting weak-Hydra vs strong-Hydra sub-models
    weak_cols = findall(==(:weak_hydra), part_hydra)
    strong_cols = findall(==(:strong_hydra), part_hydra)
    dp_weak = DecisionAnalysis.restrict_scenarios(dp, state_labels[weak_cols])
    dp_strong = DecisionAnalysis.restrict_scenarios(dp, state_labels[strong_cols])
    evmi_hydra = DecisionAnalysis.evmi([dp_weak, dp_strong], [0.5, 0.5])

    evpi_val = DecisionAnalysis.evpi(dp)
    evppi_hydra = DecisionAnalysis.evppi(dp, part_hydra)
    evppi_open = DecisionAnalysis.evppi(dp, part_open)
    evppi_ovlp = DecisionAnalysis.evppi(dp, part_ovlp)

    # EcologicalMonitoring ObservationChannels demonstrating MI-vs-EVSI rank reversal:
    # 1. Juvenile Trap-Ratio BACI survey: noisy 2-signal field survey targeting Hydra strength
    #    (moderate Shannon MI ~ 0.42 bits, HIGH EVSI because Hydra strength flips adult trapping
    #    vs inlet-targeted combined control!).
    L_trap = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_surge = part_hydra[j] === :strong_hydra ? 0.86 : 0.14
        L_trap[1, j] = 1.0 - p_surge
        L_trap[2, j] = p_surge
    end
    ch_trap = EcologicalMonitoring.ObservationChannel(state_labels,
                                                      [:juv_ratio_stable,
                                                       :juv_ratio_hydra_surge], L_trap;
                                                      state_name=:adriatic_state,
                                                      obs_name=:trap_ratio_survey)

    # 2. High-precision Open-Adriatic Plankton Tow survey: crisp 2-signal oceanographic survey
    #    of open-sea megalopae advection (HIGHER Shannon MI ~ 0.86 bits, yet LOWER EVSI than
    #    trap_ratio because larval advection shifts baseline payoffs without flipping the optimal
    #    local control strategy!).
    L_plankt = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_open = part_open[j] === :open_adriatic ? 0.98 : 0.02
        L_plankt[1, j] = 1.0 - p_open
        L_plankt[2, j] = p_open
    end
    ch_plankt = EcologicalMonitoring.ObservationChannel(state_labels,
                                                        [:closed_larval_pool,
                                                         :open_adriatic_advection],
                                                        L_plankt;
                                                        state_name=:adriatic_state,
                                                        obs_name=:plankton_tow_survey)

    # 3. Uncorrected delta15N stable-isotope diet proxy (Prado2024: -1.1 permil bias garbles signal)
    L_d15n = Matrix{Float64}(undef, 2, n_st)
    for j in 1:n_st
        p_pos = part_ovlp[j] === :high_overlap ? 0.54 : 0.46
        L_d15n[1, j] = 1.0 - p_pos
        L_d15n[2, j] = p_pos
    end
    ch_d15n = EcologicalMonitoring.ObservationChannel(state_labels,
                                                      [:d15n_low, :d15n_elevated], L_d15n;
                                                      state_name=:adriatic_state,
                                                      obs_name=:uncorrected_d15n)

    channels_nt = (; trap_ratio=ch_trap, plankton_tow=ch_plankt,
                   uncorrected_d15n=ch_d15n)
    channel_costs = (; trap_ratio=2.0, plankton_tow=3.5, uncorrected_d15n=1.5)
    mi_evsi_comparison = EcologicalMonitoring.compare_channels_mi_evsi(dp, channels_nt;
                                                                       costs=channel_costs,
                                                                       base=2.0)
    comp_by_channel = Dict(row.channel => row for row in mi_evsi_comparison)
    mi_trap = comp_by_channel[:trap_ratio].mi
    mi_plankt = comp_by_channel[:plankton_tow].mi
    mi_d15n = comp_by_channel[:uncorrected_d15n].mi
    evsi_trap = comp_by_channel[:trap_ratio].evsi
    evsi_plankt = comp_by_channel[:plankton_tow].evsi
    evsi_d15n = comp_by_channel[:uncorrected_d15n].evsi

    exp_trap = EcologicalMonitoring.to_experiment(ch_trap; cost=2.0)
    exp_plankt = EcologicalMonitoring.to_experiment(ch_plankt; cost=3.5)
    exp_d15n = EcologicalMonitoring.to_experiment(ch_d15n; cost=1.5)

    # Stage 4: AdaptiveManagement 4-season adaptive harvest/protection MDP
    # States represent seasonal invasion pressure & migration regime across the 4 seasons
    mdp_states = [:spring_low_crab, :summer_surge_crab, :autumn_migration_bottleneck,
                  :winter_juvenile_pulse]
    mdp_actions = [:no_intervention, :octopus_fishery_closure, :adult_biased_crab_trapping,
                   :inlet_targeted_combined]
    # Column-stochastic seasonal transitions T[a][s', s]:
    # Each season advances predominantly to the next season (or worsens/ameliorates pressure)
    T_none = [0.15 0.05 0.10 0.55;
              0.75 0.25 0.15 0.30;
              0.08 0.65 0.20 0.10;
              0.02 0.05 0.55 0.05]
    T_closure = [0.25 0.10 0.15 0.72;
                 0.62 0.18 0.10 0.18;
                 0.10 0.67 0.20 0.05;
                 0.03 0.05 0.55 0.05]
    T_trap = [0.18 0.08 0.10 0.45;
              0.68 0.20 0.15 0.25;
              0.09 0.57 0.20 0.10;
              0.05 0.15 0.55 0.20]  # Hydra increases winter juvenile-pulse persistence!
    T_comb = [0.30 0.15 0.20 0.78;
              0.55 0.12 0.08 0.12;
              0.12 0.68 0.20 0.05;
              0.03 0.05 0.52 0.05]

    # Seasonal rewards R[a, s] (net clam harvest protection minus action cost)
    R_mdp = [55.0 22.0 34.0 42.0;   # :no_intervention
             58.0 36.0 54.0 46.0;   # :octopus_fishery_closure (strong in autumn migration)
             46.0 44.0 38.0 24.0;   # :adult_biased_crab_trapping (penalised in winter Hydra pulse)
             50.0 52.0 64.0 54.0]   # :inlet_targeted_combined (highest in summer/autumn surge)

    mdp = AdaptiveManagement.EcologicalMDP(mdp_states, mdp_actions,
                                           [T_none, T_closure, T_trap, T_comb], R_mdp;
                                           discount=0.92, horizon=12,
                                           baseline=:no_intervention)
    mdp_opt = AdaptiveManagement.value_iteration(mdp)
    mdp_fh = AdaptiveManagement.finite_horizon_mdp(mdp; horizon=12)
    v_static_none = AdaptiveManagement.evaluate_policy(mdp, fill(:no_intervention, 4))
    v_static_closure = AdaptiveManagement.evaluate_policy(mdp,
                                                          fill(:octopus_fishery_closure, 4))
    adaptive_gain = mean(mdp_opt.values) -
                    max(mean(v_static_none), mean(v_static_closure))

    rec_action = DecisionAnalysis.first_choice(meu_res)

    idx_trap = findfirst(==(:adult_biased_crab_trapping), _CASE07_ACTIONS)
    idx_comb = findfirst(==(:inlet_targeted_combined), _CASE07_ACTIONS)

    metrics = Dict{Symbol,Float64}(:foodweb_connectance => fw_conn,
                                   :foodweb_octopus_trophic_level => fw_tls[4],
                                   :atn_asymptotic_resilience => atn_asymp.value,
                                   :atn_transient_reactivity => atn_react.value,
                                   :glv_resilience => glv_resilience,
                                   :glv_reactivity => glv_reactivity,
                                   :baseline_final_clams =>
                                       ode_evals[:no_intervention].final_clams,
                                   :baseline_recovery_debt =>
                                       ode_evals[:no_intervention].recovery_debt,
                                   :combined_final_clams =>
                                       ode_evals[:inlet_targeted_combined].final_clams,
                                   :combined_recovery_debt =>
                                       ode_evals[:inlet_targeted_combined].recovery_debt,
                                   :hydra_peak_juv_trapping_strong =>
                                       hydra_trap_strong.peak_juv,
                                   :hydra_peak_juv_none_strong =>
                                       hydra_none_strong.peak_juv,
                                   :hydra_peak_juv_trapping_weak =>
                                       hydra_trap_weak.peak_juv,
                                   :ca_lagoon_crab_frac_baseline =>
                                       ca_base.lagoon_crab_frac,
                                   :ca_lagoon_crab_frac_inlet => ca_inlet.lagoon_crab_frac,
                                   :ca_coast_crab_frac_baseline => ca_base.coast_crab_frac,
                                   :ca_coast_crab_frac_inlet => ca_inlet.coast_crab_frac,
                                   :ca_total_crab_frac_offshore =>
                                       ca_offshore.total_crab_frac,
                                   :ca_total_crab_frac_inlet => ca_inlet.total_crab_frac,
                                   :mi_trap_ratio_bits => mi_trap,
                                   :mi_plankton_tow_bits => mi_plankt,
                                   :mi_uncorrected_d15n_bits => mi_d15n,
                                   :evsi_trap_ratio => evsi_trap,
                                   :evsi_plankton_tow => evsi_plankt,
                                   :evsi_uncorrected_d15n => evsi_d15n,
                                   :cvar10_adult_trapping => cvar_res.scores[idx_trap],
                                   :cvar10_inlet_combined => cvar_res.scores[idx_comb],
                                   :mdp_optimal_mean_value => mean(mdp_opt.values),
                                   :mdp_adaptive_gain => adaptive_gain,
                                   :evpi => evpi_val,
                                   :evmi_hydra => evmi_hydra.value)

    voi_summary = Dict{Symbol,Float64}(:evpi => evpi_val,
                                       :evmi_hydra => evmi_hydra.value,
                                       :evppi_hydra_cannibalism => evppi_hydra,
                                       :evppi_larval_openness => evppi_open,
                                       :evppi_salinity_overlap => evppi_ovlp,
                                       :evsi_trap_ratio => evsi_trap,
                                       :evsi_plankton_tow => evsi_plankt,
                                       :evsi_uncorrected_d15n => evsi_d15n,
                                       :mi_trap_ratio_bits => mi_trap,
                                       :mi_plankton_tow_bits => mi_plankt)

    stages = (; scenario=scen,
              foodweb=(; web=fw, trophic_levels=fw_tls, atn, atn_community=atn_comm,
                       atn_converged=atn_conv, atn_asymptotic_resilience=atn_asymp,
                       atn_reactivity=atn_react, alpha_matrix=alpha_mat,
                       glv_community=glv_comm,
                       glv_jacobian=glv_J),
              trophic_ode=(; action_evals=ode_evals, hydra_trap_strong, hydra_none_strong,
                           hydra_trap_weak),
              spatial_ca=(; baseline=ca_base, offshore_reefs=ca_offshore,
                          inlet_reefs=ca_inlet),
              monitoring=(;
                          channels=(; trap_ratio=ch_trap, plankton_tow=ch_plankt,
                                    uncorrected_d15n=ch_d15n),
                          mi_bits=(; trap_ratio=mi_trap, plankton_tow=mi_plankt,
                                   uncorrected_d15n=mi_d15n),
                          experiments=(; trap_ratio=exp_trap, plankton_tow=exp_plankt,
                                       uncorrected_d15n=exp_d15n),
                          mi_evsi_comparison=mi_evsi_comparison),
              adaptive=(; mdp, optimal_policy=mdp_opt, finite_horizon=mdp_fh,
                        static_none_values=v_static_none,
                        static_closure_values=v_static_closure,
                        adaptive_gain=adaptive_gain),
              decision=(; problem=dp, meu=meu_res, cvar10=cvar_res, minimax_regret=mmr_res,
                        evmi_hydra=evmi_hydra))

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end

_register_case_study!(:octopus_blue_crab, octopus_blue_crab_spec)
