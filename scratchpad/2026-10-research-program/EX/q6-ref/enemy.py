# Proportion of residues m mod b^mu with alpha(m)^2 == alpha(m+p)^2 mod b^mu, alpha(m) = 3m^2,
# against the report's bound 4 b^-(mu-v) and the referee's bound 3 b^-(mu-3v) (valid when 4v <= mu).
for b, mu in ((5, 4), (5, 6), (7, 4), (7, 5), (13, 3)):
    M = b ** mu
    for p in (1, 2, b, 2 * b, b * b):
        v = 0
        q = p
        while q % b == 0:
            q //= b; v += 1
        cnt = sum(1 for m in range(M) if (9 * m ** 4 - 9 * (m + p) ** 4) % M == 0)
        prop = cnt / M
        rep = 4 * b ** -(mu - v)
        ref = 3 * b ** -(mu - 3 * v) if 4 * v <= mu else float('nan')
        print(f"b={b} mu={mu} p={p} v={v}: proportion {prop:.6g}  report bound {rep:.6g} {'VIOLATED' if prop > rep else 'ok'}"
              f"  referee bound {ref:.6g}")
