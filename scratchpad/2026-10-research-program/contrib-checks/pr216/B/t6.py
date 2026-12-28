# Referee B, PR 216, test 6 (point (c), illustration only): at small splits, after the shift h is fixed, how many
# eligible columns (eta in one unit class mod p, low list distinct, nonzero, outside I, full window in I) and how many
# DISTINCT low sets; the best h against the average, and the largest multiplicity of one set.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pin import *


def run(b, p, Q, Ilo, Ihi, a0):
    s = b // 10
    B = b ** s
    I = set(range(Ilo, Ihi))
    per_h = {}
    elig = 0
    for eta in range(a0, p ** s, p):
        y = Q ** s * eta
        E = lowDigits(b, y * y, s) + lowDigits(b, y ** 3, s)
        if not nodup(E) or 0 in E or set(E) & I:
            continue
        elig += 1
        base = y ** 3 // B ** 2
        C = 3 * Q ** s * eta ** 2
        stack = [(0, 0)]
        while stack:
            i, u = stack.pop()
            if i == s:
                per_h.setdefault(u, []).append(frozenset(E))
                continue
            for z in range(p):
                v = u + p ** i * z
                if (base + C * v) // b ** i % b in I:
                    stack.append((i + 1, v))
    nh = p ** s
    tot = sum(len(v) for v in per_h.values())
    best = max(per_h.items(), key=lambda kv: len(kv[1])) if per_h else (None, [])
    mult = max((max(v.count(F) for F in set(v)) for v in per_h.values()), default=0)
    print(f"b={b} p={p} Q={Q} s={s} I=[{Ilo},{Ihi}) class eta={a0} mod p: eligible low lists {elig}; "
          f"(column, h) incidences {tot}; mean columns per h {tot / nh:.3f}; best h={best[0]} with {len(best[1])} columns, "
          f"{len(set(best[1]))} distinct sets; largest multiplicity of one set at one h: {mult}; "
          f"h with >=1 column: {len(per_h)} of {nh}")


if __name__ == "__main__":
    run(40, 5, 8, 12, 28, 1)
    run(40, 5, 8, 12, 28, 2)
    run(60, 5, 12, 18, 42, 1)
    run(70, 7, 10, 25, 45, 1)
