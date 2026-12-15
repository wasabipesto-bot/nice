# Referee A, PR 20: exact tests of (1), (2), b^P congruence, (9), the lattice, and the chamber of §2.
# Own code, written from the mathematics of PROOF.md; Python standard library, exact integers/fractions.
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr
import random, sys

def digits_le(x, b, n):  # n digits of x, least significant first
    out = []
    for _ in range(n):
        out.append(x % b); x //= b
    return out

def counts(ds, b):
    c = [0]*b
    for t in ds: c[t] += 1
    return c

def period_law_frac(num, den, b, P):
    # digit counts of {b^r num/den}, r=0..P-1, digit = floor(b*phi)
    c = [0]*b
    x = num % den
    for _ in range(P):
        y = b*x
        c[y // den] += 1
        x = y % den
    return c

res = {}
# ---------- (1) square pairs, and b^P congruence ----------
for b in range(2, 8):
    p = b-1
    for L in [6*p+1, 12*p+1]:
        d = (b**L - 1)//p
        assert b**L == 1 + p*d
        from math import gcd
        assert gcd(d, 6*p*b) == 1, (b, L)
        P = L*d*d
        assert pow(b, P, p*d**3) == 1
        worst = Fr(0)
        for a in range(b):
            base = a*(b**L - b**3)//p  # L-3 copies of a in the top places
            rs = [r for r in range(p, 2*p) if (base + r) % p == 0]
            assert len(rs) == 1
            N = base + rs[0]
            assert 0 < N and N + 2*p < b**L - 1 and rs[0] + 2*p < b**3
            inv2 = pow(2, -1, d)
            h = (N//p) * inv2 % d
            for c, NN in [(h, N), ((h+1) % d, N+2*p)]:
                num = (2*c) % d
                assert num != 0
                assert Fr(num, d) == Fr(NN, b**L - 1)
                cnt = period_law_frac(num, d, b, L)   # period L divides P
                assert cnt == counts(digits_le(NN, b, L), b)
                dev = sum(abs(Fr(cnt[t], L) - (1 if t == a else 0)) for t in range(b))
                assert dev <= Fr(6, L), (b, L, a, dev)
                worst = max(worst, dev)
        res[('sq', b, L)] = str(worst)
print("(1) ok; worst l1 deviation * L:", {k: str(Fr(v)*k[2]) for k, v in res.items()}, flush=True)

# ---------- (2) cube grid, direct period computation for b=2, L=7 ----------
b, L = 2, 7; p = 1; d = 127; P = L*d*d
for xi in [1, 2, 3, 5, 64, 126, 127+1, 5000, d*d-1]:
    from math import gcd
    if gcd(xi, d) != 1: continue
    cnt = period_law_frac(xi, d*d, b, P)
    dev = sum(abs(Fr(cnt[t], P) - Fr(1, b)) for t in range(b))
    assert dev <= Fr(2*b, d), (xi, dev)
print("(2) direct b=2,L=7 ok", flush=True)
# grid level, b=3, L=13 and b=4,L=19 (d large): per j, coset counts within 2 of d/b
for b, L in [(3, 13), (5, 25)]:
    p = b-1; d = (b**L-1)//p
    random.seed(b)
    for _ in range(3):
        xi = random.randrange(1, d*d)
        from math import gcd
        if gcd(xi, d) != 1: continue
        # stride check: b^L x == x + d*(p x) mod d^2
        x = xi
        assert (pow(b, L, d*d)*x - (x + d*p*x)) % (d*d) == 0
        # digit counts of the coset y + d t, t < d, via counting t with floor(b(y+dt)/d^2) = c
        y = x % d
        for c in range(b):
            # t in [ceil((c d^2/b - y)/d), ceil(((c+1)d^2/b - y)/d))
            def lo(c):
                v = c*d*d - b*y
                return max(0, -((-v)//(b*d)))
            n = min(d, lo(c+1)) - min(d, lo(c))
            assert abs(b*n - d) <= 2*b, (b, c, n)
print("(2) grid-level b=3,5 ok", flush=True)

# ---------- (9) collision counts, compressed padding ----------
def window(K, b, w):
    return counts(digits_le(K, b, w), b)
for b in range(2, 9):
    p = b-1
    L = 6*p+1; d = (b**L-1)//p; D0 = p*d*d
    # least positive multiple of D0 congruent to 1 mod b^2
    L0 = next(D0*t for t in range(1, b*b+1) if (D0*t) % (b*b) == 1)
    X = L0**3
    assert X % (b*b) == 1
    for gap in [1, 2, 3]:   # stands for 3P (number of places between c and X is gap)
        h = 1
        while b**h <= 6*X: h += 1
        for c in range(1, b):
            a = -((-c*b**h)//(6*X)); r = 6*X*a - c*b**h
            assert 0 <= r < 6*X < b**h and a <= b**h
            Kal = (X+c)*b**h + r; Ksep = X*b**(h+gap) + c*b**h + r
            w = h + gap + 200 + len(str(X))*4
            diff = [s-t for s, t in zip(window(Kal, b, w), window(Ksep, b, w))]
            if c < p:
                exp = [0]*b; exp[c+1] += 1; exp[c] -= 1; exp[1] -= 1; exp[0] += 1
            else:
                exp = [0]*b; exp[0] += 1; exp[p] -= 1
            assert diff == exp, (b, c, gap, diff, exp)
print("(9) ok b=2..8", flush=True)

# ---------- lattice ----------
random.seed(1)
for b in range(2, 21):
    p = b-1
    def dvec(c):
        v = [0]*b
        if c < p: v[c+1] += 1; v[c] -= 1; v[1] -= 1; v[0] += 1
        else: v[0] += 1; v[p] -= 1
        return v
    for _ in range(200):
        M = random.randint(1, 50)
        v = [random.randint(-M, M) for _ in range(b-1)]; v.append(-sum(v))
        fm = sum(i*v[i] for i in range(b))
        # fix first moment: adjust with multiples of (e0 - e1) ... make fm divisible by p
        v[0] += fm % p; v[1] -= fm % p
        fm = sum(i*v[i] for i in range(b)); assert fm % p == 0 and sum(v) == 0
        vinf = max(abs(t) for t in v)
        ap = -fm//p
        vp = [v[i] - ap*dvec(p)[i] for i in range(b)]
        a = {c: sum(vp[i] for i in range(c+1, b)) for c in range(1, p)}
        a[p] = ap
        rec = [sum(a[c]*dvec(c)[i] for c in range(1, b)) for i in range(b)]
        assert rec == v, (b, v)
        assert abs(ap)*2 <= b*vinf and all(abs(a[c]) <= b*(b+1)*vinf for c in a)
print("lattice ok b=2..20", flush=True)

# ---------- chamber §2 ----------
for b in range(2, 21):
    q = p = b-1
    e = Fr(1, 100*4**q); rho = e/12
    t0 = [Fr(0)] + [Fr(1, 5) + e*4**(j-1) for j in range(1, q+1)] + [Fr(1)]
    sums = sorted({sum((t0[j] for j in S), Fr(0)) for k in range(4) for S in cwr(range(1, q+1), k)})
    nms = sum(1 for k in range(4) for S in cwr(range(1, q+1), k))
    assert len(sums) == nms, b  # all multiset sums distinct
    gap = min(y-x for x, y in zip(sums, sums[1:]))
    assert gap >= e, (b, gap)       # center separation >= e; box moves each sum by <= 3 rho = e/4
    assert t0[q] + rho < 2*(t0[1]-rho) and 3*(t0[q]+rho) < 1 - e/2
    w = [t0[l+1]-t0[l] for l in range(q+1)]
    u = [Fr(1, b)]*b
    v = [[u[a] + (Fr(int(a == l)) - w[a])/(2*b) for a in range(b)] for l in range(q+1)]
    assert all(x >= Fr(1, 2*b) for row in v for x in row)
    assert all(sum(row) == 1 for row in v)
    assert [sum(w[l]*v[l][a] for l in range(q+1)) for a in range(b)] == u
    G0 = [2*sum(w[l]*v[l][a] for l in range(q+1)) + 3*u[a] for a in range(b)]
    assert G0 == [5*x for x in u]
    # derivative: d/dt_j of 2 sum (t_{l+1}-t_l) v_l = 2(v_{j-1} - v_j)
    for j in range(1, q+1):
        col = [2*(v[j-1][a]-v[j][a]) for a in range(b)]
        exp = [Fr(int(a == j-1) - int(a == j), b) for a in range(b)]
        assert col == exp
print("chamber ok b=2..20 (center gap >= e)", flush=True)
