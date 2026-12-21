#!/bin/bash
# Round 2 of the replay (run detached on eventeo from ~/research/cmp): same export/check/summary as run-rest.sh,
# 4 threads (machine otherwise quiet), plus the MixedLedger decide +kernel closure timed alone.
cd ~/research/cmp
R=~/research/leanc
TH=${TH:-4}
one() {  # TAG LEAN_PATH MODULE CONST [PP...]
  local tag=$1 lp=$2 mod=$3 c=$4; shift 4
  echo "=== $tag $(date -u +%FT%TZ) avail $(free -g | awk '/Mem:/{print $7}') GiB load $(cut -d' ' -f1 /proc/loadavg)"
  ./export.sh "$tag" "$lp" "$mod" "$c" || { echo "$tag export FAILED"; tail -5 out/$tag.export.log; return; }
  tail -1 out/$tag.export.log
  ( ulimit -v 12000000; ./check.sh "$tag" $TH "$c" "$@" )
  grep -E "^Checked|MEASURE|rror|panick|^axiom" out/$tag.nanoda.log | cut -c1-300
  ( cd out; nice -n 19 timeout 1800 python3 -I ../ndjson_summary.py $tag.ndjson --show "$c" --hashes $tag.hashes.tsv --compare dan-all.hashes.tsv > $tag.summary.txt 2>&1 )
  grep -E "axioms declared|compare with|declarations \(names\)|^SHOW|  type:" out/$tag.summary.txt | cut -c1-600
}
echo "run-2 start $(date -u +%FT%TZ)"
F="$(cat ~/research/f12s-int/leanpath.txt):$HOME/research/f12s-int/build"
one mixed "$F" MixedLedger Lumen.Mixed.finite
one f12s11 "$F" F12S.Remaining11 F12S.conj12_of_remaining11 Niceness.conj12 F12S.Remaining11
one conj5c "$(./lp.sh $R/conj5c)" F5C F5C.conj5_holds Niceness.conj5
one low "$(./lp.sh $R/digitsum-low)" DigitSumLow.HeadlineBest DigitSum.digit_sum_local_limit_pow2_best
one edge-lln "$(./lp.sh $R/edge)" Edge Edge.LLN
one edge-e1 "$(./lp.sh $R/edge)" Edge Edge.E1
echo "run-2 end $(date -u +%FT%TZ)"
