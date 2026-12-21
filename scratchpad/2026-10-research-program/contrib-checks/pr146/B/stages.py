#!/usr/bin/env python3
"""Referee B, PR 146: per-stage widths. For every splitting stage with N >= Nmin record log R / log N by degree d,
and compare with the guaranteed eta_d = 1/(1 + d k_d) (k = 1, 10, 33). Random parameters plus fixed regimes."""
import sys, random, math
from collections import defaultdict
from mycount import solve, Stats

ETA = {1: 1 / 2, 2: 1 / 21, 3: 1 / 100}

def main():
    seed = int(sys.argv[1]); n = int(sys.argv[2]); Nmin = 1000
    rng = random.Random(seed)
    worst = defaultdict(lambda: (9.0, None))
    cnt = defaultdict(int)
    for it in range(n):
        b = rng.choice([2, 3, 7, 10, 16, 64])
        rows = [(2, rng.randrange(0, 25), 1), (3, rng.randrange(0, 40), 1)]
        a = rng.randrange(0, 10 ** rng.randrange(1, 25)); s = rng.choice([1, rng.randrange(1, 10 ** rng.randrange(1, 15)), b ** rng.randrange(1, 10) + rng.choice([-1, 1])])
        H = rng.randrange(2000, 30000)
        st = Stats(); st.stagelog = []
        solve(b, rows, a, s, H, st)
        for (k, d, N, R, t) in st.stagelog:
            if N >= Nmin:
                cnt[d] += 1
                r = math.log(R) / math.log(N)
                if r < worst[d][0]:
                    worst[d] = (r, dict(b=b, rows=rows, a=a, s=s, H=H, N=N, R=R, t=t))
    for d in sorted(worst):
        print(f"d={d} stages(N>={Nmin})={cnt[d]} min logR/logN={worst[d][0]:.4f} guaranteed eta={ETA[d]:.4f} at {worst[d][1]}")

if __name__ == "__main__":
    main()
