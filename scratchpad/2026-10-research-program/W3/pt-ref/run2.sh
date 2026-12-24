#!/bin/bash
# one process at a time, in sequence
cd ~/claude/w3-ptref || exit 1
python3 -I t2.py 4999 5011 > t2_big.txt 2> t2_big.err
python3 -I t2.py 19997 20011 >> t2_big.txt 2>> t2_big.err
python3 -I t2.py 24847 24859 >> t2_big.txt 2>> t2_big.err
python3 -I t2.py 100003 100003 >> t2_big.txt 2>> t2_big.err
date -u > t2_big.done
python3 -I acc.py encl 1000 1500 > acc_encl_1000_1500.txt 2> acc_encl2.err; date -u > acc_encl2.done
python3 -I acc.py exact 7 1000 > acc_exact_7_1000.txt 2> acc_exact.err; date -u > acc_exact.done
