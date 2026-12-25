R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
for c in prof s2f fam14; do cc -O2 -o $c $c.c -lm >> runA.out 2>&1 & echo "prog $! cc $c" >> runA.pids; wait $!; done
R 60 ./fam14
for a in "7 2" "11 2" "13 2" "5 3" "7 3" "5 4" "17 2"; do R 500 ./prof $a; done
echo done > runA.done
