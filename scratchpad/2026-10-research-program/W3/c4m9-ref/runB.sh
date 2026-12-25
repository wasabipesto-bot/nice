R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
for a in "3 3" "4 3" "5 3" "6 3" "7 3" "8 3" "9 3" "10 3" "3 4" "4 4" "5 4" "3 5" "2 4" "2 5" "2 6" "2 8" "3 6"; do R 300 ./mf9 $a; done
R 480 ./mf9 29 2
echo done > runB.done
