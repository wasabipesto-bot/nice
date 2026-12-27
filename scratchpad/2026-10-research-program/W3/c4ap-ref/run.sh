#!/bin/sh
cd "$HOME/claude/c4ap-ref" || exit 1
for job in "tz3all 1410" "tz3 1830" "scan 4000"; do
  echo "== $job"
  timeout 1500 nice -n 19 python3 -I ref.py $job
done
echo done
