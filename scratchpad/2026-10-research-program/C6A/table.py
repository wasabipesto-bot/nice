# Table for the admissible k below k0 = 27: best proved count G over the family (j with m <= 16384: all 1800 phase
# pairs (alpha, gamma') on the grid of SKETCH.md; larger m: canonical phases only), and the exact D of the best member
# (big integers, k <= 22). Usage: table.py k0 k1
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from union2 import gap_union_fast
from lanebound import jcanon

def digs(x, k):
    st = format(x, 'b'); st = '0' * ((-len(st)) % k) + st
    L_ = len(st) // k
    return [int(st[(L_ - 1 - i) * k:(L_ - i) * k], 2) for i in range(L_)]

k0, k1 = int(sys.argv[1]), int(sys.argv[2])
for k in range(k0, k1 + 1):
    if k % 4 == 0: continue
    t0 = time.time()
    b = 1 << k
    best = None; nmem = 0; canon = None
    jc = jcanon(k)
    for j in valid_js(k):
        try:
            P0 = setup(k, j, a_num=16, c_num=28, den=360)
        except AssertionError:
            continue
        step = int(os.environ.get('GRIDSTEP', '1'))
        grid = [(al, ga) for al in range(0, 60, step) for ga in range(0, 30, step)] + [(16, 28)] if P0['m'] <= 16384 else [(16, 28)]
        for al, ga in grid:
            P = setup(k, j, a_num=al, c_num=ga, den=360)
            try:
                G = gap_union_fast(P)['G']
            except AssertionError:
                from union import gap_union
                G = gap_union(P)['G']
            nmem += 1
            if best is None or G > best[0]:
                best = (G, j, al, ga)
            if j == jc and (al, ga) == (16, 28):
                canon = G
    if best is None:
        print(f"k={k}: no member (no j with s >= 2)", flush=True); continue
    G, j, al, ga = best
    line = (f"k={k}: members searched {nmem}; best G/b = {G/b:.5f} (j={j}, alpha={al}, gamma'={ga}); "
            f"canonical G/b = {'-' if canon is None else f'{canon/b:.5f}'}")
    if k <= 22:
        P = setup(k, j, a_num=al, c_num=ga, den=360)
        n = make_n(P)
        n2 = n * n; n3 = n2 * n
        l2 = len(digs(n2, k)); l3 = len(digs(n3, k))
        D = len(set(digs(n2, k)) | set(digs(n3, k)))
        line += f"; best member: n in I_b {l2 + l3 == b}, exact D/b = {D/b:.5f}"
    print(line + f"  [{time.time()-t0:.0f}s]", flush=True)
