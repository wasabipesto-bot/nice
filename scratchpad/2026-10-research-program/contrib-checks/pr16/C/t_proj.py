#!/usr/bin/env python3
# Referee C, pr16. Tests of the projection step (13)-(14) and of the chain identity of section 6 on small cyclic
# groups, written from my own statement of the lemma (C/WORK.md), before using the text's proof.
#
# Part A (exact, in a prime field F_p with p = 1 mod N so that Z/N has all its characters in F_p):
#   for arbitrary A, C on Z/N with A*C = A pointwise, arbitrary symmetric S containing 0, arbitrary theta:
#   P = sum_{h in S} A^(h) e_h, Q = P^2 - (1-theta) P.
#   (A1) Q = P(P+theta-C) + (P-A)C + (A-P) pointwise;
#   (A2) Q^(h) = 0 outside 2S;
#   (A3) for h in 2S: Q^(h) = sum_{u in S} P^(u) (P+theta-C)^(h-u)  [every h-u in 3S]
#                            + sum_{u not in S} (P-A)^(u) C^(h-u) + (A-P)^(h).
#   Negative control: with A not inside C, (A1) fails.
# Part B (floating point, tolerance 1e-9): with eta1 = max_{u not in S}|A^(u)|, eta2 = max_{h in 3S}|(C-P-theta)^(h)|,
#   max_h |Q^(h)| <= eta2*W(P) + eta1*W(C) + eta1;   and in the text's configuration (C = A+B+E disjoint indicators,
#   theta = B^(0), S = {|A^| >= eta}) eta2 <= eta + max_{3S, h != 0}|B^(h)| + max|E^|.
# Part C (exact, Gaussian rationals): frequencies h = t*g (|t| <= T0) of Z/N with lifts z = t/r (g = -1/r mod N),
#   U = sum u_h e_h arbitrary; if 4*T0 < N then  z_{h0} L(3U^2 - 2U^3) = 6 L(D(U - U^2))  at every h0 in S;
#   negative control with wrap-around (4*T0 >= N): the identity fails.
# Part D (exact): additivity of lifts. Random lifts p/r of bounded height; whenever i+j+k = h mod N among the
#   chosen modes and 4*R^4*zmax < N, z_i+z_j+z_k = z_h; a counterexample is exhibited when the bound is violated.
import random, cmath, math
from fractions import Fraction as Fr
from itertools import product

random.seed(1612)

def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True

def field_for(N):
    p = N + 1
    while not is_prime(p):
        p += N
    # element of exact order N
    for a in range(2, p):
        w = pow(a, (p - 1) // N, p)
        if all(pow(w, N // q, p) != 1 for q in range(2, N + 1) if N % q == 0 and is_prime(q)):
            return p, w
    raise RuntimeError

def sumset(S, T, N):
    return {(a + c) % N for a in S for c in T}

# ---------------- Part A
nA = 0
for trial in range(300):
    N = random.choice([5, 7, 8, 12, 15, 16, 30, 31, 36])
    p, w = field_for(N)
    inv = lambda x: pow(x, p - 2, p)
    def ft(f):
        return [inv(N) * sum(f[d] * pow(w, h * d, p) for d in range(N)) % p for h in range(N)]
    def ift(F):
        return [sum(F[h] * pow(w, (-h * d) % N, p) for h in range(N)) % p for d in range(N)]
    Cset = {d for d in range(N) if random.random() < 0.6}
    Aset = {d for d in Cset if random.random() < 0.5}
    general = trial % 3 == 0   # also non-indicator functions with A*C = A
    if general:
        C = [1 if d in Cset else random.randrange(p) if d not in Aset and random.random() < 0.3 else 0 for d in range(N)]
        C = [1 if d in Aset else C[d] for d in range(N)]
        A = [random.randrange(p) if d in Aset else 0 for d in range(N)]
    else:
        C = [1 if d in Cset else 0 for d in range(N)]
        A = [1 if d in Aset else 0 for d in range(N)]
    assert all(A[d] * C[d] % p == A[d] for d in range(N))
    S = {0}
    for h in range(1, N):
        if random.random() < 0.3:
            S |= {h, (-h) % N}
    theta = random.randrange(p)
    Ah, Ch = ft(A), ft(C)
    Ph = [Ah[h] if h in S else 0 for h in range(N)]
    P = ift(Ph)
    assert ft(P) == Ph
    Q = [(P[d] * P[d] - (1 - theta) * P[d]) % p for d in range(N)]
    R = [(P[d] * (P[d] + theta - C[d]) + (P[d] - A[d]) * C[d] + (A[d] - P[d])) % p for d in range(N)]
    assert Q == R                                                    # (A1)
    Qh = ft(Q)
    S2, S3 = sumset(S, S, N), sumset(sumset(S, S, N), S, N)
    assert all(Qh[h] == 0 for h in range(N) if h not in S2)          # (A2)
    Gh = [(Ph[h] + (theta if h == 0 else 0) - Ch[h]) % p for h in range(N)]   # (P+theta-C)^
    for h in S2:                                                     # (A3)
        t1 = 0
        for u in S:
            assert (h - u) % N in S3
            t1 += Ph[u] * Gh[(h - u) % N]
        t2 = sum((Ph[u] - Ah[u]) * Ch[(h - u) % N] for u in range(N) if u not in S)
        assert (t1 + t2 + Ah[h] - Ph[h]) % p == Qh[h]
    nA += 1
# negative control
N = 12
p, w = field_for(N)
A = [1 if d in (0, 1, 2, 3) else 0 for d in range(N)]
C = [1 if d in (2, 3, 4, 5, 6) else 0 for d in range(N)]
inv = lambda x: pow(x, p - 2, p)
Ah = [inv(N) * sum(A[d] * pow(w, h * d, p) for d in range(N)) % p for h in range(N)]
S = {0, 1, N - 1}
P = [sum(Ah[h] * pow(w, (-h * d) % N, p) for h in S) % p for d in range(N)]
theta = 5
Q = [(P[d] * P[d] - (1 - theta) * P[d]) % p for d in range(N)]
R = [(P[d] * (P[d] + theta - C[d]) + (P[d] - A[d]) * C[d] + (A[d] - P[d])) % p for d in range(N)]
assert Q != R and all((Q[d] - R[d]) % p == (A[d] * C[d] - A[d]) % p for d in range(N))
print("Part A: %d random cases exact in F_p, all three identities hold; control with A not inside C: Q - RHS = AC - A != 0" % nA)

# ---------------- Part B
def cft(f, N):
    return [sum(f[d] * cmath.exp(2j * math.pi * h * d / N) for d in range(N)) / N for h in range(N)]
def cift(F, N):
    return [sum(F[h] * cmath.exp(-2j * math.pi * h * d / N) for h in range(N)) for d in range(N)]
nB, worst, worst2 = 0, 0.0, 0.0
for trial in range(400):
    N = random.choice([16, 30, 31, 45, 64])
    lab = [random.choice("AABBEL") for _ in range(N)]     # disjoint A, B, E, linear part
    A = [1.0 if c == "A" else 0.0 for c in lab]
    B = [1.0 if c == "B" else 0.0 for c in lab]
    E = [1.0 if c == "E" else 0.0 for c in lab]
    C = [A[d] + B[d] + E[d] for d in range(N)]
    Ah, Bh, Eh, Ch = cft(A, N), cft(B, N), cft(E, N), cft(C, N)
    eta = random.choice([0.0213, 0.0537, 0.1019, 0.1973])
    # |A^(h)| = |A^(-h)| exactly; evaluate both at the smaller representative so that rounding cannot split a pair
    S = {h for h in range(N) if abs(Ah[min(h, (-h) % N)]) >= eta}
    if 0 not in S:
        continue
    assert all((-h) % N in S for h in S)
    theta = Bh[0].real
    Ph = [Ah[h] if h in S else 0 for h in range(N)]
    P = cift(Ph, N)
    Q = [P[d] * P[d] - (1 - theta) * P[d] for d in range(N)]
    Qh = cft(Q, N)
    S2, S3 = sumset(S, S, N), sumset(sumset(S, S, N), S, N)
    eta1 = max([abs(Ah[u]) for u in range(N) if u not in S] + [0.0])
    Gh = [Ch[h] - Ph[h] - (theta if h == 0 else 0) for h in range(N)]
    eta2 = max(abs(Gh[h]) for h in S3)
    WP, WC = sum(abs(x) for x in Ph), sum(abs(x) for x in Ch)
    bound = eta2 * WP + eta1 * WC + eta1
    mq = max(abs(x) for x in Qh)
    assert mq <= bound + 1e-9
    assert all(abs(Qh[h]) < 1e-9 for h in range(N) if h not in S2)
    assert eta1 < eta
    e2b = eta + max([abs(Bh[h]) for h in S3 if h != 0] + [0.0]) + max(abs(x) for x in Eh)
    assert eta2 <= e2b + 1e-9
    # W(P) <= 2 W(C) needs |A^ - C^| <= eta/2 on S minus 0; record how often the premise holds and check then
    if all(abs(Ah[h] - Ch[h]) <= eta / 2 for h in S if h != 0):
        assert WP <= 2 * WC + 1e-9
    if bound > 0:
        worst = max(worst, mq / bound)
    nB += 1
print("Part B: %d float cases, max_h|Q^(h)| <= eta2 W(P) + eta1 W(C) + eta1 in all; largest ratio %.3f" % (nB, worst))

# ---------------- Part C
class GQ:  # Gaussian rationals
    __slots__ = ("a", "b")
    def __init__(s, a, b=0):
        s.a, s.b = Fr(a), Fr(b)
    def __add__(s, o): return GQ(s.a + o.a, s.b + o.b)
    def __sub__(s, o): return GQ(s.a - o.a, s.b - o.b)
    def __mul__(s, o): return GQ(s.a * o.a - s.b * o.b, s.a * o.b + s.b * o.a)
    def sc(s, q): return GQ(s.a * q, s.b * q)
    def __eq__(s, o): return s.a == o.a and s.b == o.b

def conv(F, Gm, N):
    out = {}
    for h1, x in F.items():
        for h2, y in Gm.items():
            h = (h1 + h2) % N
            out[h] = out.get(h, GQ(0)) + x * y
    return out

def chain_case(N, T0, r):
    g = (-pow(r, -1, N)) % N
    S = {}
    for t in range(-T0, T0 + 1):
        S[(t * g) % N] = Fr(t, r)
    if len(S) != 2 * T0 + 1:
        return None
    for h, z in S.items():   # they are lifts: r_h h = -p_h mod N
        assert (z.denominator * h + z.numerator) % N == 0
    U = {h: GQ(random.randint(-5, 5), random.randint(-5, 5)) for h in S}
    D = {h: U[h].sc(S[h]) for h in S}
    U2 = conv(U, U, N)
    U3 = conv(U2, U, N)
    DU = conv(D, U, N)
    DU2 = conv(D, U2, N)
    ok = True
    for h0 in S:
        z0 = S[h0]
        lhs = (U2.get(h0, GQ(0)).sc(3) - U3.get(h0, GQ(0)).sc(2)).sc(z0)
        rhs = (DU.get(h0, GQ(0)) - DU2.get(h0, GQ(0))).sc(6)
        ok = ok and lhs == rhs
    return ok

good = bad = 0
for trial in range(120):
    N = random.choice([29, 31, 37, 41, 53, 60, 64, 77])
    T0 = random.randint(1, 5)
    r = random.choice([x for x in range(1, 12) if math.gcd(x, N) == 1])
    res = chain_case(N, T0, r)
    if res is None:
        continue
    if 4 * T0 < N:
        assert res, (N, T0, r)
        good += 1
ctrl = 0
for trial in range(40):
    N = random.choice([7, 9, 11, 13])
    T0 = (N - 1) // 2 if N <= 11 else 4
    res = chain_case(N, T0, 1)
    if res is False:
        ctrl += 1
print("Part C: chain identity exact in %d cases with 4*T0 < N; negative control (wrap-around) fails in %d of 40" % (good, ctrl))
assert ctrl > 0

# ---------------- Part D
def lifts_case(N, R, Pmax, count):
    modes = {}
    for _ in range(count):
        r = random.randint(1, R)
        if math.gcd(r, N) != 1:
            continue
        pnum = random.randint(-Pmax, Pmax)
        z = Fr(pnum, r)
        h = (-z.numerator * pow(z.denominator, -1, N)) % N
        if h in modes and modes[h] != z:
            return "nonunique"
        modes[h] = z
    modes[0] = Fr(0)
    hs = list(modes)
    for i in hs:
        for j in hs:
            for k in hs:
                h = (i + j + k) % N
                if h in modes and modes[i] + modes[j] + modes[k] != modes[h]:
                    return "nonadditive"
    return "ok"
okD = 0
for trial in range(60):
    R, Pmax = random.randint(1, 4), random.randint(1, 6)
    zmax = Pmax
    N = 4 * R ** 4 * zmax + random.randint(1, 50)
    while not is_prime(N):
        N += 1
    res = lifts_case(N, R, Pmax, 12)
    assert res == "ok", (N, R, Pmax, res)
    okD += 1
viol = sum(1 for _ in range(200) if lifts_case(23, 4, 6, 12) != "ok")
print("Part D: additivity/uniqueness of lifts exact in %d cases under 4R^4 zmax < N; violated-bound control: %d of 200 fail" % (okD, viol))
assert viol > 0
print("ALL ASSERTIONS PASSED")
