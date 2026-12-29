"""Referee B, PR 248: own checks written from the report W3/C4-FW.md (Lemma W, D1-D5) and the pinned
definitions (W3/c4a/pinned.py, ours). Exact integers, standard library only. Not derived from the contributed files.

usage: python3 own.py <part> [args]
"""
import random, sys, os
sys.path.insert(0, os.environ.get("PINNED_DIR", ""))
try:
    import pinned
except ImportError:
    pinned = None


def least_delta(p, Q, s):
    b = p * Q
    d = 0
    while Q ** d * p ** (3 * d) < b * p ** (2 * s):
        d += 1
    return d


def digit(v, b, i):
    return (v // b ** i) % b


def win_direct(b, s, x, Y):
    """window = digits 2s..3s-1 of n^3, n = x b^s + Y, as an integer W (low-first digits are W's digits)."""
    n = x * b ** s + Y
    return (n ** 3 // b ** (2 * s)) % b ** s


def win_digits(b, s, x, Y):
    W = win_direct(b, s, x, Y)
    return [digit(W, b, i) for i in range(s)]


def W_formula(p, Q, s, dl, zeta, mexp=None):
    m = s - 3 * dl if mexp is None else mexp
    return (Q ** m * zeta ** 3 // p ** (2 * s)) % (p * Q) ** s


def crt(a, ma, c, mc):
    return (a + ma * ((c - a) * pow(ma, -1, mc) % mc)) % (ma * mc)


class Case:
    def __init__(s_, p, Q, s, dl=None):
        s_.p, s_.Q, s_.s = p, Q, s
        s_.b = p * Q
        s_.dl = least_delta(p, Q, s) if dl is None else dl
        s_.k = s - s_.dl
        s_.m = s - 3 * s_.dl
        s_.M = p ** (2 * s) * Q ** (2 * s_.dl)
        s_.B = s_.b ** s

    def Y(s_, eta):
        return s_.Q ** s_.k * eta

    def zeta(s_, eta, x):
        return eta + s_.p ** s_.s * s_.Q ** s_.dl * x

    def h_of(s_, hp, hQ):
        """h < M with h = hp mod p^(2s), h = hQ mod Q^(2dl)."""
        return crt(hp % s_.p ** (2 * s_.s), s_.p ** (2 * s_.s), hQ % s_.Q ** (2 * s_.dl), s_.Q ** (2 * s_.dl))

    def u_of(s_, e, r):
        b, q = s_.b, s_.b - 1
        if q == 1:
            return 0
        c = s_.Q ** s_.k * s_.p ** (2 * s_.s + s_.m) % q
        return (r - s_.Q ** s_.k * e) * pow(c, -1, q) % q

    def bins(s_, A):
        cnt = [0] * s_.Q
        for a in A:
            if a < s_.b:
                cnt[a % s_.Q] += 1
        return cnt


# ---------------------------------------------------------------- part W: Lemma W, translation, locality, D2
def part_W(cs, rng, reps=30):
    p, Q, s, dl, b, B, M, m = cs.p, cs.Q, cs.s, cs.dl, cs.b, cs.B, cs.M, cs.m
    out = {"W": 0, "transl": 0, "pinned": 0, "loc": 0, "locmut_fail": 0, "D2": 0, "D2d1_fail": 0, "Wmut_fail": 0}
    top = p ** s * Q ** dl
    for _ in range(reps):
        eta = rng.randrange(1, top)
        while __import__("math").gcd(eta, p) != 1:
            eta = rng.randrange(1, top)
        x = rng.randrange(M) + M * rng.randrange(0, 5)
        Y = cs.Y(eta)
        z = cs.zeta(eta, x)
        Wd = win_direct(b, s, x, Y)
        out["W"] += Wd == W_formula(p, Q, s, dl, z)
        # mutants of the readout: Q^(m+1), Q^(m-1), window at 2s-1, 2s+1
        mut = [W_formula(p, Q, s, dl, z, m + 1)]
        if m >= 1:
            mut.append(W_formula(p, Q, s, dl, z, m - 1))
        n = x * B + Y
        mut += [(n ** 3 // b ** (2 * s - 1)) % B, (n ** 3 // b ** (2 * s + 1)) % B]
        out["Wmut_fail"] += all(w != Wd for w in mut)
        t = rng.randrange(1, 10 ** 6)
        out["transl"] += win_direct(b, s, x + M * t, Y) == Wd
        if pinned is not None and b == 10 * s and Y < B:
            out["pinned"] += pinned.join_window(b, x, Y) == [digit(Wd, b, i) for i in range(s)]
        # locality at random j: zeta moved by p^(2s+j) Q^max(0,j-m) * t keeps W mod b^j
        j = rng.randrange(0, s + 1)
        step = p ** (2 * s + j) * Q ** max(0, j - m)
        z2 = z + step * rng.randrange(1, 10 ** 6)
        out["loc"] += W_formula(p, Q, s, dl, z) % b ** j == W_formula(p, Q, s, dl, z2) % b ** j
        if j >= 1:
            stepm = p ** (2 * s + j - 1) * Q ** max(0, j - m)
            # mutant: modulus p^(2s+j-1): look for a failure among a few multiples
            fail = any(W_formula(p, Q, s, dl, z) % b ** j != W_formula(p, Q, s, dl, z + stepm * c) % b ** j
                       for c in range(1, 2 * p + 2))
            out["locmut_fail"] += fail
        # D2: eta = Q^dl y mod p^s  =>  low s digits of n^d equal those of (Q^s y)^d, d >= 2
        y = rng.randrange(1, p ** s) if p > 1 else rng.randrange(1, 100)
        while p > 1 and y % p == 0:
            y = rng.randrange(1, p ** s)
        eta2 = (Q ** dl * y) % p ** s + p ** s * rng.randrange(Q ** dl)
        if eta2 == 0:
            eta2 = p ** s
        n2 = x * B + cs.Y(eta2)
        ok = all((n2 ** d) % B == (Q ** s * y) ** d % B for d in (2, 3, 4, 5))
        out["D2"] += ok
        out["D2d1_fail"] += (n2 % B) != (Q ** s * y) % B
    return out


# ---------------------------------------------------------------- part S: the sweeps, position by position
def sweep_check(cs, rng, i, mode):
    """mode 'L': eta moved by p^(2s+i) z (zone L, C = 1); 'T': h moved by Delta = p^(s+i) z mod p^(2s), 0 mod Q^(2dl);
    'Tmut_eta': zone T position swept through eta (C = 1) -- must fail; 'Tmut_Q': Delta not 0 mod Q^(2dl) -- must fail.
    Returns (lower digits fixed, digit i takes p distinct values of one residue mod Q)."""
    p, Q, s, dl, b, M, m = cs.p, cs.Q, cs.s, cs.dl, cs.b, cs.M, cs.m
    top = p ** s * Q ** dl
    while True:
        eta = rng.randrange(1, top)
        if __import__("math").gcd(eta, p) == 1:
            break
    h = rng.randrange(M)
    rows = []
    for z in range(p):
        if mode == "L":
            # set the base-p digit at depth 2s+i of eta to z; higher digits random (fixed for all z)
            base = eta % p ** (2 * s + i)
            hi = rng.Random(7).randrange(top // p ** (2 * s + i + 1) + 1) if False else (eta // p ** (2 * s + i + 1))
            e2 = base + p ** (2 * s + i) * z + p ** (2 * s + i + 1) * hi
            x, Y = h, cs.Y(e2)
        elif mode in ("T", "Tmut_Q"):
            hp, hQ = h % p ** (2 * s), h % Q ** (2 * dl) if dl else 0
            dep = s + i
            hp2 = hp % p ** dep + p ** dep * z + p ** (dep + 1) * (hp // p ** (dep + 1))
            if mode == "Tmut_Q":
                hQ = (hQ + z * rng.randrange(1, Q ** (2 * dl))) % Q ** (2 * dl) if dl else 0
            x, Y = cs.h_of(hp2, hQ), cs.Y(eta)
        elif mode == "Tmut_eta":
            base = eta % p ** (2 * s + i)
            e2 = base + p ** (2 * s + i) * z + p ** (2 * s + i + 1) * (eta // p ** (2 * s + i + 1))
            x, Y = h, cs.Y(e2)
        rows.append(win_digits(b, s, x, Y))
    low_fixed = all(r[:i] == rows[0][:i] for r in rows)
    di = [r[i] for r in rows]
    one_bin = len(set(di)) == p and len({d % Q for d in di}) == 1
    higher_moved = any(r[i + 1:] != rows[0][i + 1:] for r in rows)
    highbins_moved = any([d % Q for d in r[i + 1:]] != [d % Q for d in rows[0][i + 1:]] for r in rows)
    return low_fixed, one_bin, higher_moved, highbins_moved


def part_S(cs, rng, positions, reps):
    res = {}
    for i in positions:
        for mode in (("L",) if i < cs.m else ("T", "Tmut_eta", "Tmut_Q")):
            ok = 0
            hb = 0
            for _ in range(reps):
                lf, ob, hm, hbm = sweep_check(cs, rng, i, mode)
                ok += lf and ob
                hb += hbm
            res[(i, mode)] = (ok, reps, hb)
    return res


# ---------------------------------------------------------------- invariants the notes say FAIL (zone L: W mod Q^s fixed)
def part_inv(cs, rng, reps):
    """zone L: does moving eta by p^(2s+i) z keep W mod Q^s? count cases where it does not."""
    p, Q, s, b = cs.p, cs.Q, cs.s, cs.b
    bad = 0
    for _ in range(reps):
        i = rng.randrange(cs.m)
        eta = rng.randrange(1, p ** s * Q ** cs.dl)
        x = rng.randrange(cs.M)
        z = rng.randrange(1, p) if p > 1 else 0
        e2 = eta + p ** (2 * s + i) * z
        w1, w2 = win_direct(b, s, x, cs.Y(eta)), win_direct(b, s, x, cs.Y(e2))
        bad += (w1 % Q ** s) != (w2 % Q ** s)
    return bad, reps


# ---------------------------------------------------------------- deep trial by full enumeration
def enumerate_trial(cs, y, v, r, A, h0, hQs, xs_per_H=2, rng=None, mutants=True):
    p, Q, s, dl, b, B, M, m, k = cs.p, cs.Q, cs.s, cs.dl, cs.b, cs.B, cs.M, cs.m, cs.k
    Aset = set(A)
    bins = cs.bins(Aset)
    L = min(bins)
    a = (Q ** dl * y) % p ** s + p ** s * v
    low_target = {d: [digit((Q ** s * y) ** d, b, i) for i in range(s)] for d in (2, 3)}
    # every e < p^(2s+m), e = a mod p^(2s): zone-L digits under h0 (computed with a full h ~ h0 and a random top)
    hfull = cs.h_of(h0 + p ** (s + m) * rng.randrange(p ** (3 * dl)), rng.randrange(Q ** (2 * dl)) if dl else 0)
    hfull2 = cs.h_of(h0 + p ** (s + m) * rng.randrange(p ** (3 * dl)), rng.randrange(Q ** (2 * dl)) if dl else 0)
    E = []
    indep = True
    for t in range(p ** m):
        e = a + p ** (2 * s) * t
        wd = win_digits(b, s, hfull, cs.Y(e))[:m]
        wd2 = win_digits(b, s, hfull2, cs.Y(e + p ** (2 * s + m) * rng.randrange(b)))[:m]
        indep &= wd == wd2
        if all(d in Aset for d in wd):
            E.append(e)
    # tree prediction for |E|: product over the path is path-dependent; compare with recursive count
    res = {"L": L, "bins_min_max": (min(bins), max(bins)), "E": len(E), "Lm": L ** m, "pm": p ** m, "zoneL_indep": indep,
           "fibres": []}
    for e in E:
        u = cs.u_of(e, r)
        eta = e + p ** (2 * s + m) * u
        Y = cs.Y(eta)
        fitok = (u < b - 1) and Y < B and (Y - r) % (b - 1) == 0 and (p == 1 or eta % p != 0)
        for hQ in hQs:
            cnt = 0
            cnt_mut_fib = None
            lowok = True
            for t in range(p ** (3 * dl)):
                H = cs.h_of(h0 + p ** (s + m) * t, hQ)
                good = True
                for j in range(xs_per_H):
                    x = H + M * (0 if j == 0 else rng.randrange(1, 10 ** 4))
                    wd = win_digits(b, s, x, Y)
                    if not all(d in Aset for d in wd):
                        good = False
                    n = x * B + Y
                    for d in (2, 3):
                        if [digit(n ** d, b, i) for i in range(s)] != low_target[d]:
                            lowok = False
                cnt += good
            if mutants and m >= 1:
                # fibre taken modulo p^(s+m-1): the digit at depth s+m-1 of H also varies
                cnt_mut_fib = 0
                for t in range(p ** (3 * dl + 1)):
                    H = cs.h_of(h0 % p ** (s + m - 1) + p ** (s + m - 1) * t, hQ)
                    cnt_mut_fib += all(d in Aset for d in win_digits(b, s, H, Y))
            res["fibres"].append({"fit": fitok, "count": cnt, "size": p ** (3 * dl), "L3d": L ** (3 * dl),
                                  "low": lowok, "mut_fib": cnt_mut_fib})
    return res


def alphabet(cs, rng, kind):
    p, Q, b = cs.p, cs.Q, cs.b
    A = set()
    for c in range(Q):
        mem = [c + Q * j for j in range(p)]
        if kind == "all":
            A.update(mem)
        elif kind == "one":
            A.add(rng.choice(mem))
        elif kind == "unequal":
            A.update(rng.sample(mem, rng.randrange(1, p + 1)))
        elif kind.startswith("c="):
            A.update(rng.sample(mem, int(kind[2:])))
        elif kind == "holed":  # one bin empty: L = 0
            if c != 0:
                A.add(rng.choice(mem))
    return A


def main():
    part = sys.argv[1]
    rng = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 248)
    if part == "W":
        for (p, Q, s, dl) in [(2, 45, 9, None), (2, 65, 13, None), (2, 85, 17, None), (7, 1000, 700, None),
                              (4, 255, 102, None), (1, 50, 5, None), (5, 162, 81, None), (7, 1000, 700, 214)]:
            cs = Case(p, Q, s, dl)
            print("W", (p, Q, s, cs.dl, cs.m), part_W(cs, rng, 10 if s > 200 else 30), flush=True)
    elif part == "S":
        for (p, Q, s, dl, pos, reps) in [(2, 45, 9, None, None, 20), (2, 65, 13, None, None, 20),
                                         (2, 85, 17, None, None, 20), (4, 255, 102, None, [0, 11, 12, 13, 41, 42, 101], 5),
                                         (3, 1000, 300, None, [0, 101, 102, 299], 2),
                                         (7, 1000, 700, None, [0, 54, 55, 56, 699], 2)]:
            cs = Case(p, Q, s, dl)
            positions = pos if pos else list(range(s))
            r = part_S(cs, rng, positions, reps)
            fails = {key: v for key, v in r.items() if (v[0] != v[1]) != (key[1] != "L" and key[1] != "T")}
            print("S", (p, Q, s, cs.dl, cs.m), "positions", len(positions), "unexpected:", fails, flush=True)
            hbs = {key: v[2] for key, v in r.items() if key[1] == "T"}
            print("   T sweeps where some higher digit's bin moved:", sum(1 for v in hbs.values() if v), "of", len(hbs))
    elif part == "inv":
        for (p, Q, s) in [(2, 85, 17), (4, 255, 102)]:
            cs = Case(p, Q, s)
            print("inv zone L, W mod Q^s moved:", (p, Q, s), part_inv(cs, rng, 20))
    elif part == "X":
        # the contributed check.py's exhaustive case, histories and alphabet taken as data (not its code):
        # (p, Q, s) = (5, 2^21, 7), seed 2, middle block p^s//3, residue b//3, h0 = p^(s+m)//3, Q coordinate R//2,
        # alphabet = the first two letters (in increasing order) of every bin.  NB b != 10 s here.
        p, Q, s = 5, 2 ** 21, 7
        cs = Case(p, Q, s)
        A = {c + Q * j for c in range(Q) for j in range(2)}
        R = Q ** (2 * cs.dl)
        res = enumerate_trial(cs, 2, p ** s // 3, cs.b // 3, A, p ** (s + cs.m) // 3, [R // 2], xs_per_H=2, rng=rng,
                              mutants=False)
        print("X", (p, Q, s, cs.dl, cs.m), "b == 10s", cs.b == 10 * s, "pairs", p ** cs.m * p ** (3 * cs.dl),
              "E", res["E"], "fibre counts", [f["count"] for f in res["fibres"]], "fit", [f["fit"] for f in res["fibres"]],
              "low", [f["low"] for f in res["fibres"]])
    elif part == "P":
        # (7, 1000, 700): one greedy path, first three letters of every bin allowed, all 700 positions, then direct
        # cubing and the pinned join_window at x = H + 3M; then the split without the b factor.
        p, Q, s = 7, 1000, 700
        cs = Case(p, Q, s)
        b, B, M, m, dl = cs.b, cs.B, cs.M, cs.m, cs.dl
        ok_letter = lambda d: d // Q < 3
        y = 2
        a = (Q ** dl * y) % p ** s + p ** s * (p ** s // 3)
        r = b // 3
        h0 = p ** (s + m) // 3
        hq = Q ** (2 * dl) // 2
        h = cs.h_of(h0, hq)
        e = a
        for i in range(m):
            for c in range(p):
                e2 = e + p ** (2 * s + i) * c
                if ok_letter(digit(W_formula(p, Q, s, dl, cs.zeta(e2, h)), b, i)):
                    e = e2
                    break
            else:
                raise SystemExit("dead end at %d" % i)
        u = cs.u_of(e, r)
        eta = e + p ** (2 * s + m) * u
        Y = cs.Y(eta)
        H = h
        for i in range(m, s):
            for c in range(p):
                H2 = cs.h_of(H % p ** (2 * s) + p ** (s + i) * c, hq)
                if ok_letter(digit(W_formula(p, Q, s, dl, cs.zeta(eta, H2)), b, i)):
                    H = H2
                    break
            else:
                raise SystemExit("dead end at %d" % i)
        x = H + 3 * M
        wd = pinned.join_window(b, x, Y)
        n = x * B + Y
        print("P", (p, Q, s, dl, m), "Y<B", Y < B, "Y=r", (Y - r) % (b - 1) == 0, "all 700 allowed", all(map(ok_letter, wd)),
              "H~h0", H % p ** (s + m) == h0, "H~hq", H % Q ** (2 * dl) == hq,
              "low", all(pinned.low_digits(b, n ** d, s) == pinned.low_digits(b, (Q ** s * y) ** d, s) for d in (2, 3)))
        # split without the b factor
        short = 0
        while Q ** short * p ** (3 * short) < p ** (2 * s):
            short += 1
        csb = Case(p, Q, s, short)
        ebad = p ** (2 * s + csb.m) - 1
        print("P least", dl, "without b", short, "Y >= B at e = p^(3s-3d)-1, u = b-2:",
              csb.Y(ebad + p ** (2 * s + csb.m) * (b - 2)) >= B,
              "fraction of u < b-1 giving Y >= B at that e:",
              sum(csb.Y(ebad + p ** (2 * s + csb.m) * uu) >= B for uu in range(b - 1)), "of", b - 1)
    elif part == "D5":
        import math
        bad = 0
        tot = 0
        worse = 0
        for p in (1, 2, 4, 5, 7, 11, 13, 17, 25, 49):
            for Lx in range(6, 15):
                for Q in sorted({p ** Lx + 1, p ** Lx + 2, p ** (Lx + 1) - 1, p ** Lx * 2 + 1}):
                    if p > 1 and Q >= p ** (Lx + 1):
                        continue
                    for s in (16, 17, 18, 25, 33, 100, 333, 700, 2000):
                        d = least_delta(p, Q, s)
                        tot += 1
                        ok = d <= (2 * s + 2 * Lx + 3) // (Lx + 3) and 3 * d < s and 2 * (s - d) >= s
                        bad += not ok
                        if p > 1:
                            lam = math.log(Q) / math.log(p)
                            worse += (2 * s + 2 * Lx + 3) // (Lx + 3) > 2 * s / (lam + 3) + 2
        print("D5 grid", tot, "violations", bad, "cases where the Lean bound exceeds the report's 2s/(log_p Q+3)+2:", worse)
        # s = 15 with L = 6: can 3*delta < s fail?
        ex = [(p, s, least_delta(p, p ** 6, s)) for p in (2, 3, 5, 7) for s in range(2, 16)
              if 3 * least_delta(p, p ** 6, s) >= s]
        print("D5 small s with Q = p^6 where 3*delta >= s:", ex[:8], "... count", len(ex))
    elif part == "F":
        # every h0 < p^(s+m) at (2, 45, 9) (m = 0) or (2, 65, 13) sampled, two alphabets, two Q coordinates
        p, Q, s, nh0 = int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6])
        cs = Case(p, Q, s)
        allh0 = range(p ** (s + cs.m)) if nh0 == 0 else [rng.randrange(p ** (s + cs.m)) for _ in range(nh0)]
        for kind in ("c=1", "unequal"):
            A = alphabet(cs, rng, kind)
            L = min(cs.bins(A))
            y = rng.randrange(1, p ** s) | 1
            v = rng.randrange(p ** s)
            r = rng.randrange(cs.b - 1)
            hQs = [0, rng.randrange(Q ** (2 * cs.dl))]
            worst, exact, nf, nE, fitall, lowall = None, True, 0, set(), True, True
            for h0 in allh0:
                res = enumerate_trial(cs, y, v, r, A, h0, hQs, xs_per_H=1, rng=rng, mutants=False)
                nE.add(res["E"])
                for f in res["fibres"]:
                    nf += 1
                    d = f["count"] - L ** (3 * cs.dl)
                    worst = d if worst is None else min(worst, d)
                    exact &= (kind != "c=1") or f["count"] == 1
                    fitall &= f["fit"]
                    lowall &= f["low"]
            print("F", (p, Q, s, cs.dl, cs.m), kind, "L", L, "h0s", len(allh0), "fibres", nf, "|E| values", sorted(nE),
                  "min(count - L^3d)", worst, "c=1 exactly one", exact, "fit", fitall, "low", lowall, flush=True)
    elif part == "T":
        p, Q, s = int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
        nh0, nhQ = int(sys.argv[6]), int(sys.argv[7])
        cs = Case(p, Q, s)
        print("case", (p, Q, s), "delta", cs.dl, "m", cs.m, "fibre", p ** (3 * cs.dl), flush=True)
        for kind in ("one", "unequal", "all", "holed", "c=1"):
            A = alphabet(cs, rng, kind)
            for _ in range(nh0):
                y = rng.randrange(1, p ** s) | 1
                v = rng.randrange(p ** s)
                r = rng.randrange(cs.b - 1)
                h0 = rng.randrange(p ** (s + cs.m))
                hQs = [0] + [rng.randrange(Q ** (2 * cs.dl)) for _ in range(nhQ - 1)]
                res = enumerate_trial(cs, y, v, r, A, h0, hQs, rng=rng)
                fb = res["fibres"]
                print(kind, "L", res["L"], "E", res["E"], ">= L^m", res["Lm"], "of p^m", res["pm"],
                      "zoneL_indep", res["zoneL_indep"],
                      "| fibres", len(fb), "fit all", all(f["fit"] for f in fb), "low all", all(f["low"] for f in fb),
                      "counts", sorted({f["count"] for f in fb}), "L^3d", res["L"] ** (3 * cs.dl),
                      "mut_fib", sorted({f["mut_fib"] for f in fb if f["mut_fib"] is not None}), flush=True)


if __name__ == "__main__":
    main()
