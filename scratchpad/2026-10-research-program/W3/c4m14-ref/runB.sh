R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
cc -O2 -o s2fb s2f.c -lm >> runB.out 2>&1 & echo "prog $! cc s2fb" >> runB.pids; wait $!
for a in "2 6 20" "3 4 20" "5 3 20" "7 2 30" "11 2 20" "13 2 15" "17 2 10" "19 2 10" "23 2 6" "7 3 8" "5 4 6"; do R 400 ./s2fb $a; done
echo done > runB.done
