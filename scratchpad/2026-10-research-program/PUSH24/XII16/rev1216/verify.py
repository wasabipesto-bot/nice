# Exact checks for the 2026-12-16 revision of PROOF.md (Fractions / integers only).
from fractions import Fraction as F
from math import ceil, floor
ok = True
def chk(name, cond):
    global ok
    print(("OK  " if cond else "FAIL"), name); ok &= bool(cond)
def Hstar(g, Q, t): return F(660*(4*t+1)*Q, g) + 60
# G1: class (2;4;4)
H244 = Hstar(2,4,4); print("H*(2;4;4) =", H244)
chk("H*(2;4;4) = 22,500", H244 == 22500)
for Hmin, lab in [(10**17, "m>=2e17"), (F(102*10**8, 2), "m>=1.02e10 (L0)")]:
    chk(f"{lab}: H/25 > H* at least H", F(Hmin)/25 > H244)
    chk(f"{lab}: H > H*^2 (two big primes impossible)", F(Hmin) > H244**2)
chk("2h>=11 for h=9,15,25", all(2*h >= 11 for h in (9,15,25)))
chk("2p>=11 for prime p>=7", 2*7 >= 11)
# Slip 3 / ledger 12: m/45 + 495*24040 + 6 < m/10
H9327 = Hstar(9,3,27); H9127 = Hstar(9,1,27)
print("H*(9;3;27) =", H9327, " H*(9;1;27) =", H9127)
chk("3*55*3 = 495", 3*55*3 == 495)
chk("r' bound 2|tau|+1 = 55 for |tau| = 27", 2*27+1 == 55)
thr = (495*H9327 + 6) / (F(1,10) - F(1,45))
print("ledger 12 threshold m >", thr, "=", float(thr))
chk("ledger 12 least m = 152,997,506", floor(thr) + 1 == 152997506)
thr_small = (495*H9127 + 6) / (F(1,10) - F(1,45))
chk("the smaller H* would give a smaller (insufficient-for-(9;3;27)) threshold", thr_small < thr)
# B-slip 1: 9a' < (2|tau|+3)^2 for every |tau|>=1, m>4|tau| (worst m = 4|tau|+1)
allok = True
for t in range(1, 5001):
    m = 4*t + 1
    a1 = F(2*t*(m+1), m)
    if not (9*a1 < (2*t+3)**2 and (a1+2)**2 < (2*t+3)**2 and a1 < 2*t+1): allok = False; print("fail", t)
chk("9a' < (2|t|+3)^2 and (a'+2)^2 < (2|t|+3)^2 for |t|=1..5000 at worst m", allok)
chk("|t|=1 (worst m = 5): 9a' = 21.6 < 22.5 < 25 while 9(2|t|+1) = 27 > 25", 9*F(2*6,5) < F(45,2) < 25 and 9*3 > 25)
chk("disc of 4t^2-6t+4.5 is negative", 36 - 4*4*F(9,2) < 0)
# A-slip 2: N_min = 2(4|t|+2)^2 > 12|t|(1+1/m) for m > 4|t|
chk("N_min > 12|t|(1+1/m), |t|=1..5000, worst m", all(2*(4*t+2)**2 > 12*t*F(4*t+2, 4*t+1) for t in range(1,5001)))
# A-slip 1: a = 4|t|(1+1/m) is never an integer (m > 4|t|), so r|w| > a always
chk("a not an integer for m in (4|t|, 4|t|+200], |t| <= 60", all(F(4*t*(m+1), m).denominator != 1 for t in range(1,61) for m in range(4*t+1, 4*t+201)))
# A-slip 4: (4;1;8) at m = 8P, A even, D = 1: union of wall sets is one class mod P
def walls(m, g, u, eps, A, Q, D, rng):
    N = m // D; S = []
    for s in range(rng):
        E = g*(eps*u*(s-1) + 2*A)
        if s % 2 == 0 and E % N == 0: S.append(s)
        if s % 2 == 1 and (Q*D) % 2 == 1 and E % (2*N) == 0: S.append(s)
    return S
good = True; cnt = 0
for P in [101, 103, 107, 109, 113, 127, 131]:
    m = 8*P
    for A in range(-20, 21, 2):
        for eps in (1, -1):
            S = walls(m, 4, 2, eps, A, 1, 1, 6*P)
            res = sorted(set(s % P for s in S)); cnt += 1
            gaps = set(S[i+1]-S[i] for i in range(len(S)-1))
            if len(res) != 1 or gaps != {P}: good = False; print("fail", P, A, eps, res, gaps)
chk(f"(4;1;8), 8P, A even, D=1: walls are one class mod P, gap P ({cnt} cases)", good)
chk("m/16 + 12 + 6 < m/10 for m >= 2e17", F(2*10**17,16) + 18 < F(2*10**17,10))
# Cor 5(a): 6eps <= 1 - |2W| with |2W| > 0 gives 4eps < 6eps < 1 (symbolic; nothing to compute)
print("ALL OK" if ok else "SOME FAILED")
