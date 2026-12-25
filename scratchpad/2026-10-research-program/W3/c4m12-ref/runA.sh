R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
cc -O2 -o trimax trimax.c -lm >> runA.out 2>&1 & echo "prog $! cc trimax" >> runA.pids; wait $!
for a in "7 2 3" "11 2 3" "13 2 3" "17 2 3" "19 2 3" "23 2 3" "29 2 4" "31 2 5" "37 2 5" "41 2 4" "43 2 5" "47 2 4"; do R 500 ./trimax $a; done
echo done > runA.done
