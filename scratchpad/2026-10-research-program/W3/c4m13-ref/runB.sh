R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
cc -O2 -o id3b id3.c -lm >> runB.out 2>&1 & echo "prog $! cc id3b" >> runB.pids; wait $!
for a in "12 2 100 20" "13 2 100 20" "6 3 100 20" "7 3 60 15" "5 4 60 15" "21 2 30 10" "24 2 20 8"; do R 500 ./id3b $a; done
echo done > runB.done
