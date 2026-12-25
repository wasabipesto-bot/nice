R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
cc -O2 -o lw8 lw8.c -lm >> runB.out 2>&1 & echo "prog $! cc lw8" >> runB.pids; wait $!
for a in "7 2" "12 2" "13 2" "24 2" "25 2" "8 3" "3 5" "30 2"; do R 300 ./lw8 W $a; done
R 400 ./lw8 F 2000
for a in "7 2 294" "5 2 100" "4 3 192" "9 2 300" "12 2 150" "13 2 150" "8 3 60" "2 8 300" "6 2 180" "27 2 20" "3 4 162"; do R 400 ./lw8 L $a; done
for a in "4 2" "8 2" "8 3" "9 2" "16 2" "27 2" "32 2" "64 2" "25 2" "81 2"; do R 300 ./lw8 T $a; done
R 60 ./lw8 T 64 2 13648
for a in "3 2" "4 2" "5 2" "6 2" "7 2" "8 2" "9 2" "10 2" "11 2" "12 2" "13 2" "14 2" "15 2" "17 2" "3 3" "5 3"; do R 400 ./lw8 S $a; done
R 580 ./lw8 T 125 2
R 580 ./lw8 T 27 3
echo done > runB.done
