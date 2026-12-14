#!/bin/bash
# rangeA: one resumable slice of the class-restricted prober of Theorem R(a) (XII-13), on eventeo.
#   ./slice.sh MODE LO HI        MODE = t1all (cut 7/100, list at M0 = 3,700,000) or t3s2 (cut 7/100)
# One process at a time, under nice -n 10 and timeout; the author's programs unmodified (parameters only).
# Output: out/MODE.LO-HI.out (S/U lines of probe3), out/MODE.LO-HI.sum (bridgeB_agg.py line + timings);
# a slice with a .sum whose aggregator exit status is 0 is skipped on re-run.  The list file is deleted after
# the probe (its FNV-1a is in every S line as chk=).
set -u
cd "$(dirname "$0")" || exit 1
MODE=$1; LO=$2; HI=$3
TAG=$MODE.$LO-$HI
if [ -f out/$TAG.sum ] && grep -q '^agg-exit 0$' out/$TAG.sum; then echo "skip $TAG"; cat out/$TAG.sum; exit 0; fi
mkdir -p lists out
t0=$(date +%s.%N)
nice -n 10 timeout 500 python3 -I mkdig3.py "$MODE" "$LO" "$HI" > lists/$TAG.in || { echo "list failed $TAG"; exit 1; }
t1=$(date +%s.%N)
nice -n 10 timeout 500 ./probe3 run 7 100 < lists/$TAG.in > out/$TAG.out || { echo "probe failed $TAG"; exit 1; }
t2=$(date +%s.%N)
lsha=$(sha256sum lists/$TAG.in | cut -c1-16)
{
  nice -n 10 timeout 300 python3 -I bridgeB_agg.py "$LO" "$HI" < out/$TAG.out
  echo "agg-exit $?"
  printf 'mode %s lists %.1f s, probe %.1f s, list sha256 %s, finished %s\n' "$MODE" "$(awk "BEGIN{print $t1 - $t0}")" "$(awk "BEGIN{print $t2 - $t1}")" "$lsha" "$(date -u +%FT%TZ)"
} > out/$TAG.sum
rm -f lists/$TAG.in
cat out/$TAG.sum
