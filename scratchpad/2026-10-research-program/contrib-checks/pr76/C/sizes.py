# Referee C, PR 76: exact size checks at M = 9e12 (integers/rationals only; a few ms).
from fractions import Fraction as F
M = 9*10**12
print("(4) resultant J^3 Q^3 tau (tau^2+Q^2 g^3) < M, at the largest Q, tau of each zero-mode row:")
rows = [("units row 7", 1, 18, 7, 13), ("g=3", 3, 47, 7, 13), ("g=4", 4, 27, 7, 13), ("g=7", 7, 11, 7, 13),
        ("g=8", 8, 10, 7, 13), ("g=9", 9, 9, 7, 13), ("(4;2;16) 5.2", 4, 5, 2, 4)]
for name, g, J, Q, t in rows:
    tau = g*t; val = J**3*Q**3*tau*(tau**2 + Q**2*g**3)
    print(f"  {name}: {val} = {val/M:.4f} M  {'OK' if val < M else 'FAIL'}")
print("J from (3): .5294/(zero mode - cost) <= J")
for name, z, c, J in (("units row 7", F('0.044'), F('0.013791'), 18), ("g=3", F('0.02805'), F('0.016602'), 47),
                      ("g=4", F('0.0374'), F('0.01776'), 27), ("g=7", F('0.06545'), F('0.017048'), 11),
                      ("g=8", F('0.0748'), F('0.016793'), 10), ("g=9", F('0.08415'), F('0.018751'), 9)):
    q = F('0.5294')/(z - c); print(f"  {name}: {float(q):.4f} <= {J}: {q <= J}")
print("zero modes w(1-p) with w = .085g, p = .89:", [str(F('0.085')*g*F('0.11')) for g in (3,4,7,8,9)])
H = 10560
print("g=9: 63000 H^2 =", 63000*H*H, "<= M:", 63000*H*H <= M, "; 55296 H^2 =", 55296*H*H, "; largest H with 63000H^2 <= M:", max(h for h in range(10000, 12000) if 63000*h*h <= M))
print("7*2^40 =", 7*2**40, "< M <=", 7*2**41, ":", 7*2**40 < M <= 7*2**41)
from math import isqrt
N = isqrt(M); print("N = isqrt(M) =", N, "(>= 3e6:", N >= 3*10**6, ")")
S = 2*21**2
print("(4;2;16) sweep: S =", S, "S/N < 1/380:", F(S, N) < F(1, 380), "; 24S+12+1 < N:", 24*S+13 < N,
      "; 4(N-S)(N-2S) > M:", 4*(N-S)*(N-2*S) > M, "; 9S/N =", float(F(9*S, N)), "; 9*98/N =", float(F(9*98, N)),
      "< .0003:", F(9*98, N) < F(3, 10000), "; 400/N =", float(F(400, N)))
print("C12.56/57 end bounds: m/10 - m/12 - 7 > 0 and m/10 - 49m/500 - 7 > 0 at m = 16,000,001:",
      F(16000001, 10) - F(16000001, 12) - 7 > 0, F(16000001, 10) - F(49*16000001, 500) - 7 > 0)
for name, v in (("3^15", 3**15), ("3^16", 3**16), ("4*3^13", 4*3**13), ("4*3^14", 4*3**14), ("9*2^20", 9*2**20), ("9*2^21", 9*2**21),
                ("2^23", 2**23), ("2^24", 2**24), ("3*2^22", 3*2**22), ("3*2^23", 3*2**23), ("7*2^21", 7*2**21), ("7*2^22", 7*2**22)):
    print(f"  {name} = {v} ({'>' if v > 16_000_000 else '<='} 16e6)")
