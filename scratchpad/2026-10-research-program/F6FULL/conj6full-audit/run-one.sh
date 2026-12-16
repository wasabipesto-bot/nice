#!/bin/bash
# Auditor's runner for ONE Lean file of mine in my conj6k2-27 checkout, with the package's caps:
#   run-one.sh core|mathlib <file.lean> <log>
# core: LEAN_PATH=build, lean -j1 -s 65536; mathlib: lake env with LEAN_PATH += build. Both: systemd user scope,
# MemoryMax = available - 3 GB (waits up to 30 min for >= 9 GB), MemorySwapMax=0, nice 19, timeout 3000 s,
# LEAN_NAT_MAX_SIZE=8589934592 (as for every k = 26/27 step of the package).
set -u
cd $HOME/research/leanc/audit-conj6k2-27
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export PATH=$TC/bin:$HOME/.elan/bin:$PATH
export LEAN_NAT_MAX_SIZE=8589934592
kind=$1; f=$2; log=$3
t=0
while :; do
  avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
  [ $cap -ge $((9*1024*1024)) ] && break
  [ $t -ge 1800 ] && { echo "SKIPPED: memory" > $log; exit 3; }
  sleep 15; t=$((t+15))
done
echo "=== $f start $(date -u +%FT%TZ) kind $kind cap_kB $cap LEAN_NAT_MAX_SIZE=$LEAN_NAT_MAX_SIZE" > $log
if [ $kind = core ]; then
  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
    nice -n 19 env LEAN_PATH=build timeout 3000 python3 -I tools/wrap.py $TC/bin/lean -j1 -s 65536 $f >> $log 2>&1
else
  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
    nice -n 19 timeout 3000 python3 -I tools/wrap.py lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec $TC/bin/lean $f" >> $log 2>&1
fi
e=$?
echo "=== exit $e end $(date -u +%FT%TZ)" >> $log
exit $e
