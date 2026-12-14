#!/bin/sh
# slot 1 on eventeo: after KT-A has finished
cd "$(dirname "$0")" || exit 1
until tail -1 ktA.out 2>/dev/null | grep -q '^KTA-END'; do sleep 20; done
echo "$(date -u +%T) start" > queue1.log
python3 -I ktA_sum.py ktA.out > ktA.summary 2> ktA_sum.err
echo "$(date -u +%T) ktA summary done" >> queue1.log
./ktBig.sh A
python3 -I ktA_sum.py ktA_big.out > ktA_big.summary 2> ktA_big_sum.err
echo "$(date -u +%T) ktA big done" >> queue1.log
date -u > queue1.done
