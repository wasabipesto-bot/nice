#!/bin/bash
# XII-15 exp2 second driver: waits for driver.sh to finish (no compute while waiting), then one process at a time.
cd ~/research/xii15-exp2
ulimit -v 2000000
while ! grep -q "all done" progress.txt; do sleep 30; done
echo "start2 $(date -u +%FT%TZ) pid=$$" >> progress.txt
nice -n 15 ./classdig < cls_bases.txt > cls.out 2>&1; echo "classdig rc=$? $(date -u +%FT%TZ)" >> progress.txt
( awk '$1=="C"{print $2, $3}' cls.out; cat wd_slow_bx.txt ) | sort -n -k1,1 -k2,2 -u | nice -n 15 ./bridge2n endslist > ends_cls.out 2>&1; echo "endslist rc=$? $(date -u +%FT%TZ)" >> progress.txt
nice -n 15 ./bridge2n list 3 40 < ext_bases.txt > ext.out 2>&1; echo "ext rc=$? $(date -u +%FT%TZ)" >> progress.txt
echo "all2 done $(date -u +%FT%TZ)" >> progress.txt
