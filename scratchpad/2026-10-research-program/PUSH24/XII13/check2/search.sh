#!/bin/sh
# search.sh PRIMES_FILE OUT : exact ends of the class digits of each prime (skips primes already in OUT)
cd ~/research/xii13check || exit 1
for M in $(cat "$1"); do
  grep -q "^$M " "$2" 2>/dev/null && continue
  python3 -I mkdig.py classes $M | ./myends >> "$2.part" && cat "$2.part" >> "$2"; rm -f "$2.part"
done
