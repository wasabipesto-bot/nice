# leg 8, job A: en8 (rectangles, units) and tri8 (per-triple Dmin) in pairs; every program PID recorded via $!
echo $$ >> runA.pids
pair() { nice -n 19 ./en8 $1 6 4 >> runA_en.out 2>&1 & echo $! >> runA.pids; nice -n 19 ./tri8 $2 >> runA_tri.out 2>&1 & echo $! >> runA.pids; wait; }
cc -O2 -o en8 en8.c -lm && cc -O2 -o tri8 tri8.c -lm
for b in 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 30 36 40; do nice -n 19 ./en8 $b 1 1 6 4 >> runA_en.out 2>&1 & echo $! >> runA.pids; wait; done
pair "3 2 1" "3 2 1 100000 40"
pair "4 2 1" "4 2 1 100000 40"
pair "5 2 1" "5 2 1 100000 40"
pair "6 2 1" "6 2 1 100000 40"
pair "7 2 1" "7 2 1 100000 40"
pair "8 2 1" "8 2 1 100000 40"
pair "9 2 1" "9 2 1 100000 40"
pair "10 2 1" "10 2 1 100000 40"
pair "11 2 1" "3 3 1 100000 40"
pair "12 2 1" "4 3 1 100000 40"
pair "13 2 1" "11 2 1 600 40"
pair "14 2 1" "12 2 1 600 40"
pair "3 3 1" "13 2 1 600 40"
pair "4 3 1" "14 2 1 600 40"
pair "5 3 1" "5 3 1 400 40"
pair "6 3 1" "6 3 1 400 40"
pair "22 2 1" "2 6 1 100000 40"
pair "23 2 1" "2 8 1 2000 40"
pair "24 2 1" "24 2 1 300 40"
pair "25 2 1" "25 2 1 300 40"
pair "26 2 1" "26 2 1 300 40"
touch runA.done
