#!/bin/bash
# diagnosis: leanchecker one module at a time (same cap as build.sh)
cd ~/research/leanc/conj6k
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$HOME/.elan/bin:$PATH
for m in C6K.Core C6K.R13 C6K.R14 C6K.R15 C6K.Fields C6K.Bridge C6K.Witness C6K.Regression Check; do
  avail=$(free -k | awk "/Mem:/{print \$7}"); cap=$((avail - 3*1024*1024))
  echo "== $m $(date -u +%T) cap $cap ulimit-s $(ulimit -s)"
  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 nice -n 19 timeout 300 python3 -I tools/wrap.py lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec leanchecker $m" 2>&1 | tail -3
done
echo "== done $(date -u +%T)"
