cc -O2 -o s2b s2b.c -lm > runB.out 2>&1
run(){ nice -n 19 perl -e 'alarm shift; exec @ARGV' "$@" >> runB.out 2>&1 &
  echo "$2 $! $(date -u +%H:%M:%S) $*" >> runB.pids; wait $!; }
for a in "6 2 1" "6 3 1" "10 2 1" "12 2 1" "14 2 1" "15 2 1" "18 2 1" "4 4 1" "8 2 1" "9 2 1"; do run 300 ./s2b $a; done
for a in "6 3 0" "4 4 0" "8 3 0" "9 3 0" "22 2 0" "24 2 0" "30 2 0"; do run 400 ./s2b $a; done
date -u +%H:%M:%S > runB.done
