import sys, time
sys.path.insert(0, '.')
from design import *
from itertools import combinations_with_replacement as cwr
t0 = time.time()
worst = None
for b in list(range(20, 81)) + [100, 128, 150]:
    o = offsets(b); p = b - 1; q = p + 1; t = o['t0']; s = o['sigma']; e0 = o['eps0']; z = o['z']
    assert Fr(12, 100) / (p + Fr(2, 10)) <= s <= Fr(12, 100) / (p - Fr(4, 10))
    assert Fr(27, 100) - Fr(24, 1000) / p <= z <= Fr(27, 100) + Fr(52, 1000) / p and (p % 2 == 0 or z >= Fr(27, 100))
    assert all(wl <= Fr(67, 64 * p) for wl in o['wts'][1:]) and sum(o['wts'][1:]) == 1
    den = 1
    for x in t[1:]: den = den * x.denominator // gcd(den, x.denominator)
    ti = [0] + [int(x * den) for x in t[1:]]
    sums = sorted(sum(ti[j] for j in S) for r_ in range(4) for S in cwr(range(1, q + 1), r_))
    mingap = min(y - x for x, y in zip(sums, sums[1:]))
    ratio = Fr(mingap, den) / e0
    assert ratio >= 1, ('5.1b', b)
    assert 1 - 3 * z >= e0 and z < 2 * t[1] and sums[-1] == 3 * ti[q] and all(t[j] < t[j + 1] for j in range(1, q))
    if worst is None or ratio < worst[0]: worst = (ratio, b)
print('Lemma 5.1 (a),(b) exact for b in [20,80] and 100,128,150: all sums of <= 3 offsets pairwise >= eps0 apart; smallest (min gap)/eps0 = %s at b=%d  (%.1fs)' % (worst[0], worst[1], time.time() - t0))
