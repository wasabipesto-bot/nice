"""pr342 referee A: exact rational checks of the size choice (own code, standard library only)."""
from fractions import Fraction as F
from math import ceil, floor, log10, pi, sqrt
import resource
resource.setrlimit(resource.RLIMIT_AS, (1 << 30, 1 << 30))


def sizes(d, gapf=None, cutf=None, ratef=None, depthk=100):
    e = F(1, 8) - 1 / (8 + d) if gapf is None else gapf(d)
    c = F(1, 4) - e / 2 if cutf is None else cutf(e)
    g = e / 100 if ratef is None else ratef(e)
    T = ceil(F(depthk) / g) if g != 0 else 0
    return e, c, g, T


def params_ok(e, c, g):
    return (0 < c, 0 < g, 100 * g < min(c, 1 - 4 * c), 1 - c + 6 * g < F(3, 4) + e)


print("== (a) the choice at sample deltas")
for d in [F(1), F(1, 64), F(1, 4), F(1, 10**6), F(32), F(33), F(10**6)]:
    e, c, g, T = sizes(d)
    assert e == d / (8 * (8 + d))
    assert 1 - c + 6 * g == F(3, 4) + F(56, 100) * e
    assert min(c, 1 - 4 * c) == (2 * e if e <= F(1, 10) else c)
    print(f"delta={d}: eps={e} c={c} gamma={g} T={T} params={params_ok(e, c, g)} "
          f"min={'2eps' if 2*e <= c else 'c'} startBase=16^{F(4)/g}")

print("== (g) contributed parameter grid recounted")
pairs = [(r, m) for r in range(4, 105) for m in range(1, r // 4 + 1)]
print("pairs", len(pairs), "distinct deltas", len({F(m, r) for r, m in pairs}))
for r, m in pairs:
    d = F(m, r)
    e, c, g, T = sizes(d)
    assert all(params_ok(e, c, g))
    assert 10000 <= e * T and T >= 80000          # depth_cost, with the stronger 80000
    assert F(r, 8 * r + m) == F(1, 8) - e          # boundary family: p = b^(1/8-eps) exactly
    # exponent of N in base b at s, with log_b(b-1) replaced by its upper bound 1:
    s = 10 ** (8 * r + m - 1)
    assert s - 1 - 2 * s * F(r, 8 * r + m) - (F(3, 4) + e) * s == e * s - 1 >= 0
print("grid ok")

print("== (g) control p=2, Q=130, b=260, s=26, delta=1/64")
p, Q, s, d = 2, 130, 26, F(1, 64)
b = p * Q
assert b == 10 * s
print("cofactor 2^(449/64) <= 130:", p ** 449 <= Q ** 64)
e, c, g, T = sizes(d)
print("eps", e, "T", T, "depth too small:", T > s)
a = (F(3, 4) + e) * s
A, D = a.numerator, a.denominator
lhs = b ** A                                   # (b^a)^D
raw_D = b ** (s * D)                           # (b^s)^D ; N^D = raw_D / ((b-1)^D * p^(2sD))
den_raw = p ** (2 * s * D)
print("target > N:", lhs * (b - 1) ** D * den_raw > raw_D)
print("target <= b^s/p^(2s):", lhs * den_raw <= raw_D)
print("eps*s =", e * s, "(< 1: the b-1 payment of density_bound is not available)")

print("== (g) control delta=0, p=10, Q=10^7")
p = 10; b = p ** 8
for s in (1, 2, 5):
    assert (b ** s) ** 4 == b ** (3 * s) * p ** (8 * s)   # b^s/p^(2s) = b^(3s/4) exactly
print("b^s/p^(2s) = b^(3s/4) exactly; N = that/(b-1) < b^(3s/4): target fails, as it must")
e, c, g, T = sizes(F(0))
print("delta=0: eps", e, "gamma", g, "params", params_ok(e, c, g))

print("== (d) floor lemma at and next to integers")
cnt = 0
for k in range(1, 60):
    for num, den in [(-1, 10**9), (0, 1), (1, 10**9), (1, 2), (-1, 2), (999, 1000)]:
        z = k + F(num, den)
        if z < 1:
            continue
        L = floor(z)
        assert L >= 1 and z < L + 1 <= 2 * L and L >= z / 2
        cnt += 1
print("floor cases", cnt, "ok; tight case z -> 2^- gives L=1, z/2 -> 1^-")
# payment: 8*4^s <= s*alpha*4^s <= alpha*8^s <= alpha*N ; s < 2^s
for s in range(0, 200):
    assert s < 2 ** s

print("== mutants")
muts = {
    "gap=delta/64": dict(gapf=lambda d: d / 64),
    "cut=1/4-gap": dict(cutf=lambda e: F(1, 4) - e),
    "rate=gap/50": dict(ratef=lambda e: e / 50),
}
for name, kw in muts.items():
    for d in [F(1, 64), F(1), F(10), F(32, 3), F(11)]:
        e, c, g, T = sizes(d, **kw)
        print(f"{name} delta={d}: params={params_ok(e, c, g)}")
# gap=delta/64 against factor: at the boundary p^(8+delta)=b, is p <= b^(1/8-delta/64)?
for d in [F(1, 64), F(1, 4), F(1)]:
    need = F(1, 8) - d / 64
    have = 1 / (8 + d)
    print(f"gap=delta/64 delta={d}: exponent needed {need} vs log_b p at boundary {have}: factor holds={have <= need}")
# depth = ceil(50/rate): sizes claims ceil(100/gamma) <= s at s = minimum
for d in [F(1), F(1, 64)]:
    e, c, g, T50 = sizes(d, depthk=50)
    print(f"depth50 delta={d}: s=T50={T50}, ceil(100/gamma)={ceil(100/g)} <= s: {ceil(100/g) <= T50}; eps*s={e*T50}")
# minimum without ceil(8/alpha): alpha = 4^s/N makes alpha*N/(8*4^s) = 1/8 -> floor 0
print("minimum w/o ceil(8/alpha): alpha=4^s/N gives alpha*N/(8*4^s)=1/8, L=0 (statement false for such alpha)")
print("smallest alpha for L>0 from N>=8^s alone: 8*2^-s; ceil(8/alpha)<=s asks alpha>=8/s (far stronger)")

print("== (f) admissible points (magnitudes by floating logs, for orientation only)")
C = (64 + 36 * pi**2) + (32 + 40 * pi + 36 * pi**2) + sqrt(16 * pi**2 + 1024 * pi + 837)
print("C ~", round(C, 3), " threshold(M=1,alpha=1) =", ceil((4 * C) ** (1 / 25)))
for d, p in [(F(1), 2), (F(1, 64), 2)]:
    e, c, g, T = sizes(d)
    s = max(T, 8)
    b = 10 * s
    Q = b // p
    assert p * Q == b and F(p) ** 8 <= Q
    lN = s * log10(b) - log10(b - 1) - 2 * s * log10(p)
    lT = float((F(3, 4) + e) * s) * log10(b)
    lL = lN - log10(16) - s * log10(4)
    print(f"delta={d} alpha=1: s={s} b={b} p={p} Q={Q} log10 N~{lN:.6g} >= log10 b^((3/4+eps)s)~{lT:.6g}; log10 L >~ {lL:.6g}")
    print(f"   link: b >= 16^{F(4)/g} (log10 ~ {float(F(4)/g)*log10(16):.6g}), so s = b/10 >= 10^{float(F(4)/g)*log10(16)-1:.6g}")
