# resid.py (W2/P1T): from mtree outputs for b = 2q, sum the residual classes R_i of Theorem C
# (i odd >= 3: v_2 class m >= (i-1)/2, incl. "m=i+"; i even >= 6: m = i/2 - 1) and print N, S, the ratio
# S/((b-2i)N) and the margin b(1 - ratio); also the same for the whole even class and the units.
import sys, re
from collections import defaultdict
for fn in sys.argv[1:]:
    R = defaultdict(lambda: [0, 0]); E = defaultdict(lambda: [0, 0]); Un = defaultdict(lambda: [0, 0]); B = None
    for line in open(fn):
        m = re.match(r'b=(\d+) i=(\d+) class (unit|e2 m=(\d+)\+?)\s+N=(\d+) S=(\d+)', line)
        if not m: continue
        b, i = int(m.group(1)), int(m.group(2)); B = b
        N, S = int(m.group(5)), int(m.group(6))
        if m.group(3) == 'unit': Un[i][0] += N; Un[i][1] += S; continue
        mm = int(m.group(4))
        E[i][0] += N; E[i][1] += S
        res = (i % 2 == 1 and i >= 3 and 2 * mm >= i - 1) or (i % 2 == 0 and i >= 6 and mm == i // 2 - 1)
        if res: R[i][0] += N; R[i][1] += S
    for i in sorted(E):
        out = f"b={B} i={i}"
        for name, D in (("units", Un), ("even", E), ("residual", R)):
            N, S = D[i]
            if N and 2 * i < B:
                ratio = S / ((B - 2 * i) * N)
                out += f" | {name} N={N} ratio={ratio:.5f} margin={B*(1-ratio):.3f}" + (" EXCESS" if S > (B - 2*i) * N else "")
        print(out)
