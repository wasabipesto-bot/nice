# PR 166 referee A: exact tests of the lemmas of NOTES.md that have small instances.
# Own code from the definitions; integers only except T5 (float sums, slack printed).
import sys, random
from math import gcd, isqrt, sqrt
from itertools import combinations
from collections import Counter, defaultdict

def pf(n):
    out, p = [], 2
    while p * p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out

def vp(n, p):
    if n == 0:
        return 10**9
    v = 0
    while n % p == 0:
        n //= p; v += 1
    return v

def gcd_list(xs):
    g = 0
    for x in xs:
        g = gcd(g, x)
    return g

# ---------- T1: selector identity (every admissible choice), one class mod M, M < B
def t1_one(b, B, Y, allchoices=True):
    y0 = min(Y); u = {y: 3 * (y - y0) for y in Y}
    G = gcd(b * B, gcd_list(u.values())); q = b * B // G; M = G // gcd(3, G)
    assert all((y - y0) % M == 0 for y in Y), ("class", b, B, Y)
    assert 1 <= M < B
    P = [p for p in pf(b) if q % p == 0]
    c = {p: b // p**vp(b, p) for p in P}
    assert sum(c.values()) <= b * b
    cand = {p: [y for y in Y if (u[y] // G) % p != 0] for p in P}
    assert all(cand[p] for p in P), ("no witness", b, B, Y)
    choices = [[]]
    for p in P:
        lst = cand[p] if allchoices else cand[p][:1]
        choices = [ch + [y] for ch in choices for y in lst]
        if len(choices) > 2000:
            choices = choices[:2000]
    for ch in choices:
        V = sum(c[p] * u[y] for p, y in zip(P, ch))
        assert gcd(b * B, V) == G, ("selector", b, B, Y, ch)
    return 1

def t1():
    n = 0
    rng = random.Random(166)
    for (b, s, Y) in [(30, 1, [2, 11, 27]), (30, 2, [4, 548, 629]), (6, 2, [0, 32]), (6, 2, [0, 16, 32])]:
        n += t1_one(b, b**s, Y)
    for b, s in [(6, 2), (6, 3), (12, 2), (30, 2), (2, 8), (3, 5), (9, 3), (10, 3), (4, 4), (210, 1), (210, 2), (2310, 1)]:
        B = b**s
        # every pair, when few
        if B <= 1500:
            for y in range(B):
                for z in range(y + 1, B):
                    n += t1_one(b, B, [y, z])
        # random sets of 2..6 columns, biased to share large prime-power factors
        for _ in range(20000):
            k = rng.randint(2, 6)
            base = rng.randrange(B)
            mods = [p**rng.randint(0, vp(b * B, p)) for p in pf(b)]
            Y = sorted({(base + rng.randrange(B) * rng.choice(mods)) % B for _ in range(k)})
            if len(Y) >= 2:
                n += t1_one(b, B, Y)
    print("T1 selector/class: sets tested", n, "failures 0")

# ---------- T2: local two-offset cube count at one prime
# z1 = T x + U, z2 = T x + V mod p^E, T = p^l * unit, E = e0 + 3l, x mod p^(E-l):
# every fibre of (z1^3, z2^3) mod p^E has size <= 3 p^(2j), j = v_p(V - U) (integer valuation, V != U).
def t2():
    tests = worst = 0
    for p in (2, 3, 5, 7, 13):
        for e0 in (1, 2, 3):
            for l in (0, 1, 2):
                E = e0 + 3 * l; N = p**E; nx = p**(E - l)
                if N > 3**7:
                    continue
                T = p**l * (1 if p == 2 else 2)          # p^l times a unit
                full = N * N * nx <= 2 * 10**6
                Us = range(N) if full else random.Random(p * 100 + E).sample(range(N), 20)
                for U in Us:
                    ds = range(1, N + 1) if full else random.Random(U).sample(range(1, 2 * N), 40)
                    for d in ds:
                        V = U + d
                        j = vp(d, p)
                        cnt = Counter((pow(T * x + U, 3, N), pow(T * x + V, 3, N)) for x in range(nx))
                        mx = max(cnt.values())
                        assert mx <= 3 * p**(2 * j), (p, e0, l, U, V, mx)
                        worst = max(worst, mx / (3 * p**(2 * min(j, E))))
                        tests += 1
    print("T2 local count: (p,E,l,U,V) cases", tests, "failures 0; largest fibre/(3p^(2j)) %.4f" % worst)

# ---------- T3: CRT count. x mod bT^2 with (Tx+U)^3, (Tx+V)^3 fixed mod bT^3: <= 3^w (V-U)^2 classes,
# sharper: <= 3^w prod_{p|b} p^(2 v_p(V-U)). T has primes dividing b.
def t3():
    tests = 0; worst = 0.0
    for b in (2, 3, 4, 6, 10, 12, 30):
        P = pf(b)
        for T in range(1, 13):
            if any(p not in P for p in pf(T)):
                continue
            mod = b * T**3; nx = b * T * T
            if nx * T > 4000:
                continue
            for U in range(0, T):
                for V in range(U + 1, U + T + 4):
                    d = V - U
                    part = 1
                    for p in P:
                        part *= p**vp(d, p)
                    cnt = Counter((pow(T * x + U, 3, mod), pow(T * x + V, 3, mod)) for x in range(nx))
                    mx = max(cnt.values())
                    assert mx <= 3**len(P) * part * part and mx <= 3**len(P) * d * d, (b, T, U, V, mx)
                    worst = max(worst, mx / (3**len(P) * part * part))
                    tests += 1
    print("T3 CRT count: (b,T,U,V) cases", tests, "failures 0; largest ratio %.4f" % worst)

# ---------- T4: two columns on real windows at small (b, s): the progression/grid claim
# In each window class (|X| >= 2) and each residue mod Q, the k = (x - x0)/Q lie in <= 2 classes mod D;
# T | 6 Q a D for every pair; |class|/Q-bound m/Q... and where b T^3 <= B the cubes are fixed mod bT^3.
def t4(sets):
    pairs = classes = 0
    for b, s in sets:
        B = b**s; bB2 = b * B * B
        xs = range(B, b * B)
        W = {}
        for y in range(B):
            W[y] = [((x * B + y)**3 // bB2) % B for x in xs]
        for y in range(B):
            for z in range(y + 1, B):
                delta, sigma = z - y, z + y
                g = gcd(3 * delta, b * B); Q = b * B // g; a = 3 * delta // g
                D = B // gcd(B, a * sigma)
                T = B // gcd(gcd(B, y), z)
                assert (6 * Q * a * D) % T == 0, (b, s, y, z)
                assert a * b < 3 * Q
                pairs += 1
                grp = defaultdict(list)
                for i, (w1, w2) in enumerate(zip(W[y], W[z])):
                    grp[(w1, w2)].append(B + i)
                for X in grp.values():
                    if len(X) < 2:
                        continue
                    classes += 1
                    K = defaultdict(set)
                    for x in X:
                        K[x % Q].add((x // Q) % D)
                    assert max(len(v) for v in K.values()) <= 2, (b, s, y, z, X)
                    if max(len(v) for v in K.values()) == 2:
                        MUT[0] += 1          # mutant "one class mod D" fails here
                    # count per residue class mod Q <= 2(1 + (b-1)B/(QD)) (the text's 3(...) is weaker)
                    per = Counter(x % Q for x in X)
                    Lk = -(-((b - 1) * B) // Q)
                    assert max(per.values()) <= 2 * (-(-Lk // D)), (b, s, y, z)
                    if b * T**3 <= B:
                        U, V = y * T // B, z * T // B
                        assert y * T % B == 0 and z * T % B == 0
                        mod = b * T**3
                        assert len({pow(T * x + U, 3, mod) for x in X}) == 1
                        assert len({pow(T * x + V, 3, mod) for x in X}) == 1
    print("T4 real two-column classes: sets", sets, "pairs", pairs, "classes with repeats", classes, "failures 0;",
          "mutant (<= 1 class of k mod D) fails in", MUT[0], "classes")

MUT = [0]

# ---------- T5: sum_{h<=j} sqrt(g_h gcd(h,q)) <= j*Gamma, q | bB, g_h = gcd(2, q/gcd(h,q))
def t5():
    tests = 0; slack = 1e9
    for b, s in [(2, 8), (6, 3), (12, 3), (30, 2), (210, 1), (2310, 1), (9, 3), (4, 4)]:
        bB = b * b**s
        Gam = sqrt(2)
        for p in pf(b):
            Gam *= 1 + p**-0.5
        divs = [d for d in range(1, min(bB, 10**5) + 1) if bB % d == 0]
        for q in divs:
            acc = 0.0
            for h in range(1, 3001):
                gh = gcd(h, q); qh = q // gh
                acc += sqrt(gcd(2, qh) * gh)
                slack = min(slack, h * Gam - acc)
            tests += 1
    print("T5 Gamma partial sums: q values", tests, "min slack (j*Gamma - sum) %.6f" % slack)

if __name__ == "__main__":
    which = sys.argv[1]
    if which == "t1": t1()
    if which == "t2": t2()
    if which == "t3": t3()
    if which == "t4": t4([(b, 1) for b in range(2, 14)] + [(b, 2) for b in range(2, 8)] + [(6, 3)])
    if which == "t5": t5()
