#!/bin/bash
# run3.sh: waits for the b=23 full-depth run (PID given) to end, then deeper prime runs, then run2.sh. Sequential.
cd ~/research/agenda-check-b
while kill -0 $1 2>/dev/null; do sleep 5; done
{
for spec in "29 8" "31 8" "37 6"; do set -- $spec; s=$(date +%s); timeout 540 nice -n 15 ./tree $1 $2 0; echo "rc=$? b=$1 K=$2 check=0 secs=$(( $(date +%s)-s ))"; done
echo ALLDONE
} > out_primes2.txt 2>&1
./run2.sh
