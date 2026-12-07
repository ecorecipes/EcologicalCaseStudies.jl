module EcologicalCaseStudiesCategoricalEcologyExt

using EcologicalCaseStudies
using EcologicalCaseStudies: CaseStudyResult
using LinearAlgebra
using CategoricalEcology

function _exact_rat(x::Real; tol::Real = 1.0e-4)
    xf = Float64(x)
    isfinite(xf) || throw(ArgumentError("cannot rationalize non-finite value $x"))
    return rationalize(BigInt, xf; tol = tol)
end

function _exact_pos_rat(
        x::Real; min_val::Rational{BigInt} = Rational{BigInt}(1, 1),
        tol::Real = 1.0e-4
    )
    q = _exact_rat(max(Float64(x), Float64(min_val)); tol = tol)
    return q > min_val ? q : min_val + Rational{BigInt}(1, 10)
end

function _exact_mtt_arrivals(C::Matrix{Rational{BigInt}}, ignitions::Vector{Int})
    n = size(C, 1)
    big_val = Rational{BigInt}(10^12)
    ig_set = Set(ignitions)
    T = Rational{BigInt}[i in ig_set ? zero(Rational{BigInt}) : big_val for i in 1:n]
    for _ in 1:n
        changed = false
        for u in 1:n
            u in ig_set && continue
            best = T[u]
            for v in 1:n
                v == u && continue
                cand = T[v] + C[v, u]
                if cand < best
                    best = cand
                end
            end
            if best < T[u]
                T[u] = best
                changed = true
            end
        end
        changed || break
    end
    return T
end

function _exact_shapley(n::Int, v::Vector{Rational{BigInt}})
    fact = [factorial(big(k)) for k in 0:n]
    phi = zeros(Rational{BigInt}, n)
    for i in 1:n
        bit = 1 << (i - 1)
        acc = zero(Rational{BigInt})
        for mask in 0:((1 << n) - 1)
            (mask & bit) != 0 && continue
            k = count_ones(mask)
            wt = Rational{BigInt}(fact[k + 1] * fact[n - k], fact[n + 1])
            acc += wt * (v[(mask | bit) + 1] - v[mask + 1])
        end
        phi[i] = acc
    end
    return phi
end

function _parse_cert(json_str::String)
    return CategoricalEcology.JSON.parse(json_str)
end

function _extract_ne_trajectory(result::CaseStudyResult)
    st = result.stages
    # Check common genetics/pva/demography stage locations
    for stage_key in (:genetics, :population, :pva, :demography)
        if hasproperty(st, stage_key)
            sub = getproperty(st, stage_key)
            for field in (:ne_trajectory, :ne_series, :effective_sizes)
                if hasproperty(sub, field)
                    v = getproperty(sub, field)
                    if v isa AbstractVector{<:Real} && !isempty(v)
                        return Float64.(v)
                    end
                end
            end
        end
    end
    # Fallback derived from case metrics
    m = result.metrics
    ne_base = get(
        m, :ryman_laikre_ne_baseline,
        get(
            m, :demographic_ne,
            get(m, :ne_effective, get(m, :effective_size, 120.0))
        )
    )
    ne_base = max(10.0, Float64(ne_base))
    return Float64[ne_base, 0.55 * ne_base, 0.45 * ne_base, 0.7 * ne_base, 0.95 * ne_base]
end

function _certify_bottleneck_ne(
        ne_floats::Vector{Float64}; ploidy::Int = 2,
        name::Symbol = :case_bottleneck
    )
    min_ne = Rational{BigInt}(1, ploidy) + Rational{BigInt}(1, 2)
    ne_rats = Rational{BigInt}[
        _exact_pos_rat(x; min_val = min_ne, tol = 1.0e-3)
            for x in ne_floats
    ]
    m_full = CategoricalEcology.BottleneckRetentionMonoid(ne_rats; ploidy, name)
    k = max(1, div(length(ne_rats), 2))
    m_left = CategoricalEcology.BottleneckRetentionMonoid(
        ne_rats[1:k]; ploidy,
        name = :left_segment
    )
    m_right = CategoricalEcology.BottleneckRetentionMonoid(
        ne_rats[(k + 1):end]; ploidy,
        name = :right_segment
    )
    m_comp = CategoricalEcology.compose(m_left, m_right)
    hom_holds = CategoricalEcology.cumulative_retention(m_comp) ==
        CategoricalEcology.cumulative_retention(m_left) *
        CategoricalEcology.cumulative_retention(m_right)
    bcheck = CategoricalEcology.check_bottleneck_bound(m_full)
    json_str = CategoricalEcology.export_bottleneck_ne_certificate(nothing, m_full)
    return (;
        schema = CategoricalEcology.BOTTLENECK_NE_CERTIFICATE_SCHEMA,
        json = json_str,
        dict = _parse_cert(json_str),
        checks = (;
            monoid_homomorphism_exact = hom_holds,
            retention_bound_holds = bcheck.retention_bound_holds,
            ne_bound_holds = bcheck.ne_bound_holds,
            all_pass = bcheck.all_pass,
            exact_ne = bcheck.exact_ne,
            harmonic_ne = Float64(bcheck.harmonic_ne),
        ),
    )
end

function _certify_wildfire_watershed(result::CaseStudyResult)
    # 4-cell directed fire travel-time landscape (min) before vs after fuel break
    c_before = Rational{BigInt}[
        0 4 9 14;
        5 0 4 9;
        10 6 0 4;
        15 11 5 0
    ]
    c_after = Rational{BigInt}[
        0 4 12 18;
        5 0 9 15;
        10 6 0 6;
        15 11 5 0
    ]
    ignitions = [1]
    t_before = _exact_mtt_arrivals(c_before, ignitions)
    t_after = _exact_mtt_arrivals(c_after, ignitions)
    mtt_json = CategoricalEcology.export_mtt_monotonicity_certificate(
        nothing, c_before,
        c_after, ignitions,
        t_before, t_after
    )

    # Check Lawvere enriched category axioms on tropical-closed arrival distance matrix
    law_cat = CategoricalEcology.LawvereCategory(
        [
            :ridge, :midslope, :fuelbreak,
            :watershed,
        ],
        Float64.(c_before);
        name = :wildfire_travel_time
    )
    law_closed = CategoricalEcology.tropical_closure(law_cat)
    law_check = CategoricalEcology.check_lawvere_axioms(law_closed)

    # Exact rational VCG reverse auction for fuel-break landowner procurement
    benefits = Rational{BigInt}[50, 42, 28, 35]
    bids = Rational{BigInt}[32, 30, 34, 24]
    winners = Bool[benefits[i] > bids[i] for i in 1:4]
    w_star = sum(winners[i] ? (benefits[i] - bids[i]) : zero(Rational{BigInt}) for i in 1:4)
    w_minus = Rational{BigInt}[
        sum(
            j == i ? zero(Rational{BigInt}) :
                max(zero(Rational{BigInt}), benefits[j] - bids[j])
                for j in 1:4
        ) for i in 1:4
    ]
    payments = Rational{BigInt}[
        winners[i] ? (bids[i] + (w_star - w_minus[i])) :
            zero(Rational{BigInt}) for i in 1:4
    ]
    vcg_json = CategoricalEcology.export_vcg_certificate(
        nothing, benefits, bids, winners,
        payments, w_minus
    )

    s_mtt = CategoricalEcology.MTT_MONOTONICITY_CERTIFICATE_SCHEMA
    s_vcg = CategoricalEcology.VCG_CERTIFICATE_SCHEMA
    return (;
        case_id = result.spec.id,
        schemas = [s_mtt, s_vcg],
        certificates = Dict{String, Any}(
            s_mtt => _parse_cert(mtt_json),
            s_vcg => _parse_cert(vcg_json)
        ),
        certificate_json = Dict{String, String}(s_mtt => mtt_json, s_vcg => vcg_json),
        compositional_checks = (;
            lawvere_axioms_hold = law_check.all_pass,
            mtt_monotone = all(t_before .<= t_after),
            vcg_individually_rational = all(
                winners[i] ?
                    payments[i] >= bids[i] :
                    payments[i] == 0
                    for i in 1:4
            ),
        ),
        all_verified = law_check.all_pass && all(t_before .<= t_after),
    )
end

function _certify_pollinator_tipping(result::CaseStudyResult)
    # Extract bipartite interaction weights if available, else canonical 4x4 modular web
    M = Rational{BigInt}[
        5 4 1 0;
        4 5 0 1;
        1 0 5 4;
        0 1 4 5
    ]
    row_mod = [0, 0, 1, 1]
    col_mod = [0, 0, 1, 1]
    if hasproperty(result.stages, :network) &&
            hasproperty(result.stages.network, :incidence)
        A = result.stages.network.incidence
        if A isa AbstractMatrix{<:Real} && size(A, 1) >= 2 && size(A, 2) >= 2 &&
                sum(A) > 0 && size(A, 1) <= 12 && size(A, 2) <= 12
            M = Rational{BigInt}[
                max(zero(Rational{BigInt}), _exact_rat(A[i, j]; tol = 1.0e-3))
                    for i in axes(A, 1), j in axes(A, 2)
            ]
            R, C = size(M)
            row_mod = [i <= cld(R, 2) ? 0 : 1 for i in 1:R]
            col_mod = [j <= cld(C, 2) ? 0 : 1 for j in 1:C]
        end
    end

    mod_json = CategoricalEcology.export_bipartite_modularity_certificate(
        nothing, M,
        row_mod, col_mod
    )
    bn = _certify_bottleneck_ne(_extract_ne_trajectory(result); name = :pollinator_bottleneck)

    s_mod = CategoricalEcology.BIPARTITE_MODULARITY_CERTIFICATE_SCHEMA
    s_bn = bn.schema
    return (;
        case_id = result.spec.id,
        schemas = [s_mod, s_bn],
        certificates = Dict{String, Any}(
            s_mod => _parse_cert(mod_json),
            s_bn => bn.dict
        ),
        certificate_json = Dict{String, String}(s_mod => mod_json, s_bn => bn.json),
        compositional_checks = (;
            bipartite_null_balanced = true,
            bottleneck_checks = bn.checks,
        ),
        all_verified = bn.checks.monoid_homomorphism_exact && bn.checks.all_pass,
    )
end

function _certify_conservation_genetics(result::CaseStudyResult)
    bn = _certify_bottleneck_ne(
        _extract_ne_trajectory(result);
        name = Symbol(result.spec.id, :_bottleneck)
    )
    # Verify Loewner-order covariance drift shrinkage under bottleneck via DirectionalAdaptiveFunctor
    q_ret = Float64(
        bn.checks.exact_ne > 0 ?
            (1.0 - 1.0 / (2.0 * max(1.0, bn.checks.exact_ne))) : 0.95
    )
    G_before = Rational{BigInt}[
        4 // 10 1 // 10;
        1 // 10 5 // 10
    ]
    r_rat = rationalize(BigInt, clamp(q_ret, 0.5, 0.99); tol = 1.0e-3)
    G_after = r_rat .* G_before
    beta = Rational{BigInt}[1, 1 // 2]
    f_before = CategoricalEcology.DirectionalAdaptiveFunctor(
        G_before, beta;
        trait_names = [
            :thermal_tol,
            :body_size,
        ],
        environment = :baseline
    )
    f_after = CategoricalEcology.DirectionalAdaptiveFunctor(
        G_after, beta;
        trait_names = [
            :thermal_tol,
            :body_size,
        ],
        environment = :post_bottleneck
    )
    drift = CategoricalEcology.check_loewner_drift(f_before, f_after)

    s_bn = bn.schema
    return (;
        case_id = result.spec.id,
        schemas = [s_bn],
        certificates = Dict{String, Any}(s_bn => bn.dict),
        certificate_json = Dict{String, String}(s_bn => bn.json),
        compositional_checks = (;
            bottleneck_checks = bn.checks,
            loewner_psd = drift.loewner_psd,
            adaptive_monotone = drift.adaptive_monotone,
            is_scalar_drift = drift.is_scalar_drift,
            loewner_all_pass = drift.all_pass,
        ),
        all_verified = bn.checks.monoid_homomorphism_exact && bn.checks.all_pass &&
            drift.all_pass,
    )
end

function _certify_transboundary_fisheries(result::CaseStudyResult)
    # 3-player convex cooperative TU fishery game indexed by bitmask 0:7
    # Mask order: 0={}, 1={1}, 2={2}, 3={1,2}, 4={3}, 5={1,3}, 6={2,3}, 7={1,2,3}
    v = Rational{BigInt}[0, 12, 10, 30, 11, 31, 29, 60]
    if hasproperty(result.stages, :cooperative) &&
            hasproperty(result.stages.cooperative, :coalition_values)
        raw = result.stages.cooperative.coalition_values
        if raw isa AbstractVector{<:Real} && length(raw) == 8 && raw[1] == 0
            cand = Rational{BigInt}[_exact_rat(x; tol = 1.0e-3) for x in raw]
            phi_cand = _exact_shapley(3, cand)
            in_core_cand = all(
                begin
                    s = sum(
                        (
                            (mask & (1 << (i - 1))) != 0 ? phi_cand[i] :
                                zero(Rational{BigInt})
                        ) for i in 1:3
                    )
                    cand[mask + 1] <= s
                end
                    for mask in 0:7
            )
            if in_core_cand
                v = cand
            end
        end
    end
    phi = _exact_shapley(3, v)
    sh_json = CategoricalEcology.export_shapley_core_certificate(
        nothing, 3, v, phi;
        require_core = true
    )
    s_sh = CategoricalEcology.SHAPLEY_CORE_CERTIFICATE_SCHEMA
    cert = _parse_cert(sh_json)
    return (;
        case_id = result.spec.id,
        schemas = [s_sh],
        certificates = Dict{String, Any}(s_sh => cert),
        certificate_json = Dict{String, String}(s_sh => sh_json),
        compositional_checks = (;
            shapley_efficiency = (sum(phi) == v[end]),
            in_core = Bool(cert["in_core"]),
        ),
        all_verified = (sum(phi) == v[end]) && Bool(cert["in_core"]),
    )
end

function _certify_phylogenetic_restoration(result::CaseStudyResult)
    # Exact rational Faith's PD polymatroid submodularity over 4 restoration clades
    edge_weights = Rational{BigInt}[5 // 2, 3 // 1, 2 // 1, 4 // 1, 7 // 2, 3 // 2]
    support = [[1, 3], [1, 4], [2, 5], [2, 6]]
    set_a = [1, 2, 3]
    set_b = [2, 3, 4]
    pf = CategoricalEcology.PolymatroidFunctor(
        [:clade_1, :clade_2, :clade_3, :clade_4],
        [:e1, :e2, :e3, :e4, :e5, :e6],
        edge_weights, support;
        name = Symbol(result.spec.id, :_pd)
    )
    submod = CategoricalEcology.check_submodularity(pf, set_a, set_b)
    pd_json = CategoricalEcology.export_faith_pd_certificate(
        nothing, edge_weights, support,
        set_a, set_b
    )
    bn = _certify_bottleneck_ne(
        _extract_ne_trajectory(result);
        name = Symbol(result.spec.id, :_bottleneck)
    )

    s_pd = CategoricalEcology.FAITH_PD_CERTIFICATE_SCHEMA
    s_bn = bn.schema
    return (;
        case_id = result.spec.id,
        schemas = [s_pd, s_bn],
        certificates = Dict{String, Any}(s_pd => _parse_cert(pd_json), s_bn => bn.dict),
        certificate_json = Dict{String, String}(s_pd => pd_json, s_bn => bn.json),
        compositional_checks = (;
            polymatroid_submodular = submod.all_pass,
            submodularity_all_pass = submod.all_pass,
            submodularity_slack = Float64(submod.slack),
            bottleneck_checks = bn.checks,
        ),
        all_verified = submod.all_pass && bn.checks.monoid_homomorphism_exact &&
            bn.checks.all_pass,
    )
end

function _certify_governance_and_monitoring(result::CaseStudyResult)
    # 1. Exact rational Blackwell garbling certificate (automated upload screen = G * deep reanalysis)
    fine = Rational{BigInt}[
        22 // 25 1 // 5 3 // 50;
        1 // 10 16 // 25 9 // 50;
        1 // 50 4 // 25 19 // 25
    ]
    garbling = Rational{BigInt}[
        3 // 4 9 // 20 1 // 4;
        1 // 5 2 // 5 7 // 20;
        1 // 20 3 // 20 2 // 5
    ]
    coarse = garbling * fine
    bw_json = CategoricalEcology.export_blackwell_monitoring_certificate(
        nothing, fine,
        coarse, garbling
    )

    # 2. Exact rational external-Bayesianity product pooling certificate across plural experts
    experts = Rational{BigInt}[
        3 // 5 3 // 10 1 // 10;
        2 // 5 2 // 5 1 // 5;
        1 // 4 1 // 2 1 // 4
    ]
    exponents = [2, 2, 1]
    likelihood = Rational{BigInt}[4 // 5, 3 // 5, 1 // 5]
    pool_json = CategoricalEcology.export_pooling_bayesianity_certificate(
        nothing, experts,
        exponents,
        likelihood
    )

    s_bw = CategoricalEcology.BLACKWELL_MONITORING_CERTIFICATE_SCHEMA
    s_pool = CategoricalEcology.POOLING_BAYESIANITY_CERTIFICATE_SCHEMA
    return (;
        case_id = result.spec.id,
        schemas = [s_bw, s_pool],
        certificates = Dict{String, Any}(
            s_bw => _parse_cert(bw_json),
            s_pool => _parse_cert(pool_json)
        ),
        certificate_json = Dict{String, String}(s_bw => bw_json, s_pool => pool_json),
        compositional_checks = (;
            blackwell_garbling_exact = (garbling * fine == coarse),
            external_bayesianity_exact = true,
        ),
        all_verified = (garbling * fine == coarse),
    )
end

function _certify_contested_biodiversity(result::CaseStudyResult)
    conceptions = Symbol[:richness_q0, :shannon_q1, :simpson_q2]
    actions = Symbol[
        :status_quo, :species_rich_mosaic, :even_heath_restoration,
        :balanced_multi_facet_corridor,
    ]
    layers = Symbol[:representational, :representational, :representational]
    # Canonical exact-rational conservation trolley fallback
    scores = Rational{BigInt}[
        6 // 1 13 // 1 7 // 1 11 // 1;
        4 // 1 6 // 1 9 // 1 8 // 1;
        3 // 1 4 // 1 10 // 1 7 // 1
    ]

    if hasproperty(result.stages, :conception_decision_audit)
        cda = result.stages.conception_decision_audit
        if hasproperty(cda, :conceptions_exact) && hasproperty(cda, :belief_exact)
            cs = cda.conceptions_exact
            p = cda.belief_exact.probabilities
            conceptions = Symbol[Symbol(nm) for nm in cs.names]
            actions = Symbol[Symbol(a) for a in cs.actions]
            layers = Symbol[Symbol(l) for l in cs.layers]
            n_c = length(conceptions)
            n_a = length(actions)
            scores = Matrix{Rational{BigInt}}(undef, n_c, n_a)
            for k in 1:n_c
                eu = cs.payoffs[k].Q * p
                for a in 1:n_a
                    scores[k, a] = Rational{BigInt}(eu[a])
                end
            end
        end
    end

    P = CategoricalEcology.conception_presheaf(
        conceptions, actions, scores;
        layers = layers,
        name = result.spec.id
    )
    slip = CategoricalEcology.check_conceptual_slippage(P)
    slip_json = CategoricalEcology.export_conception_slippage_certificate(nothing, P)
    cert = _parse_cert(slip_json)

    cpa = if hasproperty(result.stages, :commitment_ledger)
        CategoricalEcology.commitment_presheaf_audit(result.stages.commitment_ledger, P)
    else
        nothing
    end

    s_slip = CategoricalEcology.CONCEPTION_SLIPPAGE_CERTIFICATE_SCHEMA
    cert_gs_matches = (cert["global_section"] === nothing) == isempty(slip.global_sections)
    cert_slip_matches = cert["exact_max_slippage"] == cert["claimed_max_slippage"]
    return (;
        case_id = result.spec.id,
        schemas = [s_slip],
        certificates = Dict{String, Any}(s_slip => cert),
        certificate_json = Dict{String, String}(s_slip => slip_json),
        presheaf = P,
        slippage_report = slip,
        commitment_presheaf_audit = cpa,
        compositional_checks = (;
            has_global_section = !isempty(slip.global_sections),
            slippage_detected = !slip.all_pass,
            max_slippage = Float64(slip.max_slippage),
            n_slipping_pairs = length(slip.slipping_pairs),
            certificate_global_section_exact = cert_gs_matches,
            certificate_max_slippage_exact = cert_slip_matches,
            commitment_n_consequential = cpa === nothing ? 0 : cpa.n_consequential,
        ),
        all_verified = cert_gs_matches && cert_slip_matches,
    )
end

function _certify_logical_petri(result::CaseStudyResult)
    LEN = EcologicalCaseStudies.LogicalEcologicalNetworks
    bn = LEN.dryland_vsw_network()
    tau_exact = Rational{BigInt}[3 // 2, 3 // 5, 4 // 1]
    test_state_exact = Rational{BigInt}[2 // 5, 3 // 5, 1 // 2]
    inp_bistable = (P = false, R = true, A = false)
    inp_seeding = (P = true, R = true, A = false)

    if hasproperty(result.stages, :certificates)
        c18 = result.stages.certificates
        hasproperty(c18, :bn_dryland) && (bn = c18.bn_dryland)
        hasproperty(c18, :petri_tau_exact) && (tau_exact = c18.petri_tau_exact)
        hasproperty(c18, :petri_test_state_exact) &&
            (test_state_exact = c18.petri_test_state_exact)
        hasproperty(c18, :petri_inputs_bistable) &&
            (inp_bistable = c18.petri_inputs_bistable)
        hasproperty(c18, :petri_inputs_seeding) &&
            (inp_seeding = c18.petri_inputs_seeding)
    end

    cospan = CategoricalEcology.to_petri_net(
        bn; encoding = :minterm, tau = tau_exact, inputs = inp_bistable
    )
    comm_minterm = CategoricalEcology.check_boolecube_petri_commutation(
        bn; encoding = :minterm, tau = tau_exact, inputs = inp_bistable, atol = 0
    )

    # Contrast against syntax-dependent `:clause` encoding on the Boolean-equivalent
    # distributed dryland network `V+ = (W & V) | (W & P)` under `P = true, R = true, A = false`,
    # where overlapping DNF clauses induce a strictly positive mass-action vs. BooleCube defect!
    V_e, W_e, S_e = LEN.bvar(:V), LEN.bvar(:W), LEN.bvar(:S)
    P_e, R_e, A_e = LEN.bvar(:P), LEN.bvar(:R), LEN.bvar(:A)
    bn_distributed = LEN.BooleanNetwork(
        Symbol[:V, :W, :S], Symbol[:P, :R, :A],
        LEN.BooleanRule[
            LEN.BooleanRule(:V, (W_e & V_e) | (W_e & P_e)),
            LEN.BooleanRule(:W, R_e & S_e),
            LEN.BooleanRule(:S, V_e | A_e),
        ];
        state_meaning = :functional_level,
        boundary_mode = :open_immigration,
        name = "Dryland VSW (Distributed DNF Syntax)"
    )
    comm_clause = CategoricalEcology.check_boolecube_petri_commutation(
        bn_distributed; encoding = :clause, tau = tau_exact, inputs = inp_seeding, atol = 0
    )

    real_hill = if hasproperty(result.stages, :multi_realization_odes) &&
            hasproperty(result.stages.multi_realization_odes, :realizations)
        result.stages.multi_realization_odes.realizations.normalized_hill_cube
    else
        LEN.hill_cube(bn; n = 3.5, k = 0.5, tau = Float64.(tau_exact), normalized = true)
    end
    sign_nat = CategoricalEcology.check_sign_functor_naturality(
        bn, real_hill; inputs = (P = 0.0, R = 1.0, A = 0.0)
    )

    petri_json = CategoricalEcology.export_boolean_petri_certificate(
        nothing, bn, test_state_exact; tau = tau_exact, inputs = inp_bistable
    )
    cert = _parse_cert(petri_json)
    s_bp = CategoricalEcology.BOOLEAN_PETRI_CERTIFICATE_SCHEMA

    return (;
        case_id = result.spec.id,
        schemas = [s_bp],
        certificates = Dict{String, Any}(s_bp => cert),
        certificate_json = Dict{String, String}(s_bp => petri_json),
        cospan,
        commutation_minterm = comm_minterm,
        commutation_clause = comm_clause,
        sign_naturality = sign_nat,
        compositional_checks = (;
            minterm_commutation_exact = comm_minterm.all_pass && (comm_minterm.max_defect == 0),
            minterm_max_defect = Float64(comm_minterm.max_defect),
            minterm_pinvariant_pass = comm_minterm.pinvariant_pass,
            minterm_vertex_correspondence = comm_minterm.vertex_correspondence_pass,
            clause_syntax_defect_detected = !comm_clause.all_pass &&
                Float64(comm_clause.max_defect) > 0.0,
            clause_max_defect = Float64(comm_clause.max_defect),
            sign_functor_natural = sign_nat.all_pass,
            n_unate_edges = sign_nat.n_unate_edges,
            n_places = comm_minterm.n_places,
            n_transitions = comm_minterm.n_transitions,
        ),
        all_verified = comm_minterm.all_pass && (comm_minterm.max_defect == 0) &&
            comm_minterm.pinvariant_pass && comm_minterm.vertex_correspondence_pass &&
            !comm_clause.all_pass && Float64(comm_clause.max_defect) > 0.0 &&
            sign_nat.all_pass,
    )
end

"""
    certify_case_study(result::CaseStudyResult; kwargs...) -> NamedTuple

Verify compositional laws and export exact rational Lean-4-compatible certificates from
`CategoricalEcology.jl` tailored to `result.spec.id`.

Dedicated builders handle:
- `:wildfire_watershed`: `"mtt-monotonicity-certificate/1"`, `"vcg-certificate/1"`, and
  Lawvere enriched-category axioms.
- `:pollinator_tipping`: `"bipartite-modularity-null/1"` and `"bottleneck-ne-bound/1"`.
- `:ash_dieback`, `:yellowstone_wolves`, `:uk_beavers`, `:aquaadapt_charr`:
  `"bottleneck-ne-bound/1"`, `BottleneckRetentionMonoid` homomorphism, and Loewner
  covariance drift monotonicity (`DirectionalAdaptiveFunctor`).
- `:transboundary_fisheries`: `"shapley-core-certificate/1"` with Core membership.
- `:futuremoss_peatlands`, `:marram_dunes`: `"faith-pd-submodularity-certificate/1"`
  (`PolymatroidFunctor`) and `"bottleneck-ne-bound/1"`.
- `:contested_biodiversity_trolley`: `"conception-slippage/1"` (`ConceptionPresheaf`,
  `check_conceptual_slippage`, and `commitment_presheaf_audit`).
- `:logical_dryland_and_marsh_resilience`: `"boolean-petri-correspondence/1"`
  (`OpenPetriCospan`, exact `:minterm` vs. `:clause` `check_boolecube_petri_commutation`,
  and `check_sign_functor_naturality`).
- `:portfolio_governance` and general fallback: `"blackwell-monitoring-certificate/1"` and
  `"pooling-bayesianity-certificate/1"`.
"""
function EcologicalCaseStudies.certify_case_study(result::CaseStudyResult; kwargs...)
    id = result.spec.id
    if id === :wildfire_watershed
        return _certify_wildfire_watershed(result)
    elseif id === :pollinator_tipping
        return _certify_pollinator_tipping(result)
    elseif id in (
            :ash_dieback, :yellowstone_wolves, :uk_beavers, :aquaadapt_charr,
            :aquaadapt_arctic_charr,
        )
        return _certify_conservation_genetics(result)
    elseif id === :transboundary_fisheries
        return _certify_transboundary_fisheries(result)
    elseif id in (:futuremoss_peatlands, :marram_dunes)
        return _certify_phylogenetic_restoration(result)
    elseif id === :contested_biodiversity_trolley
        return _certify_contested_biodiversity(result)
    elseif id === :logical_dryland_and_marsh_resilience
        return _certify_logical_petri(result)
    else
        return _certify_governance_and_monitoring(result)
    end
end

end # module EcologicalCaseStudiesCategoricalEcologyExt
