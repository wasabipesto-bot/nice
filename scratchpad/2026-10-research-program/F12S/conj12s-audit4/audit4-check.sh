#!/bin/bash
# auditor: own check file, then a re-elaboration of every new file with autoImplicit off (no output written)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit4 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
echo "=== Audit4 start $(date -u +%H:%M:%S)"
flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean audit/Audit4.lean > logs/audit4.out 2>&1
echo "=== Audit4 exit $? $(date -u +%H:%M:%S)"
cd src
for f in F12S/Next/C0.lean Lumen/Short.lean F12S/C57/Engines.lean F12S/C57/Cases37.lean F12S/C57/Cases48.lean F12S/C57/Final.lean F12S/C57/ProbeC57.lean F12S/Remaining3.lean; do
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -DautoImplicit=false "$f" > ../logs/noimpl.err.tmp 2>&1
  e=$?; echo "=== noAutoImplicit $f exit $e $(date -u +%H:%M:%S)"; grep -v 'depends on axioms' ../logs/noimpl.err.tmp
done
rm -f ../logs/noimpl.err.tmp
echo CHECK-DONE
