# block-triple search, e = 0 (blk.c, mode 1 = with direct verification of candidates; B < 2^21 throughout)
for s in $(seq 6 20); do ./blk 2 $s 10 1; done
for s in $(seq 4 13); do ./blk 3 $s 10 1; done
for s in $(seq 3 10); do ./blk 4 $s 10 1; done
for s in $(seq 3 8); do ./blk 6 $s 10 1; done
for s in $(seq 2 6); do ./blk 8 $s 10 1; done
for s in $(seq 2 6); do ./blk 9 $s 10 1; done
for s in $(seq 2 5); do ./blk 12 $s 10 1; done
for s in $(seq 2 6); do ./blk 10 $s 10 1; done
for s in $(seq 2 8); do ./blk 5 $s 10 1; done
for s in $(seq 2 7); do ./blk 7 $s 10 1; done
