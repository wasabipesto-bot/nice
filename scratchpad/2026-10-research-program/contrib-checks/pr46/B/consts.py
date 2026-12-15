# Referee B, PR 46: recompute every explicit constant of PROOF.md at m = 2^30 (and check monotonicity in m by
# evaluating at 2^30..2^40). Fractions where exact; floats only for sines/sqrt, each with a stated slack.
from fractions import Fraction as Fr
import math

def W(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0

def B_T(r, T):
    return (1 + r * r / (4 * T * T)) / math.sqrt(r)

out = []
def say(*a):
    s = " ".join(str(x) for x in a); print(s); out.append(s)

for e in (30, 31, 32, 34, 40):
    m = 2 ** e; b = m + 1; E = -(-m // 10); T = (E - 5) // 2; P = m // 8; N = 2 * P
    say(f"=== e={e} m={m} E={E} T={T} T/m={T/m:.6f} (claim >= .04999: {T >= Fr(4999,100000)*m})")
    say(" 2b/T =", 2 * b / T, "< 40.1:", Fr(2 * b, T) < Fr(401, 10))
    # reflection table
    for (d, pmax) in ((1, 2 * 1 * 256 - 1), (8, 2 * 8 * 256 - 1)):
        u = 4199
        if d == 1:
            q, tau, D = 2 * pmax, 2 * u, 4
        else:
            q, tau, D = pmax, 8 * u, 1
        say(f" refl d={d}: 6|tau|qD^2={6*tau*q*D*D} <= m: {6*tau*q*D*D <= m}; 4qD+m/16={4*q*D+m//16} <= E-6={E-6}: {4*q*D + m//16 <= E-6}")
    # d=8, p<4 -> D=4
    say("  d=8 p<=3 D=4: 6|tau|qD^2 =", 6 * 8 * 4199 * 3 * 16, "4qD=", 4 * 3 * 4)
    # theta bound
    say(" m*theta bound 256^(3/4)/(.04999*3.14*.1) =", 256 ** 0.75 / (0.04999 * 3.14 * 0.1), "(exact T:", 256 ** .75 / (0.1 * math.pi * T / m), ")")
    # Lemma 9
    K1, K8 = 2 ** 19, 8 * 2 ** 19
    n2 = -(-T // 2)
    def M9(cg, g, K):
        Nk = 1 + (T - 1) * g // K
        return min(cg * Nk * b * K / m, b) / n2 - 0.5
    say(" Lemma 9 mass g=1:", M9(3, 1, K1), " g=4:", M9(1, 4, K8), " (claim < 7.66)")
    say(" B_T(512) =", B_T(512, T), "< .0442;  B_T(2^20) =", B_T(2 ** 20, T), "< .001;  B_T(2^18) =", B_T(2 ** 18, T), "< .002")
    say(" r>1 cost pass1 =", 7.66 * 0.0442 + 40.1 * 0.001 + 8 / b ** 3, "< .38")
    say(" r=1 |jY|_m bound 1/(.04999*3.14*sqrt(.007)) =", 1 / (0.04999 * 3.14 * math.sqrt(0.007)), " exact T:", m / (T * math.pi * math.sqrt(0.007)))
    say(" lambda-not-dividing: (1/8 - 15*77/m)/15 =", (1 / 8 - 15 * 77 / m) / 15, "> .008; D_T there <=", 1 / (T * T * math.sin(math.pi * 0.008) ** 2))
    say(" 6.4 check: 1/(pi*T/m) =", 1 / (math.pi * T / m), "<= 6.4")
    s15 = sum(Fr(1, i * i) for i in range(1, 16))
    say(" sum_{i<=15} i^-2 =", float(s15), "< 1.65")
    say(" pass1 |t|>=25 excluded: .38+1.65*(6.4/25)^2 =", 0.38 + 1.65 * (6.4 / 25) ** 2, "(with 24:", 0.38 + 1.65 * (6.4 / 24) ** 2, ")")
    # second pass: r <= 2^17
    r = 2 ** 17; p = 16 * r
    th = (1 / 8 - p * 23 / m) / 15
    say(" pass2 theta >= (1/8 - p|t|/m)/q at q=15,|t|=23,p=2^21:", th, ">= 1/(16q)=", 1 / 240, th >= 1 / 240)
    say("   |U| <= r^1.5/(T^2 sin^2(pi theta)) =", r ** 1.5 / (T * T * math.sin(math.pi / 240) ** 2), "< .002")
    say("   cost r>1 =", 40.1 * 0.002 + 8 / b ** 3, "< .081;  need r=1 part >", 0.5 - 0.081)
    # 2W table at j/8 * m/b
    tw = [2 * W(j / 8 * m / b) for j in range(1, 16)]
    claimed = [.999, .988, .960, .910, .835, .738, .624, .501, .377, .263, .166, .091, .041, .013, .002]
    say(" 2W(j m/(8b)) j=1..15:", " ".join(f"{v:.5f}" for v in tw))
    say("   all <= claimed table:", all(v <= c for v, c in zip(tw, claimed)), " 2W(m/b) =", 2 * W(m / b))
    need = 0.5 - 0.081
    say("   d=1: |t|=9 cost", 0.501 * (6.4 / 9) ** 2, "< need", need, "; |t|=7:", 0.501 * min(1, (6.4 / 7) ** 2))
    say("   G=1: .501*.8^2 =", 0.501 * 0.64, "< need")
    say("   G=2 q=3: .091 ; q=1 |t|>=3:", (0.91 + 0.501 / 4 + 0.091 / 9) * (1.6 / 3) ** 2, "< need")
    say("   G=8 |t|>=13:", 0.081 + 1.65 * (6.4 / 13) ** 2 + 1e-6, "< .5")
    # §4 sweep
    say(" §4 (6+4sqrtP)/P =", (6 + 4 * math.sqrt(P)) / P, "< .003; E/P =", E / P, ">= .8")
    # §5
    H, S, R = int(0.009 * P), int(0.19 * P), int(0.065 * P)
    say(f" §5 H={H} S={S} R={R}  H/P={H/P:.6f} S/P={S/P:.6f} R/P={R/P:.6f}")
    say("   4S+1 <= E-3:", 4 * S + 1 <= E - 3, "; inset 2qH (q=9) =", 18 * H, "window ~ E =", E)
    worst = 0
    for q in (1, 3, 5, 7, 9):
        for t in (1, 3, 5, 7, 9, 11):
            if (q, t) == (1, 1) or math.gcd(q, t) != 1:
                continue
            Dd = t * H / P
            d0 = max(0, (4 - 0.8 * t) / (2 * q) + Dd + 7 * t / (2 * q * P)) + t / P
            spread = max(2 * Dd, d0 + Dd)
            worst = max(worst, spread)
    say("   max d+ - d- over (q,|t|) =", worst, "< .856; arc length N(1-spread)-8 =", N * (1 - worst) - 8, "> 4R =", 4 * R)
    say("   (9^2+11^2)*85^3 =", (81 + 121) * 85 ** 3, "< P =", P, ":", (81 + 121) * 85 ** 3 < P, " ratio P/that =", P / ((81 + 121) * 85 ** 3))
    say("   85 <= .001P:", 85 <= 0.001 * P)
    Mlb = R / P - (P / (math.pi * 85 * S)) ** 2 - P * P / (math.pi ** 2 * R * S * 85 ** 2)
    say("   M >= ", Mlb, "(claim > .063; with 3.14:", R / P - (P / (3.14 * 85 * S)) ** 2 - P * P / (3.14 ** 2 * R * S * 85 ** 2), ")")
    fin = (H / P) * (S / P) * 0.063 * math.sqrt(P)
    say("   final (H/P)(S/P)M sqrt(P) with M=.063:", fin, "> 1:", fin > 1, "; with own M lb:", (H / P) * (S / P) * Mlb * math.sqrt(P))
# §3 sine-weight masses
def cabs(u):
    if abs(abs(u) - 0.5) < 1e-12:
        return 0.5  # |c(1/2)| = limit 2|cos|/(pi|1-4u^2|) -> 1/2
    return 2 * abs(math.cos(math.pi * u)) / (math.pi * abs(1 - 4 * u * u))
mx1 = max(sum(cabs(i - v) for i in range(-4000, 4001)) for v in [k / 200 for k in range(0, 101)])
say("§3 max_v sum_i |c(i-v)| (|i|<=4000) =", mx1, " 4/pi =", 4 / math.pi)
rat = 1 - 1 / 2 ** 30
mx2 = max(sum(cabs(rat * (i - v)) for i in range(-4000, 4001)) for v in [k / 200 for k in range(0, 201)])
say("§3 max_v sum_i |c((m/b)(i-v))| =", mx2, "(tail beyond 4000 < 1e-4) claim < 1.282")
V0 = 2 / math.pi - 1.282 * (6.4 / 180) ** 2 - 0.32 * (35 ** -2 + 1 / 35)
Vm = 2 / (3 * math.pi) + 1.282 * (6.4 / 180) ** 2 + 0.32 * (35 ** -2 + 1 / 35) + 2 * math.pi / 2 ** 30
say("§3 V(0) >", V0, "(>.62)  |V(m)| <", Vm, "(<.23)  rhs", 0.002 * 1.282 * 20.01 + 0.501 * 0.23, "< .31")
tail = sum(2 * cabs(i) for i in range(36, 200000))
say("§3 tail sum_{|i|>35}|c(i)| =", tail, " claimed .32(35^-2+1/35) =", 0.32 * (35 ** -2 + 1 / 35))
open("consts.out", "w").write("\n".join(out) + "\n")
