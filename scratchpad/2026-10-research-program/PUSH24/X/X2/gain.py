"""X2: does a two-ended (bilinear) middle-digit test beat the overlap join at small bases?  Exact counts.

Lists (the overlap join, as in the search):
  bottom tree, depth s: residues y mod b^s whose 2s low digits of y^2, y^3 are distinct; build cost = children evaluated.
  top tree, depth D: prefixes x = n // b^(L-D) (n in the nice range), interval clipped to the range; certified digits
  of n^2, n^3 = positions where floor(v/b^q) is constant over the interval; pruned on any repeat; cost = children.
  pair (x, y) for shape (D, s): s_h = L-D <= s, digits s_h..s-1 agree; n = x*b^s_h + y mod b^s_h; test =
  top digits at positions >= s disjoint from bottom digits (bottom certifies positions < s).
Schemes priced (unit = one child evaluated, one trie-node test, one pair test x weight w):
  PLAIN(D, s)       = top(D) + bot(s) + w*pairs
  LAZYBOT(D, s, k)  = top(D) + bot(s) + trie nodes + w*pairs(D, s+k)   [bottom deepened only along e-values
                      present among the tops of the key: the low-view bilinear batch, t = r*e*c(y) mod b^k]
  LAZYTOP(D, s, j)  = top(D) + bot(s) + trie nodes + w*pairs(D+j, s)   [mirror: top deepened along bottoms' digits]
  MULT(D, s, k)     = top(D) + bot(s) + sum_key |X_key|*#multipliers + sum_y runs + w*pairs passing ONE digit
                      (n^2 digit s+k-1 against the bottom's mask), each then pair-tested: scheme 1 of SKETCH.md
Survivor sets of LAZYBOT / LAZYTOP are asserted equal to the plain deeper shape's.
"""
import sys, time, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from collections import defaultdict
from common import nice_range, ndig, is_nice

CAP_LIST = 2_500_000
CAP_PAIRS = 12_000_000


def certified(a, c, b):
    out = []
    for r in (2, 3):
        v1, v2 = a ** r, c ** r; q = 0
        while v1 != v2:
            v1 //= b; v2 //= b; q += 1
        while v1:
            out.append((q, v1 % b)); v1 //= b; q += 1
    return out  # (position, digit) of n^2 then n^3


def rep_free(cd):
    m = 0
    for _, d in cd:
        if m >> d & 1:
            return False
        m |= 1 << d
    return True


def build_top(b, L, lo, hi):
    levels = {}; costs = {}
    cur = {}
    gen = 0
    for x in range(lo // b ** (L - 1), hi // b ** (L - 1) + 1):
        B = b ** (L - 1); a = max(lo, x * B); c = min(hi, (x + 1) * B - 1)
        if a > c:
            continue
        gen += 1
        cd = certified(a, c, b)
        if rep_free(cd):
            cur[x] = cd
    levels[1] = cur; costs[1] = gen
    for D in range(2, L + 1):
        if len(levels[D - 1]) * b > CAP_LIST * 4:
            break
        B = b ** (L - D); nxt = {}; gen = 0
        for x in levels[D - 1]:
            for d in range(b):
                x2 = x * b + d
                a = max(lo, x2 * B); c = min(hi, (x2 + 1) * B - 1)
                if a > c:
                    continue
                gen += 1
                cd = certified(a, c, b)
                if rep_free(cd):
                    nxt[x2] = cd
        levels[D] = nxt; costs[D] = gen
        if len(nxt) > CAP_LIST:
            break
    cum = {}; t = 0
    for D in sorted(costs):
        t += costs[D]; cum[D] = t
    return levels, cum


def build_bot(b, L):
    levels = {0: {0: 0}}; cum = {0: 0}; t = 0
    for s in range(1, L + 1):
        prev = levels[s - 1]
        if len(prev) * b > CAP_LIST * 4:
            break
        Bs1 = b ** (s - 1); M = b ** s; nxt = {}
        for y, m in prev.items():
            for d in range(b):
                y2 = y + d * Bs1
                d2 = (y2 * y2 % M) // Bs1; d3 = (pow(y2, 3, M)) // Bs1
                t += 1
                if d2 == d3 or (m >> d2 & 1) or (m >> d3 & 1):
                    continue
                nxt[y2] = m | (1 << d2) | (1 << d3)
        levels[s] = nxt; cum[s] = t
        if len(nxt) > CAP_LIST:
            break
    return levels, cum


def topmask(cd, s):
    m = 0
    for q, d in cd:
        if q >= s:
            m |= 1 << d
    return m


def plain(b, L, lo, hi, T, Bt, D, s):
    sh = L - D; ov = s - sh
    if ov < 0 or D not in T or s not in Bt:
        return None
    X = T[D]; Y = Bt[s]
    Bov = b ** ov; Bsh = b ** sh
    xs = defaultdict(list)
    for x, cd in X.items():
        xs[x % Bov].append((x, topmask(cd, s)))
    ys = defaultdict(list)
    for y, m in Y.items():
        ys[y // Bsh].append((y, m))
    P = sum(len(xs[k]) * len(ys.get(k, ())) for k in xs)
    if P > CAP_PAIRS:
        return {'P': P, 'S': None}
    surv = []
    for k, xl in xs.items():
        yl = ys.get(k)
        if not yl:
            continue
        for x, tm in xl:
            base = x * Bsh
            for y, m in yl:
                if tm & m == 0:
                    n = base + y % Bsh
                    if lo <= n <= hi:
                        surv.append(n)
    return {'P': P, 'S': len(surv), 'surv': surv, 'xs': xs, 'ys': ys}


def lazybot(b, L, lo, hi, T, Bt, D, s, k):
    """Bottom deepened by k along the e-digits (positions s..s+k-1) present among the tops of the key."""
    sh = L - D; ov = s - sh
    if ov < 0 or s + k > L or D not in T or s not in Bt:
        return None
    X = T[D]; Y = Bt[s]; Bov = b ** ov; Bsh = b ** sh
    groups = defaultdict(dict)   # key -> trie: tuple(e digits low first) -> list of (x, mask>= s+k)
    for x, cd in X.items():
        e = []; v = x // Bov
        for _ in range(k):
            e.append(v % b); v //= b
        groups[x % Bov].setdefault(tuple(e), []).append((x, topmask(cd, s + k)))
    tries = {}
    for key, leaves in groups.items():
        ch = defaultdict(set)
        for e in leaves:
            for i in range(k):
                ch[e[:i]].add(e[i])
        tries[key] = (ch, leaves)
    nodes = 0; pairs = 0; surv = []
    for y, m in Y.items():
        key = y // Bsh
        if key not in tries:
            continue
        ch, leaves = tries[key]
        stack = [((), y, m)]
        while stack:
            path, val, mk = stack.pop()
            i = len(path)
            if i == k:
                xl = leaves[path]; pairs += len(xl)
                for x, tm in xl:
                    if tm & mk == 0:
                        n = x * Bsh + y % Bsh
                        if lo <= n <= hi:
                            surv.append(n)
                continue
            pos = s + i; M = b ** (pos + 1); Bp = b ** pos
            for d in ch[path]:
                v2 = val + d * Bp
                nodes += 1
                d2 = (v2 * v2 % M) // Bp; d3 = pow(v2, 3, M) // Bp
                if d2 == d3 or (mk >> d2 & 1) or (mk >> d3 & 1):
                    continue
                stack.append((path + (d,), v2, mk | (1 << d2) | (1 << d3)))
    return {'nodes': nodes, 'P': pairs, 'S': len(surv), 'surv': surv}


def lazytop(b, L, lo, hi, T, Bt, D, s, j):
    """Top deepened by j along the bottoms' digits at positions sh-1 .. sh-j (node = one top-tree child test)."""
    sh = L - D; ov = s - sh
    if ov < 0 or j > sh or D not in T or s not in Bt or (D + j) not in T:
        return None
    X = T[D]; Y = Bt[s]; Xd = T[D + j]; Bov = b ** ov; Bsh = b ** sh
    groups = defaultdict(dict)
    for y, m in Y.items():
        f = tuple((y // b ** (sh - 1 - i)) % b for i in range(j))
        groups[y // Bsh].setdefault(f, []).append((y, m))
    tries = {}
    for key, leaves in groups.items():
        ch = defaultdict(set)
        for f in leaves:
            for i in range(j):
                ch[f[:i]].add(f[i])
        tries[key] = (ch, leaves)
    nodes = 0; pairs = 0; surv = []
    Bshj = b ** (sh - j)
    for x in X:
        key = x % Bov
        if key not in tries:
            continue
        ch, leaves = tries[key]
        stack = [((), x)]
        while stack:
            path, xv = stack.pop()
            if len(path) == j:
                tm = topmask(Xd[xv], s); yl = leaves[path]; pairs += len(yl)
                for y, m in yl:
                    if tm & m == 0:
                        n = xv * Bshj + y % Bshj
                        if lo <= n <= hi:
                            surv.append(n)
                continue
            for d in ch[path]:
                x2 = xv * b + d
                Bn = b ** (L - D - len(path) - 1)
                if not (lo // Bn <= x2 <= hi // Bn):
                    continue         # outside the range: the full build does not evaluate it either
                nodes += 1           # one top-tree child evaluation
                if x2 in T[D + len(path) + 1]:
                    stack.append((path + (d,), x2))
    return {'nodes': nodes, 'P': pairs, 'S': len(surv), 'surv': surv}


def mult(b, L, lo, hi, T, Bt, D, s, k, pl):
    """Scheme 1: one n^2 digit at p = s+k-1 answered as intervals of t = 2*e*c(y) mod b^k from x's sorted by c*e."""
    sh = L - D
    if s + k > L or pl is None or pl.get('S') is None:
        return None
    xs, ys = pl['xs'], pl['ys']; Bsh = b ** sh; Bs = b ** s; Bk = b ** k; p = s + k - 1
    M = b ** (p + 1); Bp = b ** p
    sortcost = 0; runs = 0; out = 0
    for key, xl in xs.items():
        yl = ys.get(key)
        if not yl:
            continue
        mults = {(2 * (y % Bk)) % Bk for y, _ in yl}
        sortcost += len(xl) * len(mults)
        for y, m in yl:
            allowed = [not (m >> d & 1) for d in range(b)]
            runs += sum(1 for d in range(b) if allowed[d] and not allowed[d - 1]) or (1 if all(allowed) else 0)
            for x, tm in xl:
                n = x * Bsh + y % Bsh
                d2 = (n * n % M) // Bp
                if not (m >> d2 & 1):
                    out += 1
    return {'sort': sortcost, 'runs': runs, 'out': out}


def main(b, ws=(1.0, 1 / 64)):
    t0 = time.time()
    r = nice_range(b); lo, hi = r; L = ndig(hi, b)
    T, Tc = build_top(b, L, lo, hi); Bt, Bc = build_bot(b, L)
    print(f"== base {b}: range [{lo},{hi}] ({hi-lo+1} n), L={L}; top depths {sorted(T)} sizes "
          f"{[len(T[d]) for d in sorted(T)]}; bottom depths {sorted(Bt)[1:]} sizes {[len(Bt[s]) for s in sorted(Bt)[1:]]}")
    res = {}
    for D in sorted(T):
        for s in sorted(Bt):
            if s == 0:
                continue
            pl = plain(b, L, lo, hi, T, Bt, D, s)
            if pl is None or pl['S'] is None:
                continue
            res[('plain', D, s)] = pl
    # sanity: nice numbers among survivors of every plain shape are identical
    nice_sets = {k: sorted(n for n in v['surv'] if is_nice(n, b)) for k, v in res.items()}
    allnice = set(tuple(v) for v in nice_sets.values())
    print(f"  plain shapes evaluated {len(res)}; nice found by every shape: {allnice}")
    rows = []
    for (_, D, s), pl in res.items():
        base_c = Tc[D] + Bc[s]
        for w in ws:
            rows.append((w, 'PLAIN', (D, s), base_c + w * pl['P'], pl['P'], pl['S'], 0))
        for k in range(1, L - s + 1):
            lb = lazybot(b, L, lo, hi, T, Bt, D, s, k)
            if lb is None:
                continue
            ref = res.get(('plain', D, s + k))
            if ref is not None:
                assert sorted(ref['surv']) == sorted(lb['surv']), ('lazybot', D, s, k)
            for w in ws:
                rows.append((w, f'LAZYBOT k={k}', (D, s), base_c + lb['nodes'] + w * lb['P'], lb['P'], lb['S'], lb['nodes']))
            mu = mult(b, L, lo, hi, T, Bt, D, s, k, pl)
            if mu:
                for w in ws:
                    rows.append((w, f'MULT k={k}', (D, s), base_c + mu['sort'] + mu['runs'] + w * mu['out'], mu['out'], None,
                                 mu['sort'] + mu['runs']))
        for j in range(1, L - D + 1):
            lt = lazytop(b, L, lo, hi, T, Bt, D, s, j)
            if lt is None:
                continue
            ref = res.get(('plain', D + j, s))
            if ref is not None:
                assert sorted(ref['surv']) == sorted(lt['surv']), ('lazytop', D, s, j)
            for w in ws:
                rows.append((w, f'LAZYTOP j={j}', (D, s), base_c + lt['nodes'] + w * lt['P'], lt['P'], lt['S'], lt['nodes']))
    for w in ws:
        sub = [rw for rw in rows if rw[0] == w]
        best = {}
        for rw in sub:
            fam = rw[1].split()[0]
            if fam not in best or rw[3] < best[fam][3]:
                best[fam] = rw
        bp = best['PLAIN'][3]
        print(f"  pair weight w={w:g}:")
        for fam in ('PLAIN', 'LAZYBOT', 'LAZYTOP', 'MULT'):
            if fam in best:
                rw = best[fam]
                print(f"    best {fam:8s} {rw[1]:13s} shape(D,s)={rw[2]} cost={rw[3]:.4g} pairs={rw[4]} "
                      f"surv={rw[5]} extra-nodes={rw[6]}  gain vs best plain x{bp / rw[3]:.3f}")
        allbest = min(sub, key=lambda rw: rw[3])
        print(f"    OVERALL best (plain, lazy and mult together): {allbest[1]} {allbest[2]} gain x{bp / allbest[3]:.3f}")
    # per final shape: lazily built extension nodes against the full deeper tree's extra build
    sav = []
    for rw in rows:
        if rw[0] != ws[0]:
            continue
        if rw[1].startswith('LAZYBOT'):
            k = int(rw[1].split('=')[1]); D, s = rw[2]
            if s + k in Bc:
                sav.append((rw[6] / max(1, Bc[s + k] - Bc[s]), 'bot', D, s, k))
        if rw[1].startswith('LAZYTOP'):
            j = int(rw[1].split('=')[1]); D, s = rw[2]
            if D + j in Tc:
                sav.append((rw[6] / max(1, Tc[D + j] - Tc[D]), 'top', D, s, j))
    sav.sort()
    print(f"  lazy nodes / full extension build, per shape: min {sav[0][0]:.3f} {sav[0][1:]}, "
          f"median {sav[len(sav)//2][0]:.3f}, max {sav[-1][0]:.3f}" if sav else "  no lazy shapes")
    print(f"  time {time.time()-t0:.1f}s")
    sys.stdout.flush()
    return rows


if __name__ == "__main__":
    for a in sys.argv[1:]:
        main(int(a))
