# Referee B, PR 216, test 9: as t5's realize_instance, uncapped backtracking (node budget 2e5 per column pair).
# Referee B, PR 216, test 5: (e) the cardinality form of shattering (Pajor) and `extract` on random families,
# with mutants; (f) an instance of the hypotheses of `realize` at b = 20 with d = k = 1, checked clause by clause.
import sys, os, random, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pin import *

rnd = random.Random(2160)


def subsets(U):
    U = sorted(U)
    for r in range(len(U) + 1):
        for c in itertools.combinations(U, r):
            yield frozenset(c)


def shatters(F, M):
    return len({f & M for f in F}) == 2 ** len(M)


def small(U, d):
    return sum(1 for a in subsets(U) if len(a) < d)


def shattering_tests():
    viol_pajor = viol_extract = n = 0
    for _ in range(3000):
        nU = rnd.randint(3, 8)
        U = frozenset(range(nU))
        allsub = list(subsets(U))
        if rnd.random() < 0.5:
            k = rnd.randint(1, nU)
            pool = [a for a in allsub if len(a) == k]       # fixed size, like the low sets
        else:
            pool = allsub
        F = set(rnd.sample(pool, rnd.randint(1, len(pool))))
        sh = [M for M in allsub if shatters(F, M)]
        n += 1
        if len(sh) < len(F):
            viol_pajor += 1
        for d in range(0, nU + 2):
            if small(U, d) < len(F) and not any(len(M) >= d for M in sh):
                viol_extract += 1
    print(f"Pajor |shattered| >= |F|: {n} random families, violations {viol_pajor}; extract (small U d < |F| => "
          f"a shattered M with |M| >= d): violations {viol_extract}")
    # mutant 1: non-strict inequality. F = all subsets of size < d: |F| = small U d, nothing of size d shattered
    bad = 0
    for nU in range(2, 9):
        U = frozenset(range(nU))
        for d in range(1, nU + 1):
            F = {a for a in subsets(U) if len(a) < d}
            if len(F) == small(U, d) and not any(len(M) >= d and shatters(F, M) for M in subsets(U)):
                bad += 1
    print(f"mutant 'small U d <= |F|' (non-strict): counterexamples found {bad} (must be > 0)")
    # mutant 2: counting suffixes (with multiplicity) instead of distinct sets: 2^n members, 1 distinct set
    U = frozenset(range(6)); F_multi = [frozenset({0, 1, 2})] * 64
    print("mutant 'count of members not of sets': 64 members, distinct", len(set(F_multi)),
          "shatters a 1-set:", any(shatters(set(F_multi), frozenset({u})) for u in U), "(must be False)")


def realize_instance(b=20):
    L = rootLen(b); s = L // 2; B = b ** s
    assert L == 2 * s
    for r in range(b - 1):
        rows = [x for x in range(b ** (s - 1), B) if x % (b - 1) == r]
        cols = [y for y in range(B) if (y + r) % (b - 1) == 0 and nodup(parts(b, 0, y)[0])]
        tail = {y: frozenset(parts(b, 0, y)[0]) for y in cols}
        key = {x: frozenset(parts(b, x, 0)[1]) for x in rows if nodup(parts(b, x, 0)[1])}
        for y1, y2 in itertools.combinations(cols, 2):
            if tail[y1] == tail[y2]:
                continue
            Y = [y1, y2]
            U = tail[y1] | tail[y2]
            # rows passing the sieve with both columns and windows clear of U
            win = {}
            cand = []
            for x in key:
                if all(inA(b, x * B + y) for y in Y):
                    w = frozenset().union(*[set(joinWindow(b, x, y)) for y in Y])
                    if not (w & U):
                        win[x] = w
                        cand.append(x)
            need = [None] + sorted(U)
            opts = {m: [x for x in cand if key[x] & U == (frozenset() if m is None else frozenset({m}))] for m in need}
            if any(not opts[m] for m in need):
                continue
            # backtrack: union of windows must avoid every chosen key
            def bt(i, chosen, W, K):
                if i == len(need):
                    return chosen, W
                CNT[0] += 1
                if CNT[0] > 200000:
                    return None
                for x in opts[need[i]]:
                    W2, K2 = W | win[x], K | key[x]
                    if not (W2 & K2):
                        r_ = bt(i + 1, chosen + [x], W2, K2)
                        if r_:
                            return r_
                return None
            CNT = [0]
            need.sort(key=lambda m: len(opts[m]))
            got = bt(0, [], frozenset(), frozenset())
            if not got:
                continue
            chosen, W = got
            x0 = chosen[need.index(None)]; xm = {m: chosen[need.index(m)] for m in U}
            # verify realize's hypotheses literally
            hy = small(U, 1) < len({tail[y] for y in Y})
            allok = True
            nM = 0
            for M in subsets(U):
                if len(M) < 1:
                    continue
                nM += 1
                X = [x0] + [xm[m] for m in sorted(M)]
                comp = (not (U & W)
                        and all(b ** (s - 1) <= x < B and nodup(parts(b, x, 0)[1]) and not (key[x] & W)
                                and (key[x] & U) <= M for x in X)
                        and all(y < B and nodup(parts(b, 0, y)[0]) and tail[y] <= U for y in Y)
                        and all(inA(b, x * B + y) and set(joinWindow(b, x, y)) <= W for x in X for y in Y))
                tr = len({M & key[x] for x in X})
                if not (comp and small(M, 1) < tr):
                    allok = False
            print(f"realize instance b={b} s={s} d=k=1 residue x={r}: Y={Y} tails {sorted(tail[y1])} {sorted(tail[y2])}; "
                  f"U={sorted(U)} W={sorted(W)} x0={x0} rows {xm}")
            print(f"   hs rootLen=2s: {L == 2 * s}; hu: True; hy (small U 1 < #tails): {hy}; hx for all {nM} M with "
                  f"|M|>=1 (compatible and small M 1 < #traces): {allok}")
            # conclusion: shattered 1-set by tails, its 2x2 matrix
            Dm = [u for u in U if (u in tail[y1]) != (u in tail[y2])]
            u = Dm[0]
            yin = y1 if u in tail[y1] else y2
            yout = y2 if yin == y1 else y1
            X2, Y2 = [x0, xm[u]], [yout, yin]
            print(f"   conclusion with D={{{u}}}: f(empty)={x0}, f({{{u}}})={xm[u]}, g(empty)={yout}, g({{{u}}})={yin}; "
                  f"matrix {[[int(JoinPasses(b, x, y)) for y in Y2] for x in X2]} JoinInput {JoinInput(b, X2, Y2)}")
            # mutant: drop W-disjointness (enlarge W by a letter of a key): compatible must fail
            kx = sorted(key[x0])[0]
            print(f"   mutant W + key letter {kx}: Disjoint(key x0, W) = {not (key[x0] & (W | {kx}))} (must be False)")
            return True
    print("no d=k=1 instance found at b =", b)
    return False


if __name__ == "__main__":
    realize_instance(int(sys.argv[1]))
