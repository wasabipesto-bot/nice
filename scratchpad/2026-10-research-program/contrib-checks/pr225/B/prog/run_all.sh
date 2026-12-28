#!/bin/bash
# one process at a time, sequential; marker at the end
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
for job in "tree.py main" "tree.py full" "tree.py mutants" "delta.py" "deadline.py" "leaves.py"; do
  set -- $job
  out="out_${1%.py}_${2:-run}.txt"
  echo "start $job $(date -u)" > "$out"
  nice -n 19 $PY -I -B $job >> "$out" 2>&1
  echo "exit $? $(date -u)" >> "$out"
done
touch DONE
