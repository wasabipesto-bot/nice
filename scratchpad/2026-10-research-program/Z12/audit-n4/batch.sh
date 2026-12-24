#!/bin/bash
# N4 audit (auditor's own script). Compiles the modules given as arguments ONE at a time, in the
# order given, each under the shared lock ~/research/pr-lean.lock. The package's compiled modules
# are READ from ~/research/nice1-audit/build through LEAN_PATH; everything this script writes is
# under ~/research/n4-audit. The batch holds ~/research/n4-audit/batch.lock for its whole run, so
# that the auditor can block on that lock once instead of polling. Stops at the first failure.
R=$HOME/research/n4-audit
cd "$R/src" || exit 1
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$HOME/research/nice1-audit/leanpath.txt"):$HOME/research/nice1-audit/build:$R/build"
exec 9>"$R/batch.lock"
flock 9
echo "BATCH START $(date -u +%FT%TZ) pid $$ modules: $*" >> "$R/run.log"
echo "LEAN_PATH=$LEAN_PATH" >> "$R/run.log"
for F in "$@"; do
  mkdir -p "$R/build/$(dirname "$F")" "$R/logs/$(dirname "$F")"
  echo "QUEUED $F $(date -u +%FT%TZ) sha256 $(sha256sum "$F.lean" | cut -d' ' -f1)" >> "$R/run.log"
  flock "$HOME/research/pr-lean.lock" nice -n 19 python3 -I "$R/wrap.py" "$R" "$F" >> "$R/run.log" 2>&1
  if [ "$(tail -n 1 "$R/run.log")" != "EXIT 0 $F" ]; then
    echo "BATCH STOP at $F $(date -u +%FT%TZ)" >> "$R/run.log"
    exit 1
  fi
done
echo "BATCH END $(date -u +%FT%TZ)" >> "$R/run.log"
