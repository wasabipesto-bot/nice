# leg 12, job A: tri12 (largest common columns of a two-fibre triple; exact) and pair12 (pairs across fibres: runs, Lemma RUN).
# Two programs at a time, each nice -> perl (alarm) -> exec, so $! is the program's own PID; one output file per program.
echo $$ >> runA.pids
R() { o=$1; shift; nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 3600 "$@" > $o 2>&1 & echo $! >> runA.pids; }
cc -O2 -o tri12 tri12.c -lm && cc -O2 -o pair12 pair12.c -lm
R t_7_2.out ./tri12 7 2; R p_7_2.out ./pair12 7 2 1000 6; wait
R t_12_2.out ./tri12 12 2; R p_13_2.out ./pair12 13 2 3000 6; wait
R t_19_2.out ./tri12 19 2; R p_19_2.out ./pair12 19 2 7000 6; wait
R t_21_2.out ./tri12 21 2; R p_5_3.out ./pair12 5 3 1000 6; wait
R t_23_2.out ./tri12 23 2; R p_23_2.out ./pair12 23 2 2000 6; wait
R t_29_2.out ./tri12 29 2; R p_29_2.out ./pair12 29 2 600 6; wait
R t_31_2.out ./tri12 31 2; R p_31_2.out ./pair12 31 2 400 6; wait
R t_37_2.out ./tri12 37 2; R p_37_2.out ./pair12 37 2 200 6; wait
R t_41_2.out ./tri12 41 2; R p_41_2.out ./pair12 41 2 150 6; wait
R t_43_2.out ./tri12 43 2; R p_43_2.out ./pair12 43 2 120 6; wait
R t_47_2.out ./tri12 47 2; R p_47_2.out ./pair12 47 2 100 6; wait
R t_5_3.out ./tri12 5 3; R p_7_3.out ./pair12 7 3 600 6; wait
R t_7_3.out ./tri12 7 3; R t_11_3.out ./tri12 11 3; wait
touch runA.done
