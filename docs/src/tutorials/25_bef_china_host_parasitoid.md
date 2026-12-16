# BEF-China Multidimensional Tree Diversity and Cavity-Nesting Host–Parasitoid Networks
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Multidimensional Hill/Phylogenetic Diversity and Bipartite Network
    Topology](#multidimensional-hillphylogenetic-diversity-and-bipartite-network-topology)
  - [Causal Mediation, Sensitivity–VOI Priority Inversion, and
    Reforestation
    Decisions](#causal-mediation-sensitivityvoi-priority-inversion-and-reforestation-decisions)
- [Resilience Side-Effect Audit: Timber KPIs vs Latent Trophic
  Guardrails](#resilience-side-effect-audit-timber-kpis-vs-latent-trophic-guardrails)
- [Explicit Knowledge Gaps](#explicit-knowledge-gaps)
- [Reproducibility Boundary](#reproducibility-boundary)
- [References](#references)

## Ecological Context and Management Problem

Large-scale afforestation and reforestation programmes routinely
establish single-species timber monocultures—or low-diversity mixtures
selected solely for rapid canopy closure—under the assumption that
standing wood volume or green canopy cover adequately proxies ecosystem
functioning. Yet five consecutive years of standardized trap-nest
monitoring in the BEF-China subtropical broadleaved forest
biodiversity–ecosystem-functioning experiment (Xingangshan, Jiangxi
Province; 1-species monocultures through 16-species planted mixtures)
overturned that assumption (Wang et al. 2025). Across 56 cavity-nesting
hymenopteran host species (solitary bees and wasps) and 50 third-trophic
parasitoid species, Wang et al. (2025) demonstrated that
**multidimensional tree diversity**—combining taxonomic richness,
functional dispersion (Laliberté and Legendre 2010), and phylogenetic
diversity (Faith 1992)—jointly shapes higher-trophic diversity,
quantitative host–parasitoid interaction network topology, and nonrandom
phylogenetic host–parasitoid associations.

Mechanistically, Wang et al. (2025) identified two distinct ecological
pathways linking planted stand composition to higher-trophic stability.
First, canopy cover acts as a primary microclimatic and structural
mediator translating planted tree diversity into cavity-nester and
parasitoid abundance (Pearl 2009; Hernán and Robins 2020). Second,
phylogenetically and functionally diverse 16-species mixtures directly
broaden the host resource pool, lowering realized network specialization
($H_2'$), strengthening quantitative nestedness ($\mathrm{WNODF}$), and
buffering specialist parasitoids against single-host fluctuations
(Bastolla et al. 2009; Rohr et al. 2014).

Translating these experimental findings into operational subtropical
reforestation policy exposes four linked decision-analytic challenges:

1.  **Sampling-effort distortion of bipartite network metrics:**
    Multi-year trap-nest surveys achieve high asymptotic coverage (Chao
    and Jost 2012), whereas 1-year operational biodiversity audits miss
    rare parasitoid–host links, systematically inflating apparent
    specialization $H_2'$ and understating nested redundancy (Memmott et
    al. 2004; Wang et al. 2025).
2.  **Direct diversity versus canopy-closure mediation:** Because canopy
    cover mediates a substantial share of early stand-level diversity
    effects, multi-decadal canopy closure in maturing stands could alter
    whether dense mixtures retain open-canopy solitary bees alongside
    forest-interior wasps.
3.  **Variance sensitivity versus decision-relevant Value of
    Information:** Inter-annual subtropical rainfall and temperature
    fluctuations drive huge year-to-year variance in trap-nest counts,
    yet shift all reforestation prescriptions symmetrically—creating
    classic sensitivity–VOI priority inversions (Saltelli et al. 2010;
    Strong et al. 2014; Canessa et al. 2015).
4.  **Coerced resilience under timber-establishment KPIs:** Optimizing
    upfront nursery cost and early canopy cover selects cheap
    monocultures or narrow 4-species plantings while silently eroding
    latent trophic-network redundancy and phylogenetic integrity (Rist
    et al. 2014; Bishop 1978).

## Evidence Base and Parameter Provenance

We load the shared vignette helpers and audit Case Study 25’s 13
literature parameters (9 empirically anchored BEF-China parameters, 1
silvicultural cost proxy, and 3 explicit `:knowledge_gap` parameters)
alongside 4 structured `KnowledgeGap` records.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = bef_china_host_parasitoid_spec()
prov = verify_provenance(spec)
md_table(
    ["Provenance category", "Count"],
    [
        ["Total audited parameters", prov.n_parameters],
        ["Empirical BEF-China parameters", prov.grade_counts[:empirical]],
        ["Proxy-taxon silvicultural parameters", prov.grade_counts[:proxy_taxon]],
        ["Explicit :knowledge_gap parameters", prov.grade_counts[:knowledge_gap]],
        ["Structured KnowledgeGap records", prov.n_gaps],
    ],
)
```

| Provenance category                  | Count |
|:-------------------------------------|------:|
| Total audited parameters             |    13 |
| Empirical BEF-China parameters       |     9 |
| Proxy-taxon silvicultural parameters |     1 |
| Explicit :knowledge_gap parameters   |     3 |
| Structured KnowledgeGap records      |     4 |

``` julia
print(evidence_table(spec; pandoc_citations = true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Axis | Source system / notes | Citations |
|----|---:|----|----|----|----|----|
| **Duration of standardized trap-nest monitoring across BEF-China planted stands** (`bef_sampling_years`) | 5.0 \[4.0, 6.0\] | years | `:empirical` | `:aleatory` | BEF-China subtropical forest experiment (Xingangshan, Jiangxi, China) — Wang et al. (2025) analyzed five consecutive years of trap-nest host-parasitoid sampling across experimental tree-diversity plots; interval spans multi-year trap-nest design campaigns. | (Wang et al. 2025) |
| **Total cavity-nesting hymenopteran host richness recorded in BEF-China trap nests** (`cavity_host_species_richness`) | 56.0 \[45.0, 68.0\] | species | `:empirical` | `:aleatory` | Cavity-nesting solitary bees and wasps across BEF-China Site A & Site B plots — Wang et al. (2025) reared 56 cavity-nesting host species over 5 years of trap-nest monitoring across tree-diversity treatments. | (Wang et al. 2025; Hill 1973) |
| **Total parasitoid species richness reared from cavity-nesting hosts in BEF-China** (`parasitoid_species_richness`) | 50.0 \[40.0, 62.0\] | species | `:empirical` | `:aleatory` | Third-trophic parasitoid wasps, flies, and beetles in BEF-China trap nests — Wang et al. (2025) reared 50 parasitoid species from cavity-nesting hosts across planted monoculture to 16-species subtropical forest stands. | (Wang et al. 2025; Hill 1973) |
| **Maximum experimental planted tree-species richness level in BEF-China mixtures** (`planted_tree_richness_max`) | 16.0 \[1.0, 24.0\] | tree species | `:empirical` | `:epistemic` | BEF-China planted tree-richness gradient (1, 2, 4, 8, 16, 24 species) — Standard BEF-China experimental plots span monocultures through 16-species (and up to 24-species) subtropical broadleaved mixtures. | (Wang et al. 2025) |
| **Standardized positive effect of tree phylogenetic and functional diversity on trophic network richness** (`tree_pd_network_effect`) | 0.34 \[0.12, 0.58\] | standardized beta | `:empirical` | `:mixed` | BEF-China multidimensional tree diversity (taxonomic, functional, phylogenetic) models — Wang et al. (2025) demonstrated that multidimensional tree diversity (especially phylogenetic and functional dimensions beyond species richness alone) shapes host-parasitoid community and network structure. | (Wang et al. 2025; Faith 1992; Laliberté and Legendre 2010) |
| **Proportion of planted tree-diversity effect on host-parasitoid networks mediated via canopy cover** (`canopy_cover_mediation_share`) | 0.38 \[0.15, 0.65\] | proportion | `:empirical` | `:epistemic` | BEF-China structural equation / mediation pathways linking tree diversity, canopy cover, and trophic webs — Canopy cover acts as a primary microclimatic and structural mediator linking planted tree diversity to higher-trophic cavity-nester and parasitoid abundance and network structure (Wang et al. 2025). | (Wang et al. 2025; Pearl 2009; Hernán and Robins 2020) |
| **Bipartite host-parasitoid network specialization (H2’) in low-diversity monoculture stands** (`monoculture_h2_prime_baseline`) | 0.44 \[0.25, 0.64\] | dimensionless | `:empirical` | `:mixed` | Plot-level weighted host-parasitoid interaction webs in BEF-China — Lower tree diversity yields narrower host pools and higher realized specialization / lower redundancy compared with phylogenetically diverse 16-species mixtures. | (Wang et al. 2025; Bastolla et al. 2009) |
| **Weighted nestedness (WNODF) of host-parasitoid webs in 16-species planted stands** (`diverse_stand_wnodf`) | 32.0 \[18.0, 48.0\] | WNODF (0-100) | `:empirical` | `:mixed` | High-diversity BEF-China host-parasitoid bipartite networks — Tree-diversity gradients modify quantitative nestedness and modularity of host-parasitoid webs, buffering specialist parasitoids against single-host fluctuations (Wang et al. 2025). | (Wang et al. 2025; Rohr et al. 2014) |
| **Chao-Jost asymptotic sample coverage achieved over 5 years of trap-nest monitoring** (`trap_nest_sample_coverage`) | 0.88 \[0.72, 0.96\] | coverage fraction | `:empirical` | `:aleatory` | Multi-year trap-nest accumulation curves in subtropical BEF-China plots — Five-year standardized trap-nest sampling achieves high host coverage while rare parasitoid links remain sensitive to sampling effort (Chao & Jost 2012; Wang et al. 2025). | (Wang et al. 2025; Chao and Jost 2012; Jost 2007) |
| **Incremental silvicultural establishment cost of phylogenetically diverse 16-species mixtures vs monoculture** (`multidimensional_planting_cost_premium`) | 0.22 \[0.1, 0.4\] | cost fraction | `:proxy_taxon` | `:epistemic` | Subtropical multi-species reforestation nursery and planting benchmarks — Multi-species nursery propagation and spatial mixing raise upfront reforestation expenditure relative to single-species timber monocultures. | (Wang et al. 2025; Runge et al. 2011; Canessa et al. 2015) |
| **Fractional distortion in observed H2’ and modularity under 1-2 year low-effort trap-nest sampling** (`rare_link_undersampling_bias`) | 0.24 \[0.08, 0.48\] | fraction | `:knowledge_gap` | `:epistemic` | Unmeasured rare host-parasitoid interaction links in short-duration subtropical monitoring — Genuine observational gap: rare parasitoid-host links are disproportionately missed in 1-year surveys, inflating apparent specialization H2’ and obscuring true network redundancy. | (Wang et al. 2025; Chao and Jost 2012; Memmott et al. 2004) |
| **Fractional decline in open-canopy cavity-nesting host guilds over 20-40 years of canopy closure** (`decadal_canopy_closure_shift`) | 0.3 \[0.05, 0.65\] | fraction | `:knowledge_gap` | `:epistemic` | Long-term successional trajectories beyond BEF-China stand age (unmeasured) — Genuine structural gap: because canopy cover strongly mediates host-parasitoid webs in young stands, multi-decadal canopy closure could alter whether diverse stands retain open-loving solitary bees alongside forest wasps. | (Wang et al. 2025; Rohr et al. 2014; Rist et al. 2014) |
| **External-validity transferability of BEF-China phylogenetic host-parasitoid signals to operational reforestation landscapes** (`phylo_association_transfer_corr`) | 0.55 \[0.18, 0.85\] | correlation | `:knowledge_gap` | `:epistemic` | Operational subtropical afforestation corridors outside experimental plots (unmeasured) — Genuine external-validity gap: small experimental plot mosaics may experience edge immigration and spillover that differ from large-scale commercial or watershed reforestation blocks. | (Wang et al. 2025; Faith 1992; Christie et al. 2019) |

## Multi-Package Mechanistic Analysis

We execute `run_bef_china_host_parasitoid(; seed = 2026)`, integrating
`BiodiversityMetrics`, `BipartiteEcologicalNetworks`,
`EcologicalCausalInference`, `EcologicalSensitivity`,
`DecisionAnalysis`, and `audit_resilience_side_effects`.

``` julia
res = run_bef_china_host_parasitoid(; seed = 2026)
bio = res.stages.biodiversity
net = res.stages.networks
cm = res.stages.causal_mediation
sens = res.stages.sensitivity
dec = res.stages.decision
aud = res.stages.resilience_audit
voi = res.voi_summary

md_table(
    ["Mechanistic diagnostic", "Live estimate", "Empirical / policy benchmark"],
    [
        ["Host Hill richness q=0 (mono -> 4-spp -> 16-spp)", res.metrics[:host_hill_q0_16spp], "$(fmt(res.metrics[:host_hill_q0_mono]; digits=0)) -> $(fmt(res.metrics[:host_hill_q0_4spp]; digits=0)) -> $(fmt(res.metrics[:host_hill_q0_16spp]; digits=0)) spp. (Wang 2025: 56 hosts)"],
        ["Parasitoid Hill richness q=0 (mono -> 16-spp)", res.metrics[:para_hill_q0_16spp], "$(fmt(res.metrics[:para_hill_q0_mono]; digits=0)) -> $(fmt(res.metrics[:para_hill_q0_16spp]; digits=0)) spp. (Wang 2025: 50 parasitoids)"],
        ["Host Shannon Hill q=1 (mono -> 16-spp)", res.metrics[:host_hill_q1_16spp], "$(fmt(res.metrics[:host_hill_q1_mono]; digits=2)) -> $(fmt(res.metrics[:host_hill_q1_16spp]; digits=2)) effective species"],
        ["Chao-Jost 5-yr host / parasitoid coverage", res.metrics[:sample_coverage_host_16spp], "Hosts $(fmt(100 * res.metrics[:sample_coverage_host_16spp]; digits=1))%, parasitoids $(fmt(100 * res.metrics[:sample_coverage_para_16spp]; digits=1))%"],
        ["Faith phylogenetic diversity PD (mono -> 16-spp)", res.metrics[:faith_pd_16spp], "$(fmt(res.metrics[:faith_pd_mono]; digits=2)) -> $(fmt(res.metrics[:faith_pd_4spp]; digits=2)) -> $(fmt(res.metrics[:faith_pd_16spp]; digits=2))"],
        ["Bipartite specialization H2' (mono -> 16-spp)", res.metrics[:network_h2_16spp], "Drops from $(fmt(res.metrics[:network_h2_mono]; digits=3)) to $(fmt(res.metrics[:network_h2_16spp]; digits=3))"],
        ["Weighted nestedness WNODF (mono -> 16-spp)", res.metrics[:network_wnodf_16spp], "Rises from $(fmt(res.metrics[:network_wnodf_mono]; digits=2)) to $(fmt(res.metrics[:network_wnodf_16spp]; digits=2))"],
        ["1-yr effort subsampling bias (dH2' / WNODF loss)", res.metrics[:effort_wnodf_loss], "H2' shift $(fmt(res.metrics[:effort_h2_inflation]; digits=3)), WNODF drops $(fmt(res.metrics[:effort_wnodf_loss]; digits=2))"],
        ["Doubly robust AIPW diversity ATE", res.metrics[:causal_aipw_diversity_ate], "SE = $(fmt(cm.aipw_div.se; digits=3)), OVB RV_q = $(fmt(res.metrics[:causal_ovb_rv_q]; digits=3))"],
        ["Canopy-cover mediated share (NIE / total)", res.metrics[:causal_mediation_prop_canopy], "$(fmt(100 * res.metrics[:causal_mediation_prop_canopy]; digits=1))% mediated via canopy cover"],
    ];
    digits = 3,
)
```

| Mechanistic diagnostic | Live estimate | Empirical / policy benchmark |
|:---|---:|---:|
| Host Hill richness q=0 (mono -\> 4-spp -\> 16-spp) | 56.0 | 22 -\> 38 -\> 56 spp. (Wang 2025: 56 hosts) |
| Parasitoid Hill richness q=0 (mono -\> 16-spp) | 50.0 | 18 -\> 50 spp. (Wang 2025: 50 parasitoids) |
| Host Shannon Hill q=1 (mono -\> 16-spp) | 33.717 | 16.02 -\> 33.72 effective species |
| Chao-Jost 5-yr host / parasitoid coverage | 0.977 | Hosts 97.7%, parasitoids 97.2% |
| Faith phylogenetic diversity PD (mono -\> 16-spp) | 12.3 | 8.35 -\> 10.45 -\> 12.3 |
| Bipartite specialization H2’ (mono -\> 16-spp) | 0.038 | Drops from 0.719 to 0.038 |
| Weighted nestedness WNODF (mono -\> 16-spp) | 98.198 | Rises from 2.7 to 98.2 |
| 1-yr effort subsampling bias (dH2’ / WNODF loss) | 27.888 | H2’ shift 0.042, WNODF drops 27.89 |
| Doubly robust AIPW diversity ATE | 1.294 | SE = 0.062, OVB RV_q = 0.762 |
| Canopy-cover mediated share (NIE / total) | 0.371 | 37.1% mediated via canopy cover |

### Multidimensional Hill/Phylogenetic Diversity and Bipartite Network Topology

Across the planted tree-diversity gradient (`BiodiversityMetrics`),
moving from monoculture to 16-species broadleaved mixtures expands host
Hill profiles $(q = 0, 1, 2)$ from (22, 16.02, 13.09) to (56, 33.72,
25.96) effective species (Hill 1973; Jost 2007), while third-trophic
parasitoid richness ($q = 0$) expands from 18 to 50 species (`q = 1`:
14.02 to 31.53). Five-year sampling achieves high Chao–Jost coverage
(97.7% for hosts, Chao1 = 66.3; 97.2% for parasitoids; Chao and Jost
(2012)), while Faith’s phylogenetic diversity (Faith 1992) climbs from
8.35 in monocultures to 10.45 in 4-species stands and 12.3 in 16-species
mixtures (phylogenetic Hill $q = 1$: 4.41 to 8.85).

In `BipartiteEcologicalNetworks`, weighted host–parasitoid webs undergo
a sharp structural reorganization across the tree-diversity gradient.
Monoculture stands form sparse, tightly compartmentalized webs
(specialization $H_2' =$ 0.719, modularity $Q_B =$ 0.629, connectance
0.233, $\mathrm{WNODF} =$ 2.7). By contrast, 16-species multidimensional
mixtures assemble dense, strongly nested generalist–specialist cores
($H_2' =$ 0.038, modularity $Q_B =$ 0.076, connectance 0.483,
$\mathrm{WNODF} =$ 98.2), buffering higher-trophic stability (Bastolla
et al. 2009; Rohr et al. 2014). Thinning the 5-year 16-species
interaction matrix to 25% sampling effort (representing a 1-year
operational survey) demonstrates the observational trap: weighted
nestedness drops by **27.89 points** (from 98.2 to 70.31) while observed
$H_2'$ shifts by 0.042 (to 0.079), obscuring true trophic redundancy
(Memmott et al. 2004).

``` julia
qs = [0, 1, 2]
p1 = plot(qs, collect(bio.host_hill_16spp);
          label = "Hosts: 16-spp", color = "#0072B2", lw = 2.5, marker = :circle,
          xlabel = "Hill diversity order q", ylabel = "Effective number of species",
          title = "Host & parasitoid Hill profiles", xticks = (qs, ["q=0\n(Richness)", "q=1\n(Shannon)", "q=2\n(Simpson)"]),
          ylims = (0, 64), legend = :topright)
plot!(p1, qs, collect(bio.host_hill_4spp);
      label = "Hosts: 4-spp", color = "#009E73", lw = 2.3, marker = :square)
plot!(p1, qs, collect(bio.host_hill_mono);
      label = "Hosts: Monoculture", color = "#D55E00", lw = 2.3, marker = :diamond)
plot!(p1, qs, collect(bio.para_hill_16spp);
      label = "Parasitoids: 16-spp", color = "#56B4E9", lw = 2.2, ls = :dash, marker = :circle)
plot!(p1, qs, collect(bio.para_hill_mono);
      label = "Parasitoids: Mono.", color = "#E69F00", lw = 2.2, ls = :dash, marker = :diamond)

net_labs = ["Mono.\n(5 yr)", "4-spp\n(5 yr)", "16-spp\n(5 yr)", "16-spp\n(1 yr sub.)"]
x_n = collect(1:4)
w_n = 0.24
h2_vals = [res.metrics[:network_h2_mono], res.metrics[:network_h2_4spp],
           res.metrics[:network_h2_16spp], res.metrics[:network_h2_16spp_subsampled]]
wnodf_vals = [res.metrics[:network_wnodf_mono], res.metrics[:network_wnodf_4spp],
              res.metrics[:network_wnodf_16spp], res.metrics[:network_wnodf_16spp_subsampled]] ./ 100.0
qb_vals = [net.qb_mono, net.qb_4spp, net.qb_16spp, net.qb_16spp_sub]

p2 = bar(x_n .- w_n, h2_vals; bar_width = w_n, label = "Specialization H2'",
         color = "#D55E00", xticks = (x_n, net_labs), ylabel = "Metric scale (0-1; WNODF/100)",
         title = "Network topology & effort bias", ylims = (0, 0.92), legend = :topright)
bar!(p2, x_n, wnodf_vals; bar_width = w_n, label = "Nestedness WNODF/100", color = "#009E73")
bar!(p2, x_n .+ w_n, qb_vals; bar_width = w_n, label = "Modularity Q_B", color = "#0072B2")

fig1 = plot(p1, p2; layout = (1, 2), size = (960, 400),
            left_margin = 6Plots.mm, right_margin = 4Plots.mm, bottom_margin = 8Plots.mm, top_margin = 3Plots.mm)
png_figure(fig1)
```

```@raw html
<div id="fig-bef-hill-networks">
```

<img
src="25_bef_china_host_parasitoid_files/figure-commonmark/fig-bef-hill-networks-output-1.png"
data-fig-alt="Two-panel figure. Left panel shows Hill diversity curves across q equals 0, 1, and 2 rising from monoculture to 4-species to 16-species stands for both cavity-nesting hosts and parasitoids. Right panel shows grouped bars of bipartite network specialization H2 prime, scaled WNODF nestedness, modularity, and connectance across monoculture, 4-species, 16-species 5-year full, and 16-species 1-year subsampled webs, showing higher nestedness and connectance in 16-species mixtures and substantial WNODF loss under 1-year subsampling."
alt="Two-panel figure. Left panel shows Hill diversity curves across q equals 0, 1, and 2 rising from monoculture to 4-species to 16-species stands for both cavity-nesting hosts and parasitoids. Right panel shows grouped bars of bipartite network specialization H2 prime, scaled WNODF nestedness, modularity, and connectance across monoculture, 4-species, 16-species 5-year full, and 16-species 1-year subsampled webs, showing higher nestedness and connectance in 16-species mixtures and substantial WNODF loss under 1-year subsampling."
width="1920" height="800" />

Figure 1: Left: Host (solid) and parasitoid (dashed) Hill diversity
profiles across q = 0, 1, 2 for BEF-China monoculture, 4-species, and
16-species planted stands (BiodiversityMetrics). Right: Weighted
bipartite host-parasitoid network metrics (H2’ specialization, WNODF/100
nestedness, modularity Q_B, and connectance) across stand diversity
levels and 1-year (25% effort) subsampling of the 16-species web
(BipartiteEcologicalNetworks).

```@raw html
</div>
```

### Causal Mediation, Sensitivity–VOI Priority Inversion, and Reforestation Decisions

Using `EcologicalCausalInference`, the doubly robust AIPW contrast
between diverse mixtures and monocultures recovers a large positive
trophic-network treatment effect (`ATE =` 1.294, `SE =` 0.062,
Cinelli–Hazlett robustness value $RV_q =$ 0.762; Cinelli and Hazlett
(2020); Hernán and Robins (2020)). Linear causal mediation decomposition
(`fit_causal_mediation`) separates total diversity effect (1.298) into a
direct multidimensional tree-diversity pathway (`NDE =` 0.816) and a
canopy-cover mediated pathway (`NIE =` 0.482), confirming that **37.1%**
of the higher-trophic gain operates via canopy cover while the remaining
**62.9%** reflects direct phylogenetic and functional host-niche
heterogeneity (Wang et al. 2025; Pearl 2009).

In `EcologicalSensitivity`, comparing quasi-Monte Carlo Sobol indices
(Saltelli et al. 2010) against Spline-regression EVPPI (Strong et al.
2014) exposes a textbook **sensitivity–VOI priority inversion**
(`has_priority_inversion =` true, Kendall $\tau =$ -0.333). Aleatory
inter-annual climate shocks (`:climate_year_shock`) dominate output
variance ($S_1 =$ 0.741) yet carry near-zero decision-switching VOI
because climate anomalies move every planting strategy in parallel,
whereas epistemic uncertainty over tree phylogenetic diversity transfer
(`:tree_pd_effect`, $S_T =$ 0.177), decadal canopy closure, and
rare-link sampling bias drive the optimal choice among reforestation
prescriptions.

Across the 4-strategy × 8-state `DecisionAnalysis` table crossing
phylogenetic transferability, decadal canopy closure, and rare-link
undersampling bias, expected trophic utility and robust decision rules
rank the options as follows:

``` julia
pt_tr = dec.payoff_trophic
act_labels = [
    "Monoculture reforestation",
    "Taxonomic 4-species planting",
    "Multidimensional 16-species planting",
    "16-spp planting + 5-yr trap-nest mon.",
]
rows_dec = [
    [
        act_labels[i],
        dec.meu_res.scores[i],
        dec.gamma_res.scores[i],
        dec.regret_res.scores[i],
        aud.expected_observable_by_action[pt_tr.actions[i]],
    ] for i in eachindex(pt_tr.actions)
]
md_table(
    ["Reforestation strategy", "MEU (trophic)", "Gamma-Maximin", "Minimax Regret", "Timber KPI E[Q]"],
    rows_dec;
    digits = 2,
)
```

| Reforestation strategy | MEU (trophic) | Gamma-Maximin | Minimax Regret | Timber KPI E\[Q\] |
|:---|---:|---:|---:|---:|
| Monoculture reforestation | 42.09 | 41.43 | 74.44 | 83.05 |
| Taxonomic 4-species planting | 71.69 | 69.41 | 41.38 | 86.35 |
| Multidimensional 16-species planting | 88.58 | 74.9 | 15.3 | 78.24 |
| 16-spp planting + 5-yr trap-nest mon. | 88.81 | 81.62 | 13.15 | 73.24 |

Under the baseline prior, **:diverse_planting_plus_trapnest_monitoring**
maximizes expected multi-trophic utility (`MEU =` 88.81, gain over
monoculture baseline =
`+{julia} fmt(res.metrics[:expected_gain_over_baseline]; digits=2)`).
Total $\mathrm{EVPI} =$ 3.54 (credal Gamma-Maximin robust EVPI = 1.23,
envelope \[1.11, 4.33\]), decomposing across epistemic axes into
$\mathrm{EVPPI}_{\text{phylo transfer}} =$ 1.23,
$\mathrm{EVPPI}_{\text{canopy closure}} =$ 2.7, and
$\mathrm{EVPPI}_{\text{rare-link bias}} =$ 2.76. Crucially, funding a
5-year standardized trap-nest + phylogenetic barcoding calibration study
yields $\mathrm{EVSI} =$ 2.67 and positive net benefit $\mathrm{ENBS} =$
1.27 (Runge et al. 2011; Canessa et al. 2015).

``` julia
svv = sens.sens_vs_voi
p_order = [:climate_year_shock, :tree_pd_effect, :canopy_closure_shift, :rare_link_effort_bias]
p_short = ["Climate\nshock", "Tree PD\neffect", "Canopy\nclosure", "Rare-link\nbias"]
row_map = Dict(r.parameter => r for r in svv.rows)
st_vals = [sens.sobol_res.total_order[i] for i in 1:4]
evppi_share = [row_map[p].evppi / max(svv.evpi, 1e-9) for p in p_order]

x_s = collect(1:4)
w_s = 0.35
p1 = bar(x_s .- w_s / 2, st_vals; bar_width = w_s, label = "Sobol S_T (variance)",
         color = "#D55E00", xticks = (x_s, p_short), ylabel = "Normalized share (0-1)",
         title = "Sensitivity vs VOI priority inversion", ylims = (0, 1.05), legend = :topright)
bar!(p1, x_s .+ w_s / 2, evppi_share; bar_width = w_s, label = "EVPPI / EVPI (decision)",
     color = "#0072B2")

voi_labs = ["EVPI", "EVPPI\nphylo", "EVPPI\ncanopy", "EVPPI\nrare link", "EVSI\n5-yr mon.", "ENBS\n5-yr mon.", "Robust\nEVPI"]
voi_v = [
    voi[:evpi],
    voi[:evppi_phylo_transfer],
    voi[:evppi_canopy_closure],
    voi[:evppi_rare_link_bias],
    voi[:evsi_trapnest_barcoding],
    voi[:enbs_trapnest_barcoding],
    voi[:robust_evpi_gamma_maximin],
]
voi_c = ["#0072B2", "#56B4E9", "#E69F00", "#CC79A7", "#009E73", "#009E73", "#D55E00"]
y_hi = maximum(voi_v) * 1.18 + 0.6
y_lo = min(0.0, minimum(voi_v) - 0.5)

p2 = bar(1:length(voi_v), voi_v;
         xticks = (1:length(voi_v), voi_labs), color = voi_c, legend = false,
         ylabel = "Decision value (utility units)",
         title = "Reforestation VOI & 5-yr monitoring ENBS",
         ylims = (y_lo, y_hi), bar_width = 0.6, xtickfontsize = 8)
hline!(p2, [0.0]; color = "#333333", lw = 0.9)
for (i, v) in enumerate(voi_v)
    annotate!(p2, i, v + (v >= 0 ? 0.04 * y_hi : -0.05 * y_hi), text(fmt(v; digits = 2), 8, :center))
end

fig2 = plot(p1, p2; layout = (1, 2), size = (960, 400),
            left_margin = 6Plots.mm, right_margin = 4Plots.mm, bottom_margin = 8Plots.mm, top_margin = 3Plots.mm)
png_figure(fig2)
```

```@raw html
<div id="fig-bef-mediation-voi">
```

<img
src="25_bef_china_host_parasitoid_files/figure-commonmark/fig-bef-mediation-voi-output-1.png"
data-fig-alt="Two-panel figure. Left panel compares Sobol total-order variance indices and normalized EVPPI shares across four parameters, showing climate year shock dominates variance while carrying negligible EVPPI whereas tree phylogenetic effect, canopy closure shift, and rare-link effort bias drive decision value. Right panel shows bars for EVPI, EVPPI by epistemic gap, EVSI and ENBS of 5-year trap-nest barcoding, and robust EVPI."
alt="Two-panel figure. Left panel compares Sobol total-order variance indices and normalized EVPPI shares across four parameters, showing climate year shock dominates variance while carrying negligible EVPPI whereas tree phylogenetic effect, canopy closure shift, and rare-link effort bias drive decision value. Right panel shows bars for EVPI, EVPPI by epistemic gap, EVSI and ENBS of 5-year trap-nest barcoding, and robust EVPI."
width="1920" height="800" />

Figure 2: Left: Sensitivity-versus-VOI priority inversion across four
BEF-China uncertainty drivers (EcologicalSensitivity), contrasting Sobol
total-order variance shares (S_T) against normalized decision EVPPI
shares (EVPPI / EVPI). Right: Value-of-information decomposition over
the 8-state reforestation decision problem (DecisionAnalysis), comparing
EVPI, per-axis EVPPI, active 5-year trap-nest + barcoding EVSI and ENBS,
and credal Gamma-Maximin robust EVPI.

```@raw html
</div>
```

## Resilience Side-Effect Audit: Timber KPIs vs Latent Trophic Guardrails

When reforestation programmes optimize the short-term observable
timber-establishment KPI (`:timber_establishment_kpi`), naive
`MaxExpectedUtility` selects **:taxonomic_4spp_planting**
(`E[Q_timber] =` 86.35), triggering **:guardrail_shortfall**
(`coerced_resilience_detected =` true) by breaching Safe Minimum
Standard guardrails (Bishop 1978; Rist et al. 2014) on latent
`:trophic_network_redundancy` (threshold `0.72`, confidence `0.75`) and
`:phylogenetic_trophic_integrity` (threshold `0.80`, confidence `0.75`).
Enforcing both probabilistic guardrails shifts the optimal pure strategy
to **:diverse_planting_plus_trapnest_monitoring** at an explicit
observable timber-KPI shadow cost of **9.28** (mixed policy) / **13.11**
(pure policy). Moreover, auditing monitoring channels confirms that
passive satellite canopy-cover monitoring
(`:satellite_canopy_cover_proxy`) is a **strict Blackwell garbling**
(`is_garbling_of_reference =` true, Blackwell deficiency $\delta =$
0.673) of active 5-year trap-nest and phylogenetic barcoding
surveillance.

``` julia
println(resilience_audit_table(aud; digits = 3))
```

| Action | E\[timber_establishment_kpi\] | E\[trophic_network_redundancy\] | P(trophic_network_redundancy \>= 0.72) | E\[phylogenetic_trophic_integrity\] | P(phylogenetic_trophic_integrity \>= 0.8) | Guardrail policy weight |
|:---|---:|---:|---:|---:|---:|---:|
| `monoculture_reforestation` | 83.046 | 0.415 | 0.0 (breach) | 0.663 | 0.0 (breach) | 0.0 |
| `taxonomic_4spp_planting` (naive, Pareto) | 86.348 | 0.631 | 0.0 (breach) | 0.824 | 1.0 | 0.0 |
| `multidimensional_16spp_planting` (Pareto) | 78.235 | 0.751 | 0.674 (breach) | 0.88 | 1.0 | 0.766 |
| `diverse_planting_plus_trapnest_monitoring` (guardrailed-pure, Pareto) | 73.242 | 0.885 | 1.0 | 0.949 | 1.0 | 0.234 |

## Explicit Knowledge Gaps

Four high- and medium-priority uncertainties govern whether BEF-China
experimental gains scale reliably to operational subtropical
afforestation landscapes.

``` julia
print(knowledge_gap_table(spec))
```

| Gap ID | Target | Class | Axis | Priority | Est. cost | What is unknown | Decision impact | Model treatment | Closure study |
|----|----|----|----|----|---:|----|----|----|----|
| `gap_rare_link_undersampling` | `rare_link_undersampling_bias` | `:observational_proxy` | `:epistemic` | `:high` | 1.8 | Short-duration trap-nest monitoring misses rare host-parasitoid interactions, systematically biasing observed H2’, WNODF, and modularity. | Managers relying on 1-year biodiversity audits may misjudge trophic redundancy and under-invest in multidimensional tree mixtures or multi-year monitoring. | Explicit comparison of full 5-year vs subsampled weighted bipartite networks in BipartiteEcologicalNetworks.jl plus Blackwell proxy deficiency in audit_resilience_side_effects. | Standardized 5-year trap-nest + DNA-barcoding calibration across stratified stand ages with Chao-Jost coverage stopping rules. |
| `gap_decadal_canopy_closure` | `decadal_canopy_closure_shift` | `:structural` | `:epistemic` | `:high` | 2.6 | Multi-decadal canopy closure dynamics beyond the current BEF-China stand age could reverse microclimatic mediation for sun-loving cavity-nesting hosts. | If dense canopy closure depresses cavity-nesting bees more strongly than parasitoids, fixed dense mixtures lose trophic resilience unless managed with canopy gaps. | Causal mediation decomposition (fit_causal_mediation) separating direct tree-diversity vs canopy-cover paths plus 8-state DecisionAnalysis uncertainty axis. | Long-term chronosequence and experimental canopy-thinning trials coupled with trap-nest network monitoring across 10-40 year subtropical stands. |
| `gap_phylo_transferability` | `phylo_association_transfer_corr` | `:parametric` | `:epistemic` | `:medium` | 2.2 | Transferability of nonrandom phylogenetic host-parasitoid associations from 1-mu BEF-China plots to operational landscape reforestation blocks is unmeasured. | Weak external transfer lowers the realized biocontrol and trophic-network return on phylogenetically curated seed mixes relative to cheaper 4-species plantings. | Uncertainty state axis in DecisionAnalysis EVPPI/EVSI and EcologicalSensitivity sensitivity-vs-VOI comparison. | Paired operational-scale reforestation blocks comparing taxonomic vs phylogenetically dispersed 16-species mixtures across watershed gradients. |
| `gap_timber_vs_trophic_objective` | `governance_value_frame` | `:governance_value_frame` | `:epistemic` | `:medium` | 1.2 | Reforestation programmes face normative trade-offs between rapid timber/canopy-cover establishment KPIs and latent multi-trophic network redundancy. | Optimizing establishment cost and early canopy cover alone selects monocultures or narrow 4-species mixes that breach trophic-redundancy safe minimum standards. | Explicit observable-vs-latent guardrail audit via audit_resilience_side_effects quantifying shadow costs of multidimensional planting. | Deliberative forestry-biodiversity charter setting minimum trophic-network redundancy and phylogenetic tree-diversity floors for subsidized afforestation. |

## Reproducibility Boundary

To separate directly published empirical evidence from new
decision-analytic extensions:

- **Directly grounded in Wang et al. (2025) (BEF-China empirical
  endpoints):** Five-year standardized trap-nest monitoring duration
  (`5 yr`), regional cavity-nesting host richness (`56` species),
  parasitoid richness (`50` species), planted tree-richness gradient
  (`1` to `16` species), positive multidimensional (taxonomic,
  functional, phylogenetic) tree-diversity effects on higher-trophic
  communities, canopy-cover mediation pathway, and shifts in bipartite
  network specialization ($H_2'$), nestedness ($\mathrm{WNODF}$), and
  modularity.
- **Stylized community matrices and mechanistic extensions introduced
  here:** Stand-level host/parasitoid abundance vectors, the 12-tip
  representative phylogenetic tree, the weighted $12 \times 10$
  bipartite matrices and 25% binomial subsampling experiment, the
  simulated 180-plot AIPW/mediation dataset, the Sobol-vs-VOI
  sensitivity comparison, the 4-action × 8-state reforestation
  payoff/guardrail matrices, and the Blackwell garbling proxy audit are
  reproducible decision-analytic models calibrated to the published
  endpoints rather than raw plot-level BEF-China tables.

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent">
```

```@raw html
<div id="ref-Bastolla2009" class="csl-entry">
```

Bastolla, Ugo, Miguel A. Fortuna, Alberto Pascual-García, Antonio
Ferrera, Bartolo Luque, and Jordi Bascompte. 2009. “The Architecture of
Mutualistic Networks Minimizes Competition and Increases Biodiversity.”
*Nature* 458 (7241): 1018–20. <https://doi.org/10.1038/nature07950>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bishop1978" class="csl-entry">
```

Bishop, Richard C. 1978. “Endangered Species and Uncertainty: The
Economics of a Safe Minimum Standard.” *American Journal of Agricultural
Economics* 60 (1): 10–18. <https://doi.org/10.2307/1240156>.

```@raw html
</div>
```

```@raw html
<div id="ref-Canessa2015" class="csl-entry">
```

Canessa, Stefano, Gurutzeta Guillera-Arroita, José J. Lahoz-Monfort, et
al. 2015. “When Do We Need More Data? A Primer on Calculating the Value
of Information for Applied Ecologists.” *Methods in Ecology and
Evolution* 6 (10): 1219–28. <https://doi.org/10.1111/2041-210X.12423>.

```@raw html
</div>
```

```@raw html
<div id="ref-ChaoJost2012" class="csl-entry">
```

Chao, Anne, and Lou Jost. 2012. “Coverage-Based Rarefaction and
Extrapolation: Standardizing Samples by Completeness Rather Than Size.”
*Ecology* 93 (12): 2533–47. <https://doi.org/10.1890/11-1952.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Christie2019" class="csl-entry">
```

Christie, Alec P., Tatsuya Amano, Philip A. Martin, Gorm E. Shackelford,
Benno I. Simmons, and William J. Sutherland. 2019. “Simple Study Designs
in Ecology Produce Inaccurate Estimates of Biodiversity Responses.”
*Journal of Applied Ecology* 56 (12): 2742–54.
<https://doi.org/10.1111/1365-2664.13499>.

```@raw html
</div>
```

```@raw html
<div id="ref-CinelliHazlett2020" class="csl-entry">
```

Cinelli, Carlos, and Chad Hazlett. 2020. “Making Sense of Sensitivity:
Extending Omitted Variable Bias.” *Journal of the Royal Statistical
Society: Series B (Statistical Methodology)* 82 (1): 39–67.
<https://doi.org/10.1111/rssb.12348>.

```@raw html
</div>
```

```@raw html
<div id="ref-Faith1992" class="csl-entry">
```

Faith, Daniel P. 1992. “Conservation Evaluation and Phylogenetic
Diversity.” *Biological Conservation* 61 (1): 1–10.
<https://doi.org/10.1016/0006-3207(92)91201-3>.

```@raw html
</div>
```

```@raw html
<div id="ref-HernanRobins2020" class="csl-entry">
```

Hernán, Miguel A., and James M. Robins. 2020. *Causal Inference: What
If*. Chapman & Hall/CRC.

```@raw html
</div>
```

```@raw html
<div id="ref-Hill1973" class="csl-entry">
```

Hill, Mark O. 1973. “Diversity and Evenness: A Unifying Notation and Its
Consequences.” *Ecology* 54 (2): 427–32.
<https://doi.org/10.2307/1934352>.

```@raw html
</div>
```

```@raw html
<div id="ref-Jost2007" class="csl-entry">
```

Jost, Lou. 2007. “Partitioning Diversity into Independent Alpha and Beta
Components.” *Ecology* 88 (10): 2427–39.
<https://doi.org/10.1890/06-1736.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-LaliberteLegendre2010" class="csl-entry">
```

Laliberté, Etienne, and Pierre Legendre. 2010. “A Distance-Based
Framework for Measuring Functional Diversity from Multiple Traits.”
*Ecology* 91 (1): 299–305. <https://doi.org/10.1890/08-2244.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Memmott2004" class="csl-entry">
```

Memmott, Jane, Nickolas M. Waser, and Mary V. Price. 2004. “Tolerance of
Pollination Networks to Species Extinctions.” *Proceedings of the Royal
Society B: Biological Sciences* 271 (1557): 2605–11.
<https://doi.org/10.1098/rspb.2004.2909>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pearl2009" class="csl-entry">
```

Pearl, Judea. 2009. *Causality: Models, Reasoning, and Inference*. 2nd
ed. Cambridge University Press.
<https://doi.org/10.1017/CBO9780511803161>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rist2014" class="csl-entry">
```

Rist, Lucy, Adam Felton, Magnus Nyström, et al. 2014. “Applying
Resilience Thinking to Production Ecosystems.” *Ecosphere* 5 (6): art73.
<https://doi.org/10.1890/ES13-00330.1>.

```@raw html
</div>
```

```@raw html
<div id="ref-Rohr2014" class="csl-entry">
```

Rohr, Rudolf P., Serguei Saavedra, and Jordi Bascompte. 2014. “On the
Structural Stability of Mutualistic Systems.” *Science* 345 (6195):
1253497. <https://doi.org/10.1126/science.1253497>.

```@raw html
</div>
```

```@raw html
<div id="ref-Runge2011" class="csl-entry">
```

Runge, Michael C., Sarah J. Converse, and James E. Lyons. 2011. “Which
Uncertainty? Using Expert Elicitation and Expected Value of Information
to Design an Adaptive Program.” *Biological Conservation* 144 (4):
1214–23. <https://doi.org/10.1016/j.biocon.2010.12.020>.

```@raw html
</div>
```

```@raw html
<div id="ref-Saltelli2010" class="csl-entry">
```

Saltelli, Andrea, Paola Annoni, Ivano Azzini, Francesca Campolongo,
Marco Ratto, and Stefano Tarantola. 2010. “Variance Based Sensitivity
Analysis of Model Output. Design and Estimator for the Total Sensitivity
Index.” *Computer Physics Communications* 181 (2): 259–70.
<https://doi.org/10.1016/j.cpc.2009.09.018>.

```@raw html
</div>
```

```@raw html
<div id="ref-StrongOakleyBrennan2014" class="csl-entry">
```

Strong, Mark, Jeremy E. Oakley, and Alan Brennan. 2014. “Estimating
Multiparameter Partial Expected Value of Perfect Information from a
Probabilistic Sensitivity Analysis Sample: A Nonparametric Regression
Approach.” *Medical Decision Making* 34 (3): 311–26.
<https://doi.org/10.1177/0272989X13505910>.

```@raw html
</div>
```

```@raw html
<div id="ref-Wang2025" class="csl-entry">
```

Wang, Ming-Qiang, Shi-Kun Guo, Peng-Fei Guo, et al. 2025.
“Multidimensionality of Tree Communities Structure Host-Parasitoid
Networks and Their Phylogenetic Composition.” *eLife* 13: RP100202.
<https://doi.org/10.7554/eLife.100202>.

```@raw html
</div>
```

```@raw html
</div>
```
