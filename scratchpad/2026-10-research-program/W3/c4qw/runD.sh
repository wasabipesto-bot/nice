# (W*) with the non-(C*) criterion, and (C*) rectangles (mode 2); binary rectw2
for b in $(seq 5 200); do ./rectw2 $b 1 0 1 40 1; ./rectw2 $b 1 0 2 40 1; done
for b in $(seq 5 60); do ./rectw2 $b 1 1 1 40 1; ./rectw2 $b 1 1 2 40 1; done
for b in $(seq 5 30); do ./rectw2 $b 2 0 1 40 1; ./rectw2 $b 2 0 2 40 1; done
for b in $(seq 5 14); do ./rectw2 $b 2 1 1 40 1; ./rectw2 $b 2 1 2 40 1; done
