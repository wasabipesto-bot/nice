#!/bin/bash
# Auditor's driver for the small witness packages conj6w and conj6w2 in MY checkouts under
# ~/research/leanc/audit-conj6full-deps/ (their own build.sh files `cd` into the builders' directories, so they are
# not run; this does the same per-module command: `lake env bash -c 'LEAN_PATH=$LEAN_PATH:build lean -o build/<m>.olean
# -i build/<m>.ilean src/<m>.lean'`, from an empty build/, in their import order), then Check.lean, then a
# leanchecker replay of every module, one module per process. Each step: systemd user scope, MemoryMax = available
# - 3 GB (waits up to 30 min for >= 8 GB), MemorySwapMax=0, nice 19, timeout 540 s. conj6k is built by its own
# build.sh (self-relative), called at the end.
set -u
R=$HOME/research/leanc/audit-conj6full-deps
LOG=$HOME/research/leanc/audit-conj6full-aux/deps
mkdir -p $LOG
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export PATH=$TC/bin:$HOME/.elan/bin:$PATH
S=$LOG/summary.txt
echo "=== deps build start $(date -u +%FT%TZ) LEAN_NAT_MAX_SIZE=${LEAN_NAT_MAX_SIZE:-unset}" > $S
getcap() {
  local t=0
  while :; do
    avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
    [ $cap -ge $((8*1024*1024)) ] && return 0
    [ $t -ge 1800 ] && return 1
    sleep 15; t=$((t+15))
  done
}
step() {   # step <pkg> <name> <shell command run inside lake env>
  local pkg=$1 name=$2 cmd=$3 log=$LOG/$1-$2.log
  getcap || { echo "$pkg $name SKIPPED (memory)" | tee -a $S; exit 3; }
  echo "=== $pkg $name start $(date -u +%T) avail_kB $avail cap_kB $cap" > $log
  ( cd $R/$pkg && systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
      nice -n 19 timeout 540 python3 -I $R/../audit-conj6full-aux/wrap.py lake env bash -c "$cmd" ) >> $log 2>&1
  local e=$?
  local bad=$(grep -ciE '\bsorry\b|error' $log)
  echo "$pkg $name exit $e $(grep '^=== wall' $log | tail -1 | sed 's/^=== //') sorry/error-lines $bad $(date -u +%T)" | tee -a $S
  [ $e -eq 0 ] && [ $bad -eq 0 ] || { echo "=== FAILED at $pkg $name" | tee -a $S; exit 1; }
}
for pkg in conj6w conj6w2; do
  rm -rf $R/$pkg/build; mkdir -p $R/$pkg/build
  if [ $pkg = conj6w ]; then mods="Witness AtPin F6W3 F6W5 F6W6 F6W7 F6W13"; else mods="Witness AtPin F6W11 F6W14 F6W15"; fi
  for m in $mods; do
    step $pkg $m "LEAN_PATH=\$LEAN_PATH:build lean -o build/$m.olean -i build/$m.ilean src/$m.lean"
  done
  step $pkg Check "LEAN_PATH=\$LEAN_PATH:build lean Check.lean"
  for m in $mods; do
    step $pkg replay-$m "LEAN_PATH=\$LEAN_PATH:build leanchecker $m"
  done
  ( cd $R/$pkg/build && sha256sum *.olean ) > $LOG/$pkg-oleans.sha256
done
echo "=== conj6k: its own build.sh $(date -u +%T)" | tee -a $S
( cd $R/conj6k && ./build.sh ) > $LOG/conj6k-build.out 2>&1
echo "conj6k build.sh exit $? $(date -u +%T)" | tee -a $S
( cd $R/conj6k/build && find . -name '*.olean' | sort | xargs sha256sum ) > $LOG/conj6k-oleans.sha256
echo "=== deps build end $(date -u +%FT%TZ)" | tee -a $S
