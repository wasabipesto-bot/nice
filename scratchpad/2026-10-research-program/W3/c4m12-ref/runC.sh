R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runC.out 2>&1 & echo "prog $! $*" >> runC.pids; wait $! || echo "ended by signal or error ($?): $*" >> runC.out; }
echo "PID $$" > runC.pids
for a in "5 3 2" "7 3 2" "11 3 3" "13 3 3" "5 4 2" "7 4 3"; do R 400 ./trimax $a; done
echo done > runC.done
