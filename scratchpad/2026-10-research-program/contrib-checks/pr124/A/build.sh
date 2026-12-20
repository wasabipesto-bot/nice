#!/bin/bash
# Referee A, PR 124: compile, one file at a time, on eventeo in ~/research/contrib-check-pr124-a/lean/:
# the whole package WeylTop (UNMODIFIED, program directory LEANC/weyl-top/: F12.Defs imports the umbrella), F12.Defs, F12.Digits, F12.Forms, F12.Expsum
# (UNMODIFIED and COMPLETE, program directory F12/conj12p/, on the resolved NicenessConjectures.Statements at
# 7eb2feab), then the four contributed files (warnings as errors), then the referee's Axioms.lean, Explicit.lean.
# All with autoImplicit = false (the option of the F12 package). Usage: ./build.sh
set -u
cd "$(dirname "$0")"
export PATH=$HOME/.elan/bin:$PATH
mkdir -p build/WeylTop build/F12 logs
S=logs/summary.txt
echo "=== start $(date -u +%FT%TZ) host $(hostname) lean $(lake env lean --version 2>&1 | head -1)" > $S
sha256sum src/WeylTop.lean src/WeylTop/*.lean src/F12/*.lean src/*.lean >> $S
step() {  # step <module path without .lean> <extra lean options>
  local f=$1; shift
  local avail=$(free -m | awk '/Mem:/{print $7}')
  if [ "$avail" -lt 9216 ]; then echo "$f NOT STARTED: available ${avail} MB < 9 GB" | tee -a $S; exit 3; fi
  local t0=$(date +%s)
  flock $HOME/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 timeout 900 lake env bash -c "LEAN_PATH=\$LEAN_PATH:$PWD/build exec lean -DautoImplicit=false $* -o build/$f.olean src/$f.lean" \
    > logs/$(echo $f | tr / _).log 2>&1
  local e=$?
  echo "$f exit $e wall $(( $(date +%s) - t0 )) s avail_before ${avail} MB" | tee -a $S
  [ $e -eq 0 ] || { echo "=== FAILED at $f" | tee -a $S; exit 1; }
}
step WeylTop/Basic
step WeylTop/Expo
step WeylTop/Vinogradov
step WeylTop/VanDerCorput
step WeylTop/Main
step WeylTop
step F12/Defs
step F12/Digits
step F12/Forms
step F12/Expsum
step Residues -DwarningAsError=true
step Quadratic -DwarningAsError=true
step Tent -DwarningAsError=true
step LemmaC -DwarningAsError=true
step Axioms
step Explicit
echo "=== done $(date -u +%FT%TZ)" | tee -a $S
