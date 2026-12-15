# Referee B, PR 32: recompute every numerical margin of PROOF.md at the threshold, by my own derivation.
# Rational arithmetic (Fraction) wherever possible; sin and sqrt bounded rigorously (Taylor with remainder,
# integer square roots). Run: python3 -I margins.py
from fractions import Fraction as Fr
from math import isqrt

def is_prime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d//=2; s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a,d,n)
        if x in (1,n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

PI_LO, PI_HI = Fr(314159265358979,10**14), Fr(314159265358980,10**14)
def sin_lo(x):  # x Fraction in [0, pi/2]: lower bound x - x^3/6
    return x - x**3/6
def sin_hi(x):
    return x - x**3/6 + x**5/120
def sqrt_hi(fr):  # upper bound of sqrt of positive Fraction
    n, d = fr.numerator, fr.denominator
    return Fr(isqrt(n*d*10**12)+1, d*10**6)
def sqrt_lo(fr):
    n, d = fr.numerator, fr.denominator
    return Fr(isqrt(n*d*10**12), d*10**6)
def W(t):   # W(t) = (2-|t|+sin(pi|t|)/pi)/4 ; upper bound for t in [0,2]
    t = abs(t)
    # sin(pi t) = sin(pi(1-t)) for t<=1 ; sin(pi t) = -sin(pi(t-1)) for t in [1,2]
    if t <= 1:
        u = 1 - t; s = sin_hi(PI_HI*u) if u <= Fr(1,2) else 1
        return (2 - t + s/PI_LO)/4
    else:
        u = t - 1; s = sin_lo(PI_LO*min(u, 1-u))  # sin(pi u) >= ...
        return (2 - t - s/PI_HI)/4

out = []
def chk(name, cond, val=None):
    out.append((name, bool(cond), val))

P0 = 3603600
P = P0
while not is_prime(P): P += 1
print("first prime >= 3,603,600:", P)

def run(P):
    m = 7*P; b = m+1
    E = -(-m//10); T = (E-5)//2
    res = {}
    chk(f"[{P}] .3499P < T < .35P", Fr(3499,10000)*P < T < Fr(35,100)*P, T)
    chk(f"[{P}] m/T < 20.01, b/T < 20.01", Fr(m,T) < Fr(2001,100) and Fr(b,T) < Fr(2001,100), float(Fr(b,T)))
    U0 = sqrt_hi(Fr(m)) / T
    chk(f"[{P}] sqrt(m)/T < .004", U0 < Fr(4,1000), float(U0))
    n2 = -(-T//2)
    cost_med = Fr(4,1000)*(Fr(b,n2) - Fr(1,2)) + Fr(8, b**3)
    chk(f"[{P}] median off-P cost < .161", cost_med < Fr(161,1000), float(cost_med))
    chk(f"[{P}] .161+13*.026 < .5", Fr(161,1000)+13*Fr(26,1000) < Fr(1,2))
    sd = sqrt_lo(Fr(26,1000))
    th7 = Fr(43048,10000) / (2*T*sd)   # 7^{3/4} < 4.3048
    chk(f"[{P}] 7^(3/4) < 4.3048 < 4.31", Fr(43048,10000)**4 > 343)
    chk(f"[{P}] theta <= 7^(3/4)/(2T sqrt .026) < .001", th7 < Fr(1,1000), float(th7))
    chk(f"[{P}] sin(pi t) >= 3.14 t on [0,.001]", sin_lo(PI_LO*Fr(1,1000)) >= Fr(314,100)*Fr(1,1000))
    tau = Fr(m)*Fr(43048,10000)/(Fr(314,100)*T*sd)
    chk(f"[{P}] |tau| <= m 7^.75/(3.14 T sqrt.026) <= 180", tau <= 180, float(tau))
    tt = Fr(P)/(Fr(314,100)*T*sd)
    chk(f"[{P}] |t| <= P/(3.14 T sqrt.026) < 6", tt < 6, float(tt))
    wall = Fr(553,P) + sqrt_hi(Fr(182,P))
    chk(f"[{P}] 553/P + sqrt(182/P) < .2", wall < Fr(2,10), float(wall))
    chk(f"[{P}] 100*7*13*396 <= P (and 13*245 version)", 100*7*13*396 <= P, 100*7*13*245)
    # section 3
    c45 = Fr(7*m)/(Fr(314,100)*T)
    chk(f"[{P}] 7m/(3.14T) < 45", c45 < 45, float(c45))
    th08 = (1 - Fr(13*180, m))/12
    chk(f"[{P}] (1-13*180/m)/12 > .08", th08 > Fr(8,100))
    Ut = Fr(19,1) / (T**2 * sin_lo(PI_LO*Fr(8,100))**2)  # 7^{3/2} < 18.53 < 19
    chk(f"[{P}] off-multiple |U| < 1e-8", Ut < Fr(1,10**8), float(Ut))
    U379 = (1 + Fr(294, T**2)) * Fr(37796,100000) ; # 1/sqrt7 < .37796
    chk(f"[{P}] 1/sqrt7<.37796; (1+294/T^2)/sqrt7 < .379", Fr(37797,100000)**2*7 > 1 and (1 + Fr(294, T**2))*Fr(37797,100000) < Fr(379,1000), float(U379))
    w6 = 2*W(Fr(6*P,b)) + 2*W(Fr(12*P,b))
    chk(f"[{P}] 2W(6P/b)+2W(12P/b) < .68", w6 < Fr(68,100), float(w6))
    chk(f"[{P}] .161+.68*.379+1e-6 < .5", Fr(161,1000)+Fr(68,100)*Fr(379,1000)+Fr(1,10**6) < Fr(1,2))
    chk(f"[{P}] sum l^-2 (l<=6) < 1.5", sum(Fr(1,l*l) for l in range(1,7)) < Fr(3,2))
    chk(f"[{P}] .161+.379(45/64)^2*1.5 < .5", Fr(161,1000)+Fr(379,1000)*Fr(45,64)**2*Fr(3,2)+Fr(1,10**6) < Fr(1,2),
        float(Fr(161,1000)+Fr(379,1000)*Fr(45,64)**2*Fr(3,2)))
    sep = 16*45**3 + 8**3*64**2
    chk(f"[{P}] 16*45^3+8^3*64^2 < P", sep < P, sep)
    DT46 = (Fr(m)/(Fr(314,100)*46*T))**2
    chk(f"[{P}] D_T at distance 46/m < .020", DT46 < Fr(2,100), float(DT46))
    chk(f"[{P}] 46/m < .001", Fr(46,m) < Fr(1,1000))
    chk(f"[{P}] V(0) >= (1-.02)/2 > .49", (1-Fr(2,100))/2 >= Fr(49,100))
    c121 = Fr(15,10)*U0*Fr(m,T) + Fr(8,b**3)
    chk(f"[{P}] 1.5*.004... * m/T + 8/b^3 < .121", c121 < Fr(121,1000), float(c121))
    r0 = Fr(1,2) / (T**2 * sin_lo(PI_LO/7)**2)
    tail = Fr(4,10)*(Fr(1,7**3) + Fr(1,2*49))
    V = r0 + Fr(15,10)*Fr(2,100) + tail
    chk(f"[{P}] |V(jP)| < .037 (r0 {float(r0):.2e}, tail {float(tail):.5f})", V < Fr(37,1000) and tail < Fr(6,1000), float(V))
    fin = Fr(121,1000) + 6*Fr(379,1000)*Fr(37,1000) + Fr(1,10**6)
    chk(f"[{P}] .121+6*.379*.037 < .245", fin < Fr(245,1000), float(fin))
    # section 4
    c911 = Fr(P)/(Fr(314,100)*T)
    chk(f"[{P}] P/(3.14T) <= .911", c911 <= Fr(911,1000), float(c911))
    chk(f"[{P}] .161+1.5(.911/2)^2 < .5", Fr(161,1000)+Fr(3,2)*(Fr(911,2000))**2+Fr(1,10**6) < Fr(1,2))
    H = (16*P)//1000; R = (122*P)//1000; S = (349*P)//1000
    chk(f"[{P}] S <= T, H>=.0159P, S>=.348P, R>.121P", S <= T and H >= Fr(159,10000)*P and S >= Fr(348,1000)*P and R > Fr(121,1000)*P)
    chk(f"[{P}] 7H/P <= .112 (|t|=1 drift)", Fr(7*H,P) <= Fr(112,1000))
    for q in (2,4,6,8,10,12):
        L0 = T-1-q*H
        d0 = max(Fr(0), Fr(7,2*q) - Fr(7*L0, q*P)) + Fr(7,P)  # 7H/P is inside the max term
        # paper writes 7*.301/4 + .112 + 7/P using 2(T-1) >= .699P
        chk(f"[{P}] q={q}: |d0| bound {float(d0):.5f} <= .639; interval length 2L0={2*L0} > q",
            d0 <= Fr(639,1000) and 2*L0 > q, float(d0))
    chk(f"[{P}] 2(T-1) >= .699P", 2*(T-1) >= Fr(699,1000)*P)
    chk(f"[{P}] .249P-8 > 2R", Fr(249,1000)*P - 8 > 2*R)
    chk(f"[{P}] 144*26^3+7*40^3 < P", 144*26**3 + 7*40**3 < P, 144*26**3+7*40**3)
    small = (Fr(P)/(2*27*S))**2
    big = Fr(P*P, 4*R*S*1600)
    Mlow = Fr(R,P) - small - big
    chk(f"[{P}] small freq {float(small):.5f}<.003, rest {float(big):.5f}<.004, M>{float(Mlow):.4f}>.114",
        small < Fr(3,1000) and big < Fr(4,1000) and Mlow > Fr(114,1000))
    # Lemma R conclusion: (H^2/P) S^2 R M - sqrt(P) H S R > 8 H S R  <=>  H S M/P > sqrt(P) + 8
    lhs = Fr(H*S,P)*Mlow
    chk(f"[{P}] Lemma R margin H S M/P = {float(lhs):.1f} > sqrt(P)+8 = {float(sqrt_hi(Fr(P))+8):.1f}",
        lhs > sqrt_hi(Fr(P)) + 8, float(lhs/(sqrt_hi(Fr(P))+8)))
    chk(f"[{P}] 2H-1 < P, 2S-1 < P, 2R-1 < P", 2*H-1 < P and 2*S-1 < P and 2*R-1 < P)

for PP in (P, 4000037 if is_prime(4000037) else None, 10**7+19, 10**9+7, 10**12+39):
    if PP and is_prime(PP): run(PP)

bad = [o for o in out if not o[1]]
for name, ok, val in out:
    print(("OK  " if ok else "FAIL"), name, "" if val is None else val)
print("failures:", len(bad))
