#!/bin/bash
# builder C: sequential compiles of the leaf proof files (each through compile.sh, under the lock)
cd ~/research/f12s-r6
for f in R6Leaves69_6 R6Leaves69_7 R6Leaves69_8 R6Leaves69_9 R6Leaves69_10 R6Leaves69_11 R6Leaves69_12 R6Leaves69_13 R6Leaves69_14 R6Leaves69; do
  ./compile.sh $f 2>&1 | grep -E "^(START|EXIT|END|peak)|error|axioms" | tr "\n" " "; echo $f
done
echo ALLDONE
