# Referee B, pull request 338, point (h): can lowerCount b s L (density b p s) hold with L >= 1?
# lowerCount: for every Z subset of range b with #Z >= 7s and every real xi in [0,1), at least L integers j with
# (j+xi)/N in [1/2, 199/200) at which event b s Z holds (first s fractional digits of t^2 and t^3, 2s pairwise distinct,
# all in Z).  Smallest Z suffices (#Z = 7s; event is monotone in Z), i.e. Z = range b minus a set U of 3s digits.
# For a chosen rational xi: good(Z) = #{points whose 2s digits are distinct and miss U}.  A U that meets every
# distinct-digit point is an exact certificate that lowerCount fails for every L >= 1 at that size.
# Exact integer arithmetic; standard library only.
import sys, random, time
from fractions import Fraction as F
from math import ceil, floor, comb

MAX_POINTS = 400000         # size limit per xi

def digits_s(n, b, s):      # s base-b digits of n < b^s, most significant first, zeros kept
    out = [0]*s
    for i in range(s - 1, -1, -1):
        n, out[i] = divmod(n, b)
    return out

def points(b, p, xi):
    s = b // 10; B = b**s; D = (b - 1)*p**(2*s); N = F(B, D)
    lo = ceil(N/2 - xi); hi = ceil(F(199, 200)*N - xi)
    n = max(0, hi - lo)
    if n > MAX_POINTS: raise ValueError('too many points')
    u, v = xi.numerator, xi.denominator
    out = []
    for j in range(lo, hi):
        num = (j*v + u)*D; den = v*B          # t = num/den, exactly (j+xi)/N
        d2 = digits_s(b**s*num**2 // den**2, b, s)
        d3 = digits_s(b**s*num**3 // den**3, b, s)
        out.append((j, d2 + d3))
    return N, out

def letter(b, k, u): return floor(F(b)**(k+1)*u) - b*floor(F(b)**k*u)

def verify(b, p, xi, U):    # independent slow path through `letter`, for the certificate
    s = b // 10; B = b**s; D = (b - 1)*p**(2*s); N = F(B, D)
    Z = set(range(b)) - set(U); assert len(Z) >= 7*s and len(U) == 3*s
    lo = ceil(N/2 - xi); hi = ceil(F(199, 200)*N - xi); good = 0
    for j in range(lo, hi):
        t = (j + xi)/N; assert F(1, 2) <= t < F(199, 200)
        w = [letter(b, i, t**2) for i in range(s)] + [letter(b, i, t**3) for i in range(s)]
        if len(set(w)) == 2*s and set(w) <= Z: good += 1
    assert not (F(1, 2) <= (lo - 1 + xi)/N < F(199, 200)) and not (F(1, 2) <= (hi + xi)/N < F(199, 200))
    return good

def best_hitting(b, k, masks, rng, restarts):
    """heuristic: U of k digits meeting as many masks as possible; returns (survivors, U)"""
    n = len(masks)
    if n == 0: return 0, list(range(k))
    inc = [[] for _ in range(b)]
    for i, m in enumerate(masks):
        for d in m: inc[d].append(i)
    best = (n + 1, None)
    for rep in range(restarts):
        cnt = [0]*n; U = []
        for step in range(k):                      # randomised greedy
            gains = []
            for d in range(b):
                if d in U: continue
                g = sum(1 for i in inc[d] if cnt[i] == 0)
                gains.append((g + (rng.random() if rep else 0), d))
            d = max(gains)[1]; U.append(d)
            for i in inc[d]: cnt[i] += 1
        improved = True
        while improved:                            # 1-swap local search
            improved = False
            for d in list(U):
                loss = [i for i in inc[d] if cnt[i] == 1]
                lossset = set(loss)
                for e in range(b):
                    if e in U: continue
                    gain = sum(1 for i in inc[e] if cnt[i] == 0)
                    back = sum(1 for i in inc[e] if i in lossset)
                    if gain + back > len(loss):
                        U.remove(d); U.append(e)
                        for i in inc[d]: cnt[i] -= 1
                        for i in inc[e]: cnt[i] += 1
                        improved = True; break
                if improved: break
        surv = sum(1 for c in cnt if c == 0)
        if surv < best[0]: best = (surv, sorted(U))
        if best[0] == 0: break
    return best

def run(b, p, xis, restarts, out):
    s = b // 10; k = 3*s
    rng = random.Random(1000*b + p)
    rec = []
    for xi in xis:
        try:
            N, pts = points(b, p, xi)
        except ValueError:
            out.write(f'b={b} p={p}: skipped, over the size limit\n'); return
        masks = [frozenset(w) for (_, w) in pts if len(set(w)) == 2*s]
        surv, U = best_hitting(b, k, masks, rng, restarts)
        rec.append((surv, xi, U, len(pts), len(masks)))
        if surv == 0 and len(pts) <= 20000:
            g = verify(b, p, xi, U); assert g == 0, (b, p, xi, U, g)
    rec.sort(key=lambda r: (r[0], r[1]))
    surv, xi, U, npts, nm = rec[0]
    allpts = [r[3] for r in rec]
    out.write(f'b={b} p={p} Q={b//p} s={s} N={float(F(b**s, (b-1)*p**(2*s))):.6g} points/xi {min(allpts)}..{max(allpts)} '
              f'xi tried {len(xis)}: min over tried xi of best survivors = {surv} at xi={xi} '
              f'(points {npts}, distinct-digit points {nm}); U={U}; '
              f'survivors per xi {[r[0] for r in sorted(rec, key=lambda r: r[1])]}\n')
    out.flush()

if __name__ == '__main__':
    t0 = time.time()
    base16 = [F(k, 16) for k in range(16)] + [F(1, 7), F(5, 7), F(999, 1000)]
    few = [F(0), F(1, 3), F(1, 2), F(7, 8)]
    cases = []
    for b in range(10, 110, 10):
        for p in range(1, b + 1):
            if b % p: continue
            s = b//10; N = b**s/((b - 1)*p**(2*s))
            if N < 0.01 or 0.495*N > MAX_POINTS: continue
            cases.append((N, b, p))
    cases.sort()
    with open(sys.argv[1], 'w') as out:
        for N, b, p in cases:
            xis = base16 if N < 3e4 else few
            run(b, p, xis, 12 if N < 3e4 else 3, out)
        out.write(f'done in {time.time() - t0:.0f} s\n')
