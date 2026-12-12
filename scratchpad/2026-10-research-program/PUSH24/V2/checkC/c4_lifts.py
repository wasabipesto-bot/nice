"""C4: Lemma 7.4 mechanism for composite p with the real coset data.
(1) Lemma 2.4 (d), (e) exhaustively: for every k', every delta (p !| delta), every xi in the coset: the multiset
    {xi + 3k'p*Lam mod d^2 : Lam mod d^2/p} is the coset with equal multiplicities, and the coset average of
    pi(xi'/d^2)/P equals omega_{k'}(delta).  (Hence E over lifts = omega, for every xi(0) in the coset.)
(2) Second moment: X = sum_i f_i(L_{i-1}, L_i) for a real Lemma 4.1 difference list and an ADVERSARIAL xi(0)
    (per column the coset element maximising [pi/P]_c - omega_c), lifts uniform on {0..4p-1}; report
    max_c |X_c - Xbar_c| / sqrt(m) (Chebyshev in the proof uses Var < m).
usage: c4_lifts.py b M0,M0,..."""
import sys, random, time
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cc import *
from math import sqrt

b = int(sys.argv[1])
M0s = [int(x) for x in sys.argv[2].split(',')]
p, d, P, ups = params(b)
D2 = d * d
t = time.time()
# pi(xi/d^2)/P for every xi != 0 (orbit under multiplication by b; P is a multiple of the orbit length)
pin = {}
for xi in range(1, D2):
    cnt = [0] * b
    x = xi
    L = 0
    while True:
        cnt[(b * x) // D2] += 1
        L += 1
        x = (x * b) % D2
        if x == xi:
            break
    assert P % L == 0
    pin[xi] = [Fr(c, L) for c in cnt]
print('b=%d p=%d d=%d d^2=%d P=%d: pi computed for all xi [%.1fs]' % (b, p, d, D2, P, time.time() - t))
nco = 0
for kp in (1, 2):
    g = gcd(3 * kp, D2 // p)
    for dl in range(1, p):
        if dl % p == 0:
            continue
        mod = g * p
        r = (3 * kp * dl) % mod
        coset = list(range(r, D2, mod))
        cs = set(coset)
        om = omega(b, kp, dl)
        avg = [sum(pin[x][c] for x in coset) / len(coset) for c in range(b)]
        assert avg == om, (kp, dl)
        for xi in coset:
            mult = {}
            for Lam in range(D2 // p):
                y = (xi + 3 * kp * p * Lam) % D2
                mult[y] = mult.get(y, 0) + 1
            assert set(mult) == cs and len(set(mult.values())) == 1
        nco += 1
print('Lemma 2.4 (d),(e): verified for %d (k\', delta) cosets, every element [%.1fs]' % (nco, time.time() - t))
dev_pi = max(abs(pin[x][c] - omega(b, 1, dl)[c]) for dl in range(1, p) for x in range((3 * dl) % (gcd(3, D2 // p) * p), D2, gcd(3, D2 // p) * p) for c in range(b))
print('  max per-column deviation |pi/P - omega| (k\'=1) = %.4f  (this is what the lifts must average out)' % float(dev_pi))

Dz = design(b)
rng = random.Random(20261212)
for M0 in M0s:
    n = string_counts(p, M0, Dz['marg'][1])
    s = string_explicit(p, n)
    m = len(s)
    for kp in (1, 2):
        g = gcd(3 * kp, D2 // p)
        mod = g * p
        dls = [(ups * ((s[i - 1] - s[i]) % p)) % p for i in range(3, m)]
        worst = 0.0
        for c in range(b):
            # adversarial xi(0) per column for this digit c
            choice = {}
            for dl in set(dls):
                if dl == 0:
                    continue
                r = (3 * kp * dl) % mod
                choice[dl] = max(range(r, D2, mod), key=lambda x: pin[x][c])
            L = [rng.randrange(4 * p) for _ in range(m)]
            X = 0.0
            Xb = Fr(0)
            omc = {dl: omega(b, kp, dl)[c] for dl in choice}
            nb = 0
            for idx, dl in enumerate(dls):
                if dl == 0:
                    continue
                i = idx + 3
                xi = (choice[dl] + 3 * kp * p * (L[i - 1] - L[i])) % D2
                X += float(pin[xi][c])
                Xb += omc[dl]
                nb += 1
            dev = abs(X - float(Xb)) / sqrt(m)
            worst = max(worst, dev)
        print('  M0=%d m=%d k\'=%d: max_c |X_c - Xbar_c|/sqrt(m) = %.4f  (Chebyshev scale sqrt(Var/m) <= %.3f)  [%.1fs]'
              % (M0, m, kp, worst, sqrt(0.75), time.time() - t))
