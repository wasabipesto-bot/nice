# Reading C: moduli, class digits (from the definitions), and the bound of Theorem B' implemented from its statement.
import sys, random, math, json
from fractions import Fraction as Fr

def is_prime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d = n-1; s = 0
    while d % 2 == 0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def factor(n):
    f = {}
    p = 2
    while p*p <= n and p < 10**6:
        while n % p == 0: f[p] = f.get(p,0)+1; n//=p
        p += 1 if p == 2 else 2
    if n > 1:
        assert is_prime(n), n
        f[n] = f.get(n,0)+1
    return f

def prime_near(t, mod3=2, avoid9=False):
    t |= 1
    while True:
        if is_prime(t) and (mod3 is None or t % 3 == mod3): return t
        t += 2

def cube_roots_prime(c, p):
    c %= p
    if p == 2: return [c]
    if p == 3: return [y for y in range(3) if (y**3 - c) % 3 == 0]
    if c == 0: return [0]
    if p % 3 == 2: return [pow(c, (2*p-1)//3, p)]
    if pow(c, (p-1)//3, p) != 1: return []
    if p % 9 == 4: r = pow(c, (2*p+1)//9, p)
    elif p % 9 == 7: r = pow(c, (p+2)//9, p)
    else:
        return [y for y in range(p) if (y**3-c) % p == 0] if p < 10**6 else None
    h = 2
    while pow(h, (p-1)//3, p) == 1: h += 1
    w = pow(h, (p-1)//3, p)
    return sorted({r, r*w % p, r*w*w % p})

def solve_pp(Q, tau, p, e, big):
    """all y mod p^e with Q y^3 == tau (mod p^e)"""
    if big:   # p large, e == 1, p prime to Q
        assert e == 1
        return cube_roots_prime(tau * pow(Q, -1, p), p)
    sols = [y for y in range(p) if (Q*y**3 - tau) % p == 0]
    mod = p
    for i in range(1, e):
        nm = mod*p
        sols = [y + t*mod for y in sols for t in range(p) if (Q*(y+t*mod)**3 - tau) % nm == 0]
        mod = nm
        if len(sols) > 20000: raise RuntimeError("blowup")
    return sols

def crt_all(parts):
    res = [(0,1)]
    for sols, mod in parts:
        new = []
        for r, M in res:
            for y in sols:
                # x = r mod M, x = y mod mod
                t = ((y - r) * pow(M, -1, mod)) % mod
                new.append((r + M*t, M*mod))
        res = new
    return [r for r, M in res]

CLASSES = [(2,1,8),(2,4,4),(3,1,9),(4,1,8),(4,1,16),(4,2,16),(5,1,25),(6,1,36),(7,1,49),(8,1,64),
           (9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)]

def class_digits(m, fm):
    """dict x -> list of (g,Q,tau,A) for x in a class of [S](a) with g = gcd(x^2, m)"""
    out = {}
    for (g, Q, at) in CLASSES:
        if m % g: continue
        gm = g*m
        fg = dict(fm)
        for p, e in factor(g).items(): fg[p] = fg.get(p,0)+e
        for tau in (at, -at):
            parts = []
            ok = True
            for p, e in fg.items():
                big = p > 10**6
                s = solve_pp(Q, tau, p, e, big)
                if s is None or not s: ok = False; break
                parts.append((s, p**e))
            if not ok: continue
            for r in crt_all(parts):
                x = r % gm
                if not (1 <= x <= m-1): continue
                if math.gcd(x*x, m) != g: continue
                num = Q*x**3 - tau
                assert num % gm == 0
                A = num // gm
                if math.gcd(Q, A) != 1: continue
                out.setdefault(x, []).append((g, Q, tau, A))
    return out

def divisors(fm):
    ds = [1]
    for p, e in fm.items():
        ds = [d*p**i for d in ds for i in range(e+1)]
    return ds

def centred(v, N):
    v %= N
    return v - N if v > N//2 else v   # |v| <= N/2

def bound_Bp(m, fm, x, g, Q, tau, A, ds=None):
    """Theorem B' as stated: min over divisors D and cases (i)-(iv). Returns (B, D, case) or (None,...)"""
    b = m+1; at = abs(tau); u = at//g
    Nmin = 2*(4*at+2)**2
    best = (None, None, None)
    for D in (ds or divisors(fm)):
        N = m//D
        if N < Nmin: continue
        N0 = N // math.gcd(N, g)
        a = Fr(4*at*b, m)
        w = centred(4*tau*Q*D, N)
        if w == 0 or abs(w) >= a: r = 1
        else: r = math.floor(a/abs(w)) + 1
        lamI = 6*r*Q*D
        QDodd = (Q*D) % 2 == 1
        lamH = None
        if QDodd:
            a2 = Fr(2*at*b, m)
            w2 = centred(tau*Q*D, N)
            if w2 == 0 or abs(w2) >= a2: r2 = 1
            else:
                t = math.floor(a2/abs(w2)) + 1
                r2 = t if t % 2 == 1 else t+1
            lamH = 3*r2*Q*D
        cands = []
        if math.gcd(N0, 2*u) == 1:
            cands.append((Fr(N0) + lamI, 'i'))
            if QDodd: cands.append((Fr(N0, 2) + max(lamI, lamH), 'ii'))
        if math.gcd(N0, u) == 1 and QDodd: cands.append((Fr(N0) + lamH, 'iii'))
        if u % 4 == 2 and N0 % 4 == 0 and math.gcd(N0, u) == 2:
            if A % 2 == 1: cands.append((Fr(N0, 4) + lamI, 'iv-odd'))
            elif QDodd: cands.append((Fr(N0, 2) + lamH, 'iv-even'))
        for B, c in cands:
            if best[0] is None or B < best[0]: best = (B, D, c)
    return best

def v(p, n):
    k = 0
    while n % p == 0: n//=p; k+=1
    return k

def in_table(cls, m, fm):
    """Theorem L table with the constants of Proposition L' (the five congruence-free additions of L+ included)."""
    g, Q, at = cls
    e, f = v(2, m), v(3, m)
    m6 = m // (2**e * 3**f)
    def GP(G):
        return m % G == 0 and is_prime(m//G)
    # Theorem L table (5 !| m, m !== 2 mod 4), with L' constants
    if cls == (3,1,9): return GP(3) or (m6 == 1 and f == 1)
    if cls == (4,1,8): return GP(4) or GP(8) or (m == 2**e)
    if cls == (4,1,16): return GP(4)
    if cls == (4,2,16):
        H = m // 2**e
        return GP(4) or GP(8) or (e >= 4 and H <= 2177)
    if cls == (7,1,49): return m % 7 == 0 and (m // 7) == 2**e
    if cls == (8,1,64): return False
    if cls in ((9,1,27),(9,3,27)):
        W = m // 3**f
        return (m // 9 == 2**e and f == 2) or (f >= 3 and W <= 2688)
    if cls == (9,1,54):
        W = m // 3**f
        return W <= 10560
    if cls == (9,2,27):
        H = m6
        return GP(9) or (f >= 2 and (e, f) != (0, 2) and H <= 2688)
    if cls == (9,2,54):
        W = m // 3**f
        return GP(9) or W <= 10560
    # Theorem L+ additions (5 | m or m == 2 mod 4)
    if cls == (2,1,8): return GP(2)
    if cls == (2,4,4): return GP(2) or GP(6) or GP(10)
    if cls == (5,1,25): return GP(5) or GP(10) or (m // 5 == 2**e)
    if cls == (6,1,36): return False
    return False

def lplus_g9_m2mod4(cls, m):
    # L+: classes with g = 9 at m == 2 mod 4: only m = 2*3^f*H with H <= H*
    return cls[0] == 9 and m % 4 == 2

if __name__ == '__main__':
    random.seed(16)
    mods = []   # (label, m)
    T = 12_000_000_000
    for G in (3,4,7,8,9,12):
        P = prime_near(T//G, 2); mods.append((f"{G}P", G*P))
    for G in (3,4,8,9):
        P = prime_near(T//G + 1000, 1); mods.append((f"{G}P(P=1mod3)", G*P))
    for (G, p1) in ((3,7),(3,13),(4,7),(4,3*1),(8,11),(9,7),(9,13),(4,11)):
        P = prime_near(T//(G*p1), 2); mods.append((f"{G}*{p1}*P", G*p1*P))
    for G in (3,4,8,9):
        s = int(math.isqrt(T//G))
        P1 = prime_near(s - 5000, 2); P2 = prime_near(s + 5000, 2)
        mods.append((f"{G}*P1*P2(1e10)", G*P1*P2))
    for G in (3,4,8,9,7):
        s = int(math.isqrt(10**12//G))
        P1 = prime_near(s - 3000, 2); P2 = prime_near(s + 3000, 2)
        mods.append((f"{G}*P1*P2(1e12)", G*P1*P2))
    # heavy family around the thresholds
    for H in (2171, 2177, 2179, 2183, 2187+2):
        e = 1
        while 2**e * H < 10_200_000_000: e += 1
        mods.append((f"2^{e}*{H}", 2**e*H))
    for W in (2683, 2687, 2689, 2693, 10559, 10561, 10556, 10564, 4*2687, 4*2689):
        f = 3
        while 3**f * W < 10_200_000_000: f += 1
        mods.append((f"3^{f}*{W}", 3**f*W))
    for (e, f, H) in ((10, 8, 2687), (10, 8, 2689), (4, 13, 2683), (4, 13, 2693), (0, 3, 0)):
        if H == 0: continue
        mm = 2**e * 3**f * H
        while mm < 10_200_000_000: mm *= 2; e += 1
        mods.append((f"2^{e}*3^{f}*{H}", mm))
    mods.append(("2^34", 2**34)); mods.append(("3*2^32", 3*2**32)); mods.append(("9*2^31", 9*2**31)); mods.append(("7*2^31", 7*2**31))
    mods.append(("3^21", 3**21))
    # 5 | m and m == 2 mod 4
    for G in (5, 10, 15, 20, 2, 6):
        P = prime_near(T//G, 2); mods.append((f"{G}P", G*P))
    def pri(lab):
        if '1e12' in lab: return 0
        if '1e10' in lab: return 1
        if lab.count('*') == 2 and '^' not in lab: return 2
        if lab.endswith('P') or 'P(' in lab: return 3 if lab[0] not in '256' and not lab.startswith('10') and not lab.startswith('15') and not lab.startswith('20') else 4
        return 5
    mods.sort(key=lambda lm: pri(lm[0]))
    # write jobs
    jobs = []; meta = []; est = 0
    for lab, m in mods:
        fm = factor(m)
        cd = class_digits(m, fm)
        xs = sorted(cd)
        if len(xs) > 8:
            byc = {}
            for x0 in xs:
                for rel in cd[x0]: byc.setdefault((rel[0], rel[1], abs(rel[2])), []).append(x0)
            pick = set()
            for c0 in sorted(byc): pick.update(random.sample(byc[c0], min(2, len(byc[c0]))))
            xs = sorted(pick)
        ds = divisors(fm)
        for x in xs:
            Bs = [bound_Bp(m, fm, x, *rel, ds=ds) for rel in cd[x]]
            Bv = [B for B, D, c in Bs if B is not None]
            L = (m + 1 + 4)//5
            nmax = L + 10 if not Bv else min(L + 10, max(-(-m//10), math.ceil(min(Bv))) + 20)
            passes = -(-(m+1)//14_000_000_000)
            est += 2*nmax*(passes + 3)
            jobs.append(f"{m} {x} {nmax}")
            meta.append({"label": lab, "m": m, "x": x, "rels": cd[x], "nmax": nmax,
                         "B": [(str(B), D, c) for B, D, c in Bs]})
    open(sys.argv[1], 'w').write("\n".join(jobs) + "\n")
    json.dump(meta, open(sys.argv[2], 'w'))
    import collections
    c = collections.Counter(mm['label'] for mm in meta)
    for lab, m in mods: print(lab, m, c[lab])
    print("jobs", len(jobs), "est step-units %.3g" % est)
