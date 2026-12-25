echo "PID $$" > runR2.pids
for a in "6 2 1 10 36" "6 3 1 10 216" "6 4 1 8 512" "10 2 1 10 100" "10 3 1 10 512" "12 2 1 10 144" "12 3 1 10 512" "15 2 1 10 225" "30 2 1 10 512" "30 3 1 8 512" "42 2 1 10 512" "60 2 1 8 512" "210 2 1 8 256" "420 2 1 6 128" "2310 1 1 10 2310" "2 10 0 10 1024" "6 4 0 8 512" "30 3 0 8 512" "3 8 0 8 1024"; do timeout 300 ./rcount $a 300000 & echo "child $! $a" >> runR2.pids; wait $!; done
cp ../../w3-c4qw-ref/wstar.c . 2>/dev/null; cc -O2 -o wstar wstar.c -lm; timeout 580 ./wstar 24 2 1 2 0 > wstar24.out 2>&1 & echo "child $! wstar 24 2 1 2" >> runR2.pids; wait $!
echo done > runR2.done
