#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
PYTHON_STDLIB="${PYTHON_STDLIB:-python3}"
PYTHON_SYMPY="${PYTHON:-python3}"

printf "%-36s  %-10s  %-8s  %s\n" "Module" "Mode" "Status" "Elapsed"
printf "%-36s  %-10s  %-8s  %s\n" "------------------------------------" "----------" "--------" "-------"

failures=0
total=0

run_check() {
    local label="$1"
    local mode="$2"
    local dir="$3"
    local script="$4"
    shift 4
    total=$((total + 1))

    local t0 t1 elapsed status errlog
    errlog=$(mktemp)
    t0=$(date +%s)
    if (
        cd "$ROOT/$dir"
        if [[ "$mode" == "stdlib" ]]; then
            "$PYTHON_STDLIB" -I -S "$script" "$@" >/dev/null 2>"$errlog"
        else
            "$PYTHON_SYMPY" -B "$script" "$@" >/dev/null 2>"$errlog"
        fi
    ); then
        status="PASS"
    else
        status="FAIL"
        failures=$((failures + 1))
        cat "$errlog" >&2
    fi
    rm -f "$errlog"
    t1=$(date +%s)
    elapsed="$((t1 - t0))s"
    printf "%-36s  %-10s  %-8s  %s\n" "$label" "$mode" "$status" "$elapsed"
}

# 6 Core Pillars
run_check "01-kerr-spin2-bstar"              "sympy"  "pillars/01-kerr-spin2-bstar/verification" "seed/verify_kerr.py"
run_check "02-penrose-charged-multi-horizon" "sympy"  "pillars/02-penrose-charged-multi-horizon" "verify_penrose.py"
run_check "03-scc-rnds-qnm"                  "stdlib" "pillars/03-scc-rnds-qnm"                  "verify.py"
run_check "04-wcc-sorce-wald-kerr-newman"    "sympy"  "pillars/04-wcc-sorce-wald-kerr-newman"    "verify_wcc.py"
run_check "05-nohair-sds-quadrupole-qnm"     "stdlib" "pillars/05-nohair-sds-quadrupole-qnm"     "verify_nohair.py"
run_check "06-bartnik-dipole-mass"           "numpy"  "pillars/06-bartnik-dipole-mass"           "verify_bartnik.py"

# 9 Cross-Theorem Fusions
run_check "07-charged-bartnik-dipole"        "stdlib" "fusions/07-charged-bartnik-dipole"        "verify_charged_bartnik.py"
run_check "08-myers-perry-5d-wcc"            "stdlib" "fusions/08-myers-perry-5d-wcc"            "verify_wcc_higher.py"
run_check "09-kerr-de-sitter-dipole-qnm"     "stdlib" "fusions/09-kerr-de-sitter-dipole-qnm"     "verify_kerr_ds.py"
run_check "10-knds-scc-dipole-crossing"      "stdlib" "fusions/10-knds-scc-dipole-crossing"      "verify_knds_scc.py"
run_check "11-5d-charged-bartnik"            "stdlib" "fusions/11-5d-charged-bartnik"            "verify_5d_charged_bartnik.py"
run_check "12-nd-charged-penrose"            "stdlib" "fusions/12-nd-charged-penrose"            "verify_nd_charged_penrose.py"
run_check "13-rnds-spin-hierarchy"           "stdlib" "fusions/13-rnds-spin-hierarchy"           "verify_gr12_spin_qnm.py"
run_check "14-kds-spin-hierarchy"            "stdlib" "fusions/14-kds-spin-hierarchy"            "verify_gr14_kds_spin.py"
run_check "15-rnds-em-grav-scc"              "stdlib" "fusions/15-rnds-electromagnetic-gravitational-scc" "verify_gr15_rnds_phi.py"

printf "\nSummary: %d/%d verifiers passed.\n" "$((total - failures))" "$total"
if (( failures > 0 )); then
    exit 1
fi
