#!/bin/bash
cd ~/research/adv-c12sharp
nice -n 10 timeout 3000 ./endsdet K3 < M_K3.txt > K3.out 2> K3.err
echo "K3 exit $?" >> run.log
nice -n 10 timeout 3000 ./endsdet E8 < M_E8.txt > E8.out 2> E8.err
echo "E8 exit $?" >> run.log
