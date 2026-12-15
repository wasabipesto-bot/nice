"""Referee A: recheck sample certificates with the binomial (polynomial) label formulas instead of pow."""
import sys, ast
for fn in sys.argv[1:]:
    i = int(fn.replace('dispose', '').replace('.out', ''))
    m = 9 << i; b = m + 1; E = -(-888 * m // 10000); m2, m3 = m * m, m ** 3
    n = good = 0
    for line in open(fn):
        if not line.startswith('sample'): continue
        _, x, side, rest = line.split(' ', 3); x, side = int(x), int(side)
        kind, a, c = ast.literal_eval(rest.strip()); X = x ** 3
        cube = lambda k: b * (X * (1 + k * m + k * (k - 1) // 2 * m2) % m3) // m3
        sq = lambda p: b * ((x * x * (1 + (p - 1) * m)) % m2) // m2 if side == 1 else b * ((-x * x * (1 - (p + 1) * m)) % m2) // m2
        inw = lambda k: (2 <= k <= E - 5) if side == 1 else (-E <= k <= -1)
        if kind == 'sq': ok = inw(a) and 2 <= c <= E - 3 and cube(a) == sq(c)
        else: ok = inw(a) and inw(c) and a != c and cube(a) == cube(c)
        n += 1; good += ok
    print(fn, 'samples', n, 'confirmed', good)
