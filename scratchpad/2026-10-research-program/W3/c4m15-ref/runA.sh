R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
for c in thr pc0 pcc; do cc -O2 -o $c $c.c -lm >> runA.out 2>&1 & echo "prog $! cc $c" >> runA.pids; wait $!; done
R 60 ./thr
R 300 ./pc0 0 3000 1
R 300 ./pc0 1 3000 2
R 300 ./pc0 2 3000 3
echo done > runA.done
