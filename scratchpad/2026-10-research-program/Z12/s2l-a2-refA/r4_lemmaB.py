"""r4_lemmaB.py -- Lemma B of S2L-A2 checked exactly (big integers) at every b = 2l in F2 (l an odd prime,
l != 3 mod 5) with b <= BMAX, and at every even b in [10, BMAX] with b != 1 mod 5 as a control.
For each b: J = {n >= 1 : len n^2 + len n^3 = b} found by exact integer roots and verified at both ends;
checks (i) J is one interval with L2, L3 constant, u1 - u0 in {1/6, 1/3}; (ii) L2 in {2L-1, 2L}, b^(L-1) <= n < b^L;
(iii) n_max <= 2|J| (Lemma B assumes b >= 729; reported for every b); (iv) |A_b| >= |J|/(b-1) - 1, with A_b counted
exactly over the admissible classes c mod b-1 (c^2(c+1) = 0 mod b-1); also |A_b| >= b^(L-2)/2 (the cited bound of A1),
|J| >= b^(L-1)/2, and for each admissible class (b-1)(M_c - 1) < |J| <= (b-1)(M_c + 1).
"""
import sys
BMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 400
def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
def iroot_ceil(N, k):
    """least integer n >= 0 with n^k >= N"""
    if N <= 0: return 0
    lo, hi = 0, 1
    while hi ** k < N: hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** k >= N: hi = mid
        else: lo = mid + 1
    return lo
def length(N, b):
    l, p = 0, 1
    while p <= N: p *= b; l += 1
    return l
def count_class(lo, hi, c, m):
    """# n in [lo, hi] with n = c mod m"""
    def upto(x):  # n in [0, x]
        return 0 if x < c else (x - c) // m + 1
    return upto(hi) - upto(lo - 1)
fails = 0
rows = []
for b in range(10, BMAX + 1, 2):
    inF2 = (b // 2) % 2 == 1 and isprime(b // 2) and (b // 2) % 5 != 3
    if b % 5 == 1: continue
    k, r = divmod(b - 2, 5)
    # u-interval for f(u) = 5k + r, r = 0..3: [k, k+1/3), [k+1/3, k+1/2), [k+1/2, k+2/3), [k+2/3, k+1)
    # in terms of n: n^6 in [b^(6k + s0), b^(6k + s1)) with (s0, s1) = (0,2), (2,3), (3,4), (4,6)
    s0, s1 = [(0, 2), (2, 3), (3, 4), (4, 6)][r]
    nmin = iroot_ceil(b ** (6 * k + s0), 6)
    nmax = iroot_ceil(b ** (6 * k + s1), 6) - 1
    ok_end = (length(nmin ** 2, b) + length(nmin ** 3, b) == b and length(nmax ** 2, b) + length(nmax ** 3, b) == b
              and length((nmin - 1) ** 2, b) + length((nmin - 1) ** 3, b) != b
              and length((nmax + 1) ** 2, b) + length((nmax + 1) ** 3, b) != b)
    L = (b + 3) // 5
    L2, L3 = length(nmin ** 2, b), length(nmin ** 3, b)
    ok_const = (L2 == length(nmax ** 2, b) and L3 == length(nmax ** 3, b))
    ok_ii = L2 in (2 * L - 1, 2 * L) and b ** (L - 1) <= nmin and nmax < b ** L
    Jn = nmax - nmin + 1
    ok_iii = nmax <= 2 * Jn
    m = b - 1
    adm = [c for c in range(m) if (c * c * (c + 1)) % m == 0]
    Ms = [count_class(nmin, nmax, c, m) for c in adm]
    A = sum(Ms)
    ok_iv = A * m >= Jn - m                      # |A_b| >= |J|/(b-1) - 1
    ok_cited = 2 * A >= b ** (L - 2)
    ok_J = 2 * Jn >= b ** (L - 1)
    ok_Mc = all((m * (Mc - 1) < Jn <= m * (Mc + 1)) for Mc in Ms)
    ratio = nmax / Jn
    allok = ok_end and ok_const and ok_ii and ok_iv and ok_cited and ok_J and ok_Mc
    if inF2 and not (allok and (ok_iii or b < 729)): fails += 1
    rows.append((b, inF2, r, L, L2, L3, len(adm), ratio, ok_end, ok_const, ok_ii, ok_iii, ok_iv, ok_cited, ok_J, ok_Mc))
print("b  inF2  case  L  L2  L3  #adm  n_max/|J|  ends  const  (ii)  (iii)  (iv)  |A|>=b^(L-2)/2  |J|>=b^(L-1)/2  M_c")
for row in rows:
    if row[1] or row[0] <= 60:
        print(" ".join(str(x) if not isinstance(x, float) else f"{x:.4f}" for x in row))
f2 = [r_ for r_ in rows if r_[1]]
print(f"F2 bases checked: {len(f2)} (10 <= b <= {BMAX}); max n_max/|J| over F2: {max(r_[7] for r_ in f2):.4f}; "
      f"max over all even controls: {max(r_[7] for r_ in rows):.4f}")
print(f"(iii) fails at F2 bases: {[r_[0] for r_ in f2 if not r_[11]]}  (Lemma B assumes b >= 729)")
print(f"case (u-interval) counts over F2: " + ", ".join(f"r={c}: {sum(1 for r_ in f2 if r_[2]==c)}" for c in range(4)))
print(f"TOTAL FAILS (F2, all items, (iii) only for b >= 729): {fails}")
