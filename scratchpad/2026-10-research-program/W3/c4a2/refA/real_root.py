# Referee A: real roots at p=7, Q=10 (b=70, s=7, m=14). Own program.
# (b) the children at depth i trace a slope-3 affine line between two bins, for every node
#     at depths 1..4 (exhaustive over all roots, clean or not) and random nodes at depths 5, 6;
# (c) on clean completed roots, under a chosen match, the trial's pool (from the slot rules
#     of S §2) equals p*q(P1,P2) computed from the report's A_M, A_B, at every depth;
# Lemma 1's identities (exact, on the actual line): pi_RR = H(i,i)-H(i,s)-H(s,i)+H(s,s), etc.;
# exact E_unif q vs E_ind q: signs of the without-replacement terms and the bound
#     E_ind q <= tau1*tau2 + sum g g |pi_AB - |A||B|/b^2|  (Lemma 1's slack taken exactly).
import random, itertools, math
def cb(n, k):
    return math.comb(n, k) if 0 <= k <= n else 0
from fractions import Fraction as F

p, Q = 7, 10
b = p * Q; s = b // 10; m = 2 * s
random.seed(20261230)

def words(u, i):
    # low-first digits of W_{k,i} = Q^i (Q^-i u^k mod p^i), k = 2, 3
    out = []
    for k in (2, 3):
        W = Q**i * ((pow(Q, -i, p**i) * pow(u, k)) % p**i)
        dig = []
        for _ in range(i):
            dig.append(W % b); W //= b
        assert W == 0
        out.append(dig)
    return out

def line_of(u, i):
    # children u + p^i t, t in [0,p): new digit pair at position i
    pts = []
    for t in range(p):
        w2, w3 = words(u + p**i * t, i + 1)
        pts.append((w2[i], w3[i]))
    return pts

def check_line(u, i):
    pts = line_of(u, i)
    w2, w3 = words(u, i)
    for t in range(p):  # extension property
        v2, v3 = words(u + p**i * t, i + 1)
        if v2[:i] != w2 or v3[:i] != w3:
            return False, "extension"
    c1 = {x % Q for x, _ in pts}; c2 = {y % Q for _, y in pts}
    if len(c1) != 1 or len(c2) != 1:
        return False, "bins"
    x1 = [x // Q for x, _ in pts]; x2 = [y // Q for _, y in pts]
    if len(set(x1)) != p or len(set(x2)) != p:
        return False, "bijective"
    betas = {(x2[t] - 3 * x1[t]) % p for t in range(p)}
    if len(betas) != 1:
        return False, "slope"
    return True, (c1.pop(), c2.pop(), betas.pop())

nodes = 0; bad = 0
for i in range(1, 5):
    for r in range(p**(i - 1)):
        u = 2 + p * r  # all roots mod p^i with u = 2 mod p
        ok, why = check_line(u, i); nodes += 1
        if not ok:
            bad += 1; print("FAIL (b)", u, i, why)
for i in (5, 6):
    for _ in range(300):
        u = 2 + p * random.randrange(p**(i - 1))
        ok, why = check_line(u, i); nodes += 1
        if not ok:
            bad += 1; print("FAIL (b)", u, i, why)
print(f"(b) slope-3 line between two bins, extension preserved: nodes checked={nodes} "
      f"(exhaustive at depths 1-4, 300 random at 5 and 6), failures={bad}")

# clean completed roots by DFS
def clean_roots(limit):
    res = []
    stack = [(2, 1)]
    while stack and len(res) < limit:
        u, i = stack.pop()
        w2, w3 = words(u, i)
        letters = [x for pair in zip(w2, w3) for x in pair]
        if 0 in letters or len(set(letters)) != len(letters):
            continue
        if i == s:
            res.append(u); continue
        ts = list(range(p)); random.shuffle(ts)
        for t in ts:
            stack.append((u + p**i * t, i + 1))
    return res

roots = clean_roots(4)
print("clean roots used:", roots)
d = 3; z = (3 * b) // 4; l = b - z - d
print(f"toy sizes (outside S(1); d relaxed): b={b} m={m} d={d} z={z} l={l}")
fails = 0; rows = 0
maxratio = F(0)
for u in roots:
    w2, w3 = words(u, s)
    E = [x for pair in zip(w2, w3) for x in pair]
    Eset = set(E); C = [x for x in range(b) if x not in Eset]
    for a in (0, 1, 3):
        k = l - m + a
        alpha = F(a, m); kappa = F(k, len(C))
        # one sample match for the pool check
        Vs = set(random.sample(E, a)); T0 = set(random.sample(C, k))
        T = (Eset - Vs) | T0
        for i in range(1, s):
            ui = u % p**i
            pts = line_of(ui, i)
            Ei = set(E[:2 * i]); Ri = Eset - Ei
            # path pair at depth i is in R_i
            assert E[2 * i] in Ri and E[2 * i + 1] in Ri
            S = lambda j: {x for x in range(1, b) if x not in set(E[:2 * j])}
            Si, Ss = S(i), S(s)
            nonloop = [(x, y) for x, y in pts if x != y]
            w = F(len(nonloop), p)
            H = {}
            for j1, A1 in (("i", Si), ("s", Ss)):
                for j2, A2 in (("i", Si), ("s", Ss)):
                    H[(j1, j2)] = F(sum(1 for x, y in nonloop if x in A1 and y in A2), p)
            cat = lambda x: 'R' if x in Ri else ('C' if x not in Eset else 'U')
            pi = {(A, B): F(sum(1 for x, y in nonloop if cat(x) == A and cat(y) == B), p)
                  for A in 'RC' for B in 'RC'}
            z1 = F(sum(1 for x, y in nonloop if cat(x) == 'R' and y == 0), p)
            z2 = F(sum(1 for x, y in nonloop if x == 0 and cat(y) == 'R'), p)
            z3 = F(sum(1 for x, y in nonloop if (x == 0 and cat(y) == 'C') or (cat(x) == 'C' and y == 0)), p)
            id_ok = (pi[('R', 'R')] == H[('i', 'i')] - H[('i', 's')] - H[('s', 'i')] + H[('s', 's')]
                     and pi[('R', 'C')] == H[('i', 's')] - H[('s', 's')] + z1
                     and pi[('C', 'R')] == H[('s', 'i')] - H[('s', 's')] + z2
                     and pi[('C', 'C')] == H[('s', 's')] + z3)
            if not id_ok:
                fails += 1; print("FAIL Lemma 1 identity", u, a, i)
            size = {'R': len(Ri), 'C': len(C)}
            AM = Ri & Vs; AB = ((Ri - Vs) | T0) - {0}
            usedv = Ei
            for P1 in 'MB':
                for P2 in 'MB':
                    # trial pool from the slot rules of S §2
                    def okslot(x, P):
                        if x == 0 or x in usedv:
                            return False
                        return (x in Vs) if P == 'M' else (x in T)
                    pool = sum(1 for x, y in pts if x != y and okslot(x, P1) and okslot(y, P2))
                    Aset = {'M': AM, 'B': AB}
                    qrep = F(sum(1 for x, y in pts if x != y and x in Aset[P1] and y in Aset[P2]), p)
                    if pool != p * qrep:
                        fails += 1; print("FAIL (c) pool", u, a, i, P1, P2, pool, qrep)
                    # exact means. Membership probabilities per letter under the exact law
                    def g(x, P):
                        if x == 0 or x in Ei:
                            return F(0)
                        if x in Ri:
                            return alpha if P == 'M' else 1 - alpha
                        return F(0) if P == 'M' else kappa
                    def joint(x, P, y, Q2):
                        # exact law: V uniform a-subset of E, T0 uniform k-subset of C, independent
                        if g(x, P) == 0 or g(y, Q2) == 0:
                            return F(0)
                        if x in Ri and y in Ri:
                            nv = (1 if P == 'M' else 0) + (1 if Q2 == 'M' else 0)
                            # exactly nv of the two letters in V
                            return F(cb(m - 2, a - nv), cb(m, a))
                        if x not in Eset and y not in Eset:
                            return F(cb(len(C) - 2, k - 2), cb(len(C), k))
                        return g(x, P) * g(y, Q2)
                    Eunif = sum((joint(x, P1, y, P2) for x, y in nonloop), F(0)) / p
                    Eind = sum((g(x, P1) * g(y, P2) for x, y in nonloop), F(0)) / p
                    tau = {'M': alpha * F(m - 2 * i, b),
                           'B': (1 - alpha) * F(m - 2 * i, b) + F(k, b)}
                    gc = {'M': {'R': alpha, 'C': F(0)}, 'B': {'R': 1 - alpha, 'C': kappa}}
                    slack = sum(gc[P1][A] * gc[P2][B] * abs(pi[(A, B)] - F(size[A] * size[B], b * b))
                                for A in 'RC' for B in 'RC')
                    bound_ok = Eind <= tau[P1] * tau[P2] + slack
                    diff = Eunif - Eind
                    if P1 == P2:
                        sign_ok = diff <= 0
                    else:
                        sign_ok = 0 <= diff <= F(1, 4 * (m - 1))
                        if diff > 0:
                            maxratio = max(maxratio, diff * 4 * (m - 1))
                    rows += 1
                    if not (bound_ok and sign_ok):
                        fails += 1
                        print("FAIL mean", u, a, i, P1, P2, float(Eunif), float(Eind), float(tau[P1] * tau[P2] + slack))
print(f"(c), Lemma 1 identities, mean bound and signs: rows={rows} failures={fails}; "
      f"largest mixed difference / (1/(4(m-1))) = {float(maxratio):.3f}")
