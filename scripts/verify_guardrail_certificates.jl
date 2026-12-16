#!/usr/bin/env julia
# ============================================================================
# Verify exact rational Lean 4.30 certificates across all 30 case studies in
# EcologicalCaseStudies.jl (19 published + 11 exploratory ARIA):
#   1. All 30 / 30 "guardrail-certificate/1" witnesses + tamper negative control
#   2. Flagship Case 16 "voi-certificate/1" witness + tamper negative control
#   3. Flagship Case 16 "robust-voi-certificate/1" witness + tamper negative control
#   4. Flagship Case 17 "conception-robustness/1" witnesses (:contested_post_info
#      and :unanimous) + tamper negative control
#   5. Optional Flagship Case 17 "conception-slippage/1" witness + tamper negative
#      control when CategoricalEcology is available in the active environment
#   6. Optional Flagship Case 18 "boolean-petri-correspondence/1" witness + tamper
#      negative control when CategoricalEcology is available in the active environment
#
# Usage:
#   julia +1.13 --project=. scripts/verify_guardrail_certificates.jl \
#       [--proofs-dir ../DecisionAnalysis.jl/proofs] \
#       [--cat-proofs-dir ../CategoricalEcology.jl/proofs] [--out-dir path]
# ============================================================================

using EcologicalCaseStudies

const CASE_RUNNERS = Pair{Symbol, Function}[
    :wildfire_watershed => run_wildfire_watershed,
    :wildlife_disease_shield => run_wildlife_disease_shield,
    :transboundary_fisheries => run_transboundary_fisheries,
    :pollinator_tipping => run_pollinator_tipping,
    :ash_dieback => run_ash_dieback,
    :bumblebee_microbiome => run_bumblebee_microbiome,
    :octopus_blue_crab => run_octopus_blue_crab,
    :yellowstone_wolves => run_yellowstone_wolves,
    :uk_beavers => run_uk_beavers,
    :oak_woodlands => run_oak_woodlands,
    :futuremoss_peatlands => run_futuremoss_peatlands,
    :marram_dunes => run_marram_dunes,
    :aquaadapt_charr => run_aquaadapt_charr,
    :portfolio_governance => run_portfolio_governance,
    :resilience_side_effects => run_resilience_side_effects,
    :causal_meta_voi_synthesis => run_causal_meta_voi_synthesis,
    :contested_biodiversity_trolley => run_contested_biodiversity_trolley,
    :logical_dryland_and_marsh_resilience => run_logical_dryland_and_marsh_resilience,
    :srs_corridor_colonization_credits => run_srs_corridor_colonization_credits,
    :palau_coral_heat_tolerance => run_palau_coral_heat_tolerance,
    :mexico_pes_targeting => run_mexico_pes_targeting,
    :elwha_riparian_dam_removal => run_elwha_riparian_dam_removal,
    :pygmy_possum_genetic_rescue => run_pygmy_possum_genetic_rescue,
    :palmyra_eradication_plant_release => run_palmyra_eradication_plant_release,
    :bef_china_host_parasitoid => run_bef_china_host_parasitoid,
    :virginia_eelgrass_service_recovery => run_virginia_eelgrass_service_recovery,
    :wns_probiotic_field_trial => run_wns_probiotic_field_trial,
    :mallard_adaptive_harvest_learning => run_mallard_adaptive_harvest_learning,
    :restoration_mean_variability => run_restoration_mean_variability,
    :puget_sound_qualitative_watershed => run_puget_sound_qualitative_watershed,
]

function _parse_cli(args::Vector{String})
    repo_root = abspath(joinpath(@__DIR__, ".."))
    default_proofs = get(
        ENV, "DECISIONANALYSIS_PROOFS_DIR",
        abspath(joinpath(repo_root, "..", "DecisionAnalysis.jl", "proofs"))
    )
    default_cat_proofs = get(
        ENV, "CATEGORICALECOLOGY_PROOFS_DIR",
        abspath(joinpath(repo_root, "..", "CategoricalEcology.jl", "proofs"))
    )
    proofs_dir = default_proofs
    cat_proofs_dir = default_cat_proofs
    out_dir = nothing
    seed = 2026
    i = 1
    while i <= length(args)
        arg = args[i]
        if arg == "--proofs-dir" && i < length(args)
            proofs_dir = abspath(args[i + 1])
            i += 2
        elseif arg == "--cat-proofs-dir" && i < length(args)
            cat_proofs_dir = abspath(args[i + 1])
            i += 2
        elseif arg == "--out-dir" && i < length(args)
            out_dir = abspath(args[i + 1])
            i += 2
        elseif arg == "--seed" && i < length(args)
            seed = parse(Int, args[i + 1])
            i += 2
        else
            error("Unknown argument: $arg")
        end
    end
    return (; proofs_dir, cat_proofs_dir, out_dir, seed)
end

function _run_lean_checker(proofs_dir::String, cert_path::String)
    bin = joinpath(proofs_dir, ".lake", "build", "bin", "check_certificate")
    cmd = isfile(bin) ? `$bin $cert_path` :
        Cmd(`lake exe check_certificate $cert_path`; dir = proofs_dir)
    out = Pipe()
    err = Pipe()
    proc = run(pipeline(ignorestatus(cmd); stdout = out, stderr = err))
    close(out.in)
    close(err.in)
    stdout_str = read(out, String)
    stderr_str = read(err, String)
    return (; exitcode = proc.exitcode, stdout = stdout_str, stderr = stderr_str)
end

function _extract_field_rat(txt::String, field::String)
    m = match(Regex(field * ":\\s*([^\\r\\n]+)"), txt)
    return m === nothing ? "?" : strip(m.captures[1])
end

function _check_tamper_rejected(
        proofs_dir::String, src_path::String, work_dir::String,
        tamper_name::String, pattern::Regex, replacement::String
    )
    tamper_path = joinpath(work_dir, tamper_name)
    raw_json = read(src_path, String)
    tampered_json = replace(raw_json, pattern => replacement; count = 1)
    tampered_json != raw_json ||
        error("Failed to mutate witness for tamper negative control ($tamper_name).")
    write(tamper_path, tampered_json)
    tamper_chk = _run_lean_checker(proofs_dir, tamper_path)
    rejected = tamper_chk.exitcode == 1 && occursin("accepted: no", tamper_chk.stdout)
    rm(tamper_path; force = true)
    return rejected
end

function _verify_all(proofs_dir::String, cat_proofs_dir::String, work_dir::String, seed::Int)
    isdir(proofs_dir) || error(
        "Lean proofs directory not found: $proofs_dir. " *
            "Pass --proofs-dir <path/to/DecisionAnalysis.jl/proofs>."
    )
    mkpath(work_dir)
    n_pass = 0
    n_total = length(CASE_RUNNERS)

    println("Verifying $n_total EcologicalCaseStudies guardrail certificates against Lean 4.30:")
    println("  proofs_dir = $proofs_dir")
    println("  seed       = $seed")
    println("-"^110)
    println(
        rpad("#", 4),
        rpad("Case ID", 38),
        rpad("Divergence", 21),
        rpad("Shadow (M/P)", 19),
        rpad("Lean 4.30", 11),
        "Exact Rational Mixed Shadow Cost"
    )
    println("-"^110)

    last_cert_path = ""
    case16_res = nothing
    case17_res = nothing
    case18_res = nothing
    for (idx, (cid, runner)) in enumerate(CASE_RUNNERS)
        res = runner(; seed = seed)
        cid === :causal_meta_voi_synthesis && (case16_res = res)
        cid === :contested_biodiversity_trolley && (case17_res = res)
        cid === :logical_dryland_and_marsh_resilience && (case18_res = res)
        aud = res.stages.resilience_audit
        fname = lpad(idx, 2, '0') * "_" * string(cid) * "_guardrail.json"
        cert_path = joinpath(work_dir, fname)
        export_resilience_guardrail_certificate(cert_path, aud)
        last_cert_path = cert_path

        chk = _run_lean_checker(proofs_dir, cert_path)
        accepted = chk.exitcode == 0 &&
            occursin("accepted: yes", chk.stdout) &&
            occursin("Certificate.RawGuardrail.accepts_sound: applies", chk.stdout)
        val_str = _extract_field_rat(chk.stdout, "shadow_cost_mixed")
        if accepted
            n_pass += 1
        end
        sc_str = string(
            round(aud.shadow_cost_mixed; digits = 3),
            " / ",
            round(aud.shadow_cost_pure; digits = 3)
        )
        println(
            rpad(lpad(idx, 2, '0'), 4),
            rpad(string(cid), 38),
            rpad(string(aud.divergence_class), 21),
            rpad(sc_str, 19),
            rpad(accepted ? "PASS" : "FAIL", 11),
            length(val_str) > 34 ? first(val_str, 31) * "..." : val_str
        )
        if !accepted
            println("  [ERROR] Checker stdout:\n", chk.stdout)
            isempty(chk.stderr) || println("  [ERROR] Checker stderr:\n", chk.stderr)
        end
    end

    println("-"^110)

    # Guardrail soundness negative control
    tamper_grd_rejected = _check_tamper_rejected(
        proofs_dir, last_cert_path, work_dir, "tampered_guardrail.json",
        r"\"dual_y0\"\s*:\s*\"[^\"]+\"", "\"dual_y0\": \"999999/1\""
    )

    println(
        "Guardrail summary: ", n_pass, " / ", n_total,
        " accepted by Lean 4.30 (Certificate.RawGuardrail.accepts_sound); ",
        "tamper control: ", tamper_grd_rejected ? "REJECTED (PASS)" : "ACCEPTED (FAIL)"
    )

    # Case 16 live "voi-certificate/1" & "robust-voi-certificate/1" verification
    case16_res === nothing && error("Case 16 result missing for VOI certificate verification.")
    certs = case16_res.stages.certificates

    voi_path = joinpath(work_dir, "16_causal_meta_voi_synthesis_voi.json")
    export_case_voi_certificate(
        voi_path, certs.voi_problem_exact;
        partition = certs.voi_partition,
        experiment = certs.voi_experiment_exact,
        joint_experiments = certs.voi_joint_experiments_exact
    )
    voi_chk = _run_lean_checker(proofs_dir, voi_path)
    voi_ok = voi_chk.exitcode == 0 &&
        occursin("accepted: yes", voi_chk.stdout) &&
        occursin("Certificate.RawVOI.accepts_sound: applies", voi_chk.stdout)
    voi_tamper_rejected = _check_tamper_rejected(
        proofs_dir, voi_path, work_dir, "tampered_voi.json",
        r"\"evpi\"\s*:\s*\"[^\"]+\"", "\"evpi\": \"999999/1\""
    )
    if !voi_ok
        println("  [ERROR] VOI checker stdout:\n", voi_chk.stdout)
        isempty(voi_chk.stderr) || println("  [ERROR] VOI checker stderr:\n", voi_chk.stderr)
    end

    rvoi_path = joinpath(work_dir, "16_causal_meta_voi_synthesis_robust_voi.json")
    export_case_robust_voi_certificate(rvoi_path, certs.robust_voi_problem_exact)
    rvoi_chk = _run_lean_checker(proofs_dir, rvoi_path)
    rvoi_ok = rvoi_chk.exitcode == 0 &&
        occursin("accepted: yes", rvoi_chk.stdout) &&
        occursin("Certificate.RawRobustVOI.accepts_sound: applies", rvoi_chk.stdout)
    rvoi_tamper_rejected = _check_tamper_rejected(
        proofs_dir, rvoi_path, work_dir, "tampered_robust_voi.json",
        r"\"upper\"\s*:\s*\"[^\"]+\"", "\"upper\": \"0/1\""
    )
    if !rvoi_ok
        println("  [ERROR] Robust-VOI checker stdout:\n", rvoi_chk.stdout)
        isempty(rvoi_chk.stderr) || println("  [ERROR] Robust-VOI checker stderr:\n", rvoi_chk.stderr)
    end

    println(
        "VOI certificate (Case 16): ", voi_ok ? "PASS" : "FAIL",
        " (evpi=", _extract_field_rat(voi_chk.stdout, "evpi"),
        ", Certificate.RawVOI.accepts_sound); tamper control: ",
        voi_tamper_rejected ? "REJECTED (PASS)" : "ACCEPTED (FAIL)"
    )
    println(
        "Robust-VOI certificate (Case 16): ", rvoi_ok ? "PASS" : "FAIL",
        " (envelope=", _extract_field_rat(rvoi_chk.stdout, "envelope"),
        ", Certificate.RawRobustVOI.accepts_sound); tamper control: ",
        rvoi_tamper_rejected ? "REJECTED (PASS)" : "ACCEPTED (FAIL)"
    )

    # Case 17 live "conception-robustness/1" verification (both :contested_post_info and :unanimous)
    case17_res === nothing &&
        error("Case 17 result missing for conception-robustness certificate verification.")
    c17 = case17_res.stages.certificates

    cr_cont_path = joinpath(work_dir, "17_contested_biodiversity_trolley_conception_contested.json")
    export_case_conception_certificate(
        cr_cont_path, c17.conception_set_exact, c17.conception_belief_exact;
        mode = :contested_post_info
    )
    cr_cont_chk = _run_lean_checker(proofs_dir, cr_cont_path)
    cr_cont_ok = cr_cont_chk.exitcode == 0 &&
        occursin("accepted: yes", cr_cont_chk.stdout) &&
        occursin("Certificate.RawConceptionRobustness.accepts_sound: applies", cr_cont_chk.stdout)
    cr_cont_tamper_rejected = _check_tamper_rejected(
        proofs_dir, cr_cont_path, work_dir, "tampered_conception_contested.json",
        r"\"consensus_upper_bound\"\s*:\s*\"[^\"]+\"", "\"consensus_upper_bound\": \"1/1\""
    )
    if !cr_cont_ok
        println("  [ERROR] Conception-robustness (contested) checker stdout:\n", cr_cont_chk.stdout)
        isempty(cr_cont_chk.stderr) ||
            println("  [ERROR] Conception-robustness checker stderr:\n", cr_cont_chk.stderr)
    end

    cr_unan_path = joinpath(work_dir, "17_contested_biodiversity_trolley_conception_unanimous.json")
    export_case_conception_certificate(
        cr_unan_path, c17.conception_set_unanimous_exact, c17.conception_belief_exact;
        mode = :unanimous
    )
    cr_unan_chk = _run_lean_checker(proofs_dir, cr_unan_path)
    cr_unan_ok = cr_unan_chk.exitcode == 0 &&
        occursin("accepted: yes", cr_unan_chk.stdout) &&
        occursin("Certificate.RawConceptionRobustness.accepts_sound: applies", cr_unan_chk.stdout)
    cr_unan_tamper_rejected = _check_tamper_rejected(
        proofs_dir, cr_unan_path, work_dir, "tampered_conception_unanimous.json",
        r"\"unanimous_action\"\s*:\s*\d+", "\"unanimous_action\": 0"
    )
    if !cr_unan_ok
        println("  [ERROR] Conception-robustness (unanimous) checker stdout:\n", cr_unan_chk.stdout)
        isempty(cr_unan_chk.stderr) ||
            println("  [ERROR] Conception-robustness checker stderr:\n", cr_unan_chk.stderr)
    end

    println(
        "Conception-robustness (Case 17, contested_post_info): ", cr_cont_ok ? "PASS" : "FAIL",
        " (Certificate.RawConceptionRobustness.accepts_sound); tamper control: ",
        cr_cont_tamper_rejected ? "REJECTED (PASS)" : "ACCEPTED (FAIL)"
    )
    println(
        "Conception-robustness (Case 17, unanimous): ", cr_unan_ok ? "PASS" : "FAIL",
        " (Certificate.RawConceptionRobustness.accepts_sound); tamper control: ",
        cr_unan_tamper_rejected ? "REJECTED (PASS)" : "ACCEPTED (FAIL)"
    )

    # Optional Case 17 "conception-slippage/1" & Case 18 "boolean-petri-correspondence/1"
    # verification when CategoricalEcology is available in the active environment
    slip_ok = true
    slip_tamper_rejected = true
    bp_ok = true
    bp_tamper_rejected = true
    cat_ext = Base.get_extension(EcologicalCaseStudies, :EcologicalCaseStudiesCategoricalEcologyExt)
    if cat_ext === nothing && Base.find_package("CategoricalEcology") !== nothing
        @eval Main using CategoricalEcology
        cat_ext = Base.get_extension(
            EcologicalCaseStudies, :EcologicalCaseStudiesCategoricalEcologyExt
        )
    end
    if cat_ext !== nothing && isdir(cat_proofs_dir)
        cert17 = Base.invokelatest(certify_case_study, case17_res)
        slip_schema = first(cert17.schemas)
        slip_path = joinpath(work_dir, "17_contested_biodiversity_trolley_slippage.json")
        write(slip_path, cert17.certificate_json[slip_schema])
        slip_chk = _run_lean_checker(cat_proofs_dir, slip_path)
        slip_ok = slip_chk.exitcode == 0 && occursin("accepted: yes", slip_chk.stdout)
        slip_tamper_rejected = _check_tamper_rejected(
            cat_proofs_dir, slip_path, work_dir, "tampered_conception_slippage.json",
            r"\"claimed_max_slippage\"\s*:\s*\"[^\"]+\"", "\"claimed_max_slippage\": \"0/1\""
        )
        if !slip_ok
            println("  [ERROR] Conception-slippage checker stdout:\n", slip_chk.stdout)
            isempty(slip_chk.stderr) ||
                println("  [ERROR] Conception-slippage checker stderr:\n", slip_chk.stderr)
        end
        println(
            "Conception-slippage (Case 17, CategoricalEcology Lean 4.30): ",
            slip_ok ? "PASS" : "FAIL",
            "; tamper control: ",
            slip_tamper_rejected ? "REJECTED (PASS)" : "ACCEPTED (FAIL)"
        )

        case18_res === nothing &&
            error("Case 18 result missing for boolean-petri-correspondence certificate verification.")
        cert18 = Base.invokelatest(certify_case_study, case18_res)
        bp_schema = first(cert18.schemas)
        bp_path = joinpath(work_dir, "18_logical_dryland_and_marsh_resilience_boolean_petri.json")
        write(bp_path, cert18.certificate_json[bp_schema])
        bp_chk = _run_lean_checker(cat_proofs_dir, bp_path)
        bp_ok = bp_chk.exitcode == 0 && occursin("accepted: yes", bp_chk.stdout)
        bp_tamper_rejected = _check_tamper_rejected(
            cat_proofs_dir, bp_path, work_dir, "tampered_boolean_petri.json",
            r"\"petri_rhs\"\s*:\s*\[\s*\"[^\"]+\"", "\"petri_rhs\": [\"999/1\""
        )
        if !bp_ok
            println("  [ERROR] Boolean-Petri checker stdout:\n", bp_chk.stdout)
            isempty(bp_chk.stderr) ||
                println("  [ERROR] Boolean-Petri checker stderr:\n", bp_chk.stderr)
        end
        println(
            "Boolean-Petri correspondence (Case 18, CategoricalEcology Lean 4.30): ",
            bp_ok ? "PASS" : "FAIL",
            "; tamper control: ",
            bp_tamper_rejected ? "REJECTED (PASS)" : "ACCEPTED (FAIL)"
        )
    end

    return n_pass == n_total && tamper_grd_rejected &&
        voi_ok && voi_tamper_rejected &&
        rvoi_ok && rvoi_tamper_rejected &&
        cr_cont_ok && cr_cont_tamper_rejected &&
        cr_unan_ok && cr_unan_tamper_rejected &&
        slip_ok && slip_tamper_rejected &&
        bp_ok && bp_tamper_rejected
end

function main()
    opts = _parse_cli(ARGS)
    ok = if opts.out_dir === nothing
        mktempdir() do tmp
            _verify_all(opts.proofs_dir, opts.cat_proofs_dir, tmp, opts.seed)
        end
    else
        _verify_all(opts.proofs_dir, opts.cat_proofs_dir, opts.out_dir, opts.seed)
    end
    ok || exit(1)
    return nothing
end

main()
