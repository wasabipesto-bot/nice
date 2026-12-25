# leg 8, job C: en8m (best rectangle meeting >= 2 fibres) and lyf (Lemmas LYF, 2C); one program at a time, PIDs via $!
echo $$ >> runC.pids
cc -O2 -o lyf lyf.c
for a in "3 2" "4 2" "5 2" "6 2" "7 2" "8 2" "9 2" "10 2" "11 2" "12 2" "13 2" "14 2" "3 3" "4 3" "5 3" "6 3"; do nice -n 19 ./en8m $a 1 1 4 >> runC_mf.out 2>&1 & echo $! >> runC.pids; wait; done
for a in "7 2 294" "5 2 100" "4 3 192" "3 4 162" "9 2 300" "12 2 150" "13 2 150" "5 3 200" "2 8 300" "8 3 100"; do nice -n 19 ./lyf $a >> runC.out 2>&1 & echo $! >> runC.pids; wait; done
touch runC.done
