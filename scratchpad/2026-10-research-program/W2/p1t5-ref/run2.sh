#!/bin/bash
# run2.sh: two-cap checks at q = 1 mod 3 (b = 38, 62), level 6 counts (K = 7), the four-cap LP thresholds, the even route with the LP bound
cd ~/claude/p1t5-ref
nice -n 19 cc -O2 -o tree5b tree5.c || exit 1
nice -n 19 ./tree5b F 6 14 26 38 62 > out_twocap.txt 2>&1
nice -n 19 ./tree5b F 7 14 22 26 34 > out_K7.txt 2>&1
nice -n 19 python3 -I -c "import sys; sys.path.insert(0,\".\"); sys.argv=[\"lpq0\",\"3\",\"5\",\"7\"]; exec(open(\"lpq0.py\").read())" > out_lpq0.txt 2>&1
nice -n 19 python3 -I -c "import sys; sys.path.insert(0,\".\"); sys.argv=[\"ev\",\"6\",\"100001\"]; exec(open(\"evencheck.py\").read())" > out_even.txt 2>&1
date -u > run2.done
