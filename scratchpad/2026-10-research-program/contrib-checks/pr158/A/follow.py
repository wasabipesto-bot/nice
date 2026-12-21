"""Referee A, PR 158: follow CHECK-B's failing nodes through the grouping (own code).
b=16: class ord_2 = 1 at depth 1 -> children at depth 2, per parent.
b=10: r = 82 (depth 2): its class (v2=1, v5=0) and its J-coset grouping at i=2 per the notes (D = 4, t = 5)."""
def digs(x, b, k):
    return [(x // b**i) % b for i in range(k)]
def ok(n, b, k):
    d = digs(n*n, b, k) + digs(n**3, b, k)
    return len(set(d)) == 2*k
for b, i, pred in ((16, 1, lambda r: r % 2 == 0 and r % 4 != 0), (10, 2, lambda r: r % 2 == 0 and r % 4 != 0 and r % 5 != 0)):
    parents = [r for r in range(b**i) if ok(r, b, i) and pred(r)]
    tot = 0
    rows = []
    for r in parents:
        ch = sum(1 for t in range(b) if ok(r + t*b**i, b, i+1))
        tot += ch
        rows.append((r, ch))
    print(f"b={b} depth {i} class parents={len(parents)} children total={tot} per-parent limit {b-2*i}: "
          f"class total {tot} vs {(b-2*i)*len(parents)}; max per parent {max(c for _, c in rows)}; nodes above limit {[x for x in rows if x[1] > b-2*i]}")
    print("   per parent:", rows)
