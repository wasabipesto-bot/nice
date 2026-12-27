#!/bin/sh
# driver 1: exact all-pass and single-mask maxima, then the largest one-key classes; one process at a time
cd "$(dirname "$0")"
for b in 22 24 25 28 29 30; do
  timeout 900 nice -n 19 python3 -I allpass.py $b 30000000 >> run_1_allpass.out 2>&1
done
for b in 28 29 30 32 33 34 35 37 38 40; do
  timeout 600 nice -n 19 python3 -I classes.py $b >> run_1_classes.out 2>&1
done
echo done >> run_1_classes.out
