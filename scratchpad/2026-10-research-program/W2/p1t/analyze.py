# analyze.py (W2/P1T): reads tk outputs (lines "b=.. T1=.. T2=.. ..."), and mtree outputs (class lines), and reports
# for Conjecture T: every level i with 2i < b, T_i > 0: any T_{i+1} > (b-2i) T_i (exact integers), the maximum ratio
# and the minimum margin b(1 - ratio) per level, with the base where attained. For mtree files: any class excess > 0.
import sys, re
from fractions import Fraction
worst = {}
viol = []
nb = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        if line.startswith('b=') and ' T1=' in line:
            b = int(line.split()[0][2:])
            T = {int(m.group(1)): int(m.group(2)) for m in re.finditer(r' T(\d+)=(\d+)', line)}
            for i in sorted(T):
                if i + 1 not in T or 2 * i >= b or T[i] == 0: continue
                nb[i] = nb.get(i, 0) + 1
                if T[i + 1] > (b - 2 * i) * T[i]: viol.append((fn, b, i))
                ratio = Fraction(T[i + 1], (b - 2 * i) * T[i]); margin = b * (1 - ratio)
                w = worst.setdefault(i, [None, None])
                if w[0] is None or ratio > w[0][0]: w[0] = (ratio, b)
                if w[1] is None or margin < w[1][0]: w[1] = (margin, b)
        m = re.match(r'b=(\d+) i=(\d+) class (.*?) N=(\d+) S=(\d+) .*?excess=(-?\d+)', line)
        if m and int(m.group(6)) > 0: viol.append((fn, line.strip()))
for i in sorted(worst):
    (r, br), (mg, bm) = worst[i]
    print(f"i={i}: {nb[i]} bases; max ratio {float(r):.6f} at b={br}; min margin b(1-ratio) {float(mg):.4f} at b={bm}")
print("violations:", viol if viol else "none")
