#!/bin/bash
# usage: skchain14.sh LOG Module...
# (compile.sh itself always exits 0: the exit code of lean is read from its line EXIT.)
# Compiles the modules one after the other through ~/research/f12s-r6/compile.sh (each call takes the shared lock
# and has its own limit of 900 s) and stops at the first failure.  Lines in LOG:
#   DONE <Module> EXIT <n> wall_s <s> <UTC time>      then CHAIN_DONE or CHAIN_STOPPED <Module>
# Every process is written to LOG.pids before it works ("PID chain <pid>", "PID compile <pid> <Module>") and
# marked "GONE" after; to stop the chain, kill the PIDs of that file that have no GONE line, the chain first.
LOG=$1; shift
echo "PID chain $$ $(date -u +%H:%M:%SZ)" >> "$LOG.pids"
for M in "$@"; do
  t0=$(date +%s)
  "$HOME/research/f12s-r6/compile.sh" "$M" > "$LOG.$M.out" 2>&1 &
  C=$!
  echo "PID compile $C $M $(date -u +%H:%M:%SZ)" >> "$LOG.pids"
  wait $C
  X=$(grep -m1 "^EXIT" "$LOG.$M.out" | awk "{print \$2}"); X=${X:-99}
  echo "GONE compile $C $M $(date -u +%H:%M:%SZ)" >> "$LOG.pids"
  echo "DONE $M EXIT $X wall_s $(( $(date +%s) - t0 )) $(date -u +%H:%M:%SZ)" >> "$LOG"
  if [ $X -ne 0 ]; then
    echo "CHAIN_STOPPED $M $(date -u +%H:%M:%SZ)" >> "$LOG"
    echo "GONE chain $$ $(date -u +%H:%M:%SZ)" >> "$LOG.pids"
    exit 1
  fi
done
echo "CHAIN_DONE $(date -u +%H:%M:%SZ)" >> "$LOG"
echo "GONE chain $$ $(date -u +%H:%M:%SZ)" >> "$LOG.pids"
