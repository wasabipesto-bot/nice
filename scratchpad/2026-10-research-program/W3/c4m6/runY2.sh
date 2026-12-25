echo $$ >> runY2.pids
# direct max |Y(triple)|, reduced list (dY.c; the heavy sets 128 2 8 and 4096 1 1 of runY are left out)
for a in "9 2 1" "27 2 3" "81 2 3" "16 1 1" "256 1 1" "81 1 1" "8 3 4" "16 3 8" "27 3 3" "32 2 8" "64 2 8"; do sh -c "./dY $a" & echo $! >> runY2.pids; wait; done
