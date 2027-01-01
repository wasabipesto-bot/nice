#!/bin/bash
# E2L audit (own): compile ONE Lean file, in the foreground, under the shared lock, nice 10, 12 GiB cap without swap,
# timeout (default 540 s, always under ten minutes). LEAN_PATH = the Mathlib packages (leanpath.txt, copied from the
# second family audit) + OUR output directory build/ + the second family audit's fresh build of 984c6ba (read only).
# Our build/ comes first: Lean resolves every Fam.* module in the first LEAN_PATH directory that has a Fam/ folder,
# so build/Fam/ holds read-only symbolic links to the base build's twelve Fam/*.olean and our two new .olean files.
# usage: lean-e2l.sh <dir> <file.lean relative to dir> <log> [olean output] [timeout s]
A=$HOME/research/nice1-e2l-audit
B=$HOME/research/nice1-fam-audit2
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$A/leanpath.txt"):$A/build:$B/build"
cd "$1" || exit 1
O=()
[ -n "${4:-}" ] && O=(-o "$4")
t0=$(date +%s)
flock -w 120 "$HOME/research/pr-lean.lock" nice -n 10 python3 -I "$A/wrap.py" \
  systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 timeout ${5:-540} lean "${O[@]}" "$2" \
  < /dev/null > "$3" 2>&1
e=$?
t1=$(date +%s)
echo "$(date -u +%FT%TZ) $2 exit $e seconds $((t1-t0)) warnings $(grep -c 'warning:' "$3") errors $(grep -c 'error' "$3") sorry $(grep -c "declaration uses 'sorry'" "$3")"
