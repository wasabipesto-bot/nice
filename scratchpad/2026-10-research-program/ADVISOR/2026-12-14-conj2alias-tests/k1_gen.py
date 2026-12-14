#!/usr/bin/env python3
"""k1_gen.py OUTDIR: kill test for transferring the Subset Sum alias-checksum method to the nice-number join.

For each small base b with a non-empty nice range [lo, hi) (n has L digits) and a split n = x*b^s + y
(y < b^s the low part, x the high part; only x whose whole block lies in [lo, hi)), write pair matrices
M[x][y] (rows x, columns y) as text files "R C\n" + rows, for k1_rank.c to measure:

  E      two-end pass: low certified digits (n^2, n^3 mod b^s: 2s digits) distinct, high certified digits
         (leading digits of n^2, n^3 constant over the block) distinct, and the two sets disjoint
  F1     E and the first middle digit of n^2 (position s) avoids both masks
  F2     F1 and the first middle digit of n^3 avoids both masks and differs from the one of n^2
  CHI    the +-1 character prod over MIDDLE positions of (-1)^[digit in S], S a fixed random half of the
         alphabet: the per-frequency object of the exact parity count (all digit counts odd <=> nice,
         since there are exactly b output positions; the count has 2^b such frequencies and no aliases)
  Pe_p   the +-1 one-digit character (-1)^[digit_p(n^e) in S] for every position p of n^e (e = 2, 3):
         rank of this matrix is a lower bound for |G| in ANY realisation T(alpha(x) + beta(y)) over a group G
  RND    control: i.i.d. Bernoulli with the density of F1
  SSA    control, the Subset Sum shape: [alpha(x) + beta(y) = t mod Pm] with random alpha, beta, and Pm the
         prime nearest 1/density(F1); its rank is at most Pm by construction
Also prints, per base, counts (pairs, E, F1, F2, nice) and the middle-position list.
Standard library only."""
import os, random, sys

def digits(m, b):
    d = []
    while m:
        d.append(m % b); m //= b
    return d  # least significant first

def nice_range(b):
    f = lambda n: len(digits(n * n, b)) + len(digits(n ** 3, b))
    l, h = 1, b ** 10
    while l < h:
        m = (l + h) // 2
        if f(m) >= b: h = m
        else: l = m + 1
    lo = l
    if f(lo) != b: return None
    l, h = lo, b ** 10
    while l < h:
        m = (l + h) // 2
        if f(m) > b: h = m
        else: l = m + 1
    return lo, l

def isprime(p):
    if p < 2: return False
    i = 2
    while i * i <= p:
        if p % i == 0: return False
        i += 1
    return True

def write(path, M):
    with open(path, 'w') as fh:
        fh.write(f"{len(M)} {len(M[0])}\n")
        for row in M: fh.write(' '.join(str(v) for v in row) + '\n')

def main():
    out = sys.argv[1]; os.makedirs(out, exist_ok=True)
    rng = random.Random(20261214)
    plan = [(12, 1), (13, 1), (14, 1), (15, 1), (17, 2), (18, 2), (19, 2), (20, 2), (22, 2), (22, 3), (23, 3), (24, 3), (25, 3)]
    profile_for = {(15, 1), (20, 2), (22, 2), (24, 3)}
    for b, s in plan:
        lo, hi = nice_range(b)
        L = len(digits(lo, b)); B = b ** s
        xs = [x for x in range(lo // B, hi // B + 1) if x * B >= lo and x * B + B - 1 < hi]
        S = set(rng.sample(range(b), b // 2))
        l2 = len(digits(lo * lo, b)); l3 = len(digits(lo ** 3, b))
        # high certified prefix lengths per x
        def hiprefix(x, e, ln):
            a = digits((x * B) ** e, b); z = digits((x * B + B - 1) ** e, b)
            assert len(a) == ln == len(z)
            k = 0
            while k < ln - s and a[ln - 1 - k] == z[ln - 1 - k]: k += 1
            return k
        E, F1, F2, CHI = [], [], [], []
        prof = {(e, p): [] for e, ln in ((2, l2), (3, l3)) for p in range(ln)} if (b, s) in profile_for else {}
        cnt = dict(pairs=0, E=0, F1=0, F2=0, nice=0)
        for x in xs:
            k2 = hiprefix(x, 2, l2); k3 = hiprefix(x, 3, l3)
            rE, r1, r2, rc = [], [], [], []
            rp = {key: [] for key in prof}
            for y in range(B):
                n = x * B + y
                d2 = digits(n * n, b); d3 = digits(n ** 3, b)
                low = d2[:s] + d3[:s]
                high = d2[l2 - k2:] + d3[l3 - k3:]
                ml, mh = set(low), set(high)
                e = int(len(ml) == len(low) and len(mh) == len(high) and not (ml & mh))
                masks = ml | mh
                f1 = int(e and d2[s] not in masks)
                f2 = int(f1 and d3[s] not in masks and d3[s] != d2[s])
                mid = d2[s:l2 - k2] + d3[s:l3 - k3]
                chi = 1
                for d in mid:
                    if d in S: chi = -chi
                rE.append(e); r1.append(f1); r2.append(f2); rc.append(chi)
                cnt['pairs'] += 1; cnt['E'] += e; cnt['F1'] += f1; cnt['F2'] += f2
                cnt['nice'] += int(len(set(d2 + d3)) == b)
                for (ee, p) in prof:
                    dd = d2 if ee == 2 else d3
                    rp[(ee, p)].append(-1 if dd[p] in S else 1)
            E.append(rE); F1.append(r1); F2.append(r2); CHI.append(rc)
            for key in prof: prof[key].append(rp[key])
        tag = f"b{b}s{s}"
        R, C = len(xs), B
        dens = cnt['F1'] / cnt['pairs']
        RND = [[int(rng.random() < dens) for _ in range(C)] for _ in range(R)]
        Pm = max(2, round(1 / dens) if dens > 0 else 2)
        while not isprime(Pm): Pm += 1
        al = [rng.randrange(Pm) for _ in range(R)]; be = [rng.randrange(Pm) for _ in range(C)]
        SSA = [[int((al[i] + be[j]) % Pm == 0) for j in range(C)] for i in range(R)]
        for name, M in (('E', E), ('F1', F1), ('F2', F2), ('CHI', CHI), ('RND', RND), ('SSA', SSA)):
            write(os.path.join(out, f"{tag}_{name}.txt"), M)
        for (ee, p), M in prof.items():
            write(os.path.join(out, f"{tag}_P{ee}_{p:02d}.txt"), M)
        print(f"{tag} L={L} range=[{lo},{hi}) R={R} C={C} len2={l2} len3={l3} Pm(SSA)={Pm} " +
              ' '.join(f"{k}={v}" for k, v in cnt.items()) + f" dens(F1)={dens:.4f}", flush=True)

main()
