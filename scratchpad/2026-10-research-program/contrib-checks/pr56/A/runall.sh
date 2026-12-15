#!/bin/bash
ulimit -v 2000000
for i in 21 57 44 30 27 26; do nice -n 15 timeout 1500 python3 -I check56.py dispose $i > dispose$i.out 2>&1; echo "i=$i exit $?" >> runall.log; done
for i in 8 10; do nice -n 15 timeout 900 python3 -I small_brute.py $i > small$i.out 2>&1; echo "small $i exit $?" >> runall.log; done
echo ALLDONE >> runall.log
