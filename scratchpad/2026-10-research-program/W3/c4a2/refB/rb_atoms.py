# Referee B: Lemma 4 (atoms of the prefix triple tests, P (7) and (8)) with exact coefficients, its mutant
# without (8), and (E3) on a real completed root at b = 70 (exact enumeration of Z).
# Usage: python3 rb_atoms.py mode ...
#   mode atoms b ntests seed
#   mode e3 p Q ntests seed
import sys, random, math
from fractions import Fraction as F
from itertools import combinations

def admissible(alpha, b):
    qmax = math.isqrt(b)
    for q in range(1, qmax + 1):
        x = q * alpha
        dist = min(x - math.floor(x), math.ceil(x) - x)
        if dist < F(6, b):
            return False
    return True

def rand_test(b, rng, need8=True, alpha=None):
    M = b ** 4
    tries = 0
    while alpha is None:
        tries += 1
        cand = F(rng.randrange(M // 2, 2 * M + 1), M)
        if not need8 or admissible(cand, b):
            alpha = cand
        if tries > 200000:
            return None
    beta = F(rng.randrange(b * b * M), M)
    e = rng.randrange(b)
    x0 = F(rng.randrange(b * b * M + 1), M); x1 = F(rng.randrange(b * b * M + 1), M)
    J = (min(x0, x1), max(x0, x1))
    if rng.random() < 0.3:
        J = (F(0), F(b * b))
    return alpha, beta, e, J

def coefficients(b, test):
    """exact coefficients of L: dict triple -> weight, and per-r slot letters."""
    alpha, beta, e, J = test
    coef = {}
    for r in range(b):
        v0 = b * r + e
        lo, hi = max(F(v0), J[0]), min(F(v0 + 1), J[1])
        if lo >= hi:
            continue
        # cut [lo, hi) at the integer crossings of alpha*v + beta
        y_lo, y_hi = alpha * lo + beta, alpha * hi + beta
        cuts = [lo]
        n = math.floor(y_lo) + 1
        while n < y_hi:
            cuts.append((n - beta) / alpha); n += 1
        cuts.append(hi)
        for c0, c1 in zip(cuts, cuts[1:]):
            if c1 <= c0: continue
            N = math.floor(alpha * c0 + beta)
            Nm = N % (b * b); c, f = Nm // b, Nm % b
            if len({r, c, f}) == 3:
                key = (r, c, f)
                coef[key] = coef.get(key, 0) + (c1 - c0) / b
    return coef

def atoms(b, coef):
    dl = [F(0)] * b
    for (r, c, f), w in coef.items():
        dl[r] += w; dl[c] += w; dl[f] += w
    return dl

def mode_atoms(b, ntests, seed):
    rng = random.Random(seed)
    bound = (math.sqrt(b) + 14) / b
    worst = 0.0; nfail = 0
    for j in range(ntests):
        t = rand_test(b, rng)
        if t is None:
            print(f"b={b}: no admissible alpha found by random search"); return
        coef = coefficients(b, t)
        w = sum(coef.values()); dl = atoms(b, coef)
        ok3 = (sum(dl) == 3 * w)
        mx = max(dl)
        # slot counts: number of r in which l occurs as c, as f
        occ_c = {}; occ_f = {}
        for (r, c, f) in coef:
            occ_c.setdefault(c, set()).add(r); occ_f.setdefault(f, set()).add(r)
        mc = max((len(v) for v in occ_c.values()), default=0); mf = max((len(v) for v in occ_f.values()), default=0)
        Jlen = t[3][1] - t[3][0]
        okw = w <= Jlen / (b * b) + F(2, b)
        if not ok3 or mx > bound or mc > 12 or mf > math.sqrt(b) + 1 or not okw: nfail += 1
        worst = max(worst, float(mx) / bound)
        if j < 4:
            print(f"b={b} test {j}: alpha={float(t[0]):.6f} w={float(w):.5f} sum d_l = 3w: {ok3}; w <= |J|/b^2+2/b: {okw}; "
                  f"max d_l={float(mx):.5f} vs (sqrt b+14)/b={bound:.5f}; max #r with l as c: {mc} (<=12), as f: {mf} (<= sqrt b+1={math.sqrt(b)+1:.1f})")
    print(f"b={b}: {ntests} admissible tests, exact coefficients; failures of Lemma 4's statements: {nfail}; "
          f"largest max d_l / bound = {worst:.3f}")
    # mutant: slopes violating (8)
    for alpha in (F(1), F(3, 2), F(1, 2) + F(1, b * 4)):
        t = rand_test(b, rng, need8=False, alpha=alpha)
        t = (alpha, t[1], t[2], (F(0), F(b * b)))
        coef = coefficients(b, t); dl = atoms(b, coef)
        print(f"   MUTANT (8) dropped, alpha={alpha}: admissible={admissible(alpha, b)}; max d_l={float(max(dl)):.5f} "
              f"vs bound {bound:.5f}: {'EXCEEDS (mutant fails)' if max(dl) > bound else 'within'}")

def mode_e3(p, Q, ntests, seed):
    rng = random.Random(seed)
    b = p * Q; s = b // 10; m = 2 * s; z = (3 * b) // 4
    ps = p ** s; qs = pow(Q, -s, ps)
    # a random completed root
    while True:
        u = 2 + p * rng.randrange(p ** (s - 1))
        W = [(Q ** s) * ((qs * pow(u, kk, ps)) % ps) for kk in (2, 3)]
        E = [(W[kk] // b ** j) % b for j in range(s) for kk in range(2)]
        if 0 not in E and len(set(E)) == m: break
    C = [x for x in range(b) if x not in set(E)]; nC = len(C); Cs = set(C)
    lam_s = F(b - m, b)
    print(f"(E3) p={p} Q={Q} b={b}: completed root u={u}; |C|={nC}, z={z}; Z = uniform z-subset of C (Lemma 0)")
    nrem = nC - z
    removal = list(combinations(C, nrem)) if math.comb(nC, nrem) <= 400000 else None
    for j in range(ntests):
        t = rand_test(b, rng)
        if t is None:
            print("no admissible alpha"); return
        coef = coefficients(b, t)
        w = sum(coef.values())
        LC = sum(wt for tr, wt in coef.items() if all(x in Cs for x in tr))
        LS = sum(wt for tr, wt in coef.items() if all(x in Cs and x != 0 for x in tr))
        mean_formula = F(z * (z - 1) * (z - 2), nC * (nC - 1) * (nC - 2)) * LC
        line = f"  test {j}: w={float(w):.4f} L(C)={float(LC):.4f} w*lam_s^3={float(w*lam_s**3):.4f}"
        if removal is not None:
            # exact enumeration over all z-subsets via their complements
            coefC = {tr: wt for tr, wt in coef.items() if all(x in Cs for x in tr)}
            d1 = {}; d2 = {}; d3 = {}
            for tr, wt in coefC.items():
                for x in tr: d1[x] = d1.get(x, 0) + wt
                for pr in combinations(sorted(tr), 2): d2[pr] = d2.get(pr, 0) + wt
                key = tuple(sorted(tr)); d3[key] = d3.get(key, 0) + wt
            vals = []
            for R in removal:  # R is sorted (combinations of the sorted list C)
                hit = sum(d1.get(x, 0) for x in R) - sum(d2.get(pr, 0) for pr in combinations(R, 2)) \
                      + sum(d3.get(tr, 0) for tr in combinations(R, 3))
                vals.append(LC - hit)
            mean_enum = sum(vals) / len(vals)
            tails = []
            for lamb in (F(1, 50), F(1, 20), F(1, 10)):
                pr = sum(1 for v in vals if v > mean_enum + lamb) / len(vals)
                tails.append(f"{float(lamb)}:{pr:.3g}/{math.exp(-float(lamb)**2*math.sqrt(b)/3):.3g}")
            line += (f" E L(Z) enumerated={float(mean_enum):.5f} formula (z)_3/(|C|)_3 L(C)={float(mean_formula):.5f} "
                     f"equal: {mean_enum == mean_formula}; tails Pr[L(Z)>E+lam]/exp(-lam^2 sqrt(b)/3): " + ", ".join(tails))
        else:
            line += f" E L(Z) formula={float(mean_formula):.5f}"
        slack = abs(LS - w * lam_s ** 3)
        dl = atoms(b, coef)
        line += (f"; (z/b)^3 w={float(F(z,b)**3*w):.5f}; E3 slack on this root |L(S_s)-w lam^3|+d_0={float(slack+dl[0]):.4f}; "
                 f"report's mean bound (z/b)^3w+slack+d_0={float(F(z,b)**3*w+slack+dl[0]):.5f} holds: {mean_formula <= F(z,b)**3*w+slack+dl[0]}; "
                 f"MUTANT (z/|C|)^3 w={float(F(z,nC)**3*w):.5f}, mutant/true-mean={float(F(z,nC)**3*w/mean_formula) if mean_formula else float('nan'):.3f}")
        print(line)

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "atoms":
        mode_atoms(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
    else:
        mode_e3(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]))
