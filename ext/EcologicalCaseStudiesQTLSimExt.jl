module EcologicalCaseStudiesQTLSimExt

using EcologicalCaseStudies
using EcologicalCaseStudies: CaseStudyResult
using QTLSim
using PopulationViability
using Random
using Statistics

function _extract_opt(src, key::Symbol, default)
    src === nothing && return default
    if src isa CaseStudyResult
        if hasproperty(src.stages, :scenario)
            v = _extract_opt(src.stages.scenario, key, nothing)
            v !== nothing && return v
        end
        return get(src.metrics, key, default)
    elseif src isa AbstractDict
        return get(src, key, default)
    elseif hasproperty(src, key)
        return getproperty(src, key)
    end
    return default
end

function _extract_demography(src)
    if src isa CaseStudyResult && hasproperty(src.stages, :pva)
        pva = src.stages.pva
        for field in (:demography_squeeze, :demography, :demography_rescued, :model)
            if hasproperty(pva, field)
                m = getproperty(pva, field)
                m isa PopulationViability.StochasticPVAModel && return m
            end
        end
    end
    # Clean 3-stage conservation-genetics PVA fallback (juvenile, subadult, adult)
    U = Float64[0.25 0.0 0.0;
                0.42 0.45 0.0;
                0.0 0.35 0.78]
    F = Float64[0.0 0.25 1.15;
                0.0 0.0 0.0;
                0.0 0.0 0.0]
    return PopulationViability.StochasticPVAModel(U, F;
                                                  stage_names=[:juvenile, :subadult,
                                                               :adult],
                                                  density_dependence=:beverton_holt,
                                                  carrying_capacity=200.0,
                                                  env_sd_survival=0.10,
                                                  env_sd_fecundity=0.15)
end

"""
    couple_qtlsim_genetics(scenario=nothing; kwargs...) -> NamedTuple

Couple live diploid individual-based quantitative genetics from `QTLSim.jl` (GPLv3+) into
conservation-genetics case studies (Cases 04, 05, 08, 12, or 13).

Executes four coupled quantitative-genetic workflows:
1. Live diploid multi-locus [`QTLSim.World`](@ref) simulation under a moving optimum.
2. RR-BLUP genomic prediction via [`QTLSim.fit_genomic_model`](@ref),
   [`QTLSim.predict_gebv`](@ref), and [`QTLSim.prediction_accuracy`](@ref).
3. Optimal Hungarian minimum-kinship captive broodstock pairing via
   [`QTLSim.kinship_matrix`](@ref) and [`QTLSim.minimum_kinship_pairing`](@ref).
4. Live coupled `QTLSim` + `PopulationViability` eco-evolutionary genetic rescue via
   [`QTLSim.qtsim_genetic_coupling`](@ref) and [`QTLSim.coupled_genetic_rescue`](@ref).
"""
function EcologicalCaseStudies.couple_qtlsim_genetics(scenario=nothing;
                                                      heritability::Union{Nothing,Real}=nothing,
                                                      pop_size::Integer=60,
                                                      n_qtl::Integer=20,
                                                      n_generations::Integer=12,
                                                      outbreeding_penalty::Union{Nothing,
                                                                                 Real}=nothing,
                                                      pva_horizon::Integer=18,
                                                      pva_reps::Integer=20,
                                                      pulse_size::Integer=6,
                                                      seed::Integer=2026)
    h2 = heritability === nothing ?
         Float64(_extract_opt(scenario, :h2_wild,
                              _extract_opt(scenario, :heritability, 0.30))) :
         Float64(heritability)
    h2 = clamp(h2, 0.05, 0.85)
    outb = outbreeding_penalty === nothing ?
           Float64(_extract_opt(scenario, :f2_outbreeding_cost, 0.10)) :
           Float64(outbreeding_penalty)
    outb = clamp(outb, 0.0, 0.80)

    n_pop = max(12, Int(pop_size))
    n_loci = max(4, Int(n_qtl))
    n_gen = max(2, Int(n_generations))

    rng = Random.Xoshiro(seed)

    # 1. Live diploid multi-locus World simulation with moving optimum
    p = QTLSim.Params(;
                      NoGenerations=n_gen,
                      PopSize=n_pop,
                      NoQTL=n_loci,
                      Ploidy=2,
                      PhenotypeVar=1.0,
                      Heritability=h2,
                      MutationRatePerGamete=0.002,
                      MoveType=:continuous,
                      MoveFitnessSDGen=max(2, div(n_gen, 2)),
                      MoveFitnessSD=0.05,
                      Seed=Int(seed))
    w = QTLSim.World(p)
    QTLSim.init_env!(w, rng)
    QTLSim.develop!(w)
    init_mean_g = mean(@view w.genotype[1:w.N])
    for _ in 1:n_gen
        QTLSim.generation!(w, rng)
        w.extinct && break
    end
    final_mean_g = w.extinct ? NaN : mean(@view w.genotype[1:w.N])

    # 2. RR-BLUP Genomic Prediction (GEBV)
    gmodel = QTLSim.fit_genomic_model(w; heritability=h2)
    gebv = QTLSim.predict_gebv(gmodel, w)
    tbv = collect(@view w.genotype[1:w.N])
    pred_acc = Float64(QTLSim.prediction_accuracy(gebv, tbv))

    # 3. Minimum-kinship captive broodstock pairing (exact Hungarian bipartite matching)
    K_mat = QTLSim.kinship_matrix(w; method=:blocks)
    sexes = Symbol[isodd(i) ? :F : :M for i in 1:w.N]
    mk_pairing = QTLSim.minimum_kinship_pairing(K_mat; sexes=sexes, algorithm=:optimal)

    # 4. Coupled QTLSim + PopulationViability genetic rescue
    demog = _extract_demography(scenario)
    S = size(demog.U, 1)
    n0_total = 65.0
    n0_vec = n0_total .* PopulationViability.stable_stage_distribution(demog)

    p_pva = QTLSim.Params(;
                          NoGenerations=Int(pva_horizon),
                          PopSize=48,
                          NoQTL=12,
                          Ploidy=2,
                          PhenotypeVar=1.0,
                          Heritability=h2,
                          MutationRatePerGamete=0.002,
                          Seed=Int(seed) + 1)
    coupling = QTLSim.qtsim_genetic_coupling(p_pva;
                                             initial_lethal_equivalents=3.14,
                                             mating=:minimum_kinship,
                                             couple_trait_fitness=true,
                                             couple_deleterious_load=true,
                                             max_genetic_pop=80)
    rescue_res = QTLSim.coupled_genetic_rescue(demog, coupling;
                                               n0=n0_vec,
                                               horizon=Int(pva_horizon),
                                               n_reps=max(4, Int(pva_reps)),
                                               quasi_extinction_threshold=5.0,
                                               pulse_size=Float64(pulse_size),
                                               migrant_times=[4, 10],
                                               migrant_stage=S,
                                               outbreeding_penalty=outb,
                                               rng=Random.Xoshiro(Int(seed) + 7))

    return (;
            params=p,
            initial_mean_breeding_value=init_mean_g,
            final_mean_breeding_value=final_mean_g,
            genomic_model=gmodel,
            genomic_prediction_accuracy=pred_acc,
            kinship_matrix=K_mat,
            minimum_kinship_pairing=mk_pairing,
            mean_pair_kinship=mk_pairing.mean_pair_kinship,
            random_expected_kinship=mk_pairing.random_expected_kinship,
            inbreeding_avoidance=mk_pairing.inbreeding_avoidance,
            n_selected_pairs=length(mk_pairing.pairs),
            genetic_coupling=coupling,
            coupled_rescue=rescue_res,
            baseline_extinction_prob=rescue_res.baseline_extinction_prob,
            rescued_extinction_prob=rescue_res.rescued_extinction_prob,
            inbreeding_reduction=rescue_res.inbreeding_reduction)
end

end # module EcologicalCaseStudiesQTLSimExt
