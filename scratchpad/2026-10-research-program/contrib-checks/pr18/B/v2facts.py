# Referee B, PR 18. List 2: every place where V2 needs "b large", with the smallest base at which it holds.
# Written from V2's text only. Exact arithmetic. Usage: python3 -I v2facts.py  (cwd = this directory)
import sys, time
sys.path.insert(0, sys.argv[1] if len(sys.argv) > 1 else ".")
from fractions import Fraction as Fr
from math import gcd, isqrt, comb
from itertools import combinations_with_replacement
from v2lib import *

T0 = time.time()
BMAX = 400


def tail_threshold(fails, lo, hi):
    """given the set of parameter values in [lo,hi] where a claim FAILS, the smallest value from which it holds
    up to hi (None if it fails at hi)."""
    if not fails:
        return lo
    m = max(fails)
    return None if m == hi else m + 1


def isprime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True


print("== L2: Lemma 2.5 / Def 2.6 (u) ==")
# (i) coset definition == law description, b in [3, 256]
bad = []
for b in range(3, 257):
    for kp in (1, 2):
        t1, d1 = u_by_cosets(b, kp)
        t2, d2 = u_by_law(b, kp)
        if [Fr(x, d1) for x in t1] != [Fr(x, d2) for x in t2]:
            bad.append((b, kp))
print("coset definition vs law of floor(bR'/U): mismatches for b in [3,256]:", bad)
# (ii) bound and symmetry, b in [3, BMAX]
U = {}
f_bound, f_sym, f_prime = [], [], []
worst = {}
for b in range(3, BMAX + 1):
    p = b - 1
    u1, u2, u = u_vec(b, "law")
    U[b] = (u1, u2, u)
    assert sum(u) == 1 and sum(u1) == 1 and sum(u2) == 1
    if p >= 2:
        bd = Fr(6, p * (p - 1))
        dev = max(abs(x - Fr(1, b)) for x in u)
        dev12 = max(max(abs(x - Fr(1, b)) for x in u1), max(abs(x - Fr(1, b)) for x in u2))
        worst[b] = dev / bd
        if dev12 > bd or dev > bd:
            f_bound.append(b)
    if any(u[c] != u[p - c] for c in range(b)) or any(u1[c] != u1[p - c] for c in range(b)) or any(u2[c] != u2[p - c] for c in range(b)):
        f_sym.append(b)
    if isprime(p) and p >= 5:
        ok = all(v[0] == Fr(1, p) and v[p] == Fr(1, p) and all(v[c] == Fr(p - 2, p * (p - 1)) for c in range(1, p)) for v in (u1, u2))
        if not ok:
            f_prime.append(b)
print("|u^{(k')}_c - 1/b| <= 6/(p(p-1)) fails at b in [3,%d]:" % BMAX, f_bound)
print("symmetry u_c = u_{p-c} fails at:", f_sym)
print("prime p>=5 closed form fails at:", f_prime)
print("max over b in [20,215] of max_c|u_c-1/b| / (6/(p(p-1))) =", float(max(worst[b] for b in range(20, 216))),
      "at b =", max(range(20, 216), key=lambda b: worst[b]))

print("\n== L8/L9: Lemma 5.1 (offsets) ==")
OFF = {}
fa = {k: [] for k in ("sig_lo", "sig_hi", "z_lo", "z_hi", "z_odd", "w", "1-3z>=eps0", "z<0.3", "3z<=0.82", "eps0tail", "z-t1>=p*sigma")}
for p in range(1, BMAX):
    o = offsets(p)
    OFF[p] = o
    sigma, eps0, t0, z, rho, w = o
    if not Fr(12, 100) / (p + Fr(2, 10)) <= sigma: fa["sig_lo"].append(p)
    if p > 0 and not (5 * p > 2 and sigma <= Fr(12, 100) / (p - Fr(4, 10))): fa["sig_hi"].append(p)
    if not Fr(27, 100) - Fr(24, 1000) / p <= z: fa["z_lo"].append(p)
    if not z <= Fr(27, 100) + Fr(52, 1000) / p: fa["z_hi"].append(p)
    if p % 2 == 1 and not z >= Fr(27, 100): fa["z_odd"].append(p)
    if not max(w[1:]) <= Fr(67, 64 * p): fa["w"].append(p)
    if not 1 - 3 * z >= eps0: fa["1-3z>=eps0"].append(p)
    if not z < Fr(3, 10): fa["z<0.3"].append(p)
    if not 3 * z <= Fr(82, 100): fa["3z<=0.82"].append(p)
    if not eps0 * (4 ** p - 1) < sigma / 64: fa["eps0tail"].append(p)
    if not z - t0[1] >= p * sigma: fa["z-t1>=p*sigma"].append(p)
    assert sum(w[1:]) == 1
for k, v in fa.items():
    print("  %-16s fails at p in [1,%d]: %s -> holds for all p >= %s (checked to %d)" % (k, BMAX - 1, v[:12], tail_threshold(v, 1, BMAX - 1), BMAX - 1))

# (b) separation: all sums over multisets of <= 3 offsets are distinct integers in units of eps0
PSEP = int(sys.argv[2]) if len(sys.argv) > 2 else 45
sepfail = []
for p in range(1, PSEP + 1):
    q = p + 1
    E = 4 ** (q + 2)
    N1 = (5 * p) // 4
    T = [None] + [N1 * E + E // 4 + (j - 1) * E + 4 ** (j - 1) - 1 for j in range(1, q + 1)]
    sigma, eps0, t0, z, rho, w = OFF[p]
    assert all(t0[j] == T[j] * eps0 for j in range(1, q + 1))
    sums = [0]
    for r in (1, 2, 3):
        for S in combinations_with_replacement(range(1, q + 1), r):
            sums.append(sum(T[j] for j in S))
    assert len(sums) == comb(q + 3, 3)
    if len(set(sums)) != len(sums):
        sepfail.append(p)
    # order facts used by V2: 0 < x_1 < ... < x_q < 2 x_1 ; 3 x_q < V
    assert all(T[j] < T[j + 1] for j in range(1, q)) and T[q] < 2 * T[1]
print("  separation (sums of <=3 offsets pairwise >= eps0 apart; t_q<2t_1) fails at p in [1,%d]: %s" % (PSEP, sepfail))

print("\n== L1: V2's own interior condition IC(b), Definition 5.2 ==")
icfail = []
for b in range(20, BMAX + 1):
    p = b - 1
    u1, u2, u = U[b]
    M = v2_marginals(b, u, OFF[p])
    thr = Fr(1, 2 * (p - 1))
    assert sum(M["Abar"]) == 1 and sum(M["Astar"]) == 1 and sum(M["Aprime"]) == 1
    mins = min(M["Astar"])
    mini = min_inner_entry(M["Aprime"], M["w"], M["eps"], p)
    if mins < thr or mini < thr:
        icfail.append(b)
print("IC(b) of V2 fails for b in [20,%d] exactly at:" % BMAX, icfail, " (count %d)" % len(icfail))
print("=> smallest base from which V2's IC holds through %d: %s" % (BMAX, tail_threshold(icfail, 20, BMAX)))
V2LIST = [21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70]
print("equals V2's stated list of 19:", icfail == V2LIST)

print("\n== L4/L5: Lemma 2.7 (lattice) and Lemma 2.9 (collision digits) ==")
lat_fail, col_fail, bound_fail = [], [], []
for b in range(3, BMAX + 1):
    p, d = pd(b)
    if b < 6:
        lat_fail.append(b); col_fail.append(b); continue

    def dvec(c):
        v = {}
        def add(i, x):
            v[i] = v.get(i, 0) + x
        if c < p:
            add(c + 1, 1); add(c, -1); add(1, -1); add(0, 1)
        else:
            add(0, 2); add(p, -1); add(1, -1); add(b - 5, 1); add(b - 6, -1)
        return v
    D = [None] + [dvec(c) for c in range(1, p + 1)]
    ok = True
    for c in range(1, p + 1):
        v = D[c]
        if sum(v.values()) != 0 or sum(i * x for i, x in v.items()) % p != 0:
            ok = False
    # a basis of Lambda = {sum 0, first moment = 0 mod p}: f_c = e_c - e_0 - c(e_1 - e_0) (2<=c<=p), g = p(e_1 - e_0)
    basis = []
    LATFULL = b <= 100 or b in (128, 150, 180, 200, 215, 216, 256, 300, 400)   # O(p^2) per base: sampled above 100
    for c in (range(2, p + 1) if LATFULL else ()):
        v = [0] * b
        v[c] += 1; v[0] += -1 + c; v[1] += -c
        basis.append(v)
    g0 = [0] * b; g0[1] = p; g0[0] = -p
    basis.append(g0)
    okb = True
    for v in basis:
        mom = sum(c * x for c, x in enumerate(v))
        assert sum(v) == 0 and mom % p == 0
        ap = -(mom // p)
        vp = v[:]
        for i, x in D[p].items():
            vp[i] -= ap * x
        a = [0] * (p + 1)
        a[p] = ap
        s = 0
        for i in range(p - 1, 0, -1):
            s += vp[i + 1]
            a[i] = s
        rec = [0] * b
        for c in range(1, p + 1):
            if a[c]:
                for i, x in D[c].items():
                    rec[i] += a[c] * x
        if rec != v:
            ok = False
        if max(abs(x) for x in a[1:]) > (p + 1) * (p + 2) * max(abs(x) for x in v):
            okb = False
    if not ok: lat_fail.append(b)
    if not okb: bound_fail.append(b)
    # collision: X = L0^3, L0 = d^2 * [p^2 (d^2)^{-1}]_{b^2}
    inv = pow(d * d, -1, b * b)
    r = (p * p * inv) % (b * b)
    if r == 0: r = b * b
    L0 = d * d * r
    X = L0 ** 3

    def digs(n):
        out = []
        while n:
            n, r_ = divmod(n, b)
            out.append(r_)
        return out

    def cnt(n):
        v = [0] * b
        for x in digs(n): v[x] += 1
        return v
    cX = cnt(X); lX = len(digs(X))
    okc = (L0 % (b * b) == (p * p) % (b * b)) and (L0 % (d * d) == 0)
    if p % 2 == 1 and L0 != p * p: okc = False
    for c in range(1, p + 1):
        cc = cnt(X + c)
        if len(digs(X + c)) != lX: okc = False
        # Omega(0,K_al,+) - Omega(0,K_sep,+) = count(X+c) - count(X) - e_c + e_0  (padding: one more zero in K_al)
        diff = [cc[i] - cX[i] for i in range(b)]
        diff[c] -= 1; diff[0] += 1
        want = [0] * b
        for i, x in D[c].items(): want[i] += x
        if diff != want: okc = False
    if not okc: col_fail.append(b)
print("lattice lemma (d_c in Lambda, explicit decomposition reproduces a basis of Lambda) fails at b in [3,%d]: %s" % (BMAX, lat_fail))
print("coefficient bound |a_c| <= (p+1)(p+2)max|v| on the basis fails at:", bound_fail)
print("collision digits (count(X+c) - count(X) - e_c + e_0 = d_c for all c; same length) fail at:", col_fail)

print("\n== L6, L10, L11: polynomial inequalities ==")
f36a, f36b, f36c, f73, f75 = [], [], [], [], []
for p in range(2, BMAX):
    d = p if p % 2 else 2 * p
    if not 3 * (2 * p) ** 2 - Fr(2, d) * (p + 4 * p * p) > 0: f36a.append(p)
    if not -3 * 2 * 2 * p * (p + 1) + 2 < 0: f36b.append(p)
    if not (2 * p) ** 2 > Fr(2, d) * (p + 4 * p * p): f36c.append(p)
    if not 2 * p * p + 5 * p + 25 <= 3 * p * p: f73.append(p)
    if not 5 + 3 * p * p <= 4 * p * p: f75.append(p)
for nm, v in (("3.6 band0 offset0", f36a), ("3.6 band0 offset x_j", f36b), ("3.6 band1 offset0", f36c), ("7.3 2p^2+5p+25<=3p^2", f73), ("7.5 5+3p^2<=4p^2", f75)):
    print("  %-24s fails at p in [2,%d]: %s -> holds for p >= %s" % (nm, BMAX - 1, v, tail_threshold(v, 2, BMAX - 1)))

print("\n== L12: Lemma 8.1 (leading coefficients) ==")


def iroot_ceil(n, k):
    lo, hi = 0, 1
    while hi ** k < n: hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** k >= n: hi = mid
        else: lo = mid + 1
    return lo


def nd(n, b):
    c = 0
    while n:
        n //= b; c += 1
    return c
f81, f81len, f81proof = [], [], []
for b in range(2, BMAX + 1):
    p, d = pd(b)
    dd = d * d
    okall = True
    for j in (3, 4, 5, 6):
        s2 = iroot_ceil(b ** (2 * j + 1), 2)
        c1 = iroot_ceil(b ** (3 * j + 1), 3)
        c2 = iroot_ceil(b ** (3 * j + 2), 3)
        ends = [b ** j, c1, s2, c2, b ** (j + 1)]
        for lam in (2, 3, 4, 5):
            lo, hi = ends[lam - 2], ends[lam - 1]
            A = -(-lo // dd) * dd
            if not (A < hi):
                okall = False
            else:
                assert nd(A * A, b) + nd(A ** 3, b) == 5 * j + lam and b ** j <= A < b ** (j + 1)
            if j == 3 and hi - lo < dd + 1 and b not in f81len:
                f81len.append(b)
    if not okall: f81.append(b)
    # the written proof: b^(1/6) - 1 >= 0.64  <=>  b >= 1.64^6 ;  0.64 b^3 > 4 b^2 ; 4b^2 > d^2
    if not (Fr(b) >= Fr(164, 100) ** 6 and Fr(64, 100) * b > 4 and 4 * b * b > dd): f81proof.append(b)
print("statement (a multiple of d^2 in each I_lambda, j=3..6) fails at b in [2,%d]: %s -> holds for b >= %s" % (BMAX, f81, tail_threshold(f81, 2, BMAX)))
print("sufficient length test at j=3 (integer length of I_lambda >= d^2+1, hence real length >= d^2 for all j>=3) fails at:", f81len, "-> holds for b >=", tail_threshold(f81len, 2, BMAX))
print("the written proof's inequalities (b^(1/6)-1 >= 0.64, 0.64b > 4, 4b^2 > d^2) fail at:", f81proof[:3], "...", f81proof[-3:], "-> hold for b >=", tail_threshold(f81proof, 2, BMAX))

print("\n== L1': the by-hand proof of Proposition IC (p >= 215), its numeric claims on exact data, p in [215,%d] ==" % (BMAX - 1))
fh = []
for b in range(216, BMAX + 1):
    p = b - 1
    u1, u2, u = U[b]
    sigma, eps0, t0, z, rho, w = OFF[p]
    M = v2_marginals(b, u, OFF[p])
    Q = M["Q"]
    ok = (Fr(1906, 1000) / p <= Q <= Fr(209, 100) / p and M["Astar"][0] >= Fr(112, 100) / p and M["Astar"][1] >= Fr(99, 100) / (p - 1)
          and z <= Fr(2703, 10000) and z - Fr(3, 20) >= Fr(1198, 10000)
          and M["Aprime"][0] >= Fr(76, 10) / p and min(M["Aprime"][1:]) >= Fr(5725, 10000) / (p - 1))
    if not ok: fh.append(b)
print("fails at:", fh)
print("\nelapsed %.1f s" % (time.time() - T0))
