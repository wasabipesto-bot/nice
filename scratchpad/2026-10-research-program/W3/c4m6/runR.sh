echo $$ >> runR.pids
# runs of small z-triples (rc.c): Proposition RN checks and the largest number of runs
for a in "8 2 8 64" "16 2 8 64" "32 2 6 64" "64 2 4 16" "9 2 8 64" "27 2 6 64" "81 2 4 27" "25 2 8 64" "49 2 6 64" "8 3 6 64" "9 3 6 27" "2 8 8 64" "2 10 4 64" "3 6 6 64" "6 2 8 64" "12 2 6 64" "30 2 6 30" "7 2 8 64" "13 2 8 64"; do sh -c "./rc $a" & echo $! >> runR.pids; wait; done
