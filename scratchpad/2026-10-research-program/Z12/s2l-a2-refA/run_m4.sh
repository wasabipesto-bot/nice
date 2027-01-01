#!/bin/sh
# Sequential referee run at nice 19; writes DONE at the end.
cd "$(dirname "$0")"
python3 -I r4_lemmaB.py 1000 > r4_lemmaB.out 2> r4.err
python3 -I r5_weyl.py > r5_weyl.out 2> r5.err
python3 -I r7_lemmaQ.py > r7_lemmaQ.out 2> r7.err
date -u > DONE
