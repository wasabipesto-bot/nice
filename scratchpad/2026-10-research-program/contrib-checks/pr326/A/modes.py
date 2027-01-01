"""Referee A, PR 326: exact checks (integers and fractions only, no floating point).

1. Grid mean of a mode e(k.z) on the q x q lower-left grid {(u/q, v/q): 0 <= u, v < q}:
   the node sum is S = sum_{u,v} zeta^(k1 u + k2 v), zeta = e(1/q). Represent S exactly by the
   integer count vector c[r] = #{(u,v): k1 u + k2 v = r mod q}; S = sum_r c[r] zeta^r, and
   S = V exactly iff sum_r c[r] x^r - V is divisible by Phi_q(x) in Z[x].  We test V = q^2 and V = 0
   and require exactly one to hold, and that V = q^2 iff q | k1 and q | k2.
2. Cutoff: for each L, q, "grid mean = [k = 0] for every k in [-L, L]^2" iff q > L.
   Mixtures: Gaussian-integer coefficients a_k on the box; the reduced polynomial of the grid sum
   compared with q^2 a_0 exactly.
3. Mutants: q = L; (q, q); division by q; closed grid (u, v in 0..q); a function whose grid means do
   not converge, and one whose grid means converge to a value that is not its integral.
4. Weighting convention of (4): Pr(J) = #J/#I versus 1/M and |J|/|I| on small exact samples.
"""
import resource
import sys
from fractions import Fraction
from math import ceil, floor

resource.setrlimit(resource.RLIMIT_AS, (800 * 2**20, 800 * 2**20))  # size limit
QMAX, KMAX, LMAX = 10, 10, 8
assert QMAX <= 12 and KMAX <= 12


def pmul(a, b):
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                r[i + j] += x * y
    return r


def pdivexact(a, b):
    """a / b in Z[x], b monic; returns quotient (asserts remainder zero)."""
    a = a[:]
    q = [0] * max(1, len(a) - len(b) + 1)
    for i in range(len(a) - len(b), -1, -1):
        c = a[i + len(b) - 1]
        q[i] = c
        for j, y in enumerate(b):
            a[i + j] -= c * y
    assert all(x == 0 for x in a), a
    return q


PHI = {}


def phi(n):
    if n not in PHI:
        num = [-1] + [0] * (n - 1) + [1]
        for d in range(1, n):
            if n % d == 0:
                num = pdivexact(num, phi(d))
        PHI[n] = num
    return PHI[n]


def rem(a, b):
    """remainder of a mod monic b (integer coefficients; a may have Gaussian-pair entries)."""
    a = a[:]
    n = len(b) - 1
    for i in range(len(a) - 1, n - 1, -1):
        c = a[i]
        if c != 0:
            for j, y in enumerate(b):
                a[i - n + j] -= c * y
    return a[:n] if n > 0 else []


def counts(q, k1, k2):
    c = [0] * q
    for u in range(q):
        for v in range(q):
            c[(k1 * u + k2 * v) % q] += 1
    return c


def equals(c, V, q):
    """is sum_r c[r] zeta_q^r == V exactly?"""
    d = c[:]
    d[0] -= V
    return all(x == 0 for x in rem(d, phi(q)))


out = []
# --- 1. single modes
bad = 0
alias_count = 0
total = 0
for q in range(1, QMAX + 1):
    for k1 in range(-KMAX, KMAX + 1):
        for k2 in range(-KMAX, KMAX + 1):
            c = counts(q, k1, k2)
            one = equals(c, q * q, q)
            zero = equals(c, 0, q)
            total += 1
            if one == zero or one != (k1 % q == 0 and k2 % q == 0):
                bad += 1
            if one and (k1, k2) != (0, 0):
                alias_count += 1
out.append(f"1. modes: {total} (q in 1..{QMAX}, |k1|,|k2| <= {KMAX}); grid mean exactly 1 or 0 in every case, "
           f"1 iff q|k1 and q|k2: mismatches {bad}; non-constant modes with grid mean 1: {alias_count}")
# one-zero-coordinate and negative examples, printed
for (q, k) in [(3, (3, 0)), (3, (0, -3)), (3, (-3, 6)), (4, (2, 0)), (4, (0, -1)), (5, (-4, 0)), (1, (7, -2))]:
    c = counts(q, *k)
    out.append(f"   q={q} k={k}: grid mean = {'1' if equals(c, q*q, q) else ('0' if equals(c, 0, q) else '?')}")

# --- 2. cutoff, single modes and mixtures
import random
random.seed(326)
cut_bad = 0
mix_bad = 0
lines = []
for L in range(0, LMAX + 1):
    ok_qs = []
    for q in range(1, QMAX + 1):
        box = [(x, y) for x in range(-L, L + 1) for y in range(-L, L + 1)]
        allexact = all(equals(counts(q, *k), q * q if k == (0, 0) else 0, q) for k in box)
        if allexact != (q > L):
            cut_bad += 1
        if allexact:
            ok_qs.append(q)
        # mixture: Gaussian integers a_k = (re, im); grid sum polynomial reduced mod Phi_q, compared with q^2 a_0
        for trial in range(3):
            a = {k: (random.randint(-9, 9), random.randint(-9, 9)) for k in box}
            re = [0] * q
            im = [0] * q
            for k, (ar, ai) in a.items():
                c = counts(q, *k)
                for r in range(q):
                    re[r] += ar * c[r]
                    im[r] += ai * c[r]
            re[0] -= q * q * a[(0, 0)][0]
            im[0] -= q * q * a[(0, 0)][1]
            eq = all(x == 0 for x in rem(re, phi(q))) and all(x == 0 for x in rem(im, phi(q)))
            # for q > L equality must hold for every draw; for q <= L the draw could only hold by accident
            if q > L and not eq:
                mix_bad += 1
            if q <= L and eq:
                mix_bad += 1  # would be an accidental coincidence; report it
    lines.append(f"   L={L}: q in 1..{QMAX} exact for every mode of the box exactly at q = {ok_qs}")
out.append(f"2. cutoff: mismatches with 'q > L' {cut_bad}; mixture mismatches {mix_bad} (3 Gaussian-integer draws per (L, q))")
out.extend(lines)

# --- 3. mutants
m = []
# q = L: mode (q, 0) is in the box, grid mean 1, integral 0
for L in range(1, LMAX + 1):
    q = L
    assert equals(counts(q, q, 0), q * q, q)
m.append("q = L: for L = 1..8 the mode (L, 0) is in the box and has grid mean 1 (integral 0): 'q >= L' would be FALSE")
# (q, q) mode
for q in range(1, QMAX + 1):
    assert equals(counts(q, q, q), q * q, q)
m.append("mode (q, q): grid mean 1 for q = 1..10; it lies in the box iff q <= L, so it is a second witness for q <= L, none for q > L")
# division by q
for q in range(2, QMAX + 1):
    assert Fraction(q * q, q) != 1
m.append("division by q: the constant 1 gets grid 'mean' q != 1 for q = 2..10: detected at every q >= 2 (q = 1 cannot detect it)")
# closed grid: nodes u, v in 0..q, (q+1)^2 points; mode (1, 0), q >= 1
cg = []
for q in range(1, 7):
    # sum_{u=0}^{q} zeta^u = 1 (the extra term u = q); times (q+1) for v; mean = (q+1)/(q+1)^2 = 1/(q+1)
    c = [0] * q
    for u in range(q + 1):
        for v in range(q + 1):
            c[u % q] += 1
    # grid sum equals (q+1) exactly when q >= 2 (for q = 1 it is (q+1)^2 = 4)
    V = (q + 1) if q >= 2 else 4
    assert equals(c, V, q)
    cg.append(f"q={q}: {Fraction(V, (q + 1) ** 2)}")
m.append("closed GRID (u, v in 0..q) for mode (1, 0), integral 0: mean " + ", ".join(cg) + " -> fails (the closed SQUARE for the integral changes nothing: boundary of measure zero)")
# non-convergent grid means: f(z) = 1 if the reduced denominator of z1 is even, else 0
def f_even(x):
    return 1 if Fraction(x).denominator % 2 == 0 else 0
seq = []
for q in list(range(1, 10)) + [16, 17, 32, 33, 64, 65]:
    s = sum(f_even(Fraction(u, q)) for u in range(q)) * q  # times q for v
    seq.append(f"{q}:{Fraction(s, q * q)}")
m.append("f = [reduced denominator of z1 even]: quadratures " + " ".join(seq) + " -> 0 at every odd q, (q-1)/q at q = 2^n: no limit; torusMean f is then Lean's unspecified limUnder value, nothing is proved about it")
def f_rat(x):
    return 1  # every grid node is rational
m.append("f = indicator of Q x Q: quadrature 1 at every q >= 1, so torusMean f = 1, while its integral over [0,1)^2 is 0 (countable set): the limit can exist and differ from the integral outside polynomials")
out.append("3. mutants")
out.extend("   " + x for x in m)

# --- 4. weighting convention of (4)
def window(xi, N, x, w):
    # integers j with x <= (j + xi)/N < x + w, i.e. ceil(N x - xi) <= j < ceil(N (x + w) - xi)
    return list(range(ceil(N * x - xi), ceil(N * (x + w) - xi)))

out.append("4. weights of (4): Pr(J) = #J/#I (Lean: weight = #window(start,w)/#window(1/2,1/4)); cell(t) = floor((t-1/2)/w)")
for (N, xi, M) in [(21, Fraction(1, 3), 3), (37, Fraction(7, 10), 3), (50, Fraction(0), 5), (Fraction(101, 3), Fraction(1, 2), 4)]:
    w = Fraction(1, 4 * M)
    I = window(xi, N, Fraction(1, 2), Fraction(1, 4))
    cnt = [len(window(xi, N, Fraction(1, 2) + s * w, w)) for s in range(M)]
    # selector agrees with the windows
    sel = [0] * M
    for j in I:
        t = (j + xi) / N
        s = floor((t - Fraction(1, 2)) / w)
        assert 0 <= s < M
        sel[s] += 1
    assert sel == cnt and sum(cnt) == len(I)
    # tests g_s = constant a_s (degree 0, |a_s| <= 1): observed = sum_s Pr(J_s) a_s exactly
    a = [Fraction((-1) ** s * (s + 1), M + 1) for s in range(M)]
    observed = sum(a[floor(((j + xi) / N - Fraction(1, 2)) / w)] for j in I) / len(I)
    tgt = sum(Fraction(cnt[s], len(I)) * a[s] for s in range(M))
    eqw = sum(Fraction(1, M) * a[s] for s in range(M))
    out.append(f"   N={N} xi={xi} M={M}: #I={len(I)} counts={cnt}; constant tests: observed={observed}, "
               f"sum Pr(J)a = {tgt} ({'equal' if observed == tgt else 'DIFFERENT'}), sum a/M = {eqw} "
               f"({'equal' if observed == eqw else 'different'})")

print("\n".join(out))
sys.exit(0 if (bad == 0 and cut_bad == 0 and mix_bad == 0) else 1)
