#!/bin/bash
# XII-15 exp1 job on eventeo: sequential, one process at a time.
cd ~/research/xii15-exp
ulimit -v 2000000
log() { echo "$(date -u +%FT%TZ) $*" >> progress.txt; }
log "start pid=$$"
gcc -O2 -o c12pairs c12pairs.c -lm || { log "compile failed"; exit 1; }
nice -n 15 ./c12pairs brute 3001 20001 > brute_3001_20001.out; log "brute 3001-20001 rc=$?"
# pair list 1002 <= b <= 1000001 (m from 1001 to 10^6)
( grep -h '^P ' brute_101_3001.out brute_3001_20001.out | awk '$2>=1002 {print $2,$3,$4}'; cat pairs_20001_100001.txt pairs_100001_1e6.txt ) > pairs_1001_1e6.txt
log "pairs $(wc -l < pairs_1001_1e6.txt)"
nice -n 15 ./c12pairs analyse < pairs_1001_1e6.txt > an_1001_1e6.out; log "analyse rc=$?"
nice -n 15 ./c12pairs analyse 2000000 < fam_lo.txt > fam_lo_an.out; log "fam lo rc=$?"
nice -n 15 ./c12pairs analyse 2000000 < fam_2e6_1e8.txt > fam_2e6_1e8_an.out; log "fam 2e6-1e8 rc=$?"
for b in $(cat partner_sample_bases.txt); do nice -n 15 ./c12pairs brute $b $((b+1)) >> partner_sample.out; done; log "partner sample rc=$?"
nice -n 15 ./c12pairs analyse 2000000 < fam_1e8_1e9_every30.txt > fam_1e8_1e9_an.out; log "fam 1e8-1e9 rc=$?"
log "all done"
