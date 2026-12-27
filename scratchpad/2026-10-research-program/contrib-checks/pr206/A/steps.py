# Referee A, PR 206: step ratios (A_i/A_{i-1}) / (p_i/p_{i-1}) for the top digits of t^2, t^3, t uniform on [1/2,3/4).
# Own code from the definitions (TRANSFER.md §1). Standard library only. Memory bound inside.
import random, sys, resource
try:
    resource.setrlimit(resource.RLIMIT_AS, (2_000_000_000, 2_000_000_000)); cap = "AS"
except Exception:
    cap = "rss-check"
def rss_ok():
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss  # bytes on macOS
    return r < 2_000_000_000
b = int(sys.argv[1]); dep = int(sys.argv[2]); n = int(sys.argv[3]); seed = int(sys.argv[4]); mode = sys.argv[5]
rng = random.Random(seed)
s = b // 10
P = 40                      # digits of precision of t (fine grid, step b^-P)
Bp = b ** P
E0 = set(rng.sample(range(1, b), 2 * s))
Z = [c not in E0 and c != 0 for c in range(b)]
zst = sum(Z)
p = [1.0]
for i in range(1, dep + 1):
    p.append(p[-1] * (zst - 2*i + 2) * (zst - 2*i + 1) / b**2)
cnt = [0] * (dep + 1)
lo, hi = Bp // 2, 3 * Bp // 4
for it in range(n):
    if mode == "cont":
        X = rng.randrange(lo, hi)
    T2 = X * X; T3 = T2 * X
    # fractional digits of t^2 = T2 / b^(2P), t^3 = T3 / b^(3P)
    a2 = T2 // b ** (2 * P - dep); a3 = T3 // b ** (3 * P - dep)
    d2 = []; d3 = []
    for _ in range(dep):
        d2.append(a2 % b); a2 //= b; d3.append(a3 % b); a3 //= b
    d2.reverse(); d3.reverse()
    seen = set(); ok = True
    for i in range(dep):
        for c in (d2[i], d3[i]):
            if not Z[c] or c in seen:
                ok = False; break
            seen.add(c)
        if not ok: break
        cnt[i + 1] += 1
    if it % 200000 == 0 and not rss_ok():
        print("RSS over bound, abort"); sys.exit(1)
cnt[0] = n
print(f"b={b} s={s} z*={zst} n={n} seed={seed} cap={cap}")
for i in range(1, dep + 1):
    A = cnt[i] / n
    step = (cnt[i] / cnt[i-1]) / (p[i] / p[i-1]) if cnt[i-1] else float('nan')
    se = ((1 - cnt[i]/cnt[i-1]) / max(cnt[i], 1)) ** 0.5 if cnt[i-1] else float('nan')
    print(f"i={i} A_i={A:.6f} p_i={p[i]:.6f} A_i/p_i={A/p[i]:.4f} step={step:.4f} +-{se:.4f}")
