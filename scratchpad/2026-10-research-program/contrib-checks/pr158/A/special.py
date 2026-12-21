"""Referee A, PR 158: (i) odd squares mod 2^m uniform on 1 mod 8, four roots each, m = 3..20;
(ii) b = 2^a, even roots n = 2^v u with h = a - 2v in {1,2}: first square/cube labels, and the exact
fraction of the class (n mod b^2, ord_2 n = v) with E_2 (4 distinct low digits) against 1 - 2^(4-h)/b,
and the distribution of the next square label ((u^2-1)/2^h mod b) on multiples of 2^(3-h). Own code."""
from collections import Counter
from fractions import Fraction as Fr
for m in range(3, 21):
    M = 1 << m
    cnt = Counter((u * u) % M for u in range(1, M, 2))
    ok = set(cnt) == set(range(1, M, 8)) and set(cnt.values()) == {4}
    if not ok:
        print("odd squares FAIL m =", m)
print("odd squares mod 2^m, m=3..20: checked")
for a in range(3, 12):
    b = 1 << a
    for v in range(1, a):
        h = a - 2 * v
        if h not in (1, 2):
            continue
        tot = good = 0
        labels = set()
        nxt = Counter()
        for n in range(0, b * b):
            if n == 0 or (n & -n) != (1 << v):
                continue
            tot += 1
            s, c = n * n, n ** 3
            labels.add((s % b, c % b))
            d = [s % b, (s // b) % b, c % b, (c // b) % b]
            if len(set(d)) == 4:
                good += 1
            nxt[(s // b) % b] += 1
        step = 1 << (3 - h)
        unif = set(nxt) == set(range(0, b, step)) and len(set(nxt.values())) == 1
        frac = Fr(good, tot)
        lim = 1 - Fr(2 ** (4 - h), b)
        print(f"a={a} b={b} v={v} h={h}: first labels {sorted(labels)}; next square label uniform on multiples of {step}: {unif};"
              f" Pr(E2|class)={frac} = {float(frac):.4f} <= 1-2^(4-h)/b = {lim} : {frac <= lim}; <= 1-2/b: {frac <= 1 - Fr(2, b)}")
