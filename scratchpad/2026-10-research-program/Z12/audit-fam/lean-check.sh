#!/bin/bash
# FAM audit (ours, copied from audit-n5b/lean-check.sh, directory changed): compile one check file (no -o) against a build, under the shared lock, nice 10, 12 GiB cap, 560 s.
# usage: lean-check.sh <file.lean> <build dir> <log>
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat $HOME/research/nice1-fam-audit/leanpath.txt):$2"
cd "$(dirname "$1")"
flock -w 120 "$HOME/research/pr-lean.lock" nice -n 10 python3 -I "$HOME/research/nice1-fam-audit/wrap.py" \
  systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 timeout 560 lean "$(basename "$1")" < /dev/null > "$3" 2>&1
echo "exit $? $(date -u +%FT%TZ)"
