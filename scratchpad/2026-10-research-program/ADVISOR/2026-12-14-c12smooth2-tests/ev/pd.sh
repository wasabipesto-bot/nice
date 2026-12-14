#!/bin/bash
for b in 1000002 1000008 1000010 1000009 1000123; do nice -n 10 timeout 600 ./diag3 perdigit $b 2000 3 > pd_$b.out; done
for b in 9000000 9000008 9000018 9000005 9000010 9000004 9000003 9000022; do nice -n 10 timeout 900 ./diag3 perdigit $b 400 3 > pd_$b.out; done
echo done > pd.done
