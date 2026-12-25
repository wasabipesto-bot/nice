R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
for c in id3 fam13; do cc -O2 -o $c $c.c -lm >> runA.out 2>&1 & echo "prog $! cc $c" >> runA.pids; wait $!; done
R 60 ./fam13
for a in "7 1 100000 100000" "13 1 100000 100000" "21 1 100000 100000" "30 1 100000 100000" "5 2 100000 100000" "6 2 100000 100000" "7 2 100000 60" "10 2 200 40" "3 3 100000 100000" "4 3 100000 60" "5 3 300 40" "2 6 100000 100000" "2 8 300 60"; do R 300 ./id3 $a; done
echo done > runA.done
