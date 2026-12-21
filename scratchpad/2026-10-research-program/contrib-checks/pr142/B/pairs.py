"""PR 142 referee B: the four-pair mechanism on real cases, in exact integers.
Reads lines of a *.cases file (m x Z H tag oddDivs).  For each odd divisor H of m in the no_long range
(HZ itself if it is in range, and every listed odd divisor), each end l = +-1:
  k in [2, H+1] with X(l(2k+2D)-1) + 2A = 0 mod H;  W = uH^2, J = floor((m+W)/(2W));
  the four pairs (l t, l(t+2D)), t = k + nH, n in {0,1,J,J+1};
checks: position limits, WJ/m in [.493,.507], R(l(t+2D)) - R(lt) = Delta mod (m+1)T,
|Delta| <= (154/625)T, the mixed second difference identity, and at least one pair with equal labels.
Also a bridge check: label(k) against the long-division digit of X/m^3 and the b-adic digit of -X/m^3."""
import sys
from fractions import Fraction

def raw(m, X, k):
    return (m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2)

def lab(m, X, k):
    return (raw(m, X, k) // (2 * m ** 3)) % (m + 1)

def frac_digits(m, X, n):
    b, q = m + 1, m ** 3
    r, out = X % q, []
    for _ in range(n):
        t = b * r
        out.append(t // q)
        r = t % q
    return out  # digit j = out[j-1]

def badic_neg(m, X, n):
    b, q = m + 1, m ** 3
    p, out = -X, []
    for _ in range(n):
        d = (-p) % b        # q = -1 mod b
        out.append(d)
        p = (p - d * q) // b
    return out  # digit i (0-indexed)

stats = dict(cases=0, ends=0, fail=0, matches={1: 0, 2: 0, 3: 0, 4: 0}, bridge=0)
minmargin = None
for line in open(sys.argv[1]):
    f = line.split()
    m, x, Z, HZ = int(f[0]), int(f[1]), int(f[2]), int(f[3])
    a = abs(Z)
    hi = 231 if a == 1 else 159
    Hs = set()
    if 65 <= HZ <= hi:
        Hs.add(HZ)
    if f[5] != "-":
        Hs |= {int(h) for h in f[5].split(",")}
    if not Hs:
        continue
    X = x ** 3
    v = Z ** 3
    A = (X - v) // m
    assert X == m * A + v
    u = abs(v)
    T = 2 * m ** 3
    stats["cases"] += 1
    if stats["cases"] <= 40:  # bridge: which digit the label is
        fd = frac_digits(m, X, 12)
        bd = badic_neg(m, X, 12)
        for kk in range(1, 11):
            assert lab(m, X, kk) == fd[kk], (m, x, kk)       # label k = fractional digit k+1
        for kk in range(1, 11):
            assert lab(m, X, -kk) == bd[kk - 1], (m, x, kk)  # label -k = b-adic digit k-1 of -X/m^3
        stats["bridge"] += 1
    for H in sorted(Hs):
        assert H % 2 == 1 and m % H == 0 and 65 <= H <= hi
        D = m // H
        W = u * H * H
        J = (m + W) // (2 * W)
        assert Fraction(493, 1000) * m <= W * J <= Fraction(507, 1000) * m
        assert 100 * J * H <= m
        for l in (1, -1):
            ks = [k for k in range(2, H + 2) if (X * (l * (2 * k + 2 * D) - 1) + 2 * A) % H == 0]
            assert len(ks) >= 1
            k = ks[0]
            Delta = 4 * (m + 1) * m * l * D * v
            assert 625 * abs(Delta) <= 154 * T
            ts = [k + n * H for n in (0, 1, J, J + 1)]
            q = ts[-1] + 2 * D
            assert 10 * (q + 5) <= m and ts[0] >= 2
            nm = 0
            for t in ts:
                assert (raw(m, X, l * (t + 2 * D)) - raw(m, X, l * t) - Delta) % ((m + 1) * T) == 0
                if lab(m, X, l * t) == lab(m, X, l * (t + 2 * D)):
                    nm += 1
                else:
                    r = raw(m, X, l * t) % T
                    assert (T - Delta <= r < T) if Delta > 0 else (0 <= r < -Delta)
            sd = raw(m, X, l * ts[3]) - raw(m, X, l * ts[2]) - raw(m, X, l * ts[1]) + raw(m, X, l * ts[0])
            assert sd == 2 * m * m * v * J * H * H + T * (X + A) * J * H * H
            stats["ends"] += 1
            if nm == 0:
                stats["fail"] += 1
                print("NO MATCHING PAIR", m, x, Z, H, l, flush=True)
            else:
                stats["matches"][nm] += 1
print(stats)
