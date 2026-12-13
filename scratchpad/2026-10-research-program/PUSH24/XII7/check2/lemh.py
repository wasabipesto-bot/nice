"""Lemma H, own test: max over directions psi of the best subset sum (all j with cos>0) vs the bound."""
import sys, random, cmath, math
sys.dont_write_bytecode = True
r = random.Random(11); worst = 0
def e(t): return cmath.exp(2j * math.pi * t)
for trial in range(3000):
    T = r.randrange(2, 60)
    kind = trial % 3
    if kind == 0: th = [r.random() for _ in range(T)]
    elif kind == 1:
        c = [r.random() for _ in range(r.randrange(1, 5))]; th = [r.choice(c) + r.gauss(0, 0.01) for _ in range(T)]
    else:
        a, d = r.random(), r.random() * 0.2; th = [a + d * j for j in range(T)]
    S1 = abs(sum(e(t) for t in th)); S2 = abs(sum(e(2 * t) for t in th))
    bound = math.sqrt(2) / 4 * T + S1 / 2 + math.sqrt(2) / 8 * S2
    best = 0
    for k in range(720):
        psi = k / 720
        best = max(best, sum(math.cos(2 * math.pi * (t - psi)) for t in th if math.cos(2 * math.pi * (t - psi)) > 0))
    worst = max(worst, best / bound)
print('Lemma H: 3000 samples, max (best half-plane subset)/bound = %.6f' % worst)
