"""C4WQR: are the C4.24 gadget entries alive?  Our own transcription of the gadget
formulas of C4.24 (NOTES.md sections 1, 2), evaluated with the pinned definitions
of W3/c4a/pinned.py.  For every u (resp. v) in {0,1}^d: is D(x(u)) (resp. E(y(v)))
duplicate-free?  Also: are all x(u) in one key class (H, x mod (b-1))?
Usage: python3 -I gadgets_dead.py   (from the program directory)
"""
import sys, itertools
sys.path.insert(0, "W3/c4a")
from pinned import D_list, E_list, root_len


def gadget1(d):
    c = 10 * d + 1
    while c % 3 == 0:
        c += 10
    b = 3 * c * c + 9
    s = (b - 2) // 10
    assert root_len(b) == 2 * s + 1
    B = b ** s
    xs, ys = [], []
    for u in itertools.product((0, 1), repeat=d):
        P = sum(u[i] * b ** (s - 2 * d - 2 - 2 * i) for i in range(d))
        f = b - 2 - sum(u) - c - d
        xs.append(B + P + f * b ** (s - 8 * d - 8))
    for v in itertools.product((0, 1), repeat=d):
        Y = sum(v[j] * b ** (2 * d + 2 + 2 * j) for j in range(d)) + (d - sum(v)) * b ** (4 * d + 2)
        ys.append(c + Y)
    return b, xs, ys


def gadget2(d):
    s = 4 * d + 10
    b = 10 * s + 2
    assert root_len(b) == 2 * s + 1
    B = b ** s
    h = s // 2
    xs = []
    for u in itertools.product((0, 1), repeat=d):
        E = sum((i + 1) * u[i] * b ** (h + i) for i in range(d))
        xs.append(B + 1 + E)
    return b, xs, [b]


def nodup(l):
    return len(set(l)) == len(l)


def report(name, b, xs, ys):
    ax = sum(nodup(D_list(b, x)) for x in xs)
    ay = sum(nodup(E_list(b, y)) for y in ys)
    keys = {(frozenset(D_list(b, x)), x % (b - 1)) for x in xs}
    ex = D_list(b, xs[0])[:6]
    print(f"{name} b={b} prefixes={len(xs)} alive={ax} suffixes={len(ys)} alive={ay} "
          f"distinct_keys={len(keys)} D(x0)[:6]={ex}")


for d in (1, 2, 3):
    report(f"gadget1 d={d}", *gadget1(d))
for d in (1, 2, 3, 4):
    report(f"gadget2 d={d}", *gadget2(d))
