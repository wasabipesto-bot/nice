# leg 12, job B: cen12 (Lemma C12 and centre data); tri12 (fixed: products over |Y| >= 2) rerun at p <= 31; two programs at a time, nice -> perl (alarm) -> exec, $! = program PID.
echo $$ >> runB.pids
R() { o=$1; shift; nice -n 19 perl -e '$t = shift; alarm $t; exec @ARGV' 1800 "$@" > $o 2>&1 & echo $! >> runB.pids; }
cc -O2 -o cen12 cen12.c -lm
R c_7_2.out ./cen12 7 2 41; R c_13_2.out ./cen12 13 2 61; wait
R c_19_2.out ./cen12 19 2 81; R c_29_2.out ./cen12 29 2 101; wait
R c_37_2.out ./cen12 37 2 101; R c_47_2.out ./cen12 47 2 121; wait
R c_5_3.out ./cen12 5 3 61; R c_7_3.out ./cen12 7 3 81; wait
for b in 7 12 19 21 23 29 31; do R tb_$b.out ./tri12 $b 2; wait; done
touch runB.done
