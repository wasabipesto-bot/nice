#!/bin/bash
COV2_PAIR=1 nice -n 10 timeout 1500 ./cov2 scan4 s4.lst > c4p_s4.out
nice -n 10 timeout 600 ./cov2 direct2 9000025 0 > direct2.out
nice -n 10 timeout 600 ./cov2 direct2 9000022 1 >> direct2.out
echo done > s4p.done
