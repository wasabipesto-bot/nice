# Referee B: real instances of the trial of S §2 at toy sizes (outside S(1)).
# Usage: python3 rb_inst.py p Q a d n_roots n_matched seed exhaustive_colourings(0/1)
# Checks, on completed roots (2s distinct nonzero letters):
#  (L0) Lemma 0 by exact sequential counting: Pr[match | schedule] for EVERY schedule, and the exact
#       conditional law of (|T0 ∩ X|, |Z ∩ X|) for X = the C-letters of each depth's line, against the
#       hypergeometric product Lemma 0 predicts;
#  (c)  the actual trial pool at every depth on matched configurations = p * q(P1,P2) from the report's
#       formula on the line (c1, c2, beta) rebuilt from the root's own pair and slope 3;
#  (M)  exact E[q | match] for the four type pairs on the real line at every depth, against tau1*tau2 and
#       Lemma 1's slack computed on that line; E_unif - E_ind signs; optional exhaustive check over colourings
#       of the line letters, with exact tails;
#  (E2) the identity Y_i/b - sigma_i = -(X_i/b - rho_i) on matched configurations;
#  mutants: mixed sign, no deletion of E_i, E2 without T0, Lemma 2 without its cost.
import sys, random, math
from fractions import Fraction as F
from math import comb

p, Q, a, d, NR, NM, seed, EXH = map(int, sys.argv[1:9])
b = p * Q; s = b // 10; m = 2 * s
z = (3 * b) // 4; l = b - z - d; k = l - m + a
assert b % 10 == 0 and Q % p != 0 and 0 <= a <= d and k >= 0 and a <= m
rng = random.Random(seed)
out = []
def say(*x):
    print(*x); sys.stdout.flush()

def letters_of_root(u):
    ps = p ** s
    qs = pow(Q, -s, ps)
    W = [(Q ** s) * ((qs * pow(u, kk, ps)) % ps) for kk in (2, 3)]
    E = []
    for j in range(s):
        for kk in range(2):
            E.append((W[kk] // b ** j) % b)
    return E

def child_letters(u, i):
    """letters at depth i of root representative u (mod p^(i+1))."""
    pi = p ** (i + 1)
    qi = pow(Q, -(i + 1), pi)
    res = []
    for kk in (2, 3):
        W = (Q ** (i + 1)) * ((qi * pow(u, kk, pi)) % pi)
        res.append(W // b ** i)
    return res

# ---- completed roots
roots = []
if p ** (s - 1) <= 200000:
    cand = (2 + p * t for t in range(p ** (s - 1)))
    total = p ** (s - 1)
else:
    cand = (2 + p * rng.randrange(p ** (s - 1)) for _ in range(20000))
    total = None
ncomp = 0; nseen = 0
for u in cand:
    nseen += 1
    E = letters_of_root(u)
    if 0 not in E and len(set(E)) == m:
        ncomp += 1
        if len(roots) < 2000:
            roots.append(u)
say(f"p={p} Q={Q} b={b} s={s} m={m} z={z} d={d} a={a} l={l} k={k}; roots examined {nseen}"
    f"{' (ALL)' if total else ' (random)'}; completed {ncomp}")
rng.shuffle(roots)
roots = roots[:NR]

alpha = F(a, m)
def cb(n, r):
    return comb(n, r) if 0 <= r <= n else 0
def hyp_pair_R(t1, t2):  # Pr[colour pattern] for two distinct letters of E, V uniform a-subset
    num = {('V', 'V'): a * (a - 1), ('V', 'N'): a * (m - a), ('N', 'V'): (m - a) * a, ('N', 'N'): (m - a) * (m - a - 1)}
    return F(num[(t1, t2)], m * (m - 1))

viol = {"c": 0, "L0": 0, "mean": 0, "sign": 0, "E2id": 0, "pathpool": 0, "exh_mean": 0, "exh_weight": 0}
meanU = {}; nexh = [0]
mut = {"mixed_sign_fails": 0, "nodel_fails": 0, "E2noT0_fails": 0, "L2nocost_fails": 0}
maxdev = F(0); worst_ratio_mixed = 0.0
for u_root in roots:
    E = letters_of_root(u_root)
    Eset = set(E); C = [x for x in range(b) if x not in Eset]; nC = len(C)
    kap = F(k, nC)
    say(f"-- root u = {u_root} (mod {p}^{s}); E = {E}")
    # lines rebuilt from the root's own pair at depth i and slope 3
    lines = {}
    for i in range(1, s):
        e1, e2 = E[2 * i], E[2 * i + 1]
        c1, c2 = e1 % Q, e2 % Q
        beta = (e2 // Q - 3 * (e1 // Q)) % p
        pts = [(c1 + Q * x, c2 + Q * ((3 * x + beta) % p)) for x in range(p)]
        lines[i] = pts
        # the trial's actual children, from the definitions
        ui = u_root % (p ** i)
        ch = [tuple(child_letters(ui + p ** i * t, i)) for t in range(p)]
        if sorted(ch) != sorted(pts):
            say("LINE MISMATCH at depth", i); viol["c"] += 1

    # ---------- (L0) exact sequential counting, every schedule
    # Pr[match | S]: place E letters in slot order; e_j (j in S) must take a requested position,
    # e_j (j not in S) a T position; each letter takes a uniform remaining position.
    pis = set(); nsched = 0
    from itertools import combinations
    for S in combinations(range(m), a):
        Sset = set(S); pr = F(1); req = a; tl = l; rem = b
        for j in range(m):
            if j in Sset:
                pr *= F(req, rem); req -= 1
            else:
                pr *= F(tl, rem); tl -= 1
            rem -= 1
        pis.add(pr); nsched += 1
    pi_formula = F(math.factorial(a) * math.perm(l, m - a), math.perm(b, m))
    ok_pi = (pis == {pi_formula})
    if not ok_pi: viol["L0"] += 1
    # conditional law of the C letters: sequential placement into (unreq d-a, Z z, T k); for X = line's C letters
    worst_tv = F(0)
    for i in range(1, s):
        X = set(x for pt in lines[i] for x in pt if x not in Eset)
        order = sorted(X) + [c for c in C if c not in X]
        dist = {(d - a, z, k, 0, 0): F(1)}
        for c in order:
            nd = {}
            for (ru, rz, rt, tx, zx), pr in dist.items():
                tot = ru + rz + rt
                inX = c in X
                for role, cnt in (("u", ru), ("z", rz), ("t", rt)):
                    if cnt == 0: continue
                    key = (ru - (role == "u"), rz - (role == "z"), rt - (role == "t"),
                           tx + (inX and role == "t"), zx + (inX and role == "z"))
                    nd[key] = nd.get(key, 0) + pr * F(cnt, tot)
            dist = nd
        law = {}
        for (ru, rz, rt, tx, zx), pr in dist.items():
            law[(tx, zx)] = law.get((tx, zx), 0) + pr
        nX = len(X)
        tv = F(0)
        for tx in range(nX + 1):
            for zx in range(nX + 1 - tx):
                # multivariate hypergeometric: choose tx of X into T0 (k), zx of X into Z (z), rest of X to unreq (d-a)
                pred = F(cb(nX, tx) * cb(nX - tx, zx) * cb(nC - nX, k - tx) * cb(nC - nX - (k - tx), z - zx),
                         comb(nC, k) * comb(nC - k, z))
                tv += abs(law.get((tx, zx), 0) - pred)
        worst_tv = max(worst_tv, tv)
    if worst_tv != 0: viol["L0"] += 1
    say(f"(L0) schedules {nsched}: Pr[match|S] constant = pi formula: {ok_pi}; exact law of (|T0∩X|,|Z∩X|) "
        f"for X = C-letters of each depth's line, total variation from Lemma 0's hypergeometric: {worst_tv}")
    # Lemma 2 without its cost (mutant): event {|V| = a} has probability 1 under the match
    if a > 0 and a < m:
        pind = comb(m, a) * alpha ** a * (1 - alpha) ** (m - a)
        if pind < 1: mut["L2nocost_fails"] += 1

    # ---------- (M) exact means on the real lines
    for i in range(1, s):
        Ei = set(E[:2 * i]); Ri = set(E[2 * i:])
        pts = lines[i]
        # pi_AB on this line (non-loop points), A, B in {R, C}
        cat = lambda x: 'E' if x in Ei else ('R' if x in Ri else 'C')
        piAB = {}
        for (x1, x2) in pts:
            if x1 == x2: continue
            key = (cat(x1), cat(x2))
            piAB[key] = piAB.get(key, 0) + F(1, p)
        sz = {'R': F(m - 2 * i, b), 'C': F(b - m, b)}
        dev = {(A, B): abs(piAB.get((A, B), 0) - sz[A] * sz[B]) for A in 'RC' for B in 'RC'}
        maxdev = max(maxdev, max(dev.values()))
        rho = alpha * F(m - 2 * i, b); sig = (1 - alpha) * F(m - 2 * i, b) + F(k, b)
        tau = {'M': rho, 'B': sig}
        g = {'M': {'R': alpha, 'C': F(0)}, 'B': {'R': 1 - alpha, 'C': kap}}
        for P1 in 'MB':
            for P2 in 'MB':
                Eu = F(0); Ei_ = F(0); Enodel = F(0)
                for (x1, x2) in pts:
                    if x1 == x2 or x1 == 0 or x2 == 0: continue
                    c1_, c2_ = cat(x1), cat(x2)
                    # independent-colour mean
                    gi = lambda P, c: F(0) if c == 'E' else g[P][c]
                    Ei_ += gi(P1, c1_) * gi(P2, c2_)
                    # exact (Lemma 0) mean
                    if c1_ == 'E' or c2_ == 'E':
                        pr = F(0)
                    elif c1_ == 'R' and c2_ == 'R':
                        pr = hyp_pair_R('V' if P1 == 'M' else 'N', 'V' if P2 == 'M' else 'N')
                    elif c1_ == 'C' and c2_ == 'C':
                        pr = F(k * (k - 1), nC * (nC - 1)) if (P1, P2) == ('B', 'B') else F(0)
                    else:
                        pr = gi(P1, c1_) * gi(P2, c2_)
                    Eu += pr
                    # mutant: E_i not deleted (used letters treated as still available by colour)
                    cc1 = 'R' if c1_ == 'E' else c1_; cc2 = 'R' if c2_ == 'E' else c2_
                    if cc1 == 'R' and cc2 == 'R':
                        Enodel += hyp_pair_R('V' if P1 == 'M' else 'N', 'V' if P2 == 'M' else 'N')
                    elif cc1 == 'C' and cc2 == 'C':
                        Enodel += F(k * (k - 1), nC * (nC - 1)) if (P1, P2) == ('B', 'B') else F(0)
                    else:
                        Enodel += g[P1][cc1] * g[P2][cc2]
                Eu /= p; Ei_ /= p; Enodel /= p
                meanU[(u_root, i, P1, P2)] = Eu
                slack = sum(g[P1][A] * g[P2][B] * dev[(A, B)] for A in 'RC' for B in 'RC')
                bound = tau[P1] * tau[P2] + slack
                if Ei_ > bound: viol["mean"] += 1; say("MEAN VIOLATION", i, P1, P2, float(Ei_), float(bound))
                diff = Eu - Ei_
                if P1 == P2:
                    if diff > 0: viol["sign"] += 1; say("SIGN VIOLATION", i, P1, P2, float(diff))
                else:
                    if diff < 0 or diff > F(1, 4 * (m - 1)): viol["sign"] += 1; say("SIGN VIOLATION mixed", i, P1, P2, float(diff))
                    if diff > 0: mut["mixed_sign_fails"] += 1   # mutant claims E_unif <= E_ind
                    if diff > 0: worst_ratio_mixed = max(worst_ratio_mixed, float(diff * 4 * (m - 1)))
                # mutant without deletion: its mean exceeds tau1 tau2 + slack (the bound the report proves for q)
                if Enodel > bound: mut["nodel_fails"] += 1
                if i in (1, s // 2, s - 1) and (P1, P2) in (('M', 'B'), ('B', 'B')):
                    say(f"   depth {i} ({P1},{P2}): E_unif q = {float(Eu):.6f}  E_ind q = {float(Ei_):.6f}  "
                        f"tau1tau2 = {float(tau[P1]*tau[P2]):.6f}  Lemma-1 slack on this line = {float(slack):.6f}  "
                        f"no-deletion mutant mean = {float(Enodel):.6f}")
        # exhaustive colourings of the line letters (exact law of q under the match)
        if EXH and i in (1, s // 2, s - 1):
            LR = sorted(set(x for pt in pts for x in pt if x in Ri))
            LC = sorted(set(x for pt in pts for x in pt if x not in Eset and x != 0))
            nR, nCl = len(LR), len(LC)
            idxR = {x: j for j, x in enumerate(LR)}; idxC = {x: j for j, x in enumerate(LC)}
            for P1, P2 in (('M', 'M'), ('M', 'B'), ('B', 'M'), ('B', 'B')):
                lawq = {}
                for mr in range(1 << nR):
                    cv = bin(mr).count("1")
                    wr = F(comb(m - nR, a - cv), comb(m, a)) if 0 <= a - cv <= m - nR else F(0)
                    if wr == 0: continue
                    for mc in range(1 << nCl):
                        ct = bin(mc).count("1")
                        wc = F(comb(nC - nCl, k - ct), comb(nC, k)) if 0 <= k - ct <= nC - nCl else F(0)
                        if wc == 0: continue
                        def avail(x, P):
                            if x == 0 or x in Ei: return False
                            if x in Ri:
                                inV = (mr >> idxR[x]) & 1
                                return inV == 1 if P == 'M' else inV == 0
                            return P == 'B' and ((mc >> idxC[x]) & 1) == 1
                        cnt = sum(1 for (x1, x2) in pts if x1 != x2 and avail(x1, P1) and avail(x2, P2))
                        lawq[cnt] = lawq.get(cnt, 0) + wr * wc
                tot = sum(lawq.values())
                Eq = sum(F(c, p) * w for c, w in lawq.items())
                nexh[0] += 1
                if Eq != meanU[(u_root, i, P1, P2)]: viol["exh_mean"] += 1
                if tot != 1: viol["exh_weight"] += 1
                # recompute the pair-formula mean for comparison
                say(f"   [exhaustive] depth {i} ({P1},{P2}): total weight {tot}, E q = {float(Eq):.6f}, law of p*q = "
                    + ", ".join(f"{c}:{float(w):.4g}" for c, w in sorted(lawq.items()))
                    + "; tails Pr[q >= Eq+lam] vs exp(-p lam^2/4): "
                    + ", ".join(f"{lam}:{float(sum(w for c, w in lawq.items() if F(c, p) >= Eq + F(lam))):.3g}/{math.exp(-p*float(lam)**2/4):.3g}"
                                for lam in ("0.1", "0.2", "0.3", "0.5")))

    # ---------- (c) and (E2) on matched configurations, actual trial from the definitions
    for trial in range(NM):
        S = set(rng.sample(range(m), a))
        perm = [None] * b  # perm[position] = letter; M = positions 0..d-1 (requested 0..a-1), Z = d..d+z-1, T = rest
        Tpos = list(range(d + z, b)); rng.shuffle(Tpos)
        reqpos = list(range(a)); rng.shuffle(reqpos)
        ES = [E[j] for j in sorted(S)]; EN = [E[j] for j in range(m) if j not in S]
        for x, ps_ in zip(ES, reqpos): perm[ps_] = x
        for x, ps_ in zip(EN, Tpos): perm[ps_] = x
        free = [q for q in range(b) if perm[q] is None]; Cs = C[:]; rng.shuffle(Cs)
        for x, ps_ in zip(Cs, free): perm[ps_] = x
        Mreq = set(perm[:a]); Tset = set(perm[d + z:]); Zset = set(perm[d:d + z])
        # match check from the definition
        assert all((E[j] in Mreq) if j in S else (E[j] in Tset) for j in range(m)) and Mreq == set(ES)
        V = set(ES); T0 = Tset - Eset
        assert len(T0) == k
        used = []
        u = 2
        # depth 0 forced pair
        l0 = child_letters(2, 0) if False else [E[0], E[1]]
        for i in range(0, s):
            ty = ['M' if (2 * i) in S else 'B', 'M' if (2 * i + 1) in S else 'B']
            usedset = set(used)
            def ok(x, P):
                if x == 0 or x in usedset: return False
                return (x in Mreq) if P == 'M' else (x in Tset)
            if i == 0:
                pool = 1 if (ok(E[0], ty[0]) and ok(E[1], ty[1]) and E[0] != E[1]) else 0
                if pool != 1: viol["pathpool"] += 1
            else:
                ui = u_root % (p ** i)
                pool = 0; pathin = False
                for t in range(p):
                    x1, x2 = child_letters(ui + p ** i * t, i)
                    if x1 != x2 and ok(x1, ty[0]) and ok(x2, ty[1]):
                        pool += 1
                        if (x1, x2) == (E[2 * i], E[2 * i + 1]): pathin = True
                if not pathin: viol["pathpool"] += 1
                # report's formula on the rebuilt line
                Ri = set(E[2 * i:]); AM = Ri & V; AB = ((Ri - V) | T0) - {0}
                A = {'M': AM, 'B': AB}
                qn = sum(1 for (x1, x2) in lines[i] if x1 != x2 and x1 in A[ty[0]] and x2 in A[ty[1]])
                if qn != pool: viol["c"] += 1; say("POOL MISMATCH", i, pool, qn)
                # E2 identity
                Xi = len(Ri & V); Yi = len(Ri - V) + len(T0)
                rho = F(a * (m - 2 * i), m * b); sig = F((m - a) * (m - 2 * i), m * b) + F(k, b)
                if F(Yi, b) - sig != -(F(Xi, b) - rho): viol["E2id"] += 1
                # mutant: T0 left out
                if F(len(Ri - V), b) - sig != -(F(Xi, b) - rho): mut["E2noT0_fails"] += 1
            used += [E[2 * i], E[2 * i + 1]]
say(f"max over roots and depths of |pi_AB - |A||B|/b^2| on the real lines: {float(maxdev):.4f} (toy size: the good-root"
    f" accuracy is not expected here)")
say(f"largest mixed excess E_unif-E_ind as a fraction of 1/(4(m-1)): {worst_ratio_mixed:.3f}")
say("VIOLATIONS of the report's statements:", viol, "; exhaustive (line-colouring) laws computed:", nexh[0])
say("MUTANT failures (must be > 0):", mut)
