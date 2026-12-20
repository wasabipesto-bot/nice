"""PR 122 referee B: exact model checks (own code; nothing from the contribution).
M1  brute force: iid uniform labels on b positions, law of D given balanced part totals == convolution of
    Occ(m_i draws, m_i boxes); with fixed edge parts: law of D(interior) == conv Occ(m_i - e_i, m_i).
M2  Occ(m,m) mean/variance vs a*m + 1/(2e), v*m; Occ(m-h,m) vs a*m - h/e (O(1+h^2/m)) and |Var - v m| <= .7+4.03h.
M3  the completion-mass identity (4) and |log(B_y/P_*)| <= 2 d^2/m_*, exact rationals.
M4  elementary-symmetric bound e_k(q) <= (sum q)^k/k! and the hit sum (5).
"""
import itertools, math, random, sys
from fractions import Fraction as F

E1 = math.exp(-1); A = 1 - E1; V = E1 - 2 * E1 * E1

def occ_law_exact(n, m):
    """P(#occupied = k) for n iid uniform draws on m boxes, exact."""
    P = [F(0)] * (m + 1); P[0] = F(1)
    for _ in range(n):
        Q = [F(0)] * (m + 1)
        for k in range(m + 1):
            if P[k]:
                Q[k] += P[k] * F(k, m)
                if k < m: Q[k + 1] += P[k] * F(m - k, m)
        P = Q
    return P

def conv(a, b):
    c = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y: c[i + j] += x * y
    return c

def trim(L):
    L = list(L)
    while len(L) > 1 and L[-1] == 0: L.pop()
    return L

def M1():
    out = []; bad = 0; cases = 0
    for b in range(3, 8):
        parts_list = [[list(range(b // 2)), list(range(b // 2, b))]]
        if b >= 5: parts_list.append([list(range(b // 3)), list(range(b // 3, 2 * b // 3)), list(range(2 * b // 3, b))])
        if b >= 4: parts_list.append([[0, 2], [x for x in range(b) if x not in (0, 2)]])  # non-interval part
        for parts in parts_list:
            pid = [0] * b
            for i, P in enumerate(parts):
                for x in P: pid[x] = i
            ms = [len(P) for P in parts]
            # no edges
            cnt = {}; tot = 0
            for w in itertools.product(range(b), repeat=b):
                c = [0] * len(parts)
                for x in w: c[pid[x]] += 1
                if c == ms:
                    D = len(set(w)); cnt[D] = cnt.get(D, 0) + 1; tot += 1
            emp = [F(cnt.get(D, 0), tot) for D in range(b + 1)]
            mod = [F(1)]
            for m in ms: mod = conv(mod, occ_law_exact(m, m))
            ok = trim(emp) == trim(mod); cases += 1; bad += not ok
            out.append(f"M1 b={b} parts={ms} edges=none P(E)={F(tot, b**b)} law==conv: {ok}")
            # edges: first two positions fixed to parts (i0, i1); D over the remaining positions
            for e0 in (range(len(parts)) if b <= 6 else []):
                for e1 in range(len(parts)):
                    es = [0] * len(parts); es[e0] += 1; es[e1] += 1
                    if any(es[i] > ms[i] for i in range(len(parts))): continue
                    cnt = {}; tot = 0
                    for w in itertools.product(range(b), repeat=b):
                        if pid[w[0]] != e0 or pid[w[1]] != e1: continue
                        c = [0] * len(parts)
                        for x in w: c[pid[x]] += 1
                        if c == ms:
                            D = len(set(w[2:])); cnt[D] = cnt.get(D, 0) + 1; tot += 1
                    if tot == 0: continue
                    emp = [F(cnt.get(D, 0), tot) for D in range(b + 1)]
                    mod = [F(1)]
                    for i, m in enumerate(ms): mod = conv(mod, occ_law_exact(m - es[i], m))
                    ok = trim(emp) == trim(mod); cases += 1; bad += not ok
                    if not ok: out.append(f"M1 FAIL b={b} parts={ms} edges={es}")
    out.append(f"M1 summary: {cases} cases, {bad} failures")
    return out

def occ_mv(n, m):
    """exact-formula mean and variance (float, log1p for accuracy) of #occupied, n draws, m boxes"""
    x = math.exp(n * math.log1p(-1 / m)); y = math.exp(n * math.log1p(-2 / m))
    mean = m * (1 - x)
    var = m * (m - 1) * y + m * x - m * m * x * x
    return mean, var

def M2():
    out = []
    for m in [10, 30, 100, 1000, 10**4, 10**5, 10**6]:
        mu, var = occ_mv(m, m)
        out.append(f"M2 Occ(m,m) m={m}: mean-a m={mu - A*m:.6f} (1/(2e)={E1/2:.6f})  var-v m={var - V*m:.6f}")
    # exact rational small cases agree with float formula
    for m in [3, 5, 8, 12]:
        L = occ_law_exact(m, m)
        mu = sum(k * p for k, p in enumerate(L)); var = sum(k * k * p for k, p in enumerate(L)) - mu * mu
        fm, fv = occ_mv(m, m)
        out.append(f"M2 exact vs formula m={m}: dmean={float(mu)-fm:.2e} dvar={float(var)-fv:.2e}")
    worst_mean = 0; worst_var = 0; worst_var_case = None
    for m in [1000, 3000, 10**4, 10**5, 10**6]:
        for h in sorted(set([0, 1, 2, 5, 10, 30, 100, int(m**0.5), m // 10, m // 4, m // 2])):
            mu, var = occ_mv(m - h, m)
            r = abs(mu - (A * m - h * E1)) / (1 + h * h / m)
            worst_mean = max(worst_mean, r)
            q = abs(var - V * m) / (0.7 + 4.03 * h)
            if q > worst_var: worst_var, worst_var_case = q, (m, h, var - V * m)
    out.append(f"M2 mean (7): max |mean-(am-h/e)|/(1+h^2/m) over m>=1000, h<=m/2: {worst_mean:.4f}")
    out.append(f"M2 var (7): max |var-vm|/(.7+4.03h): {worst_var:.4f} at (m,h,var-vm)={worst_var_case}")
    # several parts: D|E mean and var vs ab, vb
    for b, r in [(30, 2), (30, 3), (1000, 2), (1000, 7), (10**5, 10), (10**6, 50)]:
        ms = [b // r] * r; ms[-1] += b - sum(ms)
        mu = sum(occ_mv(m, m)[0] for m in ms); var = sum(occ_mv(m, m)[1] for m in ms)
        mu0, var0 = occ_mv(b, b)
        out.append(f"M2 parts b={b} r={r}: E(D|E)-ab={mu - A*b:.4f} (r/(2e)={r*E1/2:.4f}); Var(D|E)-vb={var - V*b:.4f}; "
                   f"unconditional: mean-ab={mu0 - A*b:.4f} var-vb={var0 - V*b:.4f}")
    return out

def ff(u, j):
    r = 1
    for i in range(j): r *= (u - i)
    return r

def multinom_prob(counts, probs):
    n = sum(counts); r = F(math.factorial(n))
    for c, p in zip(counts, probs): r = r / math.factorial(c) * p ** c
    return r

def M3():
    out = []; bad = 0; badlog = 0; cases = 0; random.seed(122)
    for _ in range(3000):
        b = random.randint(4, 60); r = random.randint(1, min(5, b))
        cuts = sorted(random.sample(range(1, b), r - 1)); ms = [y - x for x, y in zip([0] + cuts, cuts + [b])]
        d = random.randint(0, b); es = [0] * r
        for _ in range(d): es[random.randrange(r)] += 1
        probs = [F(m, b) for m in ms]
        Pstar = multinom_prob(ms, probs)
        if any(e > m for e, m in zip(es, ms)):
            continue
        By = multinom_prob([m - e for m, e in zip(ms, es)], probs)
        rhs = F(b ** d, ff(b, d))
        for m, e in zip(ms, es): rhs *= F(ff(m, e), m ** e)
        cases += 1
        if By / Pstar != rhs: bad += 1
        mstar = min(ms)
        if 2 * d < mstar:
            if abs(math.log(By / Pstar)) > 2 * d * d / mstar + 1e-12: badlog += 1
    out.append(f"M3 identity (4): {cases} random cases, {bad} failures; log bound (d < m_*/2): {badlog} failures")
    return out

def esym(q, k):
    e = [1.0] + [0.0] * k
    for x in q:
        for j in range(k, 0, -1): e[j] += e[j - 1] * x
    return e[k]

def M4():
    out = []; random.seed(5); bad = 0; badhit = 0
    for _ in range(2000):
        n = random.randint(1, 40); q = [random.random() ** 3 for _ in range(n)]
        k = random.randint(1, n)
        if esym(q, k) > sum(q) ** k / math.factorial(k) * (1 + 1e-12): bad += 1
        # hit sum (5): parts m_i, n_i <= m_i draws, S of size <= p, S_w subsets
        r = random.randint(1, 4); ms = [random.randint(1, 12) for _ in range(r)]
        ns = [random.randint(0, m) for m in ms]
        b = sum(ms); p = random.randint(1, b)
        S = random.sample(range(b), p); off = 0; tot = 0.0
        for m, nn in zip(ms, ns):
            part = set(range(off, off + m)); off += m
            for _w in range(nn):
                Sw = [x for x in S if random.random() < 0.7]
                tot += len(part.intersection(Sw)) / m
        if tot > p + 1e-12: badhit += 1
    out.append(f"M4 e_k(q) <= (sum q)^k/k!: 2000 cases, {bad} failures; hit sum (5) <= p: 2000 cases, {badhit} failures")
    return out

if __name__ == "__main__":
    for f in (M2, M3, M4, M1):
        for line in f(): print(line, flush=True)
