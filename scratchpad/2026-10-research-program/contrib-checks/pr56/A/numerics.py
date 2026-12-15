"""Referee A, PR 56: own exact recomputation of the constants of PROOF.md sections 1-3.
Exact rationals; square roots and 3/4 powers handled by comparing integer/rational powers."""
from fractions import Fraction as Fr
from math import ceil

def row(i):
    m = 9 * 2**i
    b = m + 1
    E = -(-888 * m // 10000)
    T = (E - 5) // 2
    return m, b, E, T

out = []
def ok(name, cond, val=None):
    out.append(f"{'OK ' if cond else 'FAIL'} {name}" + (f"   [{val}]" if val is not None else ""))

for i in (21, 22, 26, 27, 57):
    m, b, E, T = row(i)
    beta = Fr(b, m)
    ok(f"i={i}: T >= .04439 m", T >= Fr(4439, 100000) * m, float(Fr(T, m)))
    # sec 1: g bound: m/g + 4 >= E  ->  g <= 11
    gmax = max(g for g in range(1, 50) if Fr(m, g) + 4 >= E)
    ok(f"i={i}: largest g with m/g+4 >= E is 11", gmax == 11, gmax)
    # pair argument: (E-1) + (m/9+4) < ceil(b/5)
    ok(f"i={i}: (E-1)+(m/9+4) < ceil(b/5)", (E - 1) + Fr(m, 9) + 4 < -(-b // 5), float((E - 1) + Fr(m, 9) + 4 - Fr(b, 5)))
    # (1)
    n2 = -(-T // 2)
    ok(f"i={i}: b/n2 - 1/2 < 44.6", Fr(b, n2) - Fr(1, 2) < Fr(446, 10), float(Fr(b, n2) - Fr(1, 2)))
    u = dict(zip(range(9, 19), map(Fr, ('.0442', '.031251', '.0221', '.015626', '.011049', '.007814',
                                         '.005527', '.003913', '.002780', '.002001'))))
    for d, g, K, k0, last, cg in ((1, 1, 9, 9, 14, 3), (8, 4, 72, 9, 17, 1), (9, 9, 9, 11, 17, 1)):
        # u_k bounds |U| for every divisor r of m/d with r >= 2^k: max(B_T(2^k), sqrt(m/d)/T)
        for k in range(k0, last + 2):
            r = 2**k
            BT = (1 + Fr(r * r, 4 * T * T))
            ok_k = (BT * BT < r * u[k] ** 2) and (Fr(m, d) < (u[k] * T) ** 2) and r < T
            if not ok_k:
                ok(f"i={i} d={d}: u_{k} cap", False)
        # cost with exact Lemma 9 mass (min(cg*N_k*b*k/m, b)/n2 - 1/2), N_k exact
        cost = Fr(8, b**3)
        cost_proof = Fr(8, b**3)
        for k in range(k0, last + 1):
            kk = K * 2**k
            Nk = 1 + (T - 1) * g // kk
            Mk_exact = min(Fr(cg * Nk * b * kk, m), b) / n2 - Fr(1, 2)
            Mk_proof = 2 * cg * (g + Fr(kk, T)) * beta - Fr(1, 2)
            assert Mk_exact <= Mk_proof
            cost += (u[k] - u[k + 1]) * Mk_exact
            cost_proof += (u[k] - u[k + 1]) * Mk_proof
        cost += u[last + 1] * (Fr(b, n2) - Fr(1, 2))
        cost_proof += u[last + 1] * Fr(446, 10)
        tgt = {1: Fr(467, 1000), 8: Fr(465, 1000), 9: Fr(448, 1000)}[d]
        ok(f"i={i} d={d}: telescoped cost (proof's M_k, 44.6) < {float(tgt)} and < .5 - 8/b^3",
           cost_proof < tgt, float(cost_proof))
        ok(f"i={i} d={d}: telescoped cost with exact Lemma-9 masses", cost < Fr(1, 2), float(cost))
        # inversion: theta <= r^(3/4)/(2 T sqrt(gamma)) < .001 for the largest admissible r
        gamma = u[k0]
        Rmax = max(r for r in range(1, 2**k0) if (m // d) % r == 0)
        Rodd = max(r for r in range(1, 2**k0, 2) if (m // d) % r == 0)
        # theta^4 <= r^3 / (16 T^4 gamma^2)
        ok(f"i={i} d={d}: Rmax={Rmax}, Rodd={Rodd}; theta < .001", Fr(Rmax**3, 16 * T**4) / gamma**2 < Fr(1, 10**12))
        # m*theta <= r^(3/4) m /(3.14 T sqrt(gamma)) ;  check bound^4 >= that^4
        for R, bnd, lab in ((Rodd, 178 if d != 9 else 49, "(3) odd"), (Rmax, (6000 if d != 9 else 17500), "(4) |t| even")):
            fac = 1 if lab.startswith("(3)") else 2  # |t| = 2 m theta
            # need (fac * m * R^(3/4) / (3.14 T sqrt gamma)) < bnd  (strict for (4), <= for (3))
            lhs4 = Fr(fac * m, 1) ** 4 * R**3 / (Fr(314, 100) * T) ** 4 / gamma**2
            ok(f"i={i} d={d}: {lab}: {fac}*m*theta-bound < {bnd}", lhs4 < Fr(bnd) ** 4, float(lhs4) ** .25)
        # sec 3 room: 3P + 2qD <= E - 6, with q < 4 d R
        D = 9 if d != 9 else 1
        M = m // (d * D)
        P = M // 4
        qmax = 4 * d * Rmax - 1
        ok(f"i={i} d={d}: 3P+2qD <= E-6", 3 * P + 2 * qmax * D <= E - 6, (3 * P + 2 * qmax * D, E - 6))
        tmax = 5999 if d != 9 else 17499
        eps = 2 * beta * d * D * tmax / m
        ok(f"i={i} d={d}: 2 eps < 1/9", 2 * eps < Fr(1, 9), float(2 * eps))
        if d != 9:
            # second difference: X P^2/m = Z m/(16 d D^2) has exact denominator 9 (Z prime to 3)
            v = Fr(m, 16 * d * D * D)
            ok(f"i={i} d={d}: m/(16dD^2) = {v} has denominator 9", v.denominator == 9)
    # d = 9 translate: |t'| < 4 m eps <= 72 beta 17500
    tp = 72 * beta * 17499
    ok(f"i={i}: |t'| < 72*beta*17499 = {float(tp)} < 1261000", tp < 1261000)
    # short reflection q=2, D=2, d=9: need (D|tau|/m)(3qD/2 - beta) <= 1/4 and 3qD/2 >= 5 beta
    tau = 9 * 1260999
    ok(f"i={i}: short reflection 4 D|tau|(6-beta) <= m (holds iff i>=27 expected)", 4 * 2 * tau * (6 - beta) <= m,
       float(4 * 2 * tau * (6 - beta) / m))
    ok(f"i={i}: 7.1*9*1261000*2*4 <= m", Fr(71, 10) * 9 * 1261000 * 8 <= m)
    ok(f"i={i}: m/72 + 16 <= E - 6 and 8 beta |tau|/m < 1/4", Fr(m, 72) + 16 <= E - 6 and 8 * beta * tau / m < Fr(1, 4))

print("\n".join(out))
print("FAILS:", sum(1 for l in out if l.startswith("FAIL")))
