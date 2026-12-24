"""Referee checks for W3/C4-QC.md, from the statements and the pinned definitions (pinned_ref.py, the referee's
transcription). No author code.
Usage:
  python3 qc_ref.py L b1 b2 ...        Lemma L: every kappa, every l, exact count against the bound (odd b)
  python3 qc_ref.py Lp BMAX            Corollary L': (2/3)(min(...)-6) > 4s+1 for b >= 94 prime to 6, and exact minima
  python3 qc_ref.py A b K seed         Lemma A on K random nodes (all b children), plus the idealised-law test
"""
import sys, random
from pinned_ref import params, common_top, digits


def bound_L(b, l):
    return (2 / 3) * (min(l, 3 * (l // 2) - 2 - (b - l)) - 6)


def counts(b, l):
    inv2 = pow(2, -1, b)
    N = [0] * b
    for sg in range(l):
        for tau in range(l):
            N[(3 * sg - 2 * tau) % b] += 1
    return N


def cmd_L(bs):
    cases = fails = 0
    slack = None
    for b in bs:
        assert b % 2 == 1
        for l in range(1, b + 1):
            m = min(counts(b, l))
            cases += b
            bd = bound_L(b, l)
            if m < bd - 1e-9:
                fails += 1
                print("FAIL", b, l, m, bd)
            if bd > 0:
                sl = m - bd
                slack = sl if slack is None or sl < slack else slack
    print(f"Lemma L: bases {bs}, every l in [1, b] and every kappa ({cases} (b, l, kappa) cases): "
          f"failures {fails}; smallest slack where the bound is positive {slack:.3f}")


def cmd_Lp(bmax):
    bad = []
    for b in range(94, bmax + 1):
        if b % 2 == 0 or b % 3 == 0:
            continue
        L = (b + 3) // 5
        s = L // 2
        l = -(-7 * b // 10)
        if not bound_L(b, l) > 4 * s + 1:
            bad.append(b)
    print(f"Corollary L': bound > 4s+1 fails at b in [94, {bmax}] prime to 6: {bad}")
    # exact minima at small b prime to 6, and where the exact count first suffices
    first = None
    for b in range(5, 400):
        if b % 2 == 0 or b % 3 == 0:
            continue
        s = ((b + 3) // 5) // 2
        l = -(-7 * b // 10)
        ok = min(counts(b, l)) - 2 * (2 * (s - 1)) - 1 > 0  # points left at the last level
        if ok and first is None:
            first = b
        if not ok:
            first = None
    print(f"exact count: from b = {first} on (b < 400, prime to 6) the last level still has a point")


def node_interval(b, X, j, n):
    """cylinder of prefixes with top j digits X (of n): [lo, hi]"""
    lo = X * b ** (n - j)
    return lo, lo + b ** (n - j) - 1


def predicted(b, u, v, k):
    """Lemma A: the values at position p (highest differing position below the common top) over [u, v];
    returns (t, set, count bound) or None if lengths differ / equal ends"""
    du, dv = digits(b, u), digits(b, v)
    if len(du) != len(dv):
        return None
    t = 0
    for a, c in zip(reversed(du), reversed(dv)):
        if a != c:
            break
        t += 1
    if t == len(du):
        return None
    p = len(du) - 1 - t
    lo, hi = u // b ** p, v // b ** p
    vals = {q % b for q in range(lo, hi + 1)}
    W = v - u
    return t, vals, W // b ** p + 2, hi - lo + 1


def cmd_A(b, K, seed):
    rng = random.Random(seed)
    L, s, B = params(b)
    e = L - 2 * s
    n = s + e
    nodes = checked = fail = bndfail = 0
    ideal_line = ideal_full = both_new = 0
    for _ in range(K):
        j = rng.randint(1, n - 1)
        X = rng.randint(1, b - 1)
        for _ in range(j - 1):
            X = X * b + rng.randrange(b)
        lo, hi = node_interval(b, X, j, n)
        lists0 = []
        preds = []
        for pw in (2, 3):
            u, v = (lo * B) ** pw, (hi * B + B - 1) ** pw
            lists0.append(common_top(b, u, v, s))
            preds.append(predicted(b, u, v, s))
        nodes += 1
        pairs = []
        for dgt in range(b):
            clo, chi = node_interval(b, X * b + dgt, j + 1, n)
            new = []
            for i, pw in enumerate((2, 3)):
                lst = common_top(b, (clo * B) ** pw, (chi * B + B - 1) ** pw, s)
                pr = preds[i]
                t0 = len(lists0[i])
                if pr is not None and len(lst) > t0 and t0 < s:
                    t, vals, bnd, cnt = pr
                    assert t == t0 or t0 == s
                    checked += 1
                    if lst[t0] not in vals:
                        fail += 1
                    if cnt > bnd:
                        bndfail += 1
                    new.append(lst[t0])
                else:
                    new.append(None)
            if new[0] is not None and new[1] is not None:
                pairs.append(tuple(new))
        if pairs:
            both_new += 1
            ks = {(3 * a - 2 * c) % b for a, c in pairs}
            if len(ks) == 1:
                ideal_line += 1
                if len({a for a, c in pairs}) == b:
                    ideal_full += 1
    print(f"Lemma A b={b}: {nodes} random nodes (depth 1..{n - 1}), {checked} new list entries of children checked "
          f"with the pinned commonTop: outside the predicted values {fail}, count bound exceeded {bndfail}")
    print(f"  idealised law: nodes with children extending both lists {both_new}; of these, 3*sigma-2*tau constant "
          f"over the children {ideal_line}; and with all b values of sigma available {ideal_full}")


if __name__ == "__main__":
    c = sys.argv[1]
    if c == "L":
        cmd_L([int(a) for a in sys.argv[2:]])
    elif c == "Lp":
        cmd_Lp(int(sys.argv[2]))
    elif c == "A":
        cmd_A(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
