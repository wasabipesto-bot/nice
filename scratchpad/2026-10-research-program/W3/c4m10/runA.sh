# leg 10, job A: per10 (periodic, fast), fam10 (direct windows + Lemma T test), col10 (Part 3); two programs at a time,
# each started nice -> perl (alarm) -> exec program, so $! is the program's own PID.
echo $$ >> runA.pids
R() { nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 1500 "$@" & echo $! >> runA.pids; }
cc -O2 -o per10 per10.c -lm && cc -O2 -o fam10 fam10.c -lm && cc -O2 -o col10 col10.c -lm
for b in 3 6 9 12 15 18 21 24 27 30 33 39 42 48 51 57 63 69 75 87 93 105 147 189 273 441 1911 5187 160797; do
  for s in 2 3; do R ./per10 $b $s 3 1 2 >> per.out; wait; done; done
R ./fam10 21 2 3 1 2 3 >> fam.out; R ./col10 6 2 36 >> col.out; wait
R ./fam10 21 3 3 1 2 3 >> fam.out; R ./col10 10 2 25 >> col.out; wait
R ./fam10 63 2 3 1 2 3 >> fam.out; R ./col10 12 2 36 >> col.out; wait
R ./fam10 9 3 3 1 2 3 >> fam.out; R ./col10 14 2 28 >> col.out; wait
R ./fam10 147 2 3 1 2 3 >> fam.out; R ./col10 15 2 25 >> col.out; wait
R ./fam10 189 2 3 1 2 3 >> fam.out; R ./col10 18 2 27 >> col.out; wait
R ./fam10 273 2 3 1 2 3 >> fam.out; R ./col10 20 2 25 >> col.out; wait
R ./fam10 63 3 3 1 2 3 >> fam.out; R ./col10 21 2 21 >> col.out; wait
R ./col10 24 2 24 >> col.out; R ./col10 6 3 36 >> col.out; wait
R ./col10 28 2 28 >> col.out; R ./col10 12 3 24 >> col.out; wait
R ./col10 30 2 25 >> col.out; R ./col10 10 3 25 >> col.out; wait
R ./col10 42 2 21 >> col.out; R ./col10 21 3 21 >> col.out; wait
R ./col10 36 2 18 >> col.out; R ./col10 39 2 13 >> col.out; wait
touch runA.done
