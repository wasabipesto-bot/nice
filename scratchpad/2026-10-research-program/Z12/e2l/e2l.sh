#!/bin/bash
# E2L-LEAN (ours, adapted from side leg B2s's b2s.sh and the R5 pilot's r5.sh): compile one file of
# this side folder against Mathlib, the tree's build and the snapshot (read-only, as check.sh does).
# Modules Fam/*.lean write their .olean under this folder's build/ only; check files write nothing.
# Shared lock (wait at most 300 s), nice -n 10, 12 GiB, lean timeout 240 s. `sorry` counts as failure.
# Usage (on the builder, in ~/research/nice1-fam/side/E2L): bash e2l.sh Fam/Common.lean
D=$HOME/research/nice1-fam/side/E2L
R=$HOME/research/nice1-fam
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$R/leanpath.txt"):$D/build:$R/build:$R/base/build"
cd "$D" || exit 1
f="$1"; rel="${f%.lean}"
case "$rel" in
  Fam/*) mkdir -p "build/$(dirname "$rel")"; oarg=(-o "build/$rel.olean");;
  *) oarg=();;
esac
mkdir -p logs; log="logs/${rel//\//_}.log"
exec 9> "$HOME/research/pr-lean.lock"
w0=$(date +%s)
flock -w 300 9 || { echo "lock busy"; exit 1; }
t0=$(date +%s)
nice -n 10 systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
  timeout 240 lean "${oarg[@]}" "$f" < /dev/null > "$log" 2>&1
e=$?; t1=$(date +%s)
grep -q "declaration uses 'sorry'" "$log" && e=99
cat "$log"
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $f exit $e seconds $((t1-t0)) lockwait $((t0-w0))" | tee -a e2l.log
exit $e
