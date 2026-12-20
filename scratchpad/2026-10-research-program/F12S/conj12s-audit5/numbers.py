"""Auditor's exact-integer recomputation of the thresholds and joints used by c12_55_holds and c12_55n_holds."""
from math import isqrt, gcd

M = 9 * 10**12
print("M = 9*10^12 =", M)
# 7*2^i joint
print("7*2^40 =", 7 * 2**40, "< M:", 7 * 2**40 < M, "; 7*2^41 =", 7 * 2**41, ">= M:", 7 * 2**41 >= M)
print("least i with 7*2^i >= M:", min(i for i in range(80) if 7 * 2**i >= M))
# 9*2^i rows
print("least i with 9*2^i > 16e6:", min(i for i in range(80) if 9 * 2**i > 16_000_000), "(C12.40 from 21)")
print("least i with 9*2^i >= M:", min(i for i in range(80) if 9 * 2**i >= M), "(C12.40 to 57, C12.39 from 58)")
print("9*2^57 =", 9 * 2**57, "9*2^58 =", 9 * 2**58)
for name, f, lo in (("3^j", lambda k: 3**k, 16), ("4*3^j", lambda k: 4 * 3**k, 14), ("2^i", lambda k: 2**k, 24),
                    ("3*2^i", lambda k: 3 * 2**k, 23)):
    a = min(k for k in range(100) if f(k) > 16_000_000)
    b = min(k for k in range(100) if f(k) >= M)
    print(f"{name}: least exponent above 1.6e7 = {a} (row needs >= {lo}: {a >= lo}); least exponent >= M = {b}")
# 2^i 3^j joint at 1e16: no member equals 1e16
print("1e16 of the form 2^i3^j (i,j>=3)?", any(2**i * 3**j == 10**16 for i in range(3, 60) for j in range(3, 40)))
# G*P rows
for G, lo in ((3, 3_700_000), (4, 4_000_000), (8, 2_000_000), (9, 1_000_000)):
    Pmin = -(-M // G)
    print(f"{G}P: P >= ceil(M/{G}) = {Pmin} >= {lo}: {Pmin >= lo}")
print("C12.15E needs P >= 631:", -(-M // 3) >= 631)
# c12_55n size: 7000*H <= R with m = 9RH, H <= 10560
print("9*7000*10560^2 =", 9 * 7000 * 10560**2, "< M:", 9 * 7000 * 10560**2 < M)
print("largest H with 63000 H^2 <= M:", isqrt(M // 63000), "check", 63000 * 11952**2 <= M, 63000 * 11953**2 <= M)
# for EVERY admissible H (7 <= H <= 10560, gcd(H,6)=1): if R < 7000H then m = 9RH <= 9*(7000H-1)*H < M
bad = [H for H in range(7, 10561) if gcd(H, 6) == 1 and 9 * (7000 * H - 1) * H >= M]
print("admissible H with 9*(7000H-1)*H >= M (would break the size step):", bad)
# the minimal true R/(7000H) over H (R = ceil(M/(9H)) rounded to a multiple making m = 9RH >= M)
worst = min((-(-M // (9 * H))) / (7000 * H) for H in range(7, 10561) if gcd(H, 6) == 1)
print("min over admissible H of ceil(M/(9H))/(7000H) =", round(worst, 4))
# R > 1 at the smallest H
print("R >= 7000*7 = 49000 > 1")
# c12_55f sweep: N = sqrt(M)
print("isqrt(M) =", isqrt(M), "exact:", isqrt(M)**2 == M)
# 1.02e10 <= M; 1e9 <= M; 16e6 < M
print("1.02e10 <= M:", 10_200_000_000 <= M, "; 1e9 <= M:", 10**9 <= M)
# Window20 => Window: 20(j-a) < m => 500(j-a) < 25 m < 49 m for m > 0
print("Window20 -> Window: 500*(j-a) = 25*(20*(j-a)) < 25*m <= 49*m for m > 0")
# m6 >= 7 under Adm when m6 != 1: m6 coprime to 2,3,5
print("smallest k > 1 coprime to 30:", min(k for k in range(2, 100) if gcd(k, 30) == 1))
