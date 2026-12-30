#!/bin/sh
cd "$(dirname "$0")"
for args in "53 1 6 2 1/2,1,5/2 fine" "101 2 6 2 1/2,1 fine" ; do
  echo "=== rone $args" >> out2.txt
  nice -n 19 /opt/homebrew/bin/python3 -I rone.py $args >> out2.txt 2>> err2.txt
  echo "exit $?" >> out2.txt
done
date -u > DONE2
