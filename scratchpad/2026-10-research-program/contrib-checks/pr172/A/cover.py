# Referee A, PR 172: the covering lemma (2), exhaustive maxima on small intervals.
# max |S|, S subset of integers in [0, V] (translation invariant), with Q | Delta(a,c)
# for every triple of S (a, c the two gaps, Delta = a c (a+c)/gcd(a,c)),
# against 2V/sqrt(Q) + 2^omega(Q).  Also the structured two-class sets at large V.
import sys, time
from math import gcd, isqrt

def Dl(a, c):
    return a * c * (a + c) // gcd(a, c)

def omega(q):
    w, p = 0, 2
    while p * p <= q:
        if q % p == 0:
            w += 1
            while q % p == 0:
                q //= p
        p += 1
    return w + (q > 1)

def ok_triple(x, y, z, Q):
    return Dl(y - x, z - y) % Q == 0

def maxset(V, Q, tlimit):
    t0 = time.time()
    best = [0, None]
    pts = list(range(V + 1))
    def rec(S, cand):
        if time.time() - t0 > tlimit:
            raise TimeoutError
        if len(S) + len(cand) <= best[0]:
            return
        if not cand:
            best[0] = len(S); best[1] = list(S); return
        x = cand[0]
        # include x (S sorted, x larger than all of S)
        newc = []
        S2 = S + [x]
        for y in cand[1:]:
            good = True
            for i in range(len(S2)):
                for j in range(i + 1, len(S2)):
                    if not ok_triple(S2[i], S2[j], y, Q):
                        good = False; break
                if not good:
                    break
            if good:
                newc.append(y)
        rec(S2, newc)
        rec(S, cand[1:])
    # translation: WLOG 0 in S
    rec([0], [y for y in pts[1:]])
    return best

def bound_ok(size, V, Q):
    # size <= 2V/sqrt(Q) + 2^w  <=>  (size - 2^w) <= 0 or (size-2^w)^2 Q <= 4V^2
    x = size - 2 ** omega(Q)
    return x <= 0 or x * x * Q <= 4 * V * V

worst = []
Qs = list(range(1, 65)) + [72, 81, 96, 100, 128, 144, 210, 216, 243, 256, 420, 625, 900, 1024, 2310]
for Q in Qs:
    for V in (1, 2, 3, 5, 8, 12, 17, 24, 32, 40):
        try:
            size, S = maxset(V, Q, 20)
        except TimeoutError:
            print("timeout", Q, V); sys.stdout.flush(); break
        ok = bound_ok(size, V, Q)
        ratio = (size - 2 ** omega(Q)) / (2 * V / Q ** 0.5)
        worst.append((ratio, Q, V, size))
        if not ok:
            print("VIOLATION", Q, V, size, S)
    sys.stdout.flush()
worst.sort(reverse=True)
print("largest (size-2^w)/(2V/sqrtQ):", worst[:8])

# structured: Q = prod of p^e, per prime two classes mod p^(e-d) with pair valuation d (2d<e)
# or one class mod p^ceil(e/2); CRT combine; check all triples on V up to 600 by brute force
import itertools
def structured(primes, V):
    # primes: list of (p, e, d) ; d = None means one class mod p^ceil(e/2)
    mods, choices = [], []
    for p, e, d in primes:
        if d is None:
            L = p ** ((e + 1) // 2); mods.append(L); choices.append([0])
        else:
            L = p ** (e - d); mods.append(L); choices.append([0, p ** d])
    S = [x for x in range(V + 1) if all(any(x % L == c % L for c in ch) for L, ch in zip(mods, choices))]
    return S
cases = [[(2, 5, 1)], [(3, 5, 1)], [(2, 3, 1), (3, 3, 1)], [(2, 4, 1), (3, 3, 1), (5, 3, 1)],
         [(2, 1, 0), (3, 1, 0), (5, 1, 0), (7, 1, 0)], [(2, 3, 0), (3, 3, 0)], [(5, 4, None), (2, 5, 2)]]
for pr in cases:
    Q = 1
    for p, e, d in pr:
        Q *= p ** e
    S = structured(pr, 400)
    bad = 0
    for i in range(len(S)):
        for j in range(i + 1, len(S)):
            for k in range(j + 1, len(S)):
                if Dl(S[j] - S[i], S[k] - S[j]) % Q:
                    bad += 1
                    break
            if bad: break
        if bad: break
    print("structured", pr, "Q", Q, "size", len(S), "bound", 2 * 400 / Q ** 0.5 + 2 ** omega(Q), "all triples ok" if not bad else "SOME TRIPLE FAILS (construction not admissible)")
    sys.stdout.flush()
