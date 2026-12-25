echo $$ >> runY.pids
# direct max |Y(triple)| for the extremal class progressions (dY.c)
for a in "8 2 2" "16 2 4" "32 2 4" "64 2 4" "128 2 8" "9 2 1" "27 2 3" "81 2 3" "16 1 1" "256 1 1" "4096 1 1" "81 1 1" "8 3 4" "16 3 8" "27 3 3"; do sh -c "./dY $a" & echo $! >> runY.pids; wait; done
