"""PR 314 referee B: exact integer checks of the scale inequalities at admissible points of the record's range.

Written from the definitions (FIRST.md section 3), not from the contributed check.py.
All comparisons are exact (Python integers and Fractions). log_b figures in the output are approximate
(from bit lengths) and are labelled as such; every pass/fail is exact.
"""
from fractions import Fraction as Q
from math import ceil, floor, log2
import sys, time

LIMIT_BITS = 3_000_000  # size limit: no integer above 3 million bits is allowed


def chk(x):
    if isinstance(x, int) and x.bit_length() > LIMIT_BITS:
        raise SystemExit("size limit exceeded")
    return x


def iroot_floor(n, q):
    """largest M with M**q <= n (n >= 0)."""
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + q - 1) // q)
    while True:
        y = ((q - 1) * x + n // x ** (q - 1)) // q
        if y >= x:
            break
        x = y
    while x ** q > n:
        x -= 1
    while (x + 1) ** q <= n:
        x += 1
    return x


def iroot_ceil(n, q):
    r = iroot_floor(n, q)
    return r if r ** q == n else r + 1


def logb(x, b):
    return x.bit_length() / log2(b) if isinstance(x, int) else float('nan')


def point(name, b, i, d, gamma, c, extra_N=True):
    out = []
    P = lambda s: out.append(s)
    hyp = {
        'gap 100g<min(c,1-4c)': 100 * gamma < min(c, 1 - 4 * c),
        'ceil(100/g)<=i': ceil(Q(100) / gamma) <= i,
        'i<=d': i <= d,
        'd<=b//10': d <= b // 10,
        'c>0,g>0': c > 0 and gamma > 0,
    }
    gi = gamma * i
    assert gi.denominator == 1, "this program needs gamma*i integral"
    gi = int(gi)
    m = floor(c * i)
    ci_int = (c * i).denominator == 1
    G = chk(b ** gi)
    R = chk(b ** (i - m))
    D = chk(b ** (m + gi))            # = ceil(b^(m+gi)) since the exponent is integral
    bm = chk(b ** m)
    radius = iroot_floor(bm, 3)        # = floor(b^(m/3))
    cube_exact = radius ** 3 == bm
    e = (1 - c + 6 * gamma) * d
    E = floor(e)
    fr = e - E
    if fr == 0:
        M0 = 1
    else:
        M0 = iroot_ceil(b ** fr.numerator, fr.denominator)   # smallest M with M^q >= b^p
        assert M0 ** fr.denominator >= b ** fr.numerator
    N0 = chk(b ** E * M0)            # smallest N of the form b^E*M with N >= b^e; = b^e exactly when e is integral
    Ns = [('N0 (=b^E*ceil(b^frac))', N0), ('N0+1', N0 + 1)]
    if fr != 0:
        # N0-1 >= b^e iff (M0 - b^-E)^q >= b^p; sufficient: M0^q - b^p >= 1 and q*M0^(q-1) <= b^E
        q = fr.denominator
        inr = (M0 ** q - b ** fr.numerator >= 1) and (q * M0 ** (q - 1) <= b ** E)
        if inr:
            Ns.insert(0, ('N0-1', N0 - 1))
    if extra_N:
        Ns.append(('N0*b^997+12345', chk(N0 * b ** 997 + 12345)))
    P(f"== {name}: b={b} i={i} d={d} gamma={gamma} c={c} (ci={c*i}, integer: {ci_int}) m={m} gamma*i={gi}")
    P("   hypotheses: " + ", ".join(f"{k}={v}" for k, v in hyp.items()))
    P(f"   e=(1-c+6g)d={e} ; N0=b^{E}*{M0}; b^(m/3) integer: {cube_exact}; approx log_b radius={logb(radius,b):.3f},"
      f" log_b D={m+gi}, log_b G^7={7*gi}, digits of N0 ~{int(N0.bit_length()*0.30103)}")
    # exponent form of depth: 5gi + i - m <= e
    depth_exp = Q(5 * gi + i - m) <= e
    P(f"   depth (exponent 5gi+i-m <= e): {depth_exp}; margin in exponent = {e - (5*gi + i - m)}")
    rl = 8 * G ** 21 <= bm  # (2G^7)^3 <= b^m  <=>  2G^7 <= b^(m/3)
    P(f"   radius_lower 2G^7 <= b^(m/3): {rl}; 2G^7 <= radius: {2*G**7 <= radius}")
    fails = []
    for lab, N in Ns:
        chk(N)
        r = {}
        r['N>=b^e'] = True if lab != 'N0-1' else True  # by construction (see above)
        r['G>=16'] = G >= 16
        r['N>=8'] = N >= 8
        r['G^5 R<=N'] = G ** 5 * R <= N
        r['16D<=N'] = 16 * D <= N
        H = N // (G * R)              # = floor(G^-1/beta) with beta = R/N, exact
        r['H>=1'] = H >= 1
        r['H*beta<=1/G'] = H * G * R <= N
        r['(H+1)beta>1/G'] = (H + 1) * G * R > N
        r['2GH beta>=1'] = 2 * G * H * R >= N
        r['aH>=1 (H>=G^3)'] = H >= G ** 3
        for kl, K in (('K=radius', radius), ('K=radius+1', radius + 1), ('K=D', D)):
            r[f'16HbK<=N {kl}'] = 16 * H * R * K <= N * N
            r[f'a^2HbK>=1 {kl}'] = H * R * K >= G ** 6 * N
        Kmin = -(-(G ** 6 * N) // (H * R))
        r['Kmin<=2G^7'] = Kmin <= 2 * G ** 7
        r['Kmin>=G^7'] = Kmin >= G ** 7
        r['Kmin<=radius+1'] = Kmin <= radius + 1
        # mutants
        mu = {}
        mu['a=G^-4: aH>=1'] = H >= G ** 4
        mu['a=G^-4: a^2HbK>=1 at radius+1'] = H * R * (radius + 1) >= G ** 8 * N
        mu['H+1: (H+1)beta<=1/G'] = (H + 1) * G * R <= N
        mu['low set dropped: a^2HbK>=1 at K=1'] = H * R * 1 >= G ** 6 * N
        mu['low set dropped: a^2HbK>=1 at K=G^7-1'] = H * R * (G ** 7 - 1) >= G ** 6 * N
        mu['boundary K=radius moved to high: a^2HbK>=1'] = H * R * radius >= G ** 6 * N
        ok = all(r.values())
        if not ok:
            fails.append((lab, [k for k, v in r.items() if not v]))
        P(f"   [{lab}] H=b^? (approx log_b H={logb(H,b):.4f}); all {len(r)} checks: {'PASS' if ok else 'FAIL'}"
          f"; approx log_b Kmin={logb(Kmin,b):.6f} (log_b G^7={7*gi}, log_b 2G^7={7*gi+1/log2(b):.6f})")
        dH = H - N0 // (G * R)
        P(f"      floor transition: N0 = G*R*b^{E-gi-(i-m)}*{M0} exactly: {N0 % (G*R) == 0};"
          f" H(N)-H(N0) = {dH if dH.bit_length() < 60 else 'large'}")
        P("      mutants: " + "; ".join(f"{k}={'holds' if v else 'FAILS'}" for k, v in mu.items()))
    P(f"   point result: {'no failure' if not fails else fails}")
    return out, fails


def main():
    t0 = time.time()
    pts = [
        ('A smallest: b=500010, i=d=50001, gamma*i=100', 500010, 50001, 50001, Q(100, 50001), Q(80001, 400008)),
        ('B cube base 80^3 (b^(m/3) integer)', 512000, 50001, 50001, Q(100, 50001), Q(80001, 400008)),
        ('C ci integer, N exactly b^e', 600000, 60000, 60000, Q(1, 600), Q(11, 60)),
        ('C2 ci just below an integer', 600000, 60000, 60000, Q(1, 600), Q(11, 60) - Q(1, 480000)),
        ('D i<d, gamma*i=109, ci half-integer', 600000, 55000, 60000, Q(109, 55000), Q(399, 2000)),
        ('E MUTANT gamma*i=99 (outside the hypotheses)', 500010, 50001, 50001, Q(99, 50001), Q(80001, 400008)),
    ]
    allfails = []
    for p in pts:
        out, f = point(*p)
        print("\n".join(out), flush=True)
        allfails += [(p[0], f)] if f else []
    print(f"\nSUMMARY: points={len(pts)} failures={allfails if allfails else 'none'}; seconds={time.time()-t0:.1f}")


if __name__ == '__main__':
    main()
