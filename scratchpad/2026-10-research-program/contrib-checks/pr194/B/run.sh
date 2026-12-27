#!/bin/bash
# referee B, PR 194: sequential, one process at a time
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
timeout 600 $PY -I -B prod10.py > out_prod10.txt 2>&1
timeout 1500 $PY -I -B vec.py 60 > out_vec.txt 2>&1
for b in 1440 1680 2160 2520; do timeout 900 ./search $b 0 >> out_search.txt 2>&1; done
echo done > run.done
