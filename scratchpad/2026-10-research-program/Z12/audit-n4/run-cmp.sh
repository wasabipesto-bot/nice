#!/bin/bash
# N4 audit, phase 2 (auditor's own): second-kernel replay of the N4 roots, in the manner of
# Z12/audit-lean/run-cmp.sh. Tools read-only: lean4export cd26dd8c, nanoda_lib 0.4.33 (~/research/cmp/TOOLS.txt).
# Reads ~/research/nice1-audit (package oleans, leanpath) and ~/research/n4-audit/build (my oleans); writes only
# ~/research/n4-audit/cmp/.
#  1. export under the shared lock (one Lean-runtime process, 11 GiB cap, no swap): closure of the roots from N4Audit;
#  2. nanoda outside the lock (nice 19, 1500 MB cap, no swap, 2 threads), permitted axioms exactly
#     propext, Classical.choice, Quot.sound; any other axiom is a hard error.
# End marker: cmp/END = "ALL DONE <time>" or "FAILED <step> <time>".
set -u
R=$HOME/research/n4-audit
A=$HOME/research/nice1-audit
D=$R/cmp
mkdir -p "$D"; cd "$D" || exit 1
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
MEAS=$HOME/research/cmp/measure.py
export LEAN_PATH="$(cat "$A/leanpath.txt"):$A/build:$R/build"
export PATH="$TC/bin:$PATH"
ROOTS="N4.exterior_estimate N4.uniform_count N4.conj1_and_ratio N4.count_rate N4.exterior_rate N4.exterior_rate_base N4.actual_many N4Audit.exterior_estimate N4Audit.exterior_estimate_unfolded N4Audit.uniform_count N4Audit.uniform_count_unfolded N4Audit.uniform_count_elementary N4Audit.conj1_and_ratio N4Audit.conj1_and_ratio_unfolded N4Audit.count_rate N4Audit.etaR_def N4Audit.etaR_pow_nine N4Audit.exterior_rate N4Audit.exterior_rate_base N4Audit.actual_many N4Audit.mainTerm_pos N4Audit.niceList_iff"
echo "driver start $(date -u +%FT%TZ) pid $$" > cmp.log
echo "LEAN_PATH=$LEAN_PATH" >> cmp.log
echo "export queued $(date -u +%FT%TZ)" > export.log
flock "$HOME/research/pr-lean.lock" bash -c '
  echo "export locked $(date -u +%FT%TZ)" >> export.log
  nice -n 19 python3 -I "$0" systemd-run --user --scope -q -p MemoryMax=11G -p MemorySwapMax=0 \
    timeout 3000 "$1" N4Audit -- $2 < /dev/null > n4.ndjson 2>> export.log' "$MEAS" "$EXP" "$ROOTS"
e=$?
echo "export exit $e end $(date -u +%FT%TZ) size $(stat -c %s n4.ndjson) bytes lines $(wc -l < n4.ndjson) sha256 $(sha256sum n4.ndjson | cut -c1-16)" >> export.log
cat export.log >> cmp.log
if [ $e -ne 0 ]; then echo "FAILED export exit $e $(date -u +%FT%TZ)" > END; exit 1; fi
cat > nanoda.json <<JSON
{
  "export_file_path": "$D/n4.ndjson",
  "use_stdin": false,
  "num_threads": 2,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": ["N4.exterior_estimate", "N4.uniform_count", "N4.conj1_and_ratio", "N4.count_rate",
    "N4.exterior_rate", "N4.exterior_rate_base", "N4.actual_many", "N4Audit.exterior_estimate_unfolded",
    "N4Audit.uniform_count_elementary", "N4Audit.conj1_and_ratio_unfolded", "N4Audit.mainTerm_pos", "N4.etaR",
    "Niceness.Audit.Joint.ExteriorEstimate", "Niceness.Audit.UniformCount", "Niceness.conj1"],
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
JSON
echo "nanoda start $(date -u +%FT%TZ)" > nanoda.log
nice -n 19 python3 -I "$MEAS" systemd-run --user --scope -q -p MemoryMax=1500M -p MemorySwapMax=0 \
  timeout 6000 "$NAN" "$D/nanoda.json" < /dev/null >> nanoda.log 2>&1
e=$?
echo "nanoda exit $e end $(date -u +%FT%TZ)" >> nanoda.log
tail -3 nanoda.log >> cmp.log
if [ $e -eq 0 ]; then echo "ALL DONE $(date -u +%FT%TZ)" > END; else echo "FAILED nanoda exit $e $(date -u +%FT%TZ)" > END; fi
