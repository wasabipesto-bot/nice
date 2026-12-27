#!/bin/bash
# N13 (ours): compile one check file (no .olean kept) under the same conditions as fam.sh:
# the shared lock, nice -n 10, 12 GiB, timeout 560 s; logged in fam.log.
# Usage: bash check.sh fam|base FILE.lean   (fam: the working tree's build first, then the snapshot's;
#                                             base: the snapshot's build only, i.e. the port at 4b7358e)
R=$HOME/research/nice1-fam
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
if [ "$1" = "fam" ]; then export LEAN_PATH="$(cat "$R/leanpath.txt"):$R/build:$R/base/build"
else export LEAN_PATH="$(cat "$R/leanpath.txt"):$R/base/build"; fi
cd "$R" || exit 1
if [ "$1" = "fam" ]; then
  python3 -I stale.py "$R" "$R/base" > /dev/null
  for m in $(grep -o '^import [A-Za-z0-9_.]*' "$2" | cut -d' ' -f2); do
    grep -qx "$m" order.txt || continue
    python3 -I stale.py "$R" "$R/base" --check "$m" > check.out || { cat check.out; exit 1; }
    grep -qx "$m" STALE.txt && { echo "STALE import $m"; exit 1; }
  done
fi
exec 9> "$HOME/research/pr-lean.lock"
flock -w 60 9 || { echo "lock busy"; exit 1; }
out="${2%.lean}.$1.out"; t0=$(date +%s)
nice -n 10 systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
  timeout 560 lean "$2" < /dev/null > "$out" 2>&1
e=$?; t1=$(date +%s)
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) check($1) $2 exit $e seconds $((t1-t0))" | tee -a fam.log
exit $e
