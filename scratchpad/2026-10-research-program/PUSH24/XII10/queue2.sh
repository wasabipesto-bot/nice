#!/bin/sh
# slot 2 on eventeo: one process at a time, after KT-B has finished
cd "$(dirname "$0")" || exit 1
until [ -f ktB.done ]; do sleep 20; done
cc -O2 -o probe probe.c || exit 1
echo "$(date -u +%T) start" > queue2.log
./probe run w < exc_digits.in > exc_probe.w.out
python3 -I probe_check.py wit exc_probe.w.out > exc_probe.verify 2>&1
echo "$(date -u +%T) exc verify done" >> queue2.log
python3 -I check.py ABCDEFGHIJKLM > check_main.out 2> check_main.err
echo "$(date -u +%T) check done" >> queue2.log
python3 -I ktC.py run > ktC.log 2>&1
echo "$(date -u +%T) ktC done" >> queue2.log
./bridge_cost.sh > bridge_cost.out 2>&1
echo "$(date -u +%T) cost done" >> queue2.log
python3 -I ktB_sum.py ktB.classes ktB_nomed.out ktB_med.out > ktB.summary 2> ktB_sum.err
echo "$(date -u +%T) ktB summary done" >> queue2.log
./ktBig.sh B
python3 -I ktB_sum.py ktB_big.classes ktB_big.out none.out noends > ktB_big.summary 2> ktB_big_sum.err
echo "$(date -u +%T) ktB big done" >> queue2.log
date -u > queue2.done
