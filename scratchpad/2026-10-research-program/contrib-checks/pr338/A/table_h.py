# Referee A, PR 338 (h): for b = 10s <= 100 and p | b, the real N = b^s/((b-1)p^(2s)) of `density`, and two easy
# obstructions to lowerCount b s 1 N: (E) some xi in [0,1) leaves `wide` empty (iff 99N/200 < 1, since the
# half-open interval [N/2 - xi, 199N/200 - xi) of length 99N/200 slides over a full period);
# (K) every xi leaves at most ceil(99N/200) <= 3s points, so removing one letter of each nodup point (<= 3s
# letters) leaves #Z >= 7s and no good point.  Cases with neither obstruction need a search (search_h.py).
from fractions import Fraction as Fr
from math import ceil, floor
for b in range(20, 101, 10):
    s = b // 10
    for p in [d for d in range(1, b + 1) if b % d == 0]:
        N = Fr(b**s, (b - 1) * p**(2 * s))
        ell = Fr(99, 200) * N
        maxpts = ceil(ell)             # at most this many integers in a half-open interval of length ell
        tag = 'E' if ell < 1 else ('K' if maxpts <= 3 * s else 'search')
        if N > Fr(1, 10**6):
            print(f"b={b} s={s} p={p} N={float(N):.6g} 99N/200={float(ell):.4g} max#wide={maxpts} 3s={3*s} -> {tag}")
# explicit empty grid at b=20, p=2 (the largest-N p > 1 at b=20)
b, s, p = 20, 2, 2
N = Fr(b**s, (b - 1) * p**(2 * s)); xi = Fr(32, 100)
lo, hi = ceil(N / 2 - xi), ceil(Fr(199, 200) * N - xi)
print('b=20 p=2 N =', N, ' xi =', xi, ' wide = Ico', lo, hi, ' size', max(0, hi - lo))
