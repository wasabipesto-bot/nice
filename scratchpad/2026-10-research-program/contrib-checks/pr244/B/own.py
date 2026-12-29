#!/usr/bin/env python3
"""Referee B, PR 244: own exact count from the RECORDED definitions (C4.36 sec 4, 5.1; C4.50 sec 1, 3).

Words: naturals x < b^h with x == C (mod R^h), digits units first, d_j(x) = floor(x/b^j) mod b; position h-1 is the
last letter. Reference pair = two independent words in W_{n+1}(A), W_{n+1}(B).
Event H (full words): top digit of first word = z; all 2(n+1) letters distinct and in S; the two length-n prefixes
(low n digits) avoid F. Everything by brute force over full words; G, a, X, Y separately; then the identity
H = sum over G of N(x,y), the sandwich, full_hit, and mutants.
Python standard library only. Size guard: a case with more than MAXPAIRS full pairs is skipped.
"""
import sys, random, math

MAXPAIRS = 4_000_000
QS = [1.0, 0.9, 0.75, 0.5, 0.3]


def digs(x, b, m):
    out = []
    for _ in range(m):
        out.append(x % b)
        x //= b
    return out


def mask(ds):
    m = 0
    for d in ds:
        m |= 1 << d
    return m


def windows(p, R, n):
    """C4.50 Windows p R n k t for some k, t (natural subtraction); M = R^(n+1), T = b^n."""
    b = p * R
    M = R ** (n + 1)
    T = b ** n
    for k in range(n + 1):
        for t in range(n + 1):
            if 2 * M <= T and M * p ** (n - k) <= T and M <= b ** (n - t) and M * p ** (n - t) <= b ** (n - k):
                return (k, t)
    return None


def bins(p, R, S):
    b = p * R
    cnt = [0] * R
    for d in S:
        if d < b:
            cnt[d % R] += 1
    return min(cnt), max(cnt), cnt


def case(p, R, n, S, F, z, A, B, stats_only=False):
    b = p * R
    M1 = R ** (n + 1)
    Mn = R ** n
    T = b ** n
    Sm = mask([d for d in S if d < b])
    Fm = mask([d for d in F if d < 4 * b])  # letters >= b in F are irrelevant to digits but count in |F|
    Fsize = len(F)
    # classes
    WA = list(range(A % M1, b ** (n + 1), M1))
    WB = list(range(B % M1, b ** (n + 1), M1))
    if len(WB) > MAXPAIRS:
        return None
    # --- brute force H over full words (and mutant counts that need full words)
    firsts = [u for u in WA if digs(u, b, n + 1)[n] == z]
    if len(firsts) * len(WB) > MAXPAIRS:
        return None
    info_first = []
    for u in firsts:
        ds = digs(u, b, n + 1)
        info_first.append((u, ds, mask(ds), len(set(ds)) == n + 1, mask(ds[:n])))
    info_second = []
    for v in WB:
        ds = digs(v, b, n + 1)
        info_second.append((v, ds, mask(ds), len(set(ds)) == n + 1, mask(ds[:n])))
    H = 0
    Hset = set()
    H_eq = 0  # pairs whose two last offsets coincide
    H_F2 = 0  # pairs whose second last digit lies in F
    H_mut2a = 0  # second last digit also avoids F
    for (u, du, mu, iu, pu) in info_first:
        if not iu or (mu & ~Sm) or (pu & Fm):
            continue
        for (v, dv, mv, iv, pv) in info_second:
            if not iv or (mv & ~Sm) or (pv & Fm) or (mu & mv):
                continue
            H += 1
            Hset.add((u, v))
            if dv[n] % R == z % R:
                H_eq += 1
            if (Fm >> dv[n]) & 1:
                H_F2 += 1
            else:
                H_mut2a += 1
    # --- prefix classes per the record
    X = [x for x in range(b ** n) if (x + T * z) % M1 == A % M1]
    Y = list(range(B % Mn, T, Mn)) if n > 0 else [0]
    def good(w):
        ds = digs(w, b, n)
        return len(set(ds)) == n and not (mask(ds) & ~Sm)
    Xp = [x for x in X if good(x)]
    Yp = [y for y in Y if good(y)]
    a = len(Xp) * len(Yp)
    zm = 1 << z
    G = 0
    sumN = 0
    sumN_fixedbin = 0
    Gset_completed = set()
    Ylist = []
    for y in Yp:
        dy = digs(y, b, n)
        my = mask(dy)
        comp = [d for d in range(b) if (y + T * d) % M1 == B % M1]  # completion set, recorded constraint
        offs = set(d % R for d in comp)
        Ylist.append((y, my, comp, offs))
    for x in Xp:
        mx = mask(digs(x, b, n))
        if mx & Fm:
            continue
        for (y, my, comp, offs) in Ylist:
            if (my & Fm) or (mx & my):
                continue
            G += 1
            blocked = mx | my | zm
            for d in comp:
                if (Sm >> d) & 1 and not (blocked >> d) & 1:
                    sumN += 1
                    Gset_completed.add((x + T * z, y + T * d))
            for d in range(B % R, b, R):
                if (Sm >> d) & 1 and not (blocked >> d) & 1:
                    sumN_fixedbin += 1
    # mutant: completion constraint mod R^n for both words (full-word count)
    H_mut3 = 0
    WA3 = [u for u in range(A % Mn if n > 0 else 0, b ** (n + 1), Mn if n > 0 else 1) if digs(u, b, n + 1)[n] == z]
    WB3 = list(range(B % Mn if n > 0 else 0, b ** (n + 1), Mn if n > 0 else 1))
    if len(WA3) * len(WB3) <= MAXPAIRS:
        i2 = []
        for v in WB3:
            ds = digs(v, b, n + 1)
            if len(set(ds)) == n + 1 and not (mask(ds) & ~Sm) and not (mask(ds[:n]) & Fm):
                i2.append(mask(ds))
        for u in WA3:
            ds = digs(u, b, n + 1)
            if len(set(ds)) == n + 1 and not (mask(ds) & ~Sm) and not (mask(ds[:n]) & Fm):
                mu = mask(ds)
                H_mut3 += sum(1 for mv in i2 if not (mu & mv))
    else:
        H_mut3 = None
    L, U, cnt = bins(p, R, S)
    K = n * n + 5 * n * Fsize + 2 * n + 1
    XY = len(X) * len(Y)
    W = windows(p, R, n)
    r = dict(p=p, R=R, n=n, z=z, A=A, B=B, S=len(S), F=Fsize, L=L, U=U, X=len(X), Y=len(Y), a=a, G=G, H=H,
             eq=H_eq, F2=H_F2, win=W)
    r["bij"] = (Hset == Gset_completed) and (H == sumN)
    r["sand_lo"] = G * L <= H + G * (2 * n + 1)
    r["sand_hi"] = H <= G * U
    r["ploss"] = p * (a - G) <= (n * n + 5 * n * Fsize) * XY and G <= a
    r["fh_lo"] = a * L <= H + K * XY
    r["fh_hi"] = H <= a * U
    # mutants (True = mutant inequality holds; a mutant "fails" when False)
    r["m1_2n"] = G * L <= H + G * (2 * n)
    r["m2a_lo"] = a * L <= H_mut2a + K * XY
    r["m2a_sand"] = G * L <= H_mut2a + G * (2 * n + 1)
    r["m2b_lo"] = a * L <= 0 + K * XY
    r["m3_hi"] = None if H_mut3 is None else (H_mut3 <= a * U and H_mut3 <= G * U)
    r["m4_id"] = sumN_fixedbin == H
    r["m4_bounds"] = (G * L <= sumN_fixedbin + G * (2 * n + 1)) and (sumN_fixedbin <= G * U)
    r["m5_no2n1"] = a * L <= H + (n * n + 5 * n * Fsize) * XY
    r["m6_c1"] = a * L <= H + (n * n + 1 * n * Fsize + 2 * n + 1) * XY
    r["m7_p"] = a * p <= H + K * XY
    r["m8_UL"] = H <= a * L
    # slack of the lower bound, in units of XY: (H + K XY - a L)/XY
    r["content"] = a * L > K * XY
    r["slack"] = (H + K * XY - a * L) / XY if XY else None
    r["need"] = (a * L - H) / XY if XY else None  # actual loss coefficient needed
    return r


def gen_cases(seed, count, plist):
    rng = random.Random(seed)
    out = []
    while len(out) < count:
        p, R, nmax = rng.choice(plist)
        n = rng.randint(0, nmax)
        b = p * R
        q = rng.choice(QS)
        S = set(d for d in range(b) if rng.random() < q)
        if rng.random() < 0.3:
            S.discard(0)
        if rng.random() < 0.2:
            S.add(b + rng.randint(0, 5))  # a letter >= b, irrelevant to digits
        Sd = sorted(d for d in S if d < b)
        if not Sd:
            continue
        z = rng.choice(Sd)
        F = {z}
        fsize = rng.choice([0, 1, 2, n, n + 2, 2 * n + 3])
        for _ in range(fsize):
            F.add(rng.randrange(b + 3))
        M1 = R ** (n + 1)
        A = rng.randrange(3 * M1)
        B = rng.randrange(3 * M1)
        if rng.random() < 0.25:  # force the second word's natural offset family near z (equal offsets frequent)
            B = (A + rng.randrange(M1)) % (3 * M1)
        out.append((p, R, n, frozenset(S), frozenset(F), z, A, B))
    return out


KEYS_OK = ["bij", "sand_lo", "sand_hi", "ploss", "fh_lo", "fh_hi"]
KEYS_MUT = ["m1_2n", "m2a_lo", "m2a_sand", "m2b_lo", "m3_hi", "m4_id", "m4_bounds", "m5_no2n1", "m6_c1", "m7_p",
            "m8_UL"]


def summarize(rows, label):
    print("==", label, "cases:", len(rows))
    nw = [r for r in rows if r["win"] is not None]
    print("   with Windows:", len(nw), " n=0:", sum(r["n"] == 0 for r in rows), " a=0:", sum(r["a"] == 0 for r in rows),
          " L<U:", sum(r["L"] < r["U"] for r in rows), " eq>0:", sum(r["eq"] > 0 for r in rows),
          " F2>0:", sum(r["F2"] > 0 for r in rows), " |F|>n:", sum(r["F"] > r["n"] for r in rows),
          " lower bound has content (aL > K|X||Y|):", sum(r["content"] for r in rows), "(with Windows:", sum(r["content"] for r in nw), ")")
    for k in KEYS_OK:
        bad = [r for r in rows if r[k] is False]
        badw = [r for r in nw if r[k] is False]
        print("   %-9s false in %d cases (%d with Windows)" % (k, len(bad), len(badw)))
        for r in badw[:3]:
            print("      e.g.", {kk: r[kk] for kk in ["p", "R", "n", "z", "A", "B", "L", "U", "X", "Y", "a", "G", "H"]})
    for k in KEYS_MUT:
        bad = [r for r in rows if r[k] is False]
        badw = [r for r in nw if r[k] is False]
        print("   mutant %-9s fails in %d cases (%d with Windows)" % (k, len(bad), len(badw)))
    if nw:
        mx = max((r["need"] / (r["n"] ** 2 + 5 * r["n"] * r["F"] + 2 * r["n"] + 1)) for r in nw if r["X"] * r["Y"])
        print("   max over Windows cases of (aL - H)/(K |X||Y|):", round(mx, 4))


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "random"
    if mode == "random":
        plist = [(2, 1, 4), (3, 1, 3), (5, 1, 2), (3, 2, 2), (5, 2, 2), (2, 3, 3), (7, 2, 2), (5, 4, 1), (7, 4, 1),
                 (5, 6, 1), (7, 6, 1), (9, 2, 2), (11, 2, 1), (13, 1, 2), (3, 4, 2), (5, 3, 2),
                 (23, 1, 1), (13, 2, 1), (17, 3, 1), (11, 4, 1), (13, 6, 1), (31, 1, 1), (19, 4, 1)]
        rows = []
        for c in gen_cases(int(sys.argv[2]) if len(sys.argv) > 2 else 1, int(sys.argv[3]) if len(sys.argv) > 3 else 400, plist):
            r = case(*c)
            if r is not None:
                rows.append(r)
        summarize(rows, "random coprime")
    elif mode == "outside":
        rng = random.Random(7)
        # gcd(p, R) > 1
        rows = []
        for c in gen_cases(11, 300, [(2, 2, 2), (3, 3, 1), (2, 4, 2), (4, 2, 2), (6, 4, 1), (6, 3, 1), (4, 6, 1)]):
            r = case(*c)
            if r is not None:
                rows.append(r)
        summarize(rows, "gcd(p,R)>1")
        # z not in S, and z in S minus F
        rows1, rows2 = [], []
        for (p, R, n, S, F, z, A, B) in gen_cases(12, 300, [(3, 1, 3), (5, 2, 2), (3, 2, 2), (7, 2, 1), (5, 1, 2)]):
            rows1.append(case(p, R, n, S - {z}, F, z, A, B))
            F2 = F - {z}
            rows2.append(case(p, R, n, S, F2, z, A, B))
        summarize([r for r in rows1 if r], "z not in S")
        summarize([r for r in rows2 if r], "z in S minus F")
    elif mode == "win":
        QS[:] = [1.0, 1.0, 0.95, 0.9]
        # the only (p, R > 1, n) with Windows reachable by full enumeration (searched R <= 8, p < 40), plus R = 1
        plist = [(3, 2, 6), (5, 2, 4), (9, 2, 3), (7, 1, 3), (11, 1, 2), (5, 1, 4)]
        rows = []
        cs = []
        for (pp, RR, nn) in plist:
            cs += [c for c in gen_cases(100 + pp * 10 + RR, 200, [(pp, RR, nn)]) if c[2] == nn][:int(sys.argv[2])]
        for c in cs:
            r = case(*c)
            if r is not None:
                rows.append(r)
        summarize(rows, "Windows sizes")
        for r in rows:
            print("  ", {k: r[k] for k in ["p", "R", "n", "S", "F", "L", "U", "X", "Y", "a", "G", "H", "eq", "F2", "win"]},
                  "slack/K=%.3f" % (r["slack"] / (r["n"] ** 2 + 5 * r["n"] * r["F"] + 2 * r["n"] + 1)))
    elif mode == "one":
        print(case(*eval(sys.argv[2])))
