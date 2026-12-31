#!/bin/bash
cd "$(dirname "$0")"
nice -n 19 timeout 3000 /opt/homebrew/bin/python3 -I -B b290.py record > record.out 2> record.err
echo "record exit $?" > status.txt
nice -n 19 timeout 2400 /opt/homebrew/bin/python3 -I -B b290.py exponent > exponent.out 2> exponent.err
echo "exponent exit $?" >> status.txt
touch DONE.marker
