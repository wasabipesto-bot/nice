#!/bin/bash
# RC9: the earlier verifier's DIAG windows for the cube binaries (diag.sh, cube part), on the M4.
# Exact path on every candidate of 200,000-candidate windows; prints blocks comparable with diag.out.
cd "$(dirname "$0")"
W=200000
win() { local s=$(( $2 - (W/2) * $3 )); echo "== $1 center $2"; nice -n 19 bin/$1 $s $W $3 | grep -E '^(S|D|X)'; }
for b in "27 26" "28 27" "30 29"; do set -- $b
  for n in $(awk '$2==0' hits_b$1.txt | sed -n '1p;$p' | cut -d' ' -f1) $(awk '$2==1' hits_b$1.txt | sed -n '1p' | cut -d' ' -f1) $(awk '$2==2' hits_b$1.txt | sed -n '1p' | cut -d' ' -f1); do win cube${1}d $n $2; done
done
for a in "cube27d start 2541865828333 200000 26" "cube27d end 7625592284999 199999 26" "cube28d end 32122417287597 199999 27" "cube30d end 590489994200028 199999 29"; do set -- $a
  echo "== $1 $2 $3"; nice -n 19 bin/$1 $3 $4 $5 | grep -E '^(S|D)'; done
