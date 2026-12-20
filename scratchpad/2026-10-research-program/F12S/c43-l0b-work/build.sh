#!/bin/bash
# L0-B local compile on eventeo: ./build.sh Module...  (one at a time, shared lock)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/f12s-l0b || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
mkdir -p logs build/F12S/C43
status=0
for m in "$@"; do
  src="src/$(echo $m | tr . /).lean"; out="build/$(echo $m | tr . /).olean"
  echo "=== $m $(date -u +%H:%M:%S)"
  flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o "$out" "$src" > "logs/$m.log" 2>&1
  e=$?
  cat "logs/$m.log" | head -80
  echo "=== $m exit $e $(date -u +%H:%M:%S)"
  [ $e -ne 0 ] && { status=$e; break; }
done
exit $status
