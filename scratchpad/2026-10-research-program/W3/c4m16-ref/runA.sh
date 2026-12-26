cc -O2 -o thr thr.c -lm > runA.out 2>&1
cc -O2 -o idt idt.c -lm >> runA.out 2>&1
run(){ nice -n 19 perl -e 'alarm shift; exec @ARGV' "$@" >> runA.out 2>&1 &
  echo "$2 $! $(date -u +%H:%M:%S) $*" >> runA.pids; wait $!; }
echo "== bc" >> runA.out; run 60 bc -l chk16.bc
echo "== thr" >> runA.out; run 300 ./thr
for a in "2 3 1" "2 5 1" "2 6 1" "3 2 1" "3 3 1" "3 4 1" "5 2 1" "7 2 1"; do echo "== idt $a" >> runA.out; run 300 ./idt $a; done
date -u +%H:%M:%S > runA.done
