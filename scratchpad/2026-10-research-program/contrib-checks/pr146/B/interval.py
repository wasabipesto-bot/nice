#!/usr/bin/env python3
"""Referee B, PR 146: my implementation of the interval wrapper of NOTES §4 (s = 1), exactness test against
brute force, and a check of the 'leading terms pass for free' claims (every stage at a row's top degree has R = N).
Usage: interval.py seed ncases"""
import sys, random, time
from collections import Counter
from mycount import solve, brute, Stats


def iroot_le(x, k):
    """largest integer m >= 0 with m^k <= x, x a nonnegative integer (exact)."""
    lo, hi = 0, 1
    while hi ** k <= x:
        hi *= 2
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** k <= x:
            lo = m
        else:
            hi = m
    return lo


def interval_pair(b, p, q, a, H, info):
    rows = [(2, p, 1), (3, q, 1)]
    D, E = b ** (p + 1), b ** (q + 1)
    M, S = max(D, E), min(D, E)
    out = Counter()
    # comparisons with fractional powers done exactly: X <= H^(r/m)  <=>  X^m <= H^r
    if M ** 8 <= H ** 7:
        info["case"] = 1
        full, rem = divmod(H, M)
        st = Stats()
        if full:
            h = solve(b, rows, a, 1, M, st)
            for k, v in h.items():
                out[k] += v * full
        if rem:
            h = solve(b, rows, a + full * M, 1, rem, st)  # period M in n, so start anywhere
            out.update(h)
        return out
    if S ** 4 >= H:
        info["case"] = 2
        L = iroot_le(H, 12)
        st = Stats(); st.stagelog = []
        for c0 in range(0, H, L):
            st.stagelog.clear()
            ln = min(L, H - c0)
            out.update(solve(b, rows, a + c0, 1, ln, st))
            check_free(st.stagelog, rows, ln, info)
        return out
    info["case"] = 3
    L = iroot_le(H, 24)
    st = Stats(); st.stagelog = []
    for x in range(min(S, H)):
        m = (H - x + S - 1) // S
        for i0 in range(0, m, L):
            ln = min(L, m - i0)
            st.stagelog.clear()
            out.update(solve(b, rows, a + x + S * i0, S, ln, st))
            check_free(st.stagelog, rows, ln, info)
    return out


def check_free(log, rows, ln, info):
    # stages at a row's top degree must not split (R equals the node length)
    for (k, d, N, R, t) in log:
        if d == rows[k][0] and R < N:
            info["notfree"] = info.get("notfree", 0) + 1
        if R < N:
            info.setdefault("split_degrees", Counter())[(rows[k][0], d)] += 1


def main():
    seed = int(sys.argv[1]); n = int(sys.argv[2])
    rng = random.Random(seed)
    bad = 0; cases = Counter(); notfree = 0
    t0 = time.time()
    sd = Counter()
    for _ in range(n):
        b = rng.choice([2, 3, 5, 10, 16])
        H = rng.choice([rng.randrange(1, 300), rng.randrange(4096, 40000)])
        p = rng.randrange(0, 12); q = rng.randrange(0, 18)
        a = rng.choice([0, rng.randrange(0, 10**4), rng.randrange(0, 10**9), rng.randrange(0, 10**15)])
        info = {}
        got = interval_pair(b, p, q, a, H, info)
        exp = brute(b, [(2, p, 1), (3, q, 1)], a, 1, H)
        cases[info["case"]] += 1
        notfree += info.get("notfree", 0)
        sd.update(info.get("split_degrees", Counter()))
        if got != exp:
            bad += 1
            print("MISMATCH", dict(b=b, p=p, q=q, a=a, H=H, case=info["case"]), flush=True)
    print(f"seed={seed} cases={n} by_branch={dict(cases)} mismatches={bad} leading_stages_not_free={notfree} "
          f"splitting_stages_by_(e,d)={dict(sd)} secs={time.time()-t0:.1f}", flush=True)


if __name__ == "__main__":
    main()
