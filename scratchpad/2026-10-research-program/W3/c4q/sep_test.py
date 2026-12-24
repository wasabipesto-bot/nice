"""Quick test of the separation identity: b = p*q, s = 2g, e = 0; x = b^g * p^(2g) * tau with tau = tau0 mod p^g,
y = q^ceil(3g/2) * eta with y^2 = c mod p^g: is W(x, y) independent of x?"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len
def W(b, x, y):
    L = root_len(b); s = L // 2; B = b ** s
    n = x * B + y
    return n ** 3 // b ** L % B
for (b, p, q) in [(38, 2, 19)]:
    L = root_len(b); s = L // 2; g = s // 2; e = L - 2 * s
    B = b ** s; U = b ** (s + e)
    assert e == 0 and s == 2 * g
    xs = {}
    for tau in range(1, U):
        t = p ** (2 * g) * tau
        x = b ** g * t
        if not (U // b <= x < U):
            continue
        xs.setdefault(tau % p ** g, []).append(x)
    k = -(-3 * g // 2)
    ys = {}
    for eta in range(1, B):
        y = q ** k * eta
        if y >= B:
            break
        ys.setdefault(y * y % p ** g, []).append(y)
    bad = tot = 0
    for r, X in xs.items():
        for c, Y in ys.items():
            for y in Y:
                ws = {W(b, x, y) for x in X}
                tot += 1
                bad += len(ws) != 1
    print(b, p, q, 'classes', {r: len(X) for r, X in xs.items()}, {c: len(Y) for c, Y in ys.items()}, 'columns', tot, 'non-constant', bad)
