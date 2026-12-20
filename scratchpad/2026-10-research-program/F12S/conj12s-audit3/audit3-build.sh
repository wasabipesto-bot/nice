#!/bin/bash
# auditor rebuild (next-level audit): Dan's files from dan/ (dan-1130 copy, as audit2), package from src/ (ivory
# source of record, rsync), one file at a time under the shared Lean lock; plain lean -o, no lake.
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit3 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p build/NicenessConjectures build/F12S/C70 build/F12S/Next logs
comp() { # src out
  echo "=== $1 start $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$2" "$1"
  e=$?; echo "=== $1 exit $e $(date -u +%H:%M:%S)"; return $e
}
STAGE="${1:-all}"
if [ "$STAGE" = all ] || [ "$STAGE" = base ]; then
for f in Basic Machine Statements; do comp dan/NicenessConjectures/$f.lean build/NicenessConjectures/$f.olean || exit 1; done
cd src
for f in Nine Wall Scaled Translate Integral Small Large Combine; do comp Lumen/$f.lean ../build/$f.olean || exit 1; done
for f in Defs Inputs Units NonUnits Assembly Endpoints Probe Main PropV C70/Bridge C70/Shapes C70/Final Remaining; do
  comp F12S/$f.lean ../build/F12S/$f.olean || exit 1; done
cd ..
fi
if [ "$STAGE" = all ] || [ "$STAGE" = next ]; then
cd src
for f in Next/Defs Next/Fields Next/Shapes59 Next/Assembly59 Next/Assembly63 Remaining2 Next/C56; do
  comp F12S/$f.lean ../build/F12S/$f.olean || exit 1; done
for f in CheckNext CheckC56; do comp $f.lean ../build/$f.olean || exit 1; done
cd ..
fi
echo ALL-OK $STAGE $(date -u +%H:%M:%S)
