#!/bin/bash
# conj6full: assembly of the pinned `Niceness.conj6constructive` on eventeo. Usage (run detached, record the PID):
#   ./build.sh milestone   Conj6Full.Milestone (k = 22, 23, 25, 26 as hypotheses) + its leanchecker replay
#   ./build.sh final       Conj6Full.Main + Check.lean + leanchecker replay of Conj6Full.Main + forbidden scan
#   e.g.  setsid nohup ./build.sh final > logs/nohup-final.out 2>&1 < /dev/null & echo $! > logs/final.pid
# One Lean process at a time, each in the foreground of this script, nice 19, per-step timeout STEP_TIMEOUT
# (default 3000 s), in a systemd user scope with MemoryMax = available - 3 GB, MemorySwapMax = 0 (ulimit -v cannot
# hold the mmapped oleans: ~38 GiB of k = 27 literals). A step waits (up to MAXWAIT s, default 1800) until that cap
# is at least MINCAP_GB (default 10: the Mathlib glue modules importing the k = 27 literals need 9.8 GiB).
# LEAN_NAT_MAX_SIZE=8589934592 is set for every Lean process (as in conj6k2-27 for the k = 26/27 modules; a GMP
# size limit, not a logical setting).
#
# SEARCH PATH (exactly this, in this order; nothing from `lake`, no `lake build`, no `lake env`):
#   1. Mathlib v4.36.0 (fc4f59e5) and its dependencies, the build shared by every package involved
#      (each package's .lake/packages/mathlib links to $DS/mathlib);
#   2. the conjectures repository at rev 7eb2feab (NicenessConjectures.*), the build every package links to;
#   3. the lake builds of conj6a (F6A.*), conj6r (F6R.*), conj6x (F6X.*), conj6p (F6P.*): only their oleans,
#      replayed in their own audits, not rebuilt here;
#   4. lib/ in this package: a farm of SYMLINKS (no copies, no recompilation) to the oleans of the packages that
#      have no lake library and were built with `lean -o`:
#        lib/Witness.olean, lib/AtPin.olean, lib/F6W{3,5,6,7,13}.olean -> ../conj6w/build/…
#        lib/F6W{11,14,15}.olean                                     -> ../conj6w2/build/…
#        lib/C6K   -> ../conj6k/build/C6K        (the directory: C6K.*)
#        lib/C6K2  -> ../conj6k2-27/build/C6K2   (the directory: C6K2.*, k = 21, 22, 23, 25, 26, 27)
#      Module-name clashes resolved here, in the open: conj6w and conj6w2 both have top-level `Witness` and `AtPin`
#      (sources byte-identical, oleans byte-identical: checked below by sha256 at every run; the step stops if
#      they differ). The farm links conj6w's; conj6w2's copies are not on the path. The top-level `Check`
#      modules of conj6w, conj6w2, conj6k and the `Check*` of conj6k2-27 are not on the path at all. The three
#      conj6k2 clones (conj6k2, conj6k2-26, conj6k2-27) have the same module names; only conj6k2-27 is on the path.
#   5. build/ of this package (Conj6Full.*);
#   6. the toolchain's own lib (Init, Std, Lean).
set -u
cd "$(dirname "$(readlink -f "$0")")"
R=$HOME/research/leanc
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
LEAN=$TC/bin/lean
LEANCHECKER=$TC/bin/leanchecker
export PATH=$TC/bin:$PATH    # leanchecker calls `lean` by name (first run: "could not execute external process 'lean'")
DS=$R/digitsum-crude/.lake/packages
NC=$R/conj10/.lake/packages/niceness-conjectures/conjectures/lean/.lake/build/lib/lean
LP=""
for p in Cli batteries Qq aesop proofwidgets importGraph LeanSearchClient plausible mathlib; do
  LP="$LP:$DS/$p/.lake/build/lib/lean"
done
LP="${LP#:}:$NC"
for p in conj6a conj6r conj6x conj6p; do LP="$LP:$R/$p/.lake/build/lib/lean"; done
LP="$LP:$PWD/lib:$PWD/build:$TC/lib/lean"
export LEAN_NAT_MAX_SIZE=8589934592
STAGE=${1:-}
case "$STAGE" in milestone|final) ;; *) echo "usage: ./build.sh milestone|final"; exit 2;; esac
mkdir -p logs/$STAGE build/Conj6Full
LD=logs/$STAGE
S=$LD/summary.txt
MINCAP=$((${MINCAP_GB:-10}*1024*1024))   # kB
MAXW=${MAXWAIT:-1800}
STO=${STEP_TIMEOUT:-3000}
echo "=== conj6full $STAGE start $(date -u +%FT%TZ) host $(hostname) git $(git rev-parse HEAD 2>/dev/null) dirty=$(git status --porcelain --untracked-files=no 2>/dev/null | wc -l) mincap_gb=${MINCAP_GB:-10} LEAN_NAT_MAX_SIZE=$LEAN_NAT_MAX_SIZE" > $S
echo "pid $$" >> $S
echo "LEAN_PATH=$LP" >> $S

# the olean farm (symlinks only) and the clash check
w1=$R/audit-conj6full-deps/conj6w/build; w2=$R/audit-conj6full-deps/conj6w2/build
for m in Witness AtPin; do
  a=$(sha256sum < $w1/$m.olean); b=$(sha256sum < $w2/$m.olean)
  [ "$a" = "$b" ] || { echo "=== CLASH: $m.olean differs between conj6w and conj6w2; stop" | tee -a $S; exit 4; }
  echo "clash check $m.olean: conj6w = conj6w2 = ${a%% *}" >> $S
done
rm -rf lib; mkdir -p lib
for m in Witness AtPin F6W3 F6W5 F6W6 F6W7 F6W13; do ln -s $w1/$m.olean lib/$m.olean; done
for m in F6W11 F6W14 F6W15; do ln -s $w2/$m.olean lib/$m.olean; done
ln -s $R/audit-conj6full-deps/conj6k/build/C6K lib/C6K
ln -s $R/audit-conj6k2-27/build/C6K2 lib/C6K2
ls -l lib | sed 's/^/lib: /' >> $S

getcap() {
  local t=0
  while :; do
    avail=$(free -k | awk '/Mem:/{print $7}'); cap=$((avail - 3*1024*1024))
    [ $cap -ge $MINCAP ] && return 0
    [ $t -ge $MAXW ] && return 1
    sleep 15; t=$((t+15))
  done
}
fail=0
# run <step> <command…>
run() {
  local name=$1; shift
  local log=$LD/$name.log
  if ! getcap; then echo "$name SKIPPED: cap $cap kB below $MINCAP kB for $MAXW s" | tee -a $S; fail=1; return; fi
  echo "=== $name start $(date -u +%T) load $(cut -d' ' -f1 /proc/loadavg) avail_kB $avail cap_kB $cap disk_free $(df -k --output=avail /home | tail -1)kB LEAN_NAT_MAX_SIZE=$LEAN_NAT_MAX_SIZE" > $log
  echo "=== command: $*" >> $log
  systemd-run --user --scope --quiet -p MemoryMax=${cap}K -p MemorySwapMax=0 \
    nice -n 19 env LEAN_PATH=$LP LEAN_NAT_MAX_SIZE=$LEAN_NAT_MAX_SIZE timeout $STO python3 -I tools/wrap.py "$@" >> $log 2>&1
  local e=$?
  local bad=$(grep -ciE '\bsorry\b|error' $log)
  echo "$name exit $e $(grep '^=== wall' $log | tail -1 | sed 's/^=== //') cap_kB $cap sorry/error-lines $bad $(date -u +%T)" | tee -a $S
  if [ $e -ne 0 ] || [ $bad -ne 0 ]; then fail=1; fi
}

if [ $STAGE = milestone ]; then
  run Milestone $LEAN -o build/Conj6Full/Milestone.olean Conj6Full/Milestone.lean
  [ $fail = 0 ] && run replay-Milestone $LEANCHECKER Conj6Full.Milestone
  SRC="Conj6Full/Milestone.lean"
else
  run Main $LEAN -o build/Conj6Full/Main.olean Conj6Full/Main.lean
  [ $fail = 0 ] && run Check $LEAN Check.lean
  [ $fail = 0 ] && run replay-Main $LEANCHECKER Conj6Full.Main
  SRC="Conj6Full/Main.lean Check.lean"
fi
# forbidden constructs outside comments (the raw grep, comments included, is printed for the auditor)
grep -nE '\b(sorry|admit|native_decide|implemented_by|extern|opaque|axiom|unsafe|partial)\b' $SRC >> $S
if python3 -I tools/forbidden.py $SRC >> $S; then echo "forbidden exit 0" >> $S; else echo "forbidden exit 1" >> $S; fail=1; fi
echo "=== axioms:" >> $S
grep -h "depends on axioms" $LD/*.log >> $S
echo "=== disk free $(df -k --output=avail /home | tail -1) kB" >> $S
echo "=== conj6full $STAGE $([ $fail = 0 ] && echo OK || echo FAIL) end $(date -u +%FT%TZ)" | tee -a $S
echo "ALL DONE" >> $S
