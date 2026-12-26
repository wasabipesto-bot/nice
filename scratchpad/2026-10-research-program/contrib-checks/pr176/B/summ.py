# Referee B, PR 176: summary of qavg outputs (file handling only).
import sys, glob, math, re
for fn in sorted(glob.glob(sys.argv[1] + '/out_*.txt'), key=lambda f: int(re.findall(r'(\d+)', f)[-1])):
    lab = None; rows = {}
    for line in open(fn):
        if line.startswith('# b='): hdr = line.strip()
        elif line.startswith('# ') and 'count=' in line:
            m = re.search(r'# (.*) b=(\d+) L=(\d+) count=(\d+)', line); lab = m.group(1); b = int(m.group(2)); L = int(m.group(3)); cnt = int(m.group(4)); rows[lab] = (cnt, [])
        elif lab and line[0].isdigit():
            f = line.split(); rows[lab][1].append((int(f[0]), int(f[1]), float(f[2]), f[3], float(f[4]), float(f[5]), float(f[6])))
    if not rows: continue
    for lab, (cnt, rs) in rows.items():
        if cnt < 30: continue
        half = [r for r in rs if 2 * r[1] >= L]
        full = [r for r in rs if r[1] == L][0]
        top = max(half, key=lambda r: r[2])
        # endpoints: masks containing position 0 and L-1
        ends = [r for r in half if (r[0] & 1) and (r[0] >> (L - 1) & 1)]
        te = max(ends, key=lambda r: r[2]) if ends else None
        print(f"b={b:2d} L={L} {lab:16s} N={cnt:8d} N^-1/2={cnt**-.5:.4f} | |S|>=L/2: max={top[2]:.4f} S={top[0]:b} c={top[3]} rms={top[4]:.4f} | full: max={full[2]:.4f} rms={full[4]:.4f} const={full[5]:.4f} c1={full[6]:.4f}" + (f" | ends max={te[2]:.4f}" if te else ""))

# normalised resonance score: max over unit vectors on a mask against sqrt(model^2 + (1 + ln #vectors)/count),
# model = product of |mean_d e(c_j d^2/b)| at the argmax (per-digit Gauss-sum model)
print("\n# worst normalised score per (b, label) over all masks, and over masks with |S| >= L/2")
for fn in sorted(glob.glob(sys.argv[1] + '/out_*.txt'), key=lambda f: int(re.findall(r'(\d+)', f)[-1])):
    lab = None; rows = {}
    for line in open(fn):
        if line.startswith('# ') and 'count=' in line:
            m = re.search(r'# (.*) b=(\d+) L=(\d+) count=(\d+)', line); lab = m.group(1); b = int(m.group(2)); L = int(m.group(3)); cnt = int(m.group(4)); rows[lab] = (cnt, [])
        elif lab and line[0].isdigit():
            f = line.split(); rows[lab][1].append((int(f[0]), int(f[1]), float(f[2]), f[3], float(f[4]), float(f[5]), float(f[6]), float(f[7])))
    import math as _m
    from math import gcd
    nu = sum(1 for c in range(1, b) if gcd(c, b) == 1) if rows else 0
    for lab, (cnt, rs) in rows.items():
        if cnt < 30: continue
        def score(r):
            nvec = nu ** r[1]
            return r[2] / _m.sqrt(r[7] ** 2 + (1 + _m.log(nvec)) / cnt)
        w = max(rs, key=score); wh = max([r for r in rs if 2 * r[1] >= L], key=score)
        print(f"b={b:2d} {lab:16s} worst={score(w):.2f} (S={w[0]:b} max={w[2]:.4f} model={w[7]:.4f})  |S|>=L/2: {score(wh):.2f} (S={wh[0]:b} max={wh[2]:.4f})")
