#!/bin/bash
# one thread, sequential; each base under its own 300 s cap
cd "$(dirname "$0")"
date -u
nice -n 19 timeout 300 python3 -I e_check.py 3 $(seq -s, 9 3 72),31,32,43,44 3000000
nice -n 19 timeout 300 python3 -I e_check.py 4 $(seq -s, 8 4 64),33,47 3000000
nice -n 19 timeout 300 python3 -I e_check.py 5 $(seq -s, 5 5 55),34,48 3000000
nice -n 19 timeout 300 python3 -I e_check.py 6 $(seq -s, 6 6 48),35,49 3000000
nice -n 19 timeout 300 python3 -I e_check.py 7 $(seq -s, 7 7 42),37,38 3000000
nice -n 19 timeout 300 python3 -I e_check.py 8 $(seq -s, 8 8 40),37,38 3000000
date -u
