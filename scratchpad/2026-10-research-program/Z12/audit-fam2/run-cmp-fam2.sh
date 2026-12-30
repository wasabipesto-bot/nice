#!/bin/bash
# Second FAM audit (own): second-kernel re-check of OUR fresh build of 984c6ba (read only); output in
# ~/research/nice1-fam-audit2-cmp/. Tools read only from ~/research/cmp (lean4export, nanoda_lib); nothing installed.
#  1. lean4export, under the shared lock, nice 10, 11 GiB cap without swap: ONE export of the dependency closure of
#     all roots below from module Fam.ConstFamilies (whose imports include Corollaries, Joined, Fam.Families),
#     Mathlib and core part included;
#  2. nanoda, nice 10, 5 GiB cap: permitted axioms exactly propext, Classical.choice, Quot.sound, any other a hard error.
# End marker: END = "ALL-DONE <time>" or "FAILED <step> <time>". PID in driver.pid.
set -u
D=$HOME/research/nice1-fam-audit2-cmp
A=$HOME/research/nice1-fam-audit2
cd "$D" || exit 1
echo $$ > driver.pid
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
EXP=$HOME/research/cmp/src/lean4export/.lake/build/bin/lean4export
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
W=$A/wrap.py
export LEAN_PATH="$(cat "$A/leanpath.txt"):$A/build"
export PATH="$TC/bin:$PATH"
F=Niceness.Fam
C=Niceness.Audit.Corollaries
ROOTS="$F.every_large_base_comp $F.many_nice_comp $F.every_large_base_two_primes $F.many_nice_two_primes \
$F.sites_FWide $F.every_large_base_FWide $F.many_nice_FWide $F.sites_F3 $F.every_large_base_F3 $F.many_nice_F3 \
$F.sites_F16 $F.every_large_base_F16 $F.many_nice_F16 $F.sites_of_comp \
$C.every_large_base_of_sites $C.many_nice_of_sites $C.primePow_sites \
$F.every_large_base_const $F.many_nice_const $F.nice_multiples $F.every_large_base_comp40 $F.many_nice_comp40 \
$F.sites_grow $C.every_large_base_primePow $C.many_nice_primePow $C.every_large_base $C.many_nice Niceness.conjecture_one"
echo "driver start $(date -u +%FT%TZ) pid $$ roots $(echo $ROOTS | wc -w)" > cmp.log
echo "export queued $(date -u +%FT%TZ)" > export.log
flock "$HOME/research/pr-lean.lock" bash -c '
  echo "export locked $(date -u +%FT%TZ)" >> export.log
  nice -n 10 python3 -I "$0" systemd-run --user --scope -q -p MemoryMax=11G -p MemorySwapMax=0 \
    timeout 3000 "$1" Fam.ConstFamilies -- $2 < /dev/null > fam2.ndjson 2>> export.log' "$W" "$EXP" "$ROOTS"
e=$?
echo "export exit $e end $(date -u +%FT%TZ) size $(stat -c %s fam2.ndjson) bytes lines $(wc -l < fam2.ndjson) sha256 $(sha256sum fam2.ndjson | cut -d' ' -f1)" >> export.log
cat export.log >> cmp.log
if [ $e -ne 0 ]; then echo "FAILED export exit $e $(date -u +%FT%TZ)" > END; exit 1; fi
PP=""
for r in $ROOTS Niceness.Fam.FWide Niceness.Fam.F3 Niceness.Fam.F16 Niceness.Fam.F40 Niceness.Fam.FGrow \
  Niceness.BaseFamily Niceness.primePowBase Niceness.primePowFamily Niceness.conj1 Niceness.Nice Niceness.Pandigital; do
  PP="$PP\"$r\", "
done
PP="${PP%, }"
cat > nanoda.json <<EOF
{
  "export_file_path": "$D/fam2.ndjson",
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
echo "nanoda start $(date -u +%FT%TZ)" > nanoda.log
nice -n 10 python3 -I "$W" systemd-run --user --scope -q -p MemoryMax=5G -p MemorySwapMax=0 \
  timeout 6000 "$NAN" "$D/nanoda.json" < /dev/null >> nanoda.log 2>&1
e=$?
echo "nanoda exit $e end $(date -u +%FT%TZ)" >> nanoda.log
tail -3 nanoda.log >> cmp.log
if [ $e -eq 0 ]; then echo "ALL-DONE $(date -u +%FT%TZ)" > END; else echo "FAILED nanoda exit $e $(date -u +%FT%TZ)" > END; fi
