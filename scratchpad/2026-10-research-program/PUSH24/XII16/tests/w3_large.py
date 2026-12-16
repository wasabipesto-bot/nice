#!/usr/bin/env python3
"""XII-16 test W3: Proposition 6 (walls for EVERY divisor D, no size condition on D) on exact cube digits.
Slow digits are constructed: m is a product of primes p == 2 (mod 3) (and of 3 or 9 when wanted through the lift
below), so that cubing is a bijection modulo m and x = (tau / q)^(1/3) mod m exists for every small tau, q prime to m.
Shapes: balanced semiprimes G P1 P2, G p1 P, G P^2 (the translation case), products of three and four primes,
prime powers, with G in {1, 2, 4, 5, 7, 8, 10, 11, 20} (G prime to 3: the cube root is then taken modulo m itself;
G = 4, 8 are handled by a search for a root modulo the 2-part).
For every divisor D with N = m/D >= 2 (4|tau| + 2)^2: rule_I / rule_H gives the pairs or the translation; NW random
walls are tested each.  Also the control: the pairs (2, 6) at walls where 0 < |4 tau q D mod N| < 4|tau| b/m
(the exception of Proposition 6(i)), to show that the exception is real.
usage: w3_large.py NM NW SEED LO HI    (NM moduli per shape, prime sizes in [LO, HI))"""
import sys, random, math
from collections import defaultdict
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

NM, NW, seed, LO, HI = map(int, sys.argv[1:6])
random.seed(seed)


def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        y = pow(a, d, n)
        if y in (1, n - 1):
            continue
        for _ in range(s - 1):
            y = y * y % n
            if y == n - 1:
                break
        else:
            return False
    return True


def rprime(lo, hi):
    while True:
        p = random.randrange(lo, hi) | 1
        if p % 3 == 2 and is_prime(p):
            return p


def cuberoot(a, fac):
    """x with x^3 == a mod prod p^e for primes p == 2 mod 3 (and p = 2 by search), a prime to m."""
    m = 1
    x = 0
    for p, e in fac.items():
        pe = p ** e
        if p == 2:
            r = next((y for y in range(pe) if (y ** 3 - a) % pe == 0), None)
            if r is None:
                return None
        else:
            phi = pe - pe // p
            r = pow(a % pe, pow(3, -1, phi), pe)
            assert (r ** 3 - a) % pe == 0
        # CRT
        x = x + m * ((r - x) * pow(m, -1, pe) % pe)
        m *= pe
    return x % m


st = defaultdict(lambda: [0, 0])
ex = {}
shapes = []


def mk(*parts):
    f = {}
    for n in parts:
        for p, e in (factor(n) if n < 10 ** 7 else {n: 1}).items():
            f[p] = f.get(p, 0) + e
    return f


for _ in range(NM):
    P1, P2, P3 = rprime(LO, HI), rprime(LO, HI), rprime(LO, HI)
    p1 = random.choice([11, 17, 23, 29, 41, 101, 1013])
    G = random.choice([1, 2, 4, 5, 7, 8, 10, 11, 20])
    shapes += [('G.P1.P2', mk(G, P1, P2)), ('G.p1.P', mk(G, p1, P1)), ('G.P^2', mk(G, P1, P1)),
               ('P1.P2.P3', mk(P1, P2, P3)), ('G.p1.P1.P2', mk(G, p1, P1, P2)), ('G.P^3', mk(G, P1, P1, P1)),
               ('G.P', mk(G, P1))]
for shape, fac in shapes:
    m = 1
    ds = [1]
    for p, e in fac.items():
        m *= p ** e
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    import wl
    wl._dv[m] = sorted(ds)
    b = m + 1
    for q, tau in ((1, 8), (1, -8), (1, 27), (1, -64), (2, 1), (2, -27), (3, 2), (1, 2), (1, -1), (4, 9), (1, 125)):
        if math.gcd(q * tau, m) != 1 and math.gcd(q, m) != 1:
            continue
        if math.gcd(q, m) != 1:
            continue
        try:
            fac2 = {p: e for p, e in fac.items() if p % 3 != 1}
            fac1 = {p: e for p, e in fac.items() if p % 3 == 1}
            a = tau * pow(q, -1, m) % m
            if math.gcd(a, m) != 1:
                continue
            x = cuberoot(a, fac2)
            if x is None:
                continue
            mm = 1
            for p, e in fac2.items():
                mm *= p ** e
            for p, e in fac1.items():        # small p == 1 mod 3 (7): search a root
                pe = p ** e
                r = next((y for y in range(pe) if (y ** 3 - a) % pe == 0), None)
                if r is None:
                    x = None
                    break
                x = x + mm * ((r - x) * pow(mm, -1, pe) % pe)
                mm *= pe
            if x is None:
                continue
            x %= m
        except ValueError:
            continue
        X = x ** 3
        t = centred(q * X, m)
        assert t == tau, (m, q, tau, t)
        z = (q * X - t) // m
        for D in divisors(m):
            N = m // D
            if D == m or N < 2 * (4 * abs(t) + 2) ** 2:
                continue
            for typ in 'IH':
                rule = rule_I(m, q, t, D) if typ == 'I' else rule_H(m, q, t, D)
                W = walls(m, q, t, z, D, typ)
                if W is None:
                    continue
                if rule is None:
                    st[('no rule', typ, shape)][0] += 1
                    continue
                regime = 'small D' if 6 * abs(t) * q * D * D <= m else 'LARGE D'
                key = (typ, rule[0] if rule[0] == 'trans' else ('r=1' if rule[1] == 1 else 'r>1'), regime, shape)
                for _ in range(NW):
                    s = W[0] + W[1] * random.randrange(-10 ** 6, 10 ** 6)
                    qD = q * D
                    if rule[0] == 'trans':
                        if typ == 'I':
                            c = s // 2
                            v = [Z(b, X, c - qD), Z(b, X, c + qD), Z(b, X, c + 3 * qD)]
                        else:
                            v = [Z(b, X, (s - qD) // 2), Z(b, X, (s + qD) // 2), Z(b, X, (s + 3 * qD) // 2)]
                        ok = v[0] == v[1] or v[1] == v[2]
                    else:
                        r = rule[1]
                        j1, j2 = (2 * r, 6 * r) if typ == 'I' else (r, 3 * r)
                        ok = pair_collides(b, X, q, D, s, j1) or pair_collides(b, X, q, D, s, j2)
                    st[key][0] += 1
                    if not ok:
                        st[key][1] += 1
                        ex.setdefault(key, (m, x, q, t, D, s))
                    # control: plain pairs (2,6) / (1,3) where the rule needed r > 1 (the exception of Prop. 6(i))
                    if rule[0] == 'pairs' and rule[1] > 1:
                        j1, j2 = (2, 6) if typ == 'I' else (1, 3)
                        okc = pair_collides(b, X, q, D, s, j1) or pair_collides(b, X, q, D, s, j2)
                        kc = ('CONTROL plain pairs in the exception', typ)
                        st[kc][0] += 1
                        if not okc:
                            st[kc][1] += 1
print("key: [walls tested, no collision]")
for k in sorted(st, key=str):
    print(k, st[k], ex.get(k, ''))
tot = sum(v[0] for k, v in st.items() if k[0] in 'IH' and len(k) == 4)
bad = sum(v[1] for k, v in st.items() if k[0] in 'IH' and len(k) == 4)
print("TOTAL walls under Proposition 6:", tot, "failures:", bad)
