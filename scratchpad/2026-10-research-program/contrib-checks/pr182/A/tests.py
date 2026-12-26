"""Referee A, PR 182: exact tests of the finite steps (own code, stdlib only)."""
import cmath, itertools, math, random, sys
from fractions import Fraction as Fr

rng = random.Random(1822)
fails = {}
count = {}
def ok(name, cond):
    count[name] = count.get(name, 0) + 1
    if not cond:
        fails[name] = fails.get(name, 0) + 1

def digs(x, b, w):            # index 0 = most significant
    return [x // b**(w-1-i) % b for i in range(w)]

# A. match condition: y' = y + t + c (mod Q), c in {0,1} carry from below the grid.
#    Equal digit at i  =>  t_i in {0, b-1}.  Mutant: t_i == 0 only (must fail somewhere).
mutA = 0
for b in range(2, 11):
    w = 3 if b <= 6 else 2
    Q = b**w
    for y in range(Q):
        dy = digs(y, b, w)
        for t in range(Q):
            dt = digs(t, b, w)
            for c in (0, 1):
                dz = digs((y + t + c) % Q, b, w)
                for i in range(w):
                    if dz[i] == dy[i]:
                        ok("A match digit in {0,b-1}", dt[i] in (0, b-1))
                        if dt[i] != 0:
                            mutA += 1
    # measure of S for every J: exactly 2^g b^(w-g) cells
    for g in range(w+1):
        for J in itertools.combinations(range(w), g):
            cells = sum(all(digs(t, b, w)[i] in (0, b-1) for i in J) for t in range(Q))
            ok("A |S| = Q(2/b)^g", cells == 2**g * b**(w-g))
ok("A mutant zero-only fails", mutA > 0)

# B. (3) per branch and cell: count of class members n in [N/b, 2N] with
#    floor(T(n)+xi)=j and floor(Q{T(n)+xi})=cell is <= 1 + bN/(WQ); also the identity for T.
mutB = 0
for (b, L, a, D) in [(4, 5, 2, 1), (5, 4, 2, 1), (6, 4, 2, 6), (7, 3, 1, 1), (8, 3, 1, 8), (10, 3, 1, 1)]:
    N, Q, d = b**L, b**(L-a), b-1
    for h in (1, 2, 3):
        u = D*h; s = d*u; W = 3*s
        for xi in (Fr(0), Fr(1, 3), Fr(5, 7)):
            cnt = {}
            for n in range(-(-N // b), 2*N + 1):
                Tn = Fr((n+s)**3 - n**3, N*N)
                ok("B T identity", Tn == W*((Fr(2*n+s, 2*N))**2 + Fr(s*s, 12*N*N)))
                ok("B slope identity", (n+s)**3 - n**3 == u*(3*d*n*n + 3*d*d*u*n + d**3*u*u))
                x = Tn + xi
                j = math.floor(x); t = x - j
                # root: (n + s/2)/N = Z_h(j+t)
                ok("B root", (Fr(2*n+s, 2*N))**2 == (j + t - xi)/W - Fr(s*s, 12*N*N))
                key = (n % d, j, math.floor(Q*t))
                cnt[key] = cnt.get(key, 0) + 1
            mx = max(cnt.values())
            ok("B cell count <= 1+bN/(WQ)", (mx - 1)*W*Q <= b*N)
            if (mx - 1)*W*Q > N: mutB += 1
ok("B mutant without b fails", mutB > 0)

# C. averaged gcd: sum_{h<=H} gcd(Dh,m) <= D H tau(m); mutant: <= D H.
def tau(m): return sum(1 for e in range(1, m+1) if m % e == 0)
mutC = 0
for D in (1, 2, 3, 4, 6, 12):
    for H in range(1, 41):
        for m in range(1, 241):
            S = sum(math.gcd(D*h, m) for h in range(1, H+1))
            ok("C gcd sum", S <= D*H*tau(m))
            ok("C gcd(Dh,m) <= D gcd(h,m)", all(math.gcd(D*h, m) <= D*math.gcd(h, m) for h in range(1, H+1)))
            if S > D*H: mutC += 1
ok("C mutant without tau fails", mutC > 0)

# D. cube lemma in Z/G: #{(x,r_1..r_l): all corners in X} >= G^(l+1) nu^(2^l), nu = |X|/G.
#    Exhaustive l=2 for G<=9; random l=2,3 for G up to 40. Mutant: exponent l+1 instead of 2^l.
def cubes(X, G, l):
    Xs = set(X); tot = 0
    for x in range(G):
        for rs in itertools.product(range(G), repeat=l):
            if all((x + sum(r for i, r in enumerate(rs) if m >> i & 1)) % G in Xs for m in range(2**l)):
                tot += 1
    return tot
mutD = 0
for G in range(2, 10):
    for mask in range(1, 2**G):
        X = [i for i in range(G) if mask >> i & 1]
        c = cubes(X, G, 2)
        ok("D cube l=2 exhaustive", c * G**3 >= len(X)**4)   # c/G^3 >= (|X|/G)^4
for _ in range(60):
    l = rng.choice([2, 3]); G = rng.randint(10, 22) if l == 2 else rng.randint(8, 13)
    X = [i for i in range(G) if rng.random() < rng.choice([.2, .4, .6])] or [0]
    c = cubes(X, G, l)
    ok("D cube random", c * G**(2**l) >= len(X)**(2**l) * G**(l+1))   # c/G^(l+1) >= nu^(2^l)
    if c < len(X)**(l+1):                                               # mutant: c/G^(l+1) >= nu^(l+1)
        mutD += 1
ok("D mutant nu^(l+1) fails", mutD > 0)

# E. lift: X inside block [0,R0) of Z/4R0; every cube with all corners in X lifts to an integer cube.
for R0 in range(2, 7):
    G = 4*R0
    for _ in range(30):
        X = [i for i in range(R0) if rng.random() < .6] or [0]
        Xs = set(X)
        for x in X:
            for rs in itertools.product(range(G), repeat=2):
                cs = [(x + sum(r for i, r in enumerate(rs) if m >> i & 1)) % G for m in range(4)]
                if all(cc in Xs for cc in cs):
                    lifts = [cs[1 << i] - x for i in range(2)]          # signed differences of block points
                    ok("E lift", all(cs[m] == x + sum(lifts[i] for i in range(2) if m >> i & 1) for m in range(4)))

# F. unit digit: #{t in [0,b): 2ct + v = 0 mod b} <= 2 (gcd(c,b)=1); mutant <= 1 fails for even b.
mutF = 0
for b in range(2, 41):
    for c in range(1, b):
        if math.gcd(c, b) != 1: continue
        for v in range(b):
            k = sum((2*c*t + v) % b == 0 for t in range(b))
            ok("F <=2 preimages", k <= 2)
            if k > 1: mutF += 1
ok("F mutant <=1 fails", mutF > 0)

# G. per-pattern linearity behind (4): y = digits u (grid, tail ignored), t digits, carry-in from below cin.
#    For a fixed carry pattern (all carries), the phase difference sum c_i[(digit of y+t)^2 - u_i^2] minus
#    sum A_i u_i with A_i = 2 c_i (t_i + nu_i) is constant mod b on the pattern set.
#    Majorant: |factor_i(m)| (1+|r_i|) bounded, r_i = centred(m_i - A_i), m digit i from the low end.
worst = 0.0
for b in (3, 4, 5, 6, 7, 8):
    w = 3; Q = b**w
    cs = [rng.randrange(b) for _ in range(w)]
    for t in range(Q):
        dt = digs(t, b, w)
        for cin in (0, 1):
            groups = {}
            for y in range(Q):
                du = digs(y, b, w); carry = cin; nus = [0]*w; outs = [0]*w; newd = [0]*w
                for i in reversed(range(w)):
                    nus[i] = carry
                    tot = du[i] + dt[i] + carry
                    newd[i] = tot % b; carry = tot // b; outs[i] = carry
                pat = (tuple(nus), tuple(outs))
                diff = sum(cs[i]*(newd[i]**2 - du[i]**2) for i in range(w))
                lin = sum(2*cs[i]*(dt[i] + nus[i])*du[i] for i in range(w))
                groups.setdefault(pat, set()).add((diff - lin) % b)
            for pat, vals in groups.items():
                ok("G linear per pattern", len(vals) == 1)
    # majorant of one digit factor with interval restriction and real offset of the low digits
    for A in range(b):
        for lo in range(b):
            for hi in range(lo, b):
                for mfull in range(b*b):
                    i = 1; mi = mfull // b % b
                    fac = abs(sum(cmath.exp(2j*math.pi*(A - mfull/b**i)*v/b) for v in range(lo, hi+1)))/b
                    r = (mi - A) % b
                    r = r - b if r > b//2 else r
                    worst = max(worst, fac*(1+abs(r)))
ok("G majorant constant <= 3", worst <= 3.0)

print("checks:", sum(count.values()), "failures:", sum(fails.values()))
for k in sorted(count):
    print(f"{k}: {count[k]} checks, {fails.get(k, 0)} failures")
print("G worst factor*(1+|r|):", round(worst, 4))
print("mutant hits: A", mutA, "B", mutB, "C", mutC, "D", mutD, "F", mutF)
