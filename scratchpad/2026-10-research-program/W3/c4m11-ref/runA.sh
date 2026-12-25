R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
cc -O2 -o s2 s2.c -lm >> runA.out 2>&1 & echo "prog $! cc s2" >> runA.pids; wait $!
for a in "2 2" "2 3" "2 4" "2 5" "2 6" "2 7" "2 8" "2 9" "3 2" "3 3" "3 4" "3 5" "3 6" "5 2" "5 3" "5 4" "7 2" "7 3" "11 2" "13 2" "17 2" "19 2" "23 2"; do R 400 ./s2 $a; done
echo done > runA.done
