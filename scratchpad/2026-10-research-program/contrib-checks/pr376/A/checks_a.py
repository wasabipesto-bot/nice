"""Referee A, pull request 376 (parent-count): own exact checks.
Standard library only; integers and Fractions; every decision exact.
Sections: T1 rows, T2 parent loss, T3 radix, T4 constants, T5 curved children, T6 history size,
T7 start split, T8 grow inequality."""
import random, sys
from fractions import Fraction as Fr
from math import isqrt

OUT = []
def say(*a):
    s = " ".join(str(x) for x in a)
    OUT.append(s); print(s, flush=True)

def ceil_fr(x):
    return -((-x.numerator) // x.denominator)

# ---------- T1: rows -------------------------------------------------------
def t1():
    bad_o = bad_rb = bad_off = 0
    first_rb_fail = []
    for B in range(1, 5001):
        o = (B + 7) // 8
        if o != ceil_fr(Fr(B, 8)):
            bad_o += 1
        rb = Fr(B, 8) <= o and o + 1 <= B
        if not rb:
            first_rb_fail.append(B)
        if B >= 10 and not rb:
            bad_rb += 1
        inrange = [P for P in range(0, B + 2) if Fr(B, 8) <= P and P + 1 <= B]
        n = max(B - o, 0)
        offs = [o + k for k in range(n)]
        if inrange != offs:
            bad_off += 1
        # Row at offset k in range(n): B/8 <= o+k and o+k+1 <= B
        for k in (0, n - 1) if n > 0 else ():
            assert Fr(B, 8) <= o + k and o + k + 1 <= B
    say("T1 rows B=1..5000: (B+7)//8 != ceil(B/8):", bad_o,
        "| row_bounds fails at B>=10:", bad_rb, "| row_bounds fails at B in", first_rb_fail,
        "| InRange set != range(o,B):", bad_off)
    # nonintegral lower cutoff examples
    for B in (10, 17, 100001, 10**6 + 3):
        o = (B + 7) // 8
        say("   B=%d: B/8=%s, o=%d, o-1 in range? %s, o in range? %s, B-1 in range? %s, B in range? %s" % (
            B, Fr(B, 8), o, Fr(B, 8) <= o - 1, Fr(B, 8) <= o, (B - 1) + 1 <= B, B + 1 <= B))

# ---------- T2: parent loss -----------------------------------------------
def t2():
    rng = random.Random(376)
    trials = over = worst = 0
    for _ in range(4000):
        B = rng.randrange(10, 200)
        o = (B + 7) // 8
        rows = list(range(o, B))
        m = rng.randrange(0, len(rows) + 1)
        Ps = rng.sample(rows, m); Qs = rng.sample(rows, m)   # injective columns
        X = list(zip(Ps, Qs))
        E = set(rng.sample(rows, rng.randrange(0, len(rows) + 1)))
        F = set(rng.sample(rows, rng.randrange(0, len(rows) + 1)))
        lost = sum(1 for (P, Q) in X if P in E or Q in F)
        assert lost <= len(E) + len(F)
        # sharper: lost <= #(E∩Pcol) + #(F∩Qcol)
        assert lost <= len(E & set(Ps)) + len(F & set(Qs))
        trials += 1
        over += lost < len(E & set(Ps)) + len(F & set(Qs))
        worst = max(worst, lost)
    say("T2 random injective families:", trials, "trials, lost <= #E+#F always; strict overlap in", over)
    # controls: repeated column
    X = [(5, 7), (5, 8), (5, 9)]
    lost = sum(1 for (P, Q) in X if P in {5})
    say("T2 control repeated fast label: 3 nodes share P=5, E={5}: lost", lost, "> #E = 1")
    X = [(5, 7), (6, 7)]
    lost = sum(1 for (P, Q) in X if Q in {7})
    say("T2 control repeated slow label: 2 nodes share Q=7, F={7}: lost", lost, "> #F = 1")

def reproduce_rows():
    # same 1,800 row tests as the notes: B in 10..59, pairing P <-> B-1-(P-o), six offset shapes each side
    total = overlap = 0
    for B in range(10, 60):
        o = (B + 7) // 8; n = B - o
        X = [(o + k, o + (n - 1 - k)) for k in range(n)]
        shapes = [set(), {0}, {n - 1}, {0, n - 1}, set(range(0, n, 2)), set(range(n))]
        for E in shapes:
            for G in shapes:
                lost = len([1 for (P, Q) in X if (P - o) in E or (Q - o) in G])
                assert lost <= len(E) + len(G)
                total += 1
                if lost < len(E) + len(G):
                    overlap += 1
    say("T2 reproduction of the notes' row tests:", total, "tests,", overlap, "with overlap (notes: 1,800 and 1,075)")

# ---------- T3: radix -------------------------------------------------------
def t3():
    bad = 0; cnt = 0
    for b in range(1, 121):
        seen = {}
        for P in range(0, 30):
            for r in range(b):
                v = b * P + r
                if v in seen:
                    bad += 1
                seen[v] = (P, r); cnt += 1
    say("T3 radix: b=1..120, P<30, r<b:", cnt, "labels, collisions", bad)
    coll = sum(1 for b in range(2, 101) if b * 3 + b == b * 4 + 0)
    say("T3 control digit r=b allowed: collisions b*3+b = b*4+0 in", coll, "radices b=2..100 (notes: 99)")

# ---------- T4: constants ---------------------------------------------------
def t4():
    T = 60000
    bmin = (32 * T**4)**5
    s = str(bmin)
    say("T4 (32*60000^4)^5 =", s[:6] + "...", "digits", len(s), "=", s[0] + "." + s[1:6] + "e" + str(len(s) - 1))
    say("T4 threshold (700*(10000^2)^4)^2 =", (700 * (10000**2)**4)**2 == 49 * 10**68, "(equals 4.9e69)")
    jmax = (bmin // 1000 - 1000) // 4
    assert 1000 * (1000 + 4 * jmax) <= bmin < 1000 * (1000 + 4 * (jmax + 1))
    say("T4 history budget at b=bmin: largest j with 1000(1000+4j)<=b has", len(str(jmax)), "digits")
    say("T4 1000(1000+4j) >= 10^6 for all j, so b >= 10^6 >= 100000 (gap1000's B>=100000 via b<=B)")
    say("T4 b/200 == 5/1000*b:", Fr(1, 200) == Fr(5, 1000))
    g = Fr(999, 1000) - Fr(2000, 2003)
    say("T4 K=1000 room: 999/1000 - 2000/2003 =", g, "; 16/B <= that iff B >=", Fr(16) / g, "=",
        float(Fr(16) / g))
    say("T4 at B=100000: 1000*(2000/2003+16/100000) =", 1000 * (Fr(2000, 2003) + Fr(16, 100000)),
        "<= 999:", 1000 * (Fr(2000, 2003) + Fr(16, 100000)) <= 999)
    # two disjoint long portions cannot share one slow unit: 2d(a) > 1/a on [2/3,1]
    d = lambda a: Fr(3, 10) * (1 + 1 / a) + Fr(1, 100)
    for a in (Fr(2, 3), Fr(3, 4), Fr(2000, 2003), Fr(1)):
        say("   a=%s: 2d(a)-1/a = %s" % (a, 2 * d(a) - 1 / a))
    say("T4 d(2/3) =", d(Fr(2, 3)), "(the notes' width 19/25 =", Fr(19, 25), ")")

# ---------- T5: curved children ---------------------------------------------
def icbrt(n):
    x = int(round(n ** (1.0 / 3))) if n < 2**1000 else 1 << ((n.bit_length() + 2) // 3)
    while x**3 > n: x -= 1
    while (x + 1)**3 <= n: x += 1
    return x

def hfloor(f, m, num, den):
    """floor of the slow height at fast position x = num/den, scale m; f = fast exponent of t."""
    if f == 2:   # h = m (x/m)^{3/2}, h^2 = x^3/m
        return isqrt(num**3 // (den**3 * m))
    return icbrt((num**2 * m) // den**2)  # h^3 = x^2 m

def fits(f, m, num0, num1, den):
    """span [num0/den, num1/den] inside one slow unit (closed top as in the notes); returns k or None."""
    k = hfloor(f, m, num0, den)
    if f == 2:
        ok = (k + 1)**2 * den**3 * m >= num1**3
    else:
        ok = (k + 1)**3 * den**2 >= num1**2 * m
    return k if ok else None

def t5_family(f, b, c, reproduce):
    """parents P at scale b with span [P+c, P+c+19/25]; children units i inside it, each with the span
    [bP+i, bP+i+19/25] at scale b^2. Returns (parents, children, checks)."""
    W = Fr(19, 25)
    cut = Fr(2, 3)
    L, R = ((Fr(1, 2), cut - Fr(1, 1000)) if f == 2 else (cut + Fr(1, 1000), Fr(199, 200)))
    lo = ceil_fr(b * L**f); hi = -(-(b * R**f).numerator // (b * R**f).denominator) if False else (b * R**f).numerator // (b * R**f).denominator
    den = 25 * (c.denominator)
    parents = []; kids = []; ext0 = extb = 0
    qseen = set()
    for P in range(lo, hi):
        a0 = (P + c); a1 = a0 + W
        n0 = a0 * den; n1 = a1 * den
        assert n0.denominator == 1 and n1.denominator == 1
        Q = fits(f, b, n0.numerator, n1.numerator, den)
        if Q is None or 8 * Q < b or Q == P:
            continue
        if not reproduce:
            # guard side at scale b: square side P+1 <= b*leftEdge; cube side b*rightEdge <= P
            if f == 2 and not (P + 1 <= b * (cut - Fr(1, 1000))**2): continue
            if f == 3 and not (b * (cut + Fr(1, 1000))**3 <= P): continue
        assert Q not in qseen, "two parents share a slow label"
        qseen.add(Q)
        parents.append((P, Q))
        last = -1
        ilo = ceil_fr(b * c); ihi = (b * (c + W)).numerator // (b * (c + W)).denominator  # i+1 <= b(c+W)
        for i in range(ilo, ihi):
            k = b * P + i
            h = fits(f, b * b, 25 * k, 25 * k + 19, 25)
            if h is None:
                continue
            s = h - b * Q
            assert 0 <= s < b, (f, b, P, i, s)
            assert last < s, "slow labels of one parent not strictly increasing"
            last = s
            if reproduce:
                if len({P, Q, i, s}) == 4:
                    kids.append((k, h))
            else:
                kids.append((k, h))
                ext0 += (i == 0); extb += (i == b - 1)
    for a in (0, 1):
        assert len({z[a] for z in kids}) == len(kids), "column collision"
    return len(parents), len(kids), ext0, extb, parents

def t5():
    for f in (2, 3):
        fp = fk = 0
        for b in (53, 64, 101, 132, 237, 253):
            p, k, _, _, _ = t5_family(f, b, Fr(0), True)
            fp += p; fk += k
        say("T5 reproduction fast t^%d: %d parents, %d sampled children (notes: %s)" % (
            f, fp, fk, "55 and 2,447" if f == 2 else "224 and 12,586"))
    for f in (2, 3):
        for c in (Fr(0), Fr(6, 25)):
            tp = tk = t0 = tb = 0
            for b in (53, 64, 100, 101, 132, 237, 253, 499, 1000, 1001):
                p, k, e0, eb, _ = t5_family(f, b, c, False)
                tp += p; tk += k; t0 += e0; tb += eb
            say("T5 own: fast t^%d, parent span offset %s, guard side kept: %d parents, %d children, "
                "digit 0 in %d, digit b-1 in %d; slow labels strictly increasing per parent, both columns "
                "injective, 0<=s<b" % (f, c, tp, tk, t0, tb))
    # control: a repeated parent (same P, Q twice, different history) gives fast-column collisions
    p, k, _, _, parents = t5_family(2, 101, Fr(0), False)
    P, Q = parents[0]
    kidsP = []
    for i in range(0, 76):
        h = fits(2, 101 * 101, 25 * (101 * P + i), 25 * (101 * P + i) + 19, 25)
        if h is not None:
            kidsP.append(101 * P + i)
    doubled = kidsP + kidsP
    say("T5 control repeated parent label (b=101, P=%d twice): %d children listed, %d distinct fast labels"
        % (P, len(doubled), len(set(doubled))))

# ---------- T6: history size ------------------------------------------------
def t6():
    rng = random.Random(6)
    ok = ctl = 0
    for _ in range(20000):
        j = rng.randrange(0, 6)
        H = set(rng.sample(range(50), 2 * j))
        i = rng.randrange(50); s = rng.randrange(50)
        new = H | {i, s}
        fresh = i != s and i not in H and s not in H
        if fresh:
            assert len(new) == 2 * j + 2; ok += 1
        elif len(new) != 2 * j + 2:
            ctl += 1
    say("T6 history: fresh distinct pair -> size exactly 2j+2 in", ok, "cases; non-fresh pair ->",
        "size != 2j+2 in", ctl, "cases (control)")

# ---------- T7: start split -------------------------------------------------
def t7():
    rng = random.Random(7); n = 0
    for _ in range(20000):
        b = rng.randrange(1, 10**6)
        seeds = rng.randrange(ceil_fr(Fr(b, 100)), b)
        x = rng.randrange(0, seeds + 1); y = seeds - x + rng.randrange(0, 3)
        if not Fr(b, 200) <= x:
            assert Fr(b, 200) <= y; n += 1
    say("T7 start split: x+y >= #seeds >= b/100 and x < b/200 imply y >= b/200 (", n, "cases)")

# ---------- T8: grow inequality --------------------------------------------
def t8():
    rng = random.Random(8); neg = 0
    for _ in range(20000):
        T = rng.randrange(1, 300); b = rng.randrange(1, 10**5); B = b * rng.randrange(1, 50)
        X = rng.randrange(0, 2000)
        lost_max = Fr(B, 2 * T * T)
        sel = max(0, ceil_fr(X - lost_max))
        kids = sel * ceil_fr(Fr(b, 200)) + rng.randrange(0, 5)
        assert 2 * T * T * (X - sel) <= B
        assert (X - lost_max) * Fr(b, 200) <= sel * Fr(b, 200) <= kids
        neg += X - lost_max < 0
    say("T8 grow chain checked in 20000 cases; the lower bound is negative (vacuous) in", neg)

if __name__ == "__main__":
    t1(); t2(); reproduce_rows(); t3(); t4(); t5(); t6(); t7(); t8()
    say("ALL ASSERTIONS PASSED")
