echo "PID $$" > smoke.pids
cc -O2 -o rp rp.c -lm > smoke.out 2>&1 & echo "child $! cc rp" >> smoke.pids; wait $!
cc -O2 -o rect0 rect0.c -lm >> smoke.out 2>&1 & echo "child $! cc rect0" >> smoke.pids; wait $!
for a in "1024 1 1 2 219 300000 219" "2048 1 1 2 451 300000 451" "8192 1 1 2 1547 300000 1547" "8 2 1 10 64 300000" "6 3 0 10 216 300000"; do nice -n 19 timeout 120 ./rp $a >> smoke.out 2>&1 & echo "child $! rp $a" >> smoke.pids; wait $!; done
echo done > smoke.done
