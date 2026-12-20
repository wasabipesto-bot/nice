#!/usr/bin/env python3
"""Positive control: c12x copy whose exact() accepts any word of total length b (mut/wk.c).
For every W line, recompute with big integers whether len(n^2) + len(n^3) == b, and compare with NICE/not;
compare each S line's nice= with the number of NICE lines of that base."""
import sys


def nlen(x, b):
    k = 0
    while x:
        x //= b
        k += 1
    return k


def rep(d, k, b):
    return d * ((b ** k - 1) // (b - 1))


agree = dis = 0
cnt = {}
snice = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        t = line.split()
        if t and t[0] == "W":
            b, a, c, u, v = map(int, t[1:6])
            n = rep(a, u, b) * b ** v + rep(c, v, b)
            ok = nlen(n * n, b) + nlen(n ** 3, b) == b
            if ok == (t[6] == "NICE"):
                agree += 1
            else:
                dis += 1
                print("DISAGREE", line.strip())
            cnt[b] = cnt.get(b, 0) + (t[6] == "NICE")
        elif t and t[0] == "S":
            snice[int(t[1])] = int([x for x in t if x.startswith("nice=")][0][5:])
bad = [b for b in snice if snice[b] != cnt.get(b, 0)]
print("weakcheck W lines agree %d disagree %d; S nice= consistent at %d of %d bases; with positives %d" % (
    agree, dis, len(snice) - len(bad), len(snice), sum(1 for b in snice if snice[b] > 0)))
