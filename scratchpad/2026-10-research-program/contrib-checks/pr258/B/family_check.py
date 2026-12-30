# Referee B, pull request 258: the indexed family rebuilt from the recorded text (C4.44 §3, C4.36 §4,
# C4.48's slot type), values against direct counts, Balanced and WordTests read off, mutants.
# Exact fractions only. Standard library only. Written from the record, not from the contributed check.py.
import sys, itertools
from fractions import Fraction as F
from collections import Counter

LIMIT_WORDS = 2_000_000      # size limit: b^n
LIMIT_HIST = 4000            # size limit: histories per case

def lam(j, b):
    return 1 - F(2 * j, b)

def digs(x, b, n):
    return tuple((x // b**q) % b for q in range(n))

def windows(p, R, n, l, t):
    # Narrow.Windows with natural subtraction, B = R^(n+1)
    b = p * R; B = R**(n + 1)
    sub = lambda u, v: max(u - v, 0)
    return (2 * B <= b**n and B * p**sub(n, l) <= b**n and B <= b**sub(n, t)
            and B * p**sub(n, t) <= b**sub(n, l))

def any_windows(p, R, n):
    for l in range(n + 1):
        for t in range(n + 1):
            if windows(p, R, n, l, t):
                return (l, t)
    return None

class Case:
    def __init__(self, p, R, n, s):
        self.p, self.R, self.n, self.s = p, R, n, s
        self.b = b = p * R
        assert b**n <= LIMIT_WORDS
        self.words = {}   # (E, C) -> list of (x, digits, distinct)
        for E in (1, R):
            m = R**n * E
            for C in range(m):
                lst = []
                for x in range(C, b**n, m):
                    d = digs(x, b, n)
                    lst.append((x, d, len(set(d)) == n))
                self.words[(E, C)] = lst

    # ---- the family as the record defines it (atoms, weights, deadlines, centres) ----
    def bin_atoms(self, c):
        return [x for x in range(self.b) if x % self.R == c]          # all p letters, zero included

    def family(self, hist, j, extras=(), mutant=None):
        """Return list of (label, value, centre, ordinary_centre, deadlines, arity)."""
        p, R, n, s, b = self.p, self.R, self.n, self.s, self.b
        out = []
        for c in range(R):
            atoms = self.bin_atoms(c)
            if mutant == 'zero_out' and c == 0:
                atoms = [x for x in atoms if x != 0]
            for t in range(s + 1):
                used = set(hist[:2 * min(j, t)])
                if mutant == 'zero_renorm' and c == 0:
                    wt = F(1, p - 1); atoms2 = [x for x in atoms if x != 0]
                else:
                    wt = F(1, p); atoms2 = atoms
                val = sum((wt for x in atoms2 if x != 0 and x not in used), F(0))
                mass = wt * len(atoms2)
                if mutant == 'early_ordinary' and t < j:
                    cen = lam(j, b); ordc = True
                else:
                    cen = mass * lam(min(j, t), b); ordc = False
                out.append((('bin', c, t), val, cen, ordc, (t,), 1))
        S = set(range(1, b)) - set(hist[:2 * j])        # deadline s >= j
        for (E, C), lst in self.words.items():
            W = len(lst)
            kept = [e for e in lst if e[2]]
            den = len(kept) if mutant == 'renorm' else W
            if den == 0:
                val = F(0)
            else:
                val = F(sum(1 for (x, d, ok) in kept if all(y in S for y in d)), den)
            out.append((('word', E, C), val, lam(j, b)**n, True, (s,) * n, n))
        for k, ex in enumerate(extras):
            atoms, deadlines, weighted = ex
            val = F(0); mass = F(0)
            for (tup, w) in atoms:
                mass += w
                if all(y != 0 and y not in set(hist[:2 * min(j, deadlines[q])]) for q, y in enumerate(tup)):
                    val += w
            if weighted:
                cen = mass
                for dq in deadlines:
                    cen *= lam(min(j, dq), b)
            else:
                cen = lam(j, b)**len(deadlines)
            out.append((('extra', k), val, cen, not weighted, tuple(deadlines), len(deadlines)))
        return out

    # ---- direct counts from the definitions of Fine.Balanced and Avoid.WordTests ----
    def spare(self, hist, j, c):
        p, R = self.p, self.R
        return p - (1 if c == 0 else 0) - sum(1 for y in hist[:2 * j] if y % R == c)

    def class_size(self, m, C):
        # number of 0 <= x < b^n with x = C (mod m), for any natural C
        N = self.b**self.n; r = C % m
        return 0 if r >= N else (N - 1 - r) // m + 1

    def good_counts(self, hist, j, m):
        # injective n-strings over S_j, read as numbers from the units, counted by residue mod m
        b, n = self.b, self.n
        S = sorted(set(range(1, b)) - set(hist[:2 * j]))
        cnt = Counter()
        for tup in itertools.permutations(S, n):
            x = sum(y * b**q for q, y in enumerate(tup))
            cnt[x % m] += 1
        return cnt

def run_case(cs, hists, depths, extras=(), report=None, queries=3):
    p, R, n, s, b = cs.p, cs.R, cs.n, cs.s, cs.b
    stats = Counter()
    for hist in hists:
        for j in depths:
            if 2 * j > len(hist) or j > s:
                continue
            fam = cs.family(hist, j, extras)
            dev = [v - c for (_, v, c, _, _, _) in fam]
            D = max(abs(x) for x in dev)
            # signed maximum over both signs equals the absolute maximum
            assert max(max(x, -x) for x in dev) == D
            # bins: value identity with spare at deadline min(j,t); weighted centre = lambda_min(j,t)
            for (lab, v, c, ordc, dl, a) in fam:
                if lab[0] == 'bin':
                    _, cc, t = lab
                    stats['bin_id'] += 1
                    if v != F(cs.spare(hist, min(j, t), cc), p) or c != lam(min(j, t), b):
                        stats['bin_id_FAIL'] += 1
            # Balanced, bin lines, read off at D = D_j (deadline s, j <= s)
            u = lam(j, b)
            for cc in range(R):
                stats['bal_line'] += 1
                if abs(F(cs.spare(hist, j, cc), p) - u) > D:
                    stats['bal_line_FAIL'] += 1
            # WordTests read off at D = D_j, unreduced queries included
            famd = {lab: (v, c) for (lab, v, c, _, _, _) in fam}
            for E in (1, R):
                m = R**n * E
                gc = cs.good_counts(hist, j, m)
                for C in range(queries * m):
                    W = cs.class_size(m, C)
                    frac = F(gc[C % m], W) if W else F(0)
                    stats['wt_query'] += 1
                    if C < m:
                        v, c = famd[('word', E, C)]
                        stats['word_id'] += 1
                        if v != frac or c != u**n:
                            stats['word_id_FAIL'] += 1
                        if W == 0:
                            stats['empty_class'] += 1
                        elif gc[C % m] == 0:
                            stats['no_survivor'] += 1
                    if abs(frac - u**n) > D:
                        stats['wt_FAIL'] += 1
            stats['rows'] += 1
    return stats

def mutant_scan(cs, hists, depths, mutant):
    """How the mutant family breaks Balanced/WordTests read-off at its own maximum, or the identities."""
    p, R, n, s, b = cs.p, cs.R, cs.n, cs.s, cs.b
    res = Counter(); first = None
    for hist in hists:
        for j in depths:
            if 2 * j > len(hist) or j > s:
                continue
            fam = cs.family(hist, j, mutant=mutant)
            true = cs.family(hist, j)
            Dm = max(abs(v - c) for (_, v, c, _, _, _) in fam)
            Dt = max(abs(v - c) for (_, v, c, _, _, _) in true)
            res['rows'] += 1
            if Dm != Dt:
                res['D_changed'] += 1
            u = lam(j, b)
            bad = False
            for cc in range(R):
                if abs(F(cs.spare(hist, j, cc), p) - u) > Dm:
                    bad = True
            for E in (1, R):
                m = R**n * E
                gc = cs.good_counts(hist, j, m)
                for C in range(m):
                    W = cs.class_size(m, C)
                    frac = F(gc[C], W) if W else F(0)
                    if abs(frac - u**n) > Dm:
                        bad = True
            if bad:
                res['readoff_FAIL'] += 1
                if first is None:
                    first = (hist[:2 * j], j, Dm, Dt)
            # deadlines: an ordinary-centred test with a deadline <= i = j + n fails Tuple.aligned
            i = j + n
            if i < s:
                res['rows_i_lt_s'] += 1
                if any(ordc and min(dl) <= i for (_, _, _, ordc, dl, _) in fam):
                    res['aligned_FAIL'] += 1
    return res, first

def charge(cs, E, C, coeff):
    """max over positions and letters of p * #(kept words with that letter) / #W, against coeff."""
    lst = cs.words[(E, C)]
    W = len(lst)
    if W == 0:
        return None
    kept = [d for (_, d, ok) in lst if ok]
    worst = F(0)
    for q in range(cs.n):
        cnt = Counter(d[q] for d in kept)
        if cnt:
            worst = max(worst, F(cs.p * max(cnt.values()), W))
    return worst

def histories(b, length, ordered=True):
    letters = range(1, b)
    it = itertools.permutations(letters, length) if ordered else itertools.combinations(letters, length)
    out = list(itertools.islice(it, LIMIT_HIST + 1))
    assert len(out) <= LIMIT_HIST
    return out

def main():
    print("# family_check.py: exact fractions; every line is a measured result")
    # ---- A. identities, Balanced and WordTests read off; ordered histories, every depth ----
    cases = [(3, 1, 1, 3, 1), (3, 2, 1, 3, 2), (3, 2, 2, 3, 2), (5, 1, 2, 4, 2), (5, 2, 2, 4, 2),
             (2, 3, 1, 2, 1), (2, 3, 2, 2, 1), (7, 2, 2, 3, 1), (5, 3, 2, 3, 1), (7, 3, 2, 3, 1),
             (4, 3, 2, 3, 1), (5, 2, 3, 3, 1)]
    tot = Counter()
    for (p, R, n, s, J) in cases:
        cs = Case(p, R, n, s)
        hs = histories(p * R, 2 * J)
        st = run_case(cs, hs, range(J + 1))
        tot.update(st)
        print(f"A p={p} R={R} n={n} s={s} hist={len(hs)} windows={any_windows(p, R, n)} " +
              " ".join(f"{k}={v}" for k, v in sorted(st.items())))
    print("A total", " ".join(f"{k}={v}" for k, v in sorted(tot.items())))

    # ---- B. the contributed small case: p=5, R=2, n=4, sorted even subsets of the nine letters ----
    cs = Case(5, 2, 4, 5)
    print("B windows(5,2,4,1,2) =", windows(5, 2, 4, 1, 2))
    pairs = empty = changed = 0
    sts = Counter()
    for k in range(0, 10, 2):
        for sub in itertools.combinations(range(1, 10), k):
            j = k // 2
            st = run_case(cs, [sub], [j], queries=2)
            sts.update(st)
            fam = cs.family(sub, j)
            for (lab, v, c, _, _, _) in fam:
                if lab[0] != 'word':
                    continue
                pairs += 1
                lst = cs.words[(lab[1], lab[2])]
                kept = sum(1 for e in lst if e[2])
                h = v * len(lst)
                if h == 0:
                    empty += 1
                if F(h, kept) != v:
                    changed += 1
    print("B pairs", pairs, "without survivors", empty, "changed by renormalising", changed)
    print("B", " ".join(f"{k}={v}" for k, v in sorted(sts.items())))
    worst = {1: F(0), 2: F(0)}
    for (E, C) in cs.words:
        w = charge(cs, E, C, None)
        worst[E] = max(worst[E], w)
    print("B charge: max p*count/#W ordinary =", worst[1], " narrow =", worst[2])

    # ---- C. p = 3, R = 2: 120 ordered four-letter histories, bins at deadlines 0..3 ----
    cs = Case(3, 2, 1, 3)
    hs = histories(6, 4)
    zero_dev = set(); odd0 = set(); spurious = set()
    for h in hs:
        fam = {lab: (v, c) for (lab, v, c, _, _, _) in cs.family(h, 2) if lab[0] == 'bin'}
        zero_dev.add(fam[('bin', 0, 0)][0] - fam[('bin', 0, 0)][1])
        odd0.add(fam[('bin', 1, 0)][0] - fam[('bin', 1, 0)][1])
        famm = {lab: (v, c) for (lab, v, c, _, _, _) in cs.family(h, 1, mutant='early_ordinary') if lab[0] == 'bin'}
        spurious.add(famm[('bin', 1, 0)][0] - famm[('bin', 1, 0)][1])
    print("C histories", len(hs), "zero bin t=0 deviation", sorted(zero_dev), "odd bin t=0 deviation", sorted(odd0),
          "odd bin t=0 with ordinary centre at j=1", sorted(spurious))

    # ---- D. p = 59, R = 2, n = 3, s = 11, j = 7: the two frozen histories, vacant extras and the pair law ----
    cs = Case(59, 2, 3, 11)
    b = 118
    print("D windows(59,2,3,1,2) =", windows(59, 2, 3, 1, 2), " 40(n+1)<=3p:", 160 <= 177, " 8j<=b:", 56 <= b,
          " i<s:", 10 < 11)
    pair = ([((y, y + 1), F(1, 30)) for y in range(1, 31)], (2, 11), True)
    for hist in [tuple(range(1, 15)), tuple(range(2, 30, 2))]:
        assert len(set(hist)) == 14 and 0 not in hist
        assert max(Counter(y % 2 for y in hist).values()) <= 59 // 2
        famv = cs.family(hist, 7)
        famp = cs.family(hist, 7, extras=[pair])
        Dv = max(abs(v - c) for (_, v, c, _, _, _) in famv)
        Dp = max(abs(v - c) for (_, v, c, _, _, _) in famp)
        arg = [lab for (lab, v, c, _, _, _) in famv if abs(v - c) == Dv]
        ex = [(v, c) for (lab, v, c, _, _, _) in famp if lab[0] == 'extra'][0]
        st = run_case(cs, [hist], [7], queries=2)
        print("D frozen", hist[:3], "D vacant =", Dv, float(Dv), "attained by", arg,
              "| D with pair =", Dp, float(Dp), "| pair value", ex[0], "centre", ex[1])
        print("D  checks", " ".join(f"{k}={v}" for k, v in sorted(st.items())))
        # mutant: regime chosen without the extras
        print("D  regime without extras: D' =", float(Dv), "< 1/10:", Dv < F(1, 10), "; true D_j >= 1/10:",
              Dp >= F(1, 10), "; |delta| of the extra slot <= D' :", abs(ex[0] - ex[1]) <= Dv)
    # pair law Ready with M = 4
    marg = max(max(Counter(t[q] for (t, w) in pair[0]).values()) for q in range(2)) * F(1, 30)
    print("D pair law: max marginal", marg, "<= 4/59:", marg <= F(4, 59), "; injective:",
          all(t[0] != t[1] for (t, w) in pair[0]), "; arity 2 <= n=3; weighted centre so aligned is vacuous")
    worst = {1: F(0), 2: F(0)}
    for (E, C) in cs.words:
        worst[E] = max(worst[E], charge(cs, E, C, None))
    print("D charge: max p*count/#W ordinary =", worst[1], float(worst[1]), " narrow =", worst[2], float(worst[2]))

def mutants():
    print("# mutants: a mutant FAILS when the read-off of Balanced/WordTests at the mutant's own maximum fails,")
    print("# or (for the deadline mutant) when an ordinary-centred test has a deadline <= i (Tuple.aligned)")
    cases = [(3, 2, 2, 5, 2), (5, 1, 2, 5, 2), (5, 2, 2, 5, 2), (7, 2, 2, 4, 1), (5, 3, 2, 4, 1), (3, 1, 1, 3, 1),
             (7, 1, 3, 5, 1)]
    for mut in ['renorm', 'early_ordinary', 'zero_out', 'zero_renorm']:
        tot = Counter(); first = None
        for (p, R, n, s, J) in cases:
            cs = Case(p, R, n, s)
            res, f = mutant_scan(cs, histories(p * R, 2 * J), range(J + 1), mut)
            tot.update(res)
            if f is not None and first is None:
                first = ((p, R, n), f)
        print("E mutant", mut, " ".join(f"{k}={v}" for k, v in sorted(tot.items())), "first:", first)
    # true family as control
    tot = Counter()
    for (p, R, n, s, J) in cases:
        cs = Case(p, R, n, s)
        res, f = mutant_scan(cs, histories(p * R, 2 * J), range(J + 1), None)
        tot.update(res)
    print("E control (no mutant)", " ".join(f"{k}={v}" for k, v in sorted(tot.items())))
    # narrow mass coefficient one in place of four, on every small case where Windows holds
    rows = []
    for R in (2, 3):
        for p in range(2, 80):
            if p % R == 0 or (p * R) ** 2 > 2 * 10**5:
                continue
            for n in (2, 3, 4):
                if (p * R) ** n > 2 * 10**5:
                    continue
                if any_windows(p, R, n) is None:
                    continue
                cs = Case(p, R, n, 1)
                wn = max(charge(cs, R, C, None) for C in range(R**(n + 1)))
                wo = max(charge(cs, 1, C, None) for C in range(R**n))
                rows.append((p, R, n, any_windows(p, R, n), wo, wn))
    for r in rows:
        print("F windows case p=%d R=%d n=%d (l,t)=%s ordinary max p*count/#W=%s narrow=%s (%.4f) coeff1 %s coeff4 %s" %
              (r[0], r[1], r[2], r[3], r[4], r[5], float(r[5]), "FAILS" if r[5] > 1 else "holds",
               "holds" if r[5] <= 4 else "FAILS"))

def arithmetic():
    # (e): the integer implications used by indexed_four, exhaustively on a grid
    bad = Counter(); n_cases = 0
    for p in range(1, 400):
        for R in range(1, 6):
            b = p * R
            for n in range(0, 40):
                if 40 * (n + 1) > 3 * p:
                    continue
                for j in range(0, b // 8 + 1):
                    n_cases += 1
                    if not 3 * (p // 2 + 2 * (n + 1)) <= 2 * p: bad['cap'] += 1
                    if not 2 * (j + n + 1) <= b: bad['step'] += 1
                    if (F(3, 4) <= lam(j, b)) != (8 * j <= b): bad['depth'] += 1
    print("G arithmetic grid", n_cases, "failures", dict(bad))
    # radix: Windows => R <= p^n, on a grid
    bad = 0; cnt = 0
    for p in range(1, 40):
        for R in range(1, 40):
            for n in range(0, 5):
                for l in range(n + 2):
                    for t in range(n + 2):
                        if windows(p, R, n, l, t):
                            cnt += 1
                            if R > p**n: bad += 1
    print("G radix grid: Windows cases", cnt, "with R > p^n:", bad)

if __name__ == "__main__":
    part = sys.argv[1] if len(sys.argv) > 1 else "all"
    if part in ("all", "main"):
        main()
    if part in ("all", "mutants"):
        mutants()
    if part in ("all", "arith"):
        arithmetic()
