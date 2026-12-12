import sys
def sg(x, m):
    x %= m
    return x if x <= m // 2 else x - m
def best_frac(x, m, Q=12):
    # q*x mod m smallest |.| for q <= Q
    return min(((abs(sg(q * x, m)), q, sg(q * x, m)) for q in range(1, Q + 1)))
for l in open(sys.argv[1]):
    p = l.split()
    if p[0] != 'CAND' or int(p[1]) < int(sys.argv[2]): continue
    b, a, c, u, v = map(int, p[1:6]); m = b - 1; L = u + v
    out = []
    for name, x in (('a', a), ('c', c)):
        f2 = best_frac(x * x, m); f3 = best_frac(x ** 3, m)
        out.append(f"{name}: x^2 q={f2[1]} q x^2={f2[2]}  x^3 q={f3[1]} q x^3={f3[2]}")
    print(f"b={b} m={m} m%8={m%8} u/L={u/L:.3f} v/L={v/L:.3f} | " + ' | '.join(out))
