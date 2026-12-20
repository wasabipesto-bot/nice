#!/bin/bash
# usage: run.sh P1 P2 ...   (sequential, one process)
for P in "$@"; do m=$((8*P)); t=$((P/4)); ./ends $m 0 $((m+1)) $t > out_$P.txt 2>&1; done
