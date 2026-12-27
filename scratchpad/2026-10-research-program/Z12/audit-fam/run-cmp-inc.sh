#!/bin/bash
# FAM audit stage 3 (ours, copied from run-cmp-fam.sh: module, roots, printed names, output names changed): second-kernel re-check, modelled on Z12/audit-lean/run-cmp.sh. Reads OUR fresh build
# ~/research/nice1-fam-audit/build (nothing there is written); output in ~/research/nice1-fam-audit-cmp/.
#  1. lean4export (under the shared lock, 11 GiB cap, no swap, nice 10): the dependency closure of the roots below
#     from module Fam.ConstFamilies (which imports Fam.Families), Mathlib and core part included;
#  2. nanoda (outside the lock, nice 10, 5 GiB cap): permitted axioms exactly propext, Classical.choice, Quot.sound.
# End marker: END = "ALL-DONE <time>" or "FAILED <step> <time>".
set -u
D=$HOME/research/nice1-fam-audit-cmp
A=$HOME/research/nice1-fam-audit
cd "$D" || exit 1
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
MEAS=$HOME/research/cmp/measure.py
export LEAN_PATH="$(cat "$A/leanpath.txt"):$A/build"
export PATH="$TC/bin:$PATH"
ROOTS="Niceness.Fam.every_large_base_const Niceness.Fam.many_nice_const Niceness.Fam.nice_multiples Niceness.Fam.every_large_base_comp40 Niceness.Fam.many_nice_comp40 Niceness.Fam.sites_grow"
echo "driver start $(date -u +%FT%TZ) pid $$" > cmp-inc.log
echo "export queued $(date -u +%FT%TZ)" > export-inc.log
flock "$HOME/research/pr-lean.lock" bash -c '
  echo "export locked $(date -u +%FT%TZ)" >> export-inc.log
  nice -n 10 python3 -I "$0" systemd-run --user --scope -q -p MemoryMax=11G -p MemorySwapMax=0 \
    timeout 3000 "$1" Fam.ConstFamilies -- $2 < /dev/null > inc.ndjson 2>> export-inc.log' "$MEAS" "$EXP" "$ROOTS"
e=$?
echo "export exit $e end $(date -u +%FT%TZ) size $(stat -c %s inc.ndjson) bytes lines $(wc -l < inc.ndjson) sha256 $(sha256sum inc.ndjson | cut -d' ' -f1)" >> export-inc.log
cat export-inc.log >> cmp-inc.log
if [ $e -ne 0 ]; then echo "FAILED export exit $e $(date -u +%FT%TZ)" > END-inc; exit 1; fi
cat > nanoda-inc.json <<EOF
{
  "export_file_path": "$D/inc.ndjson",
  "use_stdin": false,
  "num_threads": 2,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": ["Niceness.Fam.every_large_base_const", "Niceness.Fam.many_nice_const", "Niceness.Fam.nice_multiples", "Niceness.Fam.every_large_base_comp40", "Niceness.Fam.many_nice_comp40", "Niceness.Fam.sites_grow", "Niceness.Fam.FGrow", "Niceness.Fam.F40", "Lumen.LinearGuard.grows", "Lumen.LinearGuard.large", "Lumen.LinearGuard.admissible", "Niceness.Nice"],
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
EOF
echo "nanoda start $(date -u +%FT%TZ)" > nanoda-inc.log
nice -n 10 python3 -I "$MEAS" systemd-run --user --scope -q -p MemoryMax=5G -p MemorySwapMax=0 \
  timeout 6000 "$NAN" "$D/nanoda-inc.json" < /dev/null >> nanoda-inc.log 2>&1
e=$?
echo "nanoda exit $e end $(date -u +%FT%TZ)" >> nanoda-inc.log
tail -3 nanoda-inc.log >> cmp-inc.log
if [ $e -eq 0 ]; then echo "ALL-DONE $(date -u +%FT%TZ)" > END-inc; else echo "FAILED nanoda exit $e $(date -u +%FT%TZ)" > END-inc; fi
