#!/bin/bash
# Referee A, PR 116: compile WeylTop.Basic, WeylTop.VanDerCorput (UNMODIFIED, from LEANC/weyl-top/ of the
# program directory) and the four contributed files, one file at a time, then Axioms.lean (referee's own).
# Runs on eventeo in ~/research/contrib-check-pr116-a/lean/. Usage: ./build.sh
set -u
cd "$(dirname "$0")"
export PATH=$HOME/.elan/bin:$PATH
mkdir -p build/WeylTop logs
S=logs/summary.txt
echo "=== start $(date -u +%FT%TZ) host $(hostname) lean $(lake env lean --version 2>&1 | head -1)" > $S
sha256sum src/WeylTop/*.lean src/*.lean >> $S
step() {  # step <module path without .lean> <extra lean options>
  local f=$1; shift
  local avail=$(free -m | awk '/Mem:/{print $7}')
  if [ "$avail" -lt 9216 ]; then echo "$f NOT STARTED: available ${avail} MB < 9 GB" | tee -a $S; exit 3; fi
  local t0=$(date +%s)
  flock $HOME/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 timeout 900 lake env bash -c "LEAN_PATH=\$LEAN_PATH:$PWD/build exec lean $* -o build/$f.olean src/$f.lean" \
    > logs/$(echo $f | tr / _).log 2>&1
  local e=$?
  echo "$f exit $e wall $(( $(date +%s) - t0 )) s avail_before ${avail} MB" | tee -a $S
  [ $e -eq 0 ] || { echo "=== FAILED at $f" | tee -a $S; exit 1; }
}
step WeylTop/Basic
step WeylTop/VanDerCorput
step Spacing -DwarningAsError=true
step Leading -DwarningAsError=true
step Prefix -DwarningAsError=true
step Inverse -DwarningAsError=true
step Axioms
echo "=== done $(date -u +%FT%TZ)" | tee -a $S
