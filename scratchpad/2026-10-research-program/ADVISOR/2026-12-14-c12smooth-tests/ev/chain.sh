#!/bin/bash
cd ~/research/adv-c12smooth
./runlist.sh bridge_e L1.txt 1 40 r1.out
./runlist.sh bridge_e L2.txt 1 40 r2.out
./runlist.sh bridge_e L4.txt 1 40 r4.out
./runlist.sh bridge_e L3.txt 1 100 r3.out
echo CHAIN_DONE >> chain.log
