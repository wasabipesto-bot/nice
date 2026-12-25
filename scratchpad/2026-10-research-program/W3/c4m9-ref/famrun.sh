R() { nice -n 19 perl -e 'alarm 120; exec @ARGV' "$@" >> fam.out 2>&1 & echo "prog $! $*" >> fam.pids; wait $! || echo "ended by signal or error ($?): $*" >> fam.out; }
echo "PID $$" > fam.pids
cc -O2 -o fam fam.c -lm
for a in "6 2" "9 2" "12 2" "15 2" "18 2" "21 2" "24 2" "27 2" "30 2" "33 2" "39 2" "42 2" "48 2" "51 2" "57 2" "63 2" "69 2" "75 2" "87 2" "93 2" "105 2" "3 3" "6 3" "12 3" "15 3" "21 3" "39 3" "21 4"; do R ./fam $a; done
echo done > fam.done
