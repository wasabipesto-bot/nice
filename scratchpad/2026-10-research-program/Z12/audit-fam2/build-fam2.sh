#!/bin/bash
# Second FAM audit (ours, copied from audit-fam/build-fam.sh; only the directory changed, and the PID written to driver.pid): compile every module of src/ (git archive of nice1-fam at 984c6ba) in the order of order.txt (the builders' order file, checked by our order_check.py against the imports),
# one Lean process at a time, each compile under the shared lock ~/research/pr-lean.lock,
# nice -n 10, a 12 GiB systemd memory cap without swap, timeout 7200. LEAN_PATH = the Mathlib packages of the earlier
# audit (leanpath.txt, copied) and OUR build/ only. No lake command. One log line per module in build.log:
# UTC time, module, exit code, seconds, warning count, sha256 prefix of the source. Continues after a failure.
# End marker: file END = "ALL-DONE <time> failures <n>" (also the last line of build.log).
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin:$PATH
R=$HOME/research/nice1-fam-audit2
cd "$R/src" || exit 1
export LEAN_PATH="$(cat "$R/leanpath.txt"):$R/build"
mkdir -p "$R/build" "$R/logs"
exec >> "$R/build.log" 2>&1
echo $$ > "$R/driver.pid"
echo "start $(date -u +%Y-%m-%dT%H:%M:%SZ) pid $$ $(lean --version | head -1) modules $(wc -l < "$R/order.txt") LEAN_PATH=$LEAN_PATH"
fail=0
while read -r m; do
  rel=${m//.//}
  mkdir -p "$R/build/$(dirname "$rel")" "$R/logs/$(dirname "$rel")"
  t0=$(date +%s)
  flock "$HOME/research/pr-lean.lock" nice -n 10 python3 -I "$R/wrap.py" \
    systemd-run --user --scope -q -p MemoryMax=12G -p MemorySwapMax=0 \
    timeout 7200 lean -o "$R/build/$rel.olean" "$rel.lean" < /dev/null > "$R/logs/$rel.log" 2>&1
  e=$?
  t1=$(date +%s)
  w=$(grep -c "warning" "$R/logs/$rel.log")
  echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $m exit $e seconds $((t1-t0)) warnings $w sha256 $(sha256sum "$rel.lean" | cut -c1-16) [$(tail -1 "$R/logs/$rel.log" | sed 's/^=== //')]"
  [ $e -ne 0 ] && { fail=$((fail+1)); grep -m5 -n "error" "$R/logs/$rel.log"; }
done < "$R/order.txt"
echo "ALL-DONE $(date -u +%Y-%m-%dT%H:%M:%SZ) failures $fail"
echo "ALL-DONE $(date -u +%Y-%m-%dT%H:%M:%SZ) failures $fail" > "$R/END"
