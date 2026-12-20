#!/bin/bash
# the twelve digits x = +-3 + k*m/6 (k = 0..5) at m = 2^i 3^j, and the long digits of small smooth moduli
for ij in "3 7" "5 6" "8 5" "11 4" "12 3" "14 3" "15 3" "16 3"; do
  set -- $ij; i=$1; j=$2; m=$((2**i*3**j)); s=$((m/6))
  nice -n 15 timeout 100 python3 -I ends_probe.py $m 3 -3 $((s+3)) $((s-3)) $((2*s+3)) $((2*s-3)) $((3*s+3)) $((3*s-3)) $((4*s+3)) $((4*s-3)) $((5*s+3)) $((5*s-3)) | sed "s/^/i=$i j=$j: /"
done
