#!/usr/bin/env julia
# ============================================================================
# Verify exact rational Lean 4.30 certificates across all 16 case studies in
# EcologicalCaseStudies.jl:
#   1. All 16 / 16 "guardrail-certificate/1" witnesses + tamper negative control
#   2. Flagship Case 16 "voi-certificate/1" witness + tamper negative control
#   3. Flagship Case 16 "robust-voi-certificate/1" witness + tamper negative control
#
# Usage:
#   julia +1.13 --project=. scripts/verify_guardrail_certificates.jl \
#       [--proofs-dir ../DecisionAnalysis.jl/proofs] [--out-dir path]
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
]

function _parse_cli(args::Vector{String})
    repo_root = abspath(joinpath(@__DIR__, ".."))
    default_proofs = get(
        ENV, "DECISIONANALYSIS_PROOFS_DIR",
        abspath(joinpath(repo_root, "..", "DecisionAnalysis.jl", "proofs"))
    )
    proofs_dir = default_proofs
    out_dir = nothing
    seed = 2026
    i = 1
    while i <= length(args)
        arg = args[i]
        if arg == "--proofs-dir" && i < length(args)
            proofs_dir = abspath(args[i + 1])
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
    return (; proofs_dir, out_dir, seed)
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

function _verify_all(proofs_dir::String, work_dir::String, seed::Int)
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
    println("-"^104)
    println(
        rpad("#", 4),
        rpad("Case ID", 28),
        rpad("Divergence", 21),
        rpad("Shadow (M/P)", 19),
        rpad("Lean 4.30", 11),
        "Exact Rational Mixed Shadow Cost"
    )
    println("-"^104)

    last_cert_path = ""
    case16_res = nothing
    for (idx, (cid, runner)) in enumerate(CASE_RUNNERS)
        res = runner(; seed = seed)
        cid === :causal_meta_voi_synthesis && (case16_res = res)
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
            rpad(string(cid), 28),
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

    println("-"^104)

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

    return n_pass == n_total && tamper_grd_rejected &&
        voi_ok && voi_tamper_rejected &&
        rvoi_ok && rvoi_tamper_rejected
end

function main()
    opts = _parse_cli(ARGS)
    ok = if opts.out_dir === nothing
        mktempdir() do tmp
            _verify_all(opts.proofs_dir, tmp, opts.seed)
        end
    else
        _verify_all(opts.proofs_dir, opts.out_dir, opts.seed)
    end
    ok || exit(1)
    return nothing
end

main()
