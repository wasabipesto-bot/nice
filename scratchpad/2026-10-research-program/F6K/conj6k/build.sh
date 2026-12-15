#!/bin/bash
# conj6k: the complete clean build, on eventeo, from an empty build/ directory. Usage: ./build.sh
# Sequential, one process at a time, each in the foreground of this script, nice 19, timeout 540 s per step.
# Logs: logs/<step>.log (Lean output + "=== wall …, peak RSS …, exit …" from tools/wrap.py) and
# logs/build-summary.txt (one line per step). Peak RSS = largest ru_maxrss among the waited-for children (the
# lean/leanchecker process); for Mathlib-importing steps it includes ~6.5 GB of mmapped Mathlib oleans.
#
# Memory caps (found necessary in the C6-KERNEL spike, ASSESS/C6-KERNEL.md):
#  - core-only steps (Core, D17-19, R13-15): `ulimit -v` = available - 3 GB, and Lean options `-j1 -s 65536`.
#    With default options Lean reserves ~7.6 GB of address space beyond its RSS and dies (GMP allocation /
#    bad_alloc) at the cap with only 2-4 GB in use (D19); `-j1 -s 65536` cuts the reservation to ~2.5 GB.
#  - Mathlib-importing steps (Fields, Bridge, Witness, Regression, Check, leanchecker): a systemd user scope with
#    MemoryMax = available - 3 GB, MemorySwapMax=0 (ulimit -v cannot hold the mmapped Mathlib oleans), default options.
#  A step does not start while that cap is below 8 GB (waits up to 5 min, then the build stops).
#
# Expected (spike, eventeo, quiet machine): step / wall / peak RSS
#   gen-check 30 s / 0.2 GB;  Core 1 s / 0.5 GB;  D17 2.3 s / 1.2 GB;  D18 4.9 s / 2.3 GB;  D19 11.3 s / 4.5 GB;
#   R13 0.6 s / 0.5 GB;  R14 0.8 s / 0.5 GB;  R15 1.4 s / 0.6 GB;  Fields 16 s / 6.6 GB;  Bridge 10 s / 6.5 GB;
#   Witness, Regression, Check ~6 s / 6.5 GB each;  leanchecker, one module per process: ~9 s / 0.8 GB (core
#   modules), ~12 s / 6.1 GB (Mathlib modules), D17-19 longer (they re-run the kernel evaluation).
set -u
cd "$(dirname "$0")"
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
LEAN=$TC/bin/lean
export PATH=$TC/bin:$HOME/.elan/bin:$PATH
mkdir -p logs
S=logs/build-summary.txt
rm -rf build
mkdir -p build/C6K
echo "=== conj6k build start $(date -u +%FT%TZ) host $(hostname) git $(git rev-parse HEAD 2>/dev/null) dirty=$(git status --porcelain --untracked-files=no 2>/dev/null | wc -l)" > $S

MINCAP=$((8*1024*1024))   # kB
getcap() {
  local t=0
  while :; do
    avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
    [ $cap -ge $MINCAP ] && return 0
    [ $t -ge 300 ] && return 1
    sleep 15; t=$((t+15))
  done
}

# run <step> <kind: core|mathlib|py> <command…>
run() {
  local name=$1 kind=$2; shift 2
  local log=logs/$name.log
  if ! getcap; then
    echo "$name SKIPPED: cap $cap kB below $MINCAP kB for 5 min" | tee -a $S; exit 3
  fi
  echo "=== $name start $(date -u +%T) load $(cut -d' ' -f1 /proc/loadavg) avail_kB $avail cap_kB $cap kind $kind" > $log
  case $kind in
    core)
      nice -n 19 bash -c "ulimit -v $cap; LEAN_PATH=build exec timeout 540 python3 -I tools/wrap.py $*" >> $log 2>&1 ;;
    mathlib)
      systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
        nice -n 19 timeout 540 python3 -I tools/wrap.py lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec $*" >> $log 2>&1 ;;
    py)
      nice -n 19 bash -c "ulimit -v 2000000; exec timeout 300 python3 -I tools/wrap.py $*" >> $log 2>&1 ;;
  esac
  local e=$?
  local bad=$(grep -ciE '\bsorry\b|error' $log)
  echo "$name exit $e $(grep '^=== wall' $log | tail -1 | sed 's/^=== //') cap_kB $cap sorry/error-lines $bad" | tee -a $S
  if [ $e -ne 0 ] || [ $bad -ne 0 ]; then echo "=== build FAILED at $name $(date -u +%T)" | tee -a $S; exit 1; fi
}

core()    { run $1 core    "$LEAN -j1 -s 65536 -o build/C6K/$1.olean C6K/$1.lean"; }
mathlib() { run $1 mathlib "$LEAN -o build/C6K/$1.olean C6K/$1.lean"; }

# 0. the generated root modules are reproduced byte for byte by the generator
run gen-check py "python3 -I gen/gen.py --check"
# 1. core-only: the routine and the kernel checks
core Core
core D17
core D18
core D19
core R13
core R14
core R15
# 2. Mathlib: field calculus, correctness lemma, final theorems, regression, Check
mathlib Fields
mathlib Bridge
mathlib Witness
mathlib Regression
run Check mathlib "$LEAN -o build/Check.olean Check.lean"
# 3. kernel replay of every module of the package with leanchecker (Lean's own checker, v4.36.0)
#    One module per leanchecker process: a single run over the nine non-kernel modules together died with
#    SIGSEGV (exit 139) after 73 s on 2026-12-15 (logs/diag/), while each module alone passes.
for m in C6K.Core C6K.D17 C6K.D18 C6K.D19 C6K.R13 C6K.R14 C6K.R15 C6K.Fields C6K.Bridge C6K.Witness C6K.Regression Check; do
  run replay-$m mathlib "leanchecker $m"
done

echo "=== axioms (Check.lean):" >> $S
grep "depends on axioms" logs/Check.log >> $S
echo "=== conj6k build OK end $(date -u +%FT%TZ)" | tee -a $S
