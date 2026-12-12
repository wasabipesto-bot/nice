"""CLS4: for sampled bases, J and K of EVERY digit x (carry recurrence for J, long division for K, C12 definitions),
classified by (g, tau) with g = gcd(x^2, m), tau = centered x^3 mod m.  Named families: F (g=4, tau=+-8,+-16, 4|P),
G3 (g=3, tau=+-9), G4' (g=4, tau in +-8..+-32, not F), G9 (g=9, tau=+-27), G8 (g=8, tau=+-64), trivial (x in {1, m}).
Reports per base: L, max end/m of non-named digits (and its (g, tau)), and every end-passing ordered pair's classes."""
import sys, math
args = [int(a) for a in sys.argv[1:4]]
lo, hi, step = args
def Jfull(b, c, L):
    c2 = c * c; c3 = c2 * c; k2 = k3 = 0; seen = set(); v = 0
    for j in range(L - 1):
        t = c2 * (j + 1) + k2; s = t % b; k2 = t // b
        t = c3 * ((j + 1) * (j + 2) // 2) + k3; q = t % b; k3 = t // b
        if s == q or s in seen or q in seen: break
        seen.add(s); seen.add(q); v = j + 1
    return v
def Kfull(b, a, L):
    m = b - 1
    if a == m: return min(2, L - 1)
    if L - 1 < 8: return L - 1
    m2 = m * m; m3 = m2 * m; r2, r3 = a * a, a ** 3; S = []; C = []
    def n2():
        nonlocal r2
        r2 *= b; S.append(r2 // m2); r2 %= m2
    def n3():
        nonlocal r3
        r3 *= b; C.append(r3 // m3); r3 %= m3
    for _ in range(5): n2()
    for _ in range(4): n3()
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    vals = S[z2:5] + C[z3:4]
    if len(vals) != len(set(vals)): return 7
    seen = set(vals); u = 8
    while u < L - 1:
        n2(); n3(); d1 = S[u - 3]; d2 = C[u - 4]
        if d1 in seen or d2 in seen or d1 == d2: break
        seen.add(d1); seen.add(d2); u += 1
    return u
def cls(b, x):
    m = b - 1
    if x in (1, m): return 'triv'
    g = math.gcd(x * x, m); y = pow(x, 3, m); tau = y if y <= m // 2 else y - m
    if g == 4 and tau in (8, -8, 16, -16) and ((x ** 3 - tau) // m) % 4 == 0: return 'F'
    if g == 3 and tau in (9, -9): return 'G3'
    if g == 4 and tau in (8, -8, 16, -16, 24, -24, 32, -32): return "G4'"
    if g == 9 and tau in (27, -27): return 'G9'
    if g == 8 and tau in (64, -64): return 'G8'
    return 'other(g=%d,tau=%d)' % (g, tau)
for b in range(lo, hi + 1, step):
    if b % 5 == 1: continue
    m = b - 1; L = -(-b // 5)
    Jd = {}; Kd = {}
    for x in range(1, b):
        Jd[x] = Jfull(b, x, L); Kd[x] = Kfull(b, x, L)
    best = (0, None, None)
    for x in range(1, b):
        c = cls(b, x)
        if c in ('F', 'G3', "G4'", 'G9', 'G8', 'triv'): continue
        e = max(Jd[x], Kd[x])
        if e > best[0]: best = (e, x, c)
    # end-passing pairs: top K + top J
    Ks = sorted(((Kd[x], x) for x in Kd), reverse=True); Js = sorted(((Jd[x], x) for x in Jd), reverse=True)
    pairs = []
    for ka, a in Ks:
        if ka + Js[0][0] < L: break
        for jc, c in Js:
            if ka + jc < L: break
            if a != c: pairs.append((cls(b, a), cls(b, c)))
    from collections import Counter
    print(b, "L=%d" % L, "max non-named end %d (%.4f m, %.2f sqrt(m ln m)) x=%s %s" % (best[0], best[0] / m, best[0] / math.sqrt(m * math.log(m)), best[1], best[2]),
          "end-passing pairs:", dict(Counter(pairs)), flush=True)
