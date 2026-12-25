echo "PID $$" > runB.pids
for a in "2 10 0 10 1024" "2 12 0 8 2048" "3 6 0 10 729" "3 8 0 8 2048" "5 4 0 10 625" "7 3 0 10 343" "6 3 0 10 216" "6 4 0 8 1296" "10 3 0 10 1000" "12 3 0 10 1728" "15 3 0 8 3375" "30 2 0 10 900" "30 3 0 8 3000" "42 2 0 10 1764" "60 2 0 8 3600" "210 1 0 10 210" "210 2 0 8 4000" "2310 1 0 10 2310" "2310 2 0 6 2000" "30030 1 0 6 30030"; do nice -n 19 timeout 400 ./rp $a 300000 >> runB.out 2>&1 & echo "child $! rp $a" >> runB.pids; wait $!; done
for a in "6 1" "6 2" "6 3" "10 1" "10 2" "12 1" "12 2" "15 1" "15 2" "30 1" "42 1" "60 1" "210 1" "2310 1" "6 4" "10 3" "12 3" "30 2" "42 2"; do nice -n 19 timeout 300 ./rect0 $a 0 >> rect0.out 2>&1 & echo "child $! rect0 $a" >> runB.pids; wait $! || echo "TIMEOUT or error: $a" >> rect0.out; done
echo done > runB.done
