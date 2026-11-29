#!/bin/bash
# ref.sh <name> <threads>: the CPU reference on one interval of intervals.txt (nice 19), output runs/<name>.ref
set -e
cd "$(dirname "$0")"
read -r name b lo hi < <(grep "^$1 " intervals.txt)
BIN=$HOME/projects/nice/.worktrees/mo-brute/target-brute/release/examples/mo_brute_ref
nice -n 19 "$BIN" "$b" "$lo" "$hi" "$2" "runs/$name.ref" 2> "runs/$name.ref.log"
