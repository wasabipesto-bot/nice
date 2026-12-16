#!/bin/bash
# XII-15 exp2 driver: one process at a time, nice 15, 2 GB address space.
cd ~/research/xii15-exp2
ulimit -v 2000000
echo "start $(date -u +%FT%TZ) pid=$$" >> progress.txt
nice -n 15 ./bridge2 run 1002 30002 3 40 > all_1001_30000.out 2>&1; echo "all_1001_30000 rc=$? $(date -u +%FT%TZ)" >> progress.txt
nice -n 15 ./bridge2 list 3 40 < fam_bases.txt > fam.out 2>&1; echo "fam rc=$? $(date -u +%FT%TZ)" >> progress.txt
seq 1006 5 200001 | nice -n 15 ./bridge2 list 3 40 > five_1005_2e5.out 2>&1; echo "five rc=$? $(date -u +%FT%TZ)" >> progress.txt
echo "all done $(date -u +%FT%TZ)" >> progress.txt
