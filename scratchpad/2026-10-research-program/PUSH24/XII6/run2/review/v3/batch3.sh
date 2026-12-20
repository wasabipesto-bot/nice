#!/bin/sh
# usage: batch.sh WORDLIST OUT  -- each line "b a c v": v2's linear check (wdig) against Python big integers
while read b a c v; do
  r=$(./wdig3 $b $a $c $v d_batch.bin) || { echo "WDIG-FAIL $b $a $c $v exit $?"; continue; }
  vd=$(echo "$r" | sed 's/.*verdict=\([A-Za-z]*\).*/\1/')
  python3 -I checkdig.py $b $a $c $v d_batch.bin $vd
done < "$1" > "$2" 2>&1
