# leg 12, job C: lh (Lemma H, Corollary H); one program at a time, nice -> perl (alarm) -> exec, $! = program PID.
echo $$ >> runC.pids
R() { o=$1; shift; nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 900 "$@" > $o 2>&1 & echo $! >> runC.pids; }
cc -O2 -o lh lh.c
R lh_7_2_2.out ./lh 7 2 2 1000; wait
R lh_7_2_3.out ./lh 7 2 3 1000; wait
R lh_13_2_2.out ./lh 13 2 2 400; wait
R lh_13_2_3.out ./lh 13 2 3 400; wait
R lh_13_2_4.out ./lh 13 2 4 200; wait
R lh_31_2_2.out ./lh 31 2 2 60; wait
R lh_5_3_2.out ./lh 5 3 2 1000; wait
R lh_5_3_3.out ./lh 5 3 3 1000; wait
touch runC.done
