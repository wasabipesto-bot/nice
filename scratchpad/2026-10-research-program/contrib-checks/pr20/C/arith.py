"""Referee C, PR 20: exact arithmetic checks of PROOF.md sections 1, 2, 5, 6 for b = 2..19.
Own code; nothing copied from the contribution."""
import math, random
from fractions import Fraction as Fr

random.seed(20)

def digits(x, b):
    if b == 2:
        return [int(ch) for ch in reversed(bin(x)[2:])] if x else []
    out = []
    while x:
        out.append(x % b); x //= b
    return out  # least significant first

def counts(ds, b):
    c = [0]*b
    for t in ds: c[t] += 1
    return c

def word_int(a, r, b, L):
    # L-3 copies of a (high), then r padded to three digits (low)
    assert 0 <= r < b**3
    hi = sum(a * b**i for i in range(3, L))
    return hi + r

ok = True
def check(cond, msg):
    global ok
    if not cond:
        ok = False
        print("FAIL", msg)

# --- section 1: repunit arithmetic, square pair -------------------------------------------
for b in range(2, 20):
    p = b - 1
    for L in [6*p + 1, 12*p + 1]:
        d = (b**L - 1) // p
        check(b**L == 1 + p*d, f"b^L b={b}")
        check(math.gcd(d, 6*p*b) == 1, f"gcd b={b} L={L}")
        check(d % p == L % p and d % b == 1, f"d mod b={b}")
        # b^P = 1 mod p d^3 without computing b^P: (1+pd)^(d^2) mod p d^3
        check(pow(1 + p*d, d*d, p*d**3) == 1, f"period b={b} L={L}")
        # square pair
        for a in range(b):
            rs = [r for r in range(p, 2*p) if word_int(a, r, b, L) % p == 0]
            check(len(rs) == 1, f"r unique b={b} a={a}")
            r = rs[0]
            N = word_int(a, r, b, L)
            check(0 < N and N + 2*p < b**L - 1, f"range b={b} a={a}")
            check(r + 2*p < b**3, "suffix fits")
            h = (N // p) * pow(2, -1, d) % d
            for c, NN, rr in [(h, N, r), ((h + 1) % d, N + 2*p, r + 2*p)]:
                f = Fr(2*c % d, d)
                check(f == Fr(NN, b**L - 1), f"phase b={b} a={a}")
                check(f != 0, "nonzero phase")
                # first L digits of the expansion of f
                ds, x = [], f
                for _ in range(L):
                    x *= b; t = int(x); ds.append(t); x -= t
                want = [a]*(L-3) + list(reversed((digits(rr, b) + [0, 0, 0])[:3]))
                check(ds == want, f"word b={b} a={a} got {ds[:5]}..{ds[-4:]} want {want[-4:]}")
                cnt = counts(ds, b)
                l1 = sum(abs(Fr(cnt[t], L) - (1 if t == a else 0)) for t in range(b))
                check(l1 <= Fr(6, L), f"(1) b={b}")
print("section 1 square pair / repunit: done")

# --- section 2: states, v_l, G and its inverse ---------------------------------------------
for b in range(2, 20):
    p = q = b - 1
    e = Fr(1, 100 * 4**q)
    t0 = [Fr(0)] + [Fr(1, 5) + e * 4**(j-1) for j in range(1, q+1)] + [Fr(1)]
    w = [t0[l+1] - t0[l] for l in range(q+1)]
    check(sum(w) == 1 and min(w) > 0, f"w b={b}")
    u = [Fr(1, b)]*b
    v = [[u[a] + (Fr(int(a == l)) - w[a]) / (2*b) for a in range(b)] for l in range(q+1)]
    check(all(min(vl) >= Fr(1, 2*b) for vl in v), f"v>=1/2b b={b}")
    check(all(sum(vl) == 1 for vl in v), "v sums")
    check([sum(w[l]*v[l][a] for l in range(q+1)) for a in range(b)] == u, f"sum w v = u b={b}")
    # separation of multisets of <= 3 offsets at the centre (including empty)
    import itertools
    sums = []
    for s in range(4):
        for S in itertools.combinations_with_replacement(range(1, q+1), s):
            sums.append(sum((t0[j] for j in S), Fr(0)))
    sums.sort()
    gap = min(y - x for x, y in zip(sums, sums[1:]))
    check(gap >= e, f"centre separation b={b}: {gap} vs e={e}")
    check(t0[q] < 2*t0[1] and 3*t0[q] < 1 - e/2, "tq")
    # derivative of G: column j = 2(v_{j-1}-v_j) = (e_{j-1}-e_j)/b
    for j in range(1, q+1):
        col = [2*(v[j-1][a] - v[j][a]) for a in range(b)]
        want = [Fr(int(a == j-1) - int(a == j), b) for a in range(b)]
        check(col == want, "dG")
    # inverse on sum-zero hyperplane, norm l1 -> linf <= b
    for _ in range(20):
        y = [Fr(random.randint(-50, 50)) for _ in range(b)]
        y[-1] -= sum(y)
        tau = [b * sum(y[:j]) for j in range(1, q+1)]
        img = [sum(tau[j-1] * Fr(int(a == j-1) - int(a == j), b) for j in range(1, q+1)) for a in range(b)]
        check(img == y, "inverse")
        check(max(abs(t) for t in tau) <= b * sum(abs(t) for t in y), "inverse norm")
print("section 2: done")

# --- section 5: lattice with d_p = e_0 - e_p ------------------------------------------------
def dvec(c, b):
    p = b - 1
    v = [0]*b
    if c < p:
        v[c+1] += 1; v[c] -= 1; v[1] -= 1; v[0] += 1
    else:
        v[0] += 1; v[p] -= 1
    return v

for b in range(2, 20):
    p = b - 1
    for _ in range(300):
        vv = [random.randint(-40, 40) for _ in range(b)]
        vv[0] -= sum(vv)
        fm = sum(i*vv[i] for i in range(b))
        vv[1] -= fm % p if p > 1 else 0  # make first moment divisible by p, keep sum zero by fixing entry 0
        vv[0] += fm % p if p > 1 else 0
        check(sum(vv) == 0 and sum(i*vv[i] for i in range(b)) % p == 0, "lattice sample")
        M = max(abs(t) for t in vv)
        ap = -sum(i*vv[i] for i in range(b)) // p
        vp = [vv[i] - ap*dvec(p, b)[i] for i in range(b)]
        a = {c: sum(vp[i] for i in range(c+1, b)) for c in range(1, p)}
        a[p] = ap
        rec = [sum(a[c]*dvec(c, b)[i] for c in range(1, p+1)) for i in range(b)]
        check(rec == vv, f"decomposition b={b}")
        check(abs(ap) * 2 <= b * M, "ap bound")
        check(all(abs(a[c]) <= b*(b+1)*M for c in a), "a_c bound")
print("lattice: done")

# --- section 5: collision counts. Exact at b = 2 (L = 7, true P, h); compressed h, gap elsewhere
def collision(b, L, compress):
    p = b - 1
    d = (b**L - 1) // p
    P = L * d * d
    D0 = p * d * d
    # least positive multiple of D0 congruent to 1 mod b^2
    L0 = D0 * pow(D0, -1, b*b) % (D0 * b * b)
    if L0 == 0: L0 = D0 * b * b
    check(L0 % D0 == 0 and L0 % (b*b) == 1, "L0")
    X = L0**3
    if compress:
        h = 1
        while b**h <= 6*X: h += 1
        gap = 5  # stands for 3P
    else:
        h = P
        while b**h <= 6*X: h += P
        gap = 3*P
    res = {}
    for c in range(1, p+1):
        ac = -(-c * b**h // (6*X))
        rc = 6*X*ac - c*b**h
        check(0 <= rc < 6*X < b**h, "rc")
        Kal = (X + c) * b**h + rc
        Ksep = X * b**(h + gap) + c * b**h + rc
        check(Kal == X*b**h + 6*X*ac and Ksep == X*b**(h+gap) + 6*X*ac, "merged coefficient")
        W = len(digits(Ksep, b)) + 3
        cal = counts(digits(Kal, b), b); cal[0] += W - len(digits(Kal, b))
        csp = counts(digits(Ksep, b), b); csp[0] += W - len(digits(Ksep, b))
        diff = [x - y for x, y in zip(cal, csp)]
        check(diff == dvec(c, b), f"collision b={b} c={c}: {diff} vs {dvec(c, b)}")
        res[c] = diff
    return res, h, X

r2 = collision(2, 7, compress=False)
print("b=2 exact collision (L=7, h multiple of P):", r2[0], "h =", r2[1], "bits of X =", r2[2].bit_length())
for b in range(3, 20):
    collision(b, 6*(b-1) + 1, compress=True)
print("collisions b=3..19 (compressed h and gap): done")

# --- section 6: A_top length classes at b = 2 and 3, exhaustive for small j ------------------
def ell(x, b): return len(digits(x, b))
for b in (2, 3):
    for j in range(3, 16 if b == 2 else 10):
        for A in range(b**j, b**(j+1)):
            # interval index by exact comparisons: A^6 against b^(6j+2), b^(6j+3), b^(6j+4)
            A6 = A**6
            lam = 2 + (A6 >= b**(6*j+2)) + (A6 >= b**(6*j+3)) + (A6 >= b**(6*j+4))
            if ell(A*A, b) + ell(A**3, b) != 5*j + lam:
                check(False, f"length class b={b} A={A}")
                break
    print(f"length classes b={b}: done")

# --- section 6: residue r and the table ------------------------------------------------------
for b in range(2, 20):
    p = b - 1
    for k in range(1, 4*p*5 + 1):
        target = (k * (b * (b - 1) // 2)) % p if p > 1 else 0
        exists = any((r*r + r**3 - target) % p == 0 for r in range(p)) if p > 1 else True
        cond = (b % 4 != 3) or (k % 2 == 0)
        check(exists == cond, f"residue condition b={b} k={k}")
        if cond and p > 1:
            r = 0 if (k*b) % 2 == 0 else p//2 - 1
            check((r*r + r**3 - target) % p == 0, f"their r b={b} k={k}")
print("residues: done")

print("ALL OK" if ok else "SOME FAILURES")
