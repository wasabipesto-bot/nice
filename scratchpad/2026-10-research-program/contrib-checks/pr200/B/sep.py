# PR 200, referee B: own tests of the separation (no contributed code used). Exact integers only.
# T1: the general statement `separate` on signed endpoint data at small R (must never fail).
# T2: mutants that must fail: (a) the guard removed, (b) the cap C < R^702, (c) the second comparison at 24 instead
#     of 28 (constructed from p = 2 and a prime q in [2^23, 2^(70/3))).
# T3: the counterexample of NOTES §3 to the single comparison (k = 10) at p = 5, q = 9765629, g = 1, and at a member of
#     the infinite family (p, q = 13 mod 20, p^10 <= q < 2p^10) with p = 13; primality by deterministic Miller-Rabin.
# T4: band scales: for powers of b with the fits condition, both comparisons hold (k = 10 and 28).
import random, sys
random.seed(20261227)

def mr(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41):  # deterministic below 3.3e24
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def hyp(R, U, V, Q, W, C, r, j, k=28, cap=700, guard=True):
    if not (R >= 2 and U > 0 and V >= 0 and Q > 0): return False
    if R**42 * W != U * Q or Q % R**730: return False
    if not (0 < C < R**cap and abs(r) <= R and abs(j) <= R): return False
    if r * U + j * V == 0: return False
    if guard and not (V <= U * R**10 or r != 0): return False
    if not (V <= U * R**k or V % (U * R**k) == 0): return False
    return True

def divides(R, W, C, r, U, j, V):
    return (C * (r * U + j * V)) % (R**42 * W) == 0

# T1
tested = viol = 0
for R in (2, 3, 4, 6, 10, 12, 35):
    for U in (1, R**3, 7 * R, R**42):
        for Qf in (1, 5, R**2):
            Q = R**730 * Qf
            if (U * Q) % R**42: continue
            W = U * Q // R**42
            Vs = {0, 1, U * R**10, U * R**10 + 1, U * R**28 - 1, U * R**28, U * R**28 + 1, U * R**29,
                  U * R**28 * 2, U * R**28 * (R + 1), U * R**28 * random.randrange(1, R**800), U * R**300,
                  U * R**729, U * R**730, U * R**800}
            rs = {-R, -R + 1, -1, 0, 1, R - 1, R}
            Cs = {1, R**699, R**700 - 1, (R - 1) * R**699, random.randrange(1, R**700)}
            for V in Vs:
                for r in rs:
                    for j in rs:
                        for C in Cs:
                            if not hyp(R, U, V, Q, W, C, r, j): continue
                            tested += 1
                            if divides(R, W, C, r, U, j, V): viol += 1
            # adversarial long case: V = U R^28 d with r + j R^28 d highly divisible by R (j = -1, d = r / R^28 impossible
            # unless r = 0; so take d making r - R^28 d = r(1 - R^27 d') ... and C carrying a large R-part)
            for r in (1, R, -R):
                for C in (R**699, R**700 - 1):
                    for dd in (1, R, R**2 + 1):
                        V = U * R**28 * dd
                        for j in (1, -1, R, -R):
                            if hyp(R, U, V, Q, W, C, r, j):
                                tested += 1
                                if divides(R, W, C, r, U, j, V): viol += 1
print(f"T1 separate (k=28, cap 700, guard): {tested} tuples meeting every hypothesis, {viol} with divisibility (must be 0)")

# T2 mutants
R = 6; U = 1; Q = R**730; W = R**688; V = R**730; C = 1; r = 0; j = 1
a = hyp(R, U, V, Q, W, C, r, j, guard=False) and divides(R, W, C, r, U, j, V)
print(f"T2a guard removed (R=6,U=1,W=R^688,Q=V=R^730,C=j=1,r=0): mutant hypotheses hold and divisibility holds: {a}; "
      f"real hypotheses hold: {hyp(R, U, V, Q, W, C, r, j)}")
okb = []
for R in (2, 3, 6, 10):
    U = 1; Q = R**730; W = R**688; r = R; j = R; V = R**28 - 1; C = R**701
    okb.append(hyp(R, U, V, Q, W, C, r, j, cap=702) and divides(R, W, C, r, U, j, V) and not hyp(R, U, V, Q, W, C, r, j))
print(f"T2b cap raised to R^702 (U=1,V=R^28-1,r=j=R,C=R^701, R in 2,3,6,10): mutant fails at all four: {all(okb)}")
q = next(x for x in range(2**23 + 1, 10**8) if mr(x))
assert q**30 < 2**700, "q must be below 2^(70/3)"
R = 2 * q; U = 1; Q = R**730; W = R**688; C = q**730; r = 2**24; j = 1
d0 = (-pow(q**24, -1, 2**706)) % 2**706
d = d0 + 2**706 * next(t for t in range(1, 10) if (d0 + 2**706 * t) % q)
V = R**24 * d
m = hyp(R, U, V, Q, W, C, r, j, k=24) and divides(R, W, C, r, U, j, V)
print(f"T2c comparison at 24 (p=2, q={q} prime {mr(q)}): mutant hypotheses hold and divisibility holds: {m}; "
      f"real hypotheses (k=28) hold: {hyp(R, U, V, Q, W, C, r, j)}; V > R^28: {V > R**28}; R^28 | V: {V % R**28 == 0}")

# T3 the single-comparison counterexample
def ce(p, q, g=1):
    R = (p * q)**g; U = 1; Q = R**730; W = R**688; C = q**(730 * g); r = p**(10 * g); j = 1
    M = p**(720 * g)
    d0 = (-pow(q**(10 * g), -1, M)) % M
    d = next(d0 + M * t for t in range(0, 10**6) if d0 + M * t > R**18 and (d0 + M * t) % q)
    V = R**10 * d
    single = hyp(R, U, V, Q, W, C, r, j, k=10)
    return single, divides(R, W, C, r, U, j, V), hyp(R, U, V, Q, W, C, r, j), V > R**28, V % R**28 == 0
p, q = 5, 9765629
print(f"T3 p=5 q=9765629: q prime {mr(q)}, p^10 <= q < 2p^10 {5**10 <= q < 2 * 5**10}, pq mod 4 = {p*q % 4}, "
      f"pq mod 5 = {p*q % 5}, p^40 >= pq {p**40 >= p*q}; (single-comparison hyp, divisibility, both-comparison hyp, "
      f"V>R^28, R^28|V) = {ce(p, q)}")
p = 13
q = next(x for x in range(13**10, 2 * 13**10) if x % 20 == 13 and mr(x))
print(f"T3 family p=13 (13 mod 20), q={q} (q mod 20 = {q % 20}, prime {mr(q)}, p^10 <= q < 2p^10 "
      f"{13**10 <= q < 2 * 13**10}), pq mod 4 = {p*q % 4}, pq mod 5 = {p*q % 5}: {ce(p, q)}")
print(f"T3 p=5 q=9765629 at g=2: {ce(5, 9765629, 2)}")

# T4 band scales
bad = cnt = 0
for b in (2, 3, 6, 10, 35):
    for g in (1, 2):
        for w in (0, 3, 50):
            M = (g * 42 + w) * 2
            for s_ in range(0, M + 1, max(1, M // 7)):
                for l in range(0, M - s_ + 1, max(1, M // 5)):
                    V = (b**(g * 42) * b**w)**2 // (b**s_ * b**l)
                    for u in (0, 1, 5, 40):
                        cnt += 1
                        for k in (10, 28):
                            T = b**u * b**(g * k)
                            if not (V <= T or V % T == 0): bad += 1
print(f"T4 band scales: {cnt} (b,g,w,s,l,u) cases, failures of either comparison: {bad} (must be 0)")
