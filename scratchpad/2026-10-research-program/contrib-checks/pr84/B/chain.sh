#!/bin/sh
cd ~/claude/contrib-check-pr84-b
nice -n 19 ./arcs_b above 2 40 > above.out 2> above.err
for h in 2 3 4 5 6; do nice -n 19 ./arcs_b below $h 1 >> below.out 2>> below.err; done
h=7; while [ $h -le 40 ]; do nice -n 19 ./arcs_b below $h 0 >> below.out 2>> below.err; h=$((h+1)); done
nice -n 19 ./arcs_b prop6 > prop6.out 2> prop6.err
echo CHAIN-DONE > chain.done
