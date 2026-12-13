#!/bin/bash
# One piece [lo, hi) of the bridge run. Skips a piece whose output already ends with "DONE lo hi".
# Appends "UTC-time lo hi rc=N secs=S" (or "... skip") to progress.txt.
cd "$(dirname "$0")" || exit 1
lo=$1; hi=$2
f=out/b_$(printf %08d "$lo")_$(printf %08d "$hi").out
if [ -f "$f" ] && [ "$(tail -1 "$f")" = "DONE $lo $hi" ]; then
  echo "$(date -u +%FT%TZ) $lo $hi skip" >> progress.txt; exit 0
fi
s=$(date +%s)
nice -n 10 ./bridge run "$lo" "$hi" > "$f.tmp"; rc=$?
if [ $rc -eq 0 ] && [ "$(tail -1 "$f.tmp")" = "DONE $lo $hi" ]; then mv "$f.tmp" "$f"; else [ $rc -eq 0 ] && rc=99; fi
echo "$(date -u +%FT%TZ) $lo $hi rc=$rc secs=$(( $(date +%s) - s ))" >> progress.txt
exit 0
