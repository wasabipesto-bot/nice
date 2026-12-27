cd ~/claude/contrib-check-pr188-b
for b in 2 3 4 5 6 7 8 9 10 11 12 13; do ./step $b 2; done > step.out
for b in 2 3 4 5 6; do ./step $b 3; done >> step.out
for b in 2 3 4 5 6 7 8 9 10 11 12; do ./step $b 1; done > step_s1_mutant.out
for b in 13 14 15 16 18 20 21 24 30; do ./sec1 $b 2; done > sec1_big.out
for b in 5 6 7 8 9 10; do ./sec1 $b 3; done >> sec1_big.out
for b in 2 3 4 5; do ./sec1 $b 4; done >> sec1_big.out
date -u > run1.done
