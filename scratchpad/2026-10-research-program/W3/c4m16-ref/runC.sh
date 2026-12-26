cc -O2 -o s2a s2a.c -lm > runC.out 2>&1
run(){ nice -n 19 perl -e 'alarm shift; exec @ARGV' "$@" >> runC.out 2>&1 &
  echo "$2 $! $(date -u +%H:%M:%S) $*" >> runC.pids; wait $!; }
for a in "2 2" "2 3" "3 2" "2 5" "2 6" "2 7" "3 3" "3 4" "5 2" "5 3" "7 2" "11 2" "13 2"; do run 300 ./s2a $a; done
date -u +%H:%M:%S > runC.done
