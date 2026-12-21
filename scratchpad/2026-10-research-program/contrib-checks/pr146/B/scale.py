#!/usr/bin/env python3
"""Referee B, PR 146: measure pieces (leaves, merged runs, probes, polynomial evaluations) against H.
Usage: scale.py <regime> [Hmax_exp]
"""
import sys, time, math, random
from mycount import solve, brute, Stats

def run(b, rows, a, s, H, verify):
    st = Stats()
    t0 = time.time()
    got = solve(b, rows, a, s, H, st)
    dt = time.time() - t0
    ok = None
    if verify:
        ok = (got == brute(b, rows, a, s, H))
    coll = sum(v for k, v in got.items() if len(k) == 2 and k[0] == k[1])
    return st, dt, ok, coll

def line(tag, H, st, dt, ok, coll):
    print(f"{tag} H={H} coll={coll} nodes={st.nodes} leaves={st.leaves} probes={st.probes} runs={st.runs} "
          f"rowruns={st.rowruns} evals={st.evals} runs/H={st.runs/H:.4f} leaves/H={st.leaves/H:.4f} "
          f"work/H={(st.probes+st.nodes+st.evals)/H:.3f} ok={ok} secs={dt:.1f}", flush=True)

def main():
    reg = sys.argv[1]
    hmax = float(sys.argv[2]) if len(sys.argv) > 2 else 6
    exps = [x / 2 for x in range(6, int(2 * hmax) + 1)]
    if reg == "table":   # NOTES §5 table
        for p, q in [(6, 6), (8, 9), (6, 12)]:
            st, dt, ok, coll = run(10, [(2, p, 1), (3, q, 1)], 10**6 + 17, 1, 10000, True)
            line(f"table p={p} q={q}", 10000, st, dt, ok, coll)
        return
    for ex in exps:
        H = int(round(10 ** ex))
        verify = H <= 200000
        if reg == "fixedp":      # a = 1e6+17, s = 1, p = q = 6 fixed, b = 10
            b, rows, a, s = 10, [(2, 6, 1), (3, 6, 1)], 10**6 + 17, 1
        elif reg == "fixedp9":   # p = q = 9
            b, rows, a, s = 10, [(2, 9, 1), (3, 12, 1)], 10**6 + 17, 1
        elif reg == "scaled1":   # interval starting at a = H, positions with D ~ H^2 (square), E ~ H^3 (cube): middle digits
            b = 10; a = H; s = 1
            p = max(0, int(round(2 * ex)) - 1); q = max(0, int(round(3 * ex)) - 1)
            rows = [(2, p, 1), (3, q, 1)]
        elif reg == "scaled15":  # middle-ish: D ~ H^1.5, E ~ H^2
            b = 10; a = H; s = 1
            p = max(0, int(round(1.5 * ex)) - 1); q = max(0, int(round(2 * ex)) - 1)
            rows = [(2, p, 1), (3, q, 1)]
        elif reg == "genprog":   # generic progression, large a and s, interior positions
            b = 10; a = 123456789012345; s = 98765431
            rows = [(2, 20, 1), (3, 30, 1)]
        elif reg == "nicelike":  # base 10, n ~ 10^k, square digit at the middle, cube digit at the middle
            b = 10; a = 31622776; s = 1
            rows = [(2, 7, 1), (3, 11, 1)]
        elif reg == "sqonly":
            b = 10; a = H; s = 1
            p = max(0, int(round(1.5 * ex)) - 1)
            rows = [(2, p, 1)]
        elif reg == "b2sq":     # base 2, square only, D ~ H^1.5, generic large start
            b = 2; a = 3 * 10**15 + 7; s = 1
            rows = [(2, 75, 1)]
        elif reg == "b2sqhard":   # base 2, square bit that changes about every step (2n ~ 2^53)
            b = 2; a = 3 * 10**15 + 7; s = 1
            rows = [(2, 52, 1)]
        elif reg == "b2sqfast":   # base 2, square bit well below the per-step increment
            b = 2; a = 3 * 10**15 + 7; s = 1
            rows = [(2, 45, 1)]
        elif reg == "b2jointhard":
            b = 2; a = 3 * 10**15 + 7; s = 1
            rows = [(2, 50, 1), (3, 102, 1)]
        elif reg == "b2joint":  # base 2, joint, interior
            b = 2; a = 3 * 10**15 + 7; s = 1
            rows = [(2, 75, 1), (3, 120, 1)]
        elif reg == "b2lin":    # base 2, degree-1 block of a progression (factor 1/2 claim)
            b = 2; a = 3 * 10**15 + 7; s = 987654321987
            rows = [(1, 30, 1)]
        else:
            raise SystemExit("unknown regime")
        st, dt, ok, coll = run(b, rows, a, s, H, verify)
        line(f"{reg} rows={rows}", H, st, dt, ok, coll)

if __name__ == "__main__":
    main()
