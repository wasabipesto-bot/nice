#!/bin/bash
# auditor: own check file, then a re-elaboration of every new file with autoImplicit off (no output written)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit2 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
echo "=== Audit2 start $(date -u +%H:%M:%S)"
flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean audit/Audit2.lean > logs/audit2.out 2>&1
echo "=== Audit2 exit $? $(date -u +%H:%M:%S)"
cd src
for f in F12S/PropV.lean F12S/C70/Bridge.lean F12S/C70/Shapes.lean F12S/C70/Final.lean F12S/C70/ProbeC70.lean F12S/Remaining.lean; do
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -DautoImplicit=false "$f" > /dev/null 2>../logs/noimpl.err.tmp
  e=$?; echo "=== noAutoImplicit $f exit $e $(date -u +%H:%M:%S)"; cat ../logs/noimpl.err.tmp
done
rm -f ../logs/noimpl.err.tmp
echo CHECK-DONE
