#!/bin/bash
# referee B, test 2 continued (after the a + c = m words proved slow): one process at a time
cd ~/research/xii8-refB
while kill -0 477562 2>/dev/null; do sleep 5; done
P="nice -n 10 timeout"
{
date -u
$P 600 python3 -I t2_concl.py 9 40 gen 81937 177841 224629 241429 264403
$P 600 python3 -I t2_concl.py 9 40 fam 234917 236549 236699 256307 266477
date -u
echo FULL
$P 400 python3 -I t2_concl.py 8 1 gen 48407
$P 400 python3 -I t2_concl.py 9 1 gen 74293
$P 500 python3 -I t2_concl.py 3 1 gen 344479
date -u
echo DONE
} > t3.out 2>&1
