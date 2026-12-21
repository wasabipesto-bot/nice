#!/usr/bin/env python3
"""Referee B, PR 146: the worst cases found by adversary.py, followed in H (p, q, a, s fixed)."""
import sys, time
from mycount import solve, Stats
CASES = [(2, 792, 127, 26, 50), (10, 277759, 361132028, 18, 33), (10, 10**6 + 17, 1, 6, 6)]
for (b, a, s, p, q) in CASES:
    for ex in [3, 3.5, 4, 4.5, 5, 5.5, 6]:
        H = int(round(10 ** ex)); st = Stats(); t0 = time.time()
        solve(b, [(2, p, 1), (3, q, 1)], a, s, H, st)
        print(f"b={b} a={a} s={s} p={p} q={q} H={H} leaves/H={st.leaves/H:.4f} runs/H={st.runs/H:.4f} "
              f"probes/H={st.probes/H:.4f} evals/H={st.evals/H:.3f} secs={time.time()-t0:.1f}", flush=True)
