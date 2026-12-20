#!/bin/bash
# usage test: for each field, a scratch copy of Fields.lean without it, then Shapes59, Assembly59, Assembly63
# compiled against it (variant build dir = symlinks to the main build with these oleans replaced). Never touches src/.
export PATH=$HOME/.elan/bin:$PATH
R=~/research/f12s-audit3
cd $R || exit 1
LP="$(cat leanpath.txt)"
for f in "$@"; do
  V=$R/rm/$f; rm -rf $V; mkdir -p $V/src/F12S/Next
  cp -as $R/build $V/build
  python3 -I $R/audit/rmfield.py $R/src/F12S/Next/Fields.lean $V/src/F12S/Next/Fields.lean $f > $V/removed.txt
  for m in Fields Shapes59 Assembly59 Assembly63; do
    [ $m = Fields ] || cp $R/src/F12S/Next/$m.lean $V/src/F12S/Next/
    rm -f $V/build/F12S/Next/$m.olean $V/build/F12S/Next/$m.ilean
  done
  cd $V/src
  res=""
  for m in Fields Shapes59 Assembly59 Assembly63; do
    LEAN_PATH="$LP:$V/build" flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o $V/build/F12S/Next/$m.olean F12S/Next/$m.lean > $V/$m.log 2>&1
    e=$?; res="$res $m:$e"
    if [ $e -ne 0 ]; then echo "  first error in $m:"; grep -m3 -E 'error' $V/$m.log; break; fi
  done
  echo "=== $f:$res $(date -u +%H:%M:%S)"
  cd $R
done
