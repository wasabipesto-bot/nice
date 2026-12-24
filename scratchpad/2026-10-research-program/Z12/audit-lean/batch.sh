#!/bin/bash
# R3 audit (ours): one batch under the shared Lean lock (the caller holds the lock: flock <lock> bash batch.sh).
# Compiles pending modules of order.txt in order, one Lean process at a time: at most 8 modules, and no new module
# is started once 150 s have passed since the batch began. Exit 0: batch done, more may be pending; 2: nothing
# pending; 1: a compile failed (END is written).
R=$HOME/research/nice1-audit
cd "$R/tree" || exit 1
t_lock=$(date +%s); k=0; pending=0
while read -r m; do
  [ -f "$R/done/$m.ok" ] && continue
  pending=1
  [ $k -ge 8 ] && break
  [ $(( $(date +%s) - t_lock )) -ge 150 ] && break
  rel=${m//.//}
  mkdir -p "$R/build/$(dirname "$rel")" "$R/logs/$(dirname "$rel")"
  t0=$(date +%s)
  nice -n 19 python3 -I "$R/tools/wrap.py" \
    systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
    timeout 7200 lean -o "$R/build/$rel.olean" "$rel.lean" < /dev/null > "$R/logs/$rel.log" 2>&1
  e=$?
  t1=$(date +%s)
  echo "$(date -u +%H:%M:%SZ) $m exit $e seconds $((t1-t0)) sha256 $(sha256sum "$rel.lean" | cut -c1-16) [$(tail -1 "$R/logs/$rel.log" | sed 's/^=== //')]"
  if [ $e -ne 0 ]; then
    grep -m5 -n "error" "$R/logs/$rel.log"
    echo "FAILED $m"; echo "FAILED $m $(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$R/END"; exit 1
  fi
  if grep -qi "declaration uses .sorry" "$R/logs/$rel.log"; then
    echo "SORRY in $m"; echo "FAILED $m (sorry) $(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$R/END"; exit 1
  fi
  touch "$R/done/$m.ok"
  k=$((k+1))
done < "$R/order.txt"
[ $pending -eq 0 ] && exit 2
exit 0
