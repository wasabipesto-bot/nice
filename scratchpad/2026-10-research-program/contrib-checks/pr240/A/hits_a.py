"""Referee A, PR 240: exact check written from the Lean definitions (Lumen.Law / Continue / Adjacent / Narrow / Hits).

Objects (as in Lean):
  b = p*R; a word is an int in [0, b^m); digit(w,k) = w // b^k % b.
  shift(w,k,a) = (w + b^k * R^(m-k) * a) mod b^m;  turn(w,k,a,b) = (shift w1 k a, shift w2 k b).
  path(x,w,j) = x[j] for j < 2r, else digit of (w1 if (j-2r) even else w2) at (j-2r)//2.
  fresh(d,n,z): z != 0 and z not in d[0..n);  used(d,n,c) = #{j<n : d[j] % R == c};
  available(c) = p-1 if c == 0 else p;  rate(d,n,z) = p / (available - used) (natural subtraction,
  x/0 = 0) if fresh else 0.  density(x,v,k) = rate(d,j,d_j) * rate(d,j+1,d_{j+1}), d = path x v, j = 2r+2k.
  run(f,0,k,w) = f(w); run(f,l+1,k,w) = avg_{a,b<p} density(x,turn,k) * run(f,l,k+1,turn).
  roll(g,...) the same without density.  likelihood(d,j,t) = prod_{i<t} rate(d,j+i,d_{j+i}).
Pure standard library, exact rationals. Size bounded by LEAF_CAP inside the script.
"""
from fractions import Fraction as Q
from math import gcd
import random, sys

LEAF_CAP = 400_000
OUT = []


def say(*a):
    s = " ".join(str(x) for x in a)
    OUT.append(s)
    print(s, flush=True)


class Model:
    def __init__(s, p, R, m, k, h, x, w1, w2, variant="lean"):
        s.p, s.R, s.m, s.k, s.h, s.x = p, R, m, k, h, tuple(x)
        s.b = p * R
        s.r = len(x) // 2
        assert len(x) % 2 == 0
        s.w = (w1 % s.b ** m, w2 % s.b ** m)
        s.variant = variant

    def digit(s, w, k):
        return w // s.b ** k % s.b

    def shift(s, w, k, a):
        return (w + s.b ** k * s.R ** (s.m - k) * a) % s.b ** s.m

    def path(s, v, length):
        out = list(s.x)
        j = len(out)
        while j < length:
            i = (j - 2 * s.r) // 2
            out.append(s.digit(v[(j - 2 * s.r) % 2], i))
            j += 1
        return out

    def avail(s, c):
        if s.variant == "zero_spare":
            return s.p
        return s.p - 1 if c == 0 else s.p

    def fresh(s, d, n, z):
        if s.variant != "zero_spare" and z == 0:
            return False
        return z not in d[:n]

    def rate(s, d, n, z):
        if not s.fresh(d, n, z):
            return Q(0)
        c = z % s.R
        used = sum(1 for t in d[:n] if t % s.R == c)
        den = max(s.avail(c) - used, 0)
        return Q(0) if den == 0 else Q(s.p, den)

    def density(s, v, k):
        j = 2 * s.r + 2 * k
        d = s.path(v, j + 2)
        r1 = s.rate(d, j, d[j])
        if s.variant == "cube_no_removal":
            r2 = s.rate(d[:j] + [None] + d[j + 1:], j, d[j + 1])  # history without the square
        else:
            r2 = s.rate(d, j + 1, d[j + 1])
        return r1 * r2

    def leaves(s):
        """All (weight_run, endpoint, seq) of run with l = h from (k, w); weight includes 1/p^(2h)."""
        p = s.p
        assert p ** (2 * s.h) <= LEAF_CAP, "size cap"
        out = []

        def rec(l, k, v, wt, seq):
            if l == 0:
                out.append((wt, v, seq))
                return
            for a in range(p):
                for bb in range(p):
                    nv = (s.shift(v[0], k, a), s.shift(v[1], k, bb))
                    rec(l - 1, k + 1, nv, wt * s.density(nv, k) / (p * p), seq + ((a, bb),))
        rec(s.h, s.k, s.w, Q(1), ())
        return out

    def likelihood(s, v, j, t):
        return s.prefixes(v, j, 2 * s.h)[t] if t <= 2 * s.h else None

    def prefixes(s, v, j, T):
        key = (v, j)
        if not hasattr(s, "_cache"):
            s._cache = {}
        if key not in s._cache:
            d = s.path(v, j + T)
            out = [Q(1)]
            for i in range(T):
                out.append(out[-1] * s.rate(d, j + i, d[j + i]))
            s._cache[key] = out
        return s._cache[key]

    # hypotheses of final_hits
    def hyps(s):
        p, R, k, h = s.p, s.R, s.k, s.h
        n = h - 1
        j = 2 * s.r + 2 * k
        d = s.path(s.w, j)
        legal = all(d[i] != 0 and d[i] not in d[:i] for i in range(j))
        under = all(sum(1 for t in d if t % R == c) <= p // 2 for c in range(R))
        capbin = [c for c in range(R) if sum(1 for t in d if t % R == c) == p // 2]
        return dict(coprime=gcd(p, R) == 1, room=k + h <= s.m, legal=legal, under=under,
                    hp=3 * (p // 2 + 2 * h) <= 2 * p, width=R <= p ** n, at_cap_bins=capbin)


def words_class(b, R, l, A, extra=0):
    """{v < b^l : v = A mod R^(l+extra)}; extra=1 is the mutant class modulo R^(l+1)."""
    return [v for v in range(b ** l) if (v - A) % (R ** (l + extra)) == 0]


def check_case(name, p, R, m, k, h, x, w1, w2, rnd):
    say(f"== case {name}: p={p} R={R} m={m} k={k} h={h} lower={tuple(x)} w=({w1},{w2})")
    M = Model(p, R, m, k, h, x, w1, w2)
    H = M.hyps()
    say("  hypotheses:", H)
    allh = H["coprime"] and H["room"] and H["legal"] and H["under"] and H["hp"]
    b, n, j = M.b, h - 1, 2 * M.r + 2 * k
    L = M.leaves()
    # wrap and cap-crossing diagnostics
    wraps = [any(M.w[i] + b ** k * R ** (m - k) * a >= b ** m for a in range(p ** h)) for i in (0, 1)]
    say("  starting offsets", [(M.w[i] // b ** k) % R for i in (0, 1)], "frozen digits",
        [[M.digit(M.w[i], t) for t in range(k)] for i in (0, 1)], "wrap", wraps)
    # endpoints distinct (injectivity of the radix map)
    ends = [v for _, v, _ in L]
    say("  leaves", len(L), "distinct endpoints", len(set(ends)) == len(ends))
    # likelihood identity leafwise: weight == L_{2h}(endpoint) / p^(2h)
    ok = all(wt == M.likelihood(v, j, 2 * h) / p ** (2 * h) for wt, v, _ in L)
    say("  endpoint (leafwise run weight = likelihood on endpoint / p^2h):", ok)
    # random complex payoff
    f = {v: (Q(rnd.randint(-9, 9), 7), Q(rnd.randint(-9, 9), 5)) for v in ends}
    lhs = (sum(wt * f[v][0] for wt, v, _ in L), sum(wt * f[v][1] for wt, v, _ in L))
    rhs = (sum(M.likelihood(v, j, 2 * h) * f[v][0] for v in ends) / p ** (2 * h),
           sum(M.likelihood(v, j, 2 * h) * f[v][1] for v in ends) / p ** (2 * h))
    say("  endpoint with a random complex payoff:", lhs == rhs)
    tot = sum(wt for wt, _, _ in L)
    say("  total run(1) =", tot)
    maxL = max(M.likelihood(v, j, t) for v in ends for t in range(2 * h + 1))
    say("  max likelihood over endpoints and t<=2h:", maxL, " 3^(2h) =", 3 ** (2 * h),
        " max rate observed <=3:", maxL <= 3 ** (2 * h))
    # max single rate along any positive-likelihood endpoint
    mr = Q(0)
    for v in ends:
        pre = M.prefixes(v, j, 2 * h)
        for i in range(2 * h):
            if pre[i] != 0:
                mr = max(mr, pre[i + 1] / pre[i])
    say("  max single rate on positive prefixes:", mr)
    # cap crossing inside the block
    crossed = False
    for wt, v, _ in L:
        if wt == 0:
            continue
        d = M.path(v, j + 2 * h)
        if any(sum(1 for t in d[:j + i] if t % R == c) > p // 2 for i in range(2 * h + 1) for c in range(R)):
            crossed = True
            break
    say("  cap crossed inside the block on a positive branch:", crossed)
    # uniform blocks
    l = h
    ublk = True
    for i in (0, 1):
        A = M.w[i] // b ** k
        got = sorted(M.shift(M.w[i], k, a) // b ** k % b ** l for a in range(p ** l))
        formula = sorted((A + R ** (m - k) * a) % b ** l for a in range(p ** l))
        cls = words_class(b, R, l, A)
        ublk &= (got == formula == cls)
        mut_nofrozen = sorted((R ** (m - k) * a) % b ** l for a in range(p ** l))
        mut_cls = words_class(b, R, l, A, 1)
        say(f"  slot {i}: block image = formula = class mod R^l (size {len(cls)}={p}^{l}):", got == formula == cls,
            "| mutant no frozen prefix equal:", mut_nofrozen == cls, "| mutant class mod R^(l+1) equal:", got == mut_cls)
    # proposal law of the pair of blocks: roll over leaves is uniform, two slots independent
    from collections import Counter
    pairc = Counter((v[0] // b ** k % b ** l, v[1] // b ** k % b ** l) for v in ends)
    say("  proposal: every pair of blocks once (product of classes):",
        len(pairc) == p ** (2 * l) and set(pairc.values()) == {1})
    # final pair distribution under run
    dist = Counter()
    for wt, v, _ in L:
        if wt:
            dist[(M.digit(v[0], k + n), M.digit(v[1], k + n))] += wt
    X = Counter(); Y = Counter()
    for (z, y), q in dist.items():
        X[z] += q; Y[y] += q
    say("  positive ordered final pairs:", len(dist), " sum:", sum(dist.values()),
        " any X==Y:", any(z == y for z, y in dist), " zero letter:", any(0 in zy for zy in dist))
    mx, my, mj = max(X.values(), default=Q(0)), max(Y.values(), default=Q(0)), max(dist.values(), default=Q(0))
    C = 3 ** (2 * h)
    say(f"  max Pr(X=z)={mx} ({float(mx*b):.4f}/b)  max Pr(Y=y)={my} ({float(my*b):.4f}/b)  "
        f"max joint={mj} ({float(mj*b*b):.4f}/b^2)")
    if allh and H["width"]:
        say("  final_hits bounds 2C/b, 2C/b, 4C/b^2:", mx <= Q(2 * C, b), my <= Q(2 * C, b), mj <= Q(4 * C, b * b),
            "| values", float(Q(2 * C, b)), float(Q(4 * C, b * b)))
        say("  mutant C=9^n: single", mx <= Q(2 * 9 ** n, b) and my <= Q(2 * 9 ** n, b),
            " joint", mj <= Q(4 * 9 ** n, b * b))
        say("  mutant joint 2C/b^2 (one factor 1/b in place of 2/b):", mj <= Q(2 * C, b * b),
            "; mutant joint with only one 1/b factor (C*q/b... = 2C/b^2 as above); room factor single",
            float(Q(2 * C, b) / max(mx, my)) if max(mx, my) else None, "joint", float(Q(4 * C, b * b) / mj) if mj else None)
    else:
        say("  hypotheses not all met: bounds not claimed")
    # mutants of the draw
    for var in ("cube_no_removal", "zero_spare"):
        Mv = Model(p, R, m, k, h, x, w1, w2, variant=var)
        Lv = Mv.leaves()
        dv = Counter()
        for wt, v, _ in Lv:
            if wt:
                dv[(Mv.digit(v[0], k + n), Mv.digit(v[1], k + n))] += wt
        say(f"  mutant {var}: total={sum(wt for wt,_,_ in Lv)} same final distribution={dv == dist}")
    return dist


def exact_counts(p, R, n):
    """exact_hit / counts / hit_mean / hit_bound over every class C mod R^(n+1) and every letter z."""
    b = p * R
    M = R ** (n + 1)
    worst = Q(0); ok_bij = True; ok_cnt = True; fail1 = None
    for C in range(M):
        W = [v for v in range(b ** (n + 1)) if (v - C) % M == 0]
        assert len(W) == p ** (n + 1)
        for z in range(b):
            top = [v for v in W if v // b ** n % b == z]
            low = [u for u in range(b ** n) if (u - (C - b ** n * z)) % M == 0]
            ok_bij &= sorted(u + b ** n * z for u in low) == sorted(top)
            N = len(low)
            ok_cnt &= (N * R < p ** n + R) and (p ** n < (N + 1) * R)
            pr = Q(len(top), p ** (n + 1))
            worst = max(worst, pr)
            if pr > Q(1, b) and fail1 is None:
                fail1 = (C, z, pr)
    say(f"  counts p={p} R={R} n={n}: bijection {ok_bij}, rounding {ok_cnt}, max hit_mean {worst} "
        f"(= {float(worst*b):.4f}/b), width {R <= p**n}, <=2/b {worst <= Q(2, b)}, mutant 1/b fails at {fail1}")


def main():
    rnd = random.Random(240)
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    say("# exact counts (exact_hit, hit_mean, hit_bound)")
    if which in ("all", "small"):
        for (p, R, n) in [(3, 2, 1), (5, 4, 1), (5, 6, 1), (7, 6, 1), (3, 4, 2), (5, 3, 2), (2, 3, 2), (9, 1, 0),
                          (5, 2, 0), (7, 9, 1), (5, 9, 2), (3, 8, 2)]:
            exact_counts(p, R, n)
        say("# continued draw, small cases")
        # R = 1, h = 1, start at the cap (4 = floor(9/2) letters in the only bin, which is bin 0), cap crossed
        check_case("R1-cap", 9, 1, 1, 0, 1, (1, 2, 3, 4), 0, 0, rnd)
        check_case("R1-empty", 9, 1, 1, 0, 1, (), 0, 0, rnd)
        # width fails (R > p^0): identities only; nonzero frozen prefix
        check_case("width-fails", 11, 4, 2, 1, 1, (2, 3), 1 + 44 * 40, 5 + 44 * 43, rnd)
        # no room at all: bin 0 exhausted (p=5,R=2: nonzero bin-0 letters 2,4,6,8); identities only
        check_case("no-room", 5, 2, 2, 1, 1, (2, 4), 6 + 10 * 8, 1 + 10 * 7, rnd)
        check_case("below-hp-p7", 7, 1, 2, 0, 1, (1, 2), 5 * 7 + 4, 6 + 7 * 6, rnd)
    if which in ("all", "big"):
        # genuinely no room: bin 0 of p=5,R=2 exhausted (2,4,6,8 used), square forced into bin 0: total 0
        check_case("no-room-true", 5, 2, 2, 1, 1, (2, 4), 6 + 10 * 8, 8 + 10 * 7, rnd)
        b = 92
        # p=23,R=4,h=2,m=3,k=1 (l = m-k): bin 0 at the cap (11) at the start, both offsets 0 (equal), both wrap
        check_case("p23R4-cap-wrap", 23, 4, 3, 1, 2, tuple(range(4, 41, 4)),
                   44 + b * (b * b - 4), 1 + b * (b * b - 8), rnd)
        # p=25,R=6 composite, k=2, frozen prefix, slot 2 wraps
        check_case("p25R6", 25, 6, 4, 2, 2, (5, 13), 2 + 150 * 19 + 150 ** 2 * (77 + 150 * 140),
                   9 + 150 * 26 + 150 ** 2 * (3 + 150 * 149), rnd)
        # p=21,R=1,h=2: start at the cap (10 letters), crossing at once
        check_case("p21R1-cap", 21, 1, 2, 0, 2, tuple(range(1, 11)), 0, 0, rnd)
        # p=21,R=10 composite: residue-0 bin at the cap 10 = floor(21/2) (letters 10..100), equal offsets 0
        check_case("p21R10-bin0", 21, 10, 3, 1, 2, tuple(range(10, 91, 10)) + (17,),
                   100 + 210 * (210 * 210 - 10), 3 + 210 * 20, rnd)
    if which == "pr":
        # the four parameter sets of the contribution's table, evaluated by this program (own code)
        check_case("table1", 9, 1, 1, 0, 1, (), 0, 0, rnd)
        check_case("table2", 11, 4, 2, 1, 1, (2, 3), 1, 4, rnd)
        check_case("table3", 23, 4, 4, 1, 2, tuple(range(4, 41, 4)), 92**4 - 4*92 + 44, 92**4 - 8*92 + 3, rnd)
        check_case("table4", 25, 6, 4, 2, 2, (7, 11), 1 + 2*150 + 31*150**2, 3 + 4*150 + 35*150**2, rnd)
    if which == "blocks":
        # uniform_blocks / actual with l < m - k, composite R, nonzero frozen prefix, wrapping
        for (p, R, m, k, l, w) in [(5, 6, 4, 1, 2, 30**4 - 7), (7, 4, 5, 2, 2, 28**5 - 28**2 * 5 + 13),
                                   (5, 1, 3, 1, 1, 77), (3, 10, 4, 0, 3, 30**4 - 1), (7, 9, 3, 1, 2, 63**3 - 100)]:
            b = p * R
            A = w // b**k
            got = sorted(((w + b**k * R**(m-k) * a) % b**m) // b**k % b**l for a in range(p**l))
            formula = sorted((A + R**(m-k) * a) % b**l for a in range(p**l))
            cls = words_class(b, R, l, A)
            nof = sorted((R**(m-k) * a) % b**l for a in range(p**l))
            wr = any(w + b**k * R**(m-k) * a >= b**m for a in range(p**l))
            say(f"  blocks p={p} R={R} m={m} k={k} l={l}: image=formula=class {got == formula == cls} "
                f"size {len(cls)} wrap {wr} | no-frozen-prefix mutant equal {nof == cls} | mod R^(l+1) equal "
                f"{got == words_class(b, R, l, A, 1)}")
        for (p, R, m, k, l, w) in [(5, 4, 3, 1, 3, 20**3 - 9), (3, 2, 2, 0, 3, 31)]:
            b = p * R
            A = w // b**k
            got = sorted(((w + b**k * R**(m-k) * a) % b**m) // b**k % b**l for a in range(p**l))
            cls = words_class(b, R, l, A)
            say(f"  l > m-k: p={p} R={R} m={m} k={k} l={l}: image = class mod R^l {got == cls}; "
                f"image distinct {len(set(got)) == len(got)}")
    open("results.txt" if which == "all" else f"results-{which}.txt", "w").write("\n".join(OUT) + "\n")


if __name__ == "__main__":
    main()
    open("DONE" if len(sys.argv) < 2 else f"DONE-{sys.argv[1]}", "w").write("ok\n")
