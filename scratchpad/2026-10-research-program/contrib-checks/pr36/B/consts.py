# Referee B, PR 36: recompute every explicit constant of the contribution (own code, from the mathematics).
# Floats are used only with margins >= 1e-6 relative; integer / Fraction where the claim is exact.
import math
from fractions import Fraction as Fr

def check(name, ok, detail=""):
    print(("OK   " if ok else "FAIL ") + name + ("  " + detail if detail else ""))

def DT(T, t):
    s = math.sin(math.pi * t)
    if abs(s) < 1e-300:
        return 1.0
    return (math.sin(math.pi * T * t) / (T * s)) ** 2

for P in (200_000_033, 200_000_000, 10**9, 10**12):
    print("==== P =", P)
    m = 8 * P; b = m + 1
    E = -(-5999 * P // 10000)            # ceil(.5999 P)
    T = (E - 5) // 2
    check("T in (.2999P,.3P)", Fr(2999, 10000) * P < T < Fr(3, 10) * P, f"T/P={T/P:.7f}")
    check("b/T < 26.7", Fr(b, T) < Fr(267, 10), f"{b/T:.5f}")
    L = -(-b // 5)
    check("bar: E-1 < .5999P <= L-P-1029", E - 1 < Fr(5999, 10000) * P <= L - P - 1029,
          f"L-P-1029-.5999P={float(L-P-1029-Fr(5999,10000)*P):.1f}")
    # median cost, P not dividing h: (sqrt(r)/T)*(2b/T) + 8/b^3
    c_odd = math.sqrt(m) / T * 2 * b / T + 8 / b**3
    c_even = math.sqrt(P) / T * 2 * b / T + 8 / b**3
    check("median cost odd < .036", c_odd < .036, f"{c_odd:.6f}")
    check("median cost even < .013", c_even < .013, f"{c_even:.6f}")
    # theta bound and |t| <= 50, 8.51
    th = 1 / (3.14 * T * math.sqrt(.03))
    check("8P/(3.14 T sqrt .03) < 50", 8 * P * th < 50, f"{8*P*th:.4f}")
    check("2T sqrt.03 >= 1/.001 (theta<.001 first step, r=8)", 8**.75 / (2 * T * math.sqrt(.03)) < .001)
    check("8P/(3.14T) < 8.51", 8 * P / (3.14 * T) < 8.51, f"{8*P/(3.14*T):.4f}")
    check(".013+1.65(8.51/16)^2+1e-6 < .5", .013 + 1.65 * (8.51 / 16) ** 2 + 1e-6 < .5,
          f"{.013 + 1.65*(8.51/16)**2:.5f}")
    check("sum 1/l^2 (l<=15) < 1.65", sum(Fr(1, l * l) for l in range(1, 16)) < Fr(165, 100))
    # Q not dividing j: distance > .06
    check("(1-750/(8P))/15 > .06", (1 - 750 / (8 * P)) / 15 > .06)
    # g=8, Q>=8: 2W(QP/b) and D_T(1/P)
    t = 8 * P / b
    W2 = (2 - t + math.sin(math.pi * t) / math.pi) / 2
    d1 = DT(T, 1 / P)
    check("2W(8P/b)<=.51, D_T(1/P)<.79, .013+.51*.79<.5", W2 <= .51 and d1 < .79 and .013 + .51 * .79 < .5,
          f"2W={W2:.6f} DT={d1:.5f}")
    # 2.1 reflection
    c = Fr(b, m)
    ok = True
    for q in range(1, 8, 2):
        for e in (1, 2):
            ep = e + 16
            dist = (32 * q * (e + 8) - 64 * c) / P
            ok &= (dist < Fr(1, 2)) and dist > 8 * c * ep / P and q * ep <= 126
    check("2.1 margins q odd<=7", ok)
    check("2.1 fit: 2(E-7)-252 > P", 2 * (E - 7) - 252 > P)
    # 3.1 table
    worst = {}
    for g in (8, 4):
        lam = 8 // g
        cases = []
        if g == 8:
            cases = [(q, 8) for q in (2, 4, 6)]
        else:
            for Q in range(1, 16):
                for tt in range(1, 16):
                    if Q % 2 == 0 and tt % 2: continue
                    dd = 2 if Q % 2 == 0 else 1
                    q, v = Q // dd, tt // dd
                    if (q - v) % 2: continue
                    if q == 1 and v in (1, 3): continue   # inside K8
                    cases.append((q, v))
        cases = sorted(set(cases))
        mx = 0
        for q, v in cases:
            H = P // 160
            l0 = Fr(599, 1000) * P - 2 * lam * q * H
            assert l0 > q
            D = Fr(lam * v, 160)
            d0 = max(Fr(0), Fr(g, 2 * q) - Fr(v, 1) * l0 / (2 * q * P) ) + Fr(v, P)  # exact sweep form
            d0c = max(Fr(0), (g - Fr(599, 1000) * v) / (2 * q) + D) + Fr(v, P)       # contributor's form
            assert d0 <= d0c
            w = max(2 * D, d0c + D)
            if w > mx: mx, arg = w, (q, v)
        worst[g] = (float(mx), arg)
    check("3.1 g=8 width < .903", worst[8][0] < .903, str(worst[8]))
    check("3.1 g=4 width < .76", worst[4][0] < .76, str(worst[4]))
    # arc room and windows, M bounds, final inequality
    for g, Sc, Rc, J, V, wid in ((8, Fr(299, 1000), Fr(48, 1000), 200, 80, Fr(903, 1000)),
                                 (4, Fr(149, 1000), Fr(115, 1000), 60, 60, Fr(76, 100))):
        lam = 8 // g
        S = int(Sc * P); R = int(Rc * P); H = P // 160
        check(f"g={g} arc room P(1-w)-9 >= 2R-1", P * (1 - wid) - 9 >= 2 * R - 1,
              f"{float(P*(1-wid)-9-(2*R-1)):.0f}")
        check(f"g={g} square window fits", lam * (2 * S - 2) + 1 + (lam - 1) <= E - 4,
              f"slack {E-4-(lam*(2*S-2)+lam):d}")
        Mb = Fr(R, P) - Fr(P, 2 * S * V) ** 2 - Fr(P * P, 4 * R * J * J * S)
        check(f"g={g} M bound", Mb > (Fr(46, 1000) if g == 8 else Fr(106, 1000)), f"M>={float(Mb):.5f}")
        lhs = Fr(H, P) * Fr(S, P) * Mb * math.isqrt(P)   # isqrt <= sqrt: conservative
        check(f"g={g} (H/P)(S/P)M sqrtP > 1+8/sqrtP", lhs > 1 + 8 / math.isqrt(P), f"{float(lhs):.4f}")
    check("sizes 3.3 g=8", 6**2 * 80**3 + 8 * 200**3 < P)
    check("sizes 3.3 g=4", 15**2 * (60**3 + 60**3) < P)
    check("sizes 4.2", 15**2 * 70**3 + 8**3 * 240**2 < P)
    check("tau bound 240", 26.7 * 8**.75 / (3.14 * math.sqrt(.03)) < 240, f"{26.7*8**.75/(3.14*math.sqrt(.03)):.2f}")
    check("4: j=8 inactive in I: (.5-240/m)/15 > .03", (.5 - 240 / m) / 15 > .03)
    check("4: B_T(2) < .708", (1 + 4 / (4 * T * T)) / math.sqrt(2) < .708)
    s2W = sum((2 - j * P / b + math.sin(math.pi * j * P / b) / math.pi) / 2 for j in range(1, 16))
    check("sum 2W(jP/b) < 7.51", s2W < 7.51, f"{s2W:.6f}")
    dt70 = (m / (3.14 * 70 * T)) ** 2
    check("D_T at 70/m < .015", dt70 < .015, f"{dt70:.5f}")
    cost41 = math.sqrt(m) / T * 1.5 * m / T + 8 / b**3
    check("4.1 cost < .027", cost41 < .027, f"{cost41:.6f}")
    check("4.2 .245 > .027+7.51*.708*.029", .245 > .027 + 7.51 * .708 * .029 + 1e-6)
    check("4.2 runs: T*70/m < 3", T * 70 / m < 3)
    check("4.2 distance .12", 1 / 8 - 15 * 70 / (8 * b) > .12)
    check("4.2 one factor < .001: 5/(2*.12)/ceil(T/2)", 5 / (2 * .12) / ((T + 1) // 2) < .001)
    check("4.3 .036+.51(26.7/(3.14*11))^2 < .5", .036 + .51 * (26.7 / (3.14 * 11)) ** 2 + 1e-6 < .5,
          f"{.036 + .51*(26.7/(3.14*11))**2:.4f}")
    u = -m / b
    cm = abs(math.sin(math.pi * u)) / (2 * math.pi * abs(u * (1 - u * u))) if abs(abs(u) - 1) > 1e-12 else .25
    check("|c(-m/b)| < .251", cm < .251, f"{cm:.6f}")
    check("4.3 .245 > .027+.51*.280", .245 > .027 + .51 * .280 + 1e-6)
    # 3.4 steps
    sq = math.isqrt(P)
    check("3.4 step < .003P", 32 * sq + 58 < .003 * P, f"{32*sq+58} vs {.003*P:.0f}")
    check("3.4 sweep > 2P", sum(32 * i + 24 for i in range(sq)) > 2 * P)
    check("3.4 |d_n-eps/2| < .001", (6 + 4 * math.sqrt(P)) / P < .001)
    check("3.4 x=m-1: 0.051m < E-3 (square pos)", .051 * m < E - 3)
    print("P0(8) =", 6216 * 8 ** 2.75, " <= 2e8:", 6216 * 8 ** 2.75 <= 2e8)

# c(u) sum claim: sum_i |c(a(i-t))| < 1.5 for .999<=a<=1, all t; and tail claim
def cabs(u):
    if abs(u) < 1e-9: return .5
    if abs(abs(u) - 1) < 1e-9: return .25
    return abs(math.sin(math.pi * u)) / (2 * math.pi * abs(u * (1 - u * u)))
# check closed form of |c| against a numerical integral at a few points
for u in (0.3, 1.7, -2.4, 5.5):
    n = 20000
    re = sum(math.sin(math.pi * (k + .5) / n) ** 2 * math.cos(2 * math.pi * u * (k + .5) / n) for k in range(n)) / n
    im = sum(-math.sin(math.pi * (k + .5) / n) ** 2 * math.sin(2 * math.pi * u * (k + .5) / n) for k in range(n)) / n
    assert abs(math.hypot(re, im) - cabs(u)) < 1e-6, (u, math.hypot(re, im), cabs(u))
best = 0
for a in (0.999, 0.9995, 1.0):
    for kt in range(0, 2001):
        t = kt / 1000
        s = sum(cabs(a * (i - t)) for i in range(-400, 401))
        best = max(best, s)
print("max_t,a sum|c(a(i-t))| over grid =", round(best, 5), "claim < 1.5:", best < 1.5)
tail = max(sum(cabs(i - t) for i in range(-2000, 2001) if abs(i) >= 9) for t in [k / 100 for k in range(201)])
print("max_{0<=t<=2} sum_{|i|>=9}|c(i-t)| =", round(tail, 6), "claim < .006:", tail < .006)
