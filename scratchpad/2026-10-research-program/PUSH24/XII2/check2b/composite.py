"""Composite M in script-E (killed by Lemma T): for a sample of M (both kinds: Q = pq with v2 = 1 or 5; Q prime with
v2 >= 3), every family digit with t = +-1: J(x) < 0.29M, K(x) < 0.29M + 6 (Lemma T's consequences), from the
definitions (J by b-adic digits, K by long division); and no end-passing ordered pair.
Usage: composite.py n_per_kind seed"""
import sys, math, random, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
from lib2 import J_of, K_of, factor, v2, in_E
nk, seed = int(sys.argv[1]), int(sys.argv[2])
random.seed(seed)
t0 = time.time()


def family_t1(M):
    """x = 2r, r^3 = +-1 mod 2M, via CRT over prime powers of 2M (brute force on each prime power)."""
    N = 2 * M
    f = factor(N)
    sols = [(0, 1)]  # (residue, modulus)
    for t in (1, -1):
        pass
    out = []
    for t in (1, -1):
        cur = [(0, 1)]
        for q, k in f.items():
            qq = q ** k
            roots = [r for r in range(qq) if (r * r * r - t) % qq == 0]
            new = []
            for (r0, m0) in cur:
                for r1 in roots:
                    # CRT
                    x = (r0 + m0 * ((r1 - r0) * pow(m0, -1, qq) % qq)) % (m0 * qq)
                    new.append((x, m0 * qq))
            cur = new
        for r, _ in cur:
            if 0 < r < N:
                out.append((2 * r, t))
    return out


kinds = {"pq": [], "prime2e": []}
M = 25000
while (len(kinds["pq"]) < nk or len(kinds["prime2e"]) < nk) and M < 200000:
    M += 1
    if not in_E(M):
        continue
    e = v2(M); Q = M >> e; fq = factor(Q)
    kind = "pq" if len(fq) >= 2 else ("prime2e" if e >= 3 else None)
    if kind and len(kinds[kind]) < nk and random.random() < 0.08:
        kinds[kind].append(M)
res = []
fails = 0; ndig = 0; worstJ = worstK = 0.0; endpass = 0
for kind, Ms in kinds.items():
    for M in Ms:
        b = 4 * M + 1; L = -(-b // 5)
        fam = family_t1(M)
        JK = {}
        for x, t in fam:
            J = J_of(x, b, L); K = K_of(x, b, L)[0]
            JK[x] = (J, K); ndig += 1
            worstJ = max(worstJ, J / M); worstK = max(worstK, K / M)
            if not (J < 0.29 * M and K < 0.29 * M + 6):
                fails += 1; print("T-CONSEQ-FAIL", kind, M, x, J, K)
        for a in JK:
            for c in JK:
                if a != c and JK[a][1] + JK[c][0] >= L:
                    endpass += 1; print("ENDPASS", M, a, c)
        res.append((kind, M, len(fam)))
print("composite sample:", res)
print("digits %d, failures %d, end-passing pairs %d, max J/M %.4f, max K/M %.4f; %.1fs"
      % (ndig, fails, endpass, worstJ, worstK, time.time() - t0))
