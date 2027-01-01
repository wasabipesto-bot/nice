#!/bin/bash
# E2L audit (own): second kernel. Output in ~/research/nice1-e2l-audit-cmp/. Tools read only from ~/research/cmp
# (lean4export, nanoda_lib); nothing installed. One step per call, in the foreground, under ten minutes.
#   step export: lean4export, under the shared lock, nice 10, 11 GiB cap without swap, timeout 500 s: ONE export of the
#     dependency closure of the 2 targets, the 20 helpers named in the prompt and the 4 hypotheses/family/structure,
#     from module Fam.TwoEll, Mathlib and core part included. stdout goes straight into the export file (no wrapper
#     line in it); timing and exit in export.log.
#   step nanoda: nice 10, 5 GiB cap, timeout 500 s; permitted axioms exactly propext, Classical.choice, Quot.sound,
#     any other a hard error; prints the statements of the targets and hypotheses.
# usage: run-cmp-e2l.sh export|nanoda
set -u
D=$HOME/research/nice1-e2l-audit-cmp
A=$HOME/research/nice1-e2l-audit
B=$HOME/research/nice1-fam-audit2
cd "$D" || exit 1
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
export LEAN_PATH="$(cat "$A/leanpath.txt"):$A/build:$B/build"
export PATH="$TC/bin:$PATH"
C=Niceness.Audit.Corollaries; L=Niceness.Audit.Low; I=Niceness.Audit.Circle; K=Niceness.Audit.Contour
ROOTS="$C.every_large_base_F2 $C.many_nice_F2 \
$C.every_large_base_of_sitesC $C.many_nice_of_sitesC $C.sitesC_of_sites $C.sitesC_F2 $C.eventual_bounds_of_sitesC \
$L.exteriorSite_h1 $L.independent_bound_h1 $L.exterior_h1 $L.exterior_bound_h1 $L.inventory_start_upto \
$L.lowTransferBound_of_rate \
$I.common_of_character_budget $I.discrepancy_of_original_budget $I.commonAt_of_sparse $I.CommonEstimateAt \
$K.near_bound_budget $K.sparseWeight_le $K.common_of_split_budget $K.CommonComparison $K.sparseWeight \
$C.CommonField $L.LowTransferBound $C.F2 $C.SitesC"
case "$1" in
export)
  echo "export queued $(date -u +%FT%TZ) roots $(echo $ROOTS | wc -w)" > export.log
  flock -w 120 "$HOME/research/pr-lean.lock" bash -c '
    echo "export locked $(date -u +%FT%TZ)" >> export.log
    nice -n 10 systemd-run --user --scope -q -p MemoryMax=11G -p MemorySwapMax=0 \
      timeout 500 "$0" Fam.TwoEll -- $1 < /dev/null > e2l.ndjson 2>> export.log' "$EXP" "$ROOTS"
  e=$?
  echo "export exit $e end $(date -u +%FT%TZ) size $(stat -c %s e2l.ndjson) bytes lines $(wc -l < e2l.ndjson) sha256 $(sha256sum e2l.ndjson | cut -d' ' -f1) non-json-lines $(grep -vc '^{' e2l.ndjson)" >> export.log
  cat export.log ;;
nanoda)
  PP=""
  for r in $C.every_large_base_F2 $C.many_nice_F2 $C.CommonField $L.LowTransferBound $C.F2 \
    $I.CommonEstimateAt $K.CommonComparison Niceness.Nice Niceness.Pandigital Niceness.word; do PP="$PP\"$r\", "; done
  PP="${PP%, }"
  cat > nanoda.json <<EOF
{
  "export_file_path": "$D/e2l.ndjson",
  "use_stdin": false,
  "num_threads": 2,
  "stack_size_bytes": 1073741824,
  "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": true,
  "nat_extension": true,
  "string_extension": true,
  "pp_declars": [$PP],
  "pp_to_stdout": true,
  "pp_options": {"proofs": false, "width": 120, "declar_sep": "\n\n"},
  "print_success_message": true
}
EOF
  echo "nanoda start $(date -u +%FT%TZ) input sha256 $(sha256sum e2l.ndjson | cut -d' ' -f1)" > nanoda.log
  nice -n 10 systemd-run --user --scope -q -p MemoryMax=5G -p MemorySwapMax=0 \
    timeout 500 "$NAN" "$D/nanoda.json" < /dev/null >> nanoda.log 2>&1
  e=$?
  echo "nanoda exit $e end $(date -u +%FT%TZ)" >> nanoda.log
  tail -4 nanoda.log ;;
esac
