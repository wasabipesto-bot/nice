#!/bin/bash
# Checker A batch 3 on the M4: after batch 2 (PID 13262), lean runs: 25 A2 (validates the lean path), 29 A2, 29 A1.
cd ~/claude/c6b-check-a
PY="nice -n 19 env PYTHONDONTWRITEBYTECODE=1 /Users/justin/claude/line-a/venv/bin/python -B"
while kill -0 13262 2>/dev/null; do sleep 5; done
$PY exact.py 25 A2 lean > ex25A2_lean.txt 2>&1; date -u >> batch.log; echo "done 25 A2 lean" >> batch.log
for w in A2 A1; do
  while true; do
    fr=$(vm_stat | awk '/Pages free/ {f=$3} /Pages inactive/ {i=$3} END {print (f+i)*16384}')
    if [ "${fr%.*}" -gt 7000000000 ]; then break; fi
    sleep 20
  done
  date -u >> batch.log; echo "start 29 $w avail=$fr" >> batch.log
  $PY exact.py 29 $w lean > ex29${w}.txt 2>&1; date -u >> batch.log; echo "done 29 $w" >> batch.log
done
echo BATCH3DONE >> batch.log
