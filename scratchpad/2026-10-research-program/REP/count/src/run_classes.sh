#!/usr/bin/env bash
# usage: run_classes.sh <counter-binary> <ranges.csv> <bmin> <bmax> <threads> <outdir> <which: pm|eq>
# pm: classes T=b-1 and T=b+1; eq: class T=b. xthresh = b-4 (extreme candidates). Logs wall time per class.
set -euo pipefail
BIN=$1; R=$2; bmin=$3; bmax=$4; NT=$5; OUT=$6; WH=$7
mkdir -p "$OUT"
awk -F, 'NR>1' "$R" | while IFS=, read b T lo hi N; do
  [ "$b" -ge "$bmin" ] && [ "$b" -le "$bmax" ] || continue
  if [ "$WH" = pm ]; then [ "$T" -eq $((b-1)) ] || [ "$T" -eq $((b+1)) ] || continue; else [ "$T" -eq "$b" ] || continue; fi
  [ "$N" -gt 0 ] || { echo "EMPTY,$b,$T" >> "$OUT/timing.csv"; continue; }
  t0=$(date +%s)
  "$BIN" hist "$b" "$T" "$lo" "$hi" "$NT" $((b-4)) > "$OUT/raw_${b}_${T}.txt"
  t1=$(date +%s)
  echo "TIME,$b,$T,$N,$((t1-t0)),$(hostname -s),$NT" >> "$OUT/timing.csv"
done
echo DONE >> "$OUT/timing.csv"
