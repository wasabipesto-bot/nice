#!/bin/bash
# N5 audit 2 (ours, copied from audit-n5/run-cmp-n5.sh: directories, roots, printed names changed): second-kernel re-check, modelled on Z12/audit-lean/run-cmp.sh. Reads OUR fresh build
# ~/research/nice1-port-audit2/build (nothing there is written); output in ~/research/nice1-port-audit2-cmp/.
#  1. lean4export (under the shared lock, 11 GiB cap, no swap, nice 10): the dependency closure of the roots below
#     from module Corollaries (which imports Joined), Mathlib and core part included;
#  2. nanoda (outside the lock, nice 10, 5 GiB cap): permitted axioms exactly propext, Classical.choice, Quot.sound.
# End marker: END = "ALL-DONE <time>" or "FAILED <step> <time>".
set -u
D=$HOME/research/nice1-port-audit2-cmp
A=$HOME/research/nice1-port-audit2
cd "$D" || exit 1
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
MEAS=$HOME/research/cmp/measure.py
export LEAN_PATH="$(cat "$A/leanpath.txt"):$A/build"
export PATH="$TC/bin:$PATH"
ROOTS="Niceness.Audit.Corollaries.every_large_base_primePow Niceness.Audit.Corollaries.many_nice_primePow Niceness.Audit.Corollaries.every_large_base_pp Niceness.Audit.Corollaries.many_nice_pp Niceness.Audit.Corollaries.every_large_base Niceness.Audit.Corollaries.many_nice Niceness.conjecture_one"
echo "driver start $(date -u +%FT%TZ) pid $$" > cmp.log
echo "export queued $(date -u +%FT%TZ)" > export.log
flock "$HOME/research/pr-lean.lock" bash -c '
  echo "export locked $(date -u +%FT%TZ)" >> export.log
  nice -n 10 python3 -I "$0" systemd-run --user --scope -q -p MemoryMax=11G -p MemorySwapMax=0 \
    timeout 3000 "$1" Corollaries -- $2 < /dev/null > n5b.ndjson 2>> export.log' "$MEAS" "$EXP" "$ROOTS"
e=$?
echo "export exit $e end $(date -u +%FT%TZ) size $(stat -c %s n5b.ndjson) bytes lines $(wc -l < n5b.ndjson) sha256 $(sha256sum n5b.ndjson | cut -d' ' -f1)" >> export.log
cat export.log >> cmp.log
if [ $e -ne 0 ]; then echo "FAILED export exit $e $(date -u +%FT%TZ)" > END; exit 1; fi
cat > nanoda.json <<EOF
{
  "export_file_path": "$D/n5b.ndjson",
  "use_stdin": false,
  "num_threads": 2,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": ["Niceness.Audit.Corollaries.every_large_base_primePow", "Niceness.Audit.Corollaries.many_nice_primePow", "Niceness.primePowFamily",
    "Niceness.Audit.Corollaries.every_large_base_pp", "Niceness.Audit.Corollaries.many_nice_pp",
    "Niceness.Audit.Corollaries.every_large_base", "Niceness.Audit.Corollaries.many_nice", "Niceness.conjecture_one",
    "Niceness.conj1", "Niceness.ppFamily", "Niceness.powTwoFamily", "Niceness.Nice", "Niceness.Pandigital"],
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
EOF
echo "nanoda start $(date -u +%FT%TZ)" > nanoda.log
nice -n 10 python3 -I "$MEAS" systemd-run --user --scope -q -p MemoryMax=5G -p MemorySwapMax=0 \
  timeout 6000 "$NAN" "$D/nanoda.json" < /dev/null >> nanoda.log 2>&1
e=$?
echo "nanoda exit $e end $(date -u +%FT%TZ)" >> nanoda.log
tail -3 nanoda.log >> cmp.log
if [ $e -eq 0 ]; then echo "ALL-DONE $(date -u +%FT%TZ)" > END; else echo "FAILED nanoda exit $e $(date -u +%FT%TZ)" > END; fi
