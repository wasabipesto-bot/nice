"""Round 13 design, sanity test of the layer N1 (`end_rows13`, `end_tested13` in
`F12S/sketch/round13/R13Layer.lean`), exact integers.

The two statements are round 12's `end_rows`, `end_tested` with `21 <= i` in the place of `58 <= i` and with
the field `gx : gN m x = gd d` added.  What an end of length E gives in Lean is the window bound
`gN m x * (E - 4) <= m` (`Window.g_bound`); the rest is arithmetic of m = 9 * 2^i, tested here:

  (a) scale: 12 * (E - 4) > m for every i = 21 .. 57, so the bound forces g <= 11;
  (b) a digit 1 <= x < m with g = gcd(m, x^2) <= 11 is in exactly one row of `Row39`
      (d = 1: x = y; d = 8: x = 2y; d = 9: x = 3y; y odd; 3 does not divide y for d = 1, 8);
  (c) for every digit of a row: x^3 = d * Zrow d y, Z odd, 3 does not divide Z for d = 1, 8 and 3 | Z for
      d = 9, and gcd(m, x^2) = gd d (1, 4, 9): the fields `hX`, `oddZ`, `row`, `gx` of `Tst`;
  (d) degenerate digits: x = 1, 2, 3, 4, 6, 9, 12, 18, 27, m - 3, m - 1, and i = 2 (the smallest exponent
      at which gcd(m, (2y)^2) = 4).

A Lean check of the assembly of a written proof from named hypotheses is what the package is; it is not a Lean
proof of conjecture 12.
"""
from math import gcd
import random

OK = True


def report(name, ok, detail=""):
    global OK
    OK = OK and ok
    print(("PASS " if ok else "FAIL ") + name + ("   " + detail if detail else ""))


def E39(m):
    return (111 * m + 1249) // 1250


def rows(x):
    """all (d, y) with Row39 d x y"""
    out = []
    if x % 2 == 1 and x % 3 != 0:
        out.append((1, x))
    if x % 2 == 0 and (x // 2) % 2 == 1 and (x // 2) % 3 != 0:
        out.append((8, x // 2))
    if x % 3 == 0 and (x // 3) % 2 == 1:
        out.append((9, x // 3))
    return out


def zrow(d, y):
    return 3 * y ** 3 if d == 9 else y ** 3


def gd(d):
    return 4 if d == 8 else d


# (a)
ok = True
least = None
for i in range(21, 58):
    m = 9 * 2 ** i
    s = 12 * (E39(m) - 4) - m
    ok = ok and s > 0
    least = s if least is None else min(least, s)
report("N1 (a) scale: 12 (E - 4) > m for i = 21..57", ok, "least slack %d (i = 21)" % least)

# (b), (c)
random.seed(13)
nb = nc = 0
okb = okc = True
small_bad = {2: 0, 3: 0}
for i in (2, 3, 4, 5, 21, 22, 26, 27, 40, 57):
    m = 9 * 2 ** i
    xs = set(range(1, min(m, 6000)))
    xs |= {m - k for k in range(1, 200) if m - k >= 1}
    xs |= {random.randrange(1, m) for _ in range(4000)}
    for x in sorted(xs):
        g = gcd(m, x * x)
        r = rows(x)
        if g <= 11:
            if i >= 4:
                nb += 1
                okb = okb and len(r) == 1
            elif len(r) != 1:
                small_bad[i] += 1
        for d, y in r:
            nc += 1
            Z = zrow(d, y)
            okc = okc and x ** 3 == d * Z and Z % 2 == 1
            okc = okc and ((Z % 3 != 0) if d in (1, 8) else (Z % 3 == 0))
            okc = okc and g == gd(d)
report("N1 (b) a digit with gcd(m, x^2) <= 11 is in exactly one row: %d digits at i = 4, 5, 21, 22, 26, 27, 40, 57" % nb, okb)
# control: the classification needs 16 | m; at i = 2, 3 the digits 4y (resp. 8y) have g = 4 (resp. 8 or 4)
report("N1 (b) control: at i = 2 and i = 3 (outside the statement, which has 21 <= i) the classification fails",
       small_bad[2] > 0, "digits with g <= 11 in no row: %d at i = 2, %d at i = 3" % (small_bad[2], small_bad[3]))
report("N1 (c) every digit of a row: x^3 = d Zrow, parity and 3-part of Z, gcd(m, x^2) = gd d: %d row digits at i = 2, 3, 4, 5, 21, 22, 26, 27, 40, 57" % nc, okc)

# (d)
m = 9 * 2 ** 21
deg = []
okd = True
for x in (1, 2, 3, 4, 6, 9, 12, 18, 27, m - 3, m - 1):
    g = gcd(m, x * x)
    r = rows(x)
    deg.append("%s:g=%d,%s" % (x if x < 100 else ("m-%d" % (m - x)), g, r[0][0] if r else "-"))
    okd = okd and ((g <= 11) == (len(r) == 1))
report("N1 (d) degenerate digits at i = 21 (digit:g,row)", okd, " ".join(deg))

print("ALL PASS" if OK else "SOME FAIL")
