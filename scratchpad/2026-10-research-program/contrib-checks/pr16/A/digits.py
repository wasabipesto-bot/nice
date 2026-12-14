"""Referee A, PR16: exact tests of the digit model (2), trimming 2p+1, zero phases,
and the anchor coefficient X = x^p of PROOF.md section 3. Own code, stdlib only."""
import random, sys
from fractions import Fraction
from math import comb

def digits_low(n, b):
    out = []
    while n:
        out.append(n % b); n //= b
    return out

def word_runs(w):  # w high-to-low digits
    runs = []
    for d in w:
        if runs and runs[-1][0] == d: runs[-1][1] += 1
        else: runs.append([d, 1])
    return runs

def changes(w):
    """mn = sum c * b^e with e = L - j, j high-end index; only nonzero changes
    plus both endpoints (K = k+1 terms)."""
    L = len(w); a = [0] + list(w) + [0]
    out = {}
    for j in range(L + 1):
        c = a[j + 1] - a[j]
        if c != 0 or j == 0 or j == L:
            out[L - j] = out.get(L - j, 0) + c
    return out

def power_expansion(ch, p):
    Z = {0: 1}
    for _ in range(p):
        nZ = {}
        for e1, z1 in Z.items():
            for e2, z2 in ch.items():
                nZ[e1 + e2] = nZ.get(e1 + e2, 0) + z1 * z2
        Z = nZ
    return Z  # keep zero coefficients as junctions

def check_word(w, b, stats):
    m = b - 1
    n = 0
    for d in w: n = n * b + d
    ch = changes(w)
    K = len(ch)
    assert m * n == sum(c * b**e for e, c in ch.items())
    for p in (2, 3):
        Z = power_expansion(ch, p)
        assert sum(z * b**e for e, z in Z.items()) == (m * n) ** p
        junc = sorted(Z)
        assert len(junc) <= K ** p
        dig = digits_low(n ** p, b)
        for i, d in enumerate(dig):
            j0 = max(e for e in junc if e <= i)
            if i < j0 + 2 * p + 1:
                stats['trimmed'] += 1; continue
            X = sum(z for e, z in Z.items() if e > i)
            U = sum(e * z for e, z in Z.items() if e > i)
            if p == 2:
                F = Fraction(X, m) + U - (i + 1) * X
            else:
                P0 = sum(z * comb(e - i - 1, 2) for e, z in Z.items() if e > i)
                F = P0 + Fraction(U - (i + 1) * X, m) + Fraction(X, m * m)
            ph = (F / m) % 1
            if ph == 0:
                stats['zero'] += 1
                if d not in (0, m): stats['FAIL_zero'] += 1
                continue
            pred = (b * ph.numerator) // ph.denominator
            stats['checked'] += 1
            if pred != d:
                stats['FAIL'] += 1
                print('FAIL', b, w, p, i, d, pred); sys.exit(1)
        # anchor: first run of length l from the high end with prefix t;
        # gap between high-end indices p*t and t+l has X = x^p when l > (p-1)t
        L = len(w); t = 0
        for x, l in word_runs(w):
            if l > (p - 1) * t + 1:
                lo, hi = p * L - (t + l), p * L - p * t  # exponents
                inside = [e for e in junc if lo < e < hi]
                if inside: stats['FAIL_anchor_junction'] += 1
                for i in (lo, hi - 1):
                    X = sum(z for e, z in Z.items() if e > i)
                    if X != x ** p: stats['FAIL_anchor_X'] += 1
                stats['anchor'] += 1
            t += l

def rand_word(b, k, L):
    # k runs, lengths summing to L, adjacent digits distinct, leading digit nonzero
    cuts = sorted(random.sample(range(1, L), k - 1)) if k > 1 else []
    lens = [y - x for x, y in zip([0] + cuts, cuts + [L])]
    w, prev = [], None
    for idx, ln in enumerate(lens):
        choices = [d for d in range(b) if d != prev and not (idx == 0 and d == 0)]
        # bias towards edge digits 0, 1, m
        d = random.choice(choices + [c for c in (0, 1, b - 1) if c in choices] * 3)
        w += [d] * ln; prev = d
    return w

if __name__ == '__main__':
    random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    stats = {k: 0 for k in ('checked', 'trimmed', 'zero', 'FAIL', 'FAIL_zero', 'anchor',
                            'FAIL_anchor_junction', 'FAIL_anchor_X')}
    words = 0
    for b in list(range(3, 40)) + [64, 97, 100, 128, 255, 256, 1000, 1024]:
        for k in range(1, 6):
            for _ in range(6):
                L = random.randint(max(k, 1), max(k, 40))
                if L < k: continue
                w = rand_word(b, k, L)
                if len(word_runs(w)) != k: continue
                check_word(w, b, stats); words += 1
    print('words', words, stats)
