# Lemma 2.8 / 2.9 with P = d^3 (the proof's P), all types c, bases 7..21 (+ c in {1, p-1, p} for 22..33)
import sys, time
sys.path.insert(0, '.')
from ra import *
from high import collision_consts, dvec
from root import base_consts
t0 = time.time(); n = 0
for b in list(range(7, 34)):
    p, d, ups = base_consts(b); P = d ** 3
    if P > 40000: continue
    L0, X, h, a, r = collision_consts(b, P)
    assert L0 % (d * d) == 0 and L0 % (b * b) == (p * p) % (b * b) and (p % 2 == 0 or L0 == p * p)
    assert X % b == 1 and (X // b) % b == b - 6 and b ** h > 6 * X and h % P == 0 and (h == P or b ** (h - P) <= 6 * X)
    for c in (range(1, p + 1) if b <= 21 else (1, p - 1, p)):
        assert 0 <= r[c] < 6 * X and 6 * X * a[c] == c * b ** h + r[c] and L0 * a[c] <= L0 * b ** h
        Kal = (X + c) * b ** h + r[c]; Ksep = X * b ** (h + 3 * P) + c * b ** h + r[c]
        w = (ndigits(Ksep, b) // P + 1) * P
        ca = digit_counts(Kal, b); cs = digit_counts(Ksep, b)
        ca[0] += w - sum(ca); cs[0] += w - sum(cs)
        assert [ca[i] - cs[i] for i in range(b)] == dvec(b, c), (b, c)
        n += 1
print('Lemma 2.8/2.9: Omega(0,K_al,+) - Omega(0,K_sep,+) = d_c for %d (b, c) with P = d^3  (%.0fs)' % (n, time.time() - t0))
