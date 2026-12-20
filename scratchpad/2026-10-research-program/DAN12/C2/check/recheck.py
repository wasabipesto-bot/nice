#!/usr/bin/env python3
"""Independent recomputation for Lemma 2 of DAN12/C2/ASSESSMENT.md (referee's own code; standard library only).

Part A  (i)-(iv) on >= 32 cases over several finite abelian groups (cyclic, digit groups, random groups),
        events from digits and random events, sets P from real n and random multisets, sets MM of
        characters (empty, trivial, subgroups, mixed subgroups, random sets, generating pairs, whole dual).
        Sizes s_chi = |S(chi)| (the most favourable choice) and also inflated sizes.
Part B  exhaustive counterexample search on tiny groups: every nonempty E, every MM, every multiset P of
        size 1..3; looks for U(MM) < 1 while some n in P has a coset pi(n) + MM^perp meeting E, and for any
        violation of (i)-(iii).
Part C  the class boundary: certificates whose remainder is bounded in aggregate (block sums) instead of
        character by character.
"""
import cmath
import itertools
import random
import sys

TAU = 2 * cmath.pi
EPS = 1e-7


class Group:
    def __init__(self, mods):
        self.mods = tuple(mods)
        self.elems = list(itertools.product(*[range(m) for m in mods]))
        self.index = {g: i for i, g in enumerate(self.elems)}
        self.n = len(self.elems)
        # character table: chi_a(x) = e(sum a_i x_i / m_i)
        self.tab = [[cmath.exp(TAU * 1j * sum(a[k] * x[k] / self.mods[k] for k in range(len(mods))))
                     for x in self.elems] for a in self.elems]

    def add(self, i, j):
        x, y = self.elems[i], self.elems[j]
        return self.index[tuple((x[k] + y[k]) % self.mods[k] for k in range(len(self.mods)))]

    def coeffs(self, f):
        """f: list of reals on G. f = sum_a fhat[a] chi_a."""
        return [sum(f[x] * self.tab[a][x].conjugate() for x in range(self.n)) / self.n for a in range(self.n)]

    def perp(self, MM):
        return [v for v in range(self.n) if all(abs(self.tab[a][v] - 1) < EPS for a in MM)]

    def subgroup(self, gens):
        H = {0}
        fr = [0]
        while fr:
            new = []
            for h in fr:
                for g in gens:
                    t = self.add(h, g)
                    if t not in H:
                        H.add(t)
                        new.append(t)
            fr = new
        return sorted(H)


def evaluate(G, E, pts, MM, sizes_factor=None, majorant=True, check_all_v=True):
    """pts: list of element indices (pi(n) for n in P). Returns (violations list, info dict)."""
    ind = [1.0 if x in E else 0.0 for x in range(G.n)]
    c = G.coeffs(ind)
    S = [sum(G.tab[a][x] for x in pts) for a in range(G.n)]
    MMs = set(MM)
    s = [abs(S[a]) * (1 if sizes_factor is None else sizes_factor[a]) for a in range(G.n)]
    U = sum((c[a] * S[a]).real if a in MMs else abs(c[a]) * s[a] for a in range(G.n))
    T = sum(abs(c[a] * S[a]) for a in range(G.n))
    TM = sum(abs(c[a] * S[a]) for a in MMs)
    Z = [sum(1 for x in pts if G.add(x, v) in E) for v in range(G.n)]
    viol = []
    # identity Z_v = sum c chi(v) S
    for v in range(G.n):
        zz = sum(c[a] * G.tab[a][v] * S[a] for a in range(G.n))
        if abs(zz - Z[v]) > 1e-6:
            viol.append(("expansion", v, zz, Z[v]))
            break
    if U < Z[0] - EPS:
        viol.append(("U>=Z0", U, Z[0]))
    if T < max(Z) - EPS:
        viol.append(("(i) T>=max Z", T, max(Z)))
    if pts and E and max(Z) < 1:
        viol.append(("(i) max Z>=1", max(Z)))
    if U < T - 2 * TM - EPS:
        viol.append(("(ii)", U, T, TM))
    perp = G.perp(MM)
    zperp = max(Z[v] for v in perp)
    if U < zperp - EPS:
        viol.append(("(iii) perp", U, zperp))
    if check_all_v:
        for v in range(G.n):
            eta = max((abs(G.tab[a][v] - 1) for a in MMs), default=0.0)
            if U < Z[v] - eta * TM - EPS:
                viol.append(("(iii) all v", v, U, Z[v], eta, TM))
                break
    # view statement: U < 1 => every n in P has coset pi(n)+perp disjoint from E
    view_excludes = all(all(G.add(x, w) not in E for w in perp) for x in pts)
    if U < 1 - EPS and not view_excludes:
        viol.append(("view", U))
    # (iv): majorant with Fourier support in <MM>: M(x) = max of 1_E on x + MM^perp, plus nonnegative
    # MM^perp-invariant noise; its support lies in the annihilator of MM^perp = <MM>.
    ivinfo = None
    if majorant:
        perpset = perp
        rnd = random.Random(len(pts) * 7919 + len(MM))
        cosets = {}
        for x in range(G.n):
            key = min(G.add(x, w) for w in perpset)
            cosets.setdefault(key, []).append(x)
        M = [0.0] * G.n
        for key, xs in cosets.items():
            val = max(ind[x] for x in xs) + rnd.choice([0, 0, 0.3, 1.1])
            for x in xs:
                M[x] = val
        Mh = G.coeffs(M)
        annih = set(a for a in range(G.n) if all(abs(G.tab[a][w] - 1) < EPS for w in perpset))
        supp_ok = all(abs(Mh[a]) < 1e-6 or a in annih for a in range(G.n))
        tot = sum(M[x] for x in pts)
        SM = sum(abs(Mh[a]) * abs(S[a]) for a in annih)
        okiv = supp_ok and all(tot >= Z[v] - max((abs(G.tab[a][v] - 1) for a in annih), default=0) * SM - EPS
                               for v in range(G.n)) and tot >= zperp - EPS
        if not okiv:
            viol.append(("(iv)", supp_ok, tot, zperp))
        ivinfo = (round(tot, 3), len(annih))
    return viol, dict(U=U, T=T, TM=TM, Z0=Z[0], zperp=zperp, zmax=max(Z), nperp=len(perp),
                      view_excludes=view_excludes, iv=ivinfo, nMM=len(MMs))


def digits(v, b, w):
    return tuple((v // b ** i) % b for i in range(w))


def part_a(out):
    rng = random.Random(20261220)
    cases = 0
    bad = 0
    lines = []

    # A1: cyclic Z/25 x Z/25, base 5, two low digits of n^2, n^3, E = four digits distinct
    G = Group((25, 25))
    E = set(G.index[(v2, v3)] for v2 in range(25) for v3 in range(25)
            if len(set(digits(v2, 5, 2) + digits(v3, 5, 2))) == 4)
    pi = lambda n: G.index[(n * n % 25, n ** 3 % 25)]
    sets = {
        "random 40 n": [pi(n) for n in rng.sample(range(1, 10 ** 6), 40)],
        "interval 1..60": [pi(n) for n in range(1, 61)],
        "empty subtree n==r mod 25 (Z0=0)": [pi(n) for n in range(7, 2000, 25)][:40],
        "empty, random n with pi(n) notin E": [x for x in (pi(n) for n in rng.sample(range(1, 10 ** 6), 500)) if x not in E][:40],
    }
    fams = {
        "empty set": [],
        "trivial": [0],
        "level<=1 subgroup": [G.index[(A, B)] for A in range(0, 25, 5) for B in range(0, 25, 5)],
        "mixed <(1,1)>": G.subgroup([G.index[(1, 1)]]),
        "generating pair {(1,0),(0,1)}": [G.index[(1, 0)], G.index[(0, 1)]],
        "40 random characters": rng.sample(range(G.n), 40),
        "half the dual at random": rng.sample(range(G.n), G.n // 2),
        "whole dual": list(range(G.n)),
    }
    for pl, pts in sets.items():
        for fl, MM in fams.items():
            sf = None
            if fl == "40 random characters":
                sf = [1 + rng.random() for _ in range(G.n)]
            v, info = evaluate(G, E, pts, MM, sizes_factor=sf, check_all_v=len(MM) <= 100)
            cases += 1
            bad += bool(v)
            lines.append(f"A1 Z25xZ25 | {pl:36s} | {fl:30s} |MM|={info['nMM']:3d} |perp|={info['nperp']:3d} "
                         f"Z0={info['Z0']:2d} maxperpZ={info['zperp']:2d} maxZ={info['zmax']:2d} T={info['T']:8.3f} "
                         f"T_MM={info['TM']:8.3f} U={info['U']:8.3f} view_excl={info['view_excludes']} iv={info['iv']} "
                         + ("ok" if not v else f"VIOLATION {v}"))

    # A2: digit group (Z/5)^2 x (Z/5)^2 (digital characters), same event
    G = Group((5, 5, 5, 5))
    E = set(i for i, g in enumerate(G.elems) if len(set(g)) == 4)
    pi = lambda n: G.index[digits(n * n % 25, 5, 2) + digits(n ** 3 % 25, 5, 2)]
    sets = {
        "random 40 n": [pi(n) for n in rng.sample(range(1, 10 ** 6), 40)],
        "empty subtree n==7 mod 25": [pi(n) for n in range(7, 2000, 25)][:40],
    }
    fams = {
        "trivial": [0],
        "digit-0 characters": [G.index[(a, 0, 0, 0)] for a in range(5)] + [G.index[(0, 0, a, 0)] for a in range(5)],
        "generators": [G.index[t] for t in [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]],
        "30 random": rng.sample(range(G.n), 30),
        "whole dual": list(range(G.n)),
    }
    for pl, pts in sets.items():
        for fl, MM in fams.items():
            v, info = evaluate(G, E, pts, MM, check_all_v=len(MM) <= 100)
            cases += 1
            bad += bool(v)
            lines.append(f"A2 (Z5)^4   | {pl:36s} | {fl:30s} |MM|={info['nMM']:3d} |perp|={info['nperp']:3d} "
                         f"Z0={info['Z0']:2d} maxperpZ={info['zperp']:2d} maxZ={info['zmax']:2d} T={info['T']:8.3f} "
                         f"T_MM={info['TM']:8.3f} U={info['U']:8.3f} view_excl={info['view_excludes']} iv={info['iv']} "
                         + ("ok" if not v else f"VIOLATION {v}"))

    # A3: random groups, random events, random multisets, random MM
    for mods in [(12,), (6, 4), (2, 2, 2, 3), (8, 3), (7, 7), (9, 2)]:
        G = Group(mods)
        for t in range(4):
            E = set(rng.sample(range(G.n), rng.randint(1, G.n // 3)))
            pts = [rng.randrange(G.n) for _ in range(rng.randint(1, 12))]
            if t == 3:  # an empty one
                pts = [x for x in pts if x not in E] or [next(x for x in range(G.n) if x not in E)]
            MM = rng.sample(range(G.n), rng.randint(0, G.n))
            v, info = evaluate(G, E, pts, MM)
            cases += 1
            bad += bool(v)
            lines.append(f"A3 {str(mods):9s}| t{t} |E|={len(E):2d} |P|={len(pts):2d} | |MM|={info['nMM']:3d} |perp|={info['nperp']:3d} "
                         f"Z0={info['Z0']:2d} maxperpZ={info['zperp']:2d} maxZ={info['zmax']:2d} T={info['T']:8.3f} "
                         f"T_MM={info['TM']:8.3f} U={info['U']:8.3f} view_excl={info['view_excludes']} iv={info['iv']} "
                         + ("ok" if not v else f"VIOLATION {v}"))
    for l in lines:
        print(l, file=out)
    print(f"PART A: cases {cases}, cases with a violation {bad}", file=out)


def part_b(out):
    total = 0
    cert = 0
    bad = 0
    examples = []
    for mods in [(2,), (3,), (4,), (2, 2), (5,), (6,), (3, 2)]:
        G = Group(mods)
        n = G.n
        allchars = range(n)
        multisets = [m for k in (1, 2, 3) for m in itertools.combinations_with_replacement(range(n), k)]
        Ss = {m: [sum(G.tab[a][x] for x in m) for a in allchars] for m in multisets}
        perps = {}
        for mask in range(1 << n):
            MM = [a for a in allchars if mask >> a & 1]
            perps[mask] = (MM, G.perp(MM))
        for emask in range(1, 1 << n):
            E = set(x for x in range(n) if emask >> x & 1)
            c = G.coeffs([1.0 if x in E else 0.0 for x in range(n)])
            for m in multisets:
                S = Ss[m]
                cs = [c[a] * S[a] for a in allchars]
                T = sum(abs(z) for z in cs)
                Z = [sum(1 for x in m if G.add(x, v) in E) for v in range(n)]
                for mask, (MM, perp) in perps.items():
                    total += 1
                    MMs = set(MM)
                    U = sum(cs[a].real if a in MMs else abs(cs[a]) for a in allchars)
                    TM = sum(abs(cs[a]) for a in MMs)
                    zperp = max(Z[v] for v in perp)
                    v_ok = U >= zperp - EPS and U >= T - 2 * TM - EPS and T >= max(Z) - EPS and max(Z) >= 1
                    if U < 1 - EPS:
                        cert += 1
                        excl = all(all(G.add(x, w) not in E for w in perp) for x in m)
                        if not excl:
                            v_ok = False
                    if not v_ok:
                        bad += 1
                        if len(examples) < 5:
                            examples.append((mods, sorted(E), m, MM, U))
    print(f"PART B: exhaustive cases {total}, certificates U<1: {cert}, violations/counterexamples: {bad}", file=out)
    for e in examples:
        print("  counterexample", e, file=out)


def part_c(out):
    """Aggregate (block) bounds are outside the lemma's class."""
    G = Group((25, 25))
    E = set(G.index[(v2, v3)] for v2 in range(25) for v3 in range(25)
            if len(set(digits(v2, 5, 2) + digits(v3, 5, 2))) == 4)
    c = G.coeffs([1.0 if x in E else 0.0 for x in range(G.n)])
    pi = lambda n: G.index[(n * n % 25, n ** 3 % 25)]
    for label, ns in [("2 n with pi(n) notin E", [n for n in range(1, 200) if pi(n) not in E][:2]),
                      ("40 n in an empty subtree", list(range(7, 2000, 25))[:40])]:
        pts = [pi(n) for n in ns]
        S = [sum(G.tab[a][x] for x in pts) for a in range(G.n)]
        cs = [c[a] * S[a] for a in range(G.n)]
        main = cs[0].real
        Z = [sum(1 for x in pts if G.add(x, v) in E) for v in range(G.n)]
        termwise = main + sum(abs(z) for z in cs[1:])
        one_block = main + abs(sum(cs[1:]))
        # conjugate pairs: bound each pair by |2 Re(c S)| (a real-valued size, not a modulus of S)
        seen = set()
        pair = main
        for a in range(1, G.n):
            if a in seen:
                continue
            A, B = G.elems[a]
            ab = G.index[((-A) % 25, (-B) % 25)]
            seen.add(a)
            seen.add(ab)
            pair += abs(cs[a] + cs[ab]) if ab != a else abs(cs[a])
        # blocks by level (order of A in Z/25, order of B in Z/25)
        def order(x):
            return 1 if x == 0 else (5 if x % 5 == 0 else 25)
        blocks = {}
        for a in range(1, G.n):
            A, B = G.elems[a]
            blocks.setdefault((order(A), order(B)), complex(0)).__add__(0)
            blocks[(order(A), order(B))] = blocks[(order(A), order(B))] + cs[a]
        level = main + sum(abs(z) for z in blocks.values())
        print(f"PART C {label:28s}: main={main:.3f} Z0={Z[0]} max_v Z_v={max(Z)} | termwise U={termwise:.3f} | "
              f"conjugate-pair sizes U={pair:.3f} | level-block sizes U={level:.3f} | one aggregate block U={one_block:.3f}",
              file=out)


if __name__ == "__main__":
    out = sys.stdout
    part_a(out)
    out.flush()
    part_c(out)
    out.flush()
    if "--b" in sys.argv:
        part_b(out)
