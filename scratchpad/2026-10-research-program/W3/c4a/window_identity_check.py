"""Check of the window identity of section 4.2 of W3/C4-PROVE.md with the pinned definitions.

If b^h divides x (h = ceil((s+e)/2)), then W(x, y) = floor(B * frac(psi(x, y))),
psi = (3*x*y^2*B + y^3)/N, for every y < B.  Checked here for the prefix x = U/3
(bases with 3 | b) and all y with y^2 < B (at most 3000 of them), together with the
consequence W(x, y) = y^2 for these y.
Usage: python3 -I window_identity_check.py b [b ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P

for arg in sys.argv[1:]:
    b = int(arg)
    L = P.root_len(b)
    s = L // 2
    e = L - 2 * s
    h = (s + e + 1) // 2
    B, U = b ** s, b ** (L - s)
    N = U * B * B
    x = U // 3
    assert b % 3 == 0 and x % (b ** h) == 0 and U // b <= x < U
    ok = bad = eq = tot = 0
    y = 0
    while y * y < B and y < 3000:
        r = (3 * x * y * y * B + y ** 3) % N
        w = P.window_value(b, x, y)
        if w == (r * B) // N:
            ok += 1
        else:
            bad += 1
        eq += (w == y * y)
        tot += 1
        y += 1
    print("b=%d s=%d e=%d h=%d x=U/3: W = floor(B*frac(psi)) on %d of %d suffixes (%d failures); W = y^2 on %d of %d"
          % (b, s, e, h, ok, tot, bad, eq, tot))
