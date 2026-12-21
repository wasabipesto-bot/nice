#!/bin/bash
# exact ends of the 24 listed digits x = (m/6) r + d, m = 4*3^j, one process at a time
for j in "$@"; do
  m=$(/opt/homebrew/bin/python3 -I -c "print(4*3**$j)")
  for r in 0 1 2 3 4 5 6; do
    for d in 2 -2 3 -3; do
      x=$(/opt/homebrew/bin/python3 -I -c "m=$m; x=m//6*$r+($d); print(x if 0<x<m else '')")
      [ -z "$x" ] && continue
      echo "j=$j r=$r d=$d $(./ends one $m $x | tr '\n' ' ')"
    done
  done
done
