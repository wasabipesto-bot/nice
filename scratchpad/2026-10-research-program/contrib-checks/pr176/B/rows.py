# Referee B, PR 176: table rows for CHECK-B.md (file handling only)
import sys, glob, re, math
from math import gcd
out = []
for fn in sorted(glob.glob(sys.argv[1] + '/out_*.txt'), key=lambda f: int(re.findall(r'(\d+)', f)[-1])):
    rows = {}; lab = None
    for line in open(fn):
        if line.startswith('# ') and 'count=' in line:
            m = re.search(r'# (.*) b=(\d+) L=(\d+) count=(\d+)', line); lab = m.group(1); b = int(m.group(2)); L = int(m.group(3)); rows[lab] = (int(m.group(4)), [])
        elif lab and line[0].isdigit():
            f = line.split(); rows[lab][1].append((int(f[1]), float(f[2]), float(f[4]), float(f[7])))
    if 'A_b' not in rows or rows['A_b'][0] < 30: continue
    nu = sum(1 for c in range(1, b) if gcd(c, b) == 1)
    cnt, rs = rows['A_b']
    full = [r for r in rs if r[0] == L][0]
    mx = max(r[1] for r in rs)
    ws = max(r[1] / math.sqrt(r[3] ** 2 + (1 + math.log(nu ** r[0])) / c) for lab2, (c, rr) in rows.items() if c >= 30 for r in rr)
    out.append(f"| {b} | {L} | {cnt} | {cnt**-.5:.5f} | {mx:.4f} | {full[1]:.5f}, {full[2]:.5f} | {ws:.2f} |")
print("\n".join(out))
