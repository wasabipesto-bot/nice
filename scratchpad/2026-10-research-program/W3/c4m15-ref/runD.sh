nice -n 19 perl -e 'alarm shift; exec @ARGV' 60 bc -l chk.bc > runD.out 2>&1 &
echo "bc $! $(date -u +%H:%M:%S)" >> runD.pids
wait $!
date -u +%H:%M:%S > runD.done
