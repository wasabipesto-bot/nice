# Experiments 4 and 5: Lemma U against exact digit-sum distributions; Lemma 8.3 / (8.3) shift bounds;
# exact centre value (b-1)U_b(c_b) against the two-sided estimate.
# Falsified if: N*max_y|sigma sqrt(2pi) U_N(c_N+y) - gauss| > N*eps_U (b>=64); eps_U > 0.21/N when N>=64,b<=2N;
# any point-mass edge law violating Lemma 8.3's interval or (8.3); centre value outside the two-sided interval.
import math
from math import comb

def epsU(N, b):
    return 0.2001 / N + (2 + 0.7237 * b * math.sqrt(N)) * math.exp(-0.4111 * N)

def dists(b, Nmax):
    """yield (N, counts) for N = 1..Nmax: counts[s] = #ways N digits in [0,b-1] sum to s"""
    c = [1]
    for N in range(1, Nmax + 1):
        L = len(c) + b - 1
        pre = [0] * (len(c) + 1)
        for i, v in enumerate(c):
            pre[i + 1] = pre[i] + v
        new = [0] * L
        for s in range(L):
            hi = min(s, len(c) - 1); lo = max(0, s - b + 1)
            new[s] = pre[hi + 1] - pre[lo]
        c = new
        yield N, c

print("== Lemma U: N*max_y |sigma*sqrt(2pi)*U - gauss| ; for b>=64 compare with N*eps_U")
cache = {}
for (b, Nmax, keep) in [(8, 200, ()), (16, 160, ()), (32, 128, ()), (64, 128, (2, 4, 8, 16, 56, 60, 62, 64)), (100, 64, ()), (128, 128, (120, 124, 126, 128)), (256, 128, ())]:
    rows = []
    for N, c in dists(b, Nmax):
        if N in keep and b in (64, 128): cache[(b, N)] = c
        if N % 2 or N < 4: continue
        if not (N <= 16 or N % 16 == 0 or N == Nmax): continue
        cN = N * (b - 1) // 2
        s2 = N * (b * b - 1) / 12
        sc = math.sqrt(2 * math.pi * s2)
        bN = b ** N
        m = 0
        for s, v in enumerate(c):
            y = s - cN
            m = max(m, abs(sc * (v / bN) - math.exp(-y * y / (2 * s2))))
        rows.append((N, N * m, N * epsU(N, b), m <= epsU(N, b)))
    lead = 0.2 * (b * b / (b * b - 1)) ** 2
    print(f"b={b} (0.2(b^2/(b^2-1))^2={lead:.5f}):", "; ".join(f"N={N}: {x:.4f}" + ("" if b < 64 else f"/{e:.4f}{'' if ok else ' FAIL'}") for N, x, e, ok in rows))
for (N, b) in [(64, 64), (64, 128), (128, 128), (128, 256), (100, 200)]:
    print(f"eps_U(N={N},b={b})*N = {epsU(N, b) * N:.6f} (<= 0.21?)")

print("== Lemma 8.3 and (8.3): every point-mass edge law v in [0, E(b-1)], several s")
for (b, E) in [(64, 2), (64, 4), (64, 8), (128, 4), (128, 8)]:
    N = b - E
    cN = cache[(b, N)]; cb = cache[(b, b)]
    X = E * (b - 1) // 2; c_b = b * (b - 1) // 2; c_N = N * (b - 1) // 2
    s2N = N * (b * b - 1) / 12; scN = math.sqrt(2 * math.pi * s2N)
    eps = epsU(N, b)
    sig = math.sqrt(s2N)
    bad83 = 0; badR = 0; nchk = 0; worst_slack = 1e9; worst_R = 0
    for y0 in sorted(set([0, 1, -1, X, -X, 2 * X, -2 * X] + [int(f * sig) for f in (-3, -2, -1, -0.5, 0.5, 1, 2, 3)])):
        s = c_b + y0
        g0 = math.exp(-y0 * y0 / (2 * s2N)); u = y0 * y0 / (2 * s2N)
        nm = (2 * abs(y0) * X + X * X) / (2 * s2N); npl = abs(y0) * X / s2N
        lo = g0 * math.exp(-nm) - eps; hi = g0 * math.exp(npl) + eps
        Ub = cb[s] / b ** b
        den = math.exp(-nm) - eps * math.exp(u)
        bound = (math.exp(npl) - math.exp(-nm) + 2 * eps * math.exp(u)) / den if den > 0 else None
        for v in range(0, E * (b - 1) + 1):
            idx = s - v
            UN = cN[idx] / b ** N if 0 <= idx < len(cN) else 0.0
            val = scN * UN
            nchk += 1
            if not (lo - 1e-12 <= val <= hi + 1e-12): bad83 += 1
            worst_slack = min(worst_slack, val - lo, hi - val)
            if bound is not None and Ub > 0:
                R = UN / Ub
                worst_R = max(worst_R, abs(R - 1) / bound)
                if abs(R - 1) > bound + 1e-12: badR += 1
    print(f"b={b}, E={E}, N={N}: {nchk} checks, Lemma 8.3 violations={bad83} (min slack {worst_slack:.3e}), "
          f"(8.3) violations={badR}, max |R-1|/bound = {worst_R:.4f}")

print("== centre value (b-1)U_b(c_b)/sqrt(6/(pi b)) vs [(1-1/b)(1-0.21/b), 1+0.21/b]")
for b in (64, 128, 256, 512, 1024):
    s = b * (b - 1) // 2
    cnt = sum((-1) ** j * comb(b, j) * comb(s - j * b + b - 1, b - 1) for j in range(0, b + 1) if s - j * b >= 0)
    val = (b - 1) * (cnt / b ** b) / math.sqrt(6 / (math.pi * b))
    lo = (1 - 1 / b) * (1 - 0.21 / b); hi = 1 + 0.21 / b
    # also the sharper intermediate: sqrt((b-1)/(b+1))*(1+r) -> r
    r = (b - 1) * (cnt / b ** b) / math.sqrt(6 * (b - 1) / (math.pi * b * (b + 1))) - 1
    print(f"b={b}: {val:.9f} in [{lo:.9f}, {hi:.9f}]: {lo <= val <= hi};  r*b = {r * b:+.5f} (|.|<=0.21?)")
