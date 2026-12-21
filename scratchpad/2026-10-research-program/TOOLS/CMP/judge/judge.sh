#!/bin/bash
# judge.sh TAG THEOREM: run the toolchain's `lake comparator` (v4.36.0; the leanprover/comparator code merged
# into Lake) on two exports, nothing built: challenge = out/challenge.ndjson (Challenge.lean, statements with
# sorry), solution = out/TAG.ndjson (our export of the package's theorem). Writes out/TAG.judge.log.
set -u
TAG=$1; THM=$2
J=$HOME/research/cmp/judge; OUT=$HOME/research/cmp/out
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0
export PATH=$TC/bin:$PATH
cat > $J/comparator-$TAG.json <<CFG
{"challenge_module": "Challenge", "solution_module": "Solution", "theorem_names": ["$THM"],
 "permitted_axioms": ["propext", "Quot.sound", "Classical.choice"]}
CFG
cd $J
echo "judge $TAG $THM start $(date -u +%FT%TZ)" > $OUT/$TAG.judge.log
flock $HOME/research/pr-lean.lock nice -n 10 python3 -I $HOME/research/cmp/measure.py timeout 3000 \
  lake comparator --config comparator-$TAG.json --challenge-from-export $OUT/challenge.ndjson \
  --solution-from-export $OUT/$TAG.ndjson >> $OUT/$TAG.judge.log 2>&1
echo "exit $? end $(date -u +%FT%TZ)" >> $OUT/$TAG.judge.log
# Exports for the comparator must also hold the kernel's built-in constants and the Quot package
# (comparator's primitiveTargets/builtinTargets); export them with:
#   ./export.sh TAG-j LEAN_PATH MODULE THEOREM $(cat judge/extra-targets.txt)
