#!/usr/bin/env python3
"""Referee B, PR 146: compare my implementation with brute force on random and adversarial parameters."""
import random, sys, time
from mycount import solve, brute, Stats

def one(b, rows, a, s, H, check=True):
    st = Stats(); st.check = check
    got = solve(b, rows, a, s, H, st)
    exp = brute(b, rows, a, s, H)
    return got == exp, got, exp, st

def main():
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    ncase = int(sys.argv[2]) if len(sys.argv) > 2 else 2000
    rng = random.Random(seed)
    nbad = 0; ntot = 0
    cats = Counter_ = {}
    t0 = time.time()
    mr = mrr = 0.0
    for it in range(ncase):
        kind = rng.randrange(8)
        b = rng.choice([2, 3, 4, 5, 6, 7, 8, 10, 12, 16, 17, 32])
        if kind == 0:   # joint square/cube single digits, random
            rows = [(2, rng.randrange(0, 8), 1), (3, rng.randrange(0, 10), 1)]
        elif kind == 1: # interior positions, larger
            rows = [(2, rng.randrange(3, 14), 1), (3, rng.randrange(3, 20), 1)]
        elif kind == 2: # mixed lists up to 5 tests, wider blocks
            rows = [(rng.randrange(1, 4), rng.randrange(0, 10), rng.randrange(1, 3)) for _ in range(rng.randrange(1, 6))]
        elif kind == 3: # positions beyond the length (padded zeros)
            rows = [(2, rng.randrange(20, 40), 1), (3, rng.randrange(25, 60), 1)]
        else:
            rows = [(2, rng.randrange(0, 12), 1), (3, rng.randrange(0, 16), 1)]
        H = rng.choice([1, 2, 3, rng.randrange(1, 50), rng.randrange(1, 600), rng.randrange(1, 4000)])
        a = rng.choice([0, 1, rng.randrange(0, 100), rng.randrange(0, 10**6), rng.randrange(0, 10**12), b ** rng.randrange(1, 12) - rng.randrange(0, 3)])
        sk = rng.randrange(8)
        if sk == 0:
            s = 0
        elif sk == 1:
            s = 1
        elif sk == 2:   # multiple of a power of b
            s = rng.randrange(1, 20) * b ** rng.randrange(1, 10)
        elif sk == 3:   # near a power of b
            s = b ** rng.randrange(1, 12) + rng.choice([-2, -1, 1, 2])
        elif sk == 4:   # s with s^2 or s^3 near multiple of D
            p = rows[0][1]; D = b ** (p + rows[0][2])
            s = max(1, int(round((D * rng.randrange(1, 5)) ** 0.5)) + rng.choice([-1, 0, 1]))
        elif sk == 5:
            s = rng.randrange(1, 10**9)
        else:
            s = rng.randrange(1, 1000)
        ok, got, exp, st = one(b, rows, a, s, H)
        ntot += 1
        mr = max(mr, st.maxrange); mrr = max(mrr, st.maxrowruns)
        if not ok:
            nbad += 1
            print("MISMATCH", dict(b=b, rows=rows, a=a, s=s, H=H), "got", dict(got), "exp", dict(exp), flush=True)
    print(f"seed={seed} cases={ntot} mismatches={nbad} max_floor_range/(2eQ+2)={mr:.3f} max_rowruns/(2eQ+2)={mrr:.3f} secs={time.time()-t0:.1f}", flush=True)

if __name__ == "__main__":
    main()
