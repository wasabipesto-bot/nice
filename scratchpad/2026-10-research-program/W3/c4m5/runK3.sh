# Theorem KPc checks (kc1c, mode 0) at prime powers, class triples, e = 1
for a in "2 6 8 0" "2 8 8 0" "2 10 6 0" "2 12 4 0" "4 4 8 0" "8 3 8 0" "16 2 10 0" "3 4 8 0" "3 6 6 0" "9 3 6 0" "27 2 8 0" "5 2 10 0" "5 3 8 0" "25 2 8 0" "7 2 10 0" "7 3 8 0" "49 2 8 0" "11 2 10 0" "13 2 10 0"; do sh -c "./kc1c $a" & echo $! >> runK3.pids; wait; done
