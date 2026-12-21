#!/usr/bin/env python3
"""Referee B, PR 146: random search for parameters where the method saves least (largest runs/H and leaves/H),
positions chosen in the fast-changing regime (digit moves by >= ~1 unit per step), plus exactness against brute force.
Usage: adversary.py seed ncases H b"""
import sys, random, time
from mycount import solve, brute, Stats

def main():
    seed, n, H, b = (int(x) for x in sys.argv[1:5])
    rng = random.Random(seed)
    worst = []
    bad = 0
    t0 = time.time()
    for _ in range(n):
        a = rng.randrange(1, b ** rng.randrange(4, 30))
        s = rng.choice([1, rng.randrange(1, b ** rng.randrange(1, 12)), b ** rng.randrange(1, 12) + rng.choice([-1, 1])])
        nmax = a + s * H
        # fast-changing positions: below log_b of the per-step increment of n^2 (2 s n) and of n^3 (3 s n^2)
        inc2, inc3 = 2 * s * nmax, 3 * s * nmax * nmax
        L2 = len(str_b(inc2, b)); L3 = len(str_b(inc3, b))
        p = max(0, L2 - 1 - rng.randrange(0, 4)); q = max(0, L3 - 1 - rng.randrange(0, 4))
        rows = [(2, p, 1), (3, q, 1)]
        st = Stats()
        got = solve(b, rows, a, s, H, st)
        if got != brute(b, rows, a, s, H):
            bad += 1
            print("MISMATCH", dict(b=b, rows=rows, a=a, s=s, H=H), flush=True)
        worst.append((st.runs / H, st.leaves / H, dict(a=a, s=s, p=p, q=q)))
    worst.sort(key=lambda x: -x[0])
    import statistics
    rs = [w[0] for w in worst]
    print(f"b={b} H={H} cases={n} mismatches={bad} runs/H: max={rs[0]:.4f} median={statistics.median(rs):.4f} "
          f"min={rs[-1]:.4f} secs={time.time()-t0:.1f}")
    for w in worst[:3]:
        print("  worst runs/H=%.4f leaves/H=%.4f %s" % w)

def str_b(x, b):
    out = []
    while x:
        out.append(x % b); x //= b
    return out

if __name__ == "__main__":
    main()
