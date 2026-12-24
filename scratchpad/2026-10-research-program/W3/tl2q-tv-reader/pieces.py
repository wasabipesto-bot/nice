#!/usr/bin/env python3
"""Second reader of Proposition TV: tests of the elementary pieces.
 1. quadratic Gauss-sum bound |(1/P) sum_{X mod P} e((aX^2+cX)/P)|^2 <= gcd(2a,P)/P, every P <= NMAX, every a, every c;
    plus sampled a at large composite moduli b^r.
 2. gcd(6lv,P) <= 6 gcd(l,P) gcd(v,P) (random), sum_{1<=|l|<=H} gcd(l,P) <= 2H tau(P) for every H <= HMAX,
    E_{y!=y'} gcd(|y'-y|,P) <= 2 tau(P) for every Y <= YMAX, at P = b^r for several b, r.
 3. 1-D Fejer tail int_{rho<=|u|<=1/2} F_H <= 1/(2(H+1) rho), H <= 300, rho grid.
 4. The constants of step (v) and the thresholds of the interface.
"""
import math, random, sys
import numpy as np

def tau(n):
    t, p = 1, 2
    while p * p <= n:
        e = 0
        while n % p == 0: n //= p; e += 1
        t *= e + 1; p += 1
    return t * (2 if n > 1 else 1)

def gauss_all(NMAX):
    worst, viol, n = 0.0, 0, 0
    worstP = None
    for P in range(1, NMAX + 1):
        X = np.arange(P)
        A = np.arange(P)[:, None]
        f = np.exp(2j * np.pi * ((A * (X * X)[None, :]) % P) / P)
        S = np.fft.ifft(f, axis=1)            # S[a, c] = (1/P) sum_X e((aX^2 + cX)/P)
        S2 = np.abs(S) ** 2
        g = np.array([math.gcd(2 * a, P) for a in range(P)]) / P
        ratio = S2 / g[:, None]
        viol += int(np.sum(S2 > g[:, None] + 1e-9)); n += P * P
        mx = float(ratio.max())
        if mx > worst: worst, worstP = mx, P
    return worst, worstP, viol, n

def gauss_sampled(P, k, seed):
    rng = random.Random(seed)
    X = np.arange(P, dtype=np.int64); X2 = (X * X) % P
    worst, viol = 0.0, 0
    for _ in range(k):
        a = rng.randrange(P)
        if rng.random() < 0.5:   # bias to a with large gcd
            d = rng.choice([dd for dd in range(1, 200) if P % dd == 0]); a = (a * d) % P
        S = np.fft.ifft(np.exp(2j * np.pi * ((a * X2) % P) / P))
        g = math.gcd(2 * a, P) / P
        mx = float((np.abs(S) ** 2).max())
        viol += int(mx > g + 1e-9); worst = max(worst, mx / g)
    return worst, viol

def gcd_checks():
    out = []
    rng = random.Random(1)
    for b, r in [(6, 5), (6, 10), (10, 5), (14, 5), (8, 5), (9, 5), (3, 10), (30, 5), (2 * 101, 6), (12, 6)]:
        P = b ** r; tP = tau(P)
        bad = 0
        for _ in range(20000):
            l = rng.randrange(1, 10 ** 6) * rng.choice([1, 2, 3, 6, b, b * b]); v = rng.randrange(1, 10 ** 7)
            if math.gcd(6 * l * v, P) > 6 * math.gcd(l, P) * math.gcd(v, P): bad += 1
        HMAX = 200000
        s, worstH = 0, 0.0
        for H in range(1, HMAX + 1):
            s += math.gcd(H, P)
            worstH = max(worstH, (2 * s) / (2 * H * tP))
        # E_{y != y'} gcd(|v|,P) for Y <= YMAX: = sum_{t<Y} 2(Y-t) gcd(t,P) / (Y(Y-1))
        YMAX = 200000
        S1 = S2 = 0; worstY = 0.0
        for Y in range(2, YMAX + 1):
            t = Y - 1; g = math.gcd(t, P); S1 += g; S2 += t * g
            e = 2 * (Y * S1 - S2) / (Y * (Y - 1))
            worstY = max(worstY, e / (2 * tP))
        out.append((b, r, tP, bad, worstH, worstY))
    return out

def fejer_tail():
    worst = 0.0
    for H in range(1, 301):
        j = np.arange(1, H + 1)
        for rho in np.linspace(0.001, 0.5, 500):
            inner = rho + np.sum((1 - j / (H + 1)) * np.sin(2 * np.pi * j * rho) / (np.pi * j))
            tail = 1 - 2 * inner
            worst = max(worst, tail / (1 / (2 * (H + 1) * rho)))
    return worst

def constants():
    lines = []
    lines.append(f"sqrt(29.4)={math.sqrt(29.4):.4f}, 12*sqrt(6)={12 * math.sqrt(6):.4f}, 3^(7/8)={3 ** 0.875:.4f}, "
                 f"32 ln 11={32 * math.log(11):.3f}")
    # tau condition at b=2q: (r+1)^2 <= b^(m/16) for r <= 5m+5  <=> ln b >= 32 ln(5m+6)/m
    lines.append("ln b needed for tau((2q)^r) <= b^(m/16), r=5m+5: " +
                 ", ".join(f"m={m}:{32 * math.log(5 * m + 6) / m:.2f}" for m in (1, 2, 3, 5, 10, 100)))
    # Theorem A arithmetic (referee 2.3): sqrt(18) (4e^2)^d b^(-m/32) <= b^(-d/300), m = floor(d/6)
    # exact m, not (d-5)/6
    def need(d, C=16.0, extra=2.0):
        m = d // 6
        # (C + extra) b^(-m/16) inside the root
        coef = m / 32 - d / 300
        if coef <= 0: return float('inf')
        return (d * math.log(4 * math.e ** 2) + 0.5 * math.log(C + extra)) / coef
    lines.append("Theorem A per-depth ln b needed (C=16, + 2q^-(k+1)/2 <= 2 b^-m/16), exact m=floor(d/6): " +
                 ", ".join(f"d={d}:{need(d):.0f}" for d in (41, 42, 47, 48, 53, 60, 100, 1000, 10 ** 5)))
    lines.append(f"  max over 41<=d<=10^5: {max(need(d) for d in range(41, 10 ** 5)):.1f}")
    # the referee's bound with m >= (d-5)/6
    def need2(d):
        return (d * math.log(4 * math.e ** 2) + 0.5 * math.log(18)) / ((d - 5) / 192 - d / 300)
    lines.append(f"  referee's form m>=(d-5)/6 at d=41: {need2(41):.1f}; limit: {math.log(4 * math.e ** 2) / (1 / 192 - 1 / 300):.1f}")
    # Corollary R of TL2Q: chain depths from T=12 on, m=floor(d/6), k=ceil(m/2), extra 2 q^{-(k+1)/2}=2*2^{(k+1)/2} b^{-(k+1)/2}
    def needR(d):
        m = d // 6; k = (m + 1) // 2
        lo, hi = 1.0, 1e7
        def ok(L):
            # log of LHS: d ln4 + 2d + 0.5 ln(16 b^-m/16 + 2*2^((k+1)/2) b^-(k+1)/2) <= -d/300 L
            t1 = math.log(16) - m / 16 * L; t2 = math.log(2) + (k + 1) / 2 * math.log(2) - (k + 1) / 2 * L
            mx = max(t1, t2); lse = mx + math.log(math.exp(t1 - mx) + math.exp(t2 - mx))
            return d * math.log(4) + 2 * d + 0.5 * lse <= -d / 300 * L
        if not ok(hi): return float('inf')
        for _ in range(200):
            mid = (lo + hi) / 2
            if ok(mid): hi = mid
            else: lo = mid
        return hi
    vals = {d: needR(d) for d in range(12, 2000)}
    dm = max(vals, key=vals.get)
    lines.append("Corollary R (TL2Q) per-depth ln b needed with C=16: " +
                 ", ".join(f"d={d}:{vals[d]:.0f}" for d in (12, 17, 23, 29, 35, 41, 42, 100)) +
                 f"; max over 12<=d<2000: d={dm}, {vals[dm]:.0f}")
    return lines

if __name__ == '__main__':
    NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 300
    print("1. Gauss sums, every P <= %d, every a, c:" % NMAX, gauss_all(NMAX), flush=True)
    for b, r in [(6, 5), (10, 5), (14, 4), (12, 5), (8, 5), (2 * 7, 5)]:
        print(f"   sampled a at P={b}^{r}:", gauss_sampled(b ** r, 300, b * r), flush=True)
    print("2. gcd checks (b, r, tau, #violations of gcd(6lv)<=6gcd gcd, max ratio sum_l/(2H tau), max ratio E gcd/(2 tau)):")
    for row in gcd_checks(): print("  ", row, flush=True)
    print("3. Fejer 1-D tail / (1/(2(H+1)rho)) max over H<=300, rho grid:", fejer_tail(), flush=True)
    print("4. constants:")
    for ln in constants(): print("  ", ln)
    print("END")
