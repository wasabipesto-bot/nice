"""Referee C, PR 24: exact small-case tests of the lemmas of c12-bridge/PROOF.md.
Own code from the mathematics; standard library only. Run with a seed argument."""
import cmath, math, random, sys
from math import gcd, log, log2
def comb(y, k):
    assert k == 2
    return y * (y - 1) // 2

random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
fails = []
def check(cond, msg):
    if not cond:
        fails.append(msg)
        if len(fails) < 20: print("FAIL", msg)

def ee(num, den):  # e(num/den) with exact reduction
    return cmath.exp(2j * math.pi * ((num % den) / den))

# ---------- 1. inverse estimate (5), class step bound, P-constancy -------------
MODS = [210, 2310, 30030, 720, 5040, 1024, 729, 1000, 1155, 4096, 2*3*5*7*11*13*2, 997]
n5 = nstep = nconst = 0
worst5 = 0.0
for m in MODS:
    b = m + 1; M3 = m ** 3; L0 = 10 + log2(b)
    for trial in range(6):
        # random cube-like interval: Z_j at exponents above the interval
        N = random.choice([1, 2, 3, 7, random.randint(1, min(m, 400)), min(m, 600)])
        i0 = random.randint(0, 50)
        top = i0 + N
        exps = sorted(random.sample(range(top, top + 40), random.randint(1, 4)))
        # choose X with prescribed gcd sometimes
        Z = {e: random.randint(-m * m, m * m) for e in exps}
        if trial % 2 == 0:
            dv = random.choice([d for d in range(1, m + 1) if m % d == 0])
            Z[exps[-1]] += dv * random.randint(1, 50) - sum(Z.values())
        X = sum(Z.values()); W = sum(e * z for e, z in Z.items())
        def P(i): return sum(z * comb(e - i - 1, 2) for e, z in Z.items())
        K = [m * m * P(i) + m * (W - (i + 1) * X) + X for i in range(i0, top)]  # = m^2 F_3
        nus = [random.randrange(1, M3) for _ in range(25)]
        for d in [x for x in range(1, m + 1) if m % x == 0][:12]:
            nus.append(d * random.randint(1, 1000))
        for nu in nus:
            if nu % M3 == 0: continue
            S = sum(ee(nu * k, M3) for k in K)
            d = m // gcd(nu * X, m)
            Sabs2 = abs(S) ** 2
            # sharp unnormalised form of the proof's count
            mult = (N - 1) // d
            groups = -(-(N - 1) // d) if N > 1 else 0
            sharp = N + 2 * N * mult + 2 * groups * d * (1 + log(d)) if d > 1 else N * N
            check(Sabs2 <= sharp * (1 + 1e-9) + 1e-6, f"(5)sharp m={m} N={N} nu={nu} d={d} {Sabs2} {sharp}")
            rho = N / b
            rhs = 2 * rho ** 2 / d + 5 * L0 / m
            check(Sabs2 / b ** 2 <= rhs * (1 + 1e-9), f"(5) m={m} N={N} nu={nu}")
            worst5 = max(worst5, (Sabs2 / b ** 2) / rhs)
            n5 += 1
            # class step: z = nu/m reduced p/r (nu as integer, centred is irrelevant here)
            g0 = gcd(nu, m); p, r = nu // g0, m // g0
            E = (2 * p * X) % m
            if E > m // 2: E -= m
            if E != 0:
                check(abs(S) <= r * m / abs(E) * (1 + 1e-9) + 1e-6, f"step m={m} nu={nu} r={r} E={E}")
                nstep += 1
            # (p/r)P(i) constant mod 1 on classes mod 2r
            for i in range(i0, min(top, i0 + 3)):
                if i + 2 * r < top + 2 * r:
                    check((p * (P(i + 2 * r) - P(i))) % r == 0, "P-const")
                    nconst += 1
print(f"(5) tested {n5} sums, worst ratio |S|^2/rhs = {worst5:.4f}; step bound {nstep}; P-const {nconst}")

# ---------- 2. spacing: q | d_j (h+j), q | d_j'(h+j') => |j-j'| d_j d_j' >= q -------
nsp = 0
for q in [210, 360, 1001, 2310, 4096, 30030, 7919]:
    for h in random.sample(range(q), 20):
        js = [j for j in range(-3 * q, 3 * q) if q // gcd(h + j, q) <= int(q ** 0.5)]
        dj = {j: q // gcd(h + j, q) for j in js}
        for x in range(len(js)):
            for y in range(x + 1, min(len(js), x + 30)):
                j1, j2 = js[x], js[y]
                check(abs(j1 - j2) * dj[j1] * dj[j2] >= q, f"spacing q={q} h={h} {j1} {j2}")
                nsp += 1
print(f"spacing pairs tested {nsp}")

# ---------- 3. cube/square expansion, junction X values --------------------------
def polymul(A, B):
    C = {}
    for (e1, m1), c1 in A.items():
        for (e2, m2), c2 in B.items():
            key = (e1 + e2, (m1[0] + m2[0], m1[1] + m2[1]))
            C[key] = C.get(key, 0) + c1 * c2
    return {k: v for k, v in C.items() if v}
def coeffs(u, v, p):
    L = u + v
    base = {(L, (1, 0)): 1, (v, (0, 1)): 1}
    base[(v, (1, 0))] = base.get((v, (1, 0)), 0) - 1
    base[(0, (0, 1))] = base.get((0, (0, 1)), 0) - 1
    R = {(0, (0, 0)): 1}
    for _ in range(p): R = polymul(R, base)
    Z = {}
    for (e, mono), c in R.items():
        Z.setdefault(e, {}); Z[e][mono] = Z[e].get(mono, 0) + c
    return Z
def Xabove(Z, hi):  # sum over e >= hi, as polynomial dict
    out = {}
    for e, poly in Z.items():
        if e >= hi:
            for mono, c in poly.items(): out[mono] = out.get(mono, 0) + c
    return {k: v for k, v in out.items() if v}
def P_(d): return {k: v for k, v in d.items() if v}
nexp = 0
for L in range(2, 31):
    for u in range(1, L):
        v = L - u; w = min(u, v)
        Z3 = coeffs(u, v, 3); Z2 = coeffs(u, v, 2)
        junc3 = sorted({j * L + k * v for j in range(4) for k in range(4) if j + k <= 3})
        # total sum zero
        check(Xabove(Z3, 0) == {}, "sum zero")
        # ends
        check(Xabove(Z3, 3 * L) == {(3, 0): 1}, "top cube")
        check(Xabove(Z3, v) == P_({(0, 3): 1}) or v == 0, f"bottom cube {u} {v}")  # interval [0,v)
        check(Xabove(Z2, 2 * L) == {(2, 0): 1}, "top square")
        check(Xabove(Z2, v) == {(0, 2): -1}, f"bottom square {u},{v}")
        # X_1 on [v, v+w): no junction strictly inside, value c^2(3a-2c)
        check(not any(v < jj < v + w for jj in junc3), f"X1 interval {u} {v}")
        check(v + w in junc3, "X1 upper is junction")
        check(Xabove(Z3, v + w) == P_({(1, 2): 3, (0, 3): -2}), f"X1 value {u} {v}")
        lo7 = 2 * L + v - w
        check(lo7 in junc3 and not any(lo7 < jj < 2 * L + v for jj in junc3), f"X7 interval {u} {v}")
        check(Xabove(Z3, 2 * L + v) == P_({(2, 1): 3, (3, 0): -2}), f"X7 value {u} {v}")
        # abs coefficient sum <= 64 on every cube interval
        for hi in junc3:
            check(sum(abs(c) for c in Xabove(Z3, hi).values()) <= 64, "abs<=64")
        # short-regime grouping when 3w < L
        if 3 * w < L:
            if v == w: groups = [[j * L + k * v for k in range(4 - j)] for j in range(4)]; x = (1, 0)
            else: groups = [[t * v + j * u for j in range(t + 1)] for t in range(4)]; x = (0, 1)
            for t in range(3):
                check(max(groups[t]) < min(groups[t + 1]), f"groups separated {u} {v}")
                check(max(groups[t]) - min(groups[t]) <= 3 * w, "span")
            check(sorted(sum(groups, [])) == junc3 or sorted(set(sum(groups, []))) == junc3, "groups cover")
            x3 = (3 * x[0], 3 * x[1])
            vals = [Xabove(Z3, min(groups[t + 1])) for t in range(3)]
            check(vals == [{x3: 1}, {x3: -2}, {x3: 1}], f"gap values {u} {v} {vals}")
        nexp += 1
print(f"expansion cases {nexp}")

# ---------- 4. valuation, (9), linear factor --------------------------------------
nv = 0
for _ in range(20000):
    m = random.choice([random.randint(2, 10**6), 2**random.randint(1, 20) * 3**random.randint(0, 9),
                       720720 * random.randint(1, 50)])
    y = random.randint(0, 10**6) * random.choice([1, 2, 6, 30, 210])
    g2, g3 = gcd(y * y, m), gcd(y ** 3, m)
    check((g2 ** 3) % (g3 ** 2) == 0, f"val {y} {m}"); nv += 1
    # (9)
    a, c = random.randint(0, m), random.randint(0, m)
    q, r = random.randint(1, 10**6), random.randint(1, 10**6)
    U, V, K = (q * a**3) % m, (q * c**3) % m, (r * (3*a*c*c - 2*c**3)) % m
    U -= random.randint(0, 3) * m; V += random.randint(0, 3) * m
    C = q * K + 2 * r * V; D = 9 * q * r * r * V
    check((D * a**3 - 9*r*r*V*U) % m == 0 and (D*a*a*c - C*C) % m == 0 and
          (D*a*c*c - 3*r*V*C) % m == 0 and (D*c**3 - 9*r*r*V*V) % m == 0, "(9)")
    check((3*r*V*a - C*c) % m == 0, "bold")
    dd = gcd(3*a - 2*c, m)
    check((27*U - 8*V) % dd == 0, "linear factor")
print(f"valuation/(9)/linear-factor cases {nv}")
print("FAILURES:", len(fails))
