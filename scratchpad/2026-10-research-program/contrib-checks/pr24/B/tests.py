# Referee B, PR 24: small exact tests (own code).
# T1: length-scaled Weyl bound (5): |S|^2 <= 2 rho^2/d + 5 L0/m, S = (1/b) sum_{i<N} e(alpha*C(i,2) + beta*i),
#     alpha = k/d reduced, d | m, b = m+1, rho = N/b, L0 = 10 + log2 b.  Worst cases: N = m, small d, any beta.
# T2: rounding-phase digits: the quadratic phase of a real cube interval of a two-run word has second difference
#     nu*X/m; test (5) on actual model phases nu*F3/m for small bases (full digit model not re-derived here).
# T3: compress identities (9) and linearFactor with random integers, and the anchor cancellation bound.
import cmath, math, random
random.seed(24)
def e(x): return cmath.exp(2j*math.pi*x)
worst = 0.0; cnt = 0; fails = 0
for m in (12, 30, 60, 64, 120, 210, 420, 840, 1024, 2310):
    b = m + 1; L0 = 10 + math.log2(b)
    divs = [d for d in range(1, m+1) if m % d == 0]
    for d in divs:
        ks = [k for k in range(d) if math.gcd(k, d) == 1] or [0]
        for _ in range(6):
            k = random.choice(ks)
            alpha = k / d
            for beta in (0.0, random.random(), 0.5/d, -alpha/2, random.randrange(m**3)/m**3):
                for N in {1, 2, d, min(m, 2*d+1), m//3 or 1, m, random.randint(1, m)}:
                    # incremental sum: phase(i) = alpha*i*(i-1)/2 + beta*i
                    s = 0j
                    for i in range(N):
                        s += e(((k*(i*(i-1)//2)) % d)/d + beta*i)
                    lhs = abs(s)**2 / b**2
                    rhs = 2*(N/b)**2/d + 5*L0/m
                    cnt += 1
                    worst = max(worst, lhs/rhs)
                    if lhs > rhs*(1+1e-9): fails += 1; print("FAIL", m, d, k, beta, N, lhs, rhs)
print(f"T1: {cnt} cases, failures {fails}, max lhs/rhs = {worst:.4f}")
# tighter intermediate (before the crude 5L0/m): |sum|^2 <= N + 2N^2/d + 2(N/d+1) d (1+ln d)
# (for information: how close is the bound with d small, N = m?)

# T3a: compress identities
f3 = 0
for _ in range(20000):
    m = random.randint(2, 10**6); a = random.randint(1, m); c = random.randint(0, m)
    q = random.randint(1, 10**4); r = random.randint(1, 10**4)
    U = q*a**3 % m; V = q*c**3 % m; K = r*(3*a*c*c - 2*c**3) % m
    # random signed representatives
    U -= m*random.randint(0,1); V -= m*random.randint(0,1); K -= m*random.randint(0,1)
    C = q*K + 2*r*V; D = 9*q*r*r*V
    ok = ((D*a**3 - 9*r*r*V*U) % m == 0 and (D*a*a*c - C*C) % m == 0 and
          (D*a*c*c - 3*r*V*C) % m == 0 and (D*c**3 - 9*r*r*V*V) % m == 0 and
          (3*r*V*a - C*c) % m == 0)
    g = math.gcd(3*a - 2*c, m)
    ok &= (27*U - 8*V) % g == 0
    if not ok: f3 += 1
print(f"T3a: compress/linearFactor 20000 random cases, failures {f3}")

# T3b: anchor cancellation: N_i = (B + s i) mod m, s = +-x^2 with gcd(x^2,m) small, h0 | with h0/m = p/r, r | m,
# r not dividing x^2.  |(1/b) sum_{i<N} e(h0 N_i/m)| <= r/b  for N <= m/gcd(s,m).
f4 = 0; c4 = 0
for m in (30, 60, 210, 420, 2310, 1000):
    b = m+1
    for _ in range(300):
        x = random.randint(1, m)
        s = random.choice((1,-1))*x*x
        per = m // math.gcd(s, m)
        h0 = random.randint(-(b//2), b//2)
        if h0 == 0: continue
        r = m // math.gcd(abs(h0), m)
        if (x*x) % r == 0: continue
        B = random.randrange(m); N = random.randint(1, per)
        S = sum(e(h0*((B + s*i) % m)/m) for i in range(N))
        c4 += 1
        if abs(S)/b > r/b + 1e-9: f4 += 1; print("FAIL4", m, x, h0, N)
print(f"T3b: anchor cancellation {c4} cases, failures {f4}")
