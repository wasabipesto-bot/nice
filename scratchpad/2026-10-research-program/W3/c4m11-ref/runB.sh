R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
cc -O2 -o wl wl.c -lm >> runB.out 2>&1 & echo "prog $! cc wl" >> runB.pids; wait $!
for a in "2 2 1 1" "2 4 1 1" "2 6 1 1" "3 2 1 1" "3 3 1 1" "3 4 2 3" "5 2 1 1" "5 3 8 7" "7 2 2 3" "11 2 16 7" "13 2 24 11"; do R 400 ./wl $a; done
echo done > runB.done
