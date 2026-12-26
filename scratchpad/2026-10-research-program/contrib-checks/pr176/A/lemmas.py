"""Referee A, pull request 176: finite forms of the lemmas, written from the mathematics (not from check.py)."""
import cmath, math, random
from fractions import Fraction as Fr
from itertools import combinations

rng = random.Random(20261226)
def dig(x, b, p): return (x // b**p) % b
def units(b): return [c for c in range(1, b) if math.gcd(c, b) == 1]

# 1. Fourth difference at the digit level, on the quadratic expressions Z_J, with actual carries (NOTES (13)-(16)).
def fourth(b, L, n, h):
    d = b - 1; N = b**L
    inp = {(): n**3}
    for i in range(4): inp[(i,)] = 3*d*n*n*h[i] + 3*d*d*n*h[i]**2
    for i, j in combinations(range(4), 2): inp[(i, j)] = 6*d*d*n*h[i]*h[j]
    c = [rng.choice([0] + units(b)) for _ in range(L)]
    bad = 0; taylor = 0
    for j in range(L):
        lhs = 0; rhs = 0
        for mask in range(16):
            J = [i for i in range(4) if mask >> i & 1]; s = (-1)**len(J)
            ids = [k for k in inp if set(k) <= set(J)]
            Z = sum(inp[k] for k in ids)
            H = sum(h[i] for i in J)
            if j == 0: taylor += (Z // N) % b**L != ((n + d*H)**3 // N) % b**L
            lhs += s * c[j] * dig(Z, b, L + j)**2
            # actual carry into position L+j for this vertex: (sum of input pieces below L+j) // b^(L+j)
            v = sum(inp[k] % (N * b**j) for k in ids) // (N * b**j)
            B = sum(dig(inp[k], b, L + j) for k in ids)
            assert (B + v) % b == dig(Z, b, L + j)
            rhs += s * c[j] * (2*v*B + v*v)
        D = lambda u, w: dig(inp[(u, w)], b, L + j)
        rhs += c[j] * 2 * (D(0, 1)*D(2, 3) + D(0, 2)*D(1, 3) + D(0, 3)*D(1, 2))
        bad += (lhs - rhs) % b != 0
    return bad, taylor

tot = bad = tay = 0
for b in [4, 5, 8, 9, 10, 12, 13, 16, 17, 25, 27, 32, 49, 64]:
    for L in [2, 3, 5, 8]:
        for _ in range(40):
            n = rng.randrange(b**(L-1), b**L)
            h = [rng.randrange(1, b**rng.randrange(1, L+1) + 1) for _ in range(4)]
            x, y = fourth(b, L, n, h); bad += x; tay += y; tot += L
print("1. fourth difference identity (14) with actual carries: digit cases", tot, "failures", bad,
      "| vertices where Z_J and the true cube differ in digits L..2L-1:", tay)

# 2. Four-corner identity of §2 with exact rationals: m(t) built digit by digit in reverse order, t with real tail.
fails = cases = 0
for _ in range(3000):
    b = rng.choice([4, 5, 6, 8, 9, 10, 12, 16]); W = rng.randrange(4, 9); l = rng.randrange(1, (W - 1)//2 + 1)
    i0 = rng.randrange(0, W - 2*l + 1); D = b**l; Q = b**W
    cc = [rng.choice([0] + units(b)) for _ in range(W)]; de = [rng.randrange(2) for _ in range(W)]
    off = [rng.randrange(b) for _ in range(W)]; lq = rng.randrange(-3, 4)
    tail = Fr(rng.randrange(1000), 1000)
    def mt(w):  # w = digits of floor(Q t), index 0 most significant
        return lq*Q + sum(b**i * ((2*cc[i]*(w[i] + de[i]) + off[i]) % b) for i in range(W))
    base = [rng.randrange(b) for _ in range(W)]
    def build(X, Y):
        w = base[:]
        for p in range(l):
            w[i0 + p] = (X // b**(l-1-p)) % b; w[i0 + l + p] = (Y // b**(l-1-p)) % b
        t = (sum(w[i] * b**(W-1-i) for i in range(W)) + tail) / Q
        return mt(w), t, w
    X, X2, Y, Y2 = (rng.randrange(D) for _ in range(4))
    alt = Fr(0)
    for (x, y, s) in [(X, Y, 1), (X2, Y, -1), (X, Y2, -1), (X2, Y2, 1)]:
        m, t, w = build(x, y); alt += s * m * t
    U = lambda x: (mt(build(x, 0)[2]) - mt(build(0, 0)[2])) // b**i0
    pred = Fr((U(X) - U(X2)) * (Y - Y2), D*D)
    cases += 1; fails += (alt - pred).denominator != 1
print("2. four-corner identity (alternating sum of m(t)t = (U-U')(Y-Y')/D^2 mod 1): cases", cases, "failures", fails)

# 3. §1 digit Fourier majorant: |coef(m)| <= prod C/(1+|u_i|); report the largest C needed per digit.
worst = 0.0
for _ in range(60):
    b = rng.choice([3, 4, 5, 7, 8, 10]); w = rng.choice([1, 2, 3]); Qw = b**w
    J = [sorted(rng.sample(range(b + 1), 2)) for _ in range(w)]
    A = [rng.random() * b for _ in range(w)]
    vals = []
    for z in range(Qw):
        ds = [(z // b**(w-1-i)) % b for i in range(w)]
        ok = all(J[i][0] <= ds[i] < J[i][1] for i in range(w))
        vals.append(cmath.exp(2j*math.pi*sum(A[i]*ds[i] for i in range(w))/b) if ok else 0)
    for m in range(Qw):
        co = abs(sum(vals[z]*cmath.exp(-2j*math.pi*m*z/Qw) for z in range(Qw)))/Qw
        bound = 1.0
        for i in range(w):
            mi = (m // b**i) % b; u = (mi - round(A[i])) % b
            if u > b//2: u -= b
            bound /= (1 + abs(u))
        if co > 1e-12: worst = max(worst, (co/bound)**(1.0/w))
print("3. digit Fourier majorant: largest per-digit constant C needed:", round(worst, 3))

# 4. Root interval: I_b's endpoints against the four v-intervals by 5L-b, and the sieve class, b <= 400 admissible.
def nd(x, b):
    k = 0
    while x: x //= b; k += 1
    return k
bad4 = 0; nb = 0
for b in range(4, 401):
    if b % 5 == 1 or b % 4 == 3: continue
    nb += 1; L = -(-b//5); N = b**L; d = b - 1
    tot_len = lambda n: nd(n*n, b) + nd(n**3, b)
    lo, hi = 1, N                      # smallest n with total >= b (monotone)
    while lo < hi:
        mid = (lo + hi)//2
        if tot_len(mid) >= b: hi = mid
        else: lo = mid + 1
    first = lo
    lo, hi = 1, 2*N                    # smallest n with total > b
    while lo < hi:
        mid = (lo + hi)//2
        if tot_len(mid) > b: hi = mid
        else: lo = mid + 1
    last = lo - 1
    ends = {0: (Fr(0), Fr(1, 3)), 1: (Fr(1, 3), Fr(1, 2)), 2: (Fr(1, 2), Fr(2, 3)), 3: (Fr(2, 3), Fr(1))}[5*L - b]
    # n = N b^-v, v in (e0, e1]  <=>  N b^-e1 <= n < N b^-e0 ; test with sixth powers
    ok_first = (first**6 * b**int(6*ends[1]) >= N**6) and ((first-1)**6 * b**int(6*ends[1]) < N**6)
    ok_last = (last**6 * b**int(6*ends[0]) < N**6) and ((last+1)**6 * b**int(6*ends[0]) >= N**6)
    r = 0 if b % 2 == 0 else d//2 - 1
    ok_sieve = (r*r*(r+1) - b*d//2) % d == 0
    bad4 += not (ok_first and ok_last and ok_sieve)
print("4. root interval endpoints and sieve class: admissible bases 4..400:", nb, "failures", bad4)
