# Referee A, PR 286: the four constants, the cube identities, and the sizes at which K*rate < 12K^2.
import resource
from fractions import Fraction as F
from decimal import Decimal as Dec, getcontext
try:
    resource.setrlimit(resource.RLIMIT_AS, (1 << 30, 1 << 30))
except Exception:
    pass
getcontext().prec = 50
PI = Dec("3.14159265358979323846264338327950288419716939937510582")
PI2 = PI * PI
assert 12 * 2704 == 32448 and 12 * 16224 == 194688 and 12 * 36 * 16 == 6912
assert 525 * 36 * 57 ** 2 == 61406100 and 57 ** 2 == 3249 and 16224 == 6 * 2704
print("constants: 12*2704=32448, 12*16224=194688, 12*36*16=6912, 525*36*57^2=61406100: exact")
# symbolic identities on rational cubes: K = d^3, R = q^3
for d in (F(1), F(2), F(3, 2), F(7)):
    for q in (F(1), F(5), F(2, 3), F(11)):
        K, R = d ** 3, q ** 3
        assert R * K * (1 / (q * d)) ** 3 == 1
        assert K * K * d * d == K * d ** 5           # off term: K^2 D^2 = K D^5
        assert d ** 5 / (q * d) ** 2 == K / q ** 2   # cubic term: D^5/(QD)^2 = K/Q^2
        for w in (F(1, 24), F(1, 100)):
            for Hm in (F(1), F(49, 20)):
                base = (2704 + 16224 * Hm) / (w * w * R * K)
                U = 36 * w * (4 * d / (R * w)) ** 2
                Vw = 36 * w * (57 * (1 / (q * d)) / w) ** 2
                # three_counts -> K*rate, with pi^2 factored out of the cubic term
                lhs = 12 * K * K * base + 12 * K * K * U
                rhs = K * ((32448 + 194688 * Hm) / (w * w * R) + 6912 * d ** 5 / (w * R * R))
                assert lhs == rhs
                assert 525 * d ** 5 * Vw == K * 61406100 / (w * q * q)
print("identities RK(1/(QD))^3=1, K^2D^2=KD^5, D^5/(QD)^2=K/Q^2 and base/off/cubic parts: exact on 64 rational cases")

def H(m):
    if m <= 200000:
        s = F(0)
        # exact for small m, decimal otherwise
        if m <= 3000:
            for n in range(1, m + 1):
                s += F(1, n)
            return Dec(s.numerator) / Dec(s.denominator)
    # upper bound H_m <= ln m + 1/(2m) + 0.5773 (gamma < 0.5773) + tiny; use ln(m) + 0.5773 + 1/(2m)
    return Dec(m).ln() + Dec("0.5773") + Dec(1) / (2 * m)

def ratio(K, m, R):
    w = Dec(1) / (4 * m)
    Kd = Dec(K)
    rate = ((32448 + 194688 * H(m)) / (w * w * R) + 6912 * Kd ** (Dec(5) / 3) / (w * R * R)
            + 61406100 * PI2 / (w * R ** (Dec(2) / 3)))
    return Kd * rate / (12 * Kd * Kd)

print("smallest R (to 3 digits) with K*rate < 12K^2, at the most favourable m = 6K (24Kw = 1):")
for e in (0, 1, 2, 3, 5, 8, 10, 13, 16, 20, 26, 33, 40):
    K = 2 ** e
    m = 6 * K
    lo, hi = Dec(1), Dec(10) ** 40
    for _ in range(200):
        mid = (lo * hi).sqrt()
        if ratio(K, m, mid) < 1:
            hi = mid
        else:
            lo = mid
    print("K=2^%d m=%d R*=%.3E  (terms at R*: ratio=%.4f)" % (e, m, hi, ratio(K, m, hi)))
# At fixed R the ratio only grows with m (H_m up, 1/w up): check one row
assert ratio(1, 7, Dec(10) ** 14) > ratio(1, 6, Dec(10) ** 14)
print("the cubic term alone needs R^(2/3) > 2*61406100*pi^2 when 24Kw = 1, i.e. R > %.4E" % ((2 * 61406100 * PI2) ** (Dec(3) / 2)))
