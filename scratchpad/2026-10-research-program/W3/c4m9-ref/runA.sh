R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
for b in 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23; do R 300 ./mf9 $b 2; done
echo done > runA.done
