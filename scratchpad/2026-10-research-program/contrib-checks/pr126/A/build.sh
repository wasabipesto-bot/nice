#!/bin/bash
# Referee A, PR 126: compile from source, one file at a time, UNMODIFIED:
#   LEANC/weyl-top/WeylTop/*.lean + WeylTop.lean (program directory),
#   F12/conj12p/F12/{Defs,Digits,Forms,Expsum}.lean (program directory; Residues imports F12.Expsum),
#   contrib/lumen/fejer-all/{Residues,Quadratic,Tent,LemmaC}.lean (working copy),
#   contrib/lumen/off-line/{Denominator,Line,Corollary}.lean (working copy),
# then AxiomsA.lean (referee's own). Mathlib fc4f59e and Dan's Statements 7eb2feab taken built through
# ~/research/f12s-int/leanpath.txt (as every package build here). Runs on eventeo in
# ~/research/contrib-check-pr126-a/lean/. No lake at all.
set -u
cd "$(dirname "$0")"
export PATH=$HOME/.elan/bin:$PATH
export LEAN_PATH="$(cat $HOME/research/f12s-int/leanpath.txt):$PWD/build"
mkdir -p build/WeylTop build/F12 logs
S=logs/summary.txt
echo "=== start $(date -u +%FT%TZ) host $(hostname) $(lean --version | head -1)" > $S
( cd src && find . -name '*.lean' | sort | xargs sha256sum ) >> $S
step() {  # step <module path> <extra lean options>
  local f=$1; shift
  local avail=$(free -m | awk '/Mem:/{print $7}')
  if [ "$avail" -lt 9216 ]; then echo "$f NOT STARTED: available ${avail} MB < 9 GB" | tee -a $S; exit 3; fi
  local t0=$(date +%s)
  flock $HOME/research/pr-lean.lock systemd-run --user --scope --quiet -p MemoryMax=7500M -p MemorySwapMax=0 \
    nice -n 15 timeout 900 lean "$@" -o build/$f.olean src/$f.lean > logs/$(echo $f | tr / _).log 2>&1
  local e=$?
  echo "$f [$*] exit $e wall $(( $(date +%s) - t0 )) s avail_before ${avail} MB" | tee -a $S
  [ $e -eq 0 ] || { echo "=== FAILED at $f" | tee -a $S; exit 1; }
  if grep -qi "sorry" logs/$(echo $f | tr / _).log; then echo "=== SORRY in $f" | tee -a $S; exit 2; fi
}
for f in WeylTop/Basic WeylTop/Expo WeylTop/Vinogradov WeylTop/VanDerCorput WeylTop/Main WeylTop; do step $f; done
for f in F12/Defs F12/Digits F12/Forms F12/Expsum; do step $f -DautoImplicit=false; done
for f in Residues Quadratic Tent LemmaC Denominator Line Corollary; do step $f -DwarningAsError=true; done
step AxiomsA
echo "=== done $(date -u +%FT%TZ)" | tee -a $S
