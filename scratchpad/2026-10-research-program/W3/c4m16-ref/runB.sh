cc -O2 -o s2c s2c.c -lm > runB.out 2>&1
run(){ nice -n 19 perl -e 'alarm shift; exec @ARGV' "$@" >> runB.out 2>&1 &
  echo "$2 $! $(date -u +%H:%M:%S) $*" >> runB.pids; wait $!; }
for a in "2 2" "2 3" "3 2" "2 7" "3 5" "2 10" "3 6" "11 3" "29 2" "37 2"; do run 400 ./s2c $a; done
date -u +%H:%M:%S > runB.done
