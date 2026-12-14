"""Test 3: restab's per-prime lines (restab_small.out) against an independent computation: K_G(m) by brute force
from the definition, B(pair) from the definitions of Lemma 5(b) with exact integer cubes, E with L, Phi."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from libB import classes_brute, F

theta = 0.07
worst = 0.0; bad = 0; n = 0
for line in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'restab_small.out')):
    f = line.split(); G = int(f[0][2:]); M = int(f[2]); nd = int(f[3]); npairs = int(f[4])
    maxB_r = float(f[5]); Phi_r = float(f[6])
    m = G * M; b = m + 1; L = -(-b // 5); Gm = G * m
    K = classes_brute(G, m)
    cG = G * m / (theta * m - 5)
    def B(X):
        if X % M == 0: return float('inf')
        s = 0.0
        for j in range(1, 2 * G):
            r = j * X % Gm; d = min(r, Gm - r)
            t = 1.0 if d == 0 else min(1.0, (cG / d) ** 2)
            s += 2 * F(j * M / b) * t
        return s
    maxB = 0.0; np_ = 0
    for a in K:
        for c in K:
            if a == c or a + c == m: continue
            np_ += 1
            X1 = 3 * a * c * c - 2 * c ** 3; X7 = 3 * a * a * c - 2 * a ** 3
            X5 = a ** 3 + 3 * a * c * c - 6 * a * a * c; X3 = c ** 3 - 6 * a * c * c + 3 * a * a * c
            bp = max(min(B(X1), B(X5), B(X7)), min(B(X1), B(X3), B(X7)))
            maxB = max(maxB, bp)
    E = 8 * math.sqrt(M) * b / ((theta * m - 4) * (L - theta * m - 4))
    Phi = maxB + E + 3 * math.pi ** 2 / (4 * b ** 3)
    n += 1
    dev = max(abs(maxB - maxB_r), abs(Phi - Phi_r))
    flag = (len(K) != nd) or (np_ != npairs) or dev > 1e-9
    bad += flag; worst = max(worst, dev)
    print('G=%d M=%d digits %d/%d pairs %d/%d maxB %.3e/%.3e Phi %.9f/%.9f %s' %
          (G, M, len(K), nd, np_, npairs, maxB, maxB_r, Phi, Phi_r, 'MISMATCH' if flag else ''))
print('primes %d, mismatches %d, largest deviation %.2e' % (n, bad, worst))
