#!/bin/bash
# R3 audit (ours): second-kernel re-check of the outside proof of conjecture 1 and of the conjectures' author's
# corollaries, with the program's existing tools on eventeo (lean4export and nanoda_lib binaries under
# ~/research/cmp/src, used read-only; versions in ~/research/cmp/TOOLS.txt), in the manner of
# Z3/audit-lean/recheck-nanoda.sh.
# Reads OUR compiled tree ~/research/nice1-audit/build (nothing there is written); all output goes to
# ~/research/nice1-audit-cmp/ (this directory).
#  1. export (one Lean-runtime process, under the shared lock, 11 GiB cap, no swap): the dependency closure of the
#     roots below from the modules AuditR3 and AuditR3Cor, Mathlib part included;
#  2. nanoda (not a Lean process, outside the lock, nice 19, 5 GiB cap, no swap, 2 threads): permitted axioms exactly
#     propext, Classical.choice, Quot.sound; any other axiom is a hard error.
# End marker: file END = "ALL DONE <time>" or "FAILED <step> <time>".
set -u
D=$HOME/research/nice1-audit-cmp
A=$HOME/research/nice1-audit
cd "$D" || exit 1
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
MEAS=$HOME/research/cmp/measure.py
export LEAN_PATH="$(cat "$A/leanpath.txt"):$A/build"
export PATH="$TC/bin:$PATH"
ROOTS="r3_dan_conj1 r3_expanded r3_same_statement Niceness.conjecture_one Niceness.Audit.Corollaries.not_conj2 Niceness.Audit.Corollaries.nice_numbers_unbounded Niceness.Audit.Corollaries.exists_other_nice Niceness.Audit.Corollaries.every_large_base Niceness.Audit.Corollaries.many_nice Niceness.Audit.Corollaries.growth Niceness.Audit.SievePos.A_pos"
echo "driver start $(date -u +%FT%TZ) pid $$" > cmp.log
echo "export queued $(date -u +%FT%TZ)" > export.log
flock "$HOME/research/pr-lean.lock" bash -c '
  echo "export locked $(date -u +%FT%TZ)" >> export.log
  nice -n 19 python3 -I "$0" systemd-run --user --scope -q -p MemoryMax=11G -p MemorySwapMax=0 \
    timeout 3000 "$1" AuditR3 AuditR3Cor -- $2 < /dev/null > nice1.ndjson 2>> export.log' "$MEAS" "$EXP" "$ROOTS"
e=$?
echo "export exit $e end $(date -u +%FT%TZ) size $(stat -c %s nice1.ndjson) bytes lines $(wc -l < nice1.ndjson) sha256 $(sha256sum nice1.ndjson | cut -c1-16)" >> export.log
cat export.log >> cmp.log
if [ $e -ne 0 ]; then echo "FAILED export exit $e $(date -u +%FT%TZ)" > END; exit 1; fi
cat > nanoda.json <<EOF
{
  "export_file_path": "$D/nice1.ndjson",
  "use_stdin": false,
  "num_threads": 2,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": ["r3_dan_conj1", "r3_expanded", "Niceness.conjecture_one", "DanR3.conj1", "Niceness.conj1",
    "Niceness.Audit.Corollaries.not_conj2", "Niceness.Audit.Corollaries.nice_numbers_unbounded",
    "Niceness.Audit.Corollaries.exists_other_nice", "Niceness.Audit.Corollaries.every_large_base",
    "Niceness.Audit.Corollaries.many_nice", "Niceness.Audit.Corollaries.growth", "Niceness.Audit.SievePos.A_pos",
    "Niceness.Nice", "Niceness.Pandigital", "Niceness.powTwoFamily"],
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
EOF
echo "nanoda start $(date -u +%FT%TZ)" > nanoda.log
nice -n 19 python3 -I "$MEAS" systemd-run --user --scope -q -p MemoryMax=5G -p MemorySwapMax=0 \
  timeout 6000 "$NAN" "$D/nanoda.json" < /dev/null >> nanoda.log 2>&1
e=$?
echo "nanoda exit $e end $(date -u +%FT%TZ)" >> nanoda.log
tail -3 nanoda.log >> cmp.log
if [ $e -eq 0 ]; then echo "ALL DONE $(date -u +%FT%TZ)" > END; else echo "FAILED nanoda exit $e $(date -u +%FT%TZ)" > END; fi
