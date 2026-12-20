# PR 112 referee A: exact small-instance tests of the lemmas of PROOF.md sections 2-5 (own code).
import math, random, cmath
from fractions import Fraction as F
from math import gcd, comb, factorial

out = []
def say(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s, flush=True)

def ilen(x, b):
    n = 0
    while x: x //= b; n += 1
    return n

def iroot_ceil(N, k):  # smallest n with n^k >= N
    lo, hi = 0, 1
    while hi**k < N: hi *= 2
    while lo < hi:
        mid = (lo+hi)//2
        if mid**k >= N: hi = mid
        else: lo = mid+1
    return lo

# ---- Section 2: lengths, the interval I_b, classes, sieve emptiness ----
bad = []; firstgood = None; minratio = None
for b in range(6, 701):
    L = (b+3)//5
    # thresholds where total length jumps: n >= b^(L-1): base 5L-3; +1 at n^3 >= b^(3L-2), n^2 >= b^(2L-1), n^3 >= b^(3L-1)
    th = sorted([iroot_ceil(b**(3*L-2), 3), iroot_ceil(b**(2*L-1), 2), iroot_ceil(b**(3*L-1), 3)])
    pts = [b**(L-1)] + th + [b**L]
    t = b - (5*L-3)
    if 0 <= t <= 3:
        lo, hi = pts[t], pts[t+1]
        # verify by direct length evaluation at the ends and just outside
        for n in (lo, hi-1):
            if ilen(n*n, b) + ilen(n**3, b) != b: bad.append((b, "endpoint", n))
        for n in (lo-1, hi):
            if n > 0 and ilen(n*n, b) + ilen(n**3, b) == b: bad.append((b, "outside", n))
        size = hi - lo
    else:
        size = 0
        # b = 1 mod 5: check totals on [b^(L-1), b^L) are b-4..b-1 at the 4 test points
        for n in pts[:-1]:
            assert ilen(n*n, b) + ilen(n**3, b) < b
    assert (size > 0) == (b % 5 != 1) or b < 6, b
    Q = b - 1
    target = (b*(b-1)//2) % Q if Q > 1 else 0
    if size == 0:
        nonempty = False
    else:
        if size >= Q:
            res = range(Q)
        else:
            res = sorted(set(n % Q for n in range(lo, hi)))
        nonempty = any((r*r*(r+1) - target) % Q == 0 for r in res) if Q > 1 else True
        # Lemma 1.2-type: every class nonempty?
        if size < Q and b >= 6:
            bad.append((b, 'not all classes', size))
    claim = (b % 5 != 1) and (b % 4 != 3)
    if nonempty != claim:
        bad.append((b, 'emptiness', nonempty, claim))
    if b >= 64 and size > 0:
        # Lemma 1.2: M_r >= hi/(4b) for all r; b^w2 <= 16 b^3 M^2, b^w3 <= 64 b^4 M^3 (M = min class size)
        Mmin = size // Q
        w2 = ilen(lo*lo, b); w3 = ilen(lo**3, b)
        assert w2 == ilen((hi-1)**2, b) and w3 == ilen((hi-1)**3, b)
        assert w2 + w3 == b
        assert 4*b*Mmin >= hi, b
        assert b**w2 <= 16*b**3*Mmin**2 and b**w3 <= 64*b**4*Mmin**3, b
        assert w2 >= 2*L-1
say("Sec 2: 6 <= b <= 700: I_b endpoints exact; I_b empty iff b = 1 mod 5 (b >= 6);",
    "Lemma 1.2 inequalities exact for 64 <= b <= 700, w2+w3 = b, w2 >= 2L-1")
say("Sec 2: exceptions to 'A_b nonempty iff b != 1 mod 5 and b != 3 mod 4' or to 'all classes met':", bad[:20], "count", len(bad))

# odd b = 1 mod 4: witness residue
for b in range(5, 5001, 4):
    Q = b-1; n0 = Q//2 - 1
    assert (n0*n0*(n0+1) - (b*(b-1)//2)) % Q == 0
    assert n0 % 2 == 1
for b in range(3, 5001, 4):
    Q = b-1; tgt = (b*(b-1)//2) % Q
    assert tgt == Q//2 and (Q//2) % 2 == 1  # odd target modulo even Q, n^2(n+1) even
say("Sec 2 sieve: b = 1 mod 4 witness n0 = (b-1)/2 - 1 checked 5..5000; b = 3 mod 4 target odd, Q even, checked 3..5000")

# ---- Section 4 dichotomy for mixed bases ----
def norm_ge(z, q, num, den):  # ||z/q|| >= num/den ?
    m = min(z % q, q - z % q)
    return m*den >= num*q
tot = [0, 0]; tight = []
for b in [6, 10, 12, 14, 15, 18, 20, 21, 22, 24, 26, 28, 30, 33, 35, 36, 40, 45, 63, 65, 66, 77, 99, 100, 210]:
    for K in (1, 2, 3):
        qmax = b**K
        if K > 1 and qmax > 600: continue
        cut = math.ceil(K*math.log2(b))
        for q in range(1, qmax+1):
            rest = q
            g = gcd(rest, b)
            while g > 1:
                rest //= g; g = gcd(rest, b)
            smooth = rest == 1
            if smooth:
                assert pow(b, cut, q) == 0, (b, K, q)
                # first i with q | b^i
                i0 = 0
                while pow(b, i0, q) != 0: i0 += 1
                if i0 > K: tight.append((b, K, q, i0))
                tot[0] += 1
            else:
                for a in range(1, q+1):
                    if gcd(a, q) != 1: continue
                    z = a % q; run = 0
                    for i in range(0, cut + 3*K + 6):
                        assert z != 0
                        assert norm_ge(z, q, 1, q)
                        if norm_ge(z, q, 1, 2*b): run = 0
                        else:
                            run += 1
                            assert run <= K, (b, K, q, a, i)
                        z = z*b % q
                    tot[1] += 1
say("Sec 4 dichotomy: smooth q <= b^K divides b^ceil(K log2 b):", tot[0], "q; non-smooth: ||b^i r|| >= 1/q and no",
    "K+1 consecutive i with ||b^i r|| < 1/(2b):", tot[1], "rationals; all pass")
say("   smooth q needing more than K powers of b (why D grows like log b), e.g.:", sorted(set((t[0], t[1], t[3]) for t in tight))[:8])

# ---- Section 3 envelope g for unions of J intervals and summed edge partitions ----
random.seed(112)
worst = 0.0; checks = 0
for b in [37, 50, 64, 81, 99]:
    for trial in range(15):
        J = random.randint(1, 4)
        cuts = sorted(random.sample(range(b+1), 2*J))
        U = []
        for j in range(J):
            if cuts[2*j] < cuts[2*j+1]: U.extend(range(cuts[2*j], cuts[2*j+1]))
        if not U: continue
        Jr = J
        lam = Jr*b/len(U)
        for h in range(b*b):
            t = h/(b*b)
            a = math.floor(b*t)
            val = abs(sum(cmath.exp(-2j*math.pi*x*t) for x in U))/len(U)
            mn = min(a, b-1-a)
            bound = 1.0 if mn == 0 else min(1.0, lam/(2*mn))
            worst = max(worst, val - bound); checks += 1
say("Sec 3 envelope: |phi_U(t)| <= min(1, (J b/|U|)/(2 max(1,min(a,b-1-a)))) on", checks, "(U,t); max excess", worst)

# ---- Section 5.2: B_y/P_* identity and the explicit bound ----
cnt = 0; worst_lo = 1e9
for trial in range(3000):
    l = random.randint(1, 5)
    m = [random.randint(4, 30) for _ in range(l)]
    b = sum(m)
    d = random.randint(0, min(m)//2)
    # random edge counts e with sum d, e_i <= m_i/2
    e = [0]*l
    for _ in range(d): e[random.randrange(l)] += 1
    if any(2*e[i] > m[i] for i in range(l)): continue
    P = F(factorial(b))
    for mi in m: P *= F(mi**mi, factorial(mi)*b**mi)
    By = F(factorial(b-d))
    for mi, ei in zip(m, e): By *= F(mi**(mi-ei), factorial(mi-ei)*b**(mi-ei))
    ratio = By/P
    ff = 1
    for j in range(d): ff *= (b-j)
    rhs = F(b**d, ff)
    for mi, ei in zip(m, e):
        num = 1
        for j in range(ei): num *= (mi-j)
        rhs *= F(num, mi**ei)
    assert ratio == rhs
    lo_b = 1 - F(sum(ei*ei for ei in e), 1) / min(m) if d else 1
    up_b = 1 + 2*F(d*d, b)
    assert lo_b <= ratio <= up_b or (d*d > b), (m, e)
    cnt += 1
say("Sec 5.2: B_y/P_* = b^d/(b)_d prod (m_i)_{e_i}/m_i^{e_i} exact in", cnt, "cases; 1 - sum e_i^2/min m <= ratio <= 1 + 2d^2/b where d^2 <= b")

# multinomial with b - d trials summed over iid edge outcomes equals the full multinomial (law-of-total-probability control)
open("small_out.txt", "w").write("\n".join(out) + "\n")
