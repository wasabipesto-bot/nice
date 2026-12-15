#!/bin/bash
# Reproduces the package conj6p from an empty build directory (its own .lake/build only; the dependencies
# conj6a, conj6r, conj6x are only replayed, never rebuilt), one Lean process at a time:
#   1. removes .lake/build and builds every module, then the root F6P;
#   2. compiles Check.lean (#print axioms);
#   3. replays every module with leanchecker, one module per process;
#   4. greps the sources for forbidden constructs.
# Each Lean step runs in a systemd user scope with MemoryMax = available - 3 GB, nice 19, 540 s limit; a step
# waits (up to 20 minutes) while less than 8 GB is available. Exit codes go to logs/<name>.log.
# usage: ./build.sh [logname]      (run detached: nohup ./build.sh full > /dev/null 2>&1 & echo $! > logs/build.pid)
export PATH=$HOME/.elan/bin:$PATH
cd "$(dirname "$(readlink -f "$0")")"
mkdir -p logs
log=logs/${1:-full}.log
MODS="F6P.Dispatch F6P.Main F6P.Small29 F6P.Probe"
echo "=== start $(date -u +%FT%TZ) head $(git rev-parse HEAD 2>/dev/null)" > $log
fail=0
step() {  # step <label> <command...>
  local label=$1; shift
  local tries=0 avail cap
  while :; do
    avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
    [ $cap -ge $((8*1024*1024)) ] && break
    tries=$((tries+1)); [ $tries -gt 40 ] && { echo "=== $label SKIPPED: cap below 8 GB for 20 min" >> $log; fail=1; return; }
    sleep 30
  done
  echo "=== $label start $(date -u +%T) load $(cut -d' ' -f1 /proc/loadavg) cap_kB $cap" >> $log
  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
    nice -n 19 timeout 540 python3 -I tools/wrap.py "$@" >> $log 2>&1
  local e=$?
  echo "=== $label exit $e" >> $log
  [ $e -ne 0 ] && fail=1
}
# 1. clean build, module by module, then the root
rm -rf .lake/build
for m in $MODS F6P; do step "build $m" lake build $m; done
# 2. axioms
step "check Check.lean" lake env lean Check.lean
# 3. kernel replay, one module per process
for m in $MODS; do step "leanchecker $m" lake env leanchecker $m; done
# 4. forbidden constructs outside comments (the raw grep, comments included, is printed for the auditor)
grep -nE '\b(sorry|admit|native_decide|implemented_by|extern|opaque|axiom)\b' F6P.lean F6P/*.lean Check.lean >> $log
if python3 -I tools/forbidden.py F6P.lean F6P/*.lean Check.lean >> $log; then echo "=== forbidden exit 0" >> $log
else echo "=== forbidden exit 1" >> $log; fail=1; fi
echo "=== end $(date -u +%FT%TZ) overall $([ $fail -eq 0 ] && echo OK || echo FAIL)" >> $log
echo "ALL DONE" >> $log
