#!/usr/bin/env python3
"""Referee B, PR 326: exact grid sums, exact integrals, cutoff, mixtures, mutants.

Written from the definitions (C4.81 quadrature over nodes {0..q-1}^2 divided by q^2; box(L+1) = [-L,L]^2;
character k z = e(k1 z1 + k2 z2)), not from any contributed script.

Exactness: a value sum_j c_j zeta_m^j (c_j rational) is held as a coefficient vector mod x^m - 1 and is
zero as a complex number iff its remainder modulo the cyclotomic polynomial Phi_m is zero (Phi_m is
irreducible over Q). Gaussian-rational coefficients use m = lcm(q, 4) and i = zeta_m^(m/4).
Integrals: exact antiderivative of e(kx) on [0,1): (e(k) - e(0))/(2 pi i k) for k != 0, the numerator
evaluated in the same exact arithmetic; 1 for k = 0.
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd

QMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12     # largest grid order for direct 2-D mode sums
KMAX = QMAX + 1                                            # modes k in [-KMAX, KMAX]^2
LMIX = int(sys.argv[2]) if len(sys.argv) > 2 else 5        # largest degree for mixtures
assert QMAX <= 30 and LMIX <= 10, "size limit"

_phi = {}
def phi(n):
    """Integer coefficients (low degree first) of the n-th cyclotomic polynomial."""
    if n in _phi:
        return _phi[n]
    num = [-1] + [0] * (n - 1) + [1]                       # x^n - 1
    for d in range(1, n):
        if n % d == 0:
            num = polydiv_exact(num, phi(d))
    _phi[n] = num
    return num

def polydiv_exact(a, b):
    a = a[:]; out = [0] * (len(a) - len(b) + 1)
    for s in range(len(a) - len(b), -1, -1):
        c = a[s + len(b) - 1] // b[-1]
        out[s] = c
        for t, bt in enumerate(b):
            a[s + t] -= c * bt
    assert all(x == 0 for x in a)
    return out

def reduce_mod_phi(vec, m):
    """Remainder of sum vec[j] x^j modulo Phi_m (monic); vec of Fractions or ints."""
    p = phi(m); dp = len(p) - 1
    a = list(vec)
    for s in range(len(a) - 1, dp - 1, -1):
        c = a[s]
        if c:
            for t in range(dp + 1):
                a[s - dp + t] -= c * p[t]
    return a[:dp]

def is_zero(vec, m):
    return all(x == 0 for x in reduce_mod_phi(vec, m))

def lcm(a, b):
    return a * b // gcd(a, b)

# ---------- 1. one mode: 1-D and 2-D grid sums, exact ----------
def grid_sum_2d(q, k1, k2):
    """sum over j in {0..q-1}^2 of zeta_q^(k1 j1 + k2 j2), as exact value: returns 'q2', '0', or other."""
    vec = [0] * q
    for j1 in range(q):
        for j2 in range(q):
            vec[(k1 * j1 + k2 * j2) % q] += 1
    r = reduce_mod_phi(vec, q) if q > 1 else vec           # Phi_1 = x - 1: the value is sum of vec
    if q == 1:
        return vec[0]
    # value is r (a polynomial of degree < phi(q)); it is the integer q^2 iff r == [q^2, 0, ...]
    if all(x == 0 for x in r):
        return 0
    if r[0] == q * q and all(x == 0 for x in r[1:]):
        return q * q
    return ('other', r)

def integral_mode_1d(k):
    """exact integral of e(kx) over [0,1) (also [0,1]): returns 1 or 0, via the antiderivative."""
    if k == 0:
        return 1
    # numerator e(k*1) - e(k*0) with k an integer: zeta_1^k - 1 evaluated exactly in Z[x]/Phi_1
    num = [0]; num[(k * 1) % 1] += 1; num[0] -= 1
    return 0 if all(x == 0 for x in num) else ('nonzero', num)

def integral_mode_frac(r):
    """numerator e(r) - 1 for a rational frequency r, exactly: zero iff r is an integer."""
    m = r.denominator
    vec = [0] * m
    vec[(r.numerator) % m] += 1; vec[0] -= 1
    return is_zero(vec, m) if m > 1 else True

out = []
def say(s):
    out.append(s); print(s, flush=True)

say(f"range: q = 1..{QMAX}, modes k in [-{KMAX},{KMAX}]^2, mixtures L = 0..{LMIX}")
bad = 0; count = 0
grid_mean = {}
for q in range(1, QMAX + 1):
    for k1 in range(-KMAX, KMAX + 1):
        for k2 in range(-KMAX, KMAX + 1):
            s = grid_sum_2d(q, k1, k2)
            count += 1
            pred = q * q if (k1 % q == 0 and k2 % q == 0) else 0
            if s != pred:
                bad += 1; say(f"MISMATCH q={q} k=({k1},{k2}) got {s} predicted {pred}")
            grid_mean[(q, k1, k2)] = Fr(s, q * q) if isinstance(s, int) else None
say(f"[1] 2-D grid sums: {count} (q,k) computed exactly; equal to q^2*[q|k1 and q|k2] in all but {bad}")

bad = 0
for k1 in range(-KMAX, KMAX + 1):
    for k2 in range(-KMAX, KMAX + 1):
        v = integral_mode_1d(k1) * integral_mode_1d(k2) if all(isinstance(integral_mode_1d(x), int) for x in (k1, k2)) else None
        if v != (1 if (k1, k2) == (0, 0) else 0):
            bad += 1
say(f"[2] integrals of modes over [0,1)^2 (Fubini, antiderivative): = [k=(0,0)] for all {(2*KMAX+1)**2} modes, exceptions {bad}")

# ---------- 3. cutoff for every L ----------
cut_ok = True
for L in range(0, QMAX):
    exact_q = []
    for q in range(1, QMAX + 1):
        ok = all(grid_mean[(q, k1, k2)] == (1 if (k1, k2) == (0, 0) else 0)
                 for k1 in range(-L, L + 1) for k2 in range(-L, L + 1))
        if ok:
            exact_q.append(q)
    expect = list(range(L + 1, QMAX + 1))
    if exact_q != expect:
        cut_ok = False; say(f"cutoff differs at L={L}: {exact_q}")
    # witnesses below the cutoff
    for q in range(1, L + 1):
        wit = [(k1, k2) for k1 in range(-L, L + 1) for k2 in range(-L, L + 1)
               if (k1, k2) != (0, 0) and grid_mean[(q, k1, k2)] != 0]
        assert (q, 0) in wit and (-q, 0) in wit and (q, q) in wit and (0, q) in wit
say(f"[3] cutoff: for every L = 0..{QMAX-1} the q in 1..{QMAX} exact for every mode of [-L,L]^2 are exactly q > L: {cut_ok};"
    f" below the cutoff (q, 0), (-q, 0), (0, q), (q, q) are all witnesses (grid mean 1, integral 0)")
say(f"    L = 0: all q >= 1 exact: {all(grid_mean[(q,0,0)] == 1 for q in range(1, QMAX+1))}; q = 1 exact only for L = 0")
# one zero coordinate / negative coordinates, explicitly
ex = [(q, k) for q in range(2, QMAX + 1) for k in range(-q + 1, q) if k != 0 and
      (grid_mean[(q, k, 0)] != 0 or grid_mean[(q, 0, k)] != 0 or grid_mean[(q, -k, 0)] != 0)]
say(f"    modes (k,0),(0,k),(-k,0) with 0<|k|<q have grid mean 0: exceptions {len(ex)}")

# ---------- 4. mixtures with Gaussian-rational coefficients, exact ----------
rng = random.Random(326)
def rand_gauss():
    return (Fr(rng.randint(-9, 9), rng.randint(1, 7)), Fr(rng.randint(-9, 9), rng.randint(1, 7)))

def quad_minus_int(q, L, a, nodes=None, denom=None, integral=None):
    """exact test of quadrature_q(poly L a) - integral == 0, with a dict k -> (re, im)."""
    m = lcm(q, 4); sh = m // q; iexp = m // 4
    vec = [Fr(0)] * m
    nodes = nodes if nodes is not None else [(j1, j2) for j1 in range(q) for j2 in range(q)]
    denom = denom if denom is not None else q * q
    for (j1, j2) in nodes:
        for (k1, k2), (u, v) in a.items():
            e = (sh * (k1 * j1 + k2 * j2)) % m
            vec[e] += u / denom
            vec[(e + iexp) % m] += v / denom
    u0, v0 = integral if integral is not None else a.get((0, 0), (Fr(0), Fr(0)))
    vec[0] -= u0; vec[iexp] -= v0
    return is_zero(vec, m)

mix_total = 0; mix_bad = 0; below_found = 0; below_total = 0; accidental = 0
for L in range(0, LMIX + 1):
    for q in range(1, min(QMAX, 2 * L + 3) + 1):
        for trial in range(3):
            a = {(k1, k2): rand_gauss() for k1 in range(-L, L + 1) for k2 in range(-L, L + 1)}
            eq = quad_minus_int(q, L, a)
            mix_total += 1
            if q > L and not eq:
                mix_bad += 1; say(f"mixture fails above cutoff L={L} q={q}")
            if q <= L:
                below_total += 1
                if not eq:
                    below_found += 1
        if q <= L:
            # a family below the cutoff where the equality holds by accident: kill every alias
            a = {(k1, k2): rand_gauss() for k1 in range(-L, L + 1) for k2 in range(-L, L + 1)
                 if (k1, k2) == (0, 0) or k1 % q or k2 % q}
            if quad_minus_int(q, L, a):
                accidental += 1
say(f"[4] mixtures (Gaussian-rational coefficients, all of [-L,L]^2 filled): {mix_total} exact tests; above the cutoff all equal"
    f" (failures {mix_bad}); below the cutoff unequal in {below_found} of {below_total};"
    f" with the aliased coefficients set to zero the equality holds below the cutoff in {accidental} of"
    f" {sum(1 for L in range(LMIX+1) for q in range(1, min(QMAX,2*L+3)+1) if q <= L)} cases"
    f" (one g can agree below the cutoff: the class statement needs 'for every a')")

# ---------- 5. mutants ----------
say("[5] mutants")
# M1: q = L in sharp
m1 = [L for L in range(1, LMIX + 1) if not quad_minus_int(L, L, {(L, 0): (Fr(1), Fr(0))})]
say(f"  M1 'L <= q' in place of 'L < q': at q = L the mode (L,0) has grid mean 1, integral 0, for L in {m1}: FAILS (as it must)")
# M2: closed square for the integral
m2 = all(integral_mode_1d(k) in (0, 1) for k in range(-KMAX, KMAX + 1))
say("  M2 closed square [0,1]^2 for the integral: the antiderivative and the value are unchanged (boundary null):"
    " CANNOT FAIL (room: the statements would hold on the closed square)")
# M2b: closed grid (nodes 0..q inclusive, divided by (q+1)^2)
m2b = []
for q in range(1, 9):
    nodes = [(j1, j2) for j1 in range(q + 1) for j2 in range(q + 1)]
    if not quad_minus_int(q, 1, {(1, 0): (Fr(1), Fr(0))}, nodes=nodes, denom=(q + 1) ** 2):
        m2b.append(q)
say(f"  M2b closed grid (nodes j/q, j = 0..q, mean over (q+1)^2): mode (1,0) unequal at q in {m2b}: FAILS")
# M3: divide by q
m3 = [q for q in range(1, QMAX + 1) if not quad_minus_int(q, 0, {(0, 0): (Fr(1), Fr(0))}, denom=q)]
say(f"  M3 division by q in place of q^2: the constant 1 unequal at q in {m3[:6]}...{m3[-1:]} (all q >= 2); q = 1 coincides (room at q = 1): FAILS")
# M4: mode (q,q)
m4 = all(grid_mean[(q, q, q)] == 1 for q in range(1, QMAX + 1))
say(f"  M4 frequency (q,q): grid mean 1 and integral 0 for every q >= 1: {m4}; it lies in box(L+1) iff q <= L,"
    " the same condition as (q,0): an equally valid witness for the 'only if' direction and for an 'aliases' statement:"
    " CANNOT FAIL (room)")
# M5: torusMean of a function whose grid means do not converge
def odd_den(x):
    return 1 if x.denominator % 2 == 1 else 0
seq = [sum(odd_den(Fr(j, q)) for j in range(q)) * q for q in range(1, 65)]   # 2-D: f(x,y) = g(x); sum over q^2 nodes
means = [Fr(s, q * q) for s, q in zip(seq, range(1, 65))]
say("  M5 f(x,y) = [x rational with odd reduced denominator]: grid means at q = 1..16: "
    + ", ".join(str(x) for x in means[:16]) + f"; at q = 63, 64: {means[62]}, {means[63]}")
say("     (q odd: 1; q = 2^k: 1/q): no limit, so torusMean f is limUnder of a divergent sequence, an unspecified"
    " complex number (Classical.epsilon); the Lebesgue integral is 0 (countable set). And f = [x rational]: every"
    " grid mean is 1, limit 1, integral 0. identification is stated for poly L a only: nothing follows for such f.")
# M6: 'exists a' in place of 'for every a'
m6 = [(L, q) for L in range(1, 5) for q in range(1, L + 1) if quad_minus_int(q, L, {})]
say(f"  M6 'exists a' in place of 'for every a': a = 0 gives equality at every q, so the iff fails at the {len(m6)} pairs"
    " (L,q), 1 <= q <= L <= 4: FAILS")
# M7: grid_sum without p in box(L+1)
m7 = [q for q in range(1, QMAX + 1) if grid_mean[(q, q, 0)] == 1]
say(f"  M7 grid_sum without p in box(L+1): p = (q,0), L = q-1 < q, grid sum q^2 not 0 for q in 1..{QMAX}: {len(m7) == QMAX}: FAILS")
# M8: sharp without 0 < q
say("  M8 sharp without 0 < q: at q = 0 quadrature 0 g = 0 (empty sum / 0), so 'for every a, 0 = a(0,0)' is false"
    " (a = 1 at (0,0)), and L < 0 is false: the iff still holds: CANNOT FAIL (room: the hypothesis 0 < q is not needed)")
# M9: non-integer frequency (period mismatch)
say(f"  M9 non-integer frequency 1/2: numerator e(1/2) - 1 zero? {integral_mode_frac(Fr(1,2))}; frequency 3: {integral_mode_frac(Fr(3))}"
    " (the integral of e(x/2) over [0,1) is 2i/pi, not 0): the integrality of k is used")

with open("gridcheck.out", "w") as fh:
    fh.write("\n".join(out) + "\n")
