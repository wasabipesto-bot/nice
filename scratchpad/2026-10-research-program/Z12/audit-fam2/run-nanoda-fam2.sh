#!/bin/bash
# Second FAM audit (own): second step of run-cmp-fam2.sh, redone. The export of run-cmp-fam2.sh ran through our
# wrap.py, which printed its "=== wall" line to stdout, so the last line of fam2.ndjson is not part of the export
# (nanoda stopped on it: "expected value at line 1 column 1"). This script checks that fam2.ndjson still has the
# sha256 recorded in export.log, writes fam2-clean.ndjson = all lines but that last one (after checking that the
# last line is exactly the wrapper's), and runs nanoda on it with the same configuration (permitted axioms exactly
# propext, Classical.choice, Quot.sound; hard error on any other). nice 10, 5 GiB cap. End marker END2.
set -u
D=$HOME/research/nice1-fam-audit2-cmp
A=$HOME/research/nice1-fam-audit2
cd "$D" || exit 1
echo $$ > driver2.pid
NAN=$HOME/research/cmp/src/nanoda_lib/target/release/nanoda_bin
want=$(grep -o "sha256 [0-9a-f]*" export.log | cut -d' ' -f2)
have=$(sha256sum fam2.ndjson | cut -d' ' -f1)
echo "start $(date -u +%FT%TZ) pid $$ recorded $want now $have" > nanoda2.log
[ "$want" = "$have" ] || { echo "FAILED hash $(date -u +%FT%TZ)" > END2; exit 1; }
last=$(tail -1 fam2.ndjson)
case "$last" in "=== wall "*) ;; *) echo "FAILED lastline $(date -u +%FT%TZ)" > END2; exit 1;; esac
n=$(wc -l < fam2.ndjson)
head -n $((n-1)) fam2.ndjson > fam2-clean.ndjson
echo "clean lines $(wc -l < fam2-clean.ndjson) bytes $(stat -c %s fam2-clean.ndjson) sha256 $(sha256sum fam2-clean.ndjson | cut -d' ' -f1) non-json-lines $(grep -vc '^{' fam2-clean.ndjson)" >> nanoda2.log
sed 's#fam2.ndjson#fam2-clean.ndjson#' nanoda.json > nanoda2.json
echo "nanoda start $(date -u +%FT%TZ)" >> nanoda2.log
nice -n 10 python3 -I "$A/wrap.py" systemd-run --user --scope -q -p MemoryMax=5G -p MemorySwapMax=0 \
  timeout 6000 "$NAN" "$D/nanoda2.json" < /dev/null >> nanoda2.log 2>&1
e=$?
echo "nanoda exit $e end $(date -u +%FT%TZ)" >> nanoda2.log
if [ $e -eq 0 ]; then echo "ALL-DONE $(date -u +%FT%TZ)" > END2; else echo "FAILED nanoda exit $e $(date -u +%FT%TZ)" > END2; fi
