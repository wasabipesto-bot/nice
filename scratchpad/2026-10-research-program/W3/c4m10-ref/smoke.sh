R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> smoke.out 2>&1 & echo "prog $! $*" >> smoke.pids; wait $! || echo "ended by signal or error ($?): $*" >> smoke.out; }
echo "PID $$" > smoke.pids
for p in col4 f3 grp; do cc -O2 -o $p $p.c -lm >> smoke.out 2>&1 & echo "prog $! cc $p" >> smoke.pids; wait $!; done
R 60 ./f3 F 21 2
R 60 ./f3 T 21 2 3
R 60 ./f3 Q 12 3 4
R 60 ./grp 14 2 45 98
R 120 ./col4 24 2 18
echo done > smoke.done
