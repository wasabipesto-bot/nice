#!/bin/bash
for b in 9000000 9000008 9000018 9000005 9000010 9000004 9000003 9000022; do DIAG_CAP2=1 nice -n 10 timeout 400 ./diag3 perdigit $b 200 3 > pd_$b.out; done
echo done > pd.done
