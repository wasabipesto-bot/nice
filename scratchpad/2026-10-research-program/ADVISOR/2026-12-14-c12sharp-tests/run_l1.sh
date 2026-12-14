#!/bin/bash
cd ~/research/adv-c12sharp
while read M a N r t; do nice -n 10 timeout 900 ./lemma1 $M $a $N $r $t; done < lemma1.in > lemma1.out 2>&1
echo DONE >> lemma1.out
