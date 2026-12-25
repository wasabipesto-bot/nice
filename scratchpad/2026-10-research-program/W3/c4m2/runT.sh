# tests of Lemma K and Theorem NB1 (blk3 mode 2): every triple with g >= P, every x1, direct windows over all y < B
for a in "2 4 8" "2 6 8" "2 8 6" "2 10 4" "3 3 8" "3 5 6" "3 6 4" "4 3 8" "4 4 6" "4 5 4" "6 2 8" "6 3 6" "8 2 8" "8 3 4" "9 2 8" "9 3 4" "12 2 8" "5 3 6" "7 3 6" "10 2 8" "30 2 10"; do sh -c "./blk3 $a 2"; done
