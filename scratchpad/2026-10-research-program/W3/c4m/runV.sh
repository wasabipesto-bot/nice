# classification runs: top 6 carry rectangles per parameter set (virtual), then pinned b = 7..25
for b in 5 6 7 8 9 10 11 12 13 14 15 16 18 20 24 30 36 40 48 49 50 60 64 72 81 90 96 100 120 128 144 150 162 180 200 216 243 250 256 300; do ./cm $b 1 0 6; done
for b in $(seq 5 40) 45 48 49 50 54 60 63 64 72 80; do ./cm $b 1 1 6; done
for b in $(seq 5 30); do ./cm $b 2 0 6; done
for b in $(seq 5 14); do ./cm $b 2 1 6; done
for b in $(seq 4 10); do ./cm $b 3 0 6; done
for b in $(seq 4 7); do ./cm $b 3 1 6; done
for b in $(seq 7 25); do L=$(( (b+3)/5 )); s=$((L/2)); e=$((L-2*s)); ./cm $b $s $e 6; done
