#!/usr/bin/env python3
"""Independent brute force for the c12x review, written from the definition only.

Definition (Dan's Basic.lean / Statements.lean, conj12): n is nice in base b iff the list
digits_b(n^2) ++ digits_b(n^3) is a permutation of [0, 1, ..., b-1].  A two-run root is
n with base-b digits (most significant first) a^u c^v, u, v >= 1, a != c, 1 <= a < b, 0 <= c < b.

Modes
  words B1 B2 ALLL        every two-run word of every base B1..B2; ALLL = 1: every root length L >= 2
                          with 5L - 3 <= b + 3 (no length lemma), 0: only L = (b+3)//5 (length lemma).
                          Prints per base: number of words, list of nice words.
  ends  FILE b1 [b2 ...]  for each base: J*(c) from the actual low digits of the repunit-shaped number
                          c...c (K digits, K doubled until a repeat or K = L), P_a by long division of
                          a^2/m^2, a^3/m^3 (rule HIGH's quantity), then the full survivor set of the
                          three discard rules over ALL a and c, the digit-sum filter, the exact niceness of
                          each survivor by big integers; compares with the c12x output in FILE (J, A, W, S lines).
"""
import sys


def digits_lsf(x, b):
    out = []
    while x:
        x, r = divmod(x, b)
        out.append(r)
    return out


def is_nice(n, b):
    """exact predicate with early exit: walk digits of n^2 then n^3 from the bottom."""
    seen = bytearray(b)
    cnt = 0
    for x in (n * n, n * n * n):
        while x:
            x, r = divmod(x, b)
            if seen[r]:
                return False
            seen[r] = 1
            cnt += 1
    return cnt == b


def is_nice_plain(n, b):
    w = digits_lsf(n * n, b) + digits_lsf(n ** 3, b)
    return sorted(w) == list(range(b))


def rep(d, k, b):
    """the number whose k base-b digits are all d"""
    return d * ((b ** k - 1) // (b - 1))


def word(a, u, c, v, b):
    return rep(a, u, b) * b ** v + rep(c, v, b)


def mode_words(B1, B2, alll):
    for b in range(B1, B2 + 1):
        m = b - 1
        if alll:
            Ls = [L for L in range(2, (b + 3) // 5 + 2) if 5 * L - 3 <= b + 3]
        else:
            L0 = (b + 3) // 5
            Ls = [L0] if (L0 >= 2 and b % 5 != 1) else []
        nw = 0
        found = []
        for L in Ls:
            for v in range(1, L):
                u = L - v
                for a in range(1, b):
                    hi = rep(a, u, b) * b ** v
                    for c in range(0, b):
                        if c == a:
                            continue
                        nw += 1
                        n = hi + rep(c, v, b)
                        if is_nice(n, b):
                            assert is_nice_plain(n, b)
                            found.append((a, u, c, v, n))
        print("words b=%d L=%s count=%d nice=%d %s" % (b, ",".join(map(str, Ls)), nw, len(found),
              " ".join("[a=%d u=%d c=%d v=%d n=%d]" % f for f in found)))
        sys.stdout.flush()


def low_end(c, b, L):
    """J* = min(J_c, L-1): first k such that digits 0..k of N^2 and N^3 (N = c repeated, low positions,
    which are the low digits of any root ending in >= k+1 copies of c) contain a repeat."""
    K = 64
    while True:
        K = min(K, L)
        mod = b ** K
        N = rep(c, K, b)
        x2 = (N * N) % mod
        x3 = (N * N * N) % mod
        seen = set()
        for k in range(K):
            x2, d2 = divmod(x2, b)
            x3, d3 = divmod(x3, b)
            hit = d2 in seen
            seen.add(d2)
            if d3 in seen:
                hit = True
            seen.add(d3)
            if hit:
                return k
        if K == L:
            return L - 1
        K *= 4


def high_end(a, b, need):
    """P_a: first fractional depth f at which the significant digits (after leading zeros) of a^2/m^2,
    a^3/m^3 at depths <= f contain a repeat, or both leading-zero counts are known and z2 + z3 != need."""
    m = b - 1
    D2, D3 = m * m, m ** 3
    r2, r3 = a * a, a ** 3
    z2 = z3 = None
    seen = set()
    f = 0
    while True:
        f += 1
        r2 *= b
        d2, r2 = divmod(r2, D2)
        r3 *= b
        d3, r3 = divmod(r3, D3)
        hit = False
        if z2 is None and d2:
            z2 = f - 1
        if z3 is None and d3:
            z3 = f - 1
        if z2 is not None:
            if d2 in seen:
                hit = True
            seen.add(d2)
        if z3 is not None:
            if d3 in seen:
                hit = True
            seen.add(d3)
        if z2 is not None and z3 is not None and z2 + z3 != need:
            return f
        if hit:
            return f


def parse_c12x(fn):
    per = {}
    for line in open(fn):
        t = line.split()
        if not t:
            continue
        if t[0] in ("J", "A", "W", "S"):
            b = int(t[1])
            d = per.setdefault(b, {"J": {}, "A": {}, "W": {}, "S": None})
            if t[0] == "J":
                d["J"][int(t[2])] = int(t[3])
            elif t[0] == "A":
                d["A"][int(t[2])] = int(t[3])
            elif t[0] == "W":
                d["W"][(int(t[2]), int(t[3]), int(t[4]), int(t[5]))] = t[6]
            else:
                kv = dict(x.split("=", 1) for x in t[2:] if "=" in x)
                d["S"] = kv
    return per


def mode_ends(fn, bases):
    per = parse_c12x(fn)
    tot = {"bases": 0, "mism": 0, "J": 0, "A": 0, "W": 0, "digits": 0}
    for b in bases:
        m = b - 1
        if b % 5 == 1:
            if b in per:
                print("MISMATCH b=%d: c12x printed lines for b = 1 mod 5" % b)
                tot["mism"] += 1
            continue
        L = (b + 3) // 5
        need = 5 * L - b
        h = (L + 1) // 2
        J = [low_end(c, b, L) for c in range(b)]
        P = [None] + [high_end(a, b, need) for a in range(1, m)]
        tot["digits"] += 2 * m
        # survivors over every (a, c, v): v >= lo_a (HIGH / AM), v <= min(J_c, L-1) (LOW), c != a
        cs = sorted(range(b), key=lambda c: -J[c])
        T = (b * (b - 1) // 2) % m
        W = {}
        for a in range(1, b):
            lo = max(1, L - P[a] - 4) if a < m else (L - 2 if L >= 3 else 1)
            for c in cs:
                if J[c] < lo:
                    break
                if c == a:
                    continue
                for v in range(lo, min(J[c], L - 1) + 1):
                    u = L - v
                    s = (u * a + v * c) % m
                    if (s * s + s * s * s - T) % m:
                        continue
                    W[(a, c, u, v)] = "NICE" if is_nice(word(a, u, c, v, b), b) else "not"
        expJ = {c: J[c] for c in range(b) if J[c] >= h}
        d = per.get(b)
        if d is None or d["S"] is None:
            print("MISMATCH b=%d: no S line in c12x output" % b)
            tot["mism"] += 1
            continue
        S = d["S"]
        H2 = int(S["H2"])
        Hc = int(S["Hc"])
        E = H2 if H2 > 0 else Hc
        expA = {a: P[a] for a in range(1, m) if P[a] >= E}
        bad = []
        if d["J"] != expJ:
            bad.append("J lines differ: c12x-only %s, brute-only %s" % (
                sorted(set(d["J"].items()) - set(expJ.items())), sorted(set(expJ.items()) - set(d["J"].items()))))
        if d["A"] != expA:
            bad.append("A lines differ: c12x-only %s, brute-only %s" % (
                sorted(set(d["A"].items()) - set(expA.items())), sorted(set(expA.items()) - set(d["A"].items()))))
        if d["W"] != W:
            bad.append("W lines differ: c12x-only %s, brute-only %s" % (
                sorted(set(d["W"].items()) - set(W.items()))[:20], sorted(set(W.items()) - set(d["W"].items()))[:20]))
        nn = sum(1 for x in W.values() if x == "NICE")
        if int(S["nice"]) != nn:
            bad.append("nice count c12x %s brute %d" % (S["nice"], nn))
        tot["bases"] += 1
        tot["J"] += len(expJ)
        tot["A"] += len(expA)
        tot["W"] += len(W)
        if bad:
            tot["mism"] += 1
            print("MISMATCH b=%d: %s" % (b, "; ".join(bad)))
        else:
            print("ok b=%d L=%d need=%d J=%d A=%d W=%d nice=%d maxJ*=%d maxP=%d" % (
                b, L, need, len(expJ), len(expA), len(W), nn, max(J), max(P[1:])))
        sys.stdout.flush()
    print("TOTAL ends bases=%d digits=%d Jlines=%d Alines=%d Wwords=%d mismatching_bases=%d" % (
        tot["bases"], tot["digits"], tot["J"], tot["A"], tot["W"], tot["mism"]))


if __name__ == "__main__":
    if sys.argv[1] == "words":
        mode_words(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
    elif sys.argv[1] == "ends":
        fn = sys.argv[2]
        bs = []
        for x in sys.argv[3:]:
            if ":" in x:
                lo, hi = map(int, x.split(":"))
                bs.extend(range(lo, hi + 1))
            else:
                bs.append(int(x))
        mode_ends(fn, bs)
