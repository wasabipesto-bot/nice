#!/bin/bash
# auditor rebuild: Dan files from dan/ (dan-1130 copy), package from src/ (ivory source of record), one file at a time
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-audit || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p build/NicenessConjectures build/F12S logs
comp() { # src out
  echo "=== $1 start $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$2" "$1"
  e=$?; echo "=== $1 exit $e $(date -u +%H:%M:%S)"; return $e
}
for f in Basic Machine Statements; do comp dan/NicenessConjectures/$f.lean build/NicenessConjectures/$f.olean || exit 1; done
for f in Defs Inputs Units NonUnits Assembly Endpoints Probe Main; do (cd src && comp F12S/$f.lean ../build/F12S/$f.olean) || exit 1; done
(cd src && comp Check.lean ../build/Check.olean) || exit 1
echo ALL-OK
