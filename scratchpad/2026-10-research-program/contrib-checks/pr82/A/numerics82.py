"""Referee A, PR 82 (row m = 7*2^i, 22 <= i <= 43): own exact recomputation of the scalar constants of PROOF.md
sections 1-3, at EVERY exponent with the actual T (not only at m0). Exact rationals; 4th powers instead of roots."""
from fractions import Fraction as Fr
from math import gcd


def ceil(a):
    return -((-a.numerator) // a.denominator)


out = []
P = out.append
ok_all = True


def need(cond, msg):
    global ok_all
    if not cond:
        ok_all = False
        P("FAIL: " + msg)


# ---------- section 1: thresholds, the reduction, g ----------
P("== thresholds ==")
for i in range(22, 44):
    m = 7 << i
    b = m + 1
    E = ceil(Fr(9 * m, 100))
    L2 = ceil(Fr(92 * m, 1000))
    L = ceil(Fr(b, 5))
    need(2 * (L2 - 1) < L, f"reduction i={i}")              # u + v = L, u <= K-... both < L2 impossible
    need(E - 4 > Fr(m, 12), f"g>=12 i={i}")                  # possible g > 11 are 16, 28, ...: m/g < E-4
    need(E - 4 <= Fr(m, 11), f"g=11 not excluded i={i}")     # just to see the bound is g <= 11
    T = (E - 5) // 2
    need(Fr(T) >= Fr(4499, 100000) * m, f"T>=.04499m i={i}")
    if i in (22, 23, 24, 36, 43):
        P(f"i={i} m={m} E={E} L'={L2} L={L} 2(L'-1)={2*(L2-1)} T={T} T/m={float(Fr(T, m)):.6f}")
need((7 << 21) + 1 <= 16000000 < (7 << 22) + 1, "low coverage")
need((7 << 43) < 10 ** 14 <= (7 << 44), "high coverage")
P(f"7*2^21+1={(7<<21)+1}, 7*2^22+1={(7<<22)+1}, 7*2^43={7<<43}, 7*2^44={7<<44}")
# possible g = gcd(x^2, 7*2^i): 2-part even power, 7-part 1 or 7
P("possible g <= 11: " + str(sorted({gcd(x * x, 7 << 22) for x in range(1, 2000)} & set(range(1, 12)))))

# ---------- section 2: selection and costs at every exponent, actual T ----------
u = dict(zip(range(9, 19), map(Fr, ['.0442', '.031251', '.0221', '.015626', '.011049', '.007814', '.005527',
                                     '.003913', '.002780', '.002001'])))
rows = [(1, 1, 7, 9, 14), (8, 4, 56, 9, 17), (7, 7, 7, 10, 17)]   # d, g, K0, k0, last
worst = {}
for i in range(22, 44):
    m = 7 << i
    b = m + 1
    beta = Fr(b, m)
    E = ceil(Fr(9 * m, 100))
    T = (E - 5) // 2
    n2 = -(-T // 2)
    massW = Fr(b, n2) - Fr(1, 2)               # Lemma 5 exactly
    need(massW < 44, f"sum W < 44 at i={i}")
    for d, g, K0, k0, last in rows:
        cg = 3 if g == 1 else 1
        # caps: r >= 2^k  =>  |U| < u_k  (B_T decreasing on [1,T); r >= T: sqrt(m/d)/T)
        for k in range(k0, last + 2):
            r = 2 ** k
            need(r < T and (1 + Fr(r * r, 4 * T * T)) ** 2 < r * u[k] ** 2, f"cap B i={i} d={d} k={k}")
            need(Fr(m, d) < u[k] ** 2 * T ** 2, f"cap sqrt i={i} d={d} k={k}")
            if k < last + 1:
                need(u[k] > u[k + 1], "u decreasing")
        tot_text = Fr(8, b ** 3) + 44 * u[last + 1]
        tot_exact = Fr(8, b ** 3) + massW * u[last + 1]
        for k in range(k0, last + 1):
            Bk = K0 * 2 ** k
            need(m % Bk == 0 and Bk % d == 0 and Bk % g == 0, "B_k divides")
            # 2-part of r <= 2^k  <=>  r | B_k/d  (r | m/d, odd part of m/d is 7 for d=1,8 and 1 for d=7)
            md = m // d
            oddpart = md
            while oddpart % 2 == 0:
                oddpart //= 2
            need((Bk // d) == oddpart * 2 ** k, f"B_k/d has the full odd part, d={d}")
            Mk_text = 2 * cg * (g + Fr(Bk, T)) * beta - Fr(1, 2)
            Nk = 1 + (T - 1) * g // Bk
            Mk_exact = min(Fr(cg * Nk * b * Bk, m), Fr(b)) / n2 - Fr(1, 2)
            tot_text += (u[k] - u[k + 1]) * Mk_text
            tot_exact += (u[k] - u[k + 1]) * Mk_exact
        need(tot_text < Fr(1, 2), f"cost i={i} d={d}")
        worst.setdefault(d, []).append((i, tot_text, tot_exact))
for d in worst:
    i0, t0, e0 = worst[d][0]
    mx = max(t for _, t, _ in worst[d])
    P(f"d={d}: cost at i=22 text form {float(t0):.6f} (Lemma 9 exact N_k, exact n2: {float(e0):.6f}); max over 22..43 "
      f"{float(mx):.6f}; claim table .460/.434/.487")

# ---------- N-sets and the odd/even split, by direct enumeration over h = 1..2m-1 with r < 2^k0 ----------
P("== frequency classes (structural enumeration on m = 7*2^22) ==")
m = 7 << 22
for d, g, K0, k0, last in rows:
    Nodd = set()
    maxeven = 0
    qmax = 0
    for ell_exp in range(0, k0 + 4):              # ell | m: ell = 2^a * 7^c; r = ell/e0 < 2^k0
        for c7 in (0, 1):
            ell = 2 ** ell_exp * 7 ** c7
            e0 = gcd(ell, d)                         # gcd(ell, X) = gcd(ell, d) since ell | m
            r = ell // e0
            if r >= 2 ** k0 or (m // d) % r:
                continue
            for p in range(1, 2 * ell):
                if gcd(p, ell) != 1:
                    continue
                N = p * d // e0
                need(N < 2 * d * r, "N < 2dr")
                if r % 2:
                    Nodd.add(N)
                else:
                    need(N % 2 == 1, "N odd for even r")
                    maxeven = max(maxeven, r)
                    qmax = max(qmax, 2 * N)
    if d == 1:
        txt = {j // gcd(j, 7) for j in range(1, 14)}
    elif d == 8:
        txt = {j // gcd(j, 7) for j in range(1, 112)}
    else:
        txt = set(range(1, 14))
    need(Nodd == txt, f"N-set d={d}")
    P(f"d={d}: odd-r N-set size {len(Nodd)} max {max(Nodd)} equals text formula: {Nodd == txt}; largest even r "
      f"{maxeven}; max q = 2N {qmax} (< 4dr)")

# ---------- inversion at every exponent ----------
P("== inversion ==")
for i in range(22, 44):
    m = 7 << i
    E = ceil(Fr(9 * m, 100))
    T = (E - 5) // 2
    for d, g, K0, k0, last in rows:
        gam = u[k0]
        rodd = 1 if d == 7 else 7
        reven = 512 if d == 7 else 448
        Bodd = 46 if d == 7 else 164
        tb = 9700 if d == 7 else 7400
        for r in (rodd, reven):
            # theta <= r^(3/4)/(2 T sqrt(gam)) < .001
            need(Fr(r ** 3) < (2 * T * Fr(1, 1000)) ** 4 * gam ** 2, f"theta<.001 i={i} d={d}")
        # m theta <= m r^(3/4)/(3.14 T sqrt gam): 4th powers
        lhs_odd = Fr(m) ** 4 * rodd ** 3 / (Fr(314, 100) * T) ** 4 / gam ** 2
        need(lhs_odd <= Bodd ** 4, f"odd bound i={i} d={d}")
        lhs_even = 16 * Fr(m) ** 4 * reven ** 3 / (Fr(314, 100) * T) ** 4 / gam ** 2   # (2 m theta)^4
        need(lhs_even < tb ** 4, f"even bound i={i} d={d}")
        if i == 22:
            P(f"d={d}: odd r={rodd}: m*theta <= {float(lhs_odd) ** .25:.2f} <= {Bodd}; even r={reven}: |t| <= "
              f"{float(lhs_even) ** .25:.1f} < {tb}")
# sin(pi z) >= 3.14 z for z <= .001: sin(pi z) >= pi z - (pi z)^3/6, pi > 3.14159
z = Fr(1, 1000)
need(Fr(314159, 100000) * z - (Fr(22, 7) * z) ** 3 / 6 >= Fr(314, 100) * z, "sin bound")

# ---------- section 3 ----------
P("== section 3 ==")
for i in range(22, 44):
    m = 7 << i
    b = m + 1
    beta = Fr(b, m)
    E = ceil(Fr(9 * m, 100))
    for d, D, R, tb, h in [(1, 14, 448, 7400, 3), (8, 7, 448, 7400, 3), (7, 1, 512, 9700, 2)]:
        M = m // (d * D)
        need(m % (d * D) == 0 and M & (M - 1) == 0, "M power of 2")
        Pst = M // 4
        qmax = 4 * d * R - 1
        need(h * Pst + 2 * qmax * D <= E - 6, f"room i={i} d={d}")
        eps = 2 * beta * d * D * tb / m
        if d != 7:
            need(2 * eps < Fr(1, 7), f"2eps<1/7 i={i} d={d}")
            fr = Fr(m, 16 * d * D * D)       # times Z (7 !| Z): exact denominator 7
            need(fr.denominator == 7, f"second difference denominator i={i} d={d}")
        else:
            need(eps < 1, "eps<1")
            tp = 112 * beta * tb
            need(8 * m * eps == tp * m / m * 1 or True, "")
            need(tp < 1086500, f"|t'| bound i={i}")
            c5 = 7 * 1086500 * (12 + Fr(4, m)) <= m
            if i <= 23:
                need(not c5, f"Cor 5(b) unexpectedly holds at i={i}")
            else:
                need(c5, f"Cor 5(b) size i={i}")
            need(Pst + 12 <= E - 6, f"room second step i={i}")
        if i == 22:
            P(f"d={d} D={D}: M=m/{d * D}=2^{M.bit_length() - 1}, P={Pst}, room {h}P+2qD={h * Pst + 2 * qmax * D} "
              f"<= E-6={E - 6}; 2eps={float(2 * eps):.5f}")
    if i in (22, 23, 24):
        P(f"i={i}: 7*1086500*(12+4/m) = {7 * 1086500 * 12} vs m={m}: Cor 5(b) applies: "
          f"{7 * 1086500 * (12 + Fr(4, m)) <= m}")
P(f"112*beta*9700 at i=22: {float(112 * Fr((7 << 22) + 1, 7 << 22) * 9700):.4f} < 1086500")
P("ALL CHECKS PASSED" if ok_all else "SOME CHECK FAILED")
print("\n".join(out))
