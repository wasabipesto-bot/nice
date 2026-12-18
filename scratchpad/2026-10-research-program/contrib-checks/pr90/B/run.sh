#!/bin/sh
# usage: run.sh SET NRAND   (runs gen then ends, sequentially, one compute process at a time)
S=$1; NR=$2
/opt/homebrew/bin/python3 -I gen.py $S 7 $NR > jobs_$S.txt 2> gen_$S.err
./ends < jobs_$S.txt > out_$S.txt
./ends < class_$S.txt > outcls_$S.txt
echo done > done_$S
