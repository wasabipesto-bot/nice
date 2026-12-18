# adversarial moduli for the main branch: H prime >= 1334 with 4tqD = w (mod H), |w| small (r = 25, 13, 7, 3 cells)
import sys; sys.path.insert(0,'.')
from digits import factor, admissible
out = {}
for D in sorted({2**a * 3**c for a in range(0, 26) for c in range(0, 16) if 2 <= 2**a*3**c <= 10**6}):
    for mult in (12, 48, 24):
        for w in (1, -1, 2, -2, 3, 4, 9, 10, 24):
            n = mult * D - w
            if n <= 1: continue
            for H in factor(abs(n)):
                if H < 1334 or H % 2 == 0 or H % 3 == 0: continue
                m = 9 * D * H
                if 16_000_000 < m <= 1_000_000_000 and admissible(m):
                    key = (mult, abs(w))
                    out.setdefault(key, []).append((m, D, H))
sel = []
for key in sorted(out):
    L = sorted(out[key])
    picks = [L[0], L[-1]] if len(L) > 1 else L
    for m, D, H in picks:
        sel.append((m, D, H, key))
seen = set()
for m, D, H, key in sel:
    if m in seen: continue
    seen.add(m)
    print(f"adv_t{key[0]}_w{key[1]}_D{D}_H{H} {m}")
