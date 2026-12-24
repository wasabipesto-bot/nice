#!/bin/bash
# INT11: regenerate round 6's generated Lean files on eventeo from the generators copied in R6/gen/ (commands as in
# the round-6 auditor's driver F12S/audit11-work/regen/run.sh, genN4 with block size 40000 only, plus rows69all.py),
# then compare every regenerated file whose name is a module of R6/ with the package copy (sha256 from R6/SHA256SUMS)
# and survData69 with its embedding in R6/R6LinesCover.lean. One process at a time, nice 19, 1.5 GB address cap.
# Usage (eventeo): regen11-r6.sh <dir holding a copy of R6/ (with gen/ and SHA256SUMS)> <empty work dir>
R6=$(cd "$1" && pwd); W=$2
mkdir -p "$W" && cd "$W" || exit 1
cp "$R6"/gen/*.py "$R6"/gen/choices.txt .
ulimit -v 1500000
echo "start $(date -u +%FT%TZ) pid $$" > run.log
sha256sum *.py choices.txt >> run.log
mkdir -p out lean lean2 lean3 lean4 n4 leaves lines all
step() { local t0=$(date -u +%T); timeout 1800 nice -n 19 "$@" > "log.$(echo $* | md5sum | cut -c1-6)" 2>&1; echo "$(echo "$*" | cut -c1-80) exit $? $t0-$(date -u +%T)" >> run.log; }
step python3 -I gen69.py choices.txt out
step python3 emit69.py choices.txt lean shared
step python3 emit69.py choices.txt lean tables
step python3 emit69.py choices.txt lean2 batch tm,dirs,n12,n3,n6,n7 A
step python3 emit69.py choices.txt lean2 tabok
step python3 emit69.py choices.txt lean3 piecesB
step python3 emit69.py choices.txt lean4 okfiles
step python3 -I genN4.py n4 40000
step python3 -I genlines.py --all lines
step python3 -I linescover.py out/rows.json --lean out/survData69.lean
step python3 -I genleaves.py leaves
step python3 -I splitproofs.py leaves
step python3 -I rows69all.py all
# comparison
n=0; same=0; diff=""
for f in $(find lean lean2 lean3 lean4 n4 lines leaves all -name '*.lean' | sort); do
  b=$(basename $f); want=$(grep "  $b\$" "$R6/SHA256SUMS" | cut -d' ' -f1)
  [ -z "$want" ] && { echo "not a module of R6/: $f" >> run.log; continue; }
  n=$((n+1)); got=$(sha256sum $f | cut -d' ' -f1)
  if [ "$got" = "$want" ]; then same=$((same+1)); else diff="$diff $f"; fi
done
grep -qF "$(cat out/survData69.lean)" "$R6/R6LinesCover.lean" && sv=yes || sv=NO
echo "compared $n regenerated module files with R6/: $same byte-identical; differing:${diff:- none}; survData69 embedded verbatim in R6LinesCover: $sv" >> run.log
echo "end $(date -u +%FT%TZ)" >> run.log
