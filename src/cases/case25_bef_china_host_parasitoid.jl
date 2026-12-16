# ==============================================================================
# Case Study 25: BEF-China Subtropical Forest Multidimensional Tree Diversity
# and Cavity-Nesting Host–Parasitoid Networks (Wang et al. 2025, eLife)
# ==============================================================================

"""
    bef_china_host_parasitoid_spec() -> CaseStudySpec

Return the audited `:published` provenance specification for Case Study 25
(`25_bef_china_host_parasitoid`), anchored directly in the BEF-China subtropical
forest biodiversity–ecosystem-functioning experiment (Wang et al. 2025, *eLife*
13:RP100202, DOI `10.7554/eLife.100202`).

Over five sampling years of standardized trap-nest monitoring across planted
tree-diversity gradients (monocultures to 16-species mixtures), Wang et al. (2025)
recorded 56 cavity-nesting host species (solitary bees and wasps) and 50 parasitoid
species, showing that taxonomic, functional, and phylogenetic tree diversity together
with canopy cover structure higher-trophic community composition, bipartite
host–parasitoid network metrics (``H_2'``, weighted nestedness `WNODF`, modularity),
and nonrandom phylogenetic host–parasitoid associations.

All 13 literature parameters, verified BibTeX keys, and 4 explicit knowledge gaps are
validated via [`verify_provenance`](@ref).
"""
function bef_china_host_parasitoid_spec()
    params = LiteratureParameter[
        LiteratureParameter(
            :bef_sampling_years,
            "Duration of standardized trap-nest monitoring across BEF-China planted stands",
            5.0, 4.0, 6.0, "years",
            :empirical,
            ["Wang2025"],
            "BEF-China subtropical forest experiment (Xingangshan, Jiangxi, China)",
            "Wang et al. (2025) analyzed five consecutive years of trap-nest host-parasitoid sampling across experimental tree-diversity plots; interval spans multi-year trap-nest design campaigns.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :cavity_host_species_richness,
            "Total cavity-nesting hymenopteran host richness recorded in BEF-China trap nests",
            56.0, 45.0, 68.0, "species",
            :empirical,
            ["Wang2025", "Hill1973"],
            "Cavity-nesting solitary bees and wasps across BEF-China Site A & Site B plots",
            "Wang et al. (2025) reared 56 cavity-nesting host species over 5 years of trap-nest monitoring across tree-diversity treatments.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :parasitoid_species_richness,
            "Total parasitoid species richness reared from cavity-nesting hosts in BEF-China",
            50.0, 40.0, 62.0, "species",
            :empirical,
            ["Wang2025", "Hill1973"],
            "Third-trophic parasitoid wasps, flies, and beetles in BEF-China trap nests",
            "Wang et al. (2025) reared 50 parasitoid species from cavity-nesting hosts across planted monoculture to 16-species subtropical forest stands.";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :planted_tree_richness_max,
            "Maximum experimental planted tree-species richness level in BEF-China mixtures",
            16.0, 1.0, 24.0, "tree species",
            :empirical,
            ["Wang2025"],
            "BEF-China planted tree-richness gradient (1, 2, 4, 8, 16, 24 species)",
            "Standard BEF-China experimental plots span monocultures through 16-species (and up to 24-species) subtropical broadleaved mixtures.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :tree_pd_network_effect,
            "Standardized positive effect of tree phylogenetic and functional diversity on trophic network richness",
            0.34, 0.12, 0.58, "standardized beta",
            :empirical,
            ["Wang2025", "Faith1992", "LaliberteLegendre2010"],
            "BEF-China multidimensional tree diversity (taxonomic, functional, phylogenetic) models",
            "Wang et al. (2025) demonstrated that multidimensional tree diversity (especially phylogenetic and functional dimensions beyond species richness alone) shapes host-parasitoid community and network structure.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :canopy_cover_mediation_share,
            "Proportion of planted tree-diversity effect on host-parasitoid networks mediated via canopy cover",
            0.38, 0.15, 0.65, "proportion",
            :empirical,
            ["Wang2025", "Pearl2009", "HernanRobins2020"],
            "BEF-China structural equation / mediation pathways linking tree diversity, canopy cover, and trophic webs",
            "Canopy cover acts as a primary microclimatic and structural mediator linking planted tree diversity to higher-trophic cavity-nester and parasitoid abundance and network structure (Wang et al. 2025).";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :monoculture_h2_prime_baseline,
            "Bipartite host-parasitoid network specialization (H2') in low-diversity monoculture stands",
            0.44, 0.25, 0.64, "dimensionless",
            :empirical,
            ["Wang2025", "Bastolla2009"],
            "Plot-level weighted host-parasitoid interaction webs in BEF-China",
            "Lower tree diversity yields narrower host pools and higher realized specialization / lower redundancy compared with phylogenetically diverse 16-species mixtures.";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :diverse_stand_wnodf,
            "Weighted nestedness (WNODF) of host-parasitoid webs in 16-species planted stands",
            32.0, 18.0, 48.0, "WNODF (0-100)",
            :empirical,
            ["Wang2025", "Rohr2014"],
            "High-diversity BEF-China host-parasitoid bipartite networks",
            "Tree-diversity gradients modify quantitative nestedness and modularity of host-parasitoid webs, buffering specialist parasitoids against single-host fluctuations (Wang et al. 2025).";
            uncertainty_axis = :mixed
        ),
        LiteratureParameter(
            :trap_nest_sample_coverage,
            "Chao-Jost asymptotic sample coverage achieved over 5 years of trap-nest monitoring",
            0.88, 0.72, 0.96, "coverage fraction",
            :empirical,
            ["Wang2025", "ChaoJost2012", "Jost2007"],
            "Multi-year trap-nest accumulation curves in subtropical BEF-China plots",
            "Five-year standardized trap-nest sampling achieves high host coverage while rare parasitoid links remain sensitive to sampling effort (Chao & Jost 2012; Wang et al. 2025).";
            uncertainty_axis = :aleatory
        ),
        LiteratureParameter(
            :multidimensional_planting_cost_premium,
            "Incremental silvicultural establishment cost of phylogenetically diverse 16-species mixtures vs monoculture",
            0.22, 0.1, 0.4, "cost fraction",
            :proxy_taxon,
            ["Wang2025", "Runge2011", "Canessa2015"],
            "Subtropical multi-species reforestation nursery and planting benchmarks",
            "Multi-species nursery propagation and spatial mixing raise upfront reforestation expenditure relative to single-species timber monocultures.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :rare_link_undersampling_bias,
            "Fractional distortion in observed H2' and modularity under 1-2 year low-effort trap-nest sampling",
            0.24, 0.08, 0.48, "fraction",
            :knowledge_gap,
            ["Wang2025", "ChaoJost2012", "Memmott2004"],
            "Unmeasured rare host-parasitoid interaction links in short-duration subtropical monitoring",
            "Genuine observational gap: rare parasitoid-host links are disproportionately missed in 1-year surveys, inflating apparent specialization H2' and obscuring true network redundancy.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :decadal_canopy_closure_shift,
            "Fractional decline in open-canopy cavity-nesting host guilds over 20-40 years of canopy closure",
            0.3, 0.05, 0.65, "fraction",
            :knowledge_gap,
            ["Wang2025", "Rohr2014", "Rist2014"],
            "Long-term successional trajectories beyond BEF-China stand age (unmeasured)",
            "Genuine structural gap: because canopy cover strongly mediates host-parasitoid webs in young stands, multi-decadal canopy closure could alter whether diverse stands retain open-loving solitary bees alongside forest wasps.";
            uncertainty_axis = :epistemic
        ),
        LiteratureParameter(
            :phylo_association_transfer_corr,
            "External-validity transferability of BEF-China phylogenetic host-parasitoid signals to operational reforestation landscapes",
            0.55, 0.18, 0.85, "correlation",
            :knowledge_gap,
            ["Wang2025", "Faith1992", "Christie2019"],
            "Operational subtropical afforestation corridors outside experimental plots (unmeasured)",
            "Genuine external-validity gap: small experimental plot mosaics may experience edge immigration and spillover that differ from large-scale commercial or watershed reforestation blocks.";
            uncertainty_axis = :epistemic
        ),
    ]

    gaps = KnowledgeGap[
        KnowledgeGap(
            :gap_rare_link_undersampling,
            :rare_link_undersampling_bias,
            "Short-duration trap-nest monitoring misses rare host-parasitoid interactions, systematically biasing observed H2', WNODF, and modularity.",
            "Managers relying on 1-year biodiversity audits may misjudge trophic redundancy and under-invest in multidimensional tree mixtures or multi-year monitoring.",
            "Explicit comparison of full 5-year vs subsampled weighted bipartite networks in BipartiteEcologicalNetworks.jl plus Blackwell proxy deficiency in audit_resilience_side_effects.",
            "Standardized 5-year trap-nest + DNA-barcoding calibration across stratified stand ages with Chao-Jost coverage stopping rules.",
            :high;
            gap_class = :observational_proxy,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.8
        ),
        KnowledgeGap(
            :gap_decadal_canopy_closure,
            :decadal_canopy_closure_shift,
            "Multi-decadal canopy closure dynamics beyond the current BEF-China stand age could reverse microclimatic mediation for sun-loving cavity-nesting hosts.",
            "If dense canopy closure depresses cavity-nesting bees more strongly than parasitoids, fixed dense mixtures lose trophic resilience unless managed with canopy gaps.",
            "Causal mediation decomposition (fit_causal_mediation) separating direct tree-diversity vs canopy-cover paths plus 8-state DecisionAnalysis uncertainty axis.",
            "Long-term chronosequence and experimental canopy-thinning trials coupled with trap-nest network monitoring across 10-40 year subtropical stands.",
            :high;
            gap_class = :structural,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.6
        ),
        KnowledgeGap(
            :gap_phylo_transferability,
            :phylo_association_transfer_corr,
            "Transferability of nonrandom phylogenetic host-parasitoid associations from 1-mu BEF-China plots to operational landscape reforestation blocks is unmeasured.",
            "Weak external transfer lowers the realized biocontrol and trophic-network return on phylogenetically curated seed mixes relative to cheaper 4-species plantings.",
            "Uncertainty state axis in DecisionAnalysis EVPPI/EVSI and EcologicalSensitivity sensitivity-vs-VOI comparison.",
            "Paired operational-scale reforestation blocks comparing taxonomic vs phylogenetically dispersed 16-species mixtures across watershed gradients.",
            :medium;
            gap_class = :parametric,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 2.2
        ),
        KnowledgeGap(
            :gap_timber_vs_trophic_objective,
            :governance_value_frame,
            "Reforestation programmes face normative trade-offs between rapid timber/canopy-cover establishment KPIs and latent multi-trophic network redundancy.",
            "Optimizing establishment cost and early canopy cover alone selects monocultures or narrow 4-species mixes that breach trophic-redundancy safe minimum standards.",
            "Explicit observable-vs-latent guardrail audit via audit_resilience_side_effects quantifying shadow costs of multidimensional planting.",
            "Deliberative forestry-biodiversity charter setting minimum trophic-network redundancy and phylogenetic tree-diversity floors for subsidized afforestation.",
            :medium;
            gap_class = :governance_value_frame,
            uncertainty_axis = :epistemic,
            estimated_study_cost = 1.2
        ),
    ]

    summary = "Empirical BEF-China subtropical forest case study (Wang et al. 2025, eLife) coupling 5-year cavity-nesting host (56 spp.) and parasitoid (50 spp.) Hill/phylogenetic diversity profiles (BiodiversityMetrics), weighted bipartite network specialization/nestedness/modularity and sampling-effort distortion (BipartiteEcologicalNetworks), experimental diversity vs canopy-cover causal mediation (EcologicalCausalInference), sensitivity-vs-VOI diagnostics (EcologicalSensitivity), reforestation decision analysis with EVPI/EVPPI/EVSI (DecisionAnalysis), and observable-canopy vs latent-trophic guardrail auditing."

    return CaseStudySpec(
        :bef_china_host_parasitoid,
        "25_bef_china_host_parasitoid",
        "BEF-China Multidimensional Tree Diversity and Cavity-Nesting Host–Parasitoid Networks",
        "Subtropical broadleaved planted forest tree-diversity gradients and cavity-nesting hymenopteran host–parasitoid webs (56 host spp., 50 parasitoid spp.)",
        "BEF-China experiment, Xingangshan, Jiangxi Province, subtropical China",
        String[],
        [
            :BiodiversityMetrics,
            :BipartiteEcologicalNetworks,
            :EcologicalCausalInference,
            :EcologicalSensitivity,
            :DecisionAnalysis,
        ],
        [:ResilienceCore],
        params,
        gaps,
        [
            "Wang2025",
            "Hill1973",
            "Jost2007",
            "ChaoJost2012",
            "Faith1992",
            "LaliberteLegendre2010",
            "Bastolla2009",
            "Rohr2014",
            "Memmott2004",
            "Pearl2009",
            "HernanRobins2020",
            "Christie2019",
            "CinelliHazlett2020",
            "Saltelli2010",
            "StrongOakleyBrennan2014",
            "Runge2011",
            "Canessa2015",
            "Rist2014",
            "Bishop1978",
        ],
        summary,
        :published
    )
end

"""
    bef_china_host_parasitoid_scenario(; n_plots = 180, n_mc = 360,
                                       subsample_fraction = 0.25,
                                       seed = 2026) -> NamedTuple

Construct the empirical BEF-China scenario for Case Study 25
(`25_bef_china_host_parasitoid`), including stand-level host and parasitoid abundance
profiles across monoculture (1-species), 4-species, and 16-species planted treatments,
a compact phylogenetic tree across 12 representative host–parasitoid clades, weighted
bipartite interaction matrices, and experimental plot simulation dimensions.
"""
function bef_china_host_parasitoid_scenario(;
        n_plots::Int = 180,
        n_mc::Int = 360,
        subsample_fraction::Real = 0.25,
        seed::Integer = 2026
    )
    spec = bef_china_host_parasitoid_spec()
    rng = Xoshiro(UInt64(seed) + 17)

    # Empirical-scale host (56 spp. regional pool) & parasitoid (50 spp. regional pool)
    # community abundance vectors across monoculture, 4-species, and 16-species stands
    n_hosts_pool = Int(round(parameter_value(spec, :cavity_host_species_richness)))
    n_para_pool = Int(round(parameter_value(spec, :parasitoid_species_richness)))

    # Monoculture: ~22 active host spp. & ~18 parasitoid spp., steeper dominance
    host_mono = zeros(Int, n_hosts_pool)
    host_4spp = zeros(Int, n_hosts_pool)
    host_16spp = zeros(Int, n_hosts_pool)
    for i in 1:n_hosts_pool
        base_r = exp(-0.075 * (i - 1))
        if i <= 22
            host_mono[i] = max(1, round(Int, 52.0 * exp(-0.14 * (i - 1))))
        end
        if i <= 38
            host_4spp[i] = max(1, round(Int, 44.0 * exp(-0.085 * (i - 1))))
        end
        host_16spp[i] = max(1, round(Int, 38.0 * base_r))
    end

    para_mono = zeros(Int, n_para_pool)
    para_4spp = zeros(Int, n_para_pool)
    para_16spp = zeros(Int, n_para_pool)
    for j in 1:n_para_pool
        base_r = exp(-0.078 * (j - 1))
        if j <= 18
            para_mono[j] = max(1, round(Int, 46.0 * exp(-0.15 * (j - 1))))
        end
        if j <= 34
            para_4spp[j] = max(1, round(Int, 36.0 * exp(-0.09 * (j - 1))))
        end
        para_16spp[j] = max(1, round(Int, 30.0 * base_r))
    end

    # Compact 12-tip phylogenetic tree for representative host clades (bees + eumenid/sphecid wasps)
    newick_hosts = "((((H1:0.4,H2:0.4):0.5,(H3:0.5,H4:0.5):0.4):0.6,((H5:0.45,H6:0.45):0.55,(H7:0.5,H8:0.5):0.5):0.5):0.8,((H9:0.6,H10:0.6):0.7,(H11:0.55,H12:0.55):0.75):1.0);"
    phylo_tree = BiodiversityMetrics.parse_newick(newick_hosts)
    clade_names = ["H$i" for i in 1:12]
    clade_mono = Float64[38, 28, 18, 12, 8, 4, 0, 0, 2, 0, 0, 0]
    clade_4spp = Float64[30, 24, 20, 16, 14, 10, 8, 6, 8, 5, 0, 0]
    clade_16spp = Float64[24, 22, 20, 18, 16, 15, 14, 13, 14, 12, 11, 10]

    # Weighted bipartite host (12 guilds) x parasitoid (10 guilds) interaction matrices
    # Monoculture: sparse, narrow module-bound links (higher H2', lower connectance & WNODF)
    W_mono = Float64[
        26 6 0 0 0 0 0 0 0 0;
        18 14 2 0 0 0 0 0 0 0;
        2 18 10 0 0 0 0 0 0 0;
        0 4 16 4 0 0 0 0 0 0;
        0 0 2 18 4 0 0 0 0 0;
        0 0 0 6 14 2 0 0 0 0;
        0 0 0 0 2 12 0 0 0 0;
        0 0 0 0 0 4 10 0 0 0;
        0 0 0 0 0 0 2 8 0 0;
        0 0 0 0 0 0 0 4 6 0;
        0 0 0 0 0 0 0 0 4 4;
        0 0 0 0 0 0 0 0 0 6
    ]
    # 4-species stand: intermediate cross-clade linking and broader parasitoid overlap
    W_4spp = Float64[
        24 14 8 4 2 1 0 0 0 0;
        18 16 10 5 2 0 0 0 0 0;
        12 14 14 8 4 2 1 0 0 0;
        6 10 12 12 6 3 1 0 0 0;
        3 6 8 14 10 5 2 1 0 0;
        2 4 6 8 12 8 4 2 0 0;
        1 2 4 6 8 10 6 3 1 0;
        0 1 2 4 6 8 10 5 2 0;
        0 0 1 2 4 6 8 8 4 1;
        0 0 0 1 2 4 6 6 6 2;
        0 0 0 0 1 2 4 5 5 4;
        0 0 0 0 0 1 2 4 4 5
    ]
    # 16-species multidimensional stand: nested generalist-specialist core with strictly
    # decreasing row/column degrees and weights (high WNODF, lower H2', higher connectance)
    W_16spp = Float64[
        36 30 24 19 15 12 9 7 5 3;
        28 24 19 15 12 9 7 5 3 0;
        22 18 15 12 9 7 5 3 0 0;
        17 14 11 9 7 5 3 0 0 0;
        13 10 8 6 5 3 0 0 0 0;
        10 8 6 4 3 0 0 0 0 0;
        8 6 4 3 0 0 0 0 0 0;
        6 4 3 0 0 0 0 0 0 0;
        4 3 0 0 0 0 0 0 0 0;
        3 2 0 0 0 0 0 0 0 0;
        2 0 0 0 0 0 0 0 0 0;
        1 0 0 0 0 0 0 0 0 0
    ]

    # Subsampled 1-year effort version of W_16spp (dropping rare links via binomial thinning)
    W_16spp_sub = zeros(Float64, size(W_16spp))
    sf = clamp(Float64(subsample_fraction), 0.1, 0.8)
    for idx in eachindex(W_16spp)
        n_obs = round(Int, W_16spp[idx])
        if n_obs > 0
            k_keep = 0
            for _ in 1:n_obs
                rand(rng) < sf && (k_keep += 1)
            end
            W_16spp_sub[idx] = Float64(k_keep)
        end
    end
    # Ensure no completely empty row/column in subsampled matrix
    for r in 1:size(W_16spp_sub, 1)
        sum(view(W_16spp_sub, r, :)) == 0.0 && (W_16spp_sub[r, 1] = 1.0)
    end
    for c in 1:size(W_16spp_sub, 2)
        sum(view(W_16spp_sub, :, c)) == 0.0 && (W_16spp_sub[1, c] = 1.0)
    end

    host_labels = ["HostClade_$i" for i in 1:12]
    para_labels = ["ParasitoidClade_$j" for j in 1:10]

    return (;
        spec,
        n_plots,
        n_mc,
        subsample_fraction = sf,
        host_mono,
        host_4spp,
        host_16spp,
        para_mono,
        para_4spp,
        para_16spp,
        phylo_tree,
        clade_names,
        clade_mono,
        clade_4spp,
        clade_16spp,
        W_mono,
        W_4spp,
        W_16spp,
        W_16spp_sub,
        host_labels,
        para_labels,
        seed = Int(seed),
    )
end

"""
    run_bef_china_host_parasitoid(; seed = 2026, kwargs...) -> CaseStudyResult

Execute Case Study 25 (`25_bef_china_host_parasitoid`, `:published`, Wang et al. 2025)
across six integrated stages:

1. `BiodiversityMetrics`: Hill numbers (``q = 0, 1, 2``), Chao–Jost sample coverage,
   Chao1 richness, Pielou evenness, Faith's phylogenetic diversity (`faith_pd`), and
   `phylogenetic_hill_number` across monoculture, 4-species, and 16-species BEF-China
   planted stands (56 host spp., 50 parasitoid spp.).
2. `BipartiteEcologicalNetworks`: Weighted bipartite host–parasitoid networks across
   monoculture, 4-species, and 16-species stands plus a 1-year effort-subsampled 16-species
   web, quantifying specialization (`h2_prime`), quantitative nestedness (`wnodf`),
   DIRTLPAwb+ modularity (`detect_bipartite_modules`, `bipartite_modularity`), and
   connectance (`bipartite_connectance`).
3. `EcologicalCausalInference`: Doubly robust experimental treatment contrast (`fit_aipw`)
   of diverse vs monoculture stands, causal mediation decomposition (`fit_causal_mediation`)
   separating direct tree-diversity effects from canopy-cover mediation, and Cinelli–Hazlett
   `ovb_sensitivity`.
4. `EcologicalSensitivity`: QMC Sobol (`sobol_indices`), PRCC (`prcc`), and
   `compare_sensitivity_vs_voi` contrasting variance sensitivity to aleatory climate noise
   against decision-relevant VOI on tree phylogenetic diversity, canopy-cover mediation,
   and rare-link sampling effort.
5. `DecisionAnalysis`: Four reforestation strategies (`:monoculture_reforestation`,
   `:taxonomic_4spp_planting`, `:multidimensional_16spp_planting`,
   `:diverse_planting_plus_trapnest_monitoring`) over 8 uncertainty states, computing
   `MaxExpectedUtility`, `GammaMaximin`, `MinimaxRegret`, `evpi`, per-axis `evppi`,
   `evsi`/`enbs` of multi-year trap-nest + DNA-barcoding monitoring, and `robust_evpi`.
6. [`audit_resilience_side_effects`](@ref): Contrasts short-term timber/canopy-establishment
   KPI maximization against latent `:trophic_network_redundancy` and
   `:phylogenetic_trophic_integrity` Safe Minimum Standard guardrails, auditing a passive
   canopy-cover satellite proxy (strict Blackwell garbling) against active 5-year trap-nest
   and phylogenetic barcoding monitoring.
"""
function run_bef_china_host_parasitoid(; seed::Integer = 2026, kwargs...)::CaseStudyResult
    sc = bef_china_host_parasitoid_scenario(; seed, kwargs...)
    spec = sc.spec

    # Verified literature parameters
    pd_effect_base = parameter_value(spec, :tree_pd_network_effect)
    canopy_med_base = parameter_value(spec, :canopy_cover_mediation_share)
    rare_bias_base = parameter_value(spec, :rare_link_undersampling_bias)
    canopy_shift_base = parameter_value(spec, :decadal_canopy_closure_shift)
    phylo_transfer_base = parameter_value(spec, :phylo_association_transfer_corr)
    cost_premium = parameter_value(spec, :multidimensional_planting_cost_premium)

    # ==========================================================================
    # Stage 1: BiodiversityMetrics — Hill Numbers (q=0,1,2), Coverage & Phylo PD
    # ==========================================================================
    h_q0_mono = BiodiversityMetrics.hill_number(sc.host_mono, 0.0)
    h_q1_mono = BiodiversityMetrics.hill_number(sc.host_mono, 1.0)
    h_q2_mono = BiodiversityMetrics.hill_number(sc.host_mono, 2.0)

    h_q0_4spp = BiodiversityMetrics.hill_number(sc.host_4spp, 0.0)
    h_q1_4spp = BiodiversityMetrics.hill_number(sc.host_4spp, 1.0)
    h_q2_4spp = BiodiversityMetrics.hill_number(sc.host_4spp, 2.0)

    h_q0_16spp = BiodiversityMetrics.hill_number(sc.host_16spp, 0.0)
    h_q1_16spp = BiodiversityMetrics.hill_number(sc.host_16spp, 1.0)
    h_q2_16spp = BiodiversityMetrics.hill_number(sc.host_16spp, 2.0)

    p_q0_mono = BiodiversityMetrics.hill_number(sc.para_mono, 0.0)
    p_q1_mono = BiodiversityMetrics.hill_number(sc.para_mono, 1.0)
    p_q2_mono = BiodiversityMetrics.hill_number(sc.para_mono, 2.0)

    p_q0_4spp = BiodiversityMetrics.hill_number(sc.para_4spp, 0.0)
    p_q1_4spp = BiodiversityMetrics.hill_number(sc.para_4spp, 1.0)
    p_q2_4spp = BiodiversityMetrics.hill_number(sc.para_4spp, 2.0)

    p_q0_16spp = BiodiversityMetrics.hill_number(sc.para_16spp, 0.0)
    p_q1_16spp = BiodiversityMetrics.hill_number(sc.para_16spp, 1.0)
    p_q2_16spp = BiodiversityMetrics.hill_number(sc.para_16spp, 2.0)

    cov_host_16spp = BiodiversityMetrics.sample_coverage(sc.host_16spp)
    cov_para_16spp = BiodiversityMetrics.sample_coverage(sc.para_16spp)
    chao1_host_16spp = BiodiversityMetrics.chao1(sc.host_16spp)
    evenness_mono = BiodiversityMetrics.pielou_evenness(sc.host_mono)
    evenness_16spp = BiodiversityMetrics.pielou_evenness(sc.host_16spp)

    # Faith's PD and phylogenetic Hill numbers across stand richness levels
    pd_mono = BiodiversityMetrics.faith_pd(sc.clade_mono, sc.phylo_tree; species = sc.clade_names)
    pd_4spp = BiodiversityMetrics.faith_pd(sc.clade_4spp, sc.phylo_tree; species = sc.clade_names)
    pd_16spp = BiodiversityMetrics.faith_pd(sc.clade_16spp, sc.phylo_tree; species = sc.clade_names)

    phylo_hill_mono = BiodiversityMetrics.phylogenetic_hill_number(
        sc.clade_mono, sc.phylo_tree, 1.0; species = sc.clade_names
    )
    phylo_hill_16spp = BiodiversityMetrics.phylogenetic_hill_number(
        sc.clade_16spp, sc.phylo_tree, 1.0; species = sc.clade_names
    )

    # ==========================================================================
    # Stage 2: BipartiteEcologicalNetworks — H2', WNODF, Modularity & Effort Bias
    # ==========================================================================
    net_mono = BipartiteEcologicalNetworks.WeightedBipartiteNetwork(
        sc.W_mono; row_species = sc.host_labels, col_species = sc.para_labels
    )
    net_4spp = BipartiteEcologicalNetworks.WeightedBipartiteNetwork(
        sc.W_4spp; row_species = sc.host_labels, col_species = sc.para_labels
    )
    net_16spp = BipartiteEcologicalNetworks.WeightedBipartiteNetwork(
        sc.W_16spp; row_species = sc.host_labels, col_species = sc.para_labels
    )
    net_16spp_sub = BipartiteEcologicalNetworks.WeightedBipartiteNetwork(
        sc.W_16spp_sub; row_species = sc.host_labels, col_species = sc.para_labels
    )

    h2_mono = BipartiteEcologicalNetworks.h2_prime(net_mono; rng = Xoshiro(UInt64(seed) + 21))
    h2_4spp = BipartiteEcologicalNetworks.h2_prime(net_4spp; rng = Xoshiro(UInt64(seed) + 22))
    h2_16spp = BipartiteEcologicalNetworks.h2_prime(net_16spp; rng = Xoshiro(UInt64(seed) + 23))
    h2_16spp_sub = BipartiteEcologicalNetworks.h2_prime(
        net_16spp_sub; rng = Xoshiro(UInt64(seed) + 24)
    )

    wnodf_mono = BipartiteEcologicalNetworks.wnodf(net_mono)
    wnodf_4spp = BipartiteEcologicalNetworks.wnodf(net_4spp)
    wnodf_16spp = BipartiteEcologicalNetworks.wnodf(net_16spp)
    wnodf_16spp_sub = BipartiteEcologicalNetworks.wnodf(net_16spp_sub)

    mod_mono = BipartiteEcologicalNetworks.detect_bipartite_modules(
        net_mono; n_starts = 6, rng = Xoshiro(UInt64(seed) + 31)
    )
    mod_4spp = BipartiteEcologicalNetworks.detect_bipartite_modules(
        net_4spp; n_starts = 6, rng = Xoshiro(UInt64(seed) + 32)
    )
    mod_16spp = BipartiteEcologicalNetworks.detect_bipartite_modules(
        net_16spp; n_starts = 6, rng = Xoshiro(UInt64(seed) + 33)
    )
    mod_16spp_sub = BipartiteEcologicalNetworks.detect_bipartite_modules(
        net_16spp_sub; n_starts = 6, rng = Xoshiro(UInt64(seed) + 34)
    )

    qb_mono = BipartiteEcologicalNetworks.bipartite_modularity(
        net_mono, mod_mono.row_modules, mod_mono.col_modules
    )
    qb_4spp = BipartiteEcologicalNetworks.bipartite_modularity(
        net_4spp, mod_4spp.row_modules, mod_4spp.col_modules
    )
    qb_16spp = BipartiteEcologicalNetworks.bipartite_modularity(
        net_16spp, mod_16spp.row_modules, mod_16spp.col_modules
    )
    qb_16spp_sub = BipartiteEcologicalNetworks.bipartite_modularity(
        net_16spp_sub, mod_16spp_sub.row_modules, mod_16spp_sub.col_modules
    )

    conn_mono = BipartiteEcologicalNetworks.bipartite_connectance(net_mono)
    conn_4spp = BipartiteEcologicalNetworks.bipartite_connectance(net_4spp)
    conn_16spp = BipartiteEcologicalNetworks.bipartite_connectance(net_16spp)
    conn_16spp_sub = BipartiteEcologicalNetworks.bipartite_connectance(net_16spp_sub)

    effort_h2_inflation = h2_16spp_sub.H2_prime - h2_16spp.H2_prime
    effort_wnodf_loss = wnodf_16spp.total - wnodf_16spp_sub.total

    # ==========================================================================
    # Stage 3: EcologicalCausalInference — Experimental Treatment vs Canopy Mediation
    # ==========================================================================
    c_rng = Xoshiro(UInt64(seed) + 101)
    N_p = sc.n_plots
    # Plot-level baseline covariates: topography/elevation & tree phylogenetic dispersion
    L_plot = randn(c_rng, N_p, 2)
    # Randomized tree-diversity treatment (1 = diverse mixture, 0 = monoculture)
    A_div = Float64[i <= div(N_p, 2) ? 1.0 : 0.0 for i in 1:N_p]
    # Mediator M: canopy cover (%) shaped by planted diversity & site topography
    M_canopy = 0.55 .+ 0.72 .* A_div .+ 0.25 .* L_plot[:, 1] .+ 0.28 .* randn(c_rng, N_p)
    # Outcome Y: composite higher-trophic host-parasitoid network redundancy & richness score
    # Direct tree-diversity path (phylogenetic/functional niche heterogeneity) + canopy mediation
    beta_direct = 0.62 * (1.0 + pd_effect_base)
    beta_med = 0.58 * (canopy_med_base / 0.38)
    Y_net = 1.8 .+ beta_direct .* A_div .+ beta_med .* M_canopy .+
        0.32 .* L_plot[:, 1] .+ 0.28 .* L_plot[:, 2] .+ 0.35 .* randn(c_rng, N_p)

    aipw_div = EcologicalCausalInference.fit_aipw(
        A_div, Y_net, L_plot; estimand = :ate, outcome_family = :gaussian,
        rng = Xoshiro(UInt64(seed) + 102)
    )
    med_res = EcologicalCausalInference.fit_causal_mediation(
        A_div, M_canopy, Y_net, L_plot;
        method = :linear, interaction = false, n_boot = 80,
        rng = Xoshiro(UInt64(seed) + 103)
    )
    ovb_div = EcologicalCausalInference.ovb_sensitivity(
        aipw_div.estimate, aipw_div.se, N_p - 4; q = 1.0, alpha = 0.05
    )

    # ==========================================================================
    # Stage 4: EcologicalSensitivity — Variance Sensitivity vs VOI Comparison
    # ==========================================================================
    # 4 inputs:
    #   1. climate_year_shock (aleatory inter-annual rainfall/temperature fluctuation)
    #   2. tree_pd_effect (epistemic multidimensional phylogenetic diversity gain)
    #   3. canopy_mediation (epistemic canopy-closure shift impact)
    #   4. rare_link_effort_bias (epistemic undersampling penalty on monitoring decisions)
    s_rng = Xoshiro(UInt64(seed) + 201)
    pnames = Symbol[:climate_year_shock, :tree_pd_effect, :canopy_closure_shift, :rare_link_effort_bias]
    dists = (
        Distributions.Normal(0.0, 0.55),
        Distributions.Uniform(0.12, 0.58),
        Distributions.Uniform(0.05, 0.65),
        Distributions.Uniform(0.08, 0.48),
    )

    # Utility functions for sensitivity-vs-VOI (climate shifts all actions identically ->
    # high variance sensitivity S1, zero decision-switching VOI -> classic priority inversion!)
    u_mono_fn = x -> 49.0 + 34.0 * x[1] - 6.0 * (x[3] - 0.35)
    u_16spp_fn = x -> 50.0 + 34.0 * x[1] + 68.0 * (x[2] - 0.35) - 34.0 * (x[3] - 0.35) - 16.0 * (x[4] - 0.28)
    u_mon_fn = x -> 49.5 + 34.0 * x[1] + 46.0 * (x[2] - 0.35) - 8.0 * (x[3] - 0.35) + 26.0 * (x[4] - 0.28)

    sobol_res = EcologicalSensitivity.sobol_indices(
        u_16spp_fn, collect(dists);
        N = 256, second_order = false, names = pnames, n_boot = 60,
        rng = Xoshiro(UInt64(seed) + 203)
    )

    n_mc = sc.n_mc
    X_mc = Matrix{Float64}(undef, n_mc, 4)
    for j in 1:4, i in 1:n_mc
        X_mc[i, j] = rand(s_rng, dists[j])
    end
    y_mono_mc = Float64[u_mono_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_16_mc = Float64[u_16spp_fn(view(X_mc, i, :)) for i in 1:n_mc]
    y_mon_mc = Float64[u_mon_fn(view(X_mc, i, :)) for i in 1:n_mc]

    prcc_res = EcologicalSensitivity.prcc(
        X_mc, y_16_mc; names = pnames, n_boot = 60, rng = Xoshiro(UInt64(seed) + 204)
    )
    u_samples = (;
        climate_year_shock = X_mc[:, 1],
        tree_pd_effect = X_mc[:, 2],
        canopy_closure_shift = X_mc[:, 3],
        rare_link_effort_bias = X_mc[:, 4],
    )
    sb_mc = DecisionAnalysis.SampleBelief(u_samples)
    pt_mc = DecisionAnalysis.PayoffTable(
        Symbol[:monoculture_reforestation, :multidimensional_16spp_planting, :diverse_planting_plus_trapnest_monitoring],
        DecisionAnalysis.state_labels(sb_mc),
        vcat(
            reshape(y_mono_mc, 1, n_mc),
            reshape(y_16_mc, 1, n_mc),
            reshape(y_mon_mc, 1, n_mc)
        )
    )
    dp_mc = DecisionAnalysis.DecisionProblem(pt_mc, sb_mc; baseline = :monoculture_reforestation)
    sens_vs_voi = EcologicalSensitivity.compare_sensitivity_vs_voi(
        dp_mc, u_samples, y_16_mc;
        voi_method = DecisionAnalysis.SplineRegression(),
        rank_by = :abs_spearman,
        shapley_method = :knn,
        rng = Xoshiro(UInt64(seed) + 205)
    )

    # ==========================================================================
    # Stage 5: DecisionAnalysis — 4 Reforestation Strategies × 8 States + VOI
    # ==========================================================================
    actions = Symbol[
        :monoculture_reforestation,
        :taxonomic_4spp_planting,
        :multidimensional_16spp_planting,
        :diverse_planting_plus_trapnest_monitoring,
    ]

    # 8 states crossing 3 epistemic knowledge-gap axes:
    #   phylo_transfer (high/low) × canopy_closure (benign/severe) × rare_link_bias (low/high)
    pd_levels = ((:high_pd_transfer, 0.8), (:low_pd_transfer, 0.25))
    can_levels = ((:benign_closure, 0.12), (:severe_closure, 0.56))
    rare_levels = ((:low_rare_bias, 0.1), (:high_rare_bias, 0.42))

    state_names = Symbol[]
    state_meta = NamedTuple[]
    part_pd = Symbol[]
    part_can = Symbol[]
    part_rare = Symbol[]

    for (pl, pv) in pd_levels, (cl, cv) in can_levels, (rl, rv) in rare_levels
        sn = Symbol(pl, :_, cl, :_, rl)
        push!(state_names, sn)
        push!(state_meta, (; name = sn, pd_tr = pv, can_shift = cv, rare_bias = rv))
        push!(part_pd, pl)
        push!(part_can, cl)
        push!(part_rare, rl)
    end

    # Network-derived trophic scores normalized cleanly from Stages 1 & 2
    hill_gain_4 = (h_q1_4spp + p_q1_4spp) / (h_q1_mono + p_q1_mono) - 1.0
    hill_gain_16 = (h_q1_16spp + p_q1_16spp) / (h_q1_mono + p_q1_mono) - 1.0
    wnodf_gain_4 = max(0.0, wnodf_4spp.total - wnodf_mono.total) / 25.0
    wnodf_gain_16 = max(0.0, wnodf_16spp.total - wnodf_mono.total) / 25.0
    h2_buf_16 = max(0.0, h2_mono.H2_prime - h2_16spp.H2_prime)

    # Primary conservation-forest utility Q_trophic (multi-trophic function + biocontrol - cost)
    # Observable short-term timber/establishment KPI Q_timber (favours cheap monoculture / 4-spp!)
    Q_trophic = Matrix{Float64}(undef, length(actions), length(state_names))
    Q_timber = Matrix{Float64}(undef, length(actions), length(state_names))
    R_net_red = Matrix{Float64}(undef, length(actions), length(state_names))
    R_phylo_int = Matrix{Float64}(undef, length(actions), length(state_names))

    for (j, st) in enumerate(state_meta)
        # Action 1: Monoculture reforestation (cheapest upfront establishment, weak trophic web)
        Q_trophic[1, j] = 44.0 - 6.0 * st.can_shift
        Q_timber[1, j] = 84.0 - 3.0 * st.can_shift
        R_net_red[1, j] = 0.44 - 0.08 * st.can_shift
        R_phylo_int[1, j] = (pd_mono / pd_16spp) - 0.05 * st.can_shift

        # Action 2: Taxonomic 4-species planting (wins when phylogenetic transfer is low and
        # canopy closure is severe — avoids high 16-spp nursery & monitoring costs!)
        Q_trophic[2, j] = 60.0 + 14.0 * hill_gain_4 + 8.0 * wnodf_gain_4 * st.pd_tr -
            10.0 * st.can_shift - 5.0 * cost_premium
        Q_timber[2, j] = 88.5 - 4.0 * st.can_shift - 4.0 * cost_premium
        R_net_red[2, j] = 0.62 + 0.1 * st.pd_tr - 0.14 * st.can_shift
        R_phylo_int[2, j] = (pd_4spp / pd_16spp) - 0.08 * st.can_shift

        # Action 3: Multidimensional 16-species planting (wins when phylo transfer is high,
        # canopy closure is benign, and rare-link bias is low — saves 5-yr monitoring cost!)
        Q_trophic[3, j] = 56.0 + 26.0 * hill_gain_16 * st.pd_tr + 12.0 * wnodf_gain_16 * st.pd_tr +
            16.0 * h2_buf_16 - 34.0 * st.can_shift - 22.0 * st.rare_bias - 18.0 * cost_premium
        Q_timber[3, j] = 78.0 + 6.0 * st.pd_tr - 14.0 * cost_premium
        R_net_red[3, j] = 0.78 + 0.1 * st.pd_tr - 0.2 * st.can_shift - 0.08 * st.rare_bias
        R_phylo_int[3, j] = 0.88 + 0.08 * st.pd_tr - 0.14 * st.can_shift

        # Action 4: Multidimensional 16-species planting + 5-year trap-nest & canopy-gap monitoring
        # Pays extra monitoring cost, wins when closure risk or rare-link bias is high!
        Q_trophic[4, j] = 51.0 + 24.0 * hill_gain_16 * st.pd_tr + 10.0 * wnodf_gain_16 * st.pd_tr +
            16.0 * h2_buf_16 - 8.0 * st.can_shift + 14.0 * st.rare_bias - 22.0 * cost_premium - 6.0
        Q_timber[4, j] = 74.0 + 5.0 * st.pd_tr - 16.0 * cost_premium
        R_net_red[4, j] = 0.86 + 0.08 * st.pd_tr - 0.06 * st.can_shift
        R_phylo_int[4, j] = 0.94 + 0.04 * st.pd_tr - 0.04 * st.can_shift
    end

    pt_trophic = DecisionAnalysis.PayoffTable(actions, state_names, Q_trophic)
    pt_timber = DecisionAnalysis.PayoffTable(actions, state_names, Q_timber)
    pt_net_red = DecisionAnalysis.PayoffTable(actions, state_names, R_net_red)
    pt_phylo_int = DecisionAnalysis.PayoffTable(actions, state_names, R_phylo_int)

    function _case25_prior(p_hi_pd::Float64, p_sev_can::Float64, p_hi_rare::Float64)
        w = Vector{Float64}(undef, length(state_meta))
        for (j, st) in enumerate(state_meta)
            w1 = st.pd_tr > 0.5 ? p_hi_pd : (1.0 - p_hi_pd)
            w2 = st.can_shift > 0.3 ? p_sev_can : (1.0 - p_sev_can)
            w3 = st.rare_bias > 0.25 ? p_hi_rare : (1.0 - p_hi_rare)
            w[j] = w1 * w2 * w3
        end
        return w ./ sum(w)
    end

    prior_base = _case25_prior(0.55, 0.45, 0.5)
    prior_precaut = _case25_prior(0.35, 0.7, 0.72)
    prior_opt = _case25_prior(0.8, 0.25, 0.28)

    belief_base = DecisionAnalysis.FiniteBelief(state_names, prior_base)
    credal = DecisionAnalysis.CredalSet(state_names, [prior_base, prior_precaut, prior_opt])

    dp_trophic = DecisionAnalysis.DecisionProblem(
        pt_trophic, belief_base; baseline = :monoculture_reforestation
    )
    dp_credal = DecisionAnalysis.DecisionProblem(
        pt_trophic, credal; baseline = :monoculture_reforestation
    )

    meu_res = DecisionAnalysis.decide(dp_trophic, DecisionAnalysis.MaxExpectedUtility())
    gamma_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.GammaMaximin())
    regret_res = DecisionAnalysis.decide(dp_credal, DecisionAnalysis.MinimaxRegret())
    recommended = _require_choice(meu_res)

    evpi_val = Float64(DecisionAnalysis.evpi(dp_trophic))
    evppi_pd = Float64(DecisionAnalysis.evppi(dp_trophic, part_pd))
    evppi_can = Float64(DecisionAnalysis.evppi(dp_trophic, part_can))
    evppi_rare = Float64(DecisionAnalysis.evppi(dp_trophic, part_rare))
    rob_evpi = DecisionAnalysis.robust_evpi(dp_credal; rule = DecisionAnalysis.GammaMaximin())

    # Active 5-year trap-nest + DNA-barcoding + canopy chronosequence reference experiment
    L_trapnest = Matrix{Float64}(undef, 8, 8)
    for s in 1:8, z in 1:8
        L_trapnest[z, s] = z == s ? 0.82 : (0.18 / 7.0)
    end
    exp_trapnest = DecisionAnalysis.Experiment(
        L_trapnest;
        signals = Symbol[Symbol(:trapnest_sig_, i) for i in 1:8],
        states = state_names,
        cost = 1.4
    )
    evsi_trapnest = Float64(DecisionAnalysis.evsi(dp_trophic, exp_trapnest))
    enbs_trapnest = Float64(DecisionAnalysis.enbs(dp_trophic, exp_trapnest))

    # Passive satellite canopy-cover-only proxy: strict Blackwell garbling of exp_trapnest
    G_canopy = Float64[
        0.64 0.6 0.42 0.38 0.62 0.58 0.4 0.36;
        0.36 0.4 0.58 0.62 0.38 0.42 0.6 0.64
    ]
    exp_canopy_proxy = DecisionAnalysis.garble(
        exp_trapnest, G_canopy;
        signals = Symbol[:open_canopy_sat, :closed_canopy_sat],
        cost = 0.25
    )

    # ==========================================================================
    # Stage 6: audit_resilience_side_effects — Timber Establishment vs Trophic Web
    # ==========================================================================
    resilience_audit = audit_resilience_side_effects(
        pt_timber,
        belief_base,
        ResilienceGuardrail[
            ResilienceGuardrail(
                :trophic_network_redundancy,
                "Weighted bipartite host-parasitoid network redundancy (WNODF / H2' buffer)",
                pt_net_red;
                threshold = 0.72,
                min_prob = 0.75,
                definition = EcologicalInterfaces.StructuralStabilityResilience()
            ),
            ResilienceGuardrail(
                :phylogenetic_trophic_integrity,
                "Higher-trophic phylogenetic diversity retention (Faith PD & Hill q=1)",
                pt_phylo_int;
                threshold = 0.8,
                min_prob = 0.75,
                definition = EcologicalInterfaces.PersistenceResilience()
            ),
        ];
        observable_name = :timber_establishment_kpi,
        baseline = :monoculture_reforestation,
        proxy_experiments = ProxyChannelSpec[
            ProxyChannelSpec(
                :satellite_canopy_cover_proxy,
                "Passive satellite canopy-cover-only monitoring proxy",
                exp_canopy_proxy
            ),
            ProxyChannelSpec(
                :five_year_trapnest_barcoding,
                "5-year standardized trap-nest + phylogenetic barcoding monitoring",
                exp_trapnest
            ),
        ],
        reference_experiment = exp_trapnest,
        primary_resilience_axis = :trophic_network_redundancy
    )

    metrics = Dict{Symbol, Float64}(
        :host_hill_q0_mono => h_q0_mono,
        :host_hill_q1_mono => h_q1_mono,
        :host_hill_q2_mono => h_q2_mono,
        :host_hill_q0_4spp => h_q0_4spp,
        :host_hill_q1_4spp => h_q1_4spp,
        :host_hill_q2_4spp => h_q2_4spp,
        :host_hill_q0_16spp => h_q0_16spp,
        :host_hill_q1_16spp => h_q1_16spp,
        :host_hill_q2_16spp => h_q2_16spp,
        :para_hill_q0_mono => p_q0_mono,
        :para_hill_q1_mono => p_q1_mono,
        :para_hill_q0_16spp => p_q0_16spp,
        :para_hill_q1_16spp => p_q1_16spp,
        :para_hill_q2_16spp => p_q2_16spp,
        :sample_coverage_host_16spp => cov_host_16spp,
        :sample_coverage_para_16spp => cov_para_16spp,
        :chao1_host_16spp => chao1_host_16spp.estimate,
        :evenness_host_mono => evenness_mono,
        :evenness_host_16spp => evenness_16spp,
        :faith_pd_mono => pd_mono,
        :faith_pd_4spp => pd_4spp,
        :faith_pd_16spp => pd_16spp,
        :phylo_hill_mono => phylo_hill_mono,
        :phylo_hill_16spp => phylo_hill_16spp,
        :network_h2_mono => h2_mono.H2_prime,
        :network_h2_4spp => h2_4spp.H2_prime,
        :network_h2_16spp => h2_16spp.H2_prime,
        :network_h2_16spp_subsampled => h2_16spp_sub.H2_prime,
        :network_wnodf_mono => wnodf_mono.total,
        :network_wnodf_4spp => wnodf_4spp.total,
        :network_wnodf_16spp => wnodf_16spp.total,
        :network_wnodf_16spp_subsampled => wnodf_16spp_sub.total,
        :network_modularity_mono => qb_mono,
        :network_modularity_16spp => qb_16spp,
        :network_connectance_mono => conn_mono,
        :network_connectance_16spp => conn_16spp,
        :effort_h2_inflation => effort_h2_inflation,
        :effort_wnodf_loss => effort_wnodf_loss,
        :causal_aipw_diversity_ate => aipw_div.estimate,
        :causal_mediation_total => med_res.total_effect,
        :causal_mediation_direct => med_res.nde_control,
        :causal_mediation_indirect_canopy => med_res.nie_treated,
        :causal_mediation_prop_canopy => med_res.proportion_mediated,
        :causal_ovb_rv_q => ovb_div.rv_q,
        :sensitivity_sobol_s1_climate => sobol_res.first_order[1],
        :sensitivity_sobol_st_tree_pd => sobol_res.total_order[2],
        :sensitivity_has_priority_inversion =>
            sens_vs_voi.has_priority_inversion ? 1.0 : 0.0,
        :expected_utility_recommended => maximum(meu_res.scores),
        :expected_gain_over_baseline =>
            maximum(DecisionAnalysis.expected_gain_over_baseline(dp_trophic)),
        :audit_coerced_resilience =>
            resilience_audit.coerced_resilience_detected ? 1.0 : 0.0,
        :audit_guardrailed_feasible =>
            resilience_audit.guardrailed_feasible ? 1.0 : 0.0,
        :audit_shadow_cost_mixed => resilience_audit.shadow_cost_mixed,
        :audit_shadow_cost_pure => resilience_audit.shadow_cost_pure,
        :audit_proxy_deficiency =>
            resilience_audit.proxy_channels[1].blackwell_deficiency,
    )

    voi_summary = Dict{Symbol, Float64}(
        :evpi => evpi_val,
        :evppi_phylo_transfer => evppi_pd,
        :evppi_canopy_closure => evppi_can,
        :evppi_rare_link_bias => evppi_rare,
        :evsi_trapnest_barcoding => evsi_trapnest,
        :enbs_trapnest_barcoding => enbs_trapnest,
        :robust_evpi_gamma_maximin => Float64(rob_evpi.value),
        :robust_evpi_lower => Float64(rob_evpi.lower),
        :robust_evpi_upper => Float64(rob_evpi.upper),
        :sensitivity_mc_evpi => sens_vs_voi.evpi,
    )

    stages = (;
        scenario = sc,
        biodiversity = (;
            host_hill_mono = (h_q0_mono, h_q1_mono, h_q2_mono),
            host_hill_4spp = (h_q0_4spp, h_q1_4spp, h_q2_4spp),
            host_hill_16spp = (h_q0_16spp, h_q1_16spp, h_q2_16spp),
            para_hill_mono = (p_q0_mono, p_q1_mono, p_q2_mono),
            para_hill_4spp = (p_q0_4spp, p_q1_4spp, p_q2_4spp),
            para_hill_16spp = (p_q0_16spp, p_q1_16spp, p_q2_16spp),
            cov_host_16spp, cov_para_16spp, chao1_host_16spp,
            pd_mono, pd_4spp, pd_16spp, phylo_hill_mono, phylo_hill_16spp,
        ),
        networks = (;
            net_mono, net_4spp, net_16spp, net_16spp_sub,
            h2_mono, h2_4spp, h2_16spp, h2_16spp_sub,
            wnodf_mono, wnodf_4spp, wnodf_16spp, wnodf_16spp_sub,
            mod_mono, mod_4spp, mod_16spp, mod_16spp_sub,
            qb_mono, qb_4spp, qb_16spp, qb_16spp_sub,
            conn_mono, conn_4spp, conn_16spp, conn_16spp_sub,
            effort_h2_inflation, effort_wnodf_loss,
        ),
        causal_mediation = (; aipw_div, med_res, ovb_div),
        sensitivity = (; sobol_res, prcc_res, sens_vs_voi, dp_mc),
        decision = (;
            payoff_trophic = pt_trophic,
            payoff_timber = pt_timber,
            problem_trophic = dp_trophic,
            credal_problem = dp_credal,
            meu_res, gamma_res, regret_res, exp_trapnest, exp_canopy_proxy, rob_evpi,
        ),
        resilience_audit = resilience_audit,
    )

    return CaseStudyResult(spec, recommended, metrics, stages, voi_summary)
end

_register_case_study!(:bef_china_host_parasitoid, bef_china_host_parasitoid_spec)
