R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
cc -O2 -o col4 col4.c -lm >> runA.out 2>&1 & echo "prog $! cc col4" >> runA.pids; wait $!
for a in "6 2 36" "12 2 36" "18 2 36" "24 2 36" "30 2 30" "36 2 36" "42 2 21" "48 2 24" "60 2 18" "72 2 18" "84 2 12" "96 2 12" "120 2 12" "168 2 12" "12 3 18" "24 3 12" "21 2 21" "20 2 20" "28 2 28" "14 2 28" "48 2 48" "72 2 36" "168 2 24" "120 2 24"; do R 300 ./col4 $a; done
echo done > runA.done
