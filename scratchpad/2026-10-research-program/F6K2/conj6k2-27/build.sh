#!/bin/bash
# conj6k2: the complete build on eventeo for the exponents given. Usage:
#   ./build.sh 21 22 23        clean: deletes build/ and cert/, rebuilds everything for these exponents
#   KEEP=1 ./build.sh 25       incremental: keeps build/ (shared modules and other exponents), rebuilds k = 25 only
# Run it detached (nohup … &, record $!); each step runs in the foreground of this script, one process at a time,
# nice 19, with its own timeout. Logs: logs/<tag>/<step>.log (output + "=== wall …, peak RSS …, exit …" from
# tools/wrap.py), logs/<tag>/summary.txt (one line per step), logs/<tag>/data-<k>.txt (sizes and sha256 of the
# regenerated data, and the bit length and residue mod 2^61-1 of every literal); <tag> = the exponents joined by '-'.
#
# Order: 0 generator check (gen/mkk.py check); 1 certificates (cc gen/benes.c; benes writes cert/m<k>.bin, its
# summary line must show l2, l3, D of the PR 6 row and sorted=1); 2 shared core modules Core2, Split, Roots, Gen;
# 3 Mathlib modules Fields2, Bridge2; 4 per k, in mkk.py's order: G<k>_p, K<k>_p, G<k>_w*, K<k>_w*, G<k>_pk,
# G<k>_n*, K<k>_n*, K<k>_f (core), Final<k> (Mathlib); 5 Check.lean if every Final it imports is built;
# 6 leanchecker replay, ONE MODULE PER PROCESS, of every module built in this run.
#
# Memory caps (from the C6-KERNEL and C6-KERNEL2 legs):
#  - core steps: `ulimit -v` = available - 3 GB, Lean options `-j1 -s 65536` (without them Lean reserves ~7.6 GB of
#    address space beyond its RSS and dies at the cap);
#  - Mathlib steps and leanchecker: systemd user scope, MemoryMax = available - 3 GB, MemorySwapMax=0 (ulimit -v cannot
#    hold the mmapped Mathlib oleans; leanchecker under ulimit -v died with a GMP allocation failure in the leg).
#  A step waits (up to 10 min) until its cap is at least MINCAP_GB (default 8) and stops the build otherwise.
#  CORE_SCOPE=1 (needed for k = 26): core steps also run in a systemd scope with MemoryMax instead of ulimit -v,
#  because the address space of a k = 26 module includes its mmapped literal oleans (the first k = 26 attempt died
#  at K26_w7 with a GMP allocation failure under ulimit -v at 6.6 GiB RSS; logs/trial/26-attempt1).
# LEAN_NAT_MAX_SIZE is passed through if set (not needed for k <= 25; needed for k = 26: run
#   LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=9 KEEP=1 ./build.sh 26; it is then set for EVERY step of the run, the lean
#   processes of the G26_*, K26_*, Final26 and Check modules and every leanchecker replay; each step's log header
#   records it; see NOTES.md). It is a resource limit on the size of GMP numbers, not a logical setting.
# k = 26 leg (style 2, gen/mkk.py STYLE2 = {21, 26}): masks packed by gen/pack.c (step 1), fin checked in three
#   declarations K<k>_fa, K<k>_fs, K<k>_fc glued by C6K2.fin_of_parts (FinSplit.lean, built in step 2).
#
# Expected (eventeo, k = 23, from the leg; see NOTES.md for the measured table): literal modules G* 10-120 s each,
# 1.6-3 GB; kernel modules K* 2-20 s, up to ~5.3 GB; Final 6 s / 6.8 GB (Mathlib mapping); leanchecker ~10-20 s each.
# Disk: build/ ~0.6 GB for 21-23 together, ~2.7 GB for 25; cert/ 81 MB (21-23), 206 MB (25).
# k = 27 leg (style 3, gen/mkk.py STYLE3 = {21, 27}): step 1 also compiles gen/rootgen.c, writes cert/root<k>.bin from
#   gen/root<k>.spec, checks it against an independent construction (gen/rootcheck.py), and runs benes on that root
#   file; step 2 also builds Split3 (the glue lemmas of the finer splits). New knobs: RESUME=1 (with KEEP=1: skip the
#   leading steps of each exponent that passed in an earlier run of the same tag and whose sources are unchanged:
#   olean newer than its .lean; once one step of an exponent runs, every later step of it runs too; replays are
#   skipped only for modules not rebuilt); MAXWAIT (seconds a step waits for its cap, default 600); PY_VMEM_KB (the
#   ulimit -v of the untrusted generator steps, default 4000000; k = 27's benes needs more).
set -u
cd "$(dirname "$0")"
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
LEAN=$TC/bin/lean
export PATH=$TC/bin:$HOME/.elan/bin:$PATH
KS="$*"
[ -n "$KS" ] || { echo "usage: ./build.sh <k> [<k> …]"; exit 2; }
TAG=$(echo $KS | tr ' ' '-')
LD=logs/$TAG
mkdir -p $LD
S=$LD/summary.txt
MINCAP=$((${MINCAP_GB:-8}*1024*1024))   # kB
STO=${STEP_TIMEOUT:-3000}
if [ "${KEEP:-0}" != 1 ]; then rm -rf build cert; fi
mkdir -p build/C6K2 cert
RES=${RESUME:-0}
PREV=$LD/summary.prev
if [ "$RES" = 1 ] && [ -f $S ]; then cat $S >> $PREV; fi
MAXW=${MAXWAIT:-600}
PYV=${PY_VMEM_KB:-4000000}
echo "=== conj6k2 build [$KS] keep=${KEEP:-0} resume=$RES maxwait=$MAXW py_vmem_kb=$PYV core_scope=${CORE_SCOPE:-0} mincap_gb=${MINCAP_GB:-8} start $(date -u +%FT%TZ) host $(hostname) git $(git rev-parse HEAD 2>/dev/null) dirty=$(git status --porcelain --untracked-files=no 2>/dev/null | wc -l) LEAN_NAT_MAX_SIZE=${LEAN_NAT_MAX_SIZE:-unset}" > $S
echo "pid $$" >> $S

getcap() {
  local t=0
  while :; do
    avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
    [ $cap -ge $MINCAP ] && return 0
    [ $t -ge $MAXW ] && return 1
    sleep 15; t=$((t+15))
  done
}

BUILT=""
# run <step> <kind: core|mathlib|py> <command…>
run() {
  local name=$1 kind=$2; shift 2
  local log=$LD/$name.log
  if ! getcap; then
    echo "$name SKIPPED: cap $cap kB below $MINCAP kB for $MAXW s" | tee -a $S; exit 3
  fi
  echo "=== $name start $(date -u +%T) load $(cut -d' ' -f1 /proc/loadavg) avail_kB $avail cap_kB $cap kind $kind disk_free $(df -k --output=avail /home | tail -1)kB LEAN_NAT_MAX_SIZE=${LEAN_NAT_MAX_SIZE:-unset}" > $log
  case $kind in
    core)
      if [ "${CORE_SCOPE:-0}" = 1 ]; then
        # k = 26: ulimit -v counts the mmapped literal oleans of the import chain (~226 MB each), so the cap is a
        # cgroup memory limit instead (as for the Mathlib steps)
        systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
          nice -n 19 env LEAN_PATH=build timeout $STO python3 -I tools/wrap.py $* >> $log 2>&1
      else
        nice -n 19 bash -c "ulimit -v $cap; LEAN_PATH=build exec timeout $STO python3 -I tools/wrap.py $*" >> $log 2>&1
      fi ;;
    mathlib)
      systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
        nice -n 19 timeout $STO python3 -I tools/wrap.py lake env bash -c "LEAN_PATH=\$LEAN_PATH:build exec $*" >> $log 2>&1 ;;
    py)
      nice -n 19 bash -c "ulimit -v $PYV; exec timeout 600 python3 -I tools/wrap.py $*" >> $log 2>&1 ;;
  esac
  local e=$?
  local bad=$(grep -v '^\[lit\]\|^\[root\]' $log | grep -ciE '\bsorry\b|error')
  echo "$name exit $e $(grep '^=== wall' $log | tail -1 | sed 's/^=== //') cap_kB $cap sorry/error-lines $bad $(date -u +%T)" | tee -a $S
  if [ $e -ne 0 ] || [ $bad -ne 0 ]; then echo "=== build FAILED at $name $(date -u +%T)" | tee -a $S; exit 1; fi
}
REBUILT=""
FORCE=0      # RESUME=1: set once a step of the current exponent actually runs
# done_before <step>: RESUME=1 and an earlier run of this tag logged "<step> exit 0"
done_before() { [ "$RES" = 1 ] && [ -f $PREV ] && grep -q "^$1 exit 0 " $PREV; }
# skip_mod <module>: resume a module step (olean present and newer than its source, passed before, nothing of this
# exponent rebuilt yet in this run)
skip_mod() {
  [ $FORCE = 0 ] && done_before $1 && [ -f build/C6K2/$1.olean ] && [ build/C6K2/$1.olean -nt C6K2/$1.lean ] || return 1
  echo "$1 RESUMED (exit 0 in an earlier run of this tag, olean newer than source) $(date -u +%T)" | tee -a $S
  BUILT="$BUILT C6K2.$1"
}
core()    { skip_mod $1 && return 0; FORCE=1; run $1 core    "$LEAN -j1 -s 65536 -o build/C6K2/$1.olean C6K2/$1.lean"; BUILT="$BUILT C6K2.$1"; REBUILT="$REBUILT C6K2.$1"; }
mathlib() { skip_mod $1 && return 0; FORCE=1; run $1 mathlib "$LEAN -o build/C6K2/$1.olean C6K2/$1.lean"; BUILT="$BUILT C6K2.$1"; REBUILT="$REBUILT C6K2.$1"; }

# 0. the generated modules are reproduced byte for byte by the generator
run gen-check py "python3 -I gen/mkk.py check"
# 1. certificates (untrusted data, regenerated)
run benes-cc py "cc -O2 -o build/benes gen/benes.c /usr/lib/x86_64-linux-gnu/libgmp.so.10"
for k in $KS; do
  args=$(python3 -I gen/mkk.py benes $k | head -1 | cut -d' ' -f2-); expect=$(python3 -I gen/mkk.py benes $k | tail -1)
  if [ "$RES" = 1 ] && done_before benes-$k && [ -f cert/m$k.bin ] && [ -f $LD/data-$k.txt ] \
     && { ! python3 -I gen/mkk.py style3 $k || [ -f cert/root$k.bin ]; } \
     && { ! grep -q '^#c6packf' C6K2/G${k}_pk.lean || done_before pack-$k; }; then
    echo "certificates of k = $k RESUMED (cert/ and data-$k.txt from an earlier run of this tag) $(date -u +%T)" | tee -a $S
    continue
  fi
  # style 3 (k = 27 leg): the root file (untrusted; the theorem is about the literal read from it) and its
  # independent cross-check
  if python3 -I gen/mkk.py style3 $k; then
    [ -f build/rootgen ] || run rootgen-cc py "cc -O2 -o build/rootgen gen/rootgen.c /usr/lib/x86_64-linux-gnu/libgmp.so.10"
    run rootgen-$k py "build/rootgen gen/root$k.spec cert/root$k.bin"
    run rootcheck-$k py "python3 -I gen/rootcheck.py $k cert/root$k.bin"
  fi
  run benes-$k py "build/benes cert/m$k.bin $k $args"
  grep -q "^$expect" $LD/benes-$k.log && grep -q "sorted=1 4\*changes>=3b=1" $LD/benes-$k.log \
    || { echo "=== benes-$k: summary line does not match the PR 6 row ($expect)" | tee -a $S; exit 1; }
  { echo "# k = $k: regenerated data (untrusted; see NOTES.md). size bytes, sha256"
    echo "cert/m$k.bin $(stat -c %s cert/m$k.bin) $(sha256sum cert/m$k.bin | cut -d' ' -f1)"
    grep '^k=' $LD/benes-$k.log
    if [ -f $LD/rootgen-$k.log ] && python3 -I gen/mkk.py style3 $k; then
      echo "gen/root$k.spec $(stat -c %s gen/root$k.spec) $(sha256sum gen/root$k.spec | cut -d' ' -f1)"
      echo "cert/root$k.bin $(stat -c %s cert/root$k.bin) $(sha256sum cert/root$k.bin | cut -d' ' -f1)"
      grep -h '^rootgen\|^rootcheck' $LD/rootgen-$k.log $LD/rootcheck-$k.log
    fi; } > $LD/data-$k.txt
  # style 2 (k = 26 leg): the pack literals are written by gen/pack.c (untrusted) and read by #c6packf
  if grep -q '^#c6packf' C6K2/G${k}_pk.lean; then
    [ -f build/pack ] || run pack-cc py "cc -O2 -o build/pack gen/pack.c"
    rm -f cert/p${k}_*.bin
    run pack-$k py "build/pack cert/m$k.bin $k cert/p$k"
    for f in cert/p${k}_*.bin; do echo "$f $(stat -c %s $f) $(sha256sum $f | cut -d' ' -f1)"; done >> $LD/data-$k.txt
  fi
done
# 2-3. shared modules (skipped when KEEP=1 and already built)
for m in Core2 Split Roots FinSplit Split3 Gen; do
  [ "${KEEP:-0}" = 1 ] && [ -f build/C6K2/$m.olean ] || core $m
done
for m in Fields2 Bridge2; do
  [ "${KEEP:-0}" = 1 ] && [ -f build/C6K2/$m.olean ] || mathlib $m
done
# 4. per exponent
for k in $KS; do
  while read m kind; do
    if [ $kind = core ]; then core $m; else mathlib $m; fi
  done < <(python3 -I gen/mkk.py modules $k)
  { echo "# step 4 record of the run started $(head -1 $S | sed 's/.* start \([^ ]*\) .*/\1/')"
    echo "# literal oleans (module, size bytes, sha256; olean bytes are not guaranteed identical across rebuilds,"
    echo "# the [lit] lines below are the values themselves: bit length and residue mod 2^61-1)"
    for f in build/C6K2/G${k}_*.olean; do echo "$f $(stat -c %s $f) $(sha256sum $f | cut -d' ' -f1)"; done
    cat $LD/G${k}_*.log | grep '^\[lit\]\|^\[root\]'
    echo "build/C6K2 total for k=$k: $(du -cb build/C6K2/[GK]${k}_*.olean build/C6K2/Final$k.olean | tail -1 | cut -f1) bytes"; } >> $LD/data-$k.txt
done
# 5. Check*.lean (Check.lean: all exponents; Check26.lean: the k = 26 leg's 21 and 26) when every Final it imports
#    is built
for c in Check*.lean; do
  c=${c%.lean}
  if ! grep '^import C6K2.Final' $c.lean | sed 's/import //; s/\./\//; s/$/.olean/' | sed 's|^|build/|' | xargs ls > /dev/null 2>&1; then
    echo "$c SKIPPED: not every Final module imported by $c.lean is built" | tee -a $S
  else
    run $c mathlib "$LEAN -o build/$c.olean $c.lean"; BUILT="$BUILT $c"; REBUILT="$REBUILT $c"
  fi
done
# 6. leanchecker (Lean v4.36.0's kernel replay checker), one module per process
for m in $BUILT; do
  if done_before replay-$m && ! echo " $REBUILT " | grep -q " $m "; then
    echo "replay-$m RESUMED (exit 0 in an earlier run of this tag; module not rebuilt) $(date -u +%T)" | tee -a $S
    continue
  fi
  run replay-$m mathlib "leanchecker $m"
done
echo "=== axioms:" >> $S
grep -h "depends on axioms" $LD/Final*.log $LD/Check*.log 2>/dev/null >> $S
echo "=== disk: build/ $(du -sb build | cut -f1) bytes, cert/ $(du -sb cert | cut -f1) bytes, free $(df -k --output=avail /home | tail -1) kB" >> $S
echo "=== conj6k2 build OK end $(date -u +%FT%TZ)" | tee -a $S
