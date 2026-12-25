# rect8 enumeration; each program started through perl exec (same PID) with an alarm as time limit
R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runA.out 2>&1 & echo "prog $! $*" >> runA.pids; wait $! || echo "ended by signal or error ($?): $*" >> runA.out; }
echo "PID $$" > runA.pids
cc -O2 -o rect8 rect8.c -lm >> runA.out 2>&1 & echo "prog $! cc rect8" >> runA.pids; wait $!
for b in 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 36 40; do R 300 ./rect8 $b 1 1; done
for b in 3 4 5 6 7 8 9 10 11 12 13; do R 400 ./rect8 $b 2 1; done
for b in 3 4 5 6; do R 400 ./rect8 $b 3 1; done
for a in "3 4 1" "4 4 1" "3 5 1" "2 6 1" "2 8 1"; do R 400 ./rect8 $a; done
for b in 14 15 16 17; do R 500 ./rect8 $b 2 1; done
for b in 22 23 24 25 26; do R 580 ./rect8 $b 2 1; done
echo done > runA.done
