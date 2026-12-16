#!/usr/bin/env python3
"""XII-16 test W3b: Proposition 6 in its hard cases, constructed on purpose.
(1) resonant balanced semiprimes: m = G P1 P2 with P2 = (4 tau q G P1 - w)/k for a small w != 0, |w| <= 4|tau|, so
    that D = G P1, N = P2 has 4 tau q D == w (mod N): case (iii), r > 1, LARGE D.  Also the type H analogue
    (tau q D == w, |w| <= 2|tau|).
(2) m = G P^2, m = G P^3 (translation, case (ii)).
For each: NW random walls; the rule's pairs must collide.  Control: the plain pairs (2, 6) / (1, 3) at the same walls.
usage: w3b_resonant.py NM NW SEED LO HI"""
import sys, random, math
from collections import defaultdict
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

NM, NW, seed, LO, HI = map(int, sys.argv[1:6])
random.seed(seed)
st = defaultdict(lambda: [0, 0])
ex = {}
made = 0
tries = 0
while made < NM and tries < 400 * NM:
    tries += 1
    G = random.choice([1, 5, 11, 55, 2, 10, 4, 20])
    q, tau = random.choice([(1, 27), (1, -27), (1, 125), (1, -1), (2, 1), (2, -27), (1, 3), (1, -9), (4, 9), (1, 121)])
    if math.gcd(q * tau, G) != 1:
        continue
    P1 = random.randrange(LO, HI) | 1
    if P1 % 3 != 2 or not is_prime(P1):
        continue
    typ = random.choice('IH')
    if typ == 'H' and (q * G) % 2 == 0:
        continue
    mult = 4 if typ == 'I' else 1
    lim = (4 if typ == 'I' else 2) * abs(tau)
    w = random.choice([w for w in range(-lim, lim + 1) if w != 0])
    base = mult * tau * q * G * P1 - w
    ks = [k for k in range(1, mult * abs(tau) * q * G + 1) if base % k == 0]
    random.shuffle(ks)
    P2 = None
    for k in ks:
        c = abs(base // k)
        if c > 4 * (4 * abs(tau) + 2) ** 2 and c % 3 == 2 and c != P1 and is_prime(c) and math.gcd(c, G * q * tau) == 1:
            P2 = c
            break
    if P2 is None:
        continue
    fac = {}
    for n in (G,):
        for p, e in factor(n).items():
            fac[p] = fac.get(p, 0) + e
    fac[P1] = fac.get(P1, 0) + 1
    fac[P2] = fac.get(P2, 0) + 1
    m = set_divisors(fac)
    b = m + 1
    a = tau * pow(q, -1, m) % m
    x = cuberoot_mod(a, fac)
    if x is None:
        continue
    X = x ** 3
    t = centred(q * X, m)
    assert t == tau
    z = (q * X - t) // m
    D = G * P1
    N = P2
    wc = centred(mult * t * q * D, N)
    assert wc == w, (wc, w)
    rule = rule_I(m, q, t, D) if typ == 'I' else rule_H(m, q, t, D)
    W = walls(m, q, t, z, D, typ)
    if W is None:
        continue
    if rule is None:
        st[('no rule', typ)][0] += 1
        continue
    made += 1
    r = rule[1]
    key = (typ, 'resonant, r=%s' % ('1' if r == 1 else '>1'), 'LARGE D' if 6 * abs(t) * q * D * D > m else 'small D')
    for _ in range(NW):
        s = W[0] + W[1] * random.randrange(-10 ** 6, 10 ** 6)
        j1, j2 = (2 * r, 6 * r) if typ == 'I' else (r, 3 * r)
        ok = pair_collides(b, X, q, D, s, j1) or pair_collides(b, X, q, D, s, j2)
        st[key][0] += 1
        if not ok:
            st[key][1] += 1
            ex.setdefault(key, (m, x, q, t, D, s))
        j1, j2 = (2, 6) if typ == 'I' else (1, 3)
        okc = pair_collides(b, X, q, D, s, j1) or pair_collides(b, X, q, D, s, j2)
        kc = ('CONTROL: plain pairs at the same walls', typ, 'r=%s' % ('1' if r == 1 else '>1'))
        st[kc][0] += 1
        if not okc:
            st[kc][1] += 1
            ex.setdefault(kc, (m, x, q, t, D, s))
print("resonant moduli made:", made, "tries:", tries)
print("key: [walls tested, no collision]")
for k in sorted(st, key=str):
    print(k, st[k], ex.get(k, ''))
