# composite data: exact max_c kub and direct |Y(triple)| for the top hard shapes (kd.c)
for a in "6 2 40 100000 3" "6 3 40 100000 3" "6 4 30 100000 3" "30 1 40 100000 3" "30 2 40 100000 3" "30 3 30 3000 3" "210 1 40 100000 3" "210 2 30 3000 3" "2310 1 40 100000 3" "10 3 40 100000 3" "15 3 40 100000 3" "42 2 40 100000 3"; do sh -c "./kd $a" & echo $! >> runD.pids; wait; done
