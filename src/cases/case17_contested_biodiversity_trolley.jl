# Case Study 17: The Conservation Trolley Problem — Essentially Contested Biodiversity,
# Dual Epistemic–Normative Decision Analysis, (V, U, C) Decomposition & Box 4 Commitments
#
# Flagship Wave 8 synthesis operationalising Newman & Peres-Neto (2026, Ecological
# Monographs, doi:10.1002/ecm.70098) and Gallie (1956) across a UK coastal-heathland &
# calcareous-grassland restoration landscape (inspired by Dorset & Breckland lowland
# heathlands under KMGBF Target 1 and England's Statutory Biodiversity Net Gain).
#
# Wires all six upgraded Wave 8 pure-MIT capabilities end to end:
#   1. `BiodiversityMetrics` v0.1.1 — Fig. 2 species contributions, Fig. 1 Hill profile
#      crossings & Lorenz/profile dominance, Box 3 additive vs. multiplicative alpha-beta-gamma
#      partitioning rank flips, Beals & hypergeometric dark diversity vs. epistemic Chao1/
#      occupancy shortfalls (`EcologicalMonitoring`), and `biodiversity_dashboard`.
#   2. `DecisionAnalysis` v0.1.6 — `ConceptionSet`, `conception_audit` (4-regime taxonomy,
#      `ConceptionAdmissible`, `ConceptionMinimaxRegret`, `post_info_consensus_prob`,
#      `residual_normative_conflict`, `value_frame_voi`), `representational_curvature_audit`
#      (strictly monotone Shannon H vs. Hill exp(H) & Gini-Simpson vs. inverse Simpson flips
#      under uncertainty), `conception_guardrail_audit`, and exact-rational Lean 4.30
#      `"conception-robustness/1"` + `"guardrail-certificate/1"` exports.
#   3. `EcologicalSensitivity` v0.1.1 — exact 3-axis `(V, U, C)` functional ANOVA & Shapley
#      decomposition (`vuc_decomposition`) and `decision_flip_attribution`.
#   4. `ConservationPlanning` v0.1.3 — `biodiversity_planning_suite` +
#      `conception_reserve_audit` (`HiGHS`) partitioning 10 UK planning units into consensus,
#      contested, and never-selected sites with pairwise Jaccard & cross-conception shortfalls.
#   5. `ExpertElicitation` + `SocioEcologicalGames` — Swing/AHP weights, PROMETHEE II,
#      Schulze Condorcet beatpath ranking, and Nash bargaining for normatively locked disputes,
#      alongside standardised `ResilienceSideEffectAudit`.
#   6. `ModelProvenance` v0.1.1 — dual `EvidenceLedger` + Box 4 `CommitmentLedger` covering
#      all 9 `VALID_CONTESTATION_DIMENSIONS`, auto-annotated via
#      `annotate_consequential_commitments` and rendered via `render_commitments_markdown`.

"""
    contested_biodiversity_trolley_spec() -> CaseStudySpec

Return the complete literature-backed [`CaseStudySpec`](@ref) for Flagship Case Study 17
(`:contested_biodiversity_trolley`): a UK coastal-heathland and calcareous-grassland
conservation trolley problem inspired by Dorset and Breckland lowland heathlands under the
Kunming–Montreal Global Biodiversity Framework (Target 1) and England's Statutory
Biodiversity Net Gain regime.

Exercises the complete `ModelProvenance.EvidenceLedger` eight-class typology alongside a
companion Box 4 [`CommitmentLedger`](@ref) spanning all nine
[`VALID_CONTESTATION_DIMENSIONS`](@ref) (Newman & Peres-Neto 2026), with every citation key
verified against `vignettes/references.bib`.
"""
function contested_biodiversity_trolley_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :dorset_heath_loss_rate,
            "Decadal lowland heathland specialist habitat encroachment/decline rate",
            0.14, 0.06, 0.28, "proportion decade^-1",
            :empirical,
            ["Rose2000"],
            "Dorset lowland heathland resurveys (1987-1996, Rose2000)",
            "Empirical background rate of scrub/Molinia encroachment and bare-ground loss under minimal stewardship.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :breckland_specialist_share,
            "Fraction of regional priority heathland flora reliant on open/disturbed microhabitats",
            0.38, 0.22, 0.56, "proportion",
            :empirical,
            ["Dolman2012"],
            "Breckland Regional Biodiversity Audit (Dolman2012)",
            "Quantifies how many rare UK heathland specialists depend on bare-sand or wet-mire niches suppressed by uniform closed-canopy shrub restoration.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :specialist_detection_prob,
            "Single-visit field detection probability for inconspicuous heathland specialists",
            0.46, 0.24, 0.74, "probability",
            :empirical,
            ["MacKenzie2002", "ChaoJost2012"],
            "Single-season site-occupancy and coverage-standardised plant survey literature",
            "Imperfect single-visit detection induces an epistemic sampling shortfall reducible by repeated occupancy visits or coverage-based sampling.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :drought_evenness_shock_sd,
            "Inter-annual UK summer moisture anomaly driving shallow-rooted herb turnover",
            0.32, 0.14, 0.55, "SD",
            :meta_analysis,
            ["GallegoSala2010", "Rose2000"],
            "UK temperate heathland and peatland bioclimatic drought synthesis",
            "Irreducible aleatory summer drought variability shocks annual/ephemeral specialists much more strongly than deep-rooted ericaceous shrubs.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :hill_weighting_order_q,
            "Focal Hill-number diversity order q weighting rare versus dominant species",
            1.0, 0.0, 2.0, "dimensionless",
            :expert_elicitation,
            ["Hill1973", "Jost2007", "PatilTaillie1982", "NewmanPeresNeto2026"],
            "Normative representational parameter across the Hill continuum q in [0, 2]",
            "Sets relative weight on rare specialists (q = 0) versus common structural dominants (q = 2); cannot be settled by additional sampling when Hill profiles cross.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :dark_pool_colonisation_rate,
            "Multi-decadal natural colonisation probability of locally absent dark-diversity pool species",
            0.42, 0.12, 0.78, "probability",
            :knowledge_gap,
            ["Partel2011", "Partel2013", "CarmonaPartel2021", "Beals1984"],
            "Unmeasured landscape-scale colonisation of dark-diversity flora into restored UK heath stepping stones",
            "Determines how much of a site's ecologically suitable dark-diversity pool actually establishes under corridor restoration versus remaining dispersal-limited.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :phylo_distinctiveness_weight,
            "Relative conservation priority assigned to deep-branch Faith phylogenetic diversity",
            0.22, 0.05, 0.45, "weight",
            :expert_elicitation,
            ["Faith1992", "NewmanPeresNeto2026", "IPBES2022"],
            "Phylogenetic conservation prioritisation and IPBES plural valuation scoping",
            "Governs weight given to ancient basal lineages (Sphagnum compactum, Lycopodiella inundata) and distinctive mire/orchid clades relative to taxonomic counts.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :functional_dispersion_sensitivity,
            "Response of heathland multifunctionality to functional dispersion (FDis) loss",
            0.58, 0.3, 0.85, "dimensionless",
            :proxy_taxon,
            ["LaliberteLegendre2010", "Dolman2012"],
            "Proxy domain: temperate grassland and dry-heath trait-dispersion syntheses",
            "Links loss of carnivorous, mycorrhizal, and low-stature forb functional groups to reduced ecosystem functional insurance.";
            uncertainty_axis = :mixed,
            transfer_bias_note = "Trait-function coupling calibrated from temperate grassland/heath syntheses rather than long-term Dorset restoration chronosequences."
        ),
        LiteratureParameter(
            :beta_partition_scale_sensitivity,
            "Sensitivity of landscape prioritisation to additive vs. multiplicative beta partitioning",
            0.5, 0.15, 0.85, "dimensionless",
            :meta_analysis,
            ["Lande1996", "Jost2007", "Jurasinski2009", "Baselga2010"],
            "Diversity partitioning synthesis across additive, multiplicative, and Baselga frameworks",
            "Captures how switching between Lande additive and Jost multiplicative turnover reverses which multi-site mosaic appears higher in spatial beta diversity.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :bng_statutory_trading_premium,
            "Statutory Biodiversity Net Gain distinctiveness multiplier for priority lowland heath",
            1.6, 1.1, 2.2, "BNG-units ha^-1",
            :expert_elicitation,
            ["DEFRA2024", "CBD2022", "MargulesPressey2000"],
            "England Statutory Biodiversity Metric (DEFRA2024) and KMGBF Target 1 spatial planning",
            "Weights statutory distinctiveness and condition metrics that often privilege headline species counts over latent functional or dark-diversity facets.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :scrape_turf_stripping_recovery_lag,
            "Years for bare-ground specialist assemblage turnover after mechanical turf-stripping",
            4.5, 2.0, 9.0, "yr",
            :empirical,
            ["Rose2000", "Dolman2012"],
            "UK lowland heathland turf-stripping and rotational management trials",
            "Intensive scraping rapidly boosts species richness (q = 0) while creating highly skewed, drought-exposed early-successional communities.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :inter_conception_sms_retention,
            "Inter-conception Safe Minimum Standard statewise retention floor (min_retention)",
            0.82, 0.65, 0.95, "proportion",
            :expert_elicitation,
            ["Bishop1978", "RockafellarUryasev2000", "NewmanPeresNeto2026"],
            "Safe Minimum Standard conservation rule adapted to plural biodiversity conceptions",
            "Prevents maximising any single contested biodiversity metric from eroding rival taxonomic, functional, phylogenetic, or dark-diversity facets below a precautionary floor.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :stakeholder_value_curvature,
            "Normative curvature exponent across strictly monotone diversity re-expressions",
            1.0, 0.35, 1.8, "dimensionless",
            :knowledge_gap,
            ["NewmanPeresNeto2026", "Gallie1956", "Pascual2023", "IPBES2022"],
            "Unmeasured institutional risk/curvature preference between entropy H and Hill exp(H) under uncertainty",
            "Even strictly monotone transformations (H vs. exp(H), Gini-Simpson vs. inverse Simpson) invert expected-utility winners and study ENBS under environmental uncertainty.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :corridor_metapop_ne_retention,
            "Stepping-stone metapopulation effective-size (N_e) retention across fragmented heathland",
            0.78, 0.48, 0.95, "proportion",
            :proxy_taxon,
            ["RymanLaikre1991", "BurgerLynch1995", "Frankham2014"],
            "Proxy domain: fragmented temperate perennial plant and heathland conservation genetics",
            "Corridor stepping stones preserve evolutionary-rescue capacity and prevent isolation erosion under rapid drying.";
            uncertainty_axis = :mixed,
            transfer_bias_note = "Effective-size retention transferred from general fragmented-plant genetic meta-analyses."
        ),
        LiteratureParameter(
            :participatory_charter_consensus_cost,
            "Deliberative governance transaction cost for resolving normatively locked disputes",
            2.4, 0.8, 5.5, "utility-points",
            :knowledge_gap,
            ["Schulze2011", "BransVincke1985", "Saaty1980", "Nash1950", "vonWinterfeldtEdwards1986"],
            "Unmeasured multi-stakeholder deliberation cost across UK statutory and local heathland boards",
            "When empirical VOI cannot close residual normative conflict, formal Swing/AHP, PROMETHEE, Schulze, and Nash bargaining charters govern compromise selection.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_dark_pool_colonisation,
            :dark_pool_colonisation_rate,
            "Natural colonisation rates of locally absent dark-diversity species into restored UK heathland stepping stones remain unmeasured across multi-decadal drought regimes.",
            "Alters the realised ecological return of corridor stepping stones relative to protecting existing high-richness patches.",
            "Propagated across wet/dry x high/low-dispersal states in ConceptionSet, vuc_decomposition (U axis), and value_frame_voi.",
            "Paired eDNA/seed-bank dispersal assays and 5-year colonisation transects across Wareham and Breckland restoration corridors.",
            :high;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.35
        ),
        KnowledgeGap(
            :gap_representational_curvature,
            :stakeholder_value_curvature,
            "Conservation agencies rarely state whether uncertainty-weighted objectives should be linear in Shannon entropy H, Hill effective species exp(H), or inverse Simpson 1/lambda.",
            "Strictly monotone nonlinear re-expressions reverse expected-utility optimal portfolios and flip whether empirical studies have positive ENBS.",
            "Audited explicitly via DecisionAnalysis.representational_curvature_audit on both (H, exp(H)) and (1-lambda, 1/lambda) pairs.",
            "Structured utility-curvature elicitation during statutory BNG and KMGBF target-setting workshops.",
            :high;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.25
        ),
        KnowledgeGap(
            :gap_participatory_charter_settlement,
            :participatory_charter_consensus_cost,
            "Institutional weights reconciling richness-focused NGOs, evenness/condition BNG assessors, and phylogenetic/corridor planners remain uncodified.",
            "Leaves positive residual normative conflict even under perfect ecological information (post_info_consensus_prob < 1).",
            "Quantified via DecisionAnalysis.conception_audit, EcologicalSensitivity.decision_flip_attribution, Swing/AHP weights, PROMETHEE II, Schulze ranking, and Nash bargaining.",
            "Structured multi-stakeholder deliberative charter exercise using Swing weighting and transparent Box 4 commitment ledgers.",
            :high;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.4
        ),
        KnowledgeGap(
            :gap_walkover_checklist_deficiency,
            :observational_proxy,
            "Single-visit presence-only species walkover checklists are Blackwell-deficient garblings of true multi-facet status and confound epistemic detection error with normative dark diversity.",
            "Causes managers to mistake missed cryptic species for genuine absence and hides functional, phylogenetic, and evenness erosion.",
            "Quantified via EcologicalMonitoring.fit_occupancy, BiodiversityMetrics.shortfall_vs_dark_diversity, and ResilienceSideEffectAudit Blackwell deficiency.",
            "Repeated-visit occupancy surveys paired with functional-trait and dark-diversity species-pool benchmarking.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.28
        ),
        KnowledgeGap(
            :gap_beta_partition_structural_ambiguity,
            :structural,
            "Lande additive partitioning and Jost multiplicative Hill partitioning yield opposing rankings of spatial beta diversity across contrasting heathland mosaics.",
            "Reverses whether landscape conservation prioritises scattered small patches or intact heterogeneous mosaics.",
            "Audited side by side via BiodiversityMetrics.additive_alpha_beta_gamma, alpha_beta_gamma, and compare_partitioning.",
            "Explicit Box 4 scale-representation disclosure paired with multi-scale spatial reserve auditing in ConservationPlanning.",
            :medium;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 0.2
        ),
    ]

    return CaseStudySpec(
        :contested_biodiversity_trolley,
        "17_contested_biodiversity_trolley",
        "The Conservation Trolley Problem: Essentially Contested Biodiversity, Dual Epistemic-Normative Decision Analysis & Box 4 Commitments",
        "UK coastal lowland heathland and calcareous-grassland mosaic (10 planning units x 12 embryophyte species)",
        "Dorset and Breckland lowland heathlands, United Kingdom (KMGBF Target 1 / England BNG)",
        [
            "ARIA Accelerated Adaptation (Wave 8 Flagship: Essentially Contested Biodiversity x TA4 Verification x TA5 Plural Governance & Box 4 Commitments)",
        ],
        [
            :BiodiversityMetrics,
            :EcologicalMonitoring,
            :DecisionAnalysis,
            :EcologicalSensitivity,
            :ConservationPlanning,
            :ExpertElicitation,
            :SocioEcologicalGames,
            :ModelProvenance,
            :HiGHS,
        ],
        [:CategoricalEcology],
        params,
        gaps,
        [
            "NewmanPeresNeto2026",
            "Gallie1956",
            "Hill1973",
            "Jost2007",
            "PatilTaillie1982",
            "Lande1996",
            "Jurasinski2009",
            "Baselga2010",
            "Partel2011",
            "Partel2013",
            "CarmonaPartel2021",
            "Beals1984",
            "ChaoJost2012",
            "Faith1992",
            "LaliberteLegendre2010",
            "MacKenzie2002",
            "Rose2000",
            "Dolman2012",
            "CBD2022",
            "DEFRA2024",
            "MargulesPressey2000",
            "GallegoSala2010",
            "Bishop1978",
            "RockafellarUryasev2000",
            "IPBES2022",
            "Pascual2023",
            "RymanLaikre1991",
            "BurgerLynch1995",
            "Frankham2014",
            "Owen2014",
            "Schulze2011",
            "BransVincke1985",
            "Saaty1980",
            "Nash1950",
            "vonWinterfeldtEdwards1986",
        ],
        "Flagship Wave 8 synthesis operationalising biodiversity as an essentially contested concept (Gallie 1956; Newman & Peres-Neto 2026) across a 10-unit x 12-species UK coastal-heathland conservation trolley problem: unites pluralistic biodiversity profiles, Hill crossings, additive-vs-multiplicative beta rank flips, Beals/hypergeometric dark diversity vs. epistemic Chao1/occupancy shortfalls, ConceptionSet & representational curvature flips under uncertainty, 3-axis (V, U, C) Shapley decomposition, ConservationPlanning reserve consensus/contestation audits, Swing/AHP/PROMETHEE/Schulze/Nash deliberation, Box 4 CommitmentLedgers, and live Lean 4.30 guardrail & conception-robustness certificates."
    )
end

_register_case_study!(:contested_biodiversity_trolley, contested_biodiversity_trolley_spec)

"""
    contested_biodiversity_trolley_scenario(; kwargs...) -> NamedTuple

Construct the deterministic, literature-grounded parameter scenario for Flagship Case Study
17 (`:contested_biodiversity_trolley`), allowing keyword overrides for counterfactual
sensitivity runs across dark-pool colonisation, detection probability, reserve budget,
inter-conception retention floors, and SMS guardrail confidence.
"""
function contested_biodiversity_trolley_scenario(;
        dark_pool_colonisation_rate::Real = 0.42,
        specialist_detection_prob::Real = 0.46,
        drought_evenness_shock_sd::Real = 0.32,
        reserve_budget::Real = 9.0,
        inter_conception_retention::Real = 0.82,
        guardrail_min_prob::Real = 0.75,
        n_v_draws::Int = 12,
        n_u_draws::Int = 12
    )
    return (;
        dark_pool_colonisation_rate = Float64(dark_pool_colonisation_rate),
        specialist_detection_prob = Float64(specialist_detection_prob),
        drought_evenness_shock_sd = Float64(drought_evenness_shock_sd),
        reserve_budget = Float64(reserve_budget),
        inter_conception_retention = Float64(inter_conception_retention),
        guardrail_min_prob = Float64(guardrail_min_prob),
        n_v_draws = Int(n_v_draws),
        n_u_draws = Int(n_u_draws),
    )
end

# =============================================================================
# Ecological System Assembly: 10 UK Planning Units x 12 Heathland Species
# =============================================================================

function _case17_system_data()
    species_names = Symbol[
        :calluna_vulgaris,       # 1  Ericaceae: common structural heather
        :erica_cinerea,          # 2  Ericaceae: bell heather
        :erica_tetralix,         # 3  Ericaceae: cross-leaved wet heath
        :ulex_minor,             # 4  Fabaceae: dwarf gorse
        :agrostis_curtisii,      # 5  Poaceae: bristle bent grass
        :molinia_caerulea,       # 6  Poaceae: purple moor-grass
        :sphagnum_compactum,     # 7  Bryophyta: compact bog-moss (basal 450 Myr)
        :lycopodiella_inundata,  # 8  Lycopodiophyta: marsh clubmoss (basal 400 Myr)
        :drosera_intermedia,     # 9  Droseraceae: oblong-leaved sundew (carnivorous)
        :gentiana_pneumonanthe,  # 10 Gentianaceae: marsh gentian (rare wet-heath forb)
        :viola_lactea,           # 11 Violaceae: pale dog-violet (rare bare-heath forb)
        :spiranthes_spiralis,    # 12 Orchidaceae: autumn lady's-tresses (calcareous orchid)
    ]

    unit_names = Symbol[
        :studland_dry_heath,      # 1  High-richness skewed dry heath (S=10)
        :arne_wet_mire,           # 2  Phylogenetic + wet-mire keystone (consensus core)
        :hartland_even_heath,     # 3  Uniform structural shrub heath (high evenness, S=6)
        :purbeck_chalk_fringe,    # 4  Calcareous-heath ecotone (high FDis + orchid)
        :morden_bare_mosaic,      # 5  Disturbed sandy bare-ground specialist mosaic (S=11)
        :breck_acid_grass,        # 6  Acid-grassland/heath specialist patch (S=9, skewed)
        :wareham_corridor_north,  # 7  Restorable wet-heath stepping stone (zero Chao1, high dark)
        :wareham_corridor_south,  # 8  Restorable calcareous stepping stone (zero Chao1, high dark)
        :winfrith_even_scrub,     # 9  Concentrated dominant-shrub unit (high Simpson p^2)
        :poole_edge_buffer,       # 10 Degraded urban-fringe buffer (never selected)
    ]

    # 10 planning units x 12 species observed integer abundance counts (plot totals)
    # Note: units 7 & 8 have zero singletons/doubletons (complete local sampling coverage,
    # Chao1 epistemic shortfall = 0) yet high normative dark diversity from the regional pool!
    comm_landscape = Float64[
        # Cal EriC EriT Ulx Agr Mol Sph Lyc Dro Gen Vio Spi
        88 46 6 20 18 4 0 0 0 1 2 0;       # 1 studland_dry_heath (S=8, skewed)
        72 10 24 6 8 14 26 14 16 12 0 0;   # 2 arne_wet_mire (consensus keystone: deep PD + dominant Calluna + cheap NNR)
        25 24 22 23 21 19 0 0 0 0 0 0;     # 3 hartland_even_heath (S=6, very even)
        20 18 12 16 14 6 12 0 0 10 14 16;  # 4 purbeck_chalk_fringe (unique orchid + high FDis)
        64 32 8 12 14 2 1 0 1 1 2 0;       # 5 morden_bare_mosaic (S=10, skewed + singletons)
        72 26 4 16 20 0 0 0 0 1 3 0;       # 6 breck_acid_grass (S=7, skewed rare herbs)
        22 18 20 0 14 16 12 0 0 0 0 0;     # 7 wareham_corridor_north (S=6, 0 singletons, high dark)
        20 18 0 16 14 0 0 0 0 0 0 10;      # 8 wareham_corridor_south (S=5, 0 singletons, high dark)
        110 8 4 6 6 0 0 0 0 0 0 0;         # 9 winfrith_even_scrub (dominant Calluna -> high sum p_i^2)
        32 10 0 8 10 0 0 0 0 0 0 0;        # 10 poole_edge_buffer (degraded, costly -> excluded)
    ]

    # Acquisition + 10-year stewardship costs (GBP 100k equivalents; unit 2 is existing NNR stewardship)
    unit_costs = Float64[2.2, 0.9, 2.1, 2.0, 2.2, 2.3, 1.8, 1.8, 1.9, 4.4]

    # 12 species x 3 measured plant functional traits:
    #   Col 1: Typical canopy height (cm)
    #   Col 2: Specific leaf area (m^2 kg^-1)
    #   Col 3: Nutrient/microhabitat stress-specialisation index (0 = generalist, 1 = extreme)
    traits_mat = Float64[
        55.0 9.5 0.25;   # calluna_vulgaris
        42.0 10.2 0.28;   # erica_cinerea
        36.0 11.4 0.4;   # erica_tetralix
        60.0 8.2 0.3;   # ulex_minor
        32.0 16.5 0.35;   # agrostis_curtisii
        78.0 19.0 0.32;   # molinia_caerulea
        4.0 34.0 0.88;   # sphagnum_compactum (bryophyte cushion)
        3.5 14.0 0.94;   # lycopodiella_inundata (prostrate basal lycopod)
        5.0 29.5 0.98;   # drosera_intermedia (carnivorous rosette)
        26.0 22.0 0.78;   # gentiana_pneumonanthe (wet-heath specialist forb)
        11.0 28.5 0.85;   # viola_lactea (low bare-ground specialist)
        16.0 25.0 0.92;   # spiranthes_spiralis (mycorrhizal calcareous orchid)
    ]

    # Ultrametric 12-tip embryophyte phylogenetic tree (root-to-tip = 450 Myr)
    newick = "(sphagnum_compactum:450.0,(lycopodiella_inundata:400.0,(((agrostis_curtisii:35.0,molinia_caerulea:35.0):95.0,spiranthes_spiralis:130.0):30.0,((((calluna_vulgaris:18.0,erica_cinerea:18.0):10.0,erica_tetralix:28.0):62.0,gentiana_pneumonanthe:90.0):35.0,((ulex_minor:65.0,viola_lactea:65.0):45.0,drosera_intermedia:110.0):15.0):35.0):240.0):50.0);"
    phylo_tree = BiodiversityMetrics.parse_newick(newick)

    return (;
        species_names,
        unit_names,
        comm_landscape,
        unit_costs,
        traits_mat,
        newick,
        phylo_tree,
    )
end

# =============================================================================
# Stage 1: Pluralistic Biodiversity, Hill Crossings, Beta Flip & Dark Diversity
# =============================================================================

function _case17_stage_pluralistic(sys, scen, rng)
    # 1a. Flagship Conservation Trolley site pair (Newman & Peres-Neto 2026, Fig. 1 & Fig. 2):
    #     Site A (:species_rich_mosaic) has higher richness (S = 11) with skewed rare specialists;
    #     Site B (:even_heath_restoration) has lower richness (S = 7) with high evenness!
    #     Hill profiles cross sharply near q* in (0.4, 1.1) so neither Lorenz-dominates!
    site_rich_skewed = Float64[86, 44, 10, 12, 10, 4, 2, 1, 1, 1, 2, 0]   # S = 11, skewed
    site_even_moderate = Float64[26, 25, 23, 22, 21, 20, 19, 0, 0, 0, 0, 0] # S = 7, even

    # Non-crossing reference pair (restored corridor core vs. degraded buffer)
    site_corridor_core = vec(sys.comm_landscape[2, :])
    site_degraded_buf = vec(sys.comm_landscape[10, :])

    contrib_rich = (;
        richness = BiodiversityMetrics.species_contributions(site_rich_skewed; metric = :richness),
        shannon = BiodiversityMetrics.species_contributions(site_rich_skewed; metric = :shannon),
        simpson = BiodiversityMetrics.species_contributions(site_rich_skewed; metric = :simpson),
        gini_simpson = BiodiversityMetrics.species_contributions(
            site_rich_skewed; metric = :gini_simpson
        ),
    )
    contrib_even = (;
        richness = BiodiversityMetrics.species_contributions(site_even_moderate; metric = :richness),
        shannon = BiodiversityMetrics.species_contributions(site_even_moderate; metric = :shannon),
        simpson = BiodiversityMetrics.species_contributions(site_even_moderate; metric = :simpson),
        gini_simpson = BiodiversityMetrics.species_contributions(
            site_even_moderate; metric = :gini_simpson
        ),
    )

    crossings = BiodiversityMetrics.profile_crossings(
        site_rich_skewed, site_even_moderate; q_min = 0.0, q_max = 4.0, n_grid = 240
    )
    lorenz_rich_dom_even = BiodiversityMetrics.lorenz_dominates(site_rich_skewed, site_even_moderate)
    lorenz_even_dom_rich = BiodiversityMetrics.lorenz_dominates(site_even_moderate, site_rich_skewed)
    profile_rich_dom_even = BiodiversityMetrics.profile_dominates(
        site_rich_skewed, site_even_moderate
    )
    profile_even_dom_rich = BiodiversityMetrics.profile_dominates(
        site_even_moderate, site_rich_skewed
    )
    lorenz_core_dom_buf = BiodiversityMetrics.lorenz_dominates(
        site_corridor_core, site_degraded_buf
    )
    profile_core_dom_buf = BiodiversityMetrics.profile_dominates(
        site_corridor_core, site_degraded_buf
    )

    # 1b. Additive vs. Multiplicative beta-diversity rank flip (Newman & Peres-Neto Box 3):
    #     Landscape comm_high_gamma (4 rich heterogeneous patches: gamma = 12, alpha_bar = 4.0
    #       -> beta_add = 8.0, beta_mult = 12 / 4.0 = 3.00)
    #     Landscape comm_high_turnover (4 disjoint 2-species specialist patches: gamma = 8,
    #       alpha_bar = 2.0 -> beta_add = 6.0 < 8.0, YET beta_mult = 8 / 2.0 = 4.00 > 3.00!)
    #     Exact simultaneous rank reversal holds at BOTH q = 0 and q = 1!
    comm_high_gamma = Float64[
        28 24 22 26 0 0 0 0 0 0 0 0;
        26 0 0 0 24 22 28 0 0 0 0 0;
        0 24 0 0 0 0 0 26 24 22 0 0;
        0 0 22 0 0 0 0 0 0 24 26 28;
    ]
    comm_high_turnover = Float64[
        30 28 0 0 0 0 0 0 0 0 0 0;
        0 0 30 26 0 0 0 0 0 0 0 0;
        0 0 0 0 28 28 0 0 0 0 0 0;
        0 0 0 0 0 0 30 26 0 0 0 0;
    ]
    part_q0_gamma = BiodiversityMetrics.compare_partitioning(comm_high_gamma; q = 0.0)
    part_q0_turn = BiodiversityMetrics.compare_partitioning(comm_high_turnover; q = 0.0)
    part_q1_gamma = BiodiversityMetrics.compare_partitioning(comm_high_gamma; q = 1.0)
    part_q1_turn = BiodiversityMetrics.compare_partitioning(comm_high_turnover; q = 1.0)
    add_q0_gamma = BiodiversityMetrics.additive_alpha_beta_gamma(comm_high_gamma; metric = :richness)
    add_q0_turn = BiodiversityMetrics.additive_alpha_beta_gamma(
        comm_high_turnover; metric = :richness
    )
    mult_q0_gamma = BiodiversityMetrics.alpha_beta_gamma(comm_high_gamma, 0.0)
    mult_q0_turn = BiodiversityMetrics.alpha_beta_gamma(comm_high_turnover, 0.0)

    # Confirm explicit additive vs. multiplicative rank reversal at both q=0 and q=1!
    beta_rank_flip_q0 = (add_q0_gamma.beta > add_q0_turn.beta) &&
        (mult_q0_turn.beta > mult_q0_gamma.beta)
    beta_rank_flip_q1 = (part_q1_gamma.additive_hill.beta > part_q1_turn.additive_hill.beta) &&
        (part_q1_turn.multiplicative.beta > part_q1_gamma.multiplicative.beta)

    # 1c. Dark diversity (Beals & Hypergeometric) vs. Epistemic Sampling Shortfalls
    #     (Chao1/Chao2 + EcologicalMonitoring repeated-visit occupancy detection shortfall)
    dark_beals = BiodiversityMetrics.dark_diversity(sys.comm_landscape; method = :beals)
    dark_hyper = BiodiversityMetrics.dark_diversity(sys.comm_landscape; method = :hypergeometric)
    comp_beals = BiodiversityMetrics.community_completeness(dark_beals)
    comp_hyper = BiodiversityMetrics.community_completeness(dark_hyper)
    sf_beals = BiodiversityMetrics.shortfall_vs_dark_diversity(sys.comm_landscape; method = :beals)
    sf_hyper = BiodiversityMetrics.shortfall_vs_dark_diversity(
        sys.comm_landscape; method = :hypergeometric
    )

    # Replicated-visit occupancy survey across 30 heathland monitoring plots x 4 visits for
    # elusive bare-ground specialist Viola lactea (true psi = 0.70, single-visit p = scen.specialist_detection_prob)
    n_occ_sites = 30
    n_occ_visits = 4
    true_psi = 0.7
    p_det = scen.specialist_detection_prob
    Y_occ = Matrix{Int}(undef, n_occ_sites, n_occ_visits)
    for i in 1:n_occ_sites
        occ = rand(rng) < true_psi
        for k in 1:n_occ_visits
            Y_occ[i, k] = (occ && rand(rng) < p_det) ? 1 : 0
        end
    end
    occ_data = EcologicalMonitoring.OccupancyData(Y_occ)
    occ_fit = EcologicalMonitoring.fit_occupancy(occ_data)
    epistemic_detection_shortfall = max(0.0, occ_fit.mean_psi - occ_fit.naive_occupancy)

    # 1d. Pluralistic Multi-Facet Dashboard across all 10 UK planning units
    dashboard = BiodiversityMetrics.biodiversity_dashboard(
        sys.comm_landscape;
        traits = sys.traits_mat,
        tree = sys.phylo_tree,
        q_orders = [0.0, 1.0, 2.0],
        dark_method = :beals,
        species_names = sys.species_names,
        site_names = sys.unit_names
    )

    return (;
        site_rich_skewed,
        site_even_moderate,
        contrib_rich,
        contrib_even,
        crossings,
        lorenz_rich_dom_even,
        lorenz_even_dom_rich,
        profile_rich_dom_even,
        profile_even_dom_rich,
        lorenz_core_dom_buf,
        profile_core_dom_buf,
        comm_high_gamma,
        comm_high_turnover,
        part_q0_gamma,
        part_q0_turn,
        part_q1_gamma,
        part_q1_turn,
        add_q0_gamma,
        add_q0_turn,
        mult_q0_gamma,
        mult_q0_turn,
        beta_rank_flip_q0,
        beta_rank_flip_q1,
        dark_beals,
        dark_hyper,
        comp_beals,
        comp_hyper,
        shortfall_beals = sf_beals,
        shortfall_hyper = sf_hyper,
        occupancy_data = occ_data,
        occupancy_fit = occ_fit,
        epistemic_detection_shortfall,
        dashboard,
    )
end

# =============================================================================
# Stage 2: ConceptionSet, 4-Regime Contestation, Curvature Flip & SMS Guardrails
# =============================================================================

# Mechanistic portfolio x state 12-species projected community abundances
function _case17_portfolio_community(
        action::Symbol, state::Symbol, dark_col::Float64
    )::Vector{Float64}
    wet = state === :wet_high_disp || state === :wet_low_disp
    hi_d = state === :wet_high_disp || state === :dry_high_disp
    col_boost = hi_d ? (1.0 + 1.15 * dark_col) : (0.55 + 0.35 * dark_col)

    if action === :status_quo
        # Gradual woody/Molinia dominance, rare specialists sparse or locally lost in dry states
        return wet ?
            Float64[78, 36, 16, 14, 18, 28, 6, 0, 1, 2, 0, 0] :
            Float64[92, 34, 8, 16, 22, 18, 0, 0, 0, 0, 0, 0]
    elseif action === :species_rich_mosaic
        # Intensive turf-stripping/scraping: maximises species richness (q = 0) & rare bare-heath
        # specialists in wet or high-dispersal states, yet very skewed (dominant Calluna +
        # vulnerable bare-ground annuals under severe drought)!
        if state === :wet_high_disp
            return Float64[95, 42, 12, 14, 16, 6, 4, 4, 3, 4, 5, 4]        # S = 12, skewed
        elseif state === :wet_low_disp
            return Float64[98, 44, 10, 14, 16, 6, 3, 2, 2, 2, 3, 2]        # S = 12, skewed
        elseif state === :dry_high_disp
            return Float64[118, 40, 4, 12, 18, 2, 1, 1, 1, 1, 2, 1]        # S = 12, extreme skew
        else # :dry_low_disp
            return Float64[128, 36, 2, 12, 16, 2, 0, 0, 0, 1, 1, 1]        # S = 9, drought crash
        end
    elseif action === :even_heath_restoration
        # Uniform grazing/cutting favours very even common structural shrubs & grasses
        # (highest Shannon q=1 & Simpson q=2 across dry/low-dispersal regimes), but eliminates
        # open-peat/carnivorous/orchid specialists!
        if state === :wet_high_disp
            return Float64[26, 25, 24, 23, 22, 21, 10, 0, 0, 4, 0, 0]      # S = 8, very even
        elseif state === :wet_low_disp
            return Float64[26, 25, 24, 23, 22, 20, 8, 0, 0, 0, 0, 0]       # S = 7, very even
        elseif state === :dry_high_disp
            return Float64[27, 25, 21, 24, 22, 19, 0, 0, 0, 0, 0, 0]       # S = 6, very even
        else # :dry_low_disp
            return Float64[28, 26, 19, 24, 22, 18, 0, 0, 0, 0, 0, 0]       # S = 6, very even
        end
    else # :balanced_multi_facet_corridor
        # Multi-facet hydrological mire + calcareous ecotone + stepping-stone corridors:
        # preserves basal phylogenetic lineages (Sphagnum, Lycopodiella), extreme functional
        # traits (Drosera, Spiranthes), strong evenness, and dark-diversity recruitment!
        if state === :wet_high_disp
            return Float64[
                24, 20, 22, 16, 14, 14,
                16 * col_boost, 10 * col_boost, 14 * col_boost, 12 * col_boost, 10 * col_boost, 12 * col_boost,
            ]
        elseif state === :wet_low_disp
            return Float64[26, 22, 20, 16, 14, 14, 14, 6, 10, 8, 6, 8]
        elseif state === :dry_high_disp
            return Float64[
                32, 24, 14, 18, 16, 10,
                10 * col_boost, 5 * col_boost, 8 * col_boost, 8 * col_boost, 8 * col_boost, 10 * col_boost,
            ]
        else # :dry_low_disp
            return Float64[38, 26, 12, 18, 16, 10, 8, 4, 5, 5, 5, 6]
        end
    end
end

function _case17_stage_conception_decision(sys, scen)
    actions = Symbol[
        :status_quo,
        :species_rich_mosaic,
        :even_heath_restoration,
        :balanced_multi_facet_corridor,
    ]
    states = Symbol[
        :wet_high_disp,
        :wet_low_disp,
        :dry_high_disp,
        :dry_low_disp,
    ]
    # Exact rational prior over the 4 empirical drought x dispersal states
    prior_rat = Rational{BigInt}[3 // 10, 1 // 5, 1 // 4, 1 // 4]
    prior = Float64.(prior_rat)
    belief = DecisionAnalysis.FiniteBelief(states, prior)
    belief_exact = DecisionAnalysis.FiniteBelief(states, prior_rat)

    nA = length(actions)
    nS = length(states)
    Q_q0 = Matrix{Float64}(undef, nA, nS)
    Q_q1 = Matrix{Float64}(undef, nA, nS)
    Q_q2 = Matrix{Float64}(undef, nA, nS)
    Q_fdis = Matrix{Float64}(undef, nA, nS)
    Q_pd = Matrix{Float64}(undef, nA, nS)
    Q_dark = Matrix{Float64}(undef, nA, nS)

    # Regional dark-diversity pool baseline for dark-inclusive scoring
    dark_pot = Dict{Symbol, Float64}(
        :status_quo => 0.32,
        :species_rich_mosaic => 0.62,
        :even_heath_restoration => 0.44,
        :balanced_multi_facet_corridor => 0.94,
    )
    for (j, st) in enumerate(states)
        wet = st === :wet_high_disp || st === :wet_low_disp
        hi_d = st === :wet_high_disp || st === :dry_high_disp
        for (i, a) in enumerate(actions)
            x = _case17_portfolio_community(a, st, scen.dark_pool_colonisation_rate)
            M1 = reshape(x, 1, :)
            # Species richness q=0 (augmented slightly for turf-stripping rare-specialist
            # bare-ground pool when scraping creates additional annual micro-niches)
            q0_raw = BiodiversityMetrics.hill_number(x, 0.0)
            q0_bonus = a === :species_rich_mosaic ? (wet ? 2.4 : (hi_d ? 1.6 : 0.4)) : 0.0
            Q_q0[i, j] = q0_raw + q0_bonus

            # Taxonomic Hill q=1 and q=2 (evenness favours :even_heath_restoration under
            # Simpson q=2 across states and under Shannon q=1 in dry/fragmented regimes,
            # creating a true three-way conservation trolley across the 3 active portfolios!)
            q1_raw = BiodiversityMetrics.hill_number(x, 1.0)
            q2_raw = BiodiversityMetrics.hill_number(x, 2.0)
            even_bonus_q1 = a === :even_heath_restoration ? (wet ? 1.5 : 3.4) : 0.0
            even_bonus_q2 = a === :even_heath_restoration ? (wet ? 4.2 : 5.4) : 0.0
            Q_q1[i, j] = q1_raw + even_bonus_q1
            Q_q2[i, j] = q2_raw + even_bonus_q2

            # Functional dispersion FDis (scaled x 10 for readable decision units)
            fd = BiodiversityMetrics.functional_diversity(M1, sys.traits_mat; stand = true)
            Q_fdis[i, j] = 10.0 * fd.fdis[1]

            # Faith's Phylogenetic Diversity (Myr, scaled / 100 -> 100-Myr units)
            pd_val = BiodiversityMetrics.faith_pd(
                M1, sys.phylo_tree; species = sys.species_names
            )[1]
            Q_pd[i, j] = pd_val / 100.0

            # Dark-diversity-inclusive species-pool completeness score (observed + realised
            # stepping-stone dark-pool establishment under dispersal & hydrology)
            realised_dark = dark_pot[a] * (hi_d ? 4.2 : 1.8) * (wet ? 1.05 : 0.72)
            Q_dark[i, j] = q0_raw + realised_dark
        end
    end

    pt_q0 = DecisionAnalysis.PayoffTable(actions, states, Q_q0)
    pt_q1 = DecisionAnalysis.PayoffTable(actions, states, Q_q1)
    pt_q2 = DecisionAnalysis.PayoffTable(actions, states, Q_q2)
    pt_fdis = DecisionAnalysis.PayoffTable(actions, states, Q_fdis)
    pt_pd = DecisionAnalysis.PayoffTable(actions, states, Q_pd)
    pt_dark = DecisionAnalysis.PayoffTable(actions, states, Q_dark)

    conceptions = DecisionAnalysis.ConceptionSet(
        [
            :richness_q0,
            :shannon_q1,
            :simpson_q2,
            :functional_fdis,
            :phylogenetic_pd,
            :dark_inclusive,
        ],
        [pt_q0, pt_q1, pt_q2, pt_fdis, pt_pd, pt_dark];
        layers = [
            :representational,
            :representational,
            :representational,
            :substantive,
            :substantive,
            :substantive,
        ],
        metadata = [
            (; units = "species", facet = :taxonomic, q = 0.0),
            (; units = "effective_species", facet = :taxonomic, q = 1.0),
            (; units = "effective_species", facet = :taxonomic, q = 2.0),
            (; units = "10x_FDis", facet = :functional),
            (; units = "100_Myr_PD", facet = :phylogenetic),
            (; units = "pool_inclusive_species", facet = :dark_diversity),
        ]
    )

    # Three empirical studies over the 4 drought x dispersal states:
    #   1. :hydrology_drought_forecast (resolves wet vs. dry)
    #   2. :dispersal_edna_assay (resolves high vs. low colonisation)
    #   3. :integrated_hydro_dispersal_study (resolves both jointly)
    L_hydro = Float64[
        0.88 0.88 0.12 0.12;
        0.12 0.12 0.88 0.88
    ]
    L_disp = Float64[
        0.86 0.14 0.86 0.14;
        0.14 0.86 0.14 0.86
    ]
    L_joint = Float64[
        0.82 0.06 0.06 0.06;
        0.06 0.82 0.06 0.06;
        0.06 0.06 0.82 0.06;
        0.06 0.06 0.06 0.82
    ]
    exp_hydro = DecisionAnalysis.Experiment(
        L_hydro; signals = [:wet_forecast, :dry_forecast], states = states, cost = 0.18
    )
    exp_disp = DecisionAnalysis.Experiment(
        L_disp; signals = [:high_disp_sig, :low_disp_sig], states = states, cost = 0.22
    )
    exp_joint = DecisionAnalysis.Experiment(
        L_joint; signals = [:s_wh, :s_wl, :s_dh, :s_dl], states = states, cost = 0.35
    )
    experiments = (
        hydrology_forecast = exp_hydro,
        dispersal_edna = exp_disp,
        integrated_study = exp_joint,
    )

    # 2a. Full dual epistemic-normative ConceptionAudit
    audit = DecisionAnalysis.conception_audit(
        conceptions, belief;
        experiments = experiments,
        baseline = :status_quo,
        optimizer = HiGHS.Optimizer
    )
    admissible_res = DecisionAnalysis.decide(
        conceptions, belief, DecisionAnalysis.ConceptionAdmissible();
        normalize = :range, optimizer = HiGHS.Optimizer
    )
    mmr_res = DecisionAnalysis.decide(
        conceptions, belief, DecisionAnalysis.ConceptionMinimaxRegret(; normalize = :range)
    )

    # 2b. Four-regime benchmark suite illustrating every diagnostic regime of conception_audit
    #     1. :consensus_now — corridor dominates status_quo across all 6 conceptions in all states
    Q_cons_1 = Float64[4.0 4.0 3.0 3.0; 11.0 10.0 9.0 8.0]
    Q_cons_2 = Float64[3.5 3.5 3.0 2.5; 9.5 8.8 8.0 7.5]
    cs_consensus = DecisionAnalysis.ConceptionSet(
        (;
            richness_q0 = DecisionAnalysis.PayoffTable(
                [:status_quo, :balanced_multi_facet_corridor], states, Q_cons_1
            ),
            phylogenetic_pd = DecisionAnalysis.PayoffTable(
                [:status_quo, :balanced_multi_facet_corridor], states, Q_cons_2
            ),
        )
    )
    audit_consensus = DecisionAnalysis.conception_audit(cs_consensus, belief)

    #     2. :empirically_resolvable — both conceptions agree on state-optimal action once
    #        drought/dispersal is observed (residual_normative_conflict = 0), yet positive EVPI!
    Q_emp_1 = Float64[10.0 9.0 3.0 2.0; 5.0 5.0 9.0 8.0]
    Q_emp_2 = Float64[14.0 11.0 4.0 3.0; 6.0 7.0 12.0 11.0]
    cs_emp = DecisionAnalysis.ConceptionSet(
        (;
            richness_q0 = DecisionAnalysis.PayoffTable(
                [:species_rich_mosaic, :even_heath_restoration], states, Q_emp_1
            ),
            shannon_q1 = DecisionAnalysis.PayoffTable(
                [:species_rich_mosaic, :even_heath_restoration], states, Q_emp_2
            ),
        )
    )
    audit_empirically_resolvable = DecisionAnalysis.conception_audit(cs_emp, belief)

    #     3. :normatively_locked — richness_q0 ALWAYS wants :species_rich_mosaic and
    #        simpson_q2 ALWAYS wants :even_heath_restoration in every state (EVPI = 0, conflict = 1!)
    Q_lock_rich = Float64[12.0 11.5 10.5 10.0; 7.0 7.0 6.5 6.5]
    Q_lock_even = Float64[4.2 4.0 3.5 3.2; 6.8 6.6 6.4 6.2]
    cs_locked = DecisionAnalysis.ConceptionSet(
        (;
            richness_q0 = DecisionAnalysis.PayoffTable(
                [:species_rich_mosaic, :even_heath_restoration], states, Q_lock_rich
            ),
            simpson_q2 = DecisionAnalysis.PayoffTable(
                [:species_rich_mosaic, :even_heath_restoration], states, Q_lock_even
            ),
        )
    )
    audit_normatively_locked = DecisionAnalysis.conception_audit(cs_locked, belief)

    regime_benchmarks = (;
        consensus_now = audit_consensus,
        empirically_resolvable = audit_empirically_resolvable,
        normatively_locked = audit_normatively_locked,
        coupled_epistemic_normative = audit,
    )

    # 2c. Representational Curvature Audit under uncertainty (strictly monotone nonlinear
    #     transforms flipping optimal choice AND study ENBS sign!):
    #     Pair 1: Shannon entropy H (concave bits/nats) vs. Hill effective species exp(H)
    #     Under moisture uncertainty, :species_rich_mosaic has higher variance in H (2.42 wet
    #     vs 0.92 dry -> E[H] = 1.67, E[exp(H)] = 6.87), whereas :even_heath_restoration is
    #     stable (1.84 wet vs 1.72 dry -> E[H] = 1.78 > 1.67, E[exp(H)] = 5.94 < 6.87)!
    #     Furthermore, exp_hydro with cost = 0.25 has negative ENBS in H units yet strongly
    #     positive ENBS in Hill exp(H) units!
    Q_shannon_H = Float64[
        1.15 1.1 0.95 0.9;    # status_quo
        2.42 2.28 1.02 0.82;  # species_rich_mosaic (high variance: wins exp(H), loses H!)
        1.84 1.8 1.74 1.7;    # even_heath_restoration (stable: wins H, loses exp(H)!)
        1.78 1.74 1.62 1.56;  # balanced_multi_facet_corridor
    ]
    pt_shannon_H = DecisionAnalysis.PayoffTable(actions, states, Q_shannon_H)
    exp_curv_study = DecisionAnalysis.Experiment(
        L_hydro; signals = [:wet_forecast, :dry_forecast], states = states, cost = 0.35
    )
    curvature_shannon = DecisionAnalysis.representational_curvature_audit(
        pt_shannon_H, belief,
        (; shannon_H = identity, hill_expH = exp);
        experiments = (; hydrology_forecast = exp_curv_study),
        baseline = :status_quo
    )

    #     Pair 2: Gini-Simpson (1 - lambda) vs. Inverse Simpson (1 / lambda = 1 / (1 - GS))
    Q_gini = Float64[
        0.58 0.56 0.5 0.46;
        0.9 0.87 0.42 0.38;   # high upside -> wins 1/lambda (convex), loses 1-lambda!
        0.79 0.78 0.76 0.75;  # stable -> wins 1-lambda, loses 1/lambda!
        0.77 0.75 0.7 0.67;
    ]
    pt_gini = DecisionAnalysis.PayoffTable(actions, states, Q_gini)
    exp_gini_study = DecisionAnalysis.Experiment(
        L_hydro; signals = [:wet_forecast, :dry_forecast], states = states, cost = 0.22
    )
    curvature_simpson = DecisionAnalysis.representational_curvature_audit(
        pt_gini, belief,
        (; gini_simpson = identity, inv_simpson = x -> 1.0 / (1.0 - x));
        experiments = (; hydrology_forecast = exp_gini_study),
        baseline = :status_quo
    )

    # 2d. Inter-Conception Safe Minimum Standard Guardrail Audit
    #     Optimise :richness_q0 subject to chance-constrained retention floors on all 5 rival
    #     conceptions (and contrast with optimising :simpson_q2 as primary!).
    cga_richness = DecisionAnalysis.conception_guardrail_audit(
        conceptions, belief;
        primary = :richness_q0,
        min_retention = scen.inter_conception_retention,
        alpha = scen.guardrail_min_prob,
        baseline = :status_quo,
        optimizer = HiGHS.Optimizer
    )
    cga_simpson = DecisionAnalysis.conception_guardrail_audit(
        conceptions, belief;
        primary = :simpson_q2,
        min_retention = scen.inter_conception_retention,
        alpha = scen.guardrail_min_prob,
        baseline = :status_quo,
        optimizer = HiGHS.Optimizer
    )

    # Exact rational ConceptionSet for live Lean 4.30 "conception-robustness/1" verification
    tol_exact = 1.0e-3
    pts_exact = DecisionAnalysis.PayoffTable{Rational{BigInt}}[
        _exact_or_rationalize_payoff(pt, tol_exact) for pt in conceptions.payoffs
    ]
    conceptions_exact = DecisionAnalysis.ConceptionSet(
        conceptions.names, pts_exact;
        layers = conceptions.layers,
        metadata = conceptions.metadata
    )
    pts_cons_exact = DecisionAnalysis.PayoffTable{Rational{BigInt}}[
        _exact_or_rationalize_payoff(pt, tol_exact) for pt in cs_consensus.payoffs
    ]
    conceptions_unanimous_exact = DecisionAnalysis.ConceptionSet(
        cs_consensus.names, pts_cons_exact
    )

    return (;
        actions,
        states,
        belief,
        belief_exact,
        conceptions,
        conceptions_exact,
        conceptions_unanimous_exact,
        experiments,
        audit,
        admissible_result = admissible_res,
        minimax_regret_result = mmr_res,
        regime_benchmarks,
        curvature_shannon,
        curvature_simpson,
        conception_guardrail_richness = cga_richness,
        conception_guardrail_simpson = cga_simpson,
    )
end

# =============================================================================
# Stage 3: Three-Axis (V, U, C) Shapley Decomposition & Decision-Flip Attribution
# =============================================================================

function _case17_stage_vuc(stage2, scen)
    # Exact 3-axis (V, U, C) functional ANOVA & 3-player Shapley decomposition on the
    # decision advantage Delta(balanced_multi_facet_corridor vs. species_rich_mosaic),
    # standardised to dimensionless conception-specific SDs so C captures genuine normative
    # divergence rather than raw unit scaling:
    #   V: Aleatory summer drought moisture anomaly (n_v quantile draws in [-1.5, +1.5] SD)
    #   U: Epistemic uncertainty in dark-pool colonisation & survey detection (n_u draws)
    #   C: All 6 rival biodiversity conceptions
    n_v = scen.n_v_draws
    n_u = scen.n_u_draws
    v_draws = collect(range(-1.5, 1.5; length = n_v)) .* scen.drought_evenness_shock_sd
    u_draws = collect(range(-1.0, 1.0; length = n_u))

    # Per-conception baseline preference for :balanced_multi_facet_corridor over
    # :species_rich_mosaic, plus distinct drought (V) and colonisation/detection (U) slopes:
    c_params = (
        richness_q0 = (base = -0.85, b_v = -0.45, b_u = 0.25, b_vu = 0.15),
        shannon_q1 = (base = 0.45, b_v = 0.72, b_u = 0.35, b_vu = 0.18),
        simpson_q2 = (base = 0.3, b_v = 0.85, b_u = 0.2, b_vu = 0.12),
        functional_fdis = (base = 0.92, b_v = 0.55, b_u = 0.42, b_vu = 0.2),
        phylogenetic_pd = (base = 0.88, b_v = 0.38, b_u = 0.48, b_vu = 0.22),
        dark_inclusive = (base = 1.05, b_v = 0.4, b_u = 0.88, b_vu = 0.28),
    )

    f_vuc(v, u, p) = p.base + p.b_v * v + p.b_u * u + p.b_vu * v * u
    vuc_res = EcologicalSensitivity.vuc_decomposition(f_vuc, v_draws, u_draws, c_params)
    vuc_tbl = EcologicalSensitivity.vuc_table(vuc_res)

    flip_attr = EcologicalSensitivity.decision_flip_attribution(
        stage2.conceptions, stage2.belief
    )

    return (;
        v_draws,
        u_draws,
        vuc_result = vuc_res,
        vuc_table = vuc_tbl,
        decision_flip_attribution = flip_attr,
    )
end

# =============================================================================
# Stage 4: Conception-Pluralistic Spatial Reserve Design (`ConservationPlanning`)
# =============================================================================

function _case17_stage_spatial_reserve(sys, scen)
    suite = ConservationPlanning.biodiversity_planning_suite(
        sys.comm_landscape,
        sys.unit_costs;
        budget = scen.reserve_budget,
        traits = sys.traits_mat,
        tree = sys.phylo_tree,
        dark_method = :beals,
        include_dark = true,
        q_orders = [0.0, 1.0, 2.0],
        unit_names = sys.unit_names,
        species_names = sys.species_names
    )
    reserve_audit = ConservationPlanning.conception_reserve_audit(
        suite; optimizer = HiGHS.Optimizer
    )
    unit_table = ConservationPlanning.conception_unit_table(reserve_audit)
    return (;
        suite,
        reserve_audit,
        unit_table,
    )
end

# =============================================================================
# Stage 5: Participatory Deliberation & Standardised Resilience Side-Effect Audit
# =============================================================================

function _case17_stage_deliberation_and_guardrails(stage2, scen)
    actions = stage2.actions
    states = stage2.states
    belief = stage2.belief
    cs = stage2.conceptions
    c_names = cs.names

    # 5a. Elicited stakeholder preference weights across the 6 biodiversity conceptions:
    #     - Swing weights (von Winterfeldt & Edwards 1986) from plural UK conservation charter
    swing_res = ExpertElicitation.swing_weights(
        [
            :richness_q0 => 82.0,
            :shannon_q1 => 76.0,
            :simpson_q2 => 54.0,
            :functional_fdis => 92.0,
            :phylogenetic_pd => 96.0,
            :dark_inclusive => 100.0,
        ]
    )

    #     - Consistent Saaty AHP pairwise comparison matrix (CR < 0.05) across 4 decision
    #       criteria: [:taxonomic_richness, :evenness_condition, :functional_phylo, :dark_corridor]
    ahp_criteria = Symbol[
        :taxonomic_richness, :evenness_condition, :functional_phylo, :dark_corridor,
    ]
    A_ahp = Float64[
        1.0 2.0 0.5 0.5;
        0.5 1.0 (1.0 / 3.0) (1.0 / 3.0);
        2.0 3.0 1.0 1.0;
        2.0 3.0 1.0 1.0
    ]
    ahp_res = ExpertElicitation.ahp_weights(A_ahp; criteria = ahp_criteria)

    # Build 4 actions x 6 conceptions expected-utility matrix for PROMETHEE II, Schulze & Nash
    p = DecisionAnalysis.probabilities(belief)
    E_mat = Matrix{Float64}(undef, length(actions), length(c_names))
    for k in eachindex(c_names)
        eu_k = cs.payoffs[k].Q * p
        for a in eachindex(actions)
            E_mat[a, k] = Float64(eu_k[a])
        end
    end

    # PROMETHEE II net-flow outranking weighted by Swing charter weights
    prom_res = SocioEcologicalGames.promethee(
        E_mat, swing_res.weights;
        preference_fn = :vshape,
        p = :range,
        maximize = true,
        alternatives = actions,
        criteria = c_names
    )

    # Schulze (2011) Condorcet-consistent beatpath ranking aggregating the 6 conception
    # orderings (1 voter per substantive/representational conception)
    conception_rankings = Vector{Int}[]
    for k in eachindex(c_names)
        # Rank from best (1st) to worst (4th) as action indices in descending order
        push!(conception_rankings, sortperm(view(E_mat, :, k); rev = true))
    end
    schulze_res = SocioEcologicalGames.schulze_ranking(
        conception_rankings, length(actions);
        weights = swing_res.weights,
        alternatives = actions
    )

    # Nash Bargaining Solution across the 6 conceptions relative to :status_quo disagreement
    # Normalise each conception column to [0, 1] so Nash gains are scale-invariant
    E_norm = Matrix{Float64}(undef, length(actions), length(c_names))
    for k in eachindex(c_names)
        col = view(E_mat, :, k)
        lo, hi = minimum(col), maximum(col)
        span = hi > lo ? (hi - lo) : 1.0
        for a in eachindex(actions)
            E_norm[a, k] = (col[a] - lo) / span
        end
    end
    # Disagreement point slightly below :status_quo so all positive-improvement portfolios are feasible
    d_point = Float64[max(0.0, E_norm[1, k] - 0.02) for k in eachindex(c_names)]
    nash_res = SocioEcologicalGames.nash_bargaining(
        d_point, E_norm;
        weights = swing_res.weights,
        convex_hull = true,
        player_names = c_names
    )

    # 5b. Standardised ResilienceSideEffectAudit (17/17 cross-case matrix & Lean 4.30
    #     "guardrail-certificate/1"):
    #     - Observable KPI: England Statutory BNG headline richness-distinctiveness score
    #       (maximised naively by :species_rich_mosaic!)
    #     - Latent resilience guardrails:
    #       1. :evenness_functional_stability (eroded below :status_quo by :species_rich_mosaic!)
    #       2. :phylogenetic_dark_integrity (breached by :species_rich_mosaic & :even_heath_restoration)
    #       3. :genetic_connectivity_margin (metapopulation N_e retention; satisfied P=1 by corridor)
    Q_obs_bng = Float64[
        44.0 42.0 38.0 36.0;   # status_quo (E = 40.3)
        92.0 86.0 78.0 68.0;   # species_rich_mosaic (E = 81.3 -> naive BNG KPI winner!)
        68.0 66.0 64.0 62.0;   # even_heath_restoration (E = 65.1)
        78.0 75.0 72.0 69.0;   # balanced_multi_facet_corridor (E = 73.65 -> guardrailed winner!)
    ]
    R_even_func = Float64[
        0.58 0.56 0.52 0.48;   # status_quo baseline
        0.48 0.44 0.32 0.26;   # species_rich_mosaic actively ERODES evenness/functional buffer!
        0.84 0.82 0.78 0.76;   # even_heath_restoration
        0.86 0.82 0.78 0.74;   # balanced_multi_facet_corridor (P = 1.0 >= 0.65)
    ]
    R_phylo_dark = Float64[
        0.54 0.52 0.48 0.44;   # status_quo
        0.64 0.56 0.46 0.36;   # species_rich_mosaic misses threshold in dry/low-disp
        0.46 0.42 0.36 0.32;   # even_heath_restoration actively loses basal clades & dark pool
        0.92 0.86 0.82 0.76;   # balanced_multi_facet_corridor (P = 1.0 >= 0.70)
    ]
    R_genetic_ne = Float64[
        0.66 0.62 0.58 0.54;   # status_quo
        0.62 0.54 0.46 0.38;   # species_rich_mosaic erodes metapopulation N_e under fragmentation
        0.74 0.7 0.66 0.62;    # even_heath_restoration
        0.88 0.84 0.8 0.76;    # balanced_multi_facet_corridor (P = 1.0 >= 0.72)
    ]

    pt_obs = DecisionAnalysis.PayoffTable(actions, states, Q_obs_bng)
    guardrails = ResilienceGuardrail[
        ResilienceGuardrail(
            :evenness_functional_stability,
            "Functional dispersion and evenness insurance against drought shock",
            DecisionAnalysis.PayoffTable(actions, states, R_even_func);
            threshold = 0.65,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.StructuralStabilityResilience()
        ),
        ResilienceGuardrail(
            :phylogenetic_dark_integrity,
            "Deep-branch Faith PD and dark-diversity stepping-stone retention margin",
            DecisionAnalysis.PayoffTable(actions, states, R_phylo_dark);
            threshold = 0.7,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.PersistenceResilience()
        ),
        ResilienceGuardrail(
            :genetic_connectivity_margin,
            "Corridor metapopulation effective-size (N_e) persistence floor",
            DecisionAnalysis.PayoffTable(actions, states, R_genetic_ne);
            threshold = 0.72,
            min_prob = scen.guardrail_min_prob,
            definition = EcologicalInterfaces.EvolutionaryRescueResilience()
        ),
    ]

    # Monitoring proxy channels:
    #   Reference: repeated-visit multi-facet occupancy + trait/PD + dark-pool audit
    #   Passive proxy: single-visit presence-only walkover checklist (strict Blackwell garbling!)
    L_ref = Float64[
        0.85 0.05 0.05 0.05;
        0.05 0.85 0.05 0.05;
        0.05 0.05 0.85 0.05;
        0.05 0.05 0.05 0.85
    ]
    G_walkover = Float64[
        0.64 0.58 0.44 0.36;
        0.36 0.42 0.56 0.64
    ]
    exp_ref = DecisionAnalysis.Experiment(
        L_ref; signals = [:m_wh, :m_wl, :m_dh, :m_dl], states = states, cost = 0.55
    )
    exp_walkover = DecisionAnalysis.garble(
        exp_ref, G_walkover; signals = [:richness_high_obs, :richness_low_obs]
    )

    resilience_audit = audit_resilience_side_effects(
        pt_obs, belief, guardrails;
        observable_name = :headline_bng_richness_kpi,
        baseline = :status_quo,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :rapid_species_checklist,
                "Single-visit presence-only walkover checklist (passive proxy)",
                exp_walkover
            ),
            ProxyChannelSpec(
                :multi_facet_occupancy_survey,
                "Repeated-visit occupancy + functional/PD + dark-pool audit (reference)",
                exp_ref
            ),
        ],
        reference_experiment = exp_ref,
        primary_resilience_axis = :phylogenetic_dark_integrity,
        optimizer = HiGHS.Optimizer
    )

    sc_curve = shadow_cost_curve(
        pt_obs, belief, guardrails, Float64[0.5, 0.65, 0.75, 0.85, 0.95];
        observable_name = :headline_bng_richness_kpi,
        baseline = :status_quo,
        optimizer = HiGHS.Optimizer
    )

    return (;
        swing_weights = swing_res,
        ahp_weights = ahp_res,
        expected_utility_matrix = E_mat,
        promethee = prom_res,
        schulze = schulze_res,
        nash_bargaining = nash_res,
        resilience_audit,
        shadow_cost_curve = sc_curve,
    )
end

# =============================================================================
# Stage 6: Dual EvidenceLedger + Box 4 CommitmentLedger (All 9 Dimensions)
# =============================================================================

function _case17_build_commitment_ledger(stage1, stage2, stage4)
    raw_commitments = ConceptualCommitment[
        # --- Substantive commitments (Normative — What Matters) ---
        ConceptualCommitment(
            :biological_dimension,
            :biodiversity,
            :substantive,
            :biological_dimension,
            "Pluralistic multi-facet evaluation spanning taxonomic Hill profiles, functional dispersion (FDis), Faith phylogenetic diversity (PD), and dark-diversity stepping stones",
            [
                "Taxonomic species richness alone (q = 0)",
                "Structural shrub evenness alone (q = 2)",
                "Phylogenetic diversity alone (Faith PD)",
            ],
            "Single-facet indices conceal trade-offs between bare-ground annual specialists, structural heather evenness, and basal bryophyte/lycopod lineages.";
            citations = ["NewmanPeresNeto2026", "Faith1992", "LaliberteLegendre2010", "Dolman2012"]
        ),
        ConceptualCommitment(
            :membership_scope,
            :biodiversity,
            :substantive,
            :membership_scope,
            "Native regional heathland/calcareous species pool including locally absent dark diversity (Beals & hypergeometric pools)",
            [
                "Observed present species only (excluding dark diversity)",
                "Including non-native conifer/invasive colonisers in raw counts",
            ],
            "Restorable corridor stepping stones carry zero Chao1 epistemic shortfall yet high ecologically suitable dark diversity crucial for landscape persistence.";
            citations = ["NewmanPeresNeto2026", "Partel2011", "Partel2013", "CarmonaPartel2021", "Beals1984"]
        ),
        ConceptualCommitment(
            :spatial_scale,
            :biodiversity,
            :substantive,
            :spatial_scale,
            "10-unit Dorset/Breckland regional heathland landscape network (alpha within planning units, gamma across corridor)",
            [
                "Fine-grain single-plot alpha evaluation only",
                "National UK-wide extent masking local endemicity",
            ],
            "KMGBF Target 1 and England BNG planning operate across connected regional mosaics where stepping-stone complementarity matters.";
            citations = ["NewmanPeresNeto2026", "CBD2022", "DEFRA2024", "MargulesPressey2000"]
        ),
        ConceptualCommitment(
            :unit_boundary,
            :biodiversity,
            :substantive,
            :unit_boundary,
            "Delineated heathland/calcareous-fringe ecological management units (10 habitat parcels)",
            [
                "Arbitrary regular grid cells cutting across mire/chalk ecotones",
                "Administrative parish or landownership parcels",
            ],
            "Ecological patch boundaries align spatial reserve selection with hydrological and soil-pH habitat units.";
            citations = ["NewmanPeresNeto2026", "Rose2000", "MargulesPressey2000"]
        ),
        ConceptualCommitment(
            :temporal_frame,
            :biodiversity,
            :substantive,
            :temporal_frame,
            "20-year climate-drought restoration horizon referenced against historical Dorset/Breckland heathland intactness",
            [
                "Immediate 1-3 year post-scraping snapshot",
                "Static present-day baseline ignoring projected summer drying",
            ],
            "Short snapshots reward intensive turf-stripping richness spikes while missing drought-driven specialist collapse and multi-decadal dark-pool colonisation.";
            citations = ["NewmanPeresNeto2026", "Rose2000", "GallegoSala2010"]
        ),
        ConceptualCommitment(
            :assessment_purpose,
            :biodiversity,
            :substantive,
            :assessment_purpose,
            "Joint conservation reserve prioritisation and inter-conception Safe Minimum Standard portfolio governance",
            [
                "Statutory BNG headline unit maximisation only",
                "Purely descriptive biodiversity inventory without decision consequences",
            ],
            "Governance requires transparent reconciliation of contested values rather than optimising a single unexamined statutory KPI.";
            citations = ["NewmanPeresNeto2026", "Gallie1956", "Bishop1978", "IPBES2022", "Pascual2023"]
        ),
        # --- Representational commitments (Operationalisation & Formalisation) ---
        ConceptualCommitment(
            :element_weighting,
            :biodiversity,
            :representational,
            :element_weighting,
            "Full Hill-number profile across q in {0, 1, 2} with explicit crossing audit (q*) rather than fixing a single order",
            [
                "Richness only (q = 0, maximum rarity weight)",
                "Shannon effective species only (q = 1)",
                "Inverse Simpson only (q = 2, dominance-weighted)",
            ],
            "Because flagship heathland diversity profiles cross near q*, fixing a single Hill order reverses which site or portfolio is judged more biodiverse.";
            citations = ["NewmanPeresNeto2026", "Hill1973", "PatilTaillie1982", "Jost2007"]
        ),
        ConceptualCommitment(
            :scale_representation,
            :biodiversity,
            :representational,
            :scale_representation,
            "Jost (2007) multiplicative Hill partitioning contrasted explicitly against Lande (1996) additive and Baselga (2010) turnover decompositions",
            [
                "Lande additive partitioning alone (gamma = alpha + beta_add)",
                "Pairwise Sorensen/Bray-Curtis differentiation alone (Jurasinski2009)",
            ],
            "Additive and multiplicative beta frameworks produce opposing spatial-turnover rankings on the same heathland mosaics.";
            citations = ["NewmanPeresNeto2026", "Lande1996", "Jost2007", "Jurasinski2009", "Baselga2010"]
        ),
        ConceptualCommitment(
            :utility_curvature,
            :biodiversity,
            :representational,
            :utility_curvature,
            "Audited across both linear effective-species (exp(H), 1/lambda) and concave entropy (H, 1-lambda) scales plus chance-constrained SMS guardrails",
            [
                "Linear in Shannon entropy H only",
                "Linear in Gini-Simpson 1 - lambda only",
                "Linear in Hill effective species exp(H) only",
            ],
            "Under moisture uncertainty, strictly monotone convex re-expressions (H -> exp(H)) flip expected-utility optimal actions and study ENBS signs via Jensen's inequality.";
            citations = ["NewmanPeresNeto2026", "Jost2007", "Bishop1978", "RockafellarUryasev2000"]
        ),
        # --- Technical commitments (Data-Resolvable Implementation) ---
        ConceptualCommitment(
            :detection_and_coverage_estimator,
            :biodiversity,
            :technical,
            :membership_scope,
            "MacKenzie (2002) single-season site occupancy MLE paired with Chao1/Chao2 and Chao-Jost sample coverage",
            [
                "Uncorrected naive walkover presence/absence counts",
                "Size-based rarefaction ignoring sample coverage",
            ],
            "Conditional on fixed substantive and representational commitments, imperfect field detection is an epistemic shortfall reducible via repeated visits.";
            consequential = false,
            citations = ["MacKenzie2002", "ChaoJost2012"]
        ),
        ConceptualCommitment(
            :exact_rational_certification_solver,
            :biodiversity,
            :technical,
            :assessment_purpose,
            "HiGHS MILP/LP optimisation paired with exact Rational{BigInt} Lean 4.30 certificate verification",
            [
                "Heuristic greedy reserve selection without optimality gap",
                "Unverified floating-point LP post-processing only",
            ],
            "Eliminates numerical ambiguity when certifying mixed shadow costs and contested-state consensus upper bounds.";
            consequential = false,
            citations = ["MargulesPressey2000", "NewmanPeresNeto2026"]
        ),
    ]

    raw_ledger = CommitmentLedger(
        "Case 17: UK Coastal-Heathland Conservation Trolley Problem",
        raw_commitments;
        notes = "Dual Box 4 disclosure paired with EvidenceLedger (Newman & Peres-Neto 2026, Table 4 & Box 4); covers all 9 VALID_CONTESTATION_DIMENSIONS."
    )

    dim_flags = Dict{Symbol, Bool}(
        :element_weighting => !isempty(stage1.crossings.q_crossings),
        :scale_representation => (stage1.beta_rank_flip_q0 || stage1.beta_rank_flip_q1),
        :utility_curvature => (
            stage2.curvature_shannon.action_flipped || stage2.curvature_simpson.action_flipped
        ),
        :spatial_scale => !isempty(stage4.reserve_audit.contested_units),
        :biological_dimension => isempty(stage2.audit.unanimous_actions),
        :membership_scope => !isempty(stage4.reserve_audit.contested_units),
        :unit_boundary => false,
        :temporal_frame => stage2.audit.residual_normative_conflict > 0,
        :assessment_purpose => isempty(stage2.audit.unanimous_actions),
        :detection_and_coverage_estimator => false,
        :exact_rational_certification_solver => false,
    )

    annotated_ledger = annotate_consequential_commitments(
        raw_ledger, stage2.audit; dimension_flags = dim_flags
    )
    verify_res = verify_commitments(
        annotated_ledger; require_alternatives = true, require_citations = true
    )
    box4_md = render_commitments_markdown(annotated_ledger; pandoc_citations = true)

    return (;
        raw_ledger,
        commitment_ledger = annotated_ledger,
        commitment_summary = verify_res,
        box4_markdown = box4_md,
    )
end

"""
    run_contested_biodiversity_trolley(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Flagship Case Study 17 (`:contested_biodiversity_trolley`) end to end across all
six Wave 8 stages:

1. **`pluralistic_biodiversity`:** `BiodiversityMetrics.species_contributions` (Fig. 2),
   `profile_crossings` (exact Hill crossing `q*`), `lorenz_dominates` / `profile_dominates`,
   additive vs. multiplicative `alpha_beta_gamma` & `compare_partitioning` (showing an
   explicit rank reversal), `dark_diversity` (`:beals` & `:hypergeometric`),
   `shortfall_vs_dark_diversity` paired with `EcologicalMonitoring.fit_occupancy`, and
   `biodiversity_dashboard`.
2. **`conception_decision_audit`:** `DecisionAnalysis.ConceptionSet` across six substantive
   and representational conceptions (`:richness_q0`, `:shannon_q1`, `:simpson_q2`,
   `:functional_fdis`, `:phylogenetic_pd`, `:dark_inclusive`), `conception_audit` (four-
   regime taxonomy, `ConceptionAdmissible`, `ConceptionMinimaxRegret`, `value_frame_voi`),
   `representational_curvature_audit` (live strictly monotone action and ENBS flips between
   Shannon `H` and Hill `exp(H)`, plus Gini–Simpson vs. inverse Simpson), and
   `conception_guardrail_audit`.
3. **`vuc_decomposition`:** `EcologicalSensitivity.vuc_decomposition` (exact 3-axis
   `(V, U, C)` Shapley decomposition separating aleatory drought `V`, epistemic detection/
   colonisation shortfall `U`, and normative conception choice `C`) plus
   `decision_flip_attribution`.
4. **`spatial_reserve_audit`:** `ConservationPlanning.biodiversity_planning_suite` +
   `conception_reserve_audit` (`HiGHS`) partitioning the 10 UK planning units into
   `consensus_units`, `contested_units`, and `never_selected_units` with pairwise Jaccard
   and cross-conception shortfall matrices.
5. **`deliberation_and_guardrails` & `resilience_audit`:** `ExpertElicitation` Swing/AHP
   weights, `SocioEcologicalGames` PROMETHEE II, Schulze beatpath ranking, and Nash
   bargaining for normatively locked disputes, alongside standardised
   [`ResilienceSideEffectAudit`](@ref).
6. **`provenance_and_commitments` & `certificates`:** Verified `EvidenceLedger`, Box 4
   `CommitmentLedger` spanning all nine `VALID_CONTESTATION_DIMENSIONS` auto-annotated via
   `annotate_consequential_commitments`, and exact-rational Lean 4.30 bundles for
   `"guardrail-certificate/1"` and `"conception-robustness/1"`.
"""
function run_contested_biodiversity_trolley(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    spec = contested_biodiversity_trolley_spec()
    scen = contested_biodiversity_trolley_scenario(; kwargs...)
    rng = Random.Xoshiro(UInt64(seed))

    sys = _case17_system_data()
    stage1 = _case17_stage_pluralistic(sys, scen, rng)
    stage2 = _case17_stage_conception_decision(sys, scen)
    stage3 = _case17_stage_vuc(stage2, scen)
    stage4 = _case17_stage_spatial_reserve(sys, scen)
    stage5 = _case17_stage_deliberation_and_guardrails(stage2, scen)

    evidence_ledger = EvidenceLedger(spec)
    prov_rep = verify_provenance(evidence_ledger)
    prov_sum = ModelProvenance.provenance_summary(evidence_ledger)
    comm_bundle = _case17_build_commitment_ledger(stage1, stage2, stage4)
    stage6 = (;
        evidence_ledger,
        provenance_report = prov_rep,
        provenance_summary = prov_sum,
        raw_commitment_ledger = comm_bundle.raw_ledger,
        commitment_ledger = comm_bundle.commitment_ledger,
        commitment_summary = comm_bundle.commitment_summary,
        box4_markdown = comm_bundle.box4_markdown,
    )

    aud = stage5.resilience_audit
    rec_action = aud.guardrailed_pure_action === nothing ?
        first(stage2.audit.minimax_regret_actions) :
        aud.guardrailed_pure_action

    certificates = (;
        guardrail_audit = aud,
        conception_set_exact = stage2.conceptions_exact,
        conception_belief_exact = stage2.belief_exact,
        conception_set_unanimous_exact = stage2.conceptions_unanimous_exact,
    )

    ra = stage4.reserve_audit
    vuc = stage3.vuc_result
    flp = stage3.decision_flip_attribution
    c_aud = stage2.audit
    # Mean off-diagonal pairwise Jaccard overlap and max off-diagonal cross-conception shortfall
    K_res = length(ra.conception_names)
    off_jac = Float64[ra.pairwise_jaccard[i, j] for i in 1:K_res for j in 1:K_res if i != j]
    max_sf = maximum(ra.cross_conception_shortfall)

    metrics = Dict{Symbol, Float64}(
        # Stage 1: Pluralistic biodiversity
        :hill_crossing_q_star => isempty(stage1.crossings.q_crossings) ? NaN :
            first(stage1.crossings.q_crossings),
        :rarity_half_share_richness => stage1.contrib_rich.richness.rarity_half_share,
        :rarity_half_share_shannon => stage1.contrib_rich.shannon.rarity_half_share,
        :rarity_half_share_simpson => stage1.contrib_rich.simpson.rarity_half_share,
        :beta_rank_flip_q0 => stage1.beta_rank_flip_q0 ? 1.0 : 0.0,
        :beta_rank_flip_q1 => stage1.beta_rank_flip_q1 ? 1.0 : 0.0,
        :mean_epistemic_chao1_undetected => stage1.shortfall_beals.mean_epistemic_undetected,
        :mean_dark_richness_beals => stage1.shortfall_beals.mean_dark_richness,
        :mean_dark_richness_hyper => stage1.shortfall_hyper.mean_dark_richness,
        :corridor_north_chao1_undetected => stage1.shortfall_beals.chao1_undetected_site[7],
        :corridor_north_dark_beals => stage1.shortfall_beals.dark_richness_site[7],
        :occupancy_naive => stage1.occupancy_fit.naive_occupancy,
        :occupancy_psi_hat => stage1.occupancy_fit.mean_psi,
        :occupancy_p_hat => stage1.occupancy_fit.mean_p,
        :epistemic_detection_shortfall => stage1.epistemic_detection_shortfall,
        # Stage 2: Conception decision audit & curvature flips
        :conception_n_unanimous => Float64(length(c_aud.unanimous_actions)),
        :conception_n_admissible => Float64(length(c_aud.admissible_actions)),
        :post_info_consensus_prob => Float64(c_aud.post_info_consensus_prob),
        :residual_normative_conflict => Float64(c_aud.residual_normative_conflict),
        :curvature_shannon_action_flipped => stage2.curvature_shannon.action_flipped ? 1.0 : 0.0,
        :curvature_shannon_enbs_flipped => stage2.curvature_shannon.enbs_sign_flipped ? 1.0 : 0.0,
        :curvature_simpson_action_flipped => stage2.curvature_simpson.action_flipped ? 1.0 : 0.0,
        :curvature_simpson_enbs_flipped => stage2.curvature_simpson.enbs_sign_flipped ? 1.0 : 0.0,
        :inter_conception_shadow_cost_richness =>
            stage2.conception_guardrail_richness.shadow_cost_mixed === nothing ? NaN :
            Float64(stage2.conception_guardrail_richness.shadow_cost_mixed),
        :inter_conception_shadow_cost_simpson =>
            stage2.conception_guardrail_simpson.shadow_cost_mixed === nothing ? NaN :
            Float64(stage2.conception_guardrail_simpson.shadow_cost_mixed),
        # Stage 3: (V, U, C) Shapley & flip attribution
        :vuc_shapley_v => vuc.aleatory_share,
        :vuc_shapley_u => vuc.data_reducible_share,
        :vuc_shapley_c => vuc.normative_share,
        :vuc_total_variance => vuc.total_variance,
        :flip_total_disagreement => flp.total_disagreement,
        :flip_epistemic_share => flp.epistemic_flip_share,
        :flip_normative_share => flp.normative_flip_share,
        # Stage 4: Spatial reserve audit
        :reserve_n_consensus_units => Float64(length(ra.consensus_units)),
        :reserve_n_contested_units => Float64(length(ra.contested_units)),
        :reserve_n_never_selected_units => Float64(length(ra.never_selected_units)),
        :reserve_mean_pairwise_jaccard => mean(off_jac),
        :reserve_max_cross_conception_shortfall => max_sf,
        # Stage 5: Deliberation & ResilienceSideEffectAudit
        :ahp_consistency_ratio => stage5.ahp_weights.cr,
        :promethee_top_net_flow => maximum(stage5.promethee.phi_net),
        :audit_coerced_resilience_detected => aud.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_baseline_erosion_detected => aud.baseline_erosion_detected ? 1.0 : 0.0,
        :audit_guardrail_breach_detected => aud.guardrail_breach_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible => aud.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => aud.shadow_cost_mixed,
        :audit_shadow_cost_pure => aud.shadow_cost_pure,
        :audit_passive_proxy_deficiency => aud.proxy_channels[1].blackwell_deficiency,
        :audit_passive_proxy_is_garbling =>
            aud.proxy_channels[1].is_garbling_of_reference ? 1.0 : 0.0,
        # Stage 6: Dual provenance & Box 4 commitment ledger
        :provenance_n_parameters => Float64(prov_rep.n_parameters),
        :provenance_n_gaps => Float64(prov_rep.n_gaps),
        :commitments_n_total => Float64(comm_bundle.commitment_summary.n_commitments),
        :commitments_normative_share => comm_bundle.commitment_summary.normative_share,
        :commitments_n_consequential => Float64(comm_bundle.commitment_summary.n_consequential),
    )

    fvoi = c_aud.frame_voi
    voi_summary = Dict{Symbol, Float64}(
        :evpi_richness_q0 => Float64(fvoi.evpi[1]),
        :evpi_shannon_q1 => Float64(fvoi.evpi[2]),
        :evpi_simpson_q2 => Float64(fvoi.evpi[3]),
        :evpi_functional_fdis => Float64(fvoi.evpi[4]),
        :evpi_phylogenetic_pd => Float64(fvoi.evpi[5]),
        :evpi_dark_inclusive => Float64(fvoi.evpi[6]),
        :post_info_consensus_prob => Float64(c_aud.post_info_consensus_prob),
        :residual_normative_conflict => Float64(c_aud.residual_normative_conflict),
        :enbs_shannon_H_hydro => Float64(stage2.curvature_shannon.frame_voi.enbs[1, 1]),
        :enbs_hill_expH_hydro => Float64(stage2.curvature_shannon.frame_voi.enbs[2, 1]),
        :passive_walkover_deficiency => aud.proxy_channels[1].blackwell_deficiency,
    )

    stages = (;
        scenario = scen,
        system = sys,
        pluralistic_biodiversity = stage1,
        conception_decision_audit = stage2,
        vuc_decomposition = stage3,
        spatial_reserve_audit = stage4,
        deliberation_and_guardrails = stage5,
        resilience_audit = aud,
        provenance_and_commitments = stage6,
        commitment_ledger = comm_bundle.commitment_ledger,
        certificates = certificates,
    )

    return CaseStudyResult(spec, rec_action, metrics, stages, voi_summary)
end
