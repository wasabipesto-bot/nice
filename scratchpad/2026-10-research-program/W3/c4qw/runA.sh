# pinned bases, both modes
for b in $(seq 7 26); do L=$(( (b+3)/5 )); s=$((L/2)); e=$((L-2*s)); for m in 1 0; do ./rectw $b $s $e $m 40; done; done
