#!/bin/bash
# auditor: field-removal test in a scratch copy (never in the source of record). For each field f of In55, a copy of
# Defs.lean without f is compiled, then Smooth, Table, Assembly (copies of the source) against it, until the first
# failure; a field is "needed" iff some file fails. The scratch build is a symlink copy of the audit build with the
# C55 oleans removed. NONE = the unmodified Defs.lean (control: must compile through Assembly).
export PATH=$HOME/.elan/bin:$PATH
A=~/research/f12s-audit5
cd $A || exit 1
for f in NONE c12_43L0 c12_39 c12_45 c12_55n c12_55f c12_55s; do
  S=$A/scratch/no-$f
  rm -rf $S; mkdir -p $S/F12S/C55 $S/build
  cp -rs $A/build/. $S/build/ && rm -f $S/build/F12S/C55/*.olean $S/build/F12S/C55/*.ilean $S/build/F12S/Remaining4.* $S/build/F12S/Remaining5.*
  cp removal/Defs-no-$f.lean $S/F12S/C55/Defs.lean
  for g in Smooth Table Assembly; do cp src/F12S/C55/$g.lean $S/F12S/C55/; done
  export LEAN_PATH="$(cat leanpath.txt):$S/build"
  cd $S
  res="ALL-COMPILED (field NOT needed)"
  for g in Defs Smooth Table Assembly; do
    flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o build/F12S/C55/$g.olean F12S/C55/$g.lean > $S/$g.log 2>&1
    e=$?
    if [ $e -ne 0 ]; then res="FAILS in $g (exit $e): $(grep -m1 -o 'error: .*' $S/$g.log | cut -c1-140)"; break; fi
  done
  echo "=== without $f: $res $(date -u +%H:%M:%S)"
  cd $A
done
echo REMOVAL-DONE
