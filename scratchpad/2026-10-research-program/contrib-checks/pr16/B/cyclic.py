"""Referee B, PR 16: exact tests of the projection step (section 5, (13)-(14)) on Z/b.

Fourier coefficients F^(h) = b^-1 sum_d F(d) zeta^{hd} are computed EXACTLY in Q(zeta_b) = Q[x]/Phi_b(x).
For random indicator triples A, B, E (disjoint), C = A + B + E, a threshold eta, S = {|A^| >= eta} (made
symmetric, 0 included), P^ = A^ on S, theta = B^(0), c = 1 - theta, Q = P^2 - cP:
  (i)   sum_j A^(j) C^(h-j) = A^(h) for all h                      (AC = A)
  (ii)  Q^(h) equals the frequency form of (14) at every h            (exact)
  (iii) Q^(h) = 0 for h outside 2S                                    (exact)
  (iv)  2S - S = 3S as sets (S symmetric)
  (v)   |Q^(h)| <= delta W(P) + eps W(C) + eps, delta = max over 3S of |(C-P-theta)^|, eps = max |A^-P^|
        (numerical, from exact values evaluated at zeta = e(1/b); margin reported)
  (vi)  the chain identity z_{h0} L(G(U)) = 6 L(D(U-U^2)) for an additive integer lift z on a set S where
        3S does not wrap (exact)
"""
import random, sys, cmath
from fractions import Fraction as Fr

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 7)

def pdiv(a, bq):  # exact division of integer polys (low degree first), bq monic
    a = a[:]; q = [0] * (len(a) - len(bq) + 1)
    for i in range(len(a) - len(bq), -1, -1):
        c = a[i + len(bq) - 1]
        q[i] = c
        for j, bj in enumerate(bq):
            a[i + j] -= c * bj
    assert all(v == 0 for v in a), "not exact"
    return q

PHI = {}
def phi(n):
    if n in PHI: return PHI[n]
    p = [-1] + [0] * (n - 1) + [1]
    for d in range(1, n):
        if n % d == 0:
            p = pdiv(p, phi(d))
    PHI[n] = p
    return p

class Ring:
    def __init__(s, b):
        s.b = b; s.ph = phi(b); s.deg = len(s.ph) - 1
        s.zeta = cmath.exp(2j * cmath.pi / b)
    def red(s, v):  # v: list of Fractions, any length
        v = v[:]
        for i in range(len(v) - 1, s.deg - 1, -1):
            c = v[i]
            if c:
                for j, pj in enumerate(s.ph):
                    v[i - s.deg + j] -= c * pj
        return tuple(v[:s.deg] + [Fr(0)] * (s.deg - len(v[:s.deg])))
    def zero(s): return tuple([Fr(0)] * s.deg)
    def add(s, x, y): return tuple(a + c for a, c in zip(x, y))
    def sub(s, x, y): return tuple(a - c for a, c in zip(x, y))
    def scal(s, c, x): return tuple(c * a for a in x)
    def mul(s, x, y):
        out = [Fr(0)] * (2 * s.deg)
        for i, a in enumerate(x):
            if a:
                for j, c in enumerate(y):
                    if c:
                        out[i + j] += a * c
        return s.red(out)
    def const(s, c): return s.red([Fr(c)])
    def ev(s, x): return sum(complex(a) * s.zeta ** i for i, a in enumerate(x))
    def ft(s, f):  # f: list of values on Z/b -> dict h -> element
        out = {}
        for h in range(s.b):
            v = [Fr(0)] * s.b
            for d, fd in enumerate(f):
                if fd:
                    v[(h * d) % s.b] += Fr(fd, s.b)
            out[h] = s.red(v)
        return out

def conv(R, F, G, b, hs=None):
    out = {}
    for h in (range(b) if hs is None else hs):
        acc = R.zero()
        for j in range(b):
            if any(F[j]) and any(G[(h - j) % b]):
                acc = R.add(acc, R.mul(F[j], G[(h - j) % b]))
        out[h] = acc
    return out

tot = dict(cases=0, i=0, ii=0, iii=0, iv=0, v=0, nontrivS=0, min_margin=1e9)
for case in range(int(sys.argv[2]) if len(sys.argv) > 2 else 60):
    b = rng.choice([6, 8, 9, 10, 12, 14, 15, 16, 18, 20])
    R = Ring(b)
    lab = [rng.choice("ABEL") for _ in range(b)]          # L = linear part (outside C)
    if case % 5 == 0:   # structured: A = a residue class mod 2 or 3 inside C
        r = rng.choice([2, 3])
        lab = ['A' if d % r == 0 else ('B' if rng.random() < .5 else 'L') for d in range(b)]
    A = [1 if x == 'A' else 0 for x in lab]
    B = [1 if x == 'B' else 0 for x in lab]
    E = [1 if x == 'E' else 0 for x in lab]
    C = [A[d] + B[d] + E[d] for d in range(b)]
    if sum(A) == 0:
        continue
    Ah, Bh, Ch = R.ft(A), R.ft(B), R.ft(C)
    absA = {h: abs(R.ev(Ah[h])) for h in range(b)}
    eta = rng.choice([0.05, 0.1, 0.2, 0.3])
    S = {h for h in range(b) if absA[h] >= eta} | {0}
    S |= {(-h) % b for h in S}
    S2 = {(x + y) % b for x in S for y in S}
    S3 = {(x + y) % b for x in S2 for y in S}
    if S2 - S and S3 - S2:
        pass
    tot['iv'] += ({(x - y) % b for x in S2 for y in S} != S3)
    if 1 < len(S3) < b:
        tot['nontrivS'] += 1
    Ph = {h: (Ah[h] if h in S else R.zero()) for h in range(b)}
    theta = Bh[0]
    c = R.sub(R.const(1), theta)
    AC = conv(R, Ah, Ch, b)
    tot['i'] += sum(AC[h] != Ah[h] for h in range(b))
    PP = conv(R, Ph, Ph, b)
    Qh = {h: R.sub(PP[h], R.mul(c, Ph[h])) for h in range(b)}
    T1f = {h: R.sub(R.add(Ph[h], theta if h == 0 else R.zero()), Ch[h]) for h in range(b)}
    T1 = conv(R, Ph, T1f, b)
    T2 = conv(R, {h: R.sub(Ph[h], Ah[h]) for h in range(b)}, Ch, b)
    rhs = {h: R.add(R.add(T1[h], T2[h]), R.sub(Ah[h], Ph[h])) for h in range(b)}
    tot['ii'] += sum(rhs[h] != Qh[h] for h in range(b))
    tot['iii'] += sum(any(Qh[h]) for h in range(b) if h not in S2)
    # (v) numeric bound
    WP = sum(abs(R.ev(Ph[h])) for h in range(b)); WC = sum(abs(R.ev(Ch[h])) for h in range(b))
    eps = max(abs(R.ev(R.sub(Ah[h], Ph[h]))) for h in range(b))
    delta = max(abs(R.ev(R.sub(R.sub(Ch[h], Ph[h]), theta if h == 0 else R.zero()))) for h in S3)
    for h in range(b):
        lhs = abs(R.ev(Qh[h])); bound = delta * WP + eps * WC + eps
        tot['v'] += lhs > bound + 1e-9
        tot['min_margin'] = min(tot['min_margin'], bound - lhs)
    tot['cases'] += 1

# (vi) chain identity with an additive lift: S inside (-b/6, b/6), z_h = representative of h
ch = dict(cases=0, fail=0)
for case in range(15):
    b = rng.choice([13, 19])
    R = Ring(b)
    w = b // 6
    S = {0} | {s for s in range(1, w + 1) if rng.random() < .6}
    S |= {(-s) % b for s in S}
    rep = lambda h: h if h <= b // 2 else h - b
    Uh = {h: (R.red([Fr(rng.randrange(-5, 6), rng.randrange(1, 6)) for _ in range(rng.randrange(1, b))])
              if h in S else R.zero()) for h in range(b)}
    Dh = {h: R.scal(Fr(rep(h)), Uh[h]) for h in range(b)}
    U2 = conv(R, Uh, Uh, b); U3 = conv(R, U2, Uh, b)
    DU = conv(R, Dh, Uh, b); DU2 = conv(R, Dh, U2, b)
    for h0 in S:
        lhs = R.scal(Fr(rep(h0)), R.sub(R.scal(Fr(3), U2[h0]), R.scal(Fr(2), U3[h0])))
        rhs = R.scal(Fr(6), R.sub(DU[h0], DU2[h0]))
        ch['fail'] += lhs != rhs
        ch['cases'] += 1
print("projection:", tot)
print("chain:", ch)
