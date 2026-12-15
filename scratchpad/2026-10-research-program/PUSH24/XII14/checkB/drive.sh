#!/bin/bash
# referee B XII14: Lemma W / Corollary W sweep (one process at a time)
set -e
for a in "1 1013 16" "1 2003 12" "2 1009 10" "2 503 8" "3 701 8" "4 509 8" "4 1013 6" "6 337 8" "8 251 8" "8 509 6" "9 233 8" "11 191 6" "12 167 6" "16 127 6" "18 113 6" "25 89 6" "27 79 6" "30 67 6" "36 59 6" "49 41 5" "100 23 4"; do
  python3 -I wtest.py wall $a
done
for a in "1 1013 8" "4 251 6" "8 127 6" "3 331 6" "12 83 6" "27 37 4"; do
  python3 -I wtest.py wall $a viol
done
for a in "4 251 6" "8 127 6" "1 1009 8" "9 113 6" "11 97 4" "12 83 4" "16 61 4" "6 167 6" "3 337 6"; do
  python3 -I wtest.py ends $a
done
