"""Referee A, PR 290: exact checks of the finite majorant upper(M, 2D, R, 1/(4M)) of C4.79 against 1/G^10,
of every lemma of Scale, of the three coefficients, and of the passage from (b, c, gamma, i, d) to Scale.
Standard library only; integers and Fractions; cube roots bracketed by integer cube roots.
Written from the mathematics (C4.79's `upper`, TRANSFER.md section 1), not from the contributed check.py."""
import math
import resource
import sys
from fractions import Fraction as Q

try:  # size limit inside the script (may be refused by the OS; the run is small anyway)
    resource.setrlimit(resource.RLIMIT_AS, (2 * 1024**3, 2 * 1024**3))
except Exception:
    pass
sys.set_int_max_str_digits(0) if hasattr(sys, "set_int_max_str_digits") else None

PI2_HI = Q(355, 113) ** 2   # 355/113 > pi
PI2_LO = Q(333, 106) ** 2   # 333/106 < pi
assert Q(333, 106) < Q(314159265358979, 10**14) < Q(314159265358980, 10**14) < Q(355, 113)

out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))


def icbrt_floor(n):
    """largest r with r^3 <= n, n >= 0"""
    if n < 2:
        return n
    r = 1 << ((n.bit_length() + 2) // 3)
    while True:
        s = (2 * r + n // (r * r)) // 3
        if s >= r:
            break
        r = s
    while r ** 3 > n:
        r -= 1
    while (r + 1) ** 3 <= n:
        r += 1
    return r


def icbrt_ceil(n):
    r = icbrt_floor(n)
    return r if r ** 3 == n else r + 1


def ceil_q(x):
    return -((-x.numerator) // x.denominator)


def depth(n):  # C4.79: depth 0 = 0, depth n = floor(log2 n) + 1
    return n.bit_length()


def cbrt_q_lo(x):  # lower bound for x^(1/3), x > 0 rational
    return Q(icbrt_floor(x.numerator), icbrt_ceil(x.denominator))


def cbrt_q_hi(x):
    return Q(icbrt_ceil(x.numerator), icbrt_floor(x.denominator))


# ---------- Part A: constants ----------
say("== A. constants")
say("227136 = 32448 + 194688:", 32448 + 194688 == 227136)
c1 = 8 * 227136 * 16 * 3
c2 = 8 * 6912 * 16 * 4 * 3
c3 = 8 * 61406100 * 16 * 4 * 3
say("first coefficient 8*227136*16*3 =", c1, c1 == 87220224)
say("second coefficient 8*6912*16*4*3 =", c2, c2 == 10616832)
say("third coefficient 8*61406100*16*4*3 =", c3, c3 == 94319769600)
say("each <= 10^12:", max(c1, c2, c3) <= 10**12, "; 16^10 =", 16**10, ">= 10^12:", 16**10 >= 10**12)
for name, cc in (("first", c1), ("second", c2), ("third", c3), ("10^12", 10**12)):
    g = 1
    while g ** 10 < cc:
        g += 1
    say("least integer G with G^10 >=", name, ":", g)
say("C4.78 constants: 32448=12*2704", 32448 == 12 * 2704, "194688=12*16224", 194688 == 12 * 16224,
    "6912=12*36*16", 6912 == 12 * 36 * 16, "61406100=525*36*57^2", 61406100 == 525 * 36 * 57**2)
say("least integer G with G^2>=96:", next(g for g in range(1, 100) if g * g >= 96),
    "; least G with 8G^3<=G^4:", next(g for g in range(1, 100) if 8 * g**3 <= g**4))


# ---------- Part B: Scale and the majorant at rational (X, G, R) ----------
def scale_case(X, G, R, N=None, label="", quiet=False):
    """X, G, R rationals; checks every Scale lemma and returns upper bounds for the three
    ratios term_k / (1/(3 G^10)) and for upper * G^10."""
    N = R if N is None else N
    assert X >= 1 and G >= 16 and X**3 * G**36 <= R <= N
    D = ceil_q(X * G)
    M = ceil_q(X * G**3 / 4)
    h = depth(M)
    w = Q(1, 4 * M)
    lem = {
        "freq D<=2XG": D <= 2 * X * G,
        "lower XG^3<=4M": X * G**3 <= 4 * M,
        "count M<=XG^3": M <= X * G**3,
        "short 48Dw<=1": 48 * D * w <= 1,
        "size 8M<=R": 8 * M <= R,
        "grid Mw=1/4": M * w == Q(1, 4),
        "grid Nw>=2": N * w >= 2,
        "grid R<=N": R <= N,
        "root_large (XG^12)^3<=R": (X * G**12) ** 3 <= R,
        "sixth (2D)^5<=(2D)^6<=(4XG)^6": (2 * D) ** 5 <= (2 * D) ** 6 <= (4 * X * G) ** 6,
        "reserve": G**10 >= 10**12,
    }
    depth_ok = h <= G
    L = 2 * D
    r5_hi = icbrt_ceil(L ** 5)          # >= (2D)^(5/3)
    r5_lo = icbrt_floor(L ** 5)
    R23_lo = cbrt_q_lo(R * R)           # <= R^(2/3)
    R23_hi = cbrt_q_hi(R * R)
    g10 = G ** 10
    t1 = 2 * L * (32448 + 194688 * h) / (w * w * R)
    t2_hi = 2 * L * 6912 * r5_hi / (w * R * R)
    t3_hi = 2 * L * 61406100 * PI2_HI / (w * R23_lo)
    t2_lo = 2 * L * 6912 * r5_lo / (w * R * R)
    t3_lo = 2 * L * 61406100 * PI2_LO / (w * R23_hi)
    ratios = [t1 * 3 * g10, t2_hi * 3 * g10, t3_hi * 3 * g10]
    total_hi = (t1 + t2_hi + t3_hi) * g10
    total_lo = (t1 + t2_lo + t3_lo) * g10
    # Lean's chains (FSTerms): each intermediate inequality, exactly (cubes for roots)
    chain = {
        "first chain": 4 * D * (32448 + 194688 * h) * (4 * M) ** 2 * 3 * g10
                       <= 87220224 * X**3 * G**18 <= X**3 * G**28 <= X**3 * G**36 <= R,
        "second chain (root^5 replaced by (2D)^2)": 4 * D * 6912 * L**2 * 4 * M * 3 * g10
                       <= 10616832 * X**4 * G**16 <= X**4 * G**26 <= X**6 * G**72 <= R**2,
        "third chain (pi^2<=16), cubed": (4 * D * 61406100 * 16 * 4 * M * 3 * g10) ** 3
                       <= (94319769600 * X**2 * G**14) ** 3 <= (X**2 * G**24) ** 3 <= R**2,
    }
    if not quiet:
        bad = [k for k, v in lem.items() if not v] + [k for k, v in chain.items() if not v]
        say(f"{label}: D={D} M~2^{M.bit_length()-1} h={h} depth<=G:{depth_ok} lemmas/chains failing: {bad or 'none'}; "
            f"ratios to 1/(3G^10): {', '.join('%.3e' % float(r) for r in ratios)}; "
            f"upper*G^10 in [{float(total_lo):.4e}, {float(total_hi):.4e}]")
    return lem, chain, depth_ok, ratios, total_hi


say("\n== B. Scale and the majorant, exact rationals (R = N = X^3 G^36 unless stated)")
eps = Q(1, 10**12)
scale_case(Q(1), Q(16), Q(16) ** 36, label="X=1,G=16 (smallest)")
scale_case(Q(1), Q(16), Q(16) ** 36 * 10**6, Q(16) ** 36 * 10**9, label="X=1,G=16,R=10^6 X^3G^36,N=10^9 X^3G^36")
for G in (Q(16), Q(33, 2), Q(17), Q(64)):
    for n_off in (-eps, 0, eps):
        # XG on either side of an integer, or equal to it
        n = ceil_q(G) + 1
        X = (n + n_off) / G
        if X >= 1:
            scale_case(X, G, X**3 * G**36, label=f"XG = {n}{'-' if n_off<0 else '+' if n_off>0 else ''}eps, G={G}")
        # XG^3/4 on either side of an integer
        k = ceil_q(G**3 / 4) + 1
        X = 4 * (k + n_off) / G**3
        if X >= 1:
            scale_case(X, G, X**3 * G**36, label=f"XG^3/4 = {k}{'-' if n_off<0 else '+' if n_off>0 else ''}eps, G={G}")
# X much larger than G: the depth hypothesis is the one that fails first
for X in (Q(2) ** 10, Q(2) ** 12, Q(2) ** 13, Q(2) ** 40, Q(2) ** 100):
    scale_case(X, Q(16), X**3 * Q(16) ** 36, label=f"X=2^{X.numerator.bit_length()-1},G=16")
# the largest interval count with depth(M) = G (G integer): M = 2^G - 1
for G in (16, 24, 32, 64):
    M = 2**G - 1
    X = Q(4 * M, G**3)
    if X >= 1:
        scale_case(X, Q(G), X**3 * Q(G) ** 36, label=f"largest M=2^G-1 at G={G}")

say("\n-- worst ratio of each term to 1/(3G^10) over a grid of (X, G), R = X^3 G^36 (depth<=G cases only)")
worst = [Q(0)] * 3
worst_at = [None] * 3
cnt = skipped = 0
for G in (Q(16), Q(16) + eps, Q(33, 2), Q(17), Q(20), Q(25), Q(32), Q(64), Q(256), Q(4096), Q(2) ** 20):
    for X in (Q(1), 1 + eps, Q(3, 2), Q(2), Q(7), Q(10), Q(2) ** 5, Q(2) ** 10, Q(2) ** 20, Q(2) ** 40, Q(2) ** 100):
        lem, chain, ok, ratios, tot = scale_case(X, G, X**3 * G**36, quiet=True)
        assert all(lem.values()) and all(chain.values())
        if not ok:
            skipped += 1
            continue
        cnt += 1
        assert tot <= 1
        for k in range(3):
            if ratios[k] > worst[k]:
                worst[k], worst_at[k] = ratios[k], (float(X), float(G))
say(f"{cnt} grid points with depth(M)<=G (all lemmas, chains and upper*G^10<=1 hold); {skipped} with depth(M)>G (finite_saving does not apply)")
for k in range(3):
    say(f"term {k+1}: worst ratio {float(worst[k]):.4e} at (X, G) = {worst_at[k]}")


# ---------- Part C: from the base parameters ----------
def exact_rpow(b, e):
    """b^e for natural b and rational e when exact (b a perfect q-th power); else None"""
    e = Q(e)
    p, q = e.numerator, e.denominator
    r = round(b ** (1.0 / q)) if q > 1 else b
    for cand in (r - 1, r, r + 1):
        if cand > 0 and cand ** q == b:
            return Q(cand) ** p
    return None


def record_case(b, c, g, i, d, label, direct=True):
    c, g = Q(c), Q(g)
    m = (c * i).numerator // (c * i).denominator      # natural floor, c >= 0
    joint_h = b >= 2 and c >= 0 and g >= 0 and 36 * g <= 1 - 4 * c and 4 <= g * i and i <= d <= b
    eq2_h = (b >= 2 and c > 0 and g > 0 and 100 * g < min(c, 1 - 4 * c)
             and ceil_q(100 / g) <= i <= d <= b // 10)
    X = Q(b) ** m
    G = exact_rpow(b, g * i)
    R = Q(b) ** (i - m)                                # natural subtraction: m <= i here
    Nexp = (1 - c + 6 * g) * d
    N = exact_rpow(b, Nexp)
    D = ceil_q(exact_rpow(b, m + g * i))
    M = ceil_q(exact_rpow(b, m + 3 * g * i) / 4)
    h = depth(M)
    facts = {
        "m<=i (no truncation)": m <= i,
        "cutoff = ceil(XG)": D == ceil_q(X * G),
        "cells = ceil(XG^3/4)": M == ceil_q(X * G**3 / 4),
        "4m+36gi<=i": 4 * m + 36 * g * i <= i,
        "X^3G^36<=R": X**3 * G**36 <= R,
        "G>=16": G >= 16, "b^3<=G": b**3 <= G,
        "i-m < (1-c)i+1": i - m < (1 - c) * i + 1,
        "(1-c)i+1 <= (1-c+6g)d": (1 - c) * i + 1 <= Nexp,
        "R<=N": R <= N,
        "M<=b^i": M <= b**i, "depth<=bi+1": h <= b * i + 1, "bi+1<=b^3": b * i + 1 <= b**3, "depth<=G": h <= G,
    }
    bad = [k for k, v in facts.items() if not v]
    s = (f"{label}: b={b} c={c} gamma={g} i={i} d={d} m={m} gamma*i={g*i} joint-hyp:{joint_h} eq2-hyp:{eq2_h}; "
         f"failing: {bad or 'none'}; depth={h}; X^3G^36 = R: {X**3*G**36 == R}")
    if direct:
        lem, chain, ok, ratios, tot = scale_case(X, G, R, N, quiet=True)
        target = 1 / G**10                              # = b^(-10 gamma i), exact
        s += (f"; Scale lemmas all: {all(lem.values())}; chains all: {all(chain.values())}; "
              f"log10 ratios to 1/(3G^10): {', '.join('%.2f' % (math.log10(r.numerator) - math.log10(r.denominator)) for r in ratios)}; "
              f"upper <= b^(-10gi): {tot * 1 <= 1}")
    say(s)
    return facts


def record_log(b, c, g, i, d, label):
    """large cases: exact integers for X, G, R, D, M; ratios by log10 of exact integers
    (math.log10 of an int is correctly rounded to double precision: error < 1e-12 in each log)."""
    c, g = Q(c), Q(g)
    m = (c * i).numerator // (c * i).denominator
    Gq = exact_rpow(b, g * i)
    assert Gq is not None and Gq.denominator == 1
    gi = g * i
    eq2_h = (b >= 2 and c > 0 and g > 0 and 100 * g < min(c, 1 - 4 * c)
             and ceil_q(100 / g) <= i <= d <= b // 10)
    X, G, R = b**m, Gq.numerator, b**(i - m)
    D = X * G
    M = -((-X * G**3) // 4)
    h = depth(M)
    Nexp = (1 - c + 6 * g) * d
    L = math.log10
    lb = L(b)
    lr1 = L(3) + 10 * L(G) + L(4 * D) + L(32448 + 194688 * h) + 2 * L(4 * M) - L(R)
    lr2 = L(3) + 10 * L(G) + L(4 * D) + L(6912) + (5 / 3) * L(2 * D) + L(4 * M) - 2 * L(R)
    lr3 = L(3) + 10 * L(G) + L(4 * D) + L(61406100) + 2 * L(math.pi) + L(4 * M) - (2 / 3) * L(R)
    say(f"{label}: b={b} c={c} gamma={g} i={i} d={d} m={m} gamma*i={gi} eq2-hyp:{eq2_h}; "
        f"4m+36gi<=i:{4*m+36*gi<=i}; i-m<=(1-c+6g)d:{i-m<=Nexp}; M<=b^i:{M<=b**i}; depth={h}<=bi+1={b*i+1}<=b^3; "
        f"b^3<=G:{b**3<=G}; depth<=G:{h<=G}; log10 ratios to 1/(3G^10): {lr1:.1f}, {lr2:.1f}, {lr3:.1f} "
        f"(exponents of b per i: {(lr1)/(i*lb):.5f}, {(lr2)/(i*lb):.5f}, {(lr3)/(i*lb):.5f})")


say("\n== C. from (b, c, gamma, i, d) to Scale: record parameters")
record_case(144, 0, Q(1, 36), 144, 144, "joint, smallest b (also 36g = 1-4c)")
record_case(288, Q(1, 8), Q(1, 72), 288, 288, "joint, equality 36g=1-4c with c>0")
record_case(2**36, Q(1, 9), Q(1, 72), 290, 290, "joint, non-integral ci and gamma*i")
record_case(2**36, Q(1, 9), Q(1, 72), 290, 1000, "joint, d > i")
# smallest b for joint: gamma <= 1/36, i >= 4/gamma >= 144, b >= d >= i
say("joint range: gamma <= (1-4c)/36 <= 1/36 and gamma*i >= 4 force i >= 144, hence b >= 144")
# equation_two: 100 gamma < min(c, 1-4c) <= 1/5 forces ceil(100/gamma) >= 50001 and b >= 10*50001
gmin = Q(100, 50001)
say("equation_two range at c=1/5, gamma=100/50001:", 100 * gmin < min(Q(1, 5), 1 - 4 * Q(1, 5)),
    "ceil(100/gamma) =", ceil_q(100 / gmin), "; least b with b//10 >= 50001:", 500010)
record_log(500010, Q(1, 5), gmin, 50001, 50001, "equation_two, smallest b (b not divisible by 4)")
record_log(600000, Q(1, 5), Q(1, 600), 60000, 60000, "equation_two, c=1/5, gamma=1/600")
record_log(10**7, Q(1, 6), Q(1, 1000), 100000, 10**6, "equation_two, c=1/6, gamma=1/1000, d=10i")
say("\n== D. the contributed record cases, recomputed here (own code)")
record_case(2**8, Q(1, 16), Q(1, 48), 192, 192, "contrib case 1")
record_case(2**8, Q(1, 16), Q(1, 48), 198, 204, "contrib case 2")
for i_, d_ in ((100000, 100000), (100050, 100250), (104850, 104850)):
    record_log(2**20, Q(19, 100), Q(1, 1000), i_, d_, f"contrib case i={i_}")
print("\n".join(out))
