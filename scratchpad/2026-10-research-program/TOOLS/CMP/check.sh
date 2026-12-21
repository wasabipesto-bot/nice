#!/bin/bash
# Check an export with nanoda_bin (ammkrn/nanoda_lib, commit in ~/research/cmp/TOOLS.txt), on eventeo.
# Usage: check.sh TAG THREADS [DECL...]   reads ~/research/cmp/out/TAG.ndjson, writes TAG.nanoda.json (config) and
#   TAG.nanoda.log (verdict, wall time, peak RSS by measure.py).
# Permitted axioms: exactly propext, Classical.choice, Quot.sound; any other axiom in the file is a hard error
# (the export holds only the closure of the theorem, so every axiom in it is one the theorem may depend on).
# Nat and String kernel extensions on (as in Lean's kernel, which has GMP-accelerated Nat).
set -u
TAG=$1; THR=${2:-2}; shift 2
if [ $# -gt 0 ]; then PP=$(printf '"%s",' "$@"); PP="[${PP%,}]"; else PP="[]"; fi
# nanoda prints the listed declarations (type; proofs hidden) and, after checking, every axiom admitted
# to its environment (print_axioms, default true, needs a pretty-printer destination: pp_to_stdout).
OUT=$HOME/research/cmp/out
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
cat > "$OUT/$TAG.nanoda.json" <<EOF
{
  "export_file_path": "$OUT/$TAG.ndjson",
  "use_stdin": false,
  "num_threads": $THR,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": $PP,
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
EOF
echo "nanoda $TAG start $(date -u +%FT%TZ) threads $THR" > "$OUT/$TAG.nanoda.log"
nice -n 19 python3 -I $HOME/research/cmp/measure.py timeout 7000 "$NAN" "$OUT/$TAG.nanoda.json" >> "$OUT/$TAG.nanoda.log" 2>&1
e=$?
echo "exit $e end $(date -u +%FT%TZ)" >> "$OUT/$TAG.nanoda.log"
exit $e
