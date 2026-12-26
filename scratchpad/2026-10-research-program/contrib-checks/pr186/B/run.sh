# PR 186 referee B: one sequential run (one computing process at a time). Started with
#   nohup nice -n 19 bash run.sh > run.out 2>&1 &   ; PID in run.pid; marker DONE at the end.
cd ~/claude/contrib-check-pr186-b || exit 1
ulimit -v 3000000 2>/dev/null
PY=/opt/homebrew/bin/python3
echo "start $(date -u)"
$PY -I -B scales.py 100000
$PY -I -B ranks.py
$PY -I -B cube.py
echo "== rect: power case, smallest non-vacuous (b, s), then more; mutant K = 1 at the end"
for a in "2 2048" "2 4096" "3 729" "3 2187" "4 1024" "5 625" "6 1296" "7 343" "8 512" "10 1000" "11 1331" "13 2197" "16 256" "17 289" "20 400" "27 729" "30 900" "64 64" "125 125"; do
  set -- $a; timeout 300 ./rect $1 $2 $2
done
echo "== rect: general B (theorem windows: any B >= b, X in [0, bB))"
for a in "2 1000" "2 1500" "2 3000" "3 1000" "4 2000" "6 1000" "8 1000" "10 1331" "12 1728" "5 1024"; do
  set -- $a; timeout 300 ./rect $1 $2 0
done
echo "== rect mutants (K = 1): the comparison can fail"
timeout 600 ./rect 3 729 729 1; timeout 600 ./rect 2 1000 0 1
echo "== lemmas"
for a in "7 343 343 -1" "2 2048 2048 -1" "3 729 729 -1" "16 256 256 -1" "10 1000 1000 3000000" "2 1000 0 -1" "8 1000 0 3000000" "12 1728 0 2000000"; do
  set -- $a; timeout 300 ./lemmas $1 $2 $3 $4
done
echo "end $(date -u)"
touch DONE
