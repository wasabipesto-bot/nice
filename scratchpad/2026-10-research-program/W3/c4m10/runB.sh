# leg 10, job B: lt (Lemma T, all columns), fam10b (columns near B/3, 3 not dividing b), col10 (more bases, base named on
# every line, each program its own output file), mc (the open statement (MC)); two programs at a time,
# each nice -> perl (alarm) -> exec program, so $! is the program's own PID.
echo $$ >> runB.pids
R() { o=$1; shift; nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 600 "$@" >> $o 2>&1 & echo $! >> runB.pids; }
cc -O2 -o fam10b fam10b.c -lm && cc -O2 -o lt lt.c && cc -O2 -o mc mc.c -lm && cc -O2 -o col10 col10.c -lm
R lt.out ./lt 21 2 3; R mc_6.out ./mc 6 2 1 10 12; wait
R lt.out ./lt 21 3 3; R mc_8.out ./mc 8 2 1 10 12; wait
R lt.out ./lt 12 2 4; R mc_9.out ./mc 9 2 1 10 12; wait
R lt.out ./lt 12 2 6; R mc_10.out ./mc 10 2 1 10 12; wait
R lt.out ./lt 12 3 9; R mc_12.out ./mc 12 2 1 10 12; wait
R lt.out ./lt 18 2 6; R mc_14.out ./mc 14 2 1 10 12; wait
R lt.out ./lt 20 2 5; R mc_15.out ./mc 15 2 1 10 12; wait
R lt.out ./lt 8 3 4; R mc_18.out ./mc 18 2 1 10 12; wait
R lt.out ./lt 63 2 3; R mc_20.out ./mc 20 2 1 10 12; wait
R lt.out ./lt 10 3 5; R mc_21.out ./mc 21 2 1 10 12; wait
R near.out ./fam10b 35 2 0 408 817 2; R c48.out ./col10 48 2 12; wait
R near.out ./fam10b 35 2 0 409 817 2; R c72.out ./col10 72 2 9; wait
R near.out ./fam10b 70 2 0 1633 3267 2; R c60.out ./col10 60 2 12; wait
R near.out ./fam10b 91 2 0 2760 5521 2; R c24.out ./col10 24 2 18; wait
R near.out ./fam10b 91 2 0 2761 5521 2; R c96.out ./col10 96 2 9; wait
R near.out ./fam10b 133 2 0 5896 11793 2; R c36.out ./col10 36 2 18; wait
R near.out ./fam10b 133 2 0 5897 11793 2; R near2.out ./fam10b 21 2 0 146 294 2; wait
R near.out ./fam10b 21 2 0 148 294 2; R near2.out ./fam10b 21 2 0 147 295 2; wait
touch runB.done
