# second test batch: the no-3 mutant of Lemma LY; Lemma AB on pairs, collinear triples and S0 blocks (e = 0)
for a in "12 1 0" "30 1 0" "60 1 0" "9 2 0" "12 2 0" "6 3 0" "12 1 1" "15 1 1" "24 1 1" "6 2 1"; do sh -c "python3 lytest.py $a"; done
for b in $(seq 5 40); do python3 s0test.py $b 1; done
for b in $(seq 3 8); do python3 s0test.py $b 2; done
for b in 3 4; do python3 s0test.py $b 3; done
