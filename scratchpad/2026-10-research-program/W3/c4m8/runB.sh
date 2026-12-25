# leg 8, job B: fib2 (one-fibre |Y| = 2 maxima), tri0 (0-fibre triples), pair8 (two-column count); one program at a time (en8 24 of runA still runs),
# every program PID recorded via $!
echo $$ >> runB.pids
two() { nice -n 19 $1 >> runB_1.out 2>&1 & echo $! >> runB.pids; wait; nice -n 19 $2 >> runB_2.out 2>&1 & echo $! >> runB.pids; wait; }
cc -O2 -o fib2 fib2.c -lm && cc -O2 -o tri0 tri0.c -lm && cc -O2 -o pair8 pair8.c -lm && cc -O2 -o lw lw.c && cc -O2 -o en8m en8m.c -lm
two "./lw W 7 2" "./lw F 600"
two "./lw W 12 2" "./lw W 8 3"
two "./lw W 24 2" "./lw W 3 5"
for b in 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do two "./fib2 $b 2" "./pair8 $b 2 1"; done
two "./fib2 3 3" "./pair8 3 3 1"
two "./fib2 4 3" "./pair8 4 3 1"
two "./fib2 5 3" "./pair8 5 3 1"
two "./fib2 6 3" "./pair8 6 3 1"
two "./fib2 7 3" "./pair8 7 3 1"
two "./fib2 8 3" "./tri0 8 2 2 2"
two "./fib2 9 3" "./tri0 8 3 2 2"
two "./fib2 4 4" "./tri0 4 3 2 2"
two "./fib2 8 4" "./tri0 9 3 3 3"
two "./fib2 4 5" "./tri0 16 2 4 4"
two "./fib2 22 2" "./tri0 27 2 3 3"
two "./fib2 23 2" "./tri0 32 2 4 4"
two "./fib2 24 2" "./tri0 64 2 4 4"
two "./fib2 25 2" "./tri0 27 3 3 3"
two "./fib2 26 2" "./pair8 17 2 1"
two "./fib2 27 2" "./pair8 24 2 5"
two "./fib2 32 2" "./tri0 125 2 5 5"
two "./fib2 64 2" "./fib2 27 3 0"
nice -n 19 ./fib2 125 2 0 >> runB_1.out 2>&1 & echo $! >> runB.pids; wait
for a in "3 2" "4 2" "5 2" "6 2" "7 2" "8 2" "9 2" "10 2" "11 2" "12 2" "13 2" "14 2" "3 3" "4 3" "5 3" "6 3"; do nice -n 19 ./en8m $a 1 1 4 >> runB_mf.out 2>&1 & echo $! >> runB.pids; wait; done
touch runB.done
