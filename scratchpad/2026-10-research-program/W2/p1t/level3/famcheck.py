# famcheck.py (W2/P1T level 3): checks every inequality of the proof of Theorem E (Section 9) on actual data, b = 2q.
# For each even depth-2 node p (parent): w1 = odd letters among s1, k1; (x, y) = (Pi2(p), Pi3(p)); o = w1 + x + y;
# N = surviving tau (children counted once per tau, i.e. members/2); n11, n00 = members (per tau) with (Pi2,Pi3) of
# the member = (1,1) resp. (0,0); F = sum over members (per tau) of (Lb - 6), Lb the parity bound.
# Checks: N >= q - E (E = the exclusion bound of the proof), n11, n00 <= (q+1)/2, F >= the family bound of the proof,
# for every r0: n_{0y} = n_{1y}, and the per-r0 total >= 0 when q >= the proof's threshold.
import sys
from collections import defaultdict
def Lb(P2, P3, o, special):
    e = 6 - o
    if P2 != P3: return 2 * max(e, o)
    u = e if P2 == 0 else o
    if u >= 2: return 6 if u == 2 else 2 * u
    if not special: return 2
    return 4 if o == 1 else 0
def run(b):
    q = b // 2; b2, b3 = b*b, b**3
    bad = []; cnt = defaultdict(lambda: defaultdict(int)); tot = defaultdict(int)
    for P in range(0, b2, 2):
        W = [P*P % b, (P*P // b) % b, P**3 % b, (P**3 // b) % b]
        if len(set(W)) != 4: continue
        r0 = P % b; s = r0 // 2; special = (3*s - 1) % q == 0
        w1 = W[1] % 2 + W[3] % 2
        x, y = (P*P // b2) % 2, (P**3 // b2) % 2
        o = w1 + x + y
        cnt[r0][(x, y)] += 1
        N = n11 = n00 = 0; F = 0
        for t in range(q):  # tau = t; t and t+q give the same member letters
            R = P + t * b2
            s2 = (R*R // b2) % b; k2 = (R**3 // b2) % b
            U = W + [s2, k2]
            if len(set(U)) != 6: continue
            N += 1
            P2, P3 = (R*R // b3) % 2, (R**3 // b3) % 2
            assert sum(v % 2 for v in U) == o
            if (P2, P3) == (1, 1): n11 += 1
            if (P2, P3) == (0, 0): n00 += 1
            F += Lb(P2, P3, o, special) - 6
        # exclusion bound E: evens of W count against an even new letter, odds against an odd one, +1 if same parity
        ev = sum(1 for v in W if v % 2 == 0); od = 4 - ev
        E = (ev if x == 0 else od) + (ev if y == 0 else od) + (1 if x == y and not special else 0)
        if special and x == y and N == 0: E = q  # all-collide family allowed to be empty
        if N < q - E: bad.append(("N", P, N, q - E))
        if n11 > (q + 1) // 2 or n00 > (q + 1) // 2: bad.append(("n", P))
        nN = q - E if N > 0 else 0
        if o == 0: fb = (6 * nN - 10 * ((q + 1) // 2)) if not special else (6 * nN - 12 * ((q + 1) // 2) if N else 0)
        elif o == 1: fb = (4 * nN - 8 * ((q + 1) // 2)) if not special else (4 * nN - 6 * ((q + 1) // 2))
        elif o in (2, 4): fb = 2 * nN - (q + 1) // 2 * 2 // 2 * 1 - 0
        else: fb = 0
        if o in (2, 4): fb = 2 * nN - (q + 1)  # 2(N - n) >= 2(q-E) - (q+1)
        if N > 0 and F < fb: bad.append(("F", P, o, F, fb))
        tot[r0] += F
    for r0, c in cnt.items():
        if c[(0, 0)] != c[(1, 0)] or c[(0, 1)] != c[(1, 1)]: bad.append(("theta", r0, dict(c)))
    neg = [r0 for r0 in tot if tot[r0] < 0]
    print(f"b={b} q={q} parents={sum(sum(c.values()) for c in cnt.values())} violations={len(bad)} {bad[:3]} r0 with negative total={len(neg)} total={sum(tot.values())}")
for b in map(int, sys.argv[1:]): run(b)
