#!/bin/bash
# referee B, test 2 on eventeo: one process at a time, nice 10, each step under timeout
cd ~/research/xii8-refB
P="nice -n 10 timeout"
{
date -u
$P 600 python3 -I t2_concl.py 3 40 gen 354997 528763 627511 700081 782911
$P 600 python3 -I t2_concl.py 3 40 fam 441479 507317 641929 733751 867803
$P 600 python3 -I t2_concl.py 8 40 gen 53717 65563 80071 128257 169049
$P 600 python3 -I t2_concl.py 8 40 fam 115099 115421 130223 163129 172933
$P 600 python3 -I t2_concl.py 9 40 gen 81937 177841 224629 241429 264403
$P 600 python3 -I t2_concl.py 9 40 fam 234917 236549 236699 256307 266477
date -u
echo FULL
$P 900 python3 -I t2_concl.py 9 1 fam 118967
$P 900 python3 -I t2_concl.py 8 1 gen 48407
$P 900 python3 -I t2_concl.py 8 1 fam 80429
$P 900 python3 -I t2_concl.py 9 1 gen 74293
$P 900 python3 -I t2_concl.py 3 1 fam 374849
$P 900 python3 -I t2_concl.py 3 1 gen 344479
date -u
echo DONE
} > t2.out 2>&1
