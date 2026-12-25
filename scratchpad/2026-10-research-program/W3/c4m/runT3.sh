for a in "7 1 1" "10 1 1" "12 1 1" "14 1 1" "5 2 1" "6 2 1" "7 1 2" "10 1 0" "6 2 0"; do sh -c "python3 abe.py $a"; done
for b in $(seq 5 40); do python3 s0test.py $b 1; done
for b in $(seq 3 8); do python3 s0test.py $b 2; done
