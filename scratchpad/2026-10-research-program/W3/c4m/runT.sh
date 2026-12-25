# tests of Lemma LY, Corollary LY0, Lemma AF (lytest.py), exhaustive per parameter set
for b in $(seq 5 120); do python3 lytest.py $b 1 0; done
for b in $(seq 4 16); do python3 lytest.py $b 2 0; done
for b in $(seq 3 7); do python3 lytest.py $b 3 0; done
for b in $(seq 5 30); do python3 lytest.py $b 1 1; done
for b in $(seq 4 9); do python3 lytest.py $b 2 1; done
