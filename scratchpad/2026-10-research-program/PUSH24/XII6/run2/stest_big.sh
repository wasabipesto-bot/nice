#!/bin/sh
# run2: sieve soundness at large bases: every digit's sieve decision (low and high side) against its exact end
# (definitional routines of c12_128), at cut ceil(num m / den).  Two lists, run as two processes.
cd ~/claude/c12-run2
if [ "$1" = A ]; then L="1000109:1:10 1000125:1:16 2000002:1:10 4000004:1:10 9437185:1:10"; elif [ "$1" = B ]; then L="14821685:1:10 15947938:1:16"; else L="15947938:1:16"; fi
date -u > stest_big_$1.log
for t in $L; do b=${t%%:*}; r=${t#*:}; n=${r%%:*}; d=${r#*:}
  ./c12x stest $b $b $n $d >> stest_big_$1.log 2>&1
done
date -u >> stest_big_$1.log
echo "all done" >> stest_big_$1.log
