#!/bin/bash
# After run-rest.sh (PID in run-rest.pid) has ended: for each package of c-f, export the theorem together with
# the comparator's required kernel constants (TAG-j) and judge it with `lake comparator` against the
# challenge export (judge/Challenge.lean). Run detached on eventeo from ~/research/cmp.
cd ~/research/cmp
while kill -0 "$(cat run-rest.pid)" 2>/dev/null; do sleep 30; done
R=~/research/leanc
X=$(tr '\n' ' ' < judge/extra-targets.txt)
j() {  # TAG LEAN_PATH MODULE THEOREM
  echo "=== $1-j $(date -u +%FT%TZ) avail $(free -g | awk '/Mem:/{print $7}') GiB load $(cut -d' ' -f1 /proc/loadavg)"
  ./export.sh "$1-j" "$2" "$3" "$4" $X || { echo "$1-j export FAILED"; return; }
  ( cd judge && ./judge.sh "$1-j" "$4" )
  grep -v "^judge" out/$1-j.judge.log | cut -c1-300
  rm -f out/$1-j.ndjson   # the nanoda export of the same theorem is kept; this one differs only by the extra constants
}
echo "run-judge start $(date -u +%FT%TZ)"
j conj6 "$(./lp.sh $R/conj6)" Conj6 Conj6.conj6_holds
j conj6p "$(./lp.sh $R/conj6p)" F6P.Small29 F6P.conj6constructive_of_small29
j conj5 "$(./lp.sh $R/conj5f)" Conj5 Conj5.conj5_holds
j f5b "$(./lp.sh $R/conj5b)" F5B F5B.conj5_holds
j conj7 "$(./lp.sh ~/research/lean7/conj7)" Conj7 Conj7.conj7_holds
j conj12p "$(./lp.sh $R/conj12p)" F12 F12.conj12_prime
j conj12b "$(./lp.sh $R/conj12b)" F12B F12B.conj12_large
j conj12c "$(./lp.sh $R/conj12c)" F12C F12C.conj12_large\'
echo "run-judge end $(date -u +%FT%TZ)"
