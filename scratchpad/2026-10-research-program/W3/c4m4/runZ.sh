# Lemma Z and Theorem Z1 (zt.c): every shape with g >= P, every c
for a in "2 4 8" "2 6 6" "2 8 6" "2 10 4" "3 4 8" "3 6 4" "4 4 6" "6 2 10" "6 3 6" "10 2 10" "10 3 4" "12 2 8" "12 3 4" "15 2 8" "30 1 20" "30 2 8" "42 2 6" "210 1 20" "5 4 6" "7 3 6"; do sh -c "./zt $a" & echo $! >> runZ.pids; wait; done
