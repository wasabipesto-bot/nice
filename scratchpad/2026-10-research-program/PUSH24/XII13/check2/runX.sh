#!/bin/sh
# regenerate Computation X (author's programs, copied) keeping the digit list and the witnesses
cd ~/research/xii13check || exit 1
cc -O2 -o exc3 exc3.c && cc -O2 -o probe3 probe3.c || exit 1
./exc3 44184955 < exc.in 2> X.err | python3 -I exc_digits3.py > X.dig 2>> X.err
./probe3 run 7 100 w < X.dig > X.wit
