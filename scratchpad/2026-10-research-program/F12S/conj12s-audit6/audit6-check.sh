#!/bin/bash
# auditor: own check file, then a re-elaboration of every new file with autoImplicit off (no output written)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit6 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
echo "=== Audit6 start $(date -u +%H:%M:%S)"
flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean audit/Audit6.lean > logs/audit6.out 2>&1
echo "=== Audit6 exit $? $(date -u +%H:%M:%S)"
cd src
for f in F12S/C43/Engines.lean F12S/C43/ExclH.lean F12S/C43/ExclI.lean F12S/C43/StepsS1.lean F12S/C43/ClassesA.lean F12S/C43/ClassesB.lean F12S/C43/Final.lean F12S/C43/ProbeC43.lean F12S/Remaining6.lean CheckC43.lean; do
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -DautoImplicit=false "$f" > ../logs/noimpl.$(basename $f).out 2>&1
  e=$?; echo "=== noAutoImplicit $f exit $e $(date -u +%H:%M:%S)"; grep -v 'depends on axioms' ../logs/noimpl.$(basename $f).out | grep -i -m5 'error\|sorry'
done
echo CHECK-DONE $(date -u +%H:%M:%S)
