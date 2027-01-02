"""Referee B, pull request 352: inner statements at small b, own code.
Phases y_j = b((A+j)/b)^q for q in {3/2, 2/3}, A rational.  y^2 = k^3/b (q=3/2), y^3 = k^2 b (q=2/3), k = A+j:
exact comparisons of y with rationals through these powers (Fractions).  Exponential sums at 70 digits
(Decimal, own exp(2 pi i x) by Taylor at x/2^10 and ten squarings; error below 1e-55 per term).
Checks:
 (1) second differences of phi(j) = h y_j lie in [mu, 80 mu], mu = |h|/(5b)   (curved_mode's hypotheses)
 (2) |S_h| <= 320 b sqrt(mu) + 9/sqrt(mu) <= 350 T sqrt(b), 1 <= |h| <= T^2  (curved_mode, control, single)
 (3) remainder(T^2) = sum_{1<=|h|<=T^2} |S_h| <= 700 T^3 sqrt b                 (combined)
 (4) exact Arc counts: worst error over the free endpoint values <= loss(T^2,1/T) n + remainder(T^2)
     (discrepancy + brackets as applied in any_scale, with the ACTUAL remainder)   and <= 11n/T + 700T^3 sqrt b
 (5) mutant q = 1 in single: |S_h| = n for integer phases; fails once n > 350 T sqrt b
"""
import sys
from decimal import Decimal as D, getcontext
from fractions import Fraction as Fr
from math import isqrt, sqrt, floor

getcontext().prec = 70
PI = D("3.14159265358979323846264338327950288419716939937510582097494459230781640628620899")

def expi(x):  # exp(2 pi i x), x Decimal in [0,1)
    t = 2 * PI * x / 1024
    # Taylor for cos, sin
    c = D(1); s = D(0); term = D(1); k = 0
    while True:
        k += 1
        term = term * t / k
        if k % 4 == 1: s += term
        elif k % 4 == 2: c -= term
        elif k % 4 == 3: s -= term
        else: c += term
        if abs(term) < D("1e-75"): break
    for _ in range(10):
        c, s = c * c - s * s, 2 * c * s
    return c, s

def dsqrt_fr(x):  # sqrt of Fraction at 70 digits
    return (D(x.numerator) / D(x.denominator)).sqrt()

def dcbrt_fr(x):
    v = D(x.numerator) / D(x.denominator)
    y = D(float(v) ** (1.0 / 3))
    for _ in range(8):
        y = (2 * y + v / (y * y)) / 3
    return y

def Y(q, k, b):  # the rational power of the phase
    return (k**3 / b) if q == "3/2" else (k * k * b)

def phase_dec(q, k, b):
    return dsqrt_fr(Y(q, k, b)) if q == "3/2" else dcbrt_fr(Y(q, k, b))

def cmp_phase(q, k, b, r):  # sign of y - r, exact
    if r < 0:
        return 1
    yy = Y(q, k, b)
    rr = r * r if q == "3/2" else r * r * r
    return (yy > rr) - (yy < rr)

def classify(q, k, b, a, l, yd):
    """class of fract(y - a): 'zero', 'in' (0 < . < l), 'atl', 'out' (> l); exact."""
    m = floor(float(yd) - float(a))
    # fix m so that a + m <= y < a + m + 1, exactly
    while cmp_phase(q, k, b, a + m) < 0: m -= 1
    while cmp_phase(q, k, b, a + m + 1) >= 0: m += 1
    if cmp_phase(q, k, b, a + m) == 0: return "zero"
    c = cmp_phase(q, k, b, a + m + l)
    return "in" if c < 0 else ("atl" if c == 0 else "out")

def windows(b):
    B = Fr(b)
    W = [("b/8,n=0", B/8, 0), ("b/8,n=1", B/8, 1), ("b,n=1", B, 1), ("b-1,n=2", B-1, 2),
         ("b/8..b", B/8, int(B - B/8) + 1), ("b/8+1/2,b/4", B/8 + Fr(1,2), b // 4), ("b/2,b/3", B/2, b // 3)]
    # the record's four ranges of k/b (ceil/floor at the ends)
    def rng(lo, hi, name):
        k0 = -((-lo * b).numerator // (lo * b).denominator)  # ceil
        k1 = (hi * b).numerator // (hi * b).denominator
        W.append((name, Fr(k0), k1 - k0 + 1))
    rng(Fr(1,4), Fr(4,9), "fast-left[1/4,4/9]")
    rng(Fr(8,27), Fr(199,200)**3, "fast-right[8/27,.985]")
    rng(Fr(1,8), Fr(8,27), "slow-left[1/8,8/27]")
    rng(Fr(4,9), Fr(199,200)**2, "slow-right[4/9,.990]")
    return W

def window_ok(A, b, n):
    return 1 <= b and Fr(b, 8) <= A and A + max(n - 1, 0) <= b

ARCS = [(Fr(-1,2), Fr(1,2)), (Fr(0), Fr(1,4)), (Fr(0), Fr(0)), (Fr(0), Fr(1)), (Fr(7,8), Fr(1,8)),
        (Fr(9,8), Fr(1,2)), (Fr(1,3), Fr(1,4)), (Fr(-1,4), Fr(1,4)), (Fr(1,8), Fr(3,8)), (Fr(5,8), Fr(1,8))]

def run(bs, Tmax):
    worst_ratio = 0.0; nsum = nsd = narc = 0; fails = []
    minsd = [1e9, 0.0]
    for b in bs:
        for q in ("3/2", "2/3"):
            for name, A, n in windows(b):
                assert window_ok(A, Fr(b), n), (b, name)
                ks = [A + j for j in range(n)]
                yd = [phase_dec(q, k, Fr(b)) for k in ks]
                # (1) second differences
                for h in (1, -1, 9, -9):
                    mu = D(abs(h)) / D(b) / 5
                    for j in range(n - 2):
                        d2 = abs(h * (yd[j + 2] - 2 * yd[j + 1] + yd[j]))
                        r = float(d2 / mu); nsd += 1
                        minsd[0] = min(minsd[0], r); minsd[1] = max(minsd[1], r)
                        if not (mu <= d2 <= 80 * mu): fails.append(("sd", b, q, name, h, j))
                # (2),(3) sums
                S = {}
                for h in range(1, Tmax * Tmax + 1):
                    for sg in (1, -1):
                        c = s = D(0)
                        for y in yd:
                            x = sg * h * y
                            x = x - x.to_integral_value(rounding="ROUND_FLOOR")
                            cc, ss = expi(x); c += cc; s += ss
                        S[sg * h] = (c * c + s * s).sqrt(); nsum += 1
                        mu = D(h) / D(b) / 5
                        rhs = 320 * D(b) * mu.sqrt() + 9 / mu.sqrt()
                        if S[sg * h] > rhs: fails.append(("sum", b, q, name, sg * h))
                        worst_ratio = max(worst_ratio, float(S[sg * h] / rhs))
                        Tneed = isqrt(h - 1) + 1  # least T with h <= T^2
                        for T in range(Tneed, Tmax + 1):
                            if rhs > 350 * T * D(b).sqrt(): fails.append(("control", b, h, T))
                for T in range(1, Tmax + 1):
                    rem = sum(S[h] for h in S if abs(h) <= T * T)
                    if rem > 700 * T**3 * D(b).sqrt(): fails.append(("combined", b, q, name, T))
                # (4) arcs
                for a, l in ARCS:
                    cls = {"zero": 0, "in": 0, "atl": 0, "out": 0}
                    for k, y in zip(ks, yd):
                        cls[classify(q, k, Fr(b), a, l, y)] += 1
                    free = cls["zero"] + (cls["atl"] if l not in (0, 1) else 0)
                    lo = cls["in"] - l * n; hi = cls["in"] + free - l * n
                    err = max(abs(lo), abs(hi)); narc += 1
                    for T in range(1, Tmax + 1):
                        rem = sum(S[h] for h in S if abs(h) <= T * T)
                        loss = Fr(10, T) + Fr(1, T * T)
                        if D(err.numerator) / D(err.denominator) > D(loss.numerator) / D(loss.denominator) * n + rem:
                            fails.append(("disc", b, q, name, a, l, T))
                    if free and b <= 96:
                        print(f"  tie: b={b} q={q} {name} arc a={a} l={l}: in={cls['in']} zero={cls['zero']} atl={cls['atl']} n={n} worst err={err}")
        print(f"b={b} done: sums {nsum}, second differences {nsd}, arcs {narc}, fails {len(fails)}", flush=True)
    print(f"largest |S_h| / (320 b sqrt mu + 9/sqrt mu) = {worst_ratio:.6f}")
    print(f"second differences / mu range over all: [{minsd[0]:.4f}, {minsd[1]:.4f}] (must lie in [1, 80])")
    print("FAILS:", fails[:20] if fails else "none")

def mutant_q1():
    print("== mutant q = 1 in single: phases A+j integers, |S_h| = n")
    for b in (2**12, 2**16, 2**18, 2**20):
        A = b // 8; n = b - A + 1
        for T in (1, 2):
            # n > 350 T sqrt b  <=>  n^2 > 350^2 T^2 b
            print(f"  b={b} n={n} T={T}: n > 350 T sqrt b: {n*n > 350*350*T*T*b}")

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "small":
        run([64, 96], 3)
    elif mode == "mid":
        run([512, 1000, 2048], 2)
    mutant_q1()
