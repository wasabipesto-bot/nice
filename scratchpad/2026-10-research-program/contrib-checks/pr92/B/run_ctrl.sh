#!/bin/bash
# one process at a time: candidates (python), then exact ends (C)
cd ~/claude/contrib-check-pr92-b
for m in "$@"; do
  nice -n 19 /opt/homebrew/bin/python3 -I cand.py $m 300 $m > cand_$m.txt 2> sum_$m.txt
  cut -d' ' -f1 cand_$m.txt | nice -n 19 ./ends list $m > ends_$m.txt
  echo "done $m $(date -u +%T)"
done
