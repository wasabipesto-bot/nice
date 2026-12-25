# Lemma L4 tests (l4test.c): every 4-set with equal windows at some y
for a in "4 2 1" "5 2 1" "6 2 1" "7 2 1" "8 2 1" "9 2 1" "10 2 1" "11 2 1" "12 2 1" "13 2 1" "3 3 1" "4 3 1" "5 3 1" "3 4 1" "4 2 2" "5 2 2" "3 3 2" "6 2 0" "7 2 0"; do sh -c "./l4test $a" & echo $! >> runL.pids; wait; done
