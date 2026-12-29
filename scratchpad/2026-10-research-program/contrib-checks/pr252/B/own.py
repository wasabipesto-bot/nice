# Referee B, pull request 252: own exact-integer check of the per-value statement, written from the join's
# definitions (dig, lowDigits, rootLen, joinWindow of the outside statement files) and from W3/C4-FW.md.
# Standard library only. Direct cubing of n = x*b^s + Y for every window. Usage: python3 own.py CASE [SEED]
import sys, random

def dig(b, x, i): return x // b**i % b
def rootLen(b): return (b + 3) // 5
def joinWindow(b, x, y):
    s = rootLen(b) // 2
    n = x * b**s + y
    c = n**3 // b**rootLen(b)
    out = []
    for _ in range(s):
        c, d = divmod(c, b); out.append(d)
    return out
def lowDigits(b, x, k): return [dig(b, x, i) for i in range(k)]
def gcd(a, c):
    while c: a, c = c, a % c
    return a

def least_split(p, Q, s):
    b = p*Q; d = 0
    while not (b * p**(2*s) <= Q**d * p**(3*d)): d += 1
    return d

def crt(r1, m1, r2, m2):
    # x = r1 mod m1, x = r2 mod m2, gcd = 1
    t = ((r2 - r1) * pow(m1, -1, m2)) % m2
    return r1 + m1*t

CASES = {'45': (2,45,9), '65': (2,65,13), '85': (2,85,17), '95': (2,95,19)}
# per case: (number of h0 classes, number of Q coordinates, r values); every e of the class always
BUDGET = {'45': (512, 3), '65': (48, 3), '85': (6, 2), '95': (3, 2)}

def main():
    key = sys.argv[1]; seed = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    rnd = random.Random(seed)
    p, Q, s = CASES[key]; b = p*Q; B = b**s
    assert b == 10*s and rootLen(b) == 2*s and gcd(p, 3*Q) == 1
    dl = least_split(p, Q, s); m = s - 3*dl; k = s - dl
    assert 3*dl <= s and b * p**(2*s) <= Q**dl * p**(3*dl)
    P = p**(2*s); V = p**(s+m); R = Q**(2*dl); M = P*R; F = p**(3*dl)
    nh0, nc = BUDGET[key]
    work = (p**m) * nh0 * nc * 2 * F
    assert work <= 12_000_000, work          # size limit
    print(f"case p={p} Q={Q} s={s} b={b} delta={dl} m={m} k={k} V=p^{s+m} fibre={F} work={work}")
    y = rnd.randrange(1, b**3) | 1
    while gcd(y, p) != 1: y += 1
    a = (Q**dl * y) % p**s + p**s * rnd.randrange(p**s)
    assert a < P and (a - Q**dl*y) % p**s == 0
    # alphabets
    letters = list(range(b))
    bins = {r: [d for d in letters if d % Q == r] for r in range(Q)}
    A_all = set(letters)
    A_one = set(rnd.choice(bins[r]) for r in range(Q))
    A_uneq = set()
    for r in range(Q):
        A_uneq |= set(rnd.sample(bins[r], rnd.choice([1, p])))
    A_hole = set(A_uneq); hole = rnd.randrange(Q); A_hole -= set(bins[hole])
    A_empty = set()
    alphas = [('all', A_all), ('one', A_one), ('uneq', A_uneq), ('hole', A_hole), ('empty', A_empty)]
    def Lof(A): return min(sum(1 for d in bins[r] if d in A) for r in range(Q))
    Ls = {n: Lof(A) for n, A in alphas}
    print("L per alphabet:", Ls, "| uneq bin sizes:", sorted(set(sum(1 for d in bins[r] if d in A_uneq) for r in range(Q))))
    E_all = [a + P*j for j in range(p**m)]          # every admissible e: e < P*p^m, e = a mod P
    def W(e, h): return Q**m * (e + p**s * Q**dl * h)**3 // P
    def lowerOK(e, h0, A): return all(dig(b, W(e, h0), i) in A for i in range(m))
    def resid_u(e, r):
        us = [u for u in range(b-1) if (Q**k * (e + P*p**m*u) - r) % (b-1) == 0]
        return us
    h0s = list(range(V)) if nh0 >= V else [rnd.randrange(V) for _ in range(nh0)]
    rs = [0, rnd.randrange(b-1)]
    fails = 0; stats = {}
    choices_count = {n: {} for n, _ in alphas}
    for r in rs:
        for e in E_all:
            us = resid_u(e, r)
            assert len(us) == 1, ("uniqueness among u<b-1", e, r, us)   # exactly one
            u = us[0]; eta = e + P*p**m*u; Y = Q**k * eta
            # least u >= 0 (step (4)) is this one
            assert all((Q**k*(e+P*p**m*v) - r) % (b-1) for v in range(u))
            ok_base = Y < B and (Y - r) % (b-1) == 0 and gcd(p, eta) == 1
            lw = all(Y**d % B == (Q**s*y)**d % B for d in range(2, 7))
            if not (ok_base and lw): print("BASE FAIL", e, r, u); fails += 1
            # mutant: u + (b-1) has the residue; does it still fit?
            Y2 = Q**k*(eta + P*p**m*(b-1))
            stats.setdefault('u+(b-1) fits Y<B', [0, 0])[0 if Y2 < B else 1] += 1
            for h0 in h0s:
                for ci in range(nc):
                    c = [0, R-1][ci] if ci < 2 else rnd.randrange(R)
                    hb = crt(h0 % V, V, c % R, R)
                    h = hb + V*R*rnd.randrange(F)       # arbitrary top digits; h < M
                    assert h < M
                    base = crt(h % V, V, h % R, R)
                    cnt = {n: 0 for n, _ in alphas}
                    wl = [dig(b, W(e, h0), i) for i in range(m)]
                    for j in range(F):
                        H = base + V*R*j
                        w = joinWindow(b, H, Y)
                        if j < 4:   # translation and zone-L locality spot checks
                            t = rnd.randrange(1, 10**6)
                            assert joinWindow(b, H + t*M, Y) == w
                        assert wl == w[:m], "zone L not local"
                        for n, A in alphas:
                            if all(d in A for d in w): cnt[n] += 1
                    for n, A in alphas:
                        L = Ls[n]; lok = lowerOK(e, h0, A)
                        if ci == 0 and r == rs[0]:
                            choices_count[n].setdefault(h0, 0)
                            if lok: choices_count[n][h0] += 1
                        passes = ok_base and lw and cnt[n] >= L**(3*dl)
                        key2 = (n, 'lowerOK' if lok else 'notOK')
                        st = stats.setdefault(key2, [0, 0, None, None])
                        st[0] += 1; st[1] += passes
                        st[2] = cnt[n] if st[2] is None else min(st[2], cnt[n])
                        st[3] = cnt[n] if st[3] is None else max(st[3], cnt[n])
                        if lok and not passes:
                            print("PER_VALUE FAIL", n, e, h0, c, r, cnt[n], L); fails += 1
                        if (not lok) and L > 0 and passes:
                            print("CONVERSE FAIL", n, e, h0, c, r, cnt[n], L); fails += 1
                        # mutant L^(3delta+1)
                        if lok and L > 0 and cnt[n] < L**(3*dl+1):
                            stats.setdefault(('mutant L^(3d+1) fails', n), 0)
                            stats[('mutant L^(3d+1) fails', n)] += 1
    print("per (alphabet, lowerOK): [instances, passes, min count, max count] ; L^(3delta) =",
          {n: Ls[n]**(3*dl) for n, _ in alphas})
    for kk, v in sorted(stats.items(), key=str): print(" ", kk, v)
    for n, _ in alphas:
        vals = choices_count[n].values()
        print(f"  choices[{n}]: min {min(vals)} max {max(vals)} over {len(vals)} h0; L^m = {Ls[n]**m}; p^m = {p**m}")
    # mutant: class of e mod p^(2s-1): e' = e + p^(2s-1) is e for the admissible a' = a + p^(2s-1) mod P
    a2 = (a + p**(2*s-1)) % P
    print("  mutant class mod p^(2s-1): a' =", "admissible" if (a2 - Q**dl*y) % p**s == 0 else "NOT admissible")
    print("FAILS", fails)

main()
