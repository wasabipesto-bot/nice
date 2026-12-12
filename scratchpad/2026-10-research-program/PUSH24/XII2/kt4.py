"""KT4 (kill test for mixed G3-F): every base lo..hi with 12 | m, 9 not | m, b mod 5 != 1.  Families by brute force
(G3: x = 3r, 3r^3 = +-1 mod m/3; F: x = 2r, r^3 = t mod 2M4, t in +-1, +-2, M4 = m/4).  J, K by the C12 carry /
long-division definitions (cls4_lib).  Every ordered mixed pair with K(a) + J(c) >= L is printed with mix_closed(b)
(PROOF4's prediction: none in a base where mix_closed is True); digit-sum survivors get a full niceness test."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from cls4_lib import Jfull, Kfull
from lib4 import mix_closed
from xlib import digits
lo, hi = int(sys.argv[1]), int(sys.argv[2])
nb = npair = nword = nds = 0; viol = 0; nice = []
for b in range(lo, hi + 1):
    m = b - 1
    if m % 12 or m % 9 == 0 or b % 5 == 1: continue
    nb += 1; M3, M4 = m // 3, m // 4; L = -(-b // 5)
    G = [3 * r for r in range(1, M3) if (3 * pow(r, 3, M3)) % M3 in (1, M3 - 1)]
    F = []
    for r in range(1, 2 * M4):
        y = pow(r, 3, 2 * M4)
        if y in (1, 2, 2 * M4 - 1, 2 * M4 - 2): F.append(2 * r)
    Jd = {x: Jfull(b, x, L) for x in G + F}; Kd = {x: Kfull(b, x, L) for x in G + F}
    closed = mix_closed(b)[0]
    for A, C in ((G, F), (F, G)):
        for a in A:
            for c in C:
                if Kd[a] + Jd[c] < L: continue
                npair += 1; viol += closed
                us = range(max(1, L - Jd[c]), min(Kd[a], L - 1) + 1); nword += len(us)
                for u in us:
                    v = L - u; nm = (a * u + c * v) % m
                    if (nm * nm * (nm + 1) - m * (m + 1) // 2) % m == 0:
                        nds += 1
                        n = a * ((b ** u - 1) // m) * b ** v + c * ((b ** v - 1) // m)
                        d = digits(n * n, b) + digits(n ** 3, b)
                        if len(d) == b and len(set(d)) == b: nice.append((b, a, c, u))
                print("PAIR", b, "G3-F" if A is G else "F-G3", a, c, "K=%d J=%d L=%d" % (Kd[a], Jd[c], L), "mix_closed=%s" % closed, flush=True)
print("SUMMARY %d..%d: bases %d, end-passing mixed G3-F pairs %d (in bases the lemmas close: %d), words %d, digit-sum survivors %d, nice %s" % (lo, hi, nb, npair, viol, nword, nds, nice))
