#!/bin/sh
cd "$(dirname "$0")"
nice -n 19 /opt/homebrew/bin/python3 -I -B ref.py contrib > contrib.out 2> contrib.err
nice -n 19 /opt/homebrew/bin/python3 -I -B ref.py suite 400 > suite.out 2> suite.err
nice -n 19 /opt/homebrew/bin/python3 -I -B ref.py search 3000 > search.out 2> search.err
touch DONE
