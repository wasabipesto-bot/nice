"""check2: Lemmas 1, 2, 3(c), Corollary 4' and Theorem 2's mass bound on exact digits of class words (Python big ints).
Own code from PROOF.md.  usage: python3 -I ck_lem.py nwords seed"""
import sys, random, math, cmath

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

TAUS = {3: (3, 1, (9, -9)), 8: (4, 1, (8, -8, 24, -24)), 9: (9, 2, (27, -27))}
def classes(G, m):
    g, q, ts = TAUS[G]; out = []
    for x in range(1, m):
        if math.gcd(x * x, m) == g and (q * x ** 3 - 0) % (g * m) in [t % (g * m) for t in ts]: out.append(x)
    return out

def digits(N, b):
    d = []
    while N: N, r = divmod(N, b); d.append(r)
    return d

def DT(T, z):
    s = math.sin(math.pi * z)
    if abs(s) < 1e-15: return 1.0
    return (math.sin(math.pi * T * z) / (T * s)) ** 2

def Fh(t):
    t = abs(t); return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0

nw = int(sys.argv[1]); rnd = random.Random(int(sys.argv[2]))
stats = dict(l1=0, l1bad=0, l3=0, l3bad=0, dt=0, dtmax=0.0, c4=0, c4max=0.0, ap=0, apbad=0, mass=0, massmax=0.0, words=0)
while stats['words'] < nw:
    G = rnd.choice((3, 8, 9)); M = rnd.randrange(150, 2500)
    while not isprime(M) or M <= 3: M += 1
    m = G * M; b = m + 1; L = -(-b // 5)
    K = classes(G, m)
    if len(K) < 2: continue
    a, c = rnd.sample(K, 2)
    w = rnd.randrange(max(9, L // 3), L // 2 + 1); u, v = (L - w, w) if rnd.random() < 0.5 else (w, L - w)
    n = sum(a * b ** k for k in range(v, L)) + sum(c * b ** k for k in range(v))
    stats['words'] += 1
    for p in (2, 3):
        N = n ** p; dg = digits(N, b)
        # m^p n^p = sum Z_e b^e
        T = {}
        terms = [(L, a), (v, c - a), (0, -c)]
        import itertools
        for comb in itertools.product(terms, repeat=p):
            e = sum(t[0] for t in comb); z = 1
            for t in comb: z *= t[1]
            T[e] = T.get(e, 0) + z
        assert sum(Z * b ** e for e, Z in T.items()) == m ** p * N
        exps = sorted(T)
        mp = m ** p
        def rho(k):
            return sum(Z * pow(b, e - k - 1, mp) for e, Z in T.items() if e > k) % mp
        def rho_form(k):
            return sum(Z * (1 + (e - k - 1) * m + (e - k - 1) * (e - k - 2) // 2 * m * m) for e, Z in T.items() if e > k) % mp
        for k in range(len(dg)):
            es = max(e for e in exps if e <= k)
            if k - es >= p + 1:
                r = rho(k)
                if r == 0: continue
                stats['l1'] += 1
                if r != rho_form(k) or b * r // mp != dg[k]: stats['l1bad'] += 1
        if p == 3:
            X = {}
            if u >= v: segs = [(v, 'X1'), (L + v, 'X5'), (2 * L, 'X7')]
            else: segs = [(v, 'X1'), (2 * v, 'X3'), (L + 2 * v, 'X7')]
            XF = dict(X1=3 * a * c * c - 2 * c ** 3, X7=3 * a * a * c - 2 * a ** 3, X5=a ** 3 + 3 * a * c * c - 6 * a * a * c, X3=c ** 3 - 6 * a * c * c + 3 * a * a * c)
            T1 = (w - 3) // 2; W = L - w; T2 = (W - 3) // 2; n2 = -(-T2 // 2)
            for lo, name in segs:
                Xv = XF[name]
                assert Xv == sum(Z for e, Z in T.items() if e > lo)
                assert not any(lo < e < lo + w for e in exps) and any(e == lo + w for e in exps)
                # Lemma 3(c): M (rho_{k+1} - rho_k) = -(X/G) m^2 (mod m^3), positions lo+4 .. lo+w-2
                for k in range(lo + 4, lo + w - 1):
                    stats['l3'] += 1
                    if (M * (rho(k + 1) - rho(k)) + (Xv // G) * m * m) % mp: stats['l3bad'] += 1
                # window Q, U(h)
                k0 = lo + T1 + 3
                ph = {kap: rho(k0 + kap) for kap in range(-T1 + 1, T1)}
                wT = {kap: (T1 - abs(kap)) / T1 ** 2 for kap in ph}
                if Xv % M == 0: continue
                d = math.gcd(Xv, m); rb = math.sqrt(m / d) / T1
                hs = [j * M for j in range(1, 2 * G)] + rnd.sample([h for h in range(1, 2 * m) if h % M], 40)
                for h in hs:
                    U = sum(wT[kap] * cmath.exp(2j * math.pi * ((h * ph[kap]) % mp) / mp) for kap in ph)
                    if h % M == 0:
                        stats['dt'] += 1; stats['dtmax'] = max(stats['dtmax'], abs(abs(U) - DT(T1, ((h // M) * Xv % (G * m)) / (G * m))))
                    else:
                        stats['c4'] += 1; stats['c4max'] = max(stats['c4max'], abs(U) / rb)
        if p == 2:
            # Lemma 2 on the longer end's window and the mass bound of [X5.5]
            W = L - w; T2 = (W - 3) // 2; n2 = -(-T2 // 2)
            if u >= v: P = list(range(L + v + 3, L + v + 2 * T2 + 2)); sig = a * a
            else: P = list(range(3, 2 * T2 + 2)); sig = -c * c
            B = sig % m
            ls = []
            for k in P:
                r = rho(k); Nk = r // m; assert r % m == B
                y = Nk + (1 if Nk + B >= m else 0); l = (Nk + B) % m
                stats['ap'] += 1
                if y != dg[k] or (y - (-B + l)) % b: stats['apbad'] += 1
                ls.append(l)
            if any((ls[i + 1] - ls[i] + B) % m for i in range(len(ls) - 1)): stats['apbad'] += 1
            # mass bound with the median split when the window is collision-free
            ys = [dg[k] for k in P]
            if len(set(ys)) == len(ys) and T2 >= 2:
                kc = P[len(P) // 2]; idx = {k: i for i, k in enumerate(P)}
                ai = [ls[idx[kc + i]] for i in range(T2)]; bj = [(j * (-B)) % m for j in range(T2)]
                sa = sorted(range(T2), key=lambda i: ai[i]); sb = sorted(range(T2), key=lambda j: bj[j])
                I = sa[T2 - n2:]; J = sb[:n2]
                if not min(ai[i] for i in I) >= max(bj[j] for j in J): I = sa[:n2]; J = sb[T2 - n2:]
                from collections import Counter
                law = Counter(kc + i - j for i in I for j in J); nn = sum(law.values())
                if b > 2000: continue
                tot = 0.0
                for h in range(-2 * b + 1, 2 * b):
                    Vh = sum(cnt * cmath.exp(-2j * math.pi * h * dg[p_] / b) for p_, cnt in law.items()) / nn
                    tot += Fh(h / b) * abs(Vh)
                stats['mass'] += 1; stats['massmax'] = max(stats['massmax'], tot / (b / n2))
print(stats)
