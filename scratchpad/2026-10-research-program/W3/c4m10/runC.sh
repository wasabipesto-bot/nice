# leg 10, job C: t3 (Lemma T3) and mc2 ((MC) violators by size); two programs at a time, each to its own file,
# nice -> perl (alarm) -> exec, so $! is the program's own PID.
echo $$ >> runC.pids
R() { o=$1; shift; nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 600 "$@" >> $o 2>&1 & echo $! >> runC.pids; }
cc -O2 -o t3 t3.c && cc -O2 -o mc2 mc2.c -lm
R t3_a.out ./t3 12 3 4; R mc2_12.out ./mc2 12 2 1 3 12; wait
R t3_b.out ./t3 8 3 4; R mc2_14.out ./mc2 14 2 1 3 12; wait
R t3_c.out ./t3 6 4 6; R mc2_15.out ./mc2 15 2 1 3 12; wait
R t3_d.out ./t3 10 3 4; R mc2_18.out ./mc2 18 2 1 3 12; wait
R t3_e.out ./t3 12 4 6; R mc2_20.out ./mc2 20 2 1 3 12; wait
R t3_f.out ./t3 21 4 7; R mc2_21.out ./mc2 21 2 1 3 12; wait
R t3_g.out ./t3 6 5 9; R t3_h.out ./t3 4 6 8; wait
touch runC.done
