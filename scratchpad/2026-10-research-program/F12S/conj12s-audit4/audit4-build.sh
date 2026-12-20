#!/bin/bash
# auditor rebuild (C0/C57/Remaining3 audit): Dan's files from dan/ (copied from f12s-audit3/dan), package from src/
# (ivory source of record, rsync), one file at a time under the shared Lean lock; plain lean -o, no lake.
# Order: build.sh / build-c70.sh (base + Lumen), build-next.sh (Next), build-c57.sh (Short, C56, C0, C57, Remaining3).
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit4 || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p build/NicenessConjectures build/F12S/C70 build/F12S/Next build/F12S/C57 logs
comp() { # src out
  echo "=== $1 start $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$2" "$1" > "../logs/$(echo $1 | tr / _).log" 2>&1
  e=$?; cat "../logs/$(echo $1 | tr / _).log"; echo "=== $1 exit $e $(date -u +%H:%M:%S)"; return $e
}
STAGE="${1:-all}"
if [ "$STAGE" = all ] || [ "$STAGE" = base ]; then
cd dan
for f in Basic Machine Statements; do comp NicenessConjectures/$f.lean ../build/NicenessConjectures/$f.olean || exit 1; done
cd ../src
for f in Nine Wall Scaled Translate Integral Small Large Combine Short; do comp Lumen/$f.lean ../build/$f.olean || exit 1; done
for f in Defs Inputs Units NonUnits Assembly Endpoints Probe Main PropV C70/Bridge C70/Shapes C70/Final C70/ProbeC70 Remaining; do
  comp F12S/$f.lean ../build/F12S/$f.olean || exit 1; done
for f in Check CheckC70; do comp $f.lean ../build/$f.olean || exit 1; done
cd ..
fi
if [ "$STAGE" = all ] || [ "$STAGE" = next ]; then
cd src
for f in Next/Defs Next/Fields Next/Shapes59 Next/Assembly59 Next/Assembly63 Remaining2 Next/C56; do
  comp F12S/$f.lean ../build/F12S/$f.olean || exit 1; done
for f in CheckNext CheckC56; do comp $f.lean ../build/$f.olean || exit 1; done
cd ..
fi
if [ "$STAGE" = all ] || [ "$STAGE" = c57 ]; then
cd src
for f in Next/C0 C57/Engines C57/Cases37 C57/Cases48 C57/Final C57/ProbeC57 Remaining3; do
  comp F12S/$f.lean ../build/F12S/$f.olean || exit 1; done
for f in CheckC0 CheckC57; do comp $f.lean ../build/$f.olean || exit 1; done
cd ..
fi
echo ALL-OK $STAGE $(date -u +%H:%M:%S)
