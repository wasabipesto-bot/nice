# every program started with: nice -n 19 perl -e 'alarm shift; exec @ARGV' LIMIT ./prog ...  (exec keeps the PID: $! is the program itself)
R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> smoke.out 2>&1 & echo "prog $! $*" >> smoke.pids; wait $!; }
echo "PID $$" > smoke.pids
cc -O2 -o lw8 lw8.c -lm >> smoke.out 2>&1 & echo "prog $! cc lw8" >> smoke.pids; wait $!
cc -O2 -o rect8 rect8.c -lm >> smoke.out 2>&1 & echo "prog $! cc rect8" >> smoke.pids; wait $!
R 60 ./lw8 W 7 2
R 60 ./lw8 F 200
R 60 ./lw8 L 7 2 60
R 60 ./lw8 T 27 2
R 60 ./lw8 S 7 2
R 60 ./rect8 7 2 1
echo done > smoke.done
