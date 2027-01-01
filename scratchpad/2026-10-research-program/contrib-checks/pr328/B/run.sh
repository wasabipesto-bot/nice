#!/bin/bash
cd "$(dirname "$0")"
P=/opt/homebrew/bin/python3
nice -n 19 timeout 3000 $P -I counts.py > counts.out 2> counts.err; echo "counts rc $?" >> status.txt
nice -n 19 timeout 3000 $P -I numeric.py 50 small > numeric_small.out 2> numeric_small.err; echo "small rc $?" >> status.txt
nice -n 19 timeout 3000 $P -I numeric.py 30 large > numeric_large.out 2> numeric_large.err; echo "large rc $?" >> status.txt
touch DONE
