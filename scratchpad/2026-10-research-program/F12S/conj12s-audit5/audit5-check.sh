#!/bin/bash
# auditor: own check file, then a re-elaboration of every new file with autoImplicit off (no output written)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit5 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
echo "=== Audit5 start $(date -u +%H:%M:%S)"
flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean audit/Audit5.lean > logs/audit5.out 2>&1
echo "=== Audit5 exit $? $(date -u +%H:%M:%S)"
cd src
for f in Lumen/Hit.lean F12S/C55/Defs.lean F12S/C55/Smooth.lean F12S/C55/Table.lean F12S/C55/Assembly.lean F12S/C55/C55n.lean F12S/Remaining4.lean F12S/Remaining5.lean CheckC55.lean CheckC55n.lean CheckAll.lean; do
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -DautoImplicit=false "$f" > ../logs/noimpl.err.tmp 2>&1
  e=$?; echo "=== noAutoImplicit $f exit $e $(date -u +%H:%M:%S)"; grep -v 'depends on axioms' ../logs/noimpl.err.tmp | grep -E "error|sorry" | head -5
done
rm -f ../logs/noimpl.err.tmp
echo CHECK-DONE
