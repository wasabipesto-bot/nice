# (W*) rectangles: (C*)-classes and pure-carry rectangles (crit 2); binary rectw3
for b in $(seq 5 160); do ./rectw3 $b 1 0 1 40 2; done
for b in $(seq 5 50); do ./rectw3 $b 1 1 1 40 2; done
for b in $(seq 5 26); do ./rectw3 $b 2 0 1 40 2; done
for b in $(seq 5 13); do ./rectw3 $b 2 1 1 40 2; done
for b in $(seq 7 16); do L=$(( (b+3)/5 )); s=$((L/2)); e=$((L-2*s)); ./rectw3 $b $s $e 1 40 2; done
