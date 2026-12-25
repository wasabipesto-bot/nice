# second test batch of kc1.c (mode 2) with the added mutants
echo $$ >> runK2.pids
for a in "3 3 8 2" "3 4 6 2" "4 2 10 2" "5 2 10 2" "6 2 10 2" "7 2 10 2" "8 2 10 2" "9 2 8 2" "4 3 8 2" "6 3 4 2" "2 8 4 2"; do sh -c "./kc1b $a" & echo $! >> runK2.pids; wait; done
