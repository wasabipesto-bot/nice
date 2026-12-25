R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
cc -O2 -o pccb pcc.c -lm >> runB.out 2>&1 & echo "prog $! cc pccb" >> runB.pids; wait $!
for a in "7 2" "13 2" "5 3" "2 8" "30 1" "61 1" "7 3" "24 2"; do R 400 ./pccb $a; done
echo done > runB.done
