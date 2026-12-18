# Referee B, PR 68: exact-digit tests at m = 7*2^i (own code, Python integers only).
# Part 1 (small i): the two (7;1;49) digits by brute force; digit formulas against big-integer words
#   (square/cube digits of n^2, n^3 for n = [a]^u[c]^v, both orders; the middle-segment formula F(k)).
# Part 2 (large i >= 55): the cross-run mechanism: seven's cube digit Z(k) vs the partner's square digit at
#   the address given by Lemma A (R j'), equality checked by exact digits computed independently.
import random, sys
random.seed(68)

def setup(i):
    m = 7 * 2**i; return m, m + 1

def seven_digits(i):
    m, b = setup(i); P = 2**i
    e = pow(3, -1, 2**(i - 2)) if i >= 3 else 1
    out = []
    for sg in (1, -1):
        w = (sg * pow(7, -1, P)) % P
        y = pow(w, e, P)
        assert (7 * y**3 - sg) % P == 0
        x = 7 * y
        assert (x**3 - sg * 49) % (7 * m) == 0
        out.append((x, sg))
    return out

# ---------- independent digit definitions ----------
def hi_sq_digit(x, m, b, j):           # digit j>=1 after the point of (x/m)^2, by b^(j-1) = 1+(j-1)m mod m^2
    r = ((1 + (j - 1) * m) * x * x) % (m * m)
    return (b * r) // (m * m)

def Zc(X, m, b, k):                     # cube digit at position k, F(k)=X C(k,2)+Xk/m+X/m^2
    num = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % (m**3)
    return (b * num) // m**3

def lo_sq_digit_formula(x, m, b, kap):  # [X5.1](a), kap >= 2: y = N + [N >= s], N = [(kap+1)s - q2 - 1]_m
    q2, s = divmod(x * x, m)
    N = ((kap + 1) * s - q2 - 1) % m
    return N + (1 if N >= s else 0)

def digits_of(n, b, cnt=None):
    d = []
    while n:
        n, r = divmod(n, b); d.append(r)
    return d

# ---------- Part 1 ----------
def part1():
    print("== Part 1: small i")
    for i in range(5, 11):
        m, b = setup(i)
        cls = [x for x in range(1, m) if x % 7 == 0 and x % 2 == 1 and ((x**3 - 49) % (7 * m) == 0 or (x**3 + 49) % (7 * m) == 0)]
        sd = sorted(x for x, _ in seven_digits(i))
        assert cls == sd, (i, cls, sd)
        print(f"i={i} m={m}: (7;1;49) digits {cls}, sum={sum(cls)} (= m: {sum(cls)==m})")
    # word tests at i = 7..9
    bad = 0; tests = 0
    for i in (7, 8, 9):
        m, b = setup(i)
        (x1, _), (x2, _) = seven_digits(i)
        for (a, c) in ((x1, x2), (x2, x1)):
            for (u, v) in ((40, 30), (30, 40), (25, 25), (60, 20), (20, 60)):
                n = (a * (b**(u + v) - b**v) + c * (b**v - 1)) // m
                L3 = digits_of(n**3, b)
                L2 = digits_of(n**2, b)
                # low cube digits j (0-indexed) = digit of -c^3/m^3 = Z_c(-j-1), j < v
                X = c**3
                for j in range(v):
                    tests += 1; bad += (L3[j] != Zc(X, m, b, -j - 1))
                # low square digits kap in [2, v-1] by [X5.1](a)
                for kap in range(2, v):
                    tests += 1; bad += (L2[kap] != lo_sq_digit_formula(c, m, b, kap))
                # high square digits of a: forced digits j in [2, u-3] (z2<=1): digit j after point of (a/m)^2
                # sits at position len(L2)-j of n^2 when (a/m)^2 has no leading zero digit; locate by matching shift
                # (we only check that the forced block appears as a contiguous block at the top of n^2, up to shift<=1)
                top = L2[::-1]
                okshift = None
                for sh in (0, 1):
                    if all(top[j - 1 + sh - 1] == hi_sq_digit(a, m, b, j) for j in range(2, u - 2)):
                        okshift = sh
                tests += 1; bad += (okshift is None)
                # middle segment: positions v+4 <= k < v+min(u,v): F(k) formula
                Y = {}
                terms = [(u + v, a), (v, c - a), (0, -c)]
                for (f1, c1) in terms:
                    for (f2, c2) in terms:
                        for (f3, c3) in terms:
                            Y[f1 + f2 + f3] = Y.get(f1 + f2 + f3, 0) + c1 * c2 * c3
                hiY = {f: y for f, y in Y.items() if f > v and y != 0}
                Xm = sum(hiY.values()); W = sum(f * y for f, y in hiY.items())
                assert Xm == 3 * a * c * c - 2 * c**3
                assert (Xm - 5 * a**3) % (7 * m) == 0
                for k in range(v + 4, v + min(u, v)):
                    num = (Xm + (W - (k + 1) * Xm) * m + m * m * sum(y * ((f - k - 1) * (f - k - 2) // 2) for f, y in hiY.items())) % m**3
                    tests += 1; bad += (L3[k] != (b * num) // m**3)
    print(f"word tests (i=7,8,9; both orders; 5 (u,v) each): {tests} digit comparisons, {bad} mismatches")

# ---------- Part 2 ----------
def lemmaA_address(Fm2, x, m, g, eps):
    """Fm2 = m^2*F(k) (integer). Returns (t*m^3, j') per Lemma A (i), or None if (i) cannot hold for any lift."""
    m3 = m**3
    q2, s = divmod(x * x, m)
    G = m * Fm2 - eps * x * x * m * m          # (F - eps x^2/m) * m^3
    z = Fm2 % m3                                # z*m^3 (z = {F/m})
    zp = (z + eps * s * m * m) % m3             # z'*m^3
    jp = (G + zp) // (g * m3)
    t = G - g * m3 * jp                         # t*m^3, with t+z' in [0, g)
    if t + zp >= m3: return None                # (i) fails for every lift with this residue
    return t, jp, zp

def centre(Gfun, k0, step, g, m3):
    gm = g * m3
    r0 = Gfun(k0) % gm
    d = (Gfun(k0 + step) - Gfun(k0)) % gm
    if d > gm // 2: d -= gm
    if d > 0: n = -(-((-r0) % gm) // d)
    else: n = -(-(r0 % gm) // (-d))
    return k0 + step * n, n, d

def scan(Fm2fun, Zfun, x, m, b, g, eps, R, addr, kc, step, half):
    m3 = m**3; N = m // g
    checked = eq = bad = 0; first = None; inI = 0
    for j in range(-half, half + 1):
        k = kc + step * j
        Fm2 = Fm2fun(k)
        res = lemmaA_address(Fm2, x, m, g, eps)
        if res is None: continue
        t, jp, zp = res
        if not (m3 // b <= zp < m3 - m3 // b): continue
        rho = (R * jp) % N
        if not (addr[0] <= rho <= addr[1]): continue
        Z = (b * (Fm2 % m3)) // m3
        sq = hi_sq_digit(x, m, b, rho + 1) if eps == 1 else lo_sq_digit_formula(x, m, b, rho - 1)
        checked += 1
        if Z == sq:
            eq += 1
            if first is None or abs(j) < abs(first): first = j
        else: bad += 1
    return checked, eq, bad, first

def test_cross(i, partner_g=1, seven_high=True, half=1500):
    m, b = setup(i); m3 = m**3
    tot_bad = 0
    for (xs, sg) in seven_digits(i):
        X = xs**3
        while True:
            if partner_g == 1: y = random.randrange(1, m) | 1
            else: y = 2 * (random.randrange(1, m // 2) | 1)
            if y < m and y % 7 and __import__('math').gcd(y * y, m) == partner_g: break
        xp = y; g = partner_g; N = m // g
        q2, s = divmod(xp * xp, m); R = pow(s // g, -1, N)
        E10 = -(-m // 10); E085 = -(-85 * m // 1000)
        eps = -1 if seven_high else 1
        addr = (3, E085 - 2) if eps == -1 else (1, E085 - 4)
        kmin, kmax = (2, E10 - 5) if seven_high else (-E10, -1)
        trim = -(-m // 1000)
        Fm2fun = lambda k: X * (k * (k - 1) // 2) * m * m + X * k * m + X
        Gfun = lambda k: m * Fm2fun(k) - eps * xp * xp * m * m
        k0 = kmin + trim; k0 += (-k0) % 8
        kc, n, d = centre(Gfun, k0, 8, g, m3)
        inside = kc <= kmax - trim
        c, e, bd, first = scan(Fm2fun, None, xp, m, b, g, eps, R, addr, kc, 8, half)
        print(f"cross i={i} seven {'high' if seven_high else 'low'} sign={sg:+d} partner g={g}: step*m={d*m/m3:+.1f} (claim ±392), "
              f"centre after {n} steps (inside trimmed window: {inside}); {c} predicted collisions within |j|<={half}, "
              f"{e} equal by exact digits, {bd} unequal; nearest collision j={first}")
        tot_bad += bd
    return tot_bad

def test_middle(i, half=1500):
    m, b = setup(i); m3 = m**3
    (x1, s1), (x2, s2) = seven_digits(i)
    totbad = 0
    for (a, c) in ((x1, x2), (x2, x1)):
        L = -(-b // 5)
        u = -(-m // 10) + random.randrange(0, m // 100); v = L - u
        terms = [(u + v, a), (v, c - a), (0, -c)]
        Y = {}
        for (f1, c1) in terms:
            for (f2, c2) in terms:
                for (f3, c3) in terms:
                    Y[f1 + f2 + f3] = Y.get(f1 + f2 + f3, 0) + c1 * c2 * c3
        hiY = {f: y for f, y in Y.items() if f > v and y != 0}
        Xm = sum(hiY.values()); W = sum(f * y for f, y in hiY.items())
        assert (Xm - 5 * a**3) % (7 * m) == 0 and Xm % 2 == 1
        g = 7; N = m // 7
        q2, s = divmod(a * a, m); R = pow(s // 7, -1, N)
        E085 = -(-85 * m // 1000)
        Fm2fun = lambda k: Xm + (W - (k + 1) * Xm) * m + m * m * sum(y * ((f - k - 1) * (f - k - 2) // 2) for f, y in hiY.items())
        Gfun = lambda k: m * Fm2fun(k) - a * a * m * m
        trim = -(-m // 1000)
        k0 = v + 4 + trim
        kc, n, d = centre(Gfun, k0, 1, 7, m3)
        inside = kc <= v + min(u, v) - 1 - trim
        cnt, e, bd, first = scan(Fm2fun, None, a, m, b, 7, 1, R, (1, E085 - 4), kc, 1, half)
        print(f"middle i={i} a+c=m:{a+c==m} u={u} v={v}: step*m={d*m/m3:+.1f} (claim ∓245), centre after {n} steps "
              f"(inside: {inside}); {cnt} predicted collisions within |j|<={half}, {e} equal, {bd} unequal; nearest j={first}")
        totbad += bd
    return totbad

if __name__ == "__main__":
    part1()
    print("== Part 2: large i")
    tb = 0
    for i in (55, 56, 64, 100):
        for pg in (1, 4):
            for hi in (True, False):
                tb += test_cross(i, partner_g=pg, seven_high=hi)
        tb += test_middle(i)
    print("total unequal at predicted collisions:", tb)
