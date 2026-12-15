#!/usr/bin/env python3
"""Referee A, PR 36: recompute every explicit constant of PROOF.md at P = 2e8 (the threshold) and check monotonicity
direction (all bounds below improve with P; checked at P = 2e8, 1e9, 1e12). Floats with stated margins; sin bounded
below by x - x^3/6 where it matters."""
import math
from fractions import Fraction as Fr


def sin_lo(x):  # rigorous lower bound for 0 <= x <= pi/2-ish small arguments
    return x - x ** 3 / 6


def run(P):
    out = []
    ok = True

    def chk(name, lhs, op, rhs):
        nonlocal ok
        r = lhs < rhs if op == '<' else lhs > rhs
        ok &= r
        out.append(f"  {'OK ' if r else 'BAD'} {name}: {lhs:.6g} {op} {rhs:.6g}")
    m = 8 * P
    b = m + 1
    L = -(-b // 5)
    E = -(-5999 * P // 10000)
    T = (E - 5) // 2
    chk('bar: .5999P < L-P-1029 (ratio)', E / P, '<', (L - P - 1029) / P)
    chk('T/P > .2999', T / P, '>', .2999)
    chk('T/P < .3', T / P, '<', .3)
    chk('b/T < 26.7', b / T, '<', 26.7)
    chk('median cost odd: 2b sqrt(m)/T^2 + 8/b^3 < .036', 2 * b * math.sqrt(m) / T ** 2 + 8 / b ** 3, '<', .036)
    chk('median cost even: 2b sqrt(P)/T^2 + 8/b^3 < .013', 2 * b * math.sqrt(P) / T ** 2 + 8 / b ** 3, '<', .013)
    chk('.036+15*.03 < .5', .036 + 15 * .03, '<', .5)
    chk('theta <= 8^.75/(2T sqrt .03) < .001', 8 ** .75 / (2 * T * math.sqrt(.03)), '<', .001)
    chk('s2: 8P/(3.14 T sqrt .03) < 50', 8 * P / (3.14 * T * math.sqrt(.03)), '<', 50)
    chk('s2: (1-15*50/(8P))/15 > .06', (1 - 750 / (8 * P)) / 15, '>', .06)
    # D_T at distance .06: <= 1/(T sin(.06 pi))^2
    chk('s2: D_T(.06) < 1e-8', 1 / (T * sin_lo(.06 * math.pi)) ** 2, '<', 1e-8)
    # (8.51/(l|t|))^2: T sin(pi u) >= T*pi*u*(1-(pi u)^2/6), u = l|t|/(8P) <= 15*50/(8P)
    u = 750 / (8 * P)
    c851 = 1 / (T * math.pi / (8 * P) * (1 - (math.pi * u) ** 2 / 6))
    chk('s2: 1/(T pi/(8P)) < 8.51', c851, '<', 8.51)
    chk('s2: .013+1.65(8.51/16)^2+1e-6 < .5', .013 + 1.65 * (8.51 / 16) ** 2 + 1e-6, '<', .5)
    chk('sum 1/l^2 (l<=15) < 1.65', sum(1 / l ** 2 for l in range(1, 16)), '<', 1.65)
    # g=8 q>=8: 2W(8P/b) and D_T(1/P)
    W = lambda t: (2 - abs(t) + math.sin(math.pi * abs(t)) / math.pi) / 4 if abs(t) <= 2 else 0
    chk('2W(8P/b) <= .51', 2 * W(8 * P / b), '<', .51)
    DT = lambda T_, z: (math.sin(math.pi * T_ * z) / (T_ * math.sin(math.pi * z))) ** 2
    chk('D_T(1/P) < .79', DT(T, 1 / P), '<', .79)
    chk('g8 q>=8 cost .013+.51*.79+1e-6 < .5', .013 + .51 * .79 + 1e-6, '<', .5)
    # 2.1: 8(4q(e+8)-8c)/P < 1/2 and > 8 c e'/P, q<=7, e in {1,2}
    c = b / m
    for q in range(1, 8, 2):
        for e in (1, 2):
            d = 8 * (4 * q * (e + 8) - 8 * c) / P
            chk(f's2.1 q={q} e={e} dist > 8ce\'/P', d, '>', 8 * c * (e + 16) / P)
            chk(f's2.1 q={q} e={e} dist < 1/2', d, '<', .5)
    chk('s2.1 126 >= q e\' (7*18)', 7 * 18, '<', 127)
    chk('s2.1 2(E-7)-252 > P', 2 * (E - 7) - 252, '>', P)
    # 3.1 drift bounds
    worst8 = 0
    for q in (2, 4, 6):
        v = 8; lam = 1; g = 8; D = lam * v / 160
        d0 = max(0, (g - .599 * v) / (2 * q) + D) + v / P
        worst8 = max(worst8, max(2 * D, d0 + D))
    chk('s3.1 g=8 d+ - d- < .903', worst8, '<', .903)
    worst4 = 0; arg = None
    for q in range(1, 16):
        for v in range(-15, 16):
            if v == 0 or (q - v) % 2:
                continue
            if q == 1 and abs(v) < 5:
                continue
            g = 4; lam = 2; D = lam * abs(v) / 160
            d0 = max(0, (g - .599 * abs(v)) / (2 * q) + D) + abs(v) / P
            w = max(2 * D, d0 + D)
            if w > worst4:
                worst4, arg = w, (q, v)
    chk(f's3.1 g=4 d+ - d- < .76 (worst at q,v={arg})', worst4, '<', .76)
    # 3.1 real length condition .599P - 2 lam q H > q, and window length >= .599P
    H = P // 160
    chk('s3.1 window E-7 >= .599P', E - 7, '>', .599 * P - 1)
    chk('s3.1 .599P-2*2*15*H > 15', .599 * P - 2 * 2 * 15 * H, '>', 15)
    # 3.2/3.3 rows
    for g, Sf, Rf, J, V, dd in ((8, .299, .048, 200, 80, .903), (4, .149, .115, 60, 60, .76)):
        lam = 8 // g
        S = math.floor(Sf * P); R = math.floor(Rf * P)
        M = R / P - (P / (2 * S * V)) ** 2 - P * P / (4 * R * J * J * S)
        target = .046 if g == 8 else .106
        chk(f's3.3 g={g} M > {target}', M, '>', target)
        chk(f's3.3 g={g} (H/P)(S/P)M sqrtP > 1+8/sqrtP', (H / P) * (S / P) * target * math.sqrt(P), '>', 1 + 8 / math.sqrt(P))
        chk(f's3.2 g={g} square room (E-4)/lam >= 2S-1', (E - 4 - lam) / lam, '>', 2 * S - 1)
        chk(f's3.2 g={g} arc room P(1-dd)-9 >= 2R-1', P * (1 - dd) - 9, '>', 2 * R - 1)
    chk('s3.3 g=8 size 6^2*80^3+8*200^3 < P', 36 * 80 ** 3 + 8 * 200 ** 3, '<', P)
    chk('s3.3 g=4 size 15^2(60^3+60^3) < P', 225 * 2 * 60 ** 3, '<', P)
    # 3.4
    chk('s3.4 (6+4 sqrtP)/P < .001', (6 + 4 * math.isqrt(P)) / P, '<', .001)
    chk('s3.4 step (32 sqrtP+58)/P < .003', (32 * math.isqrt(P) + 58) / P, '<', .003)
    n = math.isqrt(P)
    chk('s3.4 sweep sum_{i<n}(32i+24) > 2.02P', sum(32 * i + 24 for i in range(n)) / P, '>', 2.02)
    # 4
    chk('s4 tau bound 26.7*8^.75/(3.14 sqrt .03) < 240', 26.7 * 8 ** .75 / (3.14 * math.sqrt(.03)), '<', 240)
    chk('s4 I: (.5-240/m)/15 > .03', (.5 - 240 / m) / 15, '>', .03)
    chk('s4 II: .5-15*240/m > .03', .5 - 15 * 240 / m, '>', .03)
    chk('s4 B_T(2) < .708', (1 + 4 / (4 * T * T)) / math.sqrt(2), '<', .708)
    s2w = sum(2 * W(j * P / b) for j in range(1, 16))
    chk('s4 sum 2W(jP/b) < 7.51', s2w, '<', 7.51)
    chk('s4.1 D_T(70/m) < .015', (m / (3.14 * 70 * T)) ** 2, '<', .015)
    chk('s4.1 actual D_T(70/m) < .015', DT(T, 70 / m), '<', .015)
    chk('s4.1 sin^2 mass cost 1.5 m^1.5/T^2 + 8/b^3 < .027', 1.5 * m ** 1.5 / T ** 2 + 8 / b ** 3, '<', .027)
    cabs = lambda uu: .5 if uu == 0 else (abs(math.sin(math.pi * uu)) / (2 * math.pi * abs(uu * (1 - uu * uu))) if abs(abs(uu) - 1) > 1e-12 else .25)
    # sup over t of sum_i |c(a(i-t))| for a in {.999, m/b, 1}
    worst = 0
    for a in (.999, m / b, 1.0):
        for k in range(2001):
            t = k / 2000
            sm = sum(cabs(a * (i - t)) for i in range(-400, 401))
            worst = max(worst, sm)
    chk('s4.1 sup_t sum|c(a(i-t))| < 1.5 (grid, |i|<=400)', worst, '<', 1.5)
    tail = 0
    for k in range(4001):
        t = 2 * k / 4000
        tail = max(tail, sum(cabs(i - t) for i in range(-2000, 2001) if abs(i) >= 9))
    chk('s4.1 sup_{0<=t<=2} sum_{|i|>=9}|c(i-t)| < .006 (grid)', tail, '<', .006)
    chk('s4.2 size 15^2*70^3+8^3*240^2 < P', 225 * 70 ** 3 + 512 * 240 ** 2, '<', P)
    chk('s4.2 |V(jP)| bound 1.5*.015+.006 < .029', 1.5 * .015 + .006, '<', .029)
    chk('s4.2 .027+7.51*.708*.029+1e-6 < .245', .027 + 7.51 * .708 * .029 + 1e-6, '<', .245)
    chk('s4.2 median: T*70/m < 3', T * 70 / m, '<', 3)
    chk('s4.2 median: 15*70/(8b) small vs .005', 15 * 70 / (8 * b), '<', .005)
    chk('s4.2 median |P(h)| <= 5/(2*.12)/ceil(T/2) < .001', 5 / (2 * .12) / (-(-T // 2)), '<', .001)
    chk('s4.3 .036+.51(26.7/(3.14*11))^2+1e-6 < .5', .036 + .51 * (26.7 / (3.14 * 11)) ** 2 + 1e-6, '<', .5)
    chk('s4.3 |c(-m/b)| < .251', cabs(-m / b), '<', .251)
    chk('s4.3 .251+1.5*.015+.006 < .280', .251 + 1.5 * .015 + .006, '<', .28)
    chk('s4.3 .027+.51*.280+1e-6 < .245', .027 + .51 * .28 + 1e-6, '<', .245)
    return ok, out


for P in (200000033, 10 ** 9 + 7, 10 ** 12 + 39):
    ok, out = run(P)
    print(f"P={P}: {'ALL OK' if ok else 'FAILURES'}")
    if P == 200000033 or not ok:
        print('\n'.join(out))
