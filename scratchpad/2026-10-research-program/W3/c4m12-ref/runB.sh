R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
for c in named lh; do cc -O2 -o $c $c.c -lm >> runB.out 2>&1 & echo "prog $! cc $c" >> runB.pids; wait $!; done
R 60 ./named 31 2 6826 7038 7540
R 60 ./named 37 2 48633 48926 49625
R 60 ./named 43 2 5507 6081 6449
R 120 ./named 409 2 16010361 16089199 16132991
R 200 ./named 613 2 34970939 34982160 35207662
R 30 ./lh C
for a in "7 2 2 100000" "7 2 3 100000" "7 2 5 100000" "13 2 2 400" "13 2 3 400" "13 2 4 300" "13 2 5 300" "31 2 2 15"; do R 400 ./lh H $a; done
for a in "7 2 100000" "13 2 100000" "19 2 300"; do R 400 ./lh R $a; done
echo done > runB.done
