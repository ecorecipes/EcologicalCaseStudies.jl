# UK Temperate Oak Woodland Resilience: IMPULSA Defence Priming, SPEED Drought Seed Priming, and Powdery Mildew Management
Simon Frost

- [Ecological Context and Management
  Problem](#ecological-context-and-management-problem)
- [Evidence Base and Parameter
  Provenance](#evidence-base-and-parameter-provenance)
- [Multi-Package Mechanistic
  Analysis](#multi-package-mechanistic-analysis)
  - [Stages 1 and 2: Mast-Seeding Demography and Seasonal Powdery Mildew
    Epidemiology](#stages-1-and-2-mast-seeding-demography-and-seasonal-powdery-mildew-epidemiology)
  - [Stages 3 to 5: Fast-Flowering Genetics, 3-Season Recovery Debt,
    Nursery QC, and Adaptive
    Management](#stages-3-to-5-fast-flowering-genetics-3-season-recovery-debt-nursery-qc-and-adaptive-management)
- [Explicit Knowledge Gaps, Sensitivity, and Value of
  Information](#explicit-knowledge-gaps-sensitivity-and-value-of-information)
  - [Optional Stand-Scale Coupling via
    `PowderyMildew.jl`](#optional-stand-scale-coupling-via-powderymildewjl)
- [References](#references)

## Ecological Context and Management Problem

Pedunculate oak (*Quercus robur* L.) is a keystone foundation species of
British temperate woodlands, yet natural regeneration and new plantings
aligned with England’s statutory 16.5% woodland canopy-cover target by
2050 face a compounding biological squeeze. Oak recruitment is naturally
episodic, governed by alternate-bearing masting cycles that alternately
satiate vertebrate seed predators and create windows of seedling
emergence (Crawley and Long 1995). Young cohorts that survive browsing
are immediately exposed to the invasive cryptic oak powdery mildew
complex — principally *Erysiphe alphitoides* co-occurring with *E.
quercicola* and *E. hypophylla* (Desprez-Loustau et al. 2011, 2018).
Spring chasmothecial ascospore release peaks in May
($\approx \text{DOY } 140$), synchronising with oak budburst and
frost-induced summer lammas flushes (Marçais et al. 2009; Dantec et al.
2015). Within-season daily transmission of *E. alphitoides*
($\beta_1 = 0.181$–$0.316\text{ day}^{-1}$) runs two to three times
faster than *E. quercicola* ($\beta_2 = 0.083$–$0.112\text{ day}^{-1}$)
(Hamelin et al. 2016), with conidial germination peaking at
$20$–$23\,^\circ\text{C}$ and ceasing at $30\,^\circ\text{C}$ (Marçais
and Desprez-Loustau 2014). A nine-year longitudinal study demonstrated
that powdery mildew drives severe delayed seedling mortality via
suppressed radial growth and overwintering failure, without a negative
genetic trade-off between growth and resistance across oak families
(Barrès et al. 2024).

Three projects in ARIA’s TA1 Accelerated Adaptation programme seek
scalable biological alternatives to repeated chemical fungicides:

- **IMPULSA** (*Tree immunisation platform for urgent landscape-scale
  adaptation*, University of Birmingham / BIFoR): nursery installation
  of an inducible, low-cost *primed-max* immune state using chemical
  elicitors ($\beta$-aminobutyric acid \[BABA\], salicylic acid \[SA\],
  jasmonic acid, N-hydroxypipecolic acid) and microbial consortia
  (Sanchez-Lucas et al. 2025; Conrath et al. 2015; Mauch-Mani et al.
  2017; Wilkinson et al. 2019). In *Arabidopsis* proxy studies, low-dose
  priming avoids fitness penalties whereas high-dose constitutive
  induction slashes relative growth rate (RGR) by 39–44%
  (van Hulten et al. 2006; Huot et al. 2014;
  Luna et al. 2014); epigenetic immune
  memory can persist across generations in model herbs (Luna et al.
  2012), yet multi-year field durability across winter dormancy in woody
  *Q. robur* remains unmeasured (Sanchez-Lucas et al. 2025).
- **SPEED** (*Seed priming to engineer early drought-tolerance in
  trees*, RBG Kew Millennium Seed Bank): controlled seed imbibition and
  non-destructive phenotyping to precondition seedlings against
  intensifying summer droughts (Paparella et al. 2015; Pritchard et al.
  2022). Crucially, however, orthodox cereal priming benefits reverse
  into net viability loss after $\approx 15\text{ days}$ of ambient
  $25\,^\circ\text{C}$ storage (Hussain et al. 2015), whereas *Q. robur*
  acorns are strictly recalcitrant — shed at 40–50% fresh-weight
  moisture content and suffering steep, irreversible viability collapse
  below 38–40% moisture content (Finch-Savage 1992; Pritchard et al.
  2022). Moreover, a global forest-plantation meta-analysis found zero
  unconditional average survival gain from nursery drought hardening,
  with benefits emerging specifically on arid sites and eroding sharply
  with hardening-to-planting lags (Puértolas et al. 2024).
- **Reversible early flowering** (Rothamsted Research): transgenic
  early-flowering breeding parents — demonstrated in apple (*Malus*
  $\times$ *domestica*) and *Citrus* to compress woody juvenile periods
  from $>15$–$25\text{ yr}$ to $1.0$–$2.0\text{ yr}$ per cycle while
  recovering GM-free null segregants (Peña et al. 2001; Flachowsky et
  al. 2011).

This vignette executes the six-stage pure-MIT workflow of Case Study 10
(`run_oak_woodlands`), integrating `MatrixProjectionModels`,
`WildlifeEpidemiology`, `EffectivePopulationSize`, `ResilienceCore`,
`EcologicalMonitoring`, `AdaptiveManagement`, and `DecisionAnalysis`,
and documents the optional live `PowderyMildew.jl` stand-scale ODE
coupling hook.

``` julia
ENV["GKSwstype"] = "100"
include("../_common.jl")
using EcologicalCaseStudies, Plots, Statistics

spec = oak_woodlands_spec()
prov = verify_provenance(spec)
res = run_oak_woodlands(seed=2026)
```

## Evidence Base and Parameter Provenance

All 14 parameters in `oak_woodlands_spec()` pass
`verify_provenance(spec)`: six derive from primary focal-system
measurements (`:empirical`), one from a global forest meta-analysis
(`:meta_analysis`), three from explicitly flagged proxy taxa
(`:proxy_taxon` — *Arabidopsis* constitutive defence costs, *Oryza
sativa* priming shelf life, and *Malus*/*Citrus* fast flowering), and
four are explicitly registered `:knowledge_gap` parameters.

| Parameter | Baseline \[Range\] | Units | Evidence grade | Source system / notes | Citations |
|----|---:|----|----|----|----|
| **Within-season transmission rate beta1 of Erysiphe alphitoides** (`mildew_beta_alphitoides`) | 0.181 \[0.181, 0.316\] | day^-1 | `:empirical` | Quercus robur stands, Cestas, France (2009 & 2014, Table 2) — Fitted daily within-season transmission rate across 4 Cestas model fits: 0.181-0.196 d^-1 (2014) and 0.312-0.316 d^-1 (2009), roughly 2-3x faster than E. quercicola (beta2 = 0.083-0.112 d^-1). | (Hamelin et al. 2016) |
| **Optimal temperature for E. alphitoides conidial germination** (`mildew_topt_conidia`) | 21.5 \[20.0, 23.0\] | degC | `:empirical` | Erysiphe alphitoides on Quercus robur — Conidial germination high across 15-25 degC, optimal at 20-23 degC, falling to zero at 30 degC. | (Marçais and Desprez-Loustau 2014) |
| **Upper lethal/zero-germination temperature for E. alphitoides conidia** (`mildew_tmax_conidia`) | 30.0 \[28.0, 32.0\] | degC | `:empirical` | Erysiphe alphitoides conidial assays — No conidial germination at \>= 30 degC (Marcais2014). | (Marçais and Desprez-Loustau 2014) |
| **Peak spring chasmothecial ascospore release timing** (`ascospore_peak_doy`) | 140.0 \[120.0, 160.0\] | day_of_year | `:empirical` | European E. alphitoides populations (France/Czech Republic) — Logit-quadratic chasmothecial ascospore release peaks in May (~DOY 130-150); phenological synchrony with oak budburst and frost-induced lammas flushes controls epidemic severity across the cryptic E. alphitoides/E. quercicola complex. | (Marçais et al. 2009; Dantec et al. 2015; Desprez-Loustau et al. 2011, 2018) |
| **Fresh-weight moisture content of freshly shed Q. robur acorns** (`acorn_shed_moisture_fw`) | 45.0 \[40.0, 50.0\] | % fresh_weight | `:empirical` | Quercus robur recalcitrant acorns (UK) — Classic recalcitrant seed shed at 40-50% moisture content during alternate-bearing mast years; requires hydrated storage (~40-46% MC at -3 to +3 degC) with gas exchange. | (Finch-Savage 1992; Pritchard et al. 2022; Crawley and Long 1995) |
| **Critical moisture content below which Q. robur viability declines sharply** (`acorn_critical_moisture_fw`) | 39.0 \[38.0, 40.0\] | % fresh_weight | `:empirical` | Quercus robur embryos & acorns — Non-linear viability drop below 38-40% MC, reaching complete mortality below ~22-30% MC regardless of drying rate (FinchSavage1992). | (Finch-Savage 1992; Pritchard et al. 2022) |
| **Relative growth rate (RGR) reduction under high-dose / constitutive chemical defence activation** (`constitutive_defence_growth_cost`) | 0.41 \[0.39, 0.44\] | fraction | `:proxy_taxon` | Arabidopsis thaliana (40 mg/L BABA or 200 mg/L BTH) — High-dose BABA (44% RGR drop) and BTH direct induction (39% RGR drop) severely reduce growth and fitness, whereas low-dose BABA priming (5-10 mg/L) causes negligible RGR penalty (VanHulten2006). Transferred as proxy for constitutive over-induction in oak. | (van Hulten et al. 2006; Huot et al. 2014; Luna et al. 2014) |
| **Ambient-storage duration (25 degC) before seed-priming advantage reverses into net viability loss** (`seed_priming_ambient_shelf_life`) | 15.0 \[7.0, 21.0\] | days | `:proxy_taxon` | Oryza sativa (orthodox cereal proxy) — Priming benefits survived \<= 15 days at 25 degC ambient storage, reversing below unprimed controls thereafter; -4 degC cold storage preserved viability up to 210 d (Hussain2015). Orthodox proxy only; Q. robur acorns are recalcitrant. | (Hussain et al. 2015; Paparella et al. 2015) |
| **Global mean main effect of nursery drought hardening on plantation survival** (`drought_hardening_mean_effect`) | 0.0 \[-0.1, 0.15\] | log_response_ratio | `:meta_analysis` | Global forest plantation drought-hardening meta-analysis — No significant unconditional average effect on survival or growth across all studies; positive effects emerge specifically on arid sites and erode sharply with longer hardening-to-planting time lags (Puertolas2024). | (Puértolas et al. 2024) |
| **Compressed breeding cycle time using transgenic early-flowering parents** (`fast_flowering_cycle_years`) | 1.5 \[1.0, 2.0\] | yr | `:proxy_taxon` | Malus x domestica (apple) & Citrus spp. — Constitutive LEAFY/APETALA1/BpMADS4 expression compressed multi-year woody juvenile periods to ~1-2 yr per generation, enabling rapid introgression and GM-free null segregant recovery versus \>15-25 yr natural oak maturity. | (Flachowsky et al. 2011; Peña et al. 2001) |
| **Multi-year field half-life / persistence of nursery-installed primed-max immune state in outplanted Q. robur seedlings** (`primedmax_field_durability_yr`) | 1.0 \[0.25, 3.0\] | yr | `:knowledge_gap` | Outplanted UK Quercus robur seedlings (unmeasured beyond greenhouse/short-term assays) — Short-term oak priming by BABA (callose) and SA against E. alphitoides is demonstrated (SanchezLucas2025), and epigenetic priming occurs in Arabidopsis (Luna2012), but multi-year field durability across winter dormancy and lammas flushes in oak is unmeasured. Scoping prior interval only. | (Sanchez-Lucas et al. 2025; Conrath et al. 2015; Mauch-Mani et al. 2017; Luna et al. 2012; Wilkinson et al. 2019) |
| **Post-priming survival fraction of recalcitrant Q. robur acorns after ambient nursery transit/storage delay** (`recalcitrant_acorn_priming_survival`) | 0.5 \[0.1, 0.85\] | probability | `:knowledge_gap` | Quercus robur primed acorns (unmeasured) — Orthodox seed priming relies on controlled dehydration after imbibition (Paparella2015), which risks desiccation injury below 38-40% MC in recalcitrant Q. robur acorns (FinchSavage1992). Post-priming storage decay in acorns is unmeasured. Scoping prior interval only. | (Pritchard et al. 2022; Finch-Savage 1992; Paparella et al. 2015; Hussain et al. 2015) |
| **Interaction modifier between biotic defence priming (IMPULSA) and abiotic drought priming (SPEED) on seedling establishment** (`mildew_drought_priming_interaction`) | 0.0 \[-0.35, 0.3\] | dimensionless | `:knowledge_gap` | Co-stressed UK Quercus robur seedlings (unmeasured) — ABA-mediated drought signalling and SA/BABA biotic defence pathways exhibit hormonal cross-talk in model plants (Huot2014; Wilkinson2019), and mildew drives delayed overwintering mortality (Barres2024), but combined IMPULSA x SPEED effects in oak are unmeasured. Scoping prior interval only. | (Wilkinson et al. 2019; Huot et al. 2014; Barrès et al. 2024; Marçais and Desprez-Loustau 2014) |
| **Non-target shift in oak phyllosphere/ectomycorrhizal symbiont diversity following landscape-scale elicitor priming** (`phyllosphere_nontarget_shift`) | 0.1 \[0.0, 0.4\] | Bray_Curtis_dissimilarity | `:knowledge_gap` | UK oak woodland phyllosphere & rhizosphere microbiome (unmeasured) — Elicitor priming alters phenylpropanoid/lignan/alkaloid chemistry (SanchezLucas2025), with unmeasured consequences for non-target beneficial foliar endophytes, ectomycorrhizae, and specialist oak herbivores. Scoping prior interval only. | (Sanchez-Lucas et al. 2025; Mauch-Mani et al. 2017; Wilkinson et al. 2019) |

## Multi-Package Mechanistic Analysis

### Stages 1 and 2: Mast-Seeding Demography and Seasonal Powdery Mildew Epidemiology

In Stage 1 (`MatrixProjectionModels`), a four-stage *Q. robur* matrix
projection model (`:acorn`, `:seedling`, `:sapling`, `:canopy`) is
embedded in a three-state alternate-bearing Markov masting chain
(Crawley and Long 1995). In moderate mast years, untreated oak cohorts
exposed to mildew-induced overwinter mortality grow at deterministic
$\lambda = 1.0072$ (cohort generation time $76.24\text{ yr}$, damping
ratio $1.219$). IMPULSA `primed_max` lifts seedling survival and sapling
transition to $\lambda = 1.0240$, whereas nursery overdose triggering
constitutive defence activation (41% RGR penalty;
van Hulten et al. (2006)) erodes almost the
entire demographic gain back to $\lambda = 1.0092$.

In Stage 2 (`WildlifeEpidemiology`), *E. alphitoides* conidial
germination peaks at $T_{\text{opt}} = 21.5\,^\circ\text{C}$ and falls
to zero at $T_{\text{max}} = 30.0\,^\circ\text{C}$ (Marçais and
Desprez-Loustau 2014). Under a seasonal ascospore pulse peaking at DOY
140 plus a summer lammas-flush window (Marçais et al. 2009), the
untreated seasonal Floquet $R_0$ exceeds unity ($R_0 = 1.033$),
sustaining multi-year outbreaks. IMPULSA priming halves foliar
susceptibility and drives Floquet $R_0$ sharply subcritical
($R_0 = 0.496$), approaching fungicide suppression ($R_0 = 0.330$). In
the coupled two-species *E. alphitoides* / *E. quercicola* co-infection
model (Hamelin et al. 2016), community $R_0$ falls from $2.785$ to
$1.337$, reducing mean within-season mildew burden from $0.492$ (peak
$0.651$) to $0.072$ (peak $0.136$).

``` julia
temps = collect(5.0:0.25:32.0)
g_gauss = [exp(-0.5 * ((T - 21.5) / 4.2)^2) for T in temps]
b_raw = [5.0 <= T <= 30.0 ? 1e-4 * T * (T - 5.0) * sqrt(max(0.0, 30.0 - T)) : 0.0 for T in temps]
b_norm = b_raw ./ maximum(b_raw)

p1 = plot(temps, g_gauss; label="Gaussian TPC (Topt = 21.5 C)", color=:navy, lw=2.3,
          xlabel="Temperature (degC)", ylabel="Normalised germination rate",
          title="E. alphitoides Conidial Thermal Curve", legend=:topleft,
          legendfontsize=8, ylim=(0, 1.42))
plot!(p1, temps, b_norm; label="Briere TPC (Tmax = 30.0 C)", color=:darkorange, ls=:dash, lw=2.2)
vspan!(p1, [20.0, 23.0]; color=:gold, alpha=0.22, label="Optimal window (20-23 C)")

epi = res.stages.epidemiology
treat_lbls = ["Untreated", "IMPULSA\nprimed_max", "Fungicide\nstandard"]
floq_vals = [epi.floquet_r0_untreated, epi.floquet_r0_primed, epi.floquet_r0_fungicide]
p2 = bar(1:3, floq_vals; xticks=(1:3, treat_lbls),
         color=[:firebrick, :seagreen, :steelblue], alpha=0.88,
         bar_width=0.52, legend=false,
         ylabel="Seasonal Floquet R_0",
         title="Epidemic Threshold Suppression",
         ylim=(0, 1.25))
hline!(p2, [1.0]; color=:black, ls=:dash, lw=1.6)
annotate!(p2, 1, floq_vals[1] + 0.06, text("1.033", 9, :center))
annotate!(p2, 2, floq_vals[2] + 0.06, text("0.496", 9, :center))
annotate!(p2, 3, floq_vals[3] + 0.06, text("0.330", 9, :center))

fig1 = plot(p1, p2; layout=(1, 2), size=(820, 360),
            bottom_margin=6Plots.mm, left_margin=5Plots.mm, right_margin=4Plots.mm)
png_figure(fig1)
```

```@raw html
<div id="fig-mildew-epidemiology">
```

![](10_oak_impulsa_speed_woodlands_files/figure-commonmark/fig-mildew-epidemiology-output-1.png)

Figure 1: Conidial germination thermal performance curves of Erysiphe
alphitoides showing the 20-23 degC optimum and 30 degC cutoff (left),
and suppression of seasonal Floquet R_0 and mean foliar mildew burden
under IMPULSA priming and fungicide treatment (right).

```@raw html
</div>
```

### Stages 3 to 5: Fast-Flowering Genetics, 3-Season Recovery Debt, Nursery QC, and Adaptive Management

In Stage 3 (`EffectivePopulationSize` and `ResilienceCore`), a natural
oak stand of $N = 500$ individuals exhibits demographic effective size
$N_e = 65.53$ ($N_e / N = 0.131$). Compressing five breeding generations
into $7.5\text{ yr}$ via reversible early flowering
($1.5\text{ yr/cycle}$; Flachowsky et al. (2011)) with a narrow
12-parent broodstock retains 80.8% of initial heterozygosity versus
94.9% with a 48-parent broodstock (and 98.4% over the same
$7.5\text{ yr}$ calendar span at oak’s natural $20\text{ yr}$ cycle).
Over 36-month field establishment trajectories under coupled summer
mildew and drought pulses, fractional recovery debt drops from $0.293$
(untreated) to $0.260$ (IMPULSA) and $0.230$ (combined IMPULSA + SPEED),
whereas constitutive high-dose induction *worsens* recovery debt to
**$0.363$** — illustrating why unscreened elicitor overdose can backfire
relative to doing nothing (van Hulten et al.
2006).

In Stage 4 (`EcologicalMonitoring`), a pre-dispatch callose/SA nursery
diagnostic separating `:unprimed`, `:primed_max`, and
`:constitutive_stunted` batches delivers $0.664\text{ bits}$ of Shannon
mutual information, lifting posterior confidence in a genuinely primed
batch to $0.926$ given an inducible readout (and flagging stunted
batches with posterior $0.820$). By contrast, a 12-pair, 3-season field
BACI monitoring trial targeting a $0.14$ survival lift
($\sigma_{\text{obs}} = 0.18$) attains only **0.351 statistical power**,
warning against underpowered field validations.

In Stage 5 (`AdaptiveManagement`), a two-model `AdaptiveModelPOMDP` pits
short priming persistence ($0.5\text{ yr}$) against persistent immunity
($2.5\text{ yr}$). Optimal infinite-horizon policy shifts completely:
under short durability, managers must re-apply priming on stressed and
recovering cohorts
(`[:priming_plus_reapply, :priming_plus_reapply, :monitor_only]`),
whereas under persistent priming single nursery installation suffices
(`[:nursery_priming, :nursery_priming, :nursery_priming]`). Multi-season
structural $\text{EVPI} = 0.170$ (perfect-information value $8.510$ vs
no-learning $8.340$).

``` julia
gr = res.stages.genetics_resilience
tr = gr.trajectories

p1 = plot(tr.untreated.t, tr.untreated.y; label="Untreated (RD=0.293)", color=:grey45, lw=2.0, ls=:dash,
          xlabel="Months post-outplanting", ylabel="Normalised cohort vigour",
          title="3-Season Field Recovery Trajectories", legend=:topright,
          legendfontsize=8, ylim=(0.30, 1.40))
plot!(p1, tr.constitutive.t, tr.constitutive.y; label="Constitutive (RD=0.363)", color=:firebrick, lw=2.2)
plot!(p1, tr.speed.t, tr.speed.y; label="SPEED seed priming", color=:darkorange, lw=2.0)
plot!(p1, tr.impulsa.t, tr.impulsa.y; label="IMPULSA (RD=0.260)", color=:steelblue, lw=2.2)
plot!(p1, tr.combined.t, tr.combined.y; label="Combined (RD=0.230)", color=:seagreen, lw=2.5)

dur_grid = [0.25, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0]
rd_imp_s = Float64[]
rd_comb_s = Float64[]
for d in dur_grid
    rr = run_oak_woodlands(seed=2026, priming_durability_yr=d)
    push!(rd_imp_s, rr.metrics[:recovery_debt_impulsa])
    push!(rd_comb_s, rr.metrics[:recovery_debt_combined])
end
p2 = plot(dur_grid, rd_imp_s; label="IMPULSA primed_max", color=:steelblue,
          marker=:circle, markersize=4, lw=2.2,
          xlabel="Priming field half-life (yr)", ylabel="Fractional recovery debt (lower is better)",
          title="Sensitivity to Field Durability", legend=:topright, ylim=(0.18, 0.39))
plot!(p2, dur_grid, rd_comb_s; label="Combined IMPULSA + SPEED", color=:seagreen,
      marker=:square, markersize=4, lw=2.3)
hline!(p2, [gr.recovery_debt_untreated]; label="Untreated baseline", color=:grey45, ls=:dash, lw=1.5)
hline!(p2, [gr.recovery_debt_constitutive]; label="Constitutive overdose", color=:firebrick, ls=:dot, lw=1.5)

fig2 = plot(p1, p2; layout=(1, 2), size=(840, 365),
            bottom_margin=6Plots.mm, left_margin=5Plots.mm, right_margin=4Plots.mm)
png_figure(fig2)
```

```@raw html
<div id="fig-resilience-trajectories">
```

![](10_oak_impulsa_speed_woodlands_files/figure-commonmark/fig-resilience-trajectories-output-1.png)

Figure 2: Thirty-six-month post-outplanting oak cohort vigour recovery
trajectories contrasting untreated, IMPULSA, SPEED, combined, and
constitutive overdose treatments (left), and fractional recovery debt
across the unmeasured field priming-durability half-life \[0.25, 3.0\]
yr (right).

```@raw html
</div>
```

## Explicit Knowledge Gaps, Sensitivity, and Value of Information

Stage 6 (`DecisionAnalysis`) evaluates six operational oak-establishment
portfolios across eight joint states spanning field durability
($0.4\text{ yr}$ vs $2.5\text{ yr}$), recalcitrant acorn post-priming
storage survival ($0.20$ vs $0.80$), and IMPULSA $\times$ SPEED hormonal
cross-talk ($-0.30$ antagonism vs $+0.20$ synergy).

| Gap ID | Parameter | Priority | What is unknown | Decision impact | Model treatment | Empirical study to close gap |
|----|----|----|----|----|----|----|
| `oak_primedmax_durability` | `primedmax_field_durability_yr` | `high` | Multi-year field persistence of nursery-induced primed-max resistance across winter dormancy, spring budburst, and summer lammas flushes in outplanted Q. robur is unmeasured (SanchezLucas2025; Conrath2015; MauchMani2017). | If priming decays before year 2-3 when mildew-driven overwinter mortality peaks (Barres2024), nursery priming cannot replace standing fungicides or genetic resistance without re-application. | Exponential decay over 3-season field establishment and 2-model AdaptiveModelPOMDP + 8-state DecisionProblem; EVPI/EVPPI over \[0.25, 3.0\] yr half-life. | Multi-year longitudinal field outplanting trial of BABA/SA/microbial-primed vs control Q. robur seedlings across UK woodlands tracking callose/chromatin inducibility markers and natural E. alphitoides epidemics over 3-5 growing seasons. |
| `oak_recalcitrant_priming_storage` | `recalcitrant_acorn_priming_survival` | `high` | Viability retention of primed recalcitrant Q. robur acorns after realistic nursery handling and ambient storage delays (days to weeks before sowing) has not been empirically measured (FinchSavage1992; Pritchard2022; Hussain2015). | Standard dehydration-based priming risks crossing the 38-40% MC lethal threshold or accelerating pre-germinative radicle deterioration, causing batch failure if sowing is delayed by weather. | Hydration-decay batch survival factor across ambient vs cold-chain transit states in portfolio payoff table; EVPPI over \[0.10, 0.85\] survival. | Factorial imbibition/osmopriming x hydration-preserving storage duration (0-30 days at 2 degC vs 15 degC) assay on Q. robur acorns tracking embryonic-axis moisture, ROS mobilisation, and emergence. |
| `oak_mildew_drought_crosstalk` | `mildew_drought_priming_interaction` | `high` | Whether concurrent biotic defence priming (IMPULSA: BABA/SA) and abiotic drought seed priming (SPEED: ABA/osmotic stress memory) act synergistically or antagonistically in Q. robur is unknown (Huot2014; Wilkinson2019). | SA-ABA hormonal antagonism could nullify either mildew resistance or stomatal drought tolerance under compound summer heat-drought + mildew stress, reversing optimal portfolio selection. | Interaction term gamma_IxS in \[-0.35, +0.30\] modulating joint establishment probability; EVPPI and factorial glasshouse screening EVSI. | Fully factorial IMPULSA x SPEED challenge experiment on Q. robur seedlings exposed to combined controlled drought cycles and E. alphitoides inoculation. |
| `oak_phyllosphere_nontarget` | `phyllosphere_nontarget_shift` | `medium` | Landscape-scale impacts of BABA/SA/NHP-primed secondary-metabolite induction on non-target oak phyllosphere microbes, ectomycorrhizal fungi, and oak-associated invertebrates are unquantified (SanchezLucas2025; Wilkinson2019). | Disrupting ectomycorrhizal mutualists or specialist herbivore guilds could impair long-term woodland biodiversity targets and stakeholder acceptance relative to targeted fungicide phase-out. | Ecological disutility penalty on elicitor and fungicide actions in portfolio utility and credal sensitivity evaluation. | Metabarcoding (ITS/16S) and invertebrate-guild monitoring on primed vs untreated vs fungicide-treated Q. robur field plots over 3+ years. |

| Oak portfolio action       |   MEU | Max Regret | Gamma-Maximin |
|:---------------------------|------:|-----------:|--------------:|
| `no_intervention`          |  0.47 |      0.203 |          0.47 |
| `speed_seed_priming`       | 0.404 |      0.194 |         0.353 |
| `impulsa_defence_priming`  | 0.431 |      0.214 |          0.43 |
| `combined_priming_no_qc`   | 0.342 |      0.318 |         0.266 |
| `combined_priming_with_qc` | 0.492 |      0.135 |         0.429 |
| `fungicide_standard`       | 0.401 |      0.272 |         0.401 |

The portfolio decision analysis yields four sharp operational insights
across the four documented gaps:

1.  **Pre-dispatch QC flips combined priming from worst to best**: Under
    both `MaxExpectedUtility` ($0.492$) and `MinimaxRegret` (max regret
    $0.135$), **`:combined_priming_with_qc`** is optimal, whereas
    **`:combined_priming_no_qc`** ranks *dead last* ($0.342$, below
    `:no_intervention` at $0.470$ and `:fungicide_standard` at $0.401$).
    Without QC, nursery overdose stunting and spoiled recalcitrant acorn
    lots erase all synergistic benefits. Under credal `GammaMaximin`,
    however, the pessimistic belief vertex (short durability, storage
    decay, and SA–ABA antagonism) shifts the worst-case optimal choice
    to **`:no_intervention`** ($0.470$ vs $0.430$ for
    `:impulsa_defence_priming` and $0.429$ for
    `:combined_priming_with_qc`).
2.  **Recalcitrant acorn storage (`oak_recalcitrant_priming_storage`)
    dominates static VOI**: Total static portfolio
    $\text{EVPI} = 0.0396$ (credal `robust_evpi`
    $\in [0.0096, 0.0544]$). Single-factor
    $\text{EVPPI}(\text{recalcitrant storage}) = 0.0386$ accounts for
    **97.4% of total EVPI**, followed by SA–ABA cross-talk
    ($\text{EVPPI} = 0.0134$; `oak_mildew_drought_crosstalk`). Below
    roughly 40% post-priming acorn survival, `:combined_priming_with_qc`
    falls beneath `:no_intervention`.
3.  **Static vs dynamic value of durability
    (`oak_primedmax_durability`)**: In the one-shot deployment
    portfolio, single-factor
    $\text{EVPPI}(\text{durability}) \approx 0.0$ (and standalone field
    durability monitoring has $\text{ENBS} = -0.018$), because QC-gated
    combined priming wins regardless of durability when storage is
    viable. Once multi-season re-application is available in the
    `AdaptiveModelPOMDP`, however, durability uncertainty commands a
    substantial structural $\text{EVPI} = 0.170$.
4.  **Factorial glasshouse + storage screening is ENBS-positive**: A
    pre-deployment factorial glasshouse and hydrated-storage trial (cost
    $0.015$) resolving both recalcitrant viability and SA–ABA cross-talk
    yields $\text{EVSI} = 0.0266$ and strictly positive
    **$\text{ENBS} = +0.0116$**, making it the highest-priority
    empirical closure study before scaling UK woodland deployment —
    alongside phyllosphere/ectomycorrhizal metabarcoding
    (`oak_phyllosphere_nontarget`) to bound non-target ecological
    disutility (Sanchez-Lucas et al. 2025; Wilkinson et al. 2019).

``` julia
voi = res.voi_summary
v_lbls = ["ENBS (factorial)", "EVSI (factorial)", "EVPPI (durability)", "EVPPI (crosstalk)",
          "EVPPI (acorn storage)", "Robust EVPI (upper)", "Robust EVPI (lower)", "Total EVPI"]
v_vals = [voi[:enbs_factorial_trial], voi[:evsi_factorial_trial], voi[:evppi_durability],
          voi[:evppi_crosstalk], voi[:evppi_recalcitrant_storage], voi[:robust_evpi_upper],
          voi[:robust_evpi_lower], voi[:evpi]]
v_cols = [:forestgreen, :seagreen, :grey60, :goldenrod, :darkorange, :steelblue, :steelblue, :navy]

p1 = bar(1:length(v_lbls), v_vals;
         orientation=:h, yticks=(1:length(v_lbls), v_lbls),
         color=v_cols, alpha=0.88, legend=false,
         xlabel="Portfolio utility units",
         title="Static Portfolio VOI Breakdown",
         xlim=(0.0, 0.062))

stor_grid = collect(0.10:0.10:0.80)
push!(stor_grid, 0.85)
eu_qc = Float64[]
eu_noqc = Float64[]
eu_imp = Float64[]
eu_none = Float64[]
for s in stor_grid
    rs = run_oak_woodlands(seed=2026, recalcitrant_storage_survival=s)
    eus = rs.stages.decision.expected_utilities
    push!(eu_qc, eus[:combined_priming_with_qc])
    push!(eu_noqc, eus[:combined_priming_no_qc])
    push!(eu_imp, eus[:impulsa_defence_priming])
    push!(eu_none, eus[:no_intervention])
end
p2 = plot(stor_grid, eu_qc; label="Combined + QC", color=:seagreen, lw=2.5, marker=:circle, markersize=4,
          xlabel="Recalcitrant acorn post-priming survival",
          ylabel="Expected portfolio utility",
          title="Sensitivity to Acorn Storage Survival",
          legend=:bottomright, legendfontsize=8, ylim=(0.23, 0.59))
plot!(p2, stor_grid, eu_none; label="No intervention", color=:grey40, ls=:dash, lw=2.0)
plot!(p2, stor_grid, eu_imp; label="IMPULSA only", color=:steelblue, lw=2.0, marker=:square, markersize=3.5)
plot!(p2, stor_grid, eu_noqc; label="Combined (no QC)", color=:firebrick, lw=2.0, marker=:utriangle, markersize=3.5)

fig3 = plot(p1, p2; layout=(1, 2), size=(880, 380),
            bottom_margin=6Plots.mm, left_margin=6Plots.mm, right_margin=5Plots.mm)
png_figure(fig3)
```

```@raw html
<div id="fig-oak-voi-sensitivity">
```

![](10_oak_impulsa_speed_woodlands_files/figure-commonmark/fig-oak-voi-sensitivity-output-1.png)

Figure 3: Portfolio Value of Information decomposition demonstrating
that recalcitrant acorn storage drives 97.4% of static EVPI and
justifies factorial glasshouse screening (left), and expected utility
across recalcitrant post-priming acorn survival \[0.10, 0.85\] (right).

```@raw html
</div>
```

### Optional Stand-Scale Coupling via `PowderyMildew.jl`

While core Case Study 10 runs purely under MIT dependencies, loading the
optional weak dependency `PowderyMildew.jl` automatically activates
`EcologicalCaseStudiesPowderyMildewExt` and exports
`couple_powdery_mildew_simulator`. This hook runs a live multi-season
leaf-age-structured ODE model with degree-day latent progression,
`ReleaseHazard` spring ascospore forcing, and
`EcologicalInterfaces.apply_action` flush fungicide sprays alongside
early-flushing phenological escape provenances (Marçais et al. 2009;
Hamelin et al. 2016):

``` julia
using EcologicalCaseStudies, PowderyMildew

res = run_oak_woodlands(seed=2026)
coupled = couple_powdery_mildew_simulator(res; n_seasons=3, early_flush_shift_days=22.0)
# Returns peak visible incidence, infected leaf area, winter chasmothecial carryover,
# and targeted flush-spray severity reduction across baseline, sprayed, and early-flush stands.
```

## References

```@raw html
<div id="refs" class="references csl-bib-body hanging-indent" style="margin-top: 0.75em;">
```

```@raw html
<div id="ref-Barres2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Barrès, Benoit, Cyril Dutech, Gilles Saint-Jean, et al. 2024. “Demographic and Genetic Impacts of Powdery Mildew in a Young Oak (Quercus robur L.) Cohort.” *Annals of Forest Science* 81: 44. <https://doi.org/10.1186/s13595-024-01259-2>.

```@raw html
</div>
```

```@raw html
<div id="ref-Conrath2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Conrath, Uwe, Gerold J. M. Beckers, Caspar J. G. Langenbach, and Michal R. Jaskiewicz. 2015. “Priming for Enhanced Defense.” *Annual Review of Phytopathology* 53 (1): 97–119. <https://doi.org/10.1146/annurev-phyto-080614-120132>.

```@raw html
</div>
```

```@raw html
<div id="ref-CrawleyLong1995" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Crawley, Michael J., and Charles R. Long. 1995. “Alternate Bearing, Predator Satiation and Seedling Recruitment in *Quercus Robur* L.” *Journal of Ecology* 83 (4): 683–96. <https://doi.org/10.2307/2261636>.

```@raw html
</div>
```

```@raw html
<div id="ref-Dantec2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Dantec, Cécile Françoise, Hugo Ducasse, Xavier Capdevielle, Olivier Fabreguettes, Sylvain Delzon, and Marie-Laure Desprez-Loustau. 2015. “Escape of Spring Frost and Disease Through Phenological Variations in Oak Populations Along Elevation Gradients.” *Journal of Ecology* 103 (4): 1044–56. <https://doi.org/10.1111/1365-2745.12403>.

```@raw html
</div>
```

```@raw html
<div id="ref-DesprezLoustau2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Desprez-Loustau, Marie-Laure, Nicolas Feau, Amira Mougou-Hamdane, and Cyril Dutech. 2011. “Interspecific and Intraspecific Diversity in Oak Powdery Mildews in Europe: Coevolution History and Adaptation to Their Hosts.” *Mycoscience* 52 (3): 165–73. <https://doi.org/10.1007/s10267-010-0100-5>.

```@raw html
</div>
```

```@raw html
<div id="ref-DesprezLoustau2018" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Desprez-Loustau, Marie-Laure, Marie Massot, Maude Toı̈go, et al. 2018. “From Leaf to Continent: The Multi-Scale Distribution of an Invasive Cryptic Pathogen Complex on Oak.” *Fungal Ecology* 36: 39–50. <https://doi.org/10.1016/j.funeco.2018.08.001>.

```@raw html
</div>
```

```@raw html
<div id="ref-FinchSavage1992" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Finch-Savage, W. E. 1992. “Embryo Water Status and Survival in the Recalcitrant Species *Quercus Robur* L.: Evidence for a Critical Moisture Content.” *Journal of Experimental Botany* 43 (5): 663–69. <https://doi.org/10.1093/jxb/43.5.663>.

```@raw html
</div>
```

```@raw html
<div id="ref-Flachowsky2011" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Flachowsky, Henryk, Pierre-Marie Le Roux, Andreas Peil, Andrea Patocchi, Klaus Richter, and Magda-Viola Hanke. 2011. “Application of a High-Speed Breeding Technology to Apple (Malus $\times$ domestica) Based on Transgenic Early Flowering Plants and Marker-Assisted Selection.” *New Phytologist* 192 (2): 364–77. <https://doi.org/10.1111/j.1469-8137.2011.03813.x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hamelin2016" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hamelin, Frédéric M., Anne Bisson, Marie-Laure Desprez-Loustau, Frédéric Fabre, and Ludovic Mailleret. 2016. “Temporal Niche Differentiation of Parasites Sharing the Same Plant Host: Oak Powdery Mildew as a Case Study.” *Ecosphere* 7 (11): e01517. <https://doi.org/10.1002/ecs2.1517>.

```@raw html
</div>
```

```@raw html
<div id="ref-Huot2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Huot, Bethany, Jian Yao, Beronda L. Montgomery, and Sheng Yang He. 2014. “Growth–Defense Tradeoffs in Plants: A Balancing Act to Optimize Fitness.” *Molecular Plant* 7 (8): 1267–87. <https://doi.org/10.1093/mp/ssu049>.

```@raw html
</div>
```

```@raw html
<div id="ref-Hussain2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Hussain, Saddam, Manman Zheng, Fahad Khan, et al. 2015. “Benefits of Rice Seed Priming Are Offset Permanently by Prolonged Storage and the Storage Conditions.” *Scientific Reports* 5: 8101. <https://doi.org/10.1038/srep08101>.

```@raw html
</div>
```

```@raw html
<div id="ref-Luna2012" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Luna, Estrella, Toby J. A. Bruce, Michael R. Roberts, Victor Flors, and Jurriaan Ton. 2012. “Next-Generation Systemic Acquired Resistance.” *Plant Physiology* 158 (2): 844–53. <https://doi.org/10.1104/pp.111.187468>.

```@raw html
</div>
```

```@raw html
<div id="ref-Luna2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Luna, Estrella, Marieke van Hulten, Yuhua Zhang, et al. 2014. “Plant Perception of $\beta$-Aminobutyric Acid Is Mediated by an Aspartyl-tRNA Synthetase.” *Nature Chemical Biology* 10 (6): 450–56. <https://doi.org/10.1038/nchembio.1520>.

```@raw html
</div>
```

```@raw html
<div id="ref-Marcais2014" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Marçais, Benoı̂t, and Marie-Laure Desprez-Loustau. 2014. “European Oak Powdery Mildew: Impact on Trees, Effects of Environmental Factors, and Potential Effects of Climate Change.” *Annals of Forest Science* 71 (6): 633–42. <https://doi.org/10.1007/s13595-012-0252-x>.

```@raw html
</div>
```

```@raw html
<div id="ref-Marcais2009" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Marçais, Benoı̂t, Miloslava Kavkova, and Marie-Laure Desprez-Loustau. 2009. “Phenotypic Variation in the Phenology of Ascospore Production Between European Populations of Oak Powdery Mildew.” *Annals of Forest Science* 66 (8): 814. <https://doi.org/10.1051/forest/2009077>.

```@raw html
</div>
```

```@raw html
<div id="ref-MauchMani2017" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Mauch-Mani, Brigitte, Ivan Baccelli, Estrella Luna, and Victor Flors. 2017. “Defense Priming: An Adaptive Part of Induced Resistance.” *Annual Review of Plant Biology* 68 (1): 485–512. <https://doi.org/10.1146/annurev-arplant-042916-041132>.

```@raw html
</div>
```

```@raw html
<div id="ref-Paparella2015" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Paparella, S., S. S. Araújo, G. Rossi, M. Wijayasinghe, D. Carbonera, and A. Balestrazzi. 2015. “Seed Priming: State of the Art and New Perspectives.” *Plant Cell Reports* 34 (8): 1281–93. <https://doi.org/10.1007/s00299-015-1784-y>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pena2001" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Peña, Leandro, Mar Martı́n-Trillo, José Juárez, José A. Pina, Luis Navarro, and José M. Martı́nez-Zapater. 2001. “Constitutive Expression of Arabidopsis LEAFY or APETALA1 Genes in Citrus Reduces Their Generation Time.” *Nature Biotechnology* 19 (3): 263–67. <https://doi.org/10.1038/85719>.

```@raw html
</div>
```

```@raw html
<div id="ref-Pritchard2022" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Pritchard, Hugh W., Sershen, Fui Ying Tsan, et al. 2022. “Regeneration in Recalcitrant-Seeded Species and Risks from Climate Change.” In *Plant Regeneration from Seeds: A Global Warming Perspective*, edited by Carol C. Baskin and Jerry M. Baskin. Academic Press. <https://doi.org/10.1016/B978-0-12-823731-1.00014-7>.

```@raw html
</div>
```

```@raw html
<div id="ref-Puertolas2024" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Puértolas, Jaime, Pedro Villar-Salvador, Enrique Andivia, et al. 2024. “Die-Hard Seedlings. A Global Meta-Analysis on the Factors Determining the Effectiveness of Drought Hardening on Growth and Survival of Forest Plantations.” *Forest Ecology and Management* 572: 122300. <https://doi.org/10.1016/j.foreco.2024.122300>.

```@raw html
</div>
```

```@raw html
<div id="ref-SanchezLucas2025" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Sanchez-Lucas, Rosa, Jack L. Bosanquet, James Henderson, Marco Catoni, Victoria Pastor, and Estrella Luna. 2025. “Elicitor Specific Mechanisms of Defence Priming in Oak Seedlings Against Powdery Mildew.” *Plant, Cell & Environment* 48 (6): 4455–74. <https://doi.org/10.1111/pce.15419>.

```@raw html
</div>
```

```@raw html
<div id="ref-VanHulten2006" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

van Hulten, Marieke, Maaike Pelser, L. C. van Loon, Corné M. J. Pieterse, and Jurriaan Ton. 2006. “Costs and Benefits of Priming for Defense in Arabidopsis.” *Proceedings of the National Academy of Sciences* 103 (14): 5602–7. <https://doi.org/10.1073/pnas.0510213103>.

```@raw html
</div>
```

```@raw html
<div id="ref-Wilkinson2019" class="csl-entry" style="padding-left: 2em; text-indent: -2em; margin-bottom: 0.75em; overflow-wrap: break-word;">
```

Wilkinson, Samuel W., Melissa H. Magerøy, Ana López Sánchez, et al. 2019. “Surviving in a Hostile World: Plant Strategies to Resist Pests and Diseases.” *Annual Review of Phytopathology* 57: 505–29. <https://doi.org/10.1146/annurev-phyto-082718-095959>.

```@raw html
</div>
```

```@raw html
</div>
```
