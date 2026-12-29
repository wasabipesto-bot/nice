# Referee A, PR 254: (i) from which integer p on is c*Q*(199/200)^floor(p/1000) < 1 (c = 2) and < 1/2 (c = 4),
# at Q = p^6 and Q = p^23; exact integer comparison c*p^e*199^t < 200^t on the decisive blocks.
# (ii) the same with the mutant (99/100) for orientation.
import math

def last_fail(e, c, num=199, den=200):
    # f(p) fails iff c*p^e*num^t >= den^t, t = p//1000. Within a block t, failure set is p >= root.
    # Find the largest t whose block [1000t, 1000t+999] contains a failure; return largest failing p.
    lr = math.log(den / num)
    # float estimate of crossing t: t*lr = log c + e*log(1000t)
    t = 1
    while t * lr <= math.log(c) + e * math.log(1000 * t + 999):
        t *= 2
    lo, hi = 1, t  # last t with failure at block top lies in [lo, hi]
    def block_fails(t):
        p = 1000 * t + 999
        return c * p**e * num**t >= den**t
    # monotone in t eventually; binary search on block_fails
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if block_fails(mid): lo = mid
        else: hi = mid - 1
    t = lo
    assert block_fails(t) and not block_fails(t + 1) and not block_fails(t + 2)
    # largest failing p in block t: p^e >= den^t/(c*num^t)
    A = den**t; B = c * num**t
    pmin_fail = None
    lo_p, hi_p = 1000 * t, 1000 * t + 999
    while lo_p < hi_p:  # least p in block with failure
        mid = (lo_p + hi_p) // 2
        if B * mid**e >= A: hi_p = mid
        else: lo_p = mid + 1
    return t, 1000 * t + 999, lo_p

for e in (6, 23):
    for c, name in ((2, '< 1'), (4, '< 1/2')):
        t, pmax, pfirst = last_fail(e, c)
        print(f"Q=p^{e}, 2Q(199/200)^floor(p/1000) {name}: fails throughout p in [{pfirst}, {pmax}] (t={t}); holds for every p >= {pmax+1}")
for e in (6, 23):
    t, pmax, pfirst = last_fail(e, 2, 99, 100)
    print(f"[orientation] mutant 99/100 at Q=p^{e}, < 1: holds for every p >= {pmax+1}")
# the accuracy condition eps = p^(-1/10) <= .001 needs p >= 10^30; at p = 10^30 the bound is:
p = 10**30
t = p // 1000
for e in (6, 23):
    print(f"at p=10^30, Q=p^{e}: log10 of 2Q(199/200)^t = {math.log10(2) + e*30 + t*math.log10(199/200):.4e}")
