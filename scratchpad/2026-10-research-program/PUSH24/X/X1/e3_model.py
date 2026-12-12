"""X1 E3: uniform-digit model of E2 at production bases (derived, not measured).

Gap of g digits under fixed ends with used-digit fraction p.  Ideal-skip tree: cost = sum over levels of
(expanded nodes + passing children); a child passes with q_d = prob two new digits distinct and unused.
Best digit-box cover with unit-cost calls: min over k of R^k + X * prod_{i<k} (1 - p - i/b)  (distinctness
inside the window ignored in the call, so outputs carry only the 'unused' factor (1-p)^k -- we give it the
stronger distinct factor anyway, generous), with R = expected number of runs of the free digits = b p (1-p) + ...
Interval covers are no better than boxes (an interval in V is a box with every digit but the last fixed).
"""


def tree_skip(b, p, g):
    u = p * b
    nodes = 1.0
    cost = 0.0
    for d in range(g):
        q = max(0.0, (1 - (u + 2 * d) / b) * (1 - (u + 2 * d + 1) / b))
        cost += nodes          # one enumeration call per expanded node
        nodes *= b * q          # passing children
        cost += nodes
    return cost


def box(b, p, g, kmax=40):
    u = p * b
    R = max(1.0, (b - u) * (u / b))  # runs of the free set when the used set is random
    X = b ** g
    best = None
    pr = 1.0
    for k in range(1, kmax + 1):
        pr *= max(0.0, 1 - (u + k - 1) / b)
        c = R ** k + X * pr
        if best is None or c < best[0]:
            best = (c, k)
    return best


for b in (20, 32, 48, 64, 100):
    print(f"b = {b}")
    for p in (0.1, 0.25, 0.4, 0.55):
        row = []
        for g in (1, 2, 3, 4):
            t = tree_skip(b, p, g)
            c, k = box(b, p, g)
            row.append(f"g{g}: box/tree {c / t:8.2f} (k={k})")
        print(f"  p = {p:4.2f}  " + "  ".join(row))
