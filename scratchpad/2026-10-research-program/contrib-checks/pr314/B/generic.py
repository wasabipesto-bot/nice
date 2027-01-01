"""PR 314 referee B: exact rational tests of the generic lemmas and of the exponent inequalities.

steps_le / steps_lower / high_scale / params (from Scale) / the hypotheses of `saving` derived in `mode`
(exact Fractions), `depth` and `radius_lower` in exponent form over a sweep of (c, gamma, i, d) including edges,
and `split_sum` on random exact data with overlapping sets, gaps, and mutants. Own code from the definitions.
"""
from fractions import Fraction as Q
from math import floor, ceil
import random, itertools

random.seed(314)
LIMIT_BITS = 200_000


def chk(x):
    if isinstance(x, Q) and max(x.numerator.bit_length(), x.denominator.bit_length()) > LIMIT_BITS:
        raise SystemExit("size limit")
    return x


def steps(G, beta):
    return floor(chk(1 / (G * beta)))


fails = {}
counts = {}


def rec(name, ok):
    counts[name] = counts.get(name, 0) + 1
    if not ok:
        fails[name] = fails.get(name, 0) + 1


# ---- 1. steps_le, steps_lower, high_scale; mutant a = G^-4 ----
Gs = [Q(16), Q(33, 2), Q(17), Q(49, 3), Q(100), Q(1000), Q(16) + Q(1, 7)]
mut_a4 = []
for G in Gs:
    betas = []
    for s in [Q(1), Q(1) + Q(1, 997), Q(2), Q(7, 3), Q(10 ** 6) + Q(1, 3)]:
        betas.append(1 / (G ** 5 * s))
    # floor transitions of G^-1/beta around integers p
    for p in [ceil(G ** 4), ceil(G ** 4) + 1, ceil(2 * G ** 4), ceil(G ** 4) * 97 + 5]:
        for eps in [Q(-1, 10 ** 9), Q(0), Q(1, 10 ** 9)]:
            bt = 1 / (G * (p + eps))
            if G ** 5 * bt <= 1:
                betas.append(bt)
    for bt in betas:
        H = steps(G, bt)
        rec('steps_le', H * bt <= 1 / G)
        rec('floor upper (H+1)b>1/G', (H + 1) * bt > 1 / G)
        rec('steps_lower 1<=2GHb', 1 <= 2 * G * H * bt)
        rec('steps_lower H>=G^3', G ** 3 <= H)
        rec('steps_lower H>0', H > 0)
        for K in [2 * G ** 7, 2 * G ** 7 + Q(1, 10 ** 6), ceil(2 * G ** 7), 10 * G ** 7]:
            rec('high_scale', 1 <= (1 / G ** 3) ** 2 * (H * bt * K))
        Kmin = G ** 6 / (H * bt)
        rec('Kmin in [G^7, 2G^7]', G ** 7 <= Kmin <= 2 * G ** 7)
        if H < G ** 4:
            mut_a4.append((str(G), str(G ** 5 * bt)))
print(f"mutant a=G^-4 (aH>=1 needs H>=G^4) fails in {len(mut_a4)} generic cases; first: {mut_a4[:3]}")

# ---- 2. params from Scale at the smallest R and N ----
for X in [Q(1), Q(3, 2), Q(7), Q(1000)]:
    for G in [Q(16), Q(33, 2), Q(100)]:
        R = X ** 3 * G ** 36
        D = ceil(X * G)
        M = ceil(X * G ** 3 / 4)
        for N in [G ** 5 * R, G ** 5 * R + Q(1, 3), 3 * G ** 5 * R]:
            rec('params: N>=8', N >= 8)
            rec('params: 16D<=N', 16 * D <= N)
            rec('params: R/N>0', R / N > 0)
            rec('params: G^5 R/N<=1', G ** 5 * (R / N) <= 1)
            rec('Scale.short 48D/(4M)<=1', 48 * D <= 4 * M)
            rec('Scale.size 8M<=R', 8 * M <= R)

# ---- 3. mode: Params => hypotheses of saving with a = G^-3, over random exact Params ----
for trial in range(400):
    G = Q(16) + Q(random.randint(0, 300), random.randint(1, 40))
    D = random.randint(ceil(2 * G ** 7), ceil(2 * G ** 7) * 3)
    N = max(16 * D, 8) * random.choice([Q(1), Q(1), Q(5, 4), Q(1000)])
    beta = 1 / (G ** 5 * random.choice([Q(1), Q(1) + Q(1, 97), Q(3), Q(10 ** 5)]))
    R = beta * N
    assert 16 <= G and 8 <= N and R / N > 0 and G ** 5 * (R / N) <= 1 and 16 * D <= N
    H = steps(G, beta)
    a = 1 / G ** 3
    for K in [ceil(2 * G ** 7), D, (ceil(2 * G ** 7) + D) // 2]:
        rec('mode: N>=8', N >= 8)
        rec('mode: beta>0', beta > 0)
        rec('mode: K>0', K > 0)
        rec('mode: H>0', H > 0)
        rec('mode: 16HbK<=N', 16 * H * beta * K <= N)
        rec('mode: aH>=1', a * H >= 1)
        rec('mode: a^2HbK>=1', a * a * H * beta * K >= 1)
        rec('step_size: H|b|<=1/G', H * abs(beta) <= 1 / G)

# ---- 4. depth and radius_lower in exponent form, sweep with edges ----
dcount = 0
room_depth = []
room_radius = []
edge_cases = []
for gi_num in [100, 101, 150, 1000]:
    for i in [50001, 60000, 123457, 10 ** 6, 10 ** 8 + 7]:
        gamma = Q(gi_num, i)
        if not (100 * gamma < Q(1, 5)):
            continue
        lo = 100 * gamma
        hi = (1 - 100 * gamma) / 4
        cs = [lo + (hi - lo) * Q(k, 8) for k in range(1, 8)] + [lo + Q(1, 10 ** 12), hi - Q(1, 10 ** 12)]
        # ci an integer and just below: nearest integers inside (lo*i, hi*i)
        for n in [floor(lo * i) + 1, floor(hi * i)]:
            if lo < Q(n, i) < hi:
                cs += [Q(n, i), Q(n, i) - Q(1, 8 * i)]
        for c in cs:
            if not (lo < c < hi):
                continue
            for d in [i, i + 1, 2 * i]:
                m = floor(c * i)
                gi = gamma * i
                e = (1 - c + 6 * gamma) * d
                ok = 5 * gi + i - m <= e
                rec('depth (exponent)', ok)
                room_depth.append(e - (5 * gi + i - m))
                # radius_lower, worst base b = 2 (log_b 2 = 1): 1 + 7 gi <= m/3
                ok2 = 1 + 7 * gi <= Q(m, 3)
                rec('radius_lower (b=2 worst)', ok2)
                room_radius.append(Q(m, 3) - 1 - 7 * gi)
                dcount += 1
print(f"depth/radius sweep: {dcount} parameter points; least depth room {float(min(room_depth)):.3f} (exponent);"
      f" least radius room {float(min(room_radius)):.3f} (exponent, b=2)")
# the excluded edge 100g = c and gamma*i just below 100
for (gi, i) in [(Q(100), 50001), (Q(99), 50001), (Q(4), 50001), (Q(1, 19), 50001)]:
    gamma = gi / i
    c = 100 * gamma  # edge, excluded by the hypothesis
    m = floor(c * i)
    e = (1 - c + 6 * gamma) * i
    edge_cases.append((str(gi), 'depth', 5 * gi + i - m <= e, 'radius_lower(b=2)', 1 + 7 * gi <= Q(m, 3)))
print("edge 100g=c at gamma*i in {100, 99, 4, 1/19}:", edge_cases)

# ---- 5. split_sum: random exact data, overlap/gap, and mutants ----
box = [(u, v) for u in range(-3, 4) for v in range(-3, 4)]
mut = {'B<0': 0, 'f>1 on S∩U': 0, 'hu dropped (L=0)': 0, 'hs: total<=2': 0}
mut_tries = {k: 0 for k in mut}
for trial in range(3000):
    S = [k for k in box if random.random() < 0.7]
    U = [k for k in box if random.random() < 0.4]          # overlaps S, leaves gaps, not nested
    if random.random() < 0.2:
        U = U + [(9, 9), (-9, 4)]                             # elements of U outside S
    xs = {k: Q(random.randint(0, 50), 1) for k in set(S) | set(U)}
    tot = sum(xs[k] for k in S)
    if tot > 0:
        sc = Q(random.randint(1, 100), 100) / tot
        xs = {k: v * sc for k, v in xs.items()}
    L = sum(xs[k] for k in U) + Q(random.randint(0, 3), 10)
    B = Q(random.randint(0, 20), 20)
    f = {}
    for k in set(S) | set(U):
        if k in S and k not in U:
            f[k] = B - Q(random.randint(0, 40), 20)
        else:
            f[k] = 1 - Q(random.randint(0, 40), 20)
    lhs = sum(xs[k] * f[k] for k in S)
    rec('split_sum', lhs <= L + B)
    # mutants
    Sx = [k for k in S if k not in U]
    if Sx and sum(xs[k] for k in Sx) < 1:
        Bn = Q(-1, 2)
        f2 = dict(f)
        for k in Sx:
            f2[k] = Bn
        mut_tries['B<0'] += 1
        mut['B<0'] += int(sum(xs[k] * f2[k] for k in S) > L + Bn)
    SU = [k for k in S if k in U]
    if SU:
        f3 = dict(f)
        for k in SU:
            f3[k] = Q(50)
        mut_tries['f>1 on S∩U'] += 1
        mut['f>1 on S∩U'] += int(sum(xs[k] * f3[k] for k in S) > L + B)
        mut_tries['hu dropped (L=0)'] += 1
        f4 = dict(f)
        for k in SU:
            f4[k] = Q(1)
        mut['hu dropped (L=0)'] += int(sum(xs[k] * f4[k] for k in S) > 0 + B)
    mut_tries['hs: total<=2'] += 1
    xs5 = {k: v * 2 for k, v in xs.items()}
    f5 = dict(f)
    for k in Sx:
        f5[k] = B
    mut['hs: total<=2'] += int(sum(xs5[k] * f5[k] for k in S) > sum(xs5[k] for k in U) + B)
print("split_sum mutants (failures/tries):", {k: f"{mut[k]}/{mut_tries[k]}" for k in mut})

print("\nchecks:", {k: counts[k] for k in counts})
print("FAILURES:", fails if fails else "none")
