#!/bin/bash
# auditor: own check file, then a re-elaboration of every new file with autoImplicit off (no output written)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit3 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
echo "=== Audit3 start $(date -u +%H:%M:%S)"
flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean audit/Audit3.lean > logs/audit3.out 2>&1
echo "=== Audit3 exit $? $(date -u +%H:%M:%S)"
cd src
for f in F12S/Next/Defs.lean F12S/Next/Fields.lean F12S/Next/Shapes59.lean F12S/Next/Assembly59.lean F12S/Next/Assembly63.lean F12S/Remaining2.lean F12S/Next/C56.lean Lumen/Large.lean Lumen/Combine.lean; do
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -DautoImplicit=false "$f" > ../logs/noimpl.err.tmp 2>&1
  e=$?; echo "=== noAutoImplicit $f exit $e $(date -u +%H:%M:%S)"; grep -v 'depends on axioms' ../logs/noimpl.err.tmp
done
rm -f ../logs/noimpl.err.tmp
echo CHECK-DONE
