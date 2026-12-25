# exact maximal (W*) rectangles at e = 1 with the shape of X (en5.c)
for b in $(seq 4 60); do sh -c "./en5 $b 1 1 6 4" & echo $! >> runE.pids; wait; done
for b in $(seq 3 14); do sh -c "./en5 $b 2 1 6 4" & echo $! >> runE.pids; wait; done
for b in 3 4 5 6; do sh -c "./en5 $b 3 1 6 4" & echo $! >> runE.pids; wait; done
