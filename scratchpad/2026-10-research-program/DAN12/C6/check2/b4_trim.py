"""B4 trimmed: same a as b4_distinct (same seeds) with a good set trimmed like the proof's (drop positions just above
the controlled block and the top digits). lo_off = first good position minus s; top_off = top positions dropped."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import b4_distinct as B
for (b, seed) in [(37, 2), (37, 1), (23, 1), (23, 2), (30, 1), (50, 1), (64, 1), (87, 1), (100, 2)]:
    for (lo_off, top_off) in [(1, 0), (2, 0), (1, 1), (2, 1), (3, 2)]:
        r = B.run(b, 20000, seed, lo_off, top_off)
        print(f"b={b} seed={seed} a={r['a']} lo_off={lo_off} top_off={top_off} g={r['g']} meanD_G={r['meanDG']:.3f}±{r['seDG']:.3f} LB={r['LB']:.3f} indep={r['indep']:.3f} z_LB={r['z']:.1f} z_ind={r['z_ind']:.1f}")
        sys.stdout.flush()
