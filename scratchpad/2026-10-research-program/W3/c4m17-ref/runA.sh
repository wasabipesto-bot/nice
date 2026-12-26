cc -O2 -o thr thr.c -lm > runA.out 2>&1; cc -O2 -o ycore ycore.c >> runA.out 2>&1; cc -O2 -o ex30 ex30.c >> runA.out 2>&1
run(){ nice -n 19 perl -e 'alarm shift; exec @ARGV' "$@" >> runA.out 2>&1 &
  echo "$2 $! $(date -u +%H:%M:%S) $*" >> runA.pids; wait $!; }
echo "== bc" >> runA.out; run 60 bc -l chk17.bc
echo "== thr" >> runA.out; run 300 ./thr
echo "== ex30" >> runA.out; run 60 ./ex30
for a in "6 2" "6 3" "10 2" "12 2" "4 4" "14 2" "15 2"; do run 300 ./ycore $a; done
date -u +%H:%M:%S > runA.done
