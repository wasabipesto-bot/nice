echo $$ >> runQ.pids
# conjecture Ksq on every class shape (kq.c, mode 0)
for a in "4 2 10 0" "8 2 10 0" "16 2 10 0" "32 2 8 0" "9 2 10 0" "27 2 8 0" "25 2 10 0" "49 2 8 0" "8 3 8 0" "9 3 6 0" "16 3 6 0" "2 8 8 0" "2 10 6 0" "3 6 6 0" "6 2 10 0" "10 2 10 0" "12 2 8 0" "30 2 8 0"; do sh -c "./kq $a" & echo $! >> runQ.pids; wait; done
