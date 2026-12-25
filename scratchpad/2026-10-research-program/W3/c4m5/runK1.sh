# class triples at e = 1 (kc1.c): mode 2 = tests by direct windows, mode 0 = kub/D statistics
for a in "3 3 8 2" "3 4 6 2" "4 2 10 2" "5 2 10 2" "6 2 10 2" "7 2 10 2" "8 2 10 2" "9 2 8 2" "10 2 8 2" "12 2 8 2" "4 3 8 2" "5 3 6 2" "6 3 4 2" "2 6 6 2" "2 8 4 2"; do sh -c "./kc1 $a" & echo $! >> runK1.pids; wait; done
for a in "13 2 10 0" "16 2 10 0" "17 2 10 0" "24 2 8 0" "27 2 8 0" "30 2 8 0" "64 2 6 0" "7 3 8 0" "8 3 8 0" "9 3 6 0" "3 6 8 0" "2 10 6 0" "2 12 4 0"; do sh -c "./kc1 $a" & echo $! >> runK1.pids; wait; done
