"""Referee check of Lemma G (C4-WQR section 2): gadgets of C4.24 transcribed from
contrib/lumen/query-barrier/NOTES.md sections 1 and 2 (read only, scripts there not run),
every prefix and suffix tested for aliveness with the referee's own definitions.
Also: Lemma G on its whole range at small bases with e = 1, s >= 3 (exhaustive where
small, random otherwise), and how far beyond b^(s-3) the 1,0,0 start persists."""
import random
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from itertools import product
from rdefs import params, Dl, El, joinpasses

random.seed(20261227)
out = []


def g1(d):
    c = 10 * d + 1
    while c % 3 == 0:
        c += 10
    b = 3 * c * c + 9
    L, s, e, B, U = params(b)
    assert L == 2 * s + 1 and s == (b - 2) // 10
    xs, ys = [], []
    for u in product((0, 1), repeat=d):
        P = sum(u[i] * b ** (s - 2 * d - 2 - 2 * i) for i in range(d))
        f = b - 2 - sum(u) - c - d
        xs.append(B + P + f * b ** (s - 8 * d - 8))
    for v in product((0, 1), repeat=d):
        Y = sum(v[j] * b ** (2 * d + 2 + 2 * j) for j in range(d)) + (d - sum(v)) * b ** (4 * d + 2)
        ys.append(c + Y)
    return b, s, xs, ys


def g2(d):
    s = 4 * d + 10
    b = 10 * s + 2
    L, s2, e, B, U = params(b)
    assert s2 == s and e == 1
    h = s // 2
    xs = [B + 1 + sum((i + 1) * u[i] * b ** (h + i) for i in range(d)) for u in product((0, 1), repeat=d)]
    return b, s, xs, [b]


def alive(lst):
    return len(set(lst)) == len(lst)


for name, gen, ds in (("gadget1", g1, (1, 2, 3, 4)), ("gadget2", g2, (1, 2, 3, 4, 5))):
    for d in ds:
        b, s, xs, ys = gen(d)
        L, s_, e, B, U = params(b)
        inrange = all(B <= x < B + b ** (s - 3) for x in xs)
        ax = sum(alive(Dl(b, x)) for x in xs)
        start = all(Dl(b, x)[:3] == [1, 0, 0] for x in xs)
        ay = sum(alive(El(b, y)) for y in ys)
        out.append(f"{name} d={d} b={b} s={s} prefixes={len(xs)} in[B,B+b^(s-3))={inrange} "
                   f"D starts 1,0,0: {start} alive prefixes={ax} suffixes={len(ys)} alive suffixes={ay}")

# Lemma G at e = 1 bases: exhaustive at b = 52 (s = 5, 2704 prefixes), random elsewhere
for b in (32, 33, 34, 52, 53, 54, 72, 73, 92, 132):
    L, s, e, B, U = params(b)
    if e != 1 or s < 3:
        continue
    T = b ** (s - 3)
    xs = range(B, B + T) if T <= 3000 else [B + random.randrange(T) for _ in range(400)] + [B, B + T - 1]
    bad = sum(1 for x in xs if Dl(b, x)[:3] != [1, 0, 0])
    # first prefix above B whose D does not start 1,0,0 (scan in steps of b^(s-4) when s >= 4)
    step = b ** (s - 4) if s >= 4 else 1
    x = B
    while Dl(b, x)[:3] == [1, 0, 0]:
        x += step
    out.append(f"LemmaG b={b} s={s} e={e} tested={len(xs)} violations={bad} "
               f"first x>=B (step b^(s-4)) without 1,0,0 start: B + {(x - B) // step}*step "
               f"= B + {(x - B) / b ** (s - 3):.2f}*b^(s-3)")

print("\n".join(out))
