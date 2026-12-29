"""Referee A, pull request 244: exact counts written from the Lean definitions
(Lumen.Narrow: band, words, shift, residue, fits, digit, repeats, hits, meets, clean, Tests, Windows;
Lumen.Completions: good, early, event, letters, blocked, baseSet, extra, pairs, pack, unpack, binDigits, Bins).
Standard library only, exact integers.  Usage: python3 count244.py [small|all]"""
import sys
from math import gcd

try:
    import resource  # size limit inside the script (address space may be refused on macOS)
    resource.setrlimit(resource.RLIMIT_DATA, (2 << 30, 2 << 30))
except Exception:
    pass


def band(T, M, a):
    return [x for x in range(T) if x % M == a % M]


def words(p, R, n, D, a):
    return band((p * R) ** n, R ** n * D, a)


def shift(C, t, M):
    return C + (M - t % M)


def residue(p, R, n, C, s):
    return shift(C, (p * R) ** n * s, R ** (n + 1))


def fits(p, R, n, C, s, w, mod=None):
    M = R ** (n + 1) if mod is None else mod
    return (w + (p * R) ** n * s - C) % M == 0


def digit(b, i, x):
    return x // b ** i % b


def letters_list(b, n, x):
    return [digit(b, i, x) for i in range(n)]


def repeats(b, n, x):
    l = letters_list(b, n, x)
    return len(set(l)) < len(l)


def hits(b, n, F, x):
    return any(digit(b, i, x) in F for i in range(n))


def meets(b, n, x, y):
    return bool(set(letters_list(b, n, x)) & set(letters_list(b, n, y)))


def clean(b, n, F, x, y):
    return (not hits(b, n, F, x)) and (not hits(b, n, F, y)) and (not meets(b, n, x, y))


def good(b, n, S, x):
    return all(digit(b, i, x) in S for i in range(n)) and not repeats(b, n, x)


def event(b, n, z, S, F, x, y, lastF=0):
    ok = (digit(b, n, x) == z and good(b, n + 1, S, x) and good(b, n + 1, S, y)
          and not meets(b, n + 1, x, y) and not hits(b, n, F, x) and not hits(b, n, F, y))
    if lastF == 1:   # mutant m2a: avoidance on all n+1 positions of both words
        ok = ok and not hits(b, n + 1, F, x) and not hits(b, n + 1, F, y)
    if lastF == 2:   # mutant m2b: avoidance also on the second word's last digit
        ok = ok and digit(b, n, y) not in F
    return ok


def blocked(b, n, z, x, y, withz=True):
    s = set(letters_list(b, n, x)) | set(letters_list(b, n, y))
    if withz:
        s.add(z)
    return s


def binDigits(p, R, S, s):
    return {d for d in S if d < p * R and d % R == s}


def windows(p, R, n, k, t):
    b, M = p * R, R ** n * R
    sub = lambda u, v: max(u - v, 0)
    return (2 * M <= b ** n and M * p ** sub(n, k) <= b ** n and M <= b ** sub(n, t)
            and M * p ** sub(n, t) <= b ** sub(n, k))


def some_windows(p, R, n):
    for k in range(n + 1):
        for t in range(n + 1):
            if windows(p, R, n, k, t):
                return (k, t)
    return None


def run(name, p, R, n, A, B, z, S, F, expect=None):
    b = p * R
    S, F = set(S), set(F)
    out = {"case": name, "p": p, "R": R, "n": n, "gcd": gcd(p, R), "zS": z in S, "zF": z in F}
    WA, WB = words(p, R, n + 1, 1, A), words(p, R, n + 1, 1, B)
    # pairs: literal filter of the product by event (single-word conjuncts evaluated first: same set)
    def pairs(lastF=0):
        res = []
        ys = [y for y in WB if good(b, n + 1, S, y) and not hits(b, n, F, y)]
        for x in WA:
            if not (digit(b, n, x) == z and good(b, n + 1, S, x) and not hits(b, n, F, x)):
                continue
            for y in ys:
                if event(b, n, z, S, F, x, y, lastF):
                    res.append((x, y))
        return res
    P = pairs()
    H = len(P)
    X = words(p, R, n, R, residue(p, R, n, A, z))
    Y = words(p, R, n, 1, B)
    Xg = [x for x in X if good(b, n, S, x)]
    Yg = [y for y in Y if good(b, n, S, y)]
    a = len(Xg) * len(Yg)
    G = [(x, y) for x in Xg for y in Yg if clean(b, n, F, x, y)]
    def extra(x, y, mode=0):
        bl = blocked(b, n, z, x, y)
        if mode == 0:
            return {d for d in S - bl if d < b and fits(p, R, n, B, d, y)}
        if mode == 3:  # completion modulo R^n
            return {d for d in S - bl if d < b and fits(p, R, n, B, d, y, R ** n)}
        if mode == 4:  # fixed bin B mod R
            return binDigits(p, R, S, B % R) - bl
    E = {xy: extra(*xy) for xy in G}
    sumE = sum(len(e) for e in E.values())
    # bijection pair by pair
    Pset = set(P)
    sig = {(x, y, d) for (x, y), e in E.items() for d in e}
    pack = lambda x, y, d: (x + b ** n * z, y + b ** n * d)
    unpack = lambda u, v: (u % b ** n, v % b ** n, digit(b, n, v))
    fwd = all(pack(*t) in Pset and unpack(*pack(*t)) == t for t in sig)
    bwd = all(unpack(*v) in sig and pack(*unpack(*v)) == v for v in P)
    out.update(H=H, G=len(G), a=a, X=len(X), Y=len(Y), sumE=sumE, count_pairs=(H == sumE),
               fwd=fwd, bwd=bwd)
    sizes = [len(binDigits(p, R, S, s)) for s in range(R)]
    L, U = min(sizes), max(sizes)
    Lc = min(L, p)
    out.update(L=L, U=U)
    g = len(G)
    out["sandwich"] = (g * Lc <= H + g * (2 * n + 1)) and H <= g * U
    out["per_prefix"] = all(Lc <= len(e) + 2 * n + 1 and len(e) <= U for e in E.values())
    out["blocked_le"] = all(len(blocked(b, n, z, x, y)) <= 2 * n + 1 for (x, y) in G)
    # the second completion's bin: equal / unequal to z mod R; second last digit in F
    eq = sum(len(e) for (x, y), e in E.items() if e and next(iter(e)) % R == z % R)
    inF = sum(len(e & F) for e in E.values())
    out.update(equal=eq, secondF=inF)
    W = some_windows(p, R, n)
    out["windows"] = W
    K = n * n + 5 * n * len(F) + 2 * n + 1
    XY = len(X) * len(Y)
    out["full_hit"] = (a * Lc <= H + K * XY) and H <= a * U
    out["slack_full_lo"] = H + K * XY - a * Lc
    # product_loss as used
    out["product_loss"] = g <= a and a * p <= g * p + (n * n + 5 * n * len(F)) * XY
    # mutants (True = the mutant statement FAILS on this case, as it should somewhere)
    mut = {}
    mut["m1_2n_sandwich"] = not (g * Lc <= H + g * (2 * n))
    mut["m1_2n_per_prefix"] = not all(Lc <= len(e) + 2 * n for e in E.values())
    mut["m2a_lastF_both"] = len(pairs(1)) != sumE
    mut["m2b_lastF_second"] = len(pairs(2)) != sumE
    mut["m3_modRn"] = sum(len(extra(x, y, 3)) for (x, y) in G) != H
    mut["m4_fixedbin"] = sum(len(extra(x, y, 4)) for (x, y) in G) != H
    mut["m5_no_2n1"] = not (a * Lc <= H + (K - 2 * n - 1) * XY)
    mut["m6_coef1"] = not (a * Lc <= H + (n * n + n * len(F) + 2 * n + 1) * XY)
    mut["m7_L_to_p"] = not (a * p <= H + K * XY)
    mut["m8_U_to_L"] = not (H <= a * Lc)
    mut["m8s_U_to_L_sandwich"] = not (H <= g * Lc)
    out["mutants_fail"] = sorted(k for k, v in mut.items() if v)
    if expect is not None:
        out["expect_match"] = (out["a"], out["G"], out["H"], out["equal"], out["secondF"]) == expect
    print(out, flush=True)
    return out


def rng(b, deleted):
    return set(range(b)) - set(deleted)


SMALL = [
    # rows of the contributed table (data from check.py, read only)
    ("row1", 7, 4, 0, 3, 7, 3, rng(28, {0}), {3, 7}, (1, 1, 6, 6, 1)),
    ("row2", 29, 1, 1, 0, 0, 1, rng(29, {0, 7}), {1, 2}, (729, 600, 14400, 14400, 600)),
    ("row3", 5, 6, 2, 41, 13, 5, rng(30, {0, 1, 2}), {5, 9}, (48, 14, 51, 5, 3)),
    ("row4", 5, 6, 2, 13, 41, 9, {5, 9}, {5, 9}, (0, 0, 0, 0, 0)),
    # my own cases
    ("n0_R1", 5, 1, 0, 0, 0, 2, rng(5, {}), {2}, None),
    ("n0_tight_eq", 4, 3, 0, 1, 4, 1, rng(12, {}), {1}, None),     # z and second bin both offset 1
    ("n0_uneq", 4, 3, 0, 1, 2, 1, rng(12, {}), {1}, None),
    ("R4_n1_eq", 3, 4, 1, 5, 9, 5, rng(12, {0}), {5, 2}, None),
    ("R4_n1_uneq", 3, 4, 1, 5, 6, 5, rng(12, {0}), {5, 2}, None),
    ("R6_n1_with0", 5, 6, 1, 7, 11, 7, rng(30, {}), {7, 8, 0}, None),
    ("R6_n1_bigF", 5, 6, 1, 7, 11, 7, rng(30, {3}), {7, 8, 9, 10, 11, 12, 13}, None),
    ("R2_n2_LltU", 5, 2, 2, 3, 1, 4, rng(10, {6, 8}), {4, 1}, None),
    ("R1_n2_win", 4, 1, 2, 0, 0, 3, rng(4, {}), {3}, None),
    ("R1_n2_win5", 5, 1, 2, 0, 0, 3, rng(5, {0}), {3, 4}, None),
    ("a0", 5, 2, 2, 3, 1, 4, {4, 5}, {4}, None),
    # outside the hypotheses
    ("gcd2", 2, 2, 1, 1, 3, 1, rng(4, {}), {1}, None),
    ("gcd3", 3, 3, 1, 2, 5, 2, rng(9, {}), {2}, None),
    ("z_notS", 5, 2, 1, 3, 1, 4, rng(10, {4}), {4}, None),
    ("z_S_notF", 5, 2, 1, 3, 1, 4, rng(10, {}), {1}, None),
    ("z_S_notF_R6", 5, 6, 1, 7, 11, 7, rng(30, {}), {8}, None),
    ("nowin_5_6_2", 5, 6, 2, 41, 13, 5, rng(30, {0}), {5, 9, 13}, None),
]
MORE = [
    ("n0_zA_differ", 4, 3, 0, 2, 4, 1, rng(12, {}), {1}, None),          # z mod R != A mod R: X empty
    ("gcd2b", 6, 2, 1, 1, 0, 5, rng(12, {}), {5}, None),                  # fits independent of d
    ("z_S_notF_R1", 5, 1, 2, 0, 0, 3, rng(5, {}), {0}, None),             # prefixes may contain z
    ("z_S_notF_R2b", 5, 2, 1, 3, 0, 4, rng(10, {}), {1}, None),
    ("R2_n2_F4", 5, 2, 2, 3, 0, 4, rng(10, {}), {4, 1, 7, 9}, None),      # |F| = 4 > n = 2
    ("R1_n2_p7_win", 7, 1, 2, 0, 0, 3, rng(7, {}), {3}, None),
    ("R1_n1_p11", 11, 1, 1, 0, 0, 3, rng(11, {}), {3}, None),
    ("R1_n1_p13_miss4", 13, 1, 1, 0, 0, 3, rng(13, {0, 1, 2, 4}), {3}, None),
    ("R1_n1_p31_miss6", 31, 1, 1, 0, 0, 3, rng(31, {0, 1, 2, 4, 5, 6}), {3}, None),
    ("R1_n1_p31_F3", 31, 1, 1, 0, 0, 3, rng(31, {0}), {3, 4, 5}, None),
]
BIG = [
    ("R2_n4_p5_win", 5, 2, 4, 3, 1, 4, rng(10, {}), {4}, None),
    ("R2_n3_p11_win", 11, 2, 3, 5, 3, 6, rng(22, {0}), {6, 2}, None),
    ("R2_n3_p9_skew", 9, 2, 3, 11, 7, 3, rng(18, {0, 2, 4, 6, 8, 10, 12}), {3}, None),
    ("row5", 9, 2, 3, 11, 7, 3, rng(18, {0, 8}), {3, 4}, (113288, 21078, 94936, 39792, 10640)),
    ("R1_n3_p9_win", 9, 1, 3, 0, 0, 2, rng(9, {0}), {2, 5}, None),
    ("gcd2c", 10, 2, 1, 1, 0, 5, rng(20, {}), {5}, None),
    ("R1_n1_p101_s60", 101, 1, 1, 0, 0, 3, set(range(60)), {3}, None),
    ("R1_n1_p101_F10", 101, 1, 1, 0, 0, 3, rng(101, {0}), set(range(3, 13)), None),
]

if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else "small"
    cases = {"small": SMALL, "more": MORE, "big": BIG}.get(which, SMALL + MORE + BIG)
    for c in cases:
        run(*c)
    print("done", flush=True)
