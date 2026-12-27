#!/bin/bash
# N13 side leg BCs (ours): compile one file of this side leg against Mathlib and the snapshot base/ only.
# Adapted from side leg B3a's wrapper. Same conditions as the line's driver: the shared lock (wait at most 60 s),
# nice -n 10, 12 GiB, timeout 560 s. Never reads tree/.
# Usage (on the builder, in ~/research/nice1-fam/side/BCs):
#   bash bcs.sh Fam/Clear.lean   -> writes build/Fam/Clear.olean (importable as Fam.Clear)
#   bash bcs.sh Check.lean       -> check file, no output kept
# A `sorry` in the output counts as a failure. One line per compile in bcs.log.
D=$HOME/research/nice1-fam/side/BCs
R=$HOME/research/nice1-fam
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$R/leanpath.txt"):$D/build:$R/base/build"
cd "$D" || exit 1
f="$1"; rel="${f%.lean}"
case "$rel" in Fam/*) mkdir -p "build/$(dirname "$rel")"; oarg=(-o "build/$rel.olean");; *) oarg=();; esac
mkdir -p logs
exec 9> "$HOME/research/pr-lean.lock"
flock -w 60 9 || { echo "lock busy"; echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $f lock busy" >> bcs.log; exit 1; }
t0=$(date +%s)
nice -n 10 systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
  timeout 560 lean "${oarg[@]}" "$f" < /dev/null > "logs/${rel//\//_}.log" 2>&1
e=$?; t1=$(date +%s)
grep -q "declaration uses 'sorry'" "logs/${rel//\//_}.log" && e=99
cat "logs/${rel//\//_}.log"
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $f exit $e seconds $((t1-t0))" | tee -a bcs.log
exit $e
