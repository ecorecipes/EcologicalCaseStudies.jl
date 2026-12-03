# Wildlife Disease Surveillance, Expert Elicitation and Engineered Holobiont Immunity against Amphibian Chytridiomycosis
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Structured Expert Elicitation (Cooke Classical Model) and Thermal
    Mismatch](#structured-expert-elicitation-cooke-classical-model-and-thermal-mismatch)
  - [Multi-Host Outbreaks, Surveillance Channels, PVA, and Outbreak
    POMDP](#multi-host-outbreaks-surveillance-channels-pva-and-outbreak-pomdp)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
- [References](#references)

## Ecological Context and Management Problem

Amphibian chytridiomycosis — driven by the globally disseminated fungal
pathogen *Batrachochytrium dendrobatidis* (*Bd*) and the more recently
emerged urodelan pathogen *Batrachochytrium salamandrivorans* (*Bsal*) —
represents the most severe documented wildlife panzootic in vertebrate
history, linked to declines in over 500 amphibian species
(Scheele et al. 2019; Fisher and Garner
2020). First isolated following mass mortalities of European fire
salamanders (*Salamandra salamandra*) in the Netherlands and Belgium,
*Bsal* thrives at cool temperate temperatures
($10\text{--}15\,^\circ\mathrm{C}$ optimum; growth ceases above
$24\,^\circ\mathrm{C}$) (Martel et al. 2013) and produces
environmentally resistant encysted spores that remain infectious in pond
water for at least $31\,\mathrm{days}$ and persist in soil, enabling
density-independent host extirpation (Stegen et al. 2017).

For the United Kingdom, *Bsal* poses an acute biosecurity threat.
Experimental challenges demonstrate lethal susceptibility in native
great crested newts (*Triturus cristatus*, death at
$25\text{--}57\,\mathrm{days}$ post-exposure) and smooth newts
(*Lissotriton vulgaris*), whereas palmate newts (*Lissotriton
helveticus*) exhibit high tolerance and can act as cryptic multi-host
carriers (Martel et al. 2014; Fitzpatrick et
al. 2018). Early outbreak detection is further complicated by imperfect
surveillance: quantitative PCR on skin swabs (Boyle et al. 2004) drops
below $95\%$ sensitivity under $10\,\mathrm{GE}$ zoospore loads, biasing
naive prevalence estimates by up to $71\%$ (DiRenzo et al. 2018), while
pooling up to four swabs preserves sensitivity except at very low loads
(Sabino-Pinto et al. 2019) and multi-sample pond-water environmental DNA
(eDNA) typically requires four $600\,\mathrm{mL}$ samples for $95\%$
site-level detection (Chestnut et al. 2014; MacKenzie et al. 2002).

Conventional outbreak responses — site biosecurity, movement
restrictions, and ex-situ assurance colonies — struggle to suppress
transmission once *Bsal* establishes in pond networks (Canessa et al.
2018). Amphibian skin bacterial communities strongly modulate chytrid
susceptibility and outbreak regimes (Harris et al. 2009; Woodhams et al.
2014; Bates et al. 2018), motivating probiotic bioaugmentation (Bletz et
al. 2013; Woodhams et al. 2016; Kueneman et al. 2016). However, wild
bacterial isolates display pervasive pathogen-genotype-by-temperature
interactions: isolates that inhibit *Bsal* fail against *Bd*, and
mesophilic bacteria such as *Janthinobacterium lividum* peak near
$20\text{--}22\,^\circ\mathrm{C}$, well above *Bsal*’s cool spring
breeding optimum (Muletz-Wolz et al. 2017).

To overcome these biological constraints, the **ARIA TA1 SHIELD**
programme (*Skin holobiont immunity via engineered lineages and design
for amphibian chytrid resistance*, led by Henry Lee at Cultivarium,
Kieran Bates at Queen Mary University of London, and Matthew Fisher at
Imperial College London) is pursuing contained laboratory research to
engineer native amphibian skin symbionts expressing AI-designed protein
binders targeting conserved *Bd* and *Bsal* virulence factors (such as
M36 metalloproteinases, CBM18 domains, and chitin synthases; Farrer et
al. (2017)). Crucially, ARIA SHIELD research operates strictly under
laboratory and skin-explant containment with **no environmental
release**. In this vignette we construct a prospective decision-analytic
stress test across seven Julia packages (`ExpertElicitation.jl`,
`BayesianNetworkLearning.jl`, `WildlifeEpidemiology.jl`,
`EcologicalMonitoring.jl`, `PopulationViability.jl`,
`AdaptiveManagement.jl`, and `DecisionAnalysis.jl`) to ask a concrete
pre-release question (Runge et al. 2011; Canessa et al. 2015): given
structured expert uncertainty (Cooke 1991), which contained R&D
milestones actually govern whether engineered holobiont immunity could
ever outperform strict biosecurity or native-probiotic protocols?

## Evidence Base and Parameter Provenance

All 13 parameters in `wildlife_disease_shield_spec()` carry explicit
evidence grades distinguishing directly measured *Bsal* thermal and
spore biology (`:empirical`), archived Canessa et al. (2018) Dryad
expert-elicitation quantiles (`:expert_elicitation`), cross-taxon
transfers from *S. salamandra* or *Bd* swabs (`:proxy_taxon`), and four
unmeasured ARIA SHIELD engineering unknowns (`:knowledge_gap`).

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots

spec = wildlife_disease_shield_spec()
prov = verify_provenance(spec)
md_table(["Provenance metric", "Value"],
         [["Case study identifier", spec.id],
          ["ARIA programme linkage", "ARIA TA1 SHIELD (contained R&D only)"],
          ["Registered parameters", prov.n_parameters],
          ["Empirical parameters", prov.grade_counts[:empirical]],
          ["Expert-elicitation parameters (Canessa 2018 Dryad)", prov.grade_counts[:expert_elicitation]],
          ["Proxy-taxon parameters", prov.grade_counts[:proxy_taxon]],
          ["Explicit knowledge-gap parameters", prov.grade_counts[:knowledge_gap]],
          ["Documented knowledge gaps (incl. structural)", prov.n_gaps]];
         digits=0)
```

| Provenance metric | Value |
|:---|---:|
| Case study identifier | `wildlife_disease_shield` |
| ARIA programme linkage | ARIA TA1 SHIELD (contained R&D only) |
| Registered parameters | 13 |
| Empirical parameters | 3 |
| Expert-elicitation parameters (Canessa 2018 Dryad) | 4 |
| Proxy-taxon parameters | 2 |
| Explicit knowledge-gap parameters | 4 |
| Documented knowledge gaps (incl. structural) | 5 |

``` julia
println(evidence_table(spec; pandoc_citations=true))
```

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Optimal temperature for Batrachochytrium salamandrivorans growth** (`bsal_thermal_optimum`) | 12.5 \[10.0, 15.0\] | degC | `:empirical` | Batrachochytrium salamandrivorans in vitro culture — Martel et al. (2013) measured optimal Bsal growth at 10-15 degC; growth ceases \>=24 degC and thalli die at 25 degC within 5 days. | (Martel et al. 2013) |
| **Uninfected salamander 3-day survival probability (S_0)** (`bsal_uninfected_survival_3d`) | 0.9955 \[0.9885, 0.9988\] | probability/3d | `:expert_elicitation` | Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws) — Exact median (0.9955) and 95% quantile interval (\[0.9885, 0.9988\]) computed directly from archived Canessa_JAPPL_2017_00978_SI2.xls (parameter_draws.csv in Chytridiomycosis.jl). | (Canessa et al. 2018) |
| **Infected salamander 3-day survival probability at 10,000 GE Bsal load (S_10000)** (`bsal_highload_survival_3d`) | 0.1985 \[0.0814, 0.3312\] | probability/3d | `:expert_elicitation` | Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws) — Exact median (0.1985) and 95% interval (\[0.0814, 0.3312\]) from archived structured expert elicitation draws (S_10000; intermediate medians: S_10 = 0.9759, S_100 = 0.8954, S_1000 = 0.6437). | (Canessa et al. 2018) |
| **Per-contact Bsal transmission probability at 100 GE infection load (T_100)** (`bsal_transmission_prob_100ge`) | 0.8815 \[0.762, 0.9724\] | probability/contact | `:expert_elicitation` | Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws) — Exact median (0.8815) and 95% interval (\[0.7620, 0.9724\]) from archived draws (T_10 = 0.5680, T_1000 = 0.9572, T_10000 = 0.9860). | (Canessa et al. 2018) |
| **Within-host Bsal 5-day zoospore multiplication factor (L_growth)** (`bsal_within_host_growth_5d`) | 55.74 \[23.53, 86.14\] | fold/5d | `:expert_elicitation` | Salamandra salamandra (Canessa et al. 2018 Dryad dataset, n = 1000 draws) — Exact median (55.74) and 95% interval (\[23.53, 86.14\]) of zoospores produced per zoospore in 5 days; archived maximum host load L_max has median 10,808 GE (\[6,172, 16,435\]). | (Canessa et al. 2018) |
| **Host contact rate (beta0) derived from field Bsal outbreak** (`salamander_contact_rate`) | 0.007 \[0.0037, 0.0125\] | ha/3d | `:proxy_taxon` | Salamandra salamandra (Belgium/Netherlands), proxy for UK Triturus / Lissotriton — Exact median (0.0070) and 95% interval (\[0.0037, 0.0125\]) from Canessa et al. (2018) draws derived from Stegen et al. (2017) (host density S0 median 490.5 ind/ha). Tagged :proxy_taxon for UK pond-breeding newts. | (Stegen et al. 2017; Canessa et al. 2018) |
| **Viable persistence of encysted Bsal spores in pond water** (`bsal_environmental_spore_persistence`) | 31.0 \[14.0, 60.0\] | days | `:empirical` | Bsal encysted spores in pond water / soil microcosms — Stegen et al. (2017) demonstrated environmentally resistant non-motile encysted spores remain viable and infectious in pond water for at least 31 days and persist in soil, enabling density-independent host extirpation. | (Stegen et al. 2017) |
| **Post-exposure survival time to death in Bsal-infected great crested newts** (`newt_time_to_death_bsal`) | 38.0 \[25.0, 57.0\] | days | `:empirical` | Great crested newt (Triturus cristatus) experimental challenge — Martel et al. (2014) demonstrated lethal susceptibility in T. cristatus (death at 25-57 days post-exposure) and Lissotriton vulgaris, whereas L. helveticus showed high tolerance/resistance and potential carrier status. | (Martel et al. 2014) |
| **Skin-swab load below which single-swab qPCR detection falls below 95%** (`swab_lowload_detection_threshold`) | 10.0 \[1.0, 100.0\] | zoospore GE | `:proxy_taxon` | Neotropical frog Bd skin swabs (proxy for UK newt Bsal swabs) — DiRenzo et al. (2018) found single-swab qPCR detection drops below 95% under 10 GE (biasing naive prevalence by up to 71%); Sabino-Pinto et al. (2019) showed pooling up to 4 swabs retains detection except at 1 GE; Chestnut et al. (2014) required four 600 mL water eDNA samples for 95% site detection. | (Boyle et al. 2004; DiRenzo et al. 2018; Sabino-Pinto et al. 2019; Chestnut et al. 2014; MacKenzie et al. 2002) |
| **In-situ skin persistence half-life of an engineered antifungal symbiont on wild UK newts** (`shield_symbiont_persistence_halflife`) | 21.0 \[3.0, 90.0\] | days | `:knowledge_gap` | Wild UK Triturus / Lissotriton skin microbiome (unmeasured) — Genuine empirical gap: SHIELD work is contained (no field release); laboratory probiotic persistence on captive amphibians does not predict persistence under wild skin sloughing, seasonal aquatic-terrestrial shifts, and colonisation resistance. Scoping interval. | (Bletz et al. 2013; Woodhams et al. 2016; Kueneman et al. 2016) |
| **Spontaneous horizontal transfer rate of engineered skin symbiont among wild newts** (`shield_horizontal_transmission_rate`) | 0.05 \[0.0, 0.3\] | day^-1 | `:knowledge_gap` | Wild UK pond-breeding newt assemblages (unmeasured) — Genuine empirical gap: whether engineered protective bacteria self-disseminate between cohabiting amphibians or require repeated capture-and-bath dosing is unknown. Scoping interval. | (Woodhams et al. 2016; Bates et al. 2018) |
| **In-vivo fractional fungal-load reduction of SHIELD payload across Bd and Bsal lineages** (`shield_cross_genotype_efficacy`) | 0.5 \[0.1, 0.9\] | fraction | `:knowledge_gap` | Engineered binder payloads (M36 metalloproteinase / chitin synthase / CBM18 targets) vs wild chytrid lineages (unmeasured) — Genuine mechanistic gap: Muletz-Wolz et al. (2017) found genotype-by-temperature interactions for every wild skin bacterium tested (e.g., Acinetobacter rhizosphaerae inhibited Bsal by 46-53% but failed against Bd). Cross-lineage efficacy of AI-designed conserved-target binders is unmeasured in vivo. Scoping interval. | (Muletz-Wolz et al. 2017; Farrer et al. 2017) |
| **Fractional loss of probiotic colonisation/inhibition under UK pond thermal mismatch** (`shield_thermal_colonisation_sensitivity`) | 0.4 \[0.05, 0.85\] | fraction | `:knowledge_gap` | Temperate UK ponds (6-20 degC, unmeasured) — Genuine empirical gap: Muletz-Wolz et al. (2017) showed contrasting bacterial inhibition at 12 degC vs 18 degC (with Janthinobacterium lividum peaking near 22 degC), above Bsal’s 10-15 degC optimum. Scoping interval. | (Muletz-Wolz et al. 2017; Woodhams et al. 2014) |

Three provenance caveats frame all downstream inference. First, the
Canessa et al. (2018) and Stegen et al. (2017) outbreak rates derive
from terrestrial European fire salamanders (*S. salamandra*) and are
transferred as `:proxy_taxon` priors to UK pond-breeding newts (*T.
cristatus* and *L. helveticus*). Second, swab false-negative and water
eDNA detection thresholds originate largely from *Bd* field studies
(DiRenzo et al. 2018; Chestnut et al. 2014). Third, because published
monetary costs for field bioaugmentation remain scarce, decision
utilities express composite multi-attribute conservation scores rather
than fixed financial budgets (Runge et al. 2011).

## Multi-Package Mechanistic Analysis

We execute the deterministic seeded pipeline
`run_wildlife_disease_shield(seed=2026)` across all seven analytical
stages.

``` julia
res = run_wildlife_disease_shield(seed=2026)
m = res.metrics
st = res.stages
println("Recommended strategy (Cooke PW-DM MEU): ", res.recommended_action)
```

    Recommended strategy (Cooke PW-DM MEU): swab_triggered_native_probiotic

### Structured Expert Elicitation (Cooke Classical Model) and Thermal Mismatch

Because in-situ engineered symbiont persistence, horizontal transfer,
and cross-genotype in-vivo efficacy have never been measured in wild UK
newts, we anchor prior beliefs using the Cooke Classical Model (Cooke
1991). Five domain experts provide $5\%$, $50\%$, and $95\%$ quantiles
on eight empirical calibration seed questions drawn directly from
verified *Bsal* literature (`bsal_thermal_optimum`, `S_0`, `S_10000`,
`T_100`, `L_growth`, `spore_days`, `newt_ttd`, and `contact_beta0`)
alongside three unknown ARIA SHIELD target parameters.

Cooke scoring exposes a textbook overconfidence trap. The two narrowest,
highest-information experts — an optimistic synthetic biologist
(`e4_synbio_opt`, seed information $0.843$) and a cautious herpetologist
(`e5_herpetologist_caut`, seed information $0.944$) — both score $0.000$
on statistical calibration and receive zero performance weight.
Meanwhile, the well-calibrated field epidemiologist (`e1_field_epi`,
calibration $0.534$, weight $0.4745$) and microbiome ecologist
(`e2_microbiome_eco`, calibration $0.534$, weight $0.5255$) anchor the
performance-weighted decision maker (PW-DM), achieving a combined score
of $0.1180$ versus $0.0330$ for equal-weight pooling ($3.57\times$
higher). On cross-genotype efficacy, the PW-DM median is $0.508$ ($90\%$
interval $[0.185, 0.815]$ versus equal-weight $[0.127, 0.885]$), with
law-of-total-variance decomposition showing that $97.9\%$ of total
uncertainty resides within calibrated experts (within-expert variance
$0.0331$ vs between-expert variance $0.00072$).

``` julia
ck = st.elicitation.cooke_res
md_table(["Expert", "Calibration score", "Seed information", "Global weight (PW-DM)"],
         [[ck.experts[i], ck.calibration[i], ck.information_seed[i], ck.global_weights[i]]
          for i in eachindex(ck.experts)];
         digits=4)
```

| Expert | Calibration score | Seed information | Global weight (PW-DM) |
|:---|---:|---:|---:|
| `e1_field_epi` | 0.5337 | 0.4238 | 0.4745 |
| `e2_microbiome_eco` | 0.5337 | 0.4693 | 0.5255 |
| `e3_vet_diag` | 0.2864 | 0.3769 | 0.0 |
| `e4_synbio_opt` | 0.0 | 0.8433 | 0.0 |
| `e5_herpetologist_caut` | 0.0 | 0.9436 | 0.0 |

Coupling the Brière thermal performance curve of *Bsal* (Martel et al. 2013) against a mesophilic probiotic Gaussian curve peaking near
$20\,^\circ\mathrm{C}$ (Muletz-Wolz et al. 2017) quantifies the seasonal
UK breeding-pond mismatch. In our two-host (*T. cristatus* $N_0 = 180$
plus tolerant carrier *L. helveticus* $N_0 = 260$) plus encysted
environmental spore-pool model (`env_decay` $= 1/31\,\mathrm{day}^{-1}$;
Stegen et al. (2017)), basic reproduction number peaks at
$R_{0,\max} = 2.411$ at $T_{\mathrm{opt}} = 12.36\,^\circ\mathrm{C}$
($R_0 = 2.410$ at the $12.5\,^\circ\mathrm{C}$ spring pond benchmark).
At that exact temperature, mesophilic probiotic performance falls to
just $35.3\%$ of its thermal optimum — highlighting why cold-adapted UK
amphibian skin chassis are a prerequisite for temperate efficacy.

``` julia
sc2 = wildlife_disease_shield_scenario(seed=2026)
exp_labels = ["e1 Field epi", "e2 Microbiome", "e3 Vet diag", "e4 Synbio opt",
              "e5 Herp caut", "EW-DM", "PW-DM (Cooke)"]
q_rows = [reshape(Float64.(e.target_quantiles[3, :]), 1, 3) for e in sc2.experts]
q_mat = vcat(q_rows...,
             reshape(Float64.(ck.ew_target_quantiles[3, :]), 1, 3),
             reshape(Float64.(ck.dm_target_quantiles[3, :]), 1, 3))
meds = q_mat[:, 2]
lo_err = max.(0.0, meds .- q_mat[:, 1])
hi_err = max.(0.0, q_mat[:, 3] .- meds)
y_idx = collect(1:7)
pt_cols = [:steelblue, :steelblue, :gray, :crimson, :crimson, :darkorange, :forestgreen]

p1a = scatter(meds, y_idx; xerror=(lo_err, hi_err), color=pt_cols, markersize=6,
              yticks=(y_idx, exp_labels), xlims=(0.0, 1.0), legend=false,
              xlabel="Cross-genotype efficacy (5%-50%-95%)",
              title="Cooke (1991) expert pooling on SHIELD efficacy")
vline!(p1a, [meds[7]]; color=:forestgreen, linestyle=:dash, alpha=0.6)

tc = st.epidemiology.thermal_curve
prob_perf = [EcologicalCaseStudies.WildlifeEpidemiology.evaluate_tpc(st.epidemiology.probiotic_tpc, T)
             for T in tc.temperatures]

p1b = plot(tc.temperatures, tc.r0; color=:crimson, linewidth=2.5,
           label="Bsal multi-host R0(T)", xlabel="Pond temperature (degC)",
           ylabel="Basic reproduction number / scaled perf.",
           title="Thermal mismatch (UK spring = 12.5 degC)",
           ylims=(0.0, 3.35), legend=:topright)
plot!(p1b, tc.temperatures, prob_perf .* tc.r0_max; color=:steelblue, linewidth=2.2,
      linestyle=:dash, label="Mesophilic probiotic (scaled)")
hline!(p1b, [1.0]; color=:black, linestyle=:dot, linewidth=1.5, label="Epidemic threshold R0 = 1")
vline!(p1b, [12.5]; color=:forestgreen, linestyle=:dashdot, linewidth=1.5,
       label="Spring pond (12.5 degC)")

fig1 = plot(p1a, p1b; layout=(1, 2), size=(890, 390), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=7)
png_figure(fig1)
```

![](02_wildlife_disease_shield_files/figure-commonmark/cell-6-output-1.png)

### Multi-Host Outbreaks, Surveillance Channels, PVA, and Outbreak POMDP

Under unmitigated *Bsal* invasion ($R_0 = 2.410$), tolerant *L.
helveticus* carriers and persistent pond spores drive 180-day *T.
cristatus* survival down to $19.5\%$. Strict biosecurity reduces $R_0$
to $1.225$ — still supercritical because environmental spores and
tolerant carriers sustain chains of infection — leaving 180-day survival
at $37.9\%$. Combining moderate biosecurity with swab-triggered native
probiotic dosing pushes $R_0$ below unity to $0.241$ ($64.9\%$
survival), while baseline SHIELD (at median persistence $21\,\mathrm{d}$
and efficacy $0.50$) reaches $R_0 = 0.117$ and $82.1\%$ 180-day
survival. Over a 25-year three-stage stochastic *T. cristatus* PVA,
these outbreak differences translate into $98.8\%$ quasi-extinction
probability under no action (`PersistenceResilience` $= 0.0125$),
$29.4\%$ under biosecurity alone, and $0.0\%$ under effective baseline
SHIELD (`PersistenceResilience` $= 1.00$).

Surveillance modelling across `BayesianNetworkLearning.jl`,
`EcologicalMonitoring.jl`, and `AdaptiveManagement.jl` demonstrates how
diagnostic error degrades outbreak response:

- **Bayesian network surveillance ($n = 240$ ponds):** A positive skin
  swab in a cool pond elevates posterior infection probability to
  $P(\text{Bsal} \mid \text{pos swab, cool}) = 0.861$, yet a single
  negative swab in a cool pond hosting tolerant *L. helveticus* carriers
  still retains $16.4\%$ residual *Bsal* probability — matching the
  false-negative risk reported by DiRenzo et al. (2018).
- **Occupancy and water eDNA:** Across $45$ ponds sampled over $4$
  visits, naive swab occupancy ($0.333$) nearly doubles
  false-positive-corrected occupancy ($0.169$, with false-positive rate
  $p_{10} = 0.055$). Computing exact Shannon mutual information against
  a $0.30$ site-occupancy prior confirms that a four-sample,
  three-qPCR-replicate water eDNA protocol (Chestnut et al. 2014) yields
  $0.729\,\mathrm{bits}$, outperforming two-visit skin swabs
  ($0.434\,\mathrm{bits}$) by $68\%$.
- **Partially observed outbreak POMDP:** In a four-state outbreak
  `EcologicalPOMDP` (`bsal_free`, `cryptic_low_load`, `active_outbreak`,
  `host_collapse`; discount $0.92$, initial belief
  $[0.55, 0.30, 0.12, 0.03]$), the fully observed upper bound
  (`solve_qmdp`) achieves value $222.34$, whereas the realistic
  point-based belief policy (`solve_pbvi`) achieves $193.14$ — an
  **observability gap of $29.20$ utility units** attributable purely to
  cryptic low-load infections.

``` julia
md_table(["Epidemiological / surveillance regime", "R0", "180-d T. cristatus survival (%)", "25-yr quasi-extinction (%)"],
         [["No intervention", m[:bsal_r0_no_action], 100.0 * m[:triturus_survival_180d_no_action],
           100.0 * m[:pva_extinction_prob_no_action]],
          ["Strict biosecurity only", m[:bsal_r0_biosecurity], 100.0 * m[:triturus_survival_180d_biosecurity],
           100.0 * m[:pva_extinction_prob_biosecurity]],
          ["Swab-triggered native probiotic", m[:bsal_r0_native_probiotic],
           100.0 * m[:triturus_survival_180d_native], "-"],
          ["Baseline SHIELD (prospective)", m[:bsal_r0_shield], 100.0 * m[:triturus_survival_180d_shield],
           100.0 * m[:pva_extinction_prob_shield]]];
         digits=3)
```

| Epidemiological / surveillance regime | R0 | 180-d T. cristatus survival (%) | 25-yr quasi-extinction (%) |
|:---|---:|---:|---:|
| No intervention | 2.41 | 19.454 | 98.75 |
| Strict biosecurity only | 1.225 | 37.907 | 29.375 |
| Swab-triggered native probiotic | 0.241 | 64.854 | \- |
| Baseline SHIELD (prospective) | 0.117 | 82.105 | 0.0 |

``` julia
epi = st.epidemiology
p2a = plot(epi.sim_none.times, 100.0 .* epi.sim_none.total_population[:, 1] ./ sc2.n_triturus;
           label="No action (R0 = $(round(m[:bsal_r0_no_action]; digits=2)))",
           color=:crimson, linewidth=2.5, xlabel="Days post-introduction",
           ylabel="Surviving T. cristatus (%)",
           title="180-day multi-host + spore-pool outbreak", ylims=(0, 105),
           legend=:bottomleft)
plot!(p2a, epi.sim_biosec.times, 100.0 .* epi.sim_biosec.total_population[:, 1] ./ sc2.n_triturus;
      label="Biosecurity (R0 = $(round(m[:bsal_r0_biosecurity]; digits=2)))",
      color=:darkorange, linewidth=2.2)
plot!(p2a, epi.sim_native.times, 100.0 .* epi.sim_native.total_population[:, 1] ./ sc2.n_triturus;
      label="Native probiotic (R0 = $(round(m[:bsal_r0_native_probiotic]; digits=2)))",
      color=:steelblue, linewidth=2.2)
plot!(p2a, epi.sim_shield.times, 100.0 .* epi.sim_shield.total_population[:, 1] ./ sc2.n_triturus;
      label="Baseline SHIELD (R0 = $(round(m[:bsal_r0_shield]; digits=2)))",
      color=:forestgreen, linewidth=2.2)

pv = st.pva
p2b = plot(pv.pva_res_none.times, 100.0 .* pv.pva_res_none.extinction_prob;
           ribbon=(100.0 .* max.(0.0, pv.pva_res_none.extinction_prob .- pv.pva_res_none.extinction_ci_lower),
                   100.0 .* max.(0.0, pv.pva_res_none.extinction_ci_upper .- pv.pva_res_none.extinction_prob)),
           fillalpha=0.18, color=:crimson, linewidth=2.5, label="No action (98.8%)",
           xlabel="Years", ylabel="Quasi-extinction probability (%)",
           title="25-year great crested newt PVA (threshold = 20)", ylims=(-2, 105),
           legend=:right)
plot!(p2b, pv.pva_res_biosec.times, 100.0 .* pv.pva_res_biosec.extinction_prob;
      ribbon=(100.0 .* max.(0.0, pv.pva_res_biosec.extinction_prob .- pv.pva_res_biosec.extinction_ci_lower),
              100.0 .* max.(0.0, pv.pva_res_biosec.extinction_ci_upper .- pv.pva_res_biosec.extinction_prob)),
      fillalpha=0.18, color=:darkorange, linewidth=2.2, label="Biosecurity (29.4%)")
plot!(p2b, pv.pva_res_shield.times, 100.0 .* pv.pva_res_shield.extinction_prob;
      color=:forestgreen, linewidth=2.2, label="Effective SHIELD (0.0%)")

fig2 = plot(p2a, p2b; layout=(1, 2), size=(890, 380), margin=5Plots.mm,
            titlefontsize=10, guidefontsize=9, tickfontsize=8, legendfontsize=8)
png_figure(fig2)
```

![](02_wildlife_disease_shield_files/figure-commonmark/cell-8-output-1.png)

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Five explicit knowledge gaps — four parametric unknowns governing ARIA
SHIELD performance and one structural microbiome-disruption risk (Bates
et al. 2018; Woodhams et al. 2014) — are documented in
`wildlife_disease_shield_spec()`.

``` julia
println(knowledge_gap_table(spec))
```

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `gap_insitu_persistence` | `shield_symbiont_persistence_halflife` | `high` | In-situ persistence half-life of engineered antifungal symbionts on wild UK newt skin (subject to sloughing, pond-to-land transitions, and resident competition) is unknown. | Short persistence requires frequent re-application within a breeding season, potentially making bioaugmentation logistically infeasible compared with biosecurity or ex-situ assurance colonies. | Sensitivity sweep and EVPI over \[3, 90\] days within the coupled WildlifeEpidemiology.jl + DecisionAnalysis.jl outbreak-response model, paired with Cooke (1991) expert-elicitation credal priors. | Contained outdoor mesocosm longitudinal swabbing trials tracking engineered-chassis CFU/qPCR decay across aquatic and terrestrial phases on native UK newts (under containment licence). |
| `gap_horizontal_transmission` | `shield_horizontal_transmission_rate` | `high` | Horizontal transmission of engineered skin symbionts between treated and untreated wild amphibians in breeding ponds is unmeasured. | Positive horizontal transfer lowers the critical treatment coverage needed to push R_0 \< 1, whereas zero transfer restricts protection strictly to directly handled individuals; simultaneously, uncontrolled spread raises regulatory containment risks. | Two-way sensitivity and EVPPI over \[0.0, 0.30\] day^-1 comparing self-disseminating versus non-transmissible deployment regimes in DecisionAnalysis.jl. | Paired co-housing mesocosm transmission assays with marked donor and naive recipient newts plus pond-water eDNA tracking under biosecure containment. |
| `gap_cross_genotype_efficacy` | `shield_cross_genotype_efficacy` | `high` | Cross-lineage efficacy of SHIELD AI-designed protein binders (against conserved M36/CBM18/chitin-synthase targets) versus native protective alleles across Bd and Bsal genotypes is unmeasured in vivo. | If a single engineered payload fails against one chytrid species or emergent lineage (as observed in wild isolates by Muletz-Wolz et al. 2017), the one-chassis two-systems platform breaks down and requires lineage-specific screening before deployment. | Competing efficacy states \[0.10, 0.90\] evaluated via EVSI of a pre-deployment in vitro / skin-explant inhibition screen (ExpertElicitation.jl + DecisionAnalysis.jl). | Factorial challenge panel testing candidate chassis-payload constructs across multiple Bd (GPL, Cape, Asia) and Bsal isolates in S. salamandra skin explants and Alytes / Triturus contained models. |
| `gap_thermal_probiotic_colonisation` | `shield_thermal_colonisation_sensitivity` | `medium` | Thermal performance mismatch between Bsal (10-15 degC optimum) and engineered probiotic colonisation or antifungal metabolite expression across cool UK spring breeding temperatures is unmeasured. | Probiotics effective at 18-22 degC may fail to colonise or express payloads precisely when Bsal transmission peaks in cool temperate ponds (8-14 degC). | Thermal performance curve coupling in WildlifeEpidemiology.jl with sensitivity sweep over \[0.05, 0.85\] fractional efficacy loss across 6-20 degC. | Multi-temperature (6, 10, 14, 18, 22 degC) host-colonisation and qPCR payload-expression assays on wild-isolated cold-adapted amphibian skin chassis. |
| `gap_nontarget_microbiome_disruption` | `structural` | `high` | Ecological effects of introducing an engineered dominant skin bacterium on native protective skin microbiota (colonisation resistance, antimicrobial peptides, and non-target amphibian commensals) are unknown. | Displacing diverse resident commensals (which Bates et al. 2018 linked to enzootic coexistence rather than epizootic collapse) could inadvertently destabilise host immunity or increase susceptibility to secondary pathogens. | Structural uncertainty scenario comparing protective-addition versus resident-displacement feedback in DecisionAnalysis.jl Gamma-maximin evaluation, plus explicit biosafety penalty attribute. | 16S rRNA / shotgun metagenomic perturbation experiments in contained multi-species amphibian mesocosms measuring Shannon diversity, mucosome function (Woodhams et al. 2014), and non-target transfer. |

We evaluate five management strategies across the $2^4 = 16$-state
factorial grid crossing symbiont persistence half-life ($5\,\mathrm{d}$
vs $60\,\mathrm{d}$), horizontal transfer ($0.0$ vs
$0.18\,\mathrm{d}^{-1}$), cross-genotype efficacy ($0.18$ vs $0.85$),
and resident microbiome disruption ($0.0$ vs $0.38$). Four belief
distributions form the credal set: the Cooke PW-DM prior, the
equal-weight prior, a cautious herpetologist prior, and an optimistic
synthetic-biology prior.

``` julia
dec = st.decision
act_labels = ["No intervention", "Strict biosecurity", "Ex-situ assurance colony",
              "Swab-triggered native probiotic", "SHIELD engineered holobiont"]
md_table(["Strategy", "MEU (Cooke PW-DM)", "Gamma-maximin (worst prior)", "Minimax regret"],
         [[act_labels[i], dec.meu_res.scores[i], dec.gamma_res.scores[i], dec.regret_res.scores[i]]
          for i in eachindex(act_labels)];
         digits=2)
```

| Strategy | MEU (Cooke PW-DM) | Gamma-maximin (worst prior) | Minimax regret |
|:---|---:|---:|---:|
| No intervention | -5.92 | -5.92 | 84.02 |
| Strict biosecurity | 23.03 | 23.03 | 55.07 |
| Ex-situ assurance colony | 38.06 | 38.06 | 40.05 |
| Swab-triggered native probiotic | 50.64 | 49.48 | 25.25 |
| SHIELD engineered holobiont | 44.64 | 21.77 | 49.27 |

This prospective stress test yields a clear, quantitative R&D gating
conclusion for ARIA SHIELD:

1.  **Before contained R&D resolves key unknowns, native probiotics
    dominate across every decision rule.** Under the Cooke PW-DM prior,
    `:swab_triggered_native_probiotic` achieves $E[U] = 50.64$ (gaining
    $+56.56$ over no intervention), outperforming
    `:shield_engineered_holobiont` ($44.64$) and
    `:ex_situ_assurance_colony` ($38.06$). Worse still for premature
    deployment, under credal `GammaMaximin` (dominated by the cautious
    herpetologist prior), SHIELD’s expected utility drops to $21.77$ —
    less than half of native probiotic ($49.48$) — and its maximum
    regret ($49.27$) nearly doubles that of native probiotic ($25.25$).
2.  **Yet SHIELD holds substantial conditional upside if contained
    milestones are met.** Inspection of the $16$-state payoff matrix
    reveals that `:shield_engineered_holobiont` is optimal in $7$ of the
    $16$ states — attaining up to $78.11$ utility whenever persistence
    is long ($60\,\mathrm{d}$) and efficacy is high ($0.85$) without
    microbiome disruption.
3.  **Value of Information pinpoints exact contained R&D priorities.**
    Total Expected Value of Perfect Information is
    $\mathrm{EVPI} = 6.937$ (credal Gamma-maximin robust EVPI $= 1.567$,
    spanning a wide expert-credal interval of $[1.567, 11.664]$).
    Disaggregating EVPPI across the four gaps reveals a stark hierarchy:
    - **In-situ skin persistence (`:gap_insitu_persistence`)**:
      $\mathrm{EVPPI} = 6.261$ ($90.3\%$ of total EVPI!) — proving
      durable skin colonisation across sloughing and cool spring
      temperatures (`:gap_thermal_probiotic_colonisation`) is
      overwhelmingly the decisive technical bottleneck.
    - **Cross-genotype efficacy (`:gap_cross_genotype_efficacy`)**:
      $\mathrm{EVPPI} = 2.375$ ($34.2\%$ of EVPI) — verifying conserved
      binder efficacy across *Bd* and *Bsal* lineages is the second
      essential gate.
    - **Horizontal transmission (`:gap_horizontal_transmission`)** and
      **non-target microbiome disruption
      (`:gap_nontarget_microbiome_disruption`)**: both yield
      $\mathrm{EVPPI} = 0.000$ *in isolation*! Learning that horizontal
      spread is positive or that resident commensals are unharmed cannot
      overturn the prior preference for native probiotics unless
      persistence and efficacy are also verified. Once persistence is
      established, however, microbiome biosafety directly determines the
      utility margin ($78.11$ benign vs $62.71$ disrupted) and remains a
      mandatory regulatory gate.
4.  **Contained pre-release screening delivers strong net value.** A
    joint contained laboratory battery combining skin-explant
    cross-lineage inhibition panels with biosecure mesocosm persistence
    and 16S microbiome perturbation assays ($8$ composite signals,
    $79\%$ accuracy, study cost $1.20$) yields $\mathrm{EVSI} = 4.453$
    and a strongly positive $\mathrm{ENBS} = 3.253$, quantitatively
    justifying contained R&D investment ahead of any wild-deployment
    consideration.

``` julia
voi = res.voi_summary
md_table(["Value-of-information metric", "Utility units", "Share of EVPI (%)"],
         [["EVPI (all 4 SHIELD uncertainty axes)", voi[:evpi], 100.0],
          ["EVPPI: In-situ symbiont persistence", voi[:evppi_insitu_persistence],
           100.0 * voi[:evppi_insitu_persistence] / voi[:evpi]],
          ["EVPPI: Cross-genotype efficacy", voi[:evppi_cross_genotype_efficacy],
           100.0 * voi[:evppi_cross_genotype_efficacy] / voi[:evpi]],
          ["EVPPI: Horizontal transmission (alone)", max(0.0, voi[:evppi_horizontal_transmission]),
           100.0 * max(0.0, voi[:evppi_horizontal_transmission]) / voi[:evpi]],
          ["EVPPI: Microbiome disruption (alone)", max(0.0, voi[:evppi_microbiome_disruption]),
           100.0 * max(0.0, voi[:evppi_microbiome_disruption]) / voi[:evpi]],
          ["EVSI: Contained explant + mesocosm screen", voi[:evsi_contained_explant_mesocosm],
           100.0 * voi[:evsi_contained_explant_mesocosm] / voi[:evpi]],
          ["ENBS: Contained screen (cost = 1.20)", voi[:enbs_contained_explant_mesocosm],
           100.0 * voi[:enbs_contained_explant_mesocosm] / voi[:evpi]],
          ["Robust EVPI (Gamma-maximin; credal [1.57, 11.66])", voi[:robust_evpi_gamma_maximin],
           100.0 * voi[:robust_evpi_gamma_maximin] / voi[:evpi]]];
         digits=3)
```

| Value-of-information metric | Utility units | Share of EVPI (%) |
|:---|---:|---:|
| EVPI (all 4 SHIELD uncertainty axes) | 6.937 | 100.0 |
| EVPPI: In-situ symbiont persistence | 6.261 | 90.254 |
| EVPPI: Cross-genotype efficacy | 2.375 | 34.24 |
| EVPPI: Horizontal transmission (alone) | 0.0 | 0.0 |
| EVPPI: Microbiome disruption (alone) | 0.0 | 0.0 |
| EVSI: Contained explant + mesocosm screen | 4.453 | 64.191 |
| ENBS: Contained screen (cost = 1.20) | 3.253 | 46.892 |
| Robust EVPI (Gamma-maximin; credal \[1.57, 11.66\]) | 1.567 | 22.588 |

``` julia
short_acts = ["No action", "Biosecurity", "Ex-situ", "Native\nprobiotic", "SHIELD\n(prospective)"]
x_pos = 1:5
p3a = bar(x_pos .- 0.18, dec.meu_res.scores; bar_width=0.34, color=:steelblue,
          label="MEU (Cooke PW-DM)", xticks=(x_pos, short_acts),
          ylabel="Expected conservation utility",
          title="Strategy robustness across expert priors", ylims=(-12, 72),
          legend=:topleft)
bar!(p3a, x_pos .+ 0.18, dec.gamma_res.scores; bar_width=0.34, color=:darkorange,
     label="Gamma-maximin (worst prior)")
hline!(p3a, [0.0]; color=:black, linewidth=1.0, label="")

voi_names = ["EVPI", "EVPPI:\nPersist.", "EVPPI:\nEfficacy", "EVPPI:\nHoriz.",
             "EVPPI:\nMicrob.", "EVSI:\nLab", "ENBS:\nLab"]
voi_vals = [voi[:evpi], voi[:evppi_insitu_persistence], voi[:evppi_cross_genotype_efficacy],
            max(0.0, voi[:evppi_horizontal_transmission]),
            max(0.0, voi[:evppi_microbiome_disruption]),
            voi[:evsi_contained_explant_mesocosm], voi[:enbs_contained_explant_mesocosm]]
voi_cols = [:navy, :steelblue, :teal, :gray, :lightgray, :darkorange, :forestgreen]

p3b = bar(1:7, voi_vals; color=voi_cols, legend=false,
          xticks=(1:7, voi_names), ylabel="Value of information (utility units)",
          title="VOI for contained ARIA SHIELD R&D", ylims=(0, 8.2))
for (i, v) in enumerate(voi_vals)
    annotate!(p3b, i, v + 0.30, text(string(round(v; digits=2)), 8, :center))
end

fig3 = plot(p3a, p3b; layout=(1, 2), size=(900, 390), margin=5Plots.mm,
            bottom_margin=7Plots.mm, titlefontsize=10, guidefontsize=9, tickfontsize=8,
            legendfontsize=8)
png_figure(fig3)
```

![](02_wildlife_disease_shield_files/figure-commonmark/cell-12-output-1.png)

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Bates2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bates, Kieran A., Frances C. Clare, Simon O’Hanlon, et al. 2018. “Amphibian Chytridiomycosis Outbreak Dynamics Are Linked with Host Skin Bacterial Community Structure.” *Nature Communications* 9: 693. <https://doi.org/10.1038/s41467-018-02967-w>.

```@raw html
</div>
```

```@raw html
<div id="ref-Bletz2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Bletz, Molly C., Andrew H. Loudon, Matthew H. Becker, et al. 2013. “Mitigating Amphibian Chytridiomycosis with Bioaugmentation: Characteristics of Effective Probiotics and Strategies for Their Selection and Use.” *Ecology Letters* 16 (6): 807–20. <https://doi.org/10.1111/ele.12099>.

```@raw html
</div>
```

```@raw html
<div id="ref-Boyle2004" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Boyle, D. G., D. B. Boyle, V. Olsen, J. A. T. Morgan, and A. D. Hyatt. 2004. “Rapid Quantitative Detection of Chytridiomycosis (Batrachochytrium dendrobatidis) in Amphibian Samples Using Real-Time Taqman PCR Assay.” *Diseases of Aquatic Organisms* 60: 141–48. <https://doi.org/10.3354/dao060141>.

```@raw html
</div>
```

```@raw html
<div id="ref-Canessa2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Canessa, Stefano, Claudio Bozzuto, Evan H. Campbell Grant, et al. 2018. “Decision-Making for Mitigating Wildlife Diseases: From Theory to Practice for an Emerging Fungal Pathogen of Amphibians.” *Journal of Applied Ecology* 55 (4): 1987–96. <https://doi.org/10.1111/1365-2664.13089>.

```@raw html
</div>
```

```@raw html
<div id="ref-Canessa2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Canessa, Stefano, Gurutzeta Guillera-Arroita, José J. Lahoz-Monfort, et al. 2015. “When Do We Need More Data? A Primer on Calculating the Value of Information for Applied Ecologists.” *Methods in Ecology and Evolution* 6 (10): 1219–28. <https://doi.org/10.1111/2041-210X.12423>.

```@raw html
</div>
```

```@raw html
<div id="ref-Chestnut2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Chestnut, T., C. Anderson, R. Popa, et al. 2014. “Heterogeneous Occupancy and Density Estimates of the Pathogenic Fungus Batrachochytrium dendrobatidis in Waters of North America.” *PLOS ONE* 9 (9): e106790. <https://doi.org/10.1371/journal.pone.0106790>.

```@raw html
</div>
```

```@raw html
<div id="ref-Cooke1991" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Cooke, Roger M. 1991. *Experts in Uncertainty: Opinion and Subjective Probability in Science*. Oxford University Press.

```@raw html
</div>
```

```@raw html
<div id="ref-DiRenzo2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

DiRenzo, Graziella V., Evan H. Campbell Grant, Ana V. Longo, Christian Che-Castaldo, Kelly R. Zamudio, and Karen R. Lips. 2018. “Imperfect Pathogen Detection from Non-Invasive Skin Swabs Biases Disease Inference.” *Methods in Ecology and Evolution* 9 (2): 380–89. <https://doi.org/10.1111/2041-210X.12868>.

```@raw html
</div>
```

```@raw html
<div id="ref-Farrer2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Farrer, Rhys A., An Martel, Elin Verbrugghe, et al. 2017. “Genomic Innovations Linked to Infection Strategies Across Emerging Pathogenic Chytrid Fungi.” *Nature Communications* 8 (1): 14742. <https://doi.org/10.1038/ncomms14742>.

```@raw html
</div>
```

```@raw html
<div id="ref-Fisher2020" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fisher, Matthew C., and Trenton W. J. Garner. 2020. “Chytrid Fungi and Global Amphibian Declines.” *Nature Reviews Microbiology* 18 (6): 332–43. <https://doi.org/10.1038/s41579-020-0335-x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Fitzpatrick2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Fitzpatrick, Liam D., Frank Pasmans, An Martel, and Andrew A. Cunningham. 2018. “Epidemiological Tracing of Batrachochytrium salamandrivorans Identifies Widespread Infection and Associated Mortalities in Private Amphibian Collections.” *Scientific Reports* 8: 13845. <https://doi.org/10.1038/s41598-018-31800-z>.

```@raw html
</div>
```

```@raw html
<div id="ref-Harris2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Harris, Reid N., Robert M. Brucker, Jenifer B. Walke, et al. 2009. “Skin Microbes on Frogs Prevent Morbidity and Mortality Caused by a Lethal Skin Fungus.” *The ISME Journal* 3 (7): 818–24. <https://doi.org/10.1038/ismej.2009.27>.

```@raw html
</div>
```

```@raw html
<div id="ref-Kueneman2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Kueneman, Jordan G., Douglas C. Woodhams, Reid Harris, Holly M. Archer, Rob Knight, and Valerie J. McKenzie. 2016. “Probiotic Treatment Restores Protection Against Lethal Fungal Infection Lost During Amphibian Captivity.” *Proceedings of the Royal Society B: Biological Sciences* 283 (1839): 20161553. <https://doi.org/10.1098/rspb.2016.1553>.

```@raw html
</div>
```

```@raw html
<div id="ref-MacKenzie2002" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

MacKenzie, Darryl I., James D. Nichols, Gideon B. Lachman, Sam Droege, J. Andrew Royle, and Catherine A. Langtimm. 2002. “Estimating Site Occupancy Rates When Detection Probabilities Are Less Than One.” *Ecology* 83 (8): 2248–55. [https://doi.org/10.1890/0012-9658(2002)083\[2248:ESORWD\]2.0.CO;2](https://doi.org/10.1890/0012-9658(2002)083[2248:ESORWD]2.0.CO;2).

```@raw html
</div>
```

```@raw html
<div id="ref-Martel2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Martel, A. et al. 2014. “Recent Introduction of a Chytrid Fungus Endangers Western Palearctic Salamanders.” *Science* 346 (6209): 630–31. <https://doi.org/10.1126/science.1258268>.

```@raw html
</div>
```

```@raw html
<div id="ref-Martel2013" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Martel, An, Annemarieke Spitzen-van der Sluijs, Mark Blooi, et al. 2013. “Batrachochytrium salamandrivorans Sp. Nov. Causes Lethal Chytridiomycosis in Amphibians.” *Proceedings of the National Academy of Sciences* 110 (38): 15325–29. <https://doi.org/10.1073/pnas.1307356110>.

```@raw html
</div>
```

```@raw html
<div id="ref-MuletzWolz2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Muletz-Wolz, Carly R., Jose G. Almario, Samuel E. Barnett, et al. 2017. “Inhibition of Fungal Pathogens Across Genotypes and Temperatures by Amphibian Skin Bacteria.” *Frontiers in Microbiology* 8: 1551. <https://doi.org/10.3389/fmicb.2017.01551>.

```@raw html
</div>
```

```@raw html
<div id="ref-Runge2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Runge, Michael C., Sarah J. Converse, and James E. Lyons. 2011. “Which Uncertainty? Using Expert Elicitation and Expected Value of Information to Design an Adaptive Program.” *Biological Conservation* 144 (4): 1214–23. <https://doi.org/10.1016/j.biocon.2010.12.020>.

```@raw html
</div>
```

```@raw html
<div id="ref-SabinoPinto2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Sabino-Pinto, Joana, Eva T. Krause, Molly C. Bletz, et al. 2019. “Detectability Vs. Time and Costs in Pooled DNA Extraction of Cutaneous Swabs: A Study on the Amphibian Chytrid Fungi.” *Amphibia-Reptilia* 40 (1): 29–39. <https://doi.org/10.1163/15685381-20181011>.

```@raw html
</div>
```

```@raw html
<div id="ref-Scheele2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Scheele, Ben C. et al. 2019. “Amphibian Fungal Panzootic Causes Catastrophic and Ongoing Loss of Biodiversity.” *Science* 363 (6434): 1459–63. <https://doi.org/10.1126/science.aav0379>.

```@raw html
</div>
```

```@raw html
<div id="ref-Stegen2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Stegen, Gwij, Frank Pasmans, Benedikt R. Schmidt, et al. 2017. “Drivers of Salamander Extirpation Mediated by Batrachochytrium salamandrivorans.” *Nature* 544 (7650): 353–56. <https://doi.org/10.1038/nature22059>.

```@raw html
</div>
```

```@raw html
<div id="ref-Woodhams2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Woodhams, Douglas C., Molly Bletz, Jordan Kueneman, and Valerie McKenzie. 2016. “Managing Amphibian Disease with Skin Microbiota.” *Trends in Microbiology* 24 (3): 161–64. <https://doi.org/10.1016/j.tim.2015.12.010>.

```@raw html
</div>
```

```@raw html
<div id="ref-Woodhams2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Woodhams, Douglas C., Hannelore Brandt, Simone Baumgartner, et al. 2014. “Interacting Symbionts and Immunity in the Amphibian Skin Mucosome Predict Disease Risk and Probiotic Effectiveness.” *PLOS ONE* 9 (4): e96375. <https://doi.org/10.1371/journal.pone.0096375>.

```@raw html
</div>
```

```@raw html
</div>
```
