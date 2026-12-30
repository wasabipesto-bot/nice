#!/bin/sh
cd "$(dirname "$0")"
nice -n 19 /opt/homebrew/bin/python3 -E -s -B run_checks.py hyp > hyp2.out 2> hyp2.err; echo "hyp2 exit $?" >> status2.txt
nice -n 19 /opt/homebrew/bin/python3 -E -s -B contrib_numbers.py > numbers.out 2> numbers.err; echo "numbers exit $?" >> status2.txt
touch DONE2
