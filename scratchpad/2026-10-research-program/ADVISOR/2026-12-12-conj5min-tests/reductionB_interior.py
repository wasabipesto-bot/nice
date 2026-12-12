"""Interior condition of the construction (the analogue of (8)) for prime and composite p = b - 1, exact rationals.
Prime p (no lifts): cube bulk law (2). Composite p (lifted variant, answer 2): u = (2 u^(U1) + u^(U2))/3 from (27).
Marginals by (34)/(10), t1 = 3/20, z = 0.27 (nominal), A_j = A' + (e_{j-1} - w)/10 with equal spacings.
Reports min entry of A_*, A', A_j against 1/(2(p-1))."""
import sys
from fractions import Fraction as Fr
from math import gcd
def is_prime(n): return n > 1 and all(n % k for k in range(2, int(n ** .5) + 1))
def ulaw(b, lifted):
    p = b - 1
    if not lifted:
        u = [Fr(1, p)] + [Fr(p - 2, p * (p - 1))] * (p - 1) + [Fr(1, p)]
        return u
    d = p if p % 2 else 2 * p
    us = []
    for kk in (1, 2):
        f = Fr(3 * kk * p * p, d * d); a, s = f.numerator, f.denominator
        g = gcd(a, p); U = s * p * p // g
        cnt = [0] * b; tot = 0
        for R in range(U):
            if R % p: cnt[b * R // U] += 1; tot += 1
        us.append([Fr(c, tot) for c in cnt])
    return [(2 * us[0][c] + us[1][c]) / 3 for c in range(b)]
def check(b, lifted):
    p = b - 1; t1 = Fr(3, 20); z = Fr(27, 100)
    u = ulaw(b, lifted)
    Abar = [Fr(5, b) - 3 * u[0]] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    assert sum(Abar) == 1, sum(Abar)
    As0 = Abar[0] / (2 * (1 - t1)); As = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
    Ap = [(Abar[c] - (1 + t1 - z) * As[c]) / (z - t1) for c in range(p)]
    w = [Fr(1, p)] * p
    Aj = [[Ap[c] + (Fr(1 if c == j else 0) - w[c]) / 10 for c in range(p)] for j in range(p)]
    mn = min(min(As), min(Ap), min(min(x) for x in Aj))
    return mn, Fr(1, 2 * (p - 1))
if __name__ == '__main__':
  for b in list(range(8, 41)) + [64, 65, 100, 101, 128, 129, 200, 257, 500, 1001]:
    p = b - 1; lifted = not is_prime(p); mn, thr = check(b, lifted)
    print(f"b={b} p={p} {'composite (lifted)' if lifted else 'prime'}: min entry*p = {float(mn * p):.4f}, threshold*p = {float(thr * p):.4f}: {'holds' if mn > thr else 'FAILS'}")
