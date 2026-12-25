# leg 11, job A: s2v (Theorem S2 against the exact two-column count) and wl (Lemmas W2, G, the Fejer step).
# Two programs at a time, each nice -> perl (alarm) -> exec program, so $! is the program's own PID; one file per program.
echo $$ >> runA.pids
R() { o=$1; shift; nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 1200 "$@" > $o 2>&1 & echo $! >> runA.pids; }
cc -O2 -o s2v s2v.c -lm && cc -O2 -o wl wl.c -lm
R s2v_2_2.out ./s2v 2 2; R wl_2_4.out ./wl 2 4 1; wait
R s2v_2_3.out ./s2v 2 3; R wl_2_6.out ./wl 2 6 4; wait
R s2v_2_4.out ./s2v 2 4; R wl_3_3.out ./wl 3 3 1; wait
R s2v_2_5.out ./s2v 2 5; R wl_3_4.out ./wl 3 4 4; wait
R s2v_2_6.out ./s2v 2 6; R wl_5_2.out ./wl 5 2 1; wait
R s2v_2_7.out ./s2v 2 7; R wl_5_3.out ./wl 5 3 8; wait
R s2v_2_8.out ./s2v 2 8; R wl_7_2.out ./wl 7 2 1; wait
R s2v_3_2.out ./s2v 3 2; R wl_11_2.out ./wl 11 2 5; wait
R s2v_3_3.out ./s2v 3 3; R wl_13_2.out ./wl 13 2 25; wait
R s2v_3_4.out ./s2v 3 4; R s2v_5_2.out ./s2v 5 2; wait
R s2v_3_5.out ./s2v 3 5; R s2v_5_3.out ./s2v 5 3; wait
R s2v_7_2.out ./s2v 7 2; R s2v_7_3.out ./s2v 7 3; wait
R s2v_11_2.out ./s2v 11 2; R s2v_13_2.out ./s2v 13 2; wait
R s2v_17_2.out ./s2v 17 2; R s2v_19_2.out ./s2v 19 2; wait
touch runA.done
