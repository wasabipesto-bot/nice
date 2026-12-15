# Referee C, PR 48: exact searches for b - 1 = 3^e. Standard library only.
# usage: python3 search.py full E1 E2      exhaustive over all (a, c, u), no reduction at all
#        python3 search.py low E1 E2       exhaustive, pruned only by the elementary low-end condition
#                                          (the low v digits of n^2 and n^3 depend on c, v only and must be distinct)
#        python3 search.py controls E1 E2  J(2m/3 +- 3) by b-adic long division
#        python3 search.py middle E        middle cube segments X7, X1 against big integers
import sys, random
from fractions import Fraction as Fr
from math import floor

def badic_digits(N, Q, b, K):
    """first K b-adic digits of N/Q (gcd(Q, b) = 1), by exact long division from the low end."""
    inv = pow(Q, -1, b)
    out = []
    for _ in range(K):
        d = (N * inv) % b
        out.append(d)
        N = (N - d * Q) // b
    return out

def J_low(c, m, L):
    """largest v <= L-1 with the low v digits of c^2/m^2 and -c^3/m^3 (b-adic) 2v distinct values,
    computed incrementally by long division (equivalently the low digits of n^2, n^3 for n = c*R_v)."""
    b = m + 1
    N2, Q2 = c * c, m * m
    N3, Q3 = -c**3, m**3
    i2, i3 = pow(Q2, -1, b), pow(Q3, -1, b)
    seen = set()
    v = 0
    while v < L - 1:
        d2 = (N2 * i2) % b; N2 = (N2 - d2 * Q2) // b
        d3 = (N3 * i3) % b; N3 = (N3 - d3 * Q3) // b
        if d2 in seen or d3 in seen or d2 == d3:
            break
        seen.add(d2); seen.add(d3)
        v += 1
    return v

def is_nice(n, b):
    seen = bytearray(b)
    cnt = 0
    for x in (n * n, n * n * n):
        while x:
            x, d = divmod(x, b)
            if seen[d]:
                return False
            seen[d] = 1
            cnt += 1
    return cnt == b

def ndig(x, pw):
    # number of base-b digits of x > 0, pw = list of powers b^0..b^K
    lo, hi = 0, len(pw) - 1
    while lo < hi:
        mid = (lo + hi) // 2
        if pw[mid] > x: hi = mid
        else: lo = mid + 1
    return lo

def search(e, mode):
    m = 3**e; b = m + 1; L = -(-b // 5)
    pw = [b**k for k in range(3 * L + 3)]
    R = [(b**s - 1) // m for s in range(L + 1)]
    hits = []
    tested = 0
    if mode == "low":
        Jc = [J_low(c, m, L) if c > 0 else 0 for c in range(b)]
        Jc[0] = 0  # c = 0: lowest digits of n^2, n^3 both 0
    for c in range(0, b):
        vmax = L - 1 if mode == "full" else Jc[c]
        for v in range(1, vmax + 1):
            u = L - v
            low = c * R[v]
            for a in range(1, b):
                if a == c: continue
                n = a * R[u] * pw[v] + low
                n2 = n * n; n3 = n2 * n
                if ndig(n2, pw) + ndig(n3, pw) != b:
                    tested += 1; continue
                tested += 1
                if is_nice(n, b):
                    hits.append((a, c, u, v))
    return tested, hits

def controls(e):
    m = 3**e; L = -(-(m + 1) // 5)
    out = []
    for x in (2 * m // 3 - 3, 2 * m // 3 + 3):
        J = J_low(x, m, L)
        out.append((x, J, m // 9 + 1, J == m // 9 + 1))
    return out

def middle(e, trials=40, seed=1):
    """digits of n^3 on the designated segments X7, X1 versus floor(b*{F(k)/m}) with
    F(k) = Q(k) + (W1 - (k+1)X)/m + X/m^2, Q(k) = X C(k,2) + c1 k + c0; also checks 27 | c1, X = 27 Z."""
    rnd = random.Random(seed)
    m = 3**e; b = m + 1; L = -(-b // 5)
    bad = 0; checked = 0; c1bad = 0
    for _ in range(trials):
        while True:
            A = rnd.randrange(1, m // 3); C = rnd.randrange(1, m // 3)
            if A % 3 and C % 3 and A != C: break
        a, c = 3 * A, 3 * C
        u = rnd.randrange(1, L); v = L - u
        n = a * (b**u - 1) // m * b**v + c * (b**v - 1) // m
        n3 = n**3
        Y = {}
        def add(f, val): Y[f] = Y.get(f, 0) + val
        add(0, -c**3); add(v, 3*c*c*(c-a)); add(2*v, -3*c*(c-a)**2); add(3*v, (c-a)**3)
        add(L, 3*a*c*c); add(L+v, -6*a*c*(c-a)); add(L+2*v, 3*a*(c-a)**2); add(2*L, -3*a*a*c)
        add(2*L+v, 3*a*a*(c-a)); add(3*L, a**3)
        w = min(u, v)
        if u >= v: segs = [(2*L, "X7", (3*C-2*A)*A*A), (v, "X1", (3*A-2*C)*C*C)]
        else:      segs = [(L+2*v, "X7", (3*C-2*A)*A*A), (v, "X1", (3*A-2*C)*C*C)]
        for lo, name, Z in segs:
            if w < 6: continue
            ks = range(lo + 4, lo + w)
            k0 = lo + 4
            above = [f for f in Y if f > k0]
            X = sum(Y[f] for f in above)
            if X != 27 * Z: bad += 1; print("X mismatch", e, a, c, u, name); continue
            W1 = sum(f * Y[f] for f in above)
            c1 = -sum(Y[f] * (f - 2) for f in above)
            c0 = sum(Y[f] * (f - 1) * (f - 2) // 2 for f in above)
            if c1 % 27: c1bad += 1
            for k in list(ks)[:60] + list(ks)[-5:]:
                assert all(f > k for f in above) and not any(k0 <= f <= k for f in Y if f not in above)
                Qk = X * (k * (k - 1) // 2) + c1 * k + c0
                F = Fr(Qk) + Fr(W1 - (k + 1) * X, m) + Fr(X, m * m)
                fr = F / m - floor(F / m)
                d_form = floor(b * fr)
                d_true = (n3 // b**k) % b
                checked += 1
                if d_form != d_true: bad += 1
    return checked, bad, c1bad

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode in ("full", "low"):
        for e in range(int(sys.argv[2]), int(sys.argv[3]) + 1):
            t, h = search(e, mode)
            print(f"{mode} e={e} m={3**e} tested={t} nice={h}", flush=True)
    elif mode == "controls":
        for e in range(int(sys.argv[2]), int(sys.argv[3]) + 1):
            print(f"controls e={e}", controls(e), flush=True)
    elif mode == "middle":
        for e in range(int(sys.argv[2]), int(sys.argv[3]) + 1):
            print(f"middle e={e} (checked, bad, c1 not div by 27) =", middle(e), flush=True)
