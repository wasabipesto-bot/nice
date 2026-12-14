# Fast evaluator (no big-integer cube) for the c6c2 construction with the corrected head (c*p^2 at b^(L-3)).
# Digits of each square/cube block from the orbit x -> b*x mod p^2 / p^3 starting at the exact prefix residue;
# positions within W of a site (block bottoms and head cross-term sites) are excluded.
# Usage: t3_fast.py k m [check]   ('check' compares with the exact big-integer digits; only for small k)
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reset_lib import build
W_EX = 8

def coeffs_A3(C, T):
    # A = 1 - X^s + p*H + p^2*T ; A^3 mod p^3 = (1-X^s)^3 + 3p(1-X^s)^2 H + 3p^2[(1-X^s)^2 T + (1-X^s) H^2]
    p, s = C['p'], C['s']; M = p ** 3; H = C['H']
    def H2(j):  # [X^j] H^2, H = h, D..D (s-1 times), z
        h, D, z = H[0], H[1], H[s]
        if j < 0 or j > 2 * s: return 0
        tot = 0
        # pairs (u, v) with u+v=j, u,v in [0,s]
        lo, hi = max(0, j - s), min(s, j)
        cnt = hi - lo + 1
        # value(u)*value(v): count pairs where both are interior (1..s-1)
        def val(u): return h if u == 0 else (z if u == s else D)
        # endpoints contribute individually
        special = set(u for u in (0, s, j, j - s) if lo <= u <= hi)
        for u in special: tot += val(u) * val(j - u)
        tot += (cnt - len(special)) * D * D
        return tot
    one = {0: 1, s: -1}                   # 1 - X^s
    one2 = {0: 1, s: -2, 2 * s: 1}        # (1 - X^s)^2
    one3 = {0: 1, s: -3, 2 * s: 3, 3 * s: -1}
    # (1-X^s)^2 H and (1-X^s)^2 T, (1-X^s) H^2 via shifts
    c = [0] * (3 * s + 1)
    for e, v in one3.items(): c[e] += v
    for e, v in one2.items():
        for j in range(s + 1):
            c[e + j] += 3 * p * v * H[j] + 3 * p * p * v * T[j]
    for e, v in one.items():
        for j in range(2 * s + 1):
            c[e + j] += 3 * p * p * v * H2(j)
    return [x % M for x in c]

def prefixes(coef, B, M, nblocks):
    W = []; w = 0
    for t in range(nblocks):
        w = (w * B + coef[t]) % M
        W.append(w)
    return W

def solve(C):
    p, s, m, b = C['p'], C['s'], C['m'], C['b']; M = p ** 3; B = pow(b, m, M); i3 = pow(3, -1, p)
    T = [0] * (s + 1)
    W = prefixes(coeffs_A3(C, T), B, M, 3 * s)
    Q = [((C['a'] + i - (W[i] // (p * p)) % p) * i3) % p for i in range(s)]
    T[0] = Q[0]
    for i in range(1, s): T[i] = (Q[i] - Q[i - 1]) % p
    W = prefixes(coeffs_A3(C, T), B, M, 3 * s)
    T[s] = (((W[2 * s] // (p * p)) % p - C['c']) * i3) % p
    W = prefixes(coeffs_A3(C, T), B, M, 3 * s)
    C['T'] = T; C['W'] = W
    # square: A^2 mod p^2 = (1-X^s)^2 + 2p(1-X^s)H
    M2 = p * p; B2 = pow(b, m, M2)
    c2 = [0] * (2 * s + 1)
    for e, v in {0: 1, s: -2, 2 * s: 1}.items(): c2[e] += v
    for e, v in {0: 1, s: -1}.items():
        for j in range(s + 1): c2[e + j] += 2 * p * v * C['H'][j]
    C['W2'] = prefixes([x % M2 for x in c2], B2, M2, 2 * s)
    return C

def run(k, m, check=False, C=None, mk=None):
    t0 = time.time()
    if C is None: C = solve(build(k, m))
    p, s, E, b, L = C['p'], C['s'], C['E'], C['b'], C['L']; m = C['m']
    M3, M2 = p ** 3, p ** 2
    bad_c = set(); bad_s = set()
    for t in range(3 * s + 1):
        for d in range(W_EX): bad_c.add(t * m + d)
    for t in range(2 * s + 1):
        for d in range(W_EX): bad_s.add(t * m + d)
    hd = L - 3
    for j in range(0, 2 * E + 1, m):
        for d in range(W_EX): bad_c.add(hd + j + d)
    for j in range(0, E + 1, m):
        for d in range(W_EX): bad_c.add(2 * hd + j + d); bad_s.add(hd + j + d)
    cube = {}   # position -> (third, i, r, digit)
    sets_c = [set(), set(), set()]; Sset = set(); allc = set()
    npos_c = 0; npos_s = 0; np3 = [0, 0, 0]
    for t in range(3 * s):
        a, i = divmod(t, s); x = C['W'][t]; hi = 3 * E - t * m
        for r in range(m):
            pos = hi - 1 - r
            dg = (x << k) // M3; x = (x << k) % M3
            if pos in bad_c: continue
            npos_c += 1; np3[a] += 1; sets_c[a].add(dg); allc.add(dg)
            if check: cube[pos] = dg
    sq = {}
    for t in range(2 * s):
        x = C['W2'][t]; hi = 2 * E - t * m
        for r in range(m):
            pos = hi - 1 - r
            dg = (x << k) // M2; x = (x << k) % M2
            if pos in bad_s: continue
            npos_s += 1; Sset.add(dg)
            if check: sq[pos] = dg
    U = Sset | allc
    print(f"k={k} m={m} s={s} E/L={E/L:.4f} m/s={m/s:.4f} V={C['V']} | used positions: square {npos_s/b:.4f} cube {npos_c/b:.4f}")
    print(f"  per third distinct/positions: " + " ".join(f"{len(sets_c[a])/max(1,np3[a]):.4f}" for a in range(3)) +
          f" | cube distinct {len(allc)/b:.4f} square distinct {len(Sset)/b:.4f} (/{npos_s/b:.4f}) overlap {len(Sset & allc)/b:.4f}")
    print(f"  GAP UNION |S0 u C0|/b = {len(U)/b:.5f}   (lower bound for D/b if the formulas are exact)  time {time.time()-t0:.1f}s")
    if check:
        from reset_lib import make_n2
        from c6lib_local import digits
        n = make_n2(C)[0] if mk is None else mk(C)
        dsq = digits(n * n, k); dcu = digits(n ** 3, k)
        mc = sum(1 for pos, v in cube.items() if dcu[pos] != v); ms = sum(1 for pos, v in sq.items() if dsq[pos] != v)
        Dn = len(set(dsq) | set(dcu))
        print(f"  check: formula mismatches cube {mc}/{len(cube)} square {ms}/{len(sq)}; exact D/b = {Dn/b:.5f}")

if __name__ == "__main__":
    run(int(sys.argv[1]), int(sys.argv[2]), len(sys.argv) > 3)
