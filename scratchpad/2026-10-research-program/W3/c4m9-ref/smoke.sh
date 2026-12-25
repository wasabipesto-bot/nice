R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> smoke.out 2>&1 & echo "prog $! $*" >> smoke.pids; wait $! || echo "ended by signal or error ($?): $*" >> smoke.out; }
echo "PID $$" > smoke.pids
cc -O2 -o mf9 mf9.c -lm >> smoke.out 2>&1 & echo "prog $! cc mf9" >> smoke.pids; wait $!
R 60 ./mf9 19 2 1802 2092 2185
R 120 ./mf9 7 2
R 120 ./mf9 12 2
R 200 ./mf9 19 2
echo done > smoke.done
