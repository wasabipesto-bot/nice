"""Referee B, pull request 342: own exact checks (Fractions and integers only; no floats in any decision).
Written from FIRST.md and the Lean statements; no contributed code used. Standard library only."""
from fractions import Fraction as F
from math import ceil, floor
import sys

LIMIT_BITS = 2_000_000  # size limit: refuse any integer power larger than this many bits


def ipow(a, e):
    if a > 1 and e * a.bit_length() > LIMIT_BITS:
        raise ValueError("size limit")
    return a ** e


def gap(d): return F(1, 8) - 1 / (8 + d)
def cut(d): return F(1, 4) - gap(d) / 2
def rate(d): return gap(d) / 100
def depth(d):
    r = rate(d)
    return 0 if r == 0 else ceil(F(100) / r)   # Lean: x/0 = 0, ceil 0 = 0


out = []
def say(*a): out.append(" ".join(str(x) for x in a))

# ---- A. gap, cut, rate, depth, params over rational delta ----
deltas = set()
for q in range(1, 41):
    for n in range(1, 41 * 4):
        deltas.add(F(n, q))
deltas |= {F(1, 10**6), F(1, 4104), F(32), F(32, 3), F(10**6), F(640000), F(639999)}
bad = 0; switch = []
for d in sorted(deltas):
    e, c, g = gap(d), cut(d), rate(d)
    assert e == d / (8 * (8 + d)) and 0 < e < F(1, 8)
    ok = (0 < c and 0 < g and 100 * g < min(c, 1 - 4 * c) and 1 - c + 6 * g < F(3, 4) + e)
    assert 1 - c + 6 * g == F(3, 4) + F(14, 25) * e
    assert 0 < c < F(1, 4)
    T = depth(d)
    if not (ok and T * e >= 10000 and T >= 80001 and (T - 1) * g < 100 <= T * g):
        bad += 1
    if (min(c, 1 - 4 * c) == c) != (e > F(1, 10)):
        bad += 1
say("A params: deltas tested", len(deltas), "failures", bad,
    "| 1-c+6g = 3/4 + (14/25)eps identically | min(c,1-4c) = 1-4c = 2eps iff eps <= 1/10 iff delta <= 32:",
    (min(cut(F(32)), 1 - 4 * cut(F(32))) == 1 - 4 * cut(F(32))), (min(cut(F(33)), 1 - 4 * cut(F(33))) == cut(F(33))))
say("A depth: depth(640000) =", depth(F(640000)), " depth(639999) =", depth(F(639999)),
    " inf over delta of depth > 80000 (10^4/eps > 80000 since eps < 1/8)")

# ---- B. factor: Q >= p^(7+delta) gives p <= b^(1/8-eps); mutant eps' = delta/64 ----
cases = fails = mfails = 0; mut_example = None
def least_root(X, q):
    lo, hi = 1, 2
    while ipow(hi, q) < X: hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if ipow(mid, q) >= X: hi = mid
        else: lo = mid + 1
    return lo
for q in (1, 2, 3, 4, 8, 64):
    for n in (list(range(1, 3 * q + 1)) if q <= 8 else [1, 16, 64, 192]):
        d = F(n, q)
        for p in range(1, 9):
            Qmin = least_root(ipow(p, 7 * q + n), q)   # least Q with Q^q >= p^(7q+n)
            for Q in sorted({Qmin, Qmin + 1, Qmin + 2, 2 * Qmin, 10 * Qmin}):
                b = p * Q; cases += 1
                ex = F(1, 8) - gap(d)                 # = 1/(8+delta) = q/(8q+n)
                if ipow(p, ex.denominator) > ipow(b, ex.numerator):
                    fails += 1
                exm = F(1, 8) - d / 64                # mutant
                if exm <= 0 or ipow(p, exm.denominator) > ipow(b, exm.numerator):
                    mfails += 1
                    if mut_example is None and p == 2 and d == 1:
                        mut_example = (p, Q, b, d)
            if Qmin > 1 and ipow(Qmin - 1, q) >= ipow(p, 7 * q + n): fails += 1   # minimality sanity
say("B factor: cases", cases, "failures", fails, "| mutant delta/64 failures", mfails, "first p=2,delta=1 example", mut_example)

# ---- C. density_bound (generic): eps = 1/k, p^(8k) <= b^(k-8), eps*s >= 1 ----
def target_le_N(b, p, s, k, loss):
    # b^((3/4+1/k)s) <= b^s / (loss * p^(2s))  <=>  b^((3k+4)s) * (loss*p^(2s))^(4k) <= b^(4ks)
    return ipow(b, (3 * k + 4) * s) * ipow(loss * ipow(p, 2 * s), 4 * k) <= ipow(b, 4 * k * s)

tot = hold = fail_in = below = below_fail = mloss_fail = eq_mut = 0
for k in (9, 10, 12, 16):
    for p in (1, 2, 3):
        for b in list(range(2, 400, 3)) + [p ** 16 if p > 1 else 2, 65536, 65535, 65537]:
            if ipow(p, 8 * k) > ipow(b, k - 8):
                continue
            for s in range(k - 2, k + 3):
                tot += 1
                if s >= k:                           # eps*s >= 1
                    if target_le_N(b, p, s, k, b - 1): hold += 1
                    else: fail_in += 1
                    if not target_le_N(b, p, s, k, b): mloss_fail += 1
                else:
                    below += 1
                    if not target_le_N(b, p, s, k, b - 1): below_fail += 1
# the exact boundary p = b^(1/8-eps), eps*s = 1: b = 2^16, p = 2, k = s = 16
b, p, k, s = 65536, 2, 16, 16
eq_mut = ipow(b, (3 * k + 4) * s) * ipow(b * ipow(p, 2 * s), 4 * k) == ipow(b, 4 * k * s)
say("C density_bound: cases", tot, "| with eps*s>=1: hold", hold, "fail", fail_in,
    "| mutant b for b-1 fails", mloss_fail, "(room; equality at b=2^16,p=2,s=k=16:", eq_mut, ")",
    "| eps*s<1 cases", below, "of which target > N:", below_fail)
# eps*s = 15/16 at the boundary point: fails
say("C boundary eps*s=15/16 (b=2^16,p=2,k=16,s=15): target <= N ?", target_le_N(65536, 2, 15, 16, 65535))

# ---- D. large, payment, floor_bound ----
# large: b^(3/4+eps) >= 8 needs only b >= 16 (16^(3/4) = 8); b >= 64 is what the proof uses (b^(1/2) >= 8)
say("D large: 16^3 == 8^4:", 16 ** 3 == 8 ** 4, " 15^3 < 8^4:", 15 ** 3 < 8 ** 4, " 64 == 8^2 (the Lean route)")
pf = 0; pc = 0
for s in range(1, 60):
    for a in [F(8, s), F(8, s) * (1 + F(1, 10**6)), F(8, s - 1) if s > 1 else F(9)] :
        if ceil(F(8) / a) <= s:
            pc += 1
            N = F(8) ** s                         # smallest N allowed by large's conclusion
            if not (8 * 4 ** s <= a * N): pf += 1
say("D payment: edge cases", pc, "failures", pf)
# mutant: minimum without ceil(8/alpha): alpha = 4^s/N gives L = floor(1/8) = 0 for every N > 0
s, N = 3, F(8) ** 3
a = F(4) ** s / N
say("D mutant (no ceil(8/alpha)): alpha = 4^s/N gives alpha*N/(8*4^s) =", a * N / (8 * 4 ** s), "floor", floor(a * N / (8 * 4 ** s)))
ff = fc = 0
for K in list(range(1, 400)) + [10**12]:
    for num in (-1, 0, 1):
        for den in (2, 7, 10**9):
            z = K + F(num, den)
            if z < 1: continue
            fc += 1
            L = floor(z)
            if not (L >= 1 and z / 2 <= L and z < L + 1 <= 2 * L): ff += 1
say("D floor_bound: cases", fc, "failures", ff)

# ---- E. the sizes at delta = 1 and delta = 1/64 ----
for d in (F(1), F(1, 64)):
    e, c, g, T = gap(d), cut(d), rate(d), depth(d)
    x = 4 / g                                     # startBase = ceil(16^x)
    assert x.denominator == 1
    sb_exp2 = 4 * x.numerator                     # 16^x = 2^(4x)
    say(f"E delta={d}: eps={e} c={c} gamma={g} T={T} 1-c+6g={1-c+6*g} (=3/4+{1-c+6*g-F(3,4)}) "
        f"startBase=16^{x}=2^{sb_exp2}; prefix_rows needs b=10s >= 2^{sb_exp2}, s >= ceil(2^{sb_exp2}/10)")
# threshold M alpha = ceil((4MC/alpha)^(1/25)); C < 1000 since 96+40*3.1416+72*9.8697+sqrt(16*9.8697+1024*3.1416+837) < 998
say("E threshold(M=1,alpha=1): 4C < 4000 < 2^12, so (4C)^(1/25) < 2^(12/25) < 2 and threshold <= 2 (far below startBase)")

# ---- F. smallest sizes where sizes says anything ----
# p = 1 (outside the record: p prime there): b = 10*depth(delta); min over delta is 800010 at delta >= 640000
say("F sizes, p=1: b = 10*depth; depth(640000) =", depth(F(640000)), "-> b = 800010")
best = None
for q in (1, 2, 4, 10, 100):
    for n in range(q * 9, q * 16 + 1):
        d = F(n, q)
        T = depth(d)
        s1 = least_root(ipow(2, 7 * q + n), q)      # least Q = 5s with Q^q >= 2^(7q+n)
        s = max(T, -(-s1 // 5))
        assert ipow(5 * s, q) >= ipow(2, 7 * q + n) and s >= T
        if best is None or s < best[0]:
            best = (s, d, T)
say("F sizes, p=2: least s over the delta grid (step 1/100 in [9,16]):", best[0], "b =", 10 * best[0], "at delta =", best[1], "depth", best[2])
say("F prefix_rows: startBase(rate delta) = ceil(16^(3200(8+delta)/delta)) > 16^3200 = 2^12800 for every delta > 0")

# ---- G. the notes' controls, own code ----
cnt = sum(r // 4 for r in range(4, 105))
famfail = 0
for r in range(4, 105):
    for m in range(1, r // 4 + 1):
        d = F(m, r); e = gap(d); T = depth(d)
        # p = 10^r, Q = 10^(7r+m): Q = p^(7+delta) exactly; b = 10^(8r+m); s = b/10
        # log_b N = s - log_b(b-1) - 2s*r/(8r+m) > s - 1 - 2s*r/(8r+m); compare with (3/4+eps)s at s=b/10
        s = 10 ** (8 * r + m - 1)
        if not (s >= T and s - 1 - 2 * s * F(r, 8 * r + m) >= (F(3, 4) + e) * s): famfail += 1
say("G family p=10^r, Q=10^(7r+m), r<=104, m<=r/4: cases", cnt, "failures", famfail, "| floor grid 30*5*3 =", 30 * 5 * 3)
p, Q, s, d = 2, 130, 26, F(1, 64); b = p * Q
hyp = ipow(Q, 64) >= ipow(2, 7 * 64 + 1)
a = (F(3, 4) + gap(d)) * s
N = F(ipow(b, s), (b - 1) * ipow(p, 2 * s)); raw = F(ipow(b, s), ipow(p, 2 * s))
below_target = ipow(N.numerator, a.denominator) < ipow(b, a.numerator) * ipow(N.denominator, a.denominator)
upper = ipow(b, a.numerator) * ipow(raw.denominator, a.denominator) <= ipow(raw.numerator, a.denominator)
say("G control p=2,Q=130,b=260,s=26,delta=1/64: Q>=p^(7+delta)", hyp, "| depth", depth(d), "> s | N < target", below_target,
    "| target <= b^s/p^(2s)", upper)
ok0 = all(((10 ** 8) ** s // 10 ** (2 * s)) ** 4 == (10 ** 8) ** (3 * s) for s in range(1, 6))
say("G control delta=0, p=10, b=10^8: (b^s/p^(2s))^4 == b^(3s) for s=1..5:", ok0, "| gap(0) =", gap(F(0)), "rate(0) =", rate(F(0)), "Lean depth(0) =", depth(F(0)))

# ---- H. mutants of the parameter choice ----
def params_with(e, c, g): return 0 < c and 0 < g and 100 * g < min(c, 1 - 4 * c) and 1 - c + 6 * g < F(3, 4) + e
m1 = [d for d in sorted(deltas) if not params_with(d / 64, F(1, 4) - d / 128, d / 6400)]
say("H mutant eps=delta/64: params fails first at delta =", m1[0] if m1 else None, "(expect 32/3); fails at delta=32/3:",
    not params_with(F(32, 3) / 64, F(1, 4) - F(32, 3) / 128, F(32, 3) / 6400), "; factor fails at p=2,Q=256,b=512,delta=1:", 2 ** 64 > 512 ** 7)
m2 = sum(1 for d in deltas if params_with(gap(d), F(1, 4) - gap(d), gap(d) / 100))
m3 = sum(1 for d in deltas if params_with(gap(d), cut(d), gap(d) / 50))
say("H mutant cut=1/4-gap: deltas where params holds", m2, "of", len(deltas), "| mutant rate=gap/50: holds", m3)
d = F(1); g = rate(d); sm = ceil(F(50) / g)
say("H mutant depth=ceil(50/rate): at delta=1, s =", sm, "satisfies it but ceil(100/gamma) =", ceil(F(100) / g), "> s")
say("H mutant delta=0: gap 0, rate 0, params false:", not params_with(gap(F(0)), cut(F(0)), rate(F(0))))

print("\n".join(out))
