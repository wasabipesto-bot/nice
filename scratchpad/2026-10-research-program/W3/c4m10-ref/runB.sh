R() { lim=$1; shift; nice -n 19 perl -e 'alarm shift; exec @ARGV' $lim "$@" >> runB.out 2>&1 & echo "prog $! $*" >> runB.pids; wait $! || echo "ended by signal or error ($?): $*" >> runB.out; }
echo "PID $$" > runB.pids
for a in "21 2" "21 3" "39 3" "42 2" "63 2" "63 3" "147 2" "273 2" "9 3" "24 3" "15 3"; do R 300 ./f3 F $a; done
for a in "21 2 3" "21 3 3" "12 2 4" "12 2 6" "12 3 9" "20 2 5" "8 3 4" "24 3 9" "63 2 3"; do R 300 ./f3 T $a; done
for a in "12 3 4" "8 3 4" "6 4 6" "10 3 4" "12 4 6" "21 4 7" "4 6 8"; do R 300 ./f3 Q $a; done
R 60 ./grp 14 2 45 98
R 60 ./grp 21 2 1 294
R 60 ./grp 21 2 147 197 294
R 60 ./grp 24 2 64 192 320 448
R 60 ./grp 48 2 256 768 1280 1792
R 60 ./grp 72 2 576 1728 2880 4032
echo done > runB.done
