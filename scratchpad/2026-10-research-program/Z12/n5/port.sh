#!/bin/bash
# N5 (ours): driver for the legs of the port. On eventeo, in ~/research/nice1-port.
# Usage: bash port.sh MODULE...      compile these modules (sorted into import order)
#        bash port.sh --stale        compile the modules listed in STALE.txt, in import order
# One Lean process at a time, under the shared lock ~/research/pr-lean.lock (flock -w 60), nice -n 10,
# 12 GiB memory cap. Bounded batch: no module is started once 420 s have passed, and each module gets
# timeout (560 s - elapsed), so one invocation ends within ten minutes; call again to continue.
# Before each module: stale.py --check refuses it if any of its transitive imports is stale (it would be
# loaded from the audit's build). After each module: done/<m>.rec (sha256 of the source compiled) on
# success, STALE.txt recomputed. Log port.log: time, module, exit, wall seconds, warnings. Stops at the
# first failure (exit 1). Exit 0: batch done; 2: nothing left to do.
R=$HOME/research/nice1-port
A=$HOME/research/nice1-audit
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
export LEAN_PATH="$(cat "$R/leanpath.txt"):$R/build:$A/build"
cd "$R" || exit 1
mkdir -p build logs done
python3 -I stale.py "$R" "$A" > /dev/null || exit 1
if [ "$1" = "--stale" ]; then cp STALE.txt want.txt; else printf '%s\n' "$@" > want.txt; fi
python3 -I stale.py "$R" "$A" --order want.txt > todo.txt || { cat todo.txt; exit 1; }
[ -s todo.txt ] || { echo "nothing to do"; exit 2; }
exec 9> "$HOME/research/pr-lean.lock"
flock -w 60 9 || { echo "lock busy"; exit 1; }
t_start=$(date +%s); n=0
while read -r m; do
  el=$(( $(date +%s) - t_start ))
  [ $el -ge 420 ] && { echo "batch budget used after $n modules; call again"; exit 0; }
  python3 -I stale.py "$R" "$A" --check "$m" > check.out || { cat check.out; echo "REFUSED $m" | tee -a port.log; exit 1; }
  rel=${m//.//}
  mkdir -p "build/$(dirname "$rel")" "logs/$(dirname "$rel")"
  rm -f "done/$m.rec"
  src_sha=$(sha256sum "tree/$rel.lean" | cut -d' ' -f1)
  t0=$(date +%s)
  ( cd tree && nice -n 10 systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
      timeout $(( 560 - el )) lean -o "$R/build/$rel.olean" "$rel.lean" < /dev/null > "$R/logs/$rel.log" 2>&1 )
  e=$?; t1=$(date +%s)
  w=$(grep -c "warning:" "logs/$rel.log")
  grep -qi "declaration uses .sorry" "logs/$rel.log" && e=99
  echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $m exit $e seconds $((t1-t0)) warnings $w" | tee -a port.log
  if [ $e -ne 0 ]; then
    rm -f "build/$rel.olean"; python3 -I stale.py "$R" "$A" > /dev/null
    grep -m8 -n "error" "logs/$rel.log"; echo "FAILED $m"; exit 1
  fi
  echo "$src_sha" > "done/$m.rec"
  python3 -I stale.py "$R" "$A" > /dev/null
  n=$((n+1))
done < todo.txt
echo "batch done: $n modules; stale now $(wc -l < STALE.txt)"
exit 0
