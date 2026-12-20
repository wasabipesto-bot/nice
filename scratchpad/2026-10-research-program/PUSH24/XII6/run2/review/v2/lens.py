#!/usr/bin/env python3
"""Exact lengths of n^2 and n^3 for two-run words, from the top digits of n only (no theorem used).
n lies in [t b^(L-K), (t+1) b^(L-K)) with t = the top K digits of n; l(n^k) = kL - j is decided by comparing
t^k and (t+1)^k with b^(kK - j') exactly; K grows until both lengths are decided.
usage: lens.py FILE   (lines 'W b a c u v ...'); prints per word the lengths and whether l2 + l3 == b."""
import sys


def top(a, c, u, v, b, K):
    # top K digits of a^u c^v (K <= u + v)
    t = 0
    for i in range(K):
        t = t * b + (a if i < u else c)
    return t


def length_k(t, K, L, b, k):
    # n^k in [t^k b^(k(L-K)), (t+1)^k b^(k(L-K))); l(n^k) = l of that interval if both ends agree
    lo, hi = t ** k, (t + 1) ** k - 1          # n^k / b^(k(L-K)) lies in [lo, hi + 1)
    def ln(x):
        s = 0
        while x:
            x //= b
            s += 1
        return s
    a1, a2 = ln(lo), ln(hi)
    if a1 == a2:
        return a1 + k * (L - K)
    return None


tot = eq = ne = 0
for line in open(sys.argv[1]):
    w = line.split()
    if not w or w[0] != "W":
        continue
    b, a, c, u, v = map(int, w[1:6])
    L = u + v
    K = 4
    while True:
        t = top(a, c, u, v, b, min(K, L))
        l2 = length_k(t, min(K, L), L, b, 2)
        l3 = length_k(t, min(K, L), L, b, 3)
        if (l2 is not None and l3 is not None) or K >= L:
            break
        K *= 2
    tot += 1
    s = (l2 or 0) + (l3 or 0)
    if l2 is not None and l3 is not None and s == b:
        eq += 1
        tag = "SUM=b"
    else:
        ne += 1
        tag = "sum!=b"
    print("len b=%d a=%d c=%d u=%d v=%d l2=%s l3=%s sum=%d %s" % (b, a, c, u, v, l2, l3, s, tag))
print("TOTAL words %d with l2+l3 == b: %d, != b: %d" % (tot, eq, ne))
