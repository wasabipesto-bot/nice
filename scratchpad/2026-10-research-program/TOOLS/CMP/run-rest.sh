#!/bin/bash
# Packages c-f of the replay (run detached on eventeo from ~/research/cmp). For each: export the main theorem's
# closure, check it with nanoda (2 threads, address space capped at about 9 GiB), summarise it and compare every
# declaration it shares with Dan's statements file (dan-all) by structural hash.
cd ~/research/cmp
R=~/research/leanc
NCLP="$(cat ~/research/f12s-int/leanpath.txt)"
one() {  # TAG LEAN_PATH MODULE CONST [PP...]
  local tag=$1 lp=$2 mod=$3 c=$4; shift 4
  echo "=== $tag $(date -u +%FT%TZ) avail $(free -g | awk '/Mem:/{print $7}') GiB load $(cut -d' ' -f1 /proc/loadavg)"
  ./export.sh "$tag" "$lp" "$mod" "$c" || { echo "$tag export FAILED"; return; }
  tail -1 out/$tag.export.log
  local av; av=$(free -g | awk '/Mem:/{print $7}')
  if [ "$av" -lt 6 ]; then echo "$tag: only $av GiB available, check skipped"; return; fi
  ( ulimit -v 9500000; ./check.sh "$tag" 2 "$c" "$@" )
  grep -E "^Checked|MEASURE|rror" out/$tag.nanoda.log | cut -c1-300
  ( cd out; nice -n 19 timeout 1800 python3 -I ../ndjson_summary.py $tag.ndjson --show "$c" --hashes $tag.hashes.tsv --compare dan-all.hashes.tsv > $tag.summary.txt 2>&1 )
  grep -E "axioms declared|compare with|declarations \(names\)" out/$tag.summary.txt
}
echo "run-rest start $(date -u +%FT%TZ)"
./export.sh dan-all "$NCLP" NicenessConjectures.Statements Niceness.conj5 Niceness.conj6 Niceness.conj6constructive Niceness.conj7 Niceness.conj10 Niceness.conj12
( cd out; nice -n 19 timeout 600 python3 -I ../ndjson_summary.py dan-all.ndjson --hashes dan-all.hashes.tsv --show Niceness.conj5 --show Niceness.conj6 --show Niceness.conj6constructive --show Niceness.conj7 --show Niceness.conj10 > dan-all.summary.txt 2>&1 )
one conj10 "$(./lp.sh $R/conj10)" Conj10 Conj10.conj10_holds Niceness.conj10
one conj6 "$(./lp.sh $R/conj6)" Conj6 Conj6.conj6_holds Niceness.conj6
one conj6p "$(./lp.sh $R/conj6p $R/conj6r $R/conj6x)" F6P.Small29 F6P.conj6constructive_of_small29 Niceness.conj6constructive
one conj5 "$(./lp.sh $R/conj5f)" Conj5 Conj5.conj5_holds Niceness.conj5
one f5b "$(./lp.sh $R/conj5b)" F5B F5B.conj5_holds
one conj7 "$(./lp.sh ~/research/lean7/conj7)" Conj7 Conj7.conj7_holds Niceness.conj7
one conj12p "$(./lp.sh $R/conj12p)" F12 F12.conj12_prime
one conj12b "$(./lp.sh $R/conj12b)" F12B F12B.conj12_large
one conj12c "$(./lp.sh $R/conj12c)" F12C F12C.conj12_large\'
echo "run-rest end $(date -u +%FT%TZ)"
