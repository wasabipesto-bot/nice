#!/bin/bash
# usage: build1.sh <Name> [wae]   -- compile src/<Name>.lean to build/<Name>.olean against the full F12S build copy
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/contrib-check-pr128-a || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
opt=""; [ "$2" = wae ] && opt="-DwarningAsError=true"
avail=$(free -g | awk '/^Mem:/{print $7}')
echo "== $1 start $(date -u +%H:%M:%S) avail ${avail}G opt '$opt' sha $(sha256sum src/$1.lean | cut -c1-16)"
[ "$avail" -ge 9 ] || { echo "not enough memory"; exit 9; }
flock ~/research/pr-lean.lock systemd-run --user --scope -q -p MemoryMax=7500M -p MemorySwapMax=0 \
  nice -n 15 timeout 540 lean $opt -o build/$1.olean src/$1.lean > logs/$1.log 2>&1
e=$?
echo "== $1 exit $e end $(date -u +%H:%M:%S)"
exit $e
