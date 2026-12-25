b=603; while [ $b -le 1200 ]; do ./block2 $b 1; b=$((b+1)); done
for b in 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do ./block2 $b 3; done
for b in 3 4 5 6 7 8; do ./block2 $b 4; done
echo done > runD.done
