for b in 6 8 9 10 12 16 18 24 27 30 32 36 48 64 72 81 96 100 128 144 216; do ./blocks $b 1 0 $((b/6+1)) 0; done
for b in 4 6 8 9 10 12; do ./blocks $b 2 0 $((b*b/6+1)) 0; done
for b in 4 6; do ./blocks $b 3 0 $((b*b*b/6+1)) 0; done
echo done > runB.done
