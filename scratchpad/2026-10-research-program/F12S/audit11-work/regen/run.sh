#!/bin/bash
# auditor's regeneration driver (phase 1.5); one process at a time, nice 19, 1.5 GB cap
cd ~/research/f12s-r6-audit/gen || exit 1
ulimit -v 1500000
echo "start $(date -u +%T) pid $$" > run.log
sha256sum *.py choices.txt >> run.log
mkdir -p out lean lean2 lean3 lean4 n4 leaves lines
step() { local t0=$(date -u +%T); timeout 1800 nice -n 19 "$@" > "log.$1.$(echo $* | md5sum | cut -c1-6)" 2>&1; echo "$(echo "$*" | cut -c1-80) exit $? $t0-$(date -u +%T)" >> run.log; }
step python3 -I gen69.py choices.txt out
step python3 emit69.py choices.txt lean shared
step python3 emit69.py choices.txt lean tables
step python3 emit69.py choices.txt lean2 batch tm,dirs,n12,n3,n6,n7 A
step python3 emit69.py choices.txt lean2 tabok
step python3 emit69.py choices.txt lean3 piecesB
step python3 emit69.py choices.txt lean4 okfiles
for m in 3000 4000 5000 6000 7000 8000; do mkdir -p n4/$m; step python3 -I genN4.py n4/$m $m; done
step python3 -I genlines.py --all lines
step python3 -I linescover.py out/rows.json --lean out/survData69.lean
step python3 -I genleaves.py leaves
step python3 -I splitproofs.py leaves
echo "end $(date -u +%T)" >> run.log
