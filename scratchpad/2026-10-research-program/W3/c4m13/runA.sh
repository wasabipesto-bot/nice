# leg 13, job A: id13 (Identities 1, 2, Lemmas Y3, X3); one program at a time, nice -> perl (alarm) -> exec, $! = program PID.
echo $$ >> runA.pids
R() { o=$1; shift; nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 1200 "$@" > $o 2>&1 & echo $! >> runA.pids; }
cc -O2 -o id13 id13.c -lm
for a in "7 1 100 100 200" "13 1 200 200 200" "21 1 500 500 200" "30 1 900 900 200" "5 2 100 100 200" "6 2 180 180 200" "7 2 294 294 200" "10 2 400 300 200" "12 2 300 200 120" "13 2 300 200 120" "3 3 54 54 200" "4 3 192 192 200" "5 3 500 300 200" "6 3 300 200 120" "2 6 64 64 200"; do
  set -- $a; R id_$1_$2.out ./id13 $a; wait; done
touch runA.done
