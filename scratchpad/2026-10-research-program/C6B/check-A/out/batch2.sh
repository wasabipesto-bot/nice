#!/bin/bash
# Checker A batch 2 on the M4: wait for the running k=27 A2 (PID 13108), then 27 A1 with formulas.
cd ~/claude/c6b-check-a
PY="nice -n 19 env PYTHONDONTWRITEBYTECODE=1 /Users/justin/claude/line-a/venv/bin/python -B"
while kill -0 13108 2>/dev/null; do sleep 5; done
date -u >> batch.log; echo "27 A2 finished" >> batch.log
$PY exact.py 27 A1 > ex27A1.txt 2>&1; date -u >> batch.log; echo "done 27 A1" >> batch.log
echo BATCH2DONE >> batch.log
