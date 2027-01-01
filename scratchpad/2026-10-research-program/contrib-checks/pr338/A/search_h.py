# Referee A, PR 338, point (h): witnesses (xi, Z) against lowerCount b s 1 (density b p s).
# A witness: Z subset of range b, #Z >= 7s (i.e. at most 3s digits removed), xi in [0,1), no j in wide with the event.
# Points whose 2s letters repeat are never good; the others must each meet the removed set R (#R <= 3s).
# Usage: search_h.py b p a_numerators... (xi = a/D for each a given; D = (b-1) p^(2s)); seconds budget via env-free arg.
import sys, random, time
from fractions import Fraction as Fr
from math import ceil

MAXPTS = 3_000_000          # size limit

def top(b, n, s):
    d = []
    while n:
        n, r = divmod(n, b); d.append(r)
    return d[::-1][:s]

def point_sets(b, p, a):
    s = b // 10; B = b**s; D = (b - 1) * p**(2 * s); N = Fr(B, D); xi = Fr(a, D)
    lo, hi = ceil(N / 2 - xi), ceil(Fr(199, 200) * N - xi)
    assert hi - lo <= MAXPTS
    sets = []; total = 0
    for j in range(lo, hi):
        x = a + D * j                  # = B * (j + xi)/N, shown equal in own_controls
        w = top(b, (x * B)**2, s) + top(b, (x * B)**3, s)
        total += 1
        if len(set(w)) == 2 * s:
            m = 0
            for d in w: m |= 1 << d
            sets.append(m)
    return N, total, sets

def unhit(sets, R):
    return sum(1 for m in sets if not (m & R))

def search(b, sets, k, budget, seed):
    rnd = random.Random(seed); t0 = time.time(); best = None; bestR = 0
    sets = list(set(sets))
    while time.time() - t0 < budget:
        R = 0; rest = sets
        for _ in range(k):                       # randomised greedy
            cnt = [0] * b
            for m in rest:
                mm = m
                while mm:
                    low = mm & -mm; cnt[low.bit_length() - 1] += 1; mm ^= low
            top3 = sorted(range(b), key=lambda d: -cnt[d] - rnd.random() * 0.5)[:3]
            d = rnd.choice(top3[:1] * 3 + top3)
            R |= 1 << d; rest = [m for m in rest if not (m >> d) & 1]
        u = len(rest)
        improved = True                          # swap local search
        while improved and u > 0 and time.time() - t0 < budget:
            improved = False
            ins = [d for d in range(b) if (R >> d) & 1]; outs = [d for d in range(b) if not (R >> d) & 1]
            rnd.shuffle(ins); rnd.shuffle(outs)
            for d in ins:
                for e in outs:
                    R2 = (R & ~(1 << d)) | (1 << e)
                    u2 = unhit(sets, R2)
                    if u2 < u:
                        R, u, improved = R2, u2, True; break
                if improved: break
        if best is None or u < best:
            best, bestR = u, R
        if best == 0: break
    return best, bestR

if __name__ == '__main__':
    b, p = int(sys.argv[1]), int(sys.argv[2]); budget = float(sys.argv[3])
    s = b // 10; D = (b - 1) * p**(2 * s)
    def parse(v):                      # 'n/d' means floor(D*n/d); an integer means a itself
        if '/' in v:
            n, d = map(int, v.split('/')); return D * n // d
        return int(v)
    for a in [parse(v) for v in sys.argv[4:]]:
        assert 0 <= a < D
        N, total, sets = point_sets(b, p, a)
        best, R = search(b, sets, 3 * s, budget, seed=a + 1)
        Z = [d for d in range(b) if not (R >> d) & 1]
        # independent re-check of the witness with Fractions and the letter definition, when it is a witness
        ok = None
        if best == 0:
            from fractions import Fraction as F
            from math import floor
            def letter(k, u): return floor(b**(k + 1) * u) - b * floor(b**k * u)
            xi = F(a, D); lo, hi = ceil(N / 2 - xi), ceil(F(199, 200) * N - xi)
            ok = True
            for j in range(lo, hi):
                t = (j + xi) / N
                w = [letter(s - 1 - i // 2, t**2 if i % 2 == 0 else t**3) for i in range(2 * s)]
                if len(set(w)) == 2 * s and all(c in Z for c in w): ok = False; break
        print(f"b={b} p={p} s={s} N={float(N):.6g} xi={a}/{D} wide={total} nodup={len(sets)} "
              f"removed<= {3*s}: least unhit found={best} #Z={len(Z)} Z={Z} witness_rechecked={ok}")
        sys.stdout.flush()
