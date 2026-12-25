# leg 9, job A: pair9 (pair counts, Lemma P), tri9 (triples meeting two fibres), en9 (best multi-fibre with |X| >= 3).
# Two programs at a time; each started as nice -> perl (alarm) -> exec program, so $! is the program's own PID.
echo $$ >> runA.pids
R() { nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 1500 "$@" & echo $! >> runA.pids; }
cc -O2 -o pair9 pair9.c -lm && cc -O2 -o tri9 tri9.c -lm && cc -O2 -o en9 en9.c -lm
R ./pair9 5 2 1000 >> pA.out; R ./tri9 7 2 100000 40 >> tA.out; wait
R ./pair9 7 2 1000 >> pA.out; R ./tri9 12 2 600 40 >> tA.out; wait
R ./pair9 11 2 2000 >> pA.out; R ./tri9 13 2 600 40 >> tA.out; wait
R ./pair9 13 2 3000 >> pA.out; R ./tri9 5 3 100000 40 >> tA.out; wait
R ./pair9 4 2 1000 >> pA.out; R ./tri9 3 4 100000 40 >> tA.out; wait
R ./pair9 8 2 1000 >> pA.out; R ./tri9 4 4 100000 40 >> tA.out; wait
R ./pair9 9 2 1000 >> pA.out; R ./tri9 7 3 300 40 >> tA.out; wait
R ./pair9 12 2 2000 >> pA.out; R ./tri9 17 2 400 40 >> tA.out; wait
R ./pair9 14 2 3000 >> pA.out; R ./tri9 19 2 300 40 >> tA.out; wait
R ./pair9 5 3 1000 >> pA.out; R ./tri9 23 2 200 40 >> tA.out; wait
R ./pair9 7 3 3000 >> pA.out; R ./pair9 17 2 5000 >> pA.out; wait
R ./pair9 19 2 7000 >> pA.out; R ./pair9 23 2 2000 >> pA.out; wait
for b in 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do R ./en9 $b 2 1 1 4 >> eA.out; wait; done
for b in 3 4 5 6 7; do R ./en9 $b 3 1 1 4 >> eA.out; wait; done
for b in 3 4; do R ./en9 $b 4 1 1 4 >> eA.out; wait; done
R ./en9 17 2 1 1 4 >> eA.out; R ./en9 18 2 1 1 4 >> eA2.out; wait
R ./en9 19 2 1 1 4 >> eA.out; R ./en9 20 2 1 1 4 >> eA2.out; wait
touch runA.done
