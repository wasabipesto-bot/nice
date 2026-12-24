for b in 7 8 9 10 12 13 14 15 16; do L=$(( (b+3)/5 )); ./wstar $b $((L/2)) $((L%2)) 3 0; done
for b in 17 18 20 21 22 24; do L=$(( (b+3)/5 )); ./wstar $b $((L/2)) $((L%2)) 2 0; done
echo done > runP.done
