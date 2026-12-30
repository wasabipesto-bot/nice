#!/bin/bash
# Second FAM audit (own): compile one check file (no -o) against OUR fresh build only, under the shared lock,
# nice 10, 12 GiB cap without swap, 560 s. usage: lean-check2.sh <file.lean> <log> [timeout s]
R=$HOME/research/nice1-fam-audit2
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$R/leanpath.txt"):$R/build"
cd "$(dirname "$1")" || exit 1
flock -w 120 "$HOME/research/pr-lean.lock" nice -n 10 python3 -I "$R/wrap.py" \
  systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 timeout ${3:-560} lean "$(basename "$1")" < /dev/null > "$2" 2>&1
echo "exit $? $(date -u +%FT%TZ)"
