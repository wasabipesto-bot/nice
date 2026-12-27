#!/bin/bash
# detached run 2 (sequential, one process at a time): local claim, products and H sieve, step (8) and (6), search
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
for b in 512 576 720 729 1000 1024 1296 2048 2187 2304; do timeout 300 ./prefix2 $b $b 0 1 >> out_prefix_case3.txt 2>&1; done
timeout 900 $PY -I -B local.py > out_local.txt 2>&1
timeout 600 $PY -I -B products.py > out_products.txt 2>&1
timeout 1200 $PY -I -B quad.py 192 150 > out_quad.txt 2>&1
for b in 256 360 420 480 504 512 540 600 630 720 729 840 960 1008 1024 1080 1260; do
  g=0; if [ $b -le 720 ]; then g=150; fi
  timeout 600 ./search $b $g >> out_search.txt 2>&1
done
echo done > run2.done
