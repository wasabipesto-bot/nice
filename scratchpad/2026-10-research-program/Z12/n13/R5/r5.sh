#!/bin/bash
# N13-R5 pilot (ours, adapted from side leg B2s's b2s.sh): compile one check file of this side
# directory against the tree's build and the snapshot (read-only, as check.sh does) and the
# contributed linear-guard oleans of the compile of 2026-12-27 (read-only). No .olean is written.
# Waits for the shared lock at most 330 s; nice -n 10, 12 GiB, lean timeout 240 s.
# Usage (on the builder, in ~/research/nice1-fam/side/R5): bash r5.sh R5Pilot.lean
D=$HOME/research/nice1-fam/side/R5
R=$HOME/research/nice1-fam
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$R/leanpath.txt"):$R/build:$R/base/build:$HOME/research/compile1227d/build"
cd "$D" || exit 1
f="$1"; mkdir -p logs; log="logs/${f%.lean}.log"
exec 9> "$HOME/research/pr-lean.lock"
w0=$(date +%s)
flock -w 330 9 || { echo "lock busy"; exit 1; }
t0=$(date +%s)
nice -n 10 systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
  timeout 240 lean "$f" < /dev/null > "$log" 2>&1
e=$?; t1=$(date +%s)
grep -q "declaration uses 'sorry'" "$log" && e=99
cat "$log"
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $f exit $e seconds $((t1-t0)) lockwait $((t0-w0))" | tee -a r5.log
exit $e
