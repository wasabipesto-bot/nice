# leg 9, job B: lx (Lemma X) and tri9 (rerun of runA's tri9 sets with the argument e = 1, which runA's calls lacked);
# two programs at a time, each nice -> perl (alarm) -> exec, so $! is the program's own PID.
echo $$ >> runB.pids
R() { nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 1500 "$@" & echo $! >> runB.pids; }
cc -O2 -o lx lx.c && cc -O2 -o tri9 tri9.c -lm
R ./lx 2 4 1000 >> lx.out; R ./tri9 7 2 1 100000 40 >> tB.out; wait
R ./lx 2 5 1000 >> lx.out; R ./tri9 12 2 1 600 40 >> tB.out; wait
R ./lx 2 6 1000 >> lx.out; R ./tri9 13 2 1 600 40 >> tB.out; wait
R ./lx 2 8 2000 >> lx.out; R ./tri9 5 3 1 100000 40 >> tB.out; wait
R ./lx 3 3 1000 >> lx.out; R ./tri9 3 4 1 100000 40 >> tB.out; wait
R ./lx 3 4 1000 >> lx.out; R ./tri9 4 4 1 100000 40 >> tB.out; wait
R ./lx 3 5 1000 >> lx.out; R ./tri9 7 3 1 300 40 >> tB.out; wait
R ./lx 5 2 1000 >> lx.out; R ./tri9 17 2 1 400 40 >> tB.out; wait
R ./lx 5 3 1000 >> lx.out; R ./tri9 19 2 1 300 40 >> tB.out; wait
R ./lx 5 4 400 >> lx.out; R ./tri9 23 2 1 200 40 >> tB.out; wait
R ./lx 7 2 1000 >> lx.out; R ./lx 7 3 600 >> lx.out; wait
R ./lx 11 2 2000 >> lx.out; R ./lx 13 2 2500 >> lx.out; wait
R ./lx 17 2 2000 >> lx.out; wait
touch runB.done
