for b in $(seq 5 40); do python3 s0test.py $b 1; done
for b in $(seq 3 8); do python3 s0test.py $b 2; done
for b in 3 4; do python3 s0test.py $b 3; done
for a in "30 1 10" "60 1 20" "120 1 40" "6 2 12" "10 2 20" "12 2 24" "15 2 15" "4 3 16" "6 3 12"; do sh -c "python3 apblock.py $a"; done
