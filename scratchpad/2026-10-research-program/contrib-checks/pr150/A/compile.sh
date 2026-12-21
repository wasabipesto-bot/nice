#!/bin/bash
# referee A, PR 150: compile one file. usage: ./compile.sh F   (src/F.lean -> build/F.olean)
set -u
cd ~/research/pr150-a
export PATH=$HOME/.elan/bin:$PATH
F=$1
avail=$(free -k | awk "/Mem:/{print \$7}"); cap=$((avail - 3*1024*1024))
echo "avail ${avail}K cap ${cap}K"
[ $cap -ge $((7500*1024)) ] || { echo "not enough memory"; exit 99; }
LP=$(cat leanpath.txt)
date -u
flock ~/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
  env LEAN_PATH="$PWD/build:$LP" nice -n 15 timeout 900 lean -DwarningAsError=true -o build/$F.olean src/$F.lean > logs/$F.log 2>&1
echo "exit $?" | tee -a logs/$F.log
date -u
