#!/bin/bash
# detached run 1: prefix tests 61..300 (all pairs up to 100, (3)-case pairs above)
cd "$(dirname "$0")"
timeout 1500 ./prefix 61 300 100 > out_prefix_61_300.txt 2>&1
echo done > run1.done
