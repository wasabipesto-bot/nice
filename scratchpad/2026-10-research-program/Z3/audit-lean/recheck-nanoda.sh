#!/bin/bash
# Z-A: independent kernel re-check of the final theorem, with the program's existing tools on eventeo
# (lean4export and nanoda_lib binaries under ~/research/cmp/src, used read-only; versions in ~/research/cmp/TOOLS.txt).
# Exports the closure of za_dan_conj3 (Dan's re-elaborated statement, proved from the source's conjectureThree) and
# of Niceness.C3.Cost.Mid.conjectureThree from our compiled build, then checks it with nanoda. Output in ./cmp/.
set -u
cd "$HOME/research/nice3-audit" || exit 1
OUT=$PWD/cmp; mkdir -p "$OUT"
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
export PATH="$TC/bin:$PATH"
echo "export start $(date -u +%FT%TZ)" > "$OUT/export.log"
flock "$HOME/research/pr-lean.lock" nice -n 10 python3 -I "$HOME/research/cmp/measure.py" timeout 3000 \
  "$EXP" AuditZA -- za_dan_conj3 Niceness.C3.Cost.Mid.conjectureThree > "$OUT/nice3.ndjson" 2>> "$OUT/export.log"
e=$?
echo "exit $e end $(date -u +%FT%TZ) size $(stat -c %s "$OUT/nice3.ndjson") bytes sha256 $(sha256sum "$OUT/nice3.ndjson" | cut -c1-16)" >> "$OUT/export.log"
[ $e -eq 0 ] || { echo "FAILED export"; exit 1; }
cat > "$OUT/nanoda.json" <<EOF
{
  "export_file_path": "$OUT/nice3.ndjson",
  "use_stdin": false,
  "num_threads": 2,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": ["za_dan_conj3", "Niceness.C3.Cost.Mid.conjectureThree", "DanZA.conj3"],
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
EOF
echo "nanoda start $(date -u +%FT%TZ)" > "$OUT/nanoda.log"
nice -n 19 python3 -I "$HOME/research/cmp/measure.py" timeout 3000 "$NAN" "$OUT/nanoda.json" >> "$OUT/nanoda.log" 2>&1
e=$?
echo "exit $e end $(date -u +%FT%TZ)" >> "$OUT/nanoda.log"
[ $e -eq 0 ] && echo "ALL DONE" || echo "FAILED nanoda"
