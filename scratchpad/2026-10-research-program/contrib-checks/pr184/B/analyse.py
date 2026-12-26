#!/usr/bin/env python3
# Referee B, PR 184: summary of out_*.csv (standard library only)
import sys, glob, math, collections
rows = []
for fn in sorted(glob.glob('out_*.csv')):
    for line in open(fn):
        p = line.strip().split(',')
        if len(p) < 12: continue
        rows.append(p)
def F(x): return float(x)
print("rows", len(rows))
groups = collections.defaultdict(list)
for p in rows: groups[(int(p[0]), int(p[1]), int(p[2]))].append(p)
for key in sorted(groups):
    g = groups[key]; mode, N, b = key
    S = [F(p[8]) for p in g]; v = [abs(F(p[3])) for p in g]; r = [abs(F(p[4])) for p in g]
    line = f"mode {mode} N {N} b {b} n {len(g)}  max S/N/(2) {max(F(p[9]) for p in g):.4g}"
    if mode in (4, 5, 6, 2):
        line += f"  max S/N/(4) {max(F(p[10]) for p in g if F(p[10])>=0):.4g}"
    if mode == 3:
        line += f"  max S/N/(3) {max(F(p[11]) for p in g):.4g}"
        line += f"  MUTANT drop 1/sqrt(N|r|): max S/sqrt(|r|N) {max(s/math.sqrt(rr*N) for s,rr in zip(S,r)):.4g}"
    if mode == 2:
        line += f"  MUTANT drop N^-1/3: max S/sqrt((|v|+|r|)N) {max(s/math.sqrt((vv+rr)*N) for s,vv,rr in zip(S,v,r)):.4g}"
        line += f"  max S/(N^(2/3)|v|^(-1/3)) {max(s/(N**(2/3)*vv**(-1/3)) for s,vv in zip(S,v)):.4g}"
    if mode in (4, 5):
        res0 = [F(p[13]) for p in g]; res1 = [F(p[14]) for p in g]; res2 = [F(p[15]) for p in g]
        d6 = [F(p[17]) for p in g]; cnt = [int(p[12]) for p in g]
        line += f"\n    transformation residual/sqrt(bN/v): max {max(res0):.4g}"
        line += f"  MUTANT no jt: max {max(res1):.4g} (#>1: {sum(x>1 for x in res1)})"
        line += f"  MUTANT conj c0: max {max(res2):.4g} (#>1: {sum(x>1 for x in res2)})  interior terms {sum(cnt)}"
        line += f"  max dual/(v L^(1/14)) {max(d6):.4g}"
        for gam in (2/7, 1/7, 0.0, -1/7):
            line += f"\n    exponent mutant gamma={gam:.4f}: max S/(N^(4/7)|v|^gamma) {max(s/(N**(4/7)*vv**gam) for s,vv in zip(S,v)):.4g}"
        line += f"  max S/sqrt(N) {max(s/math.sqrt(N) for s in S):.4g}  max S/N^0.45 {max(s/N**0.45 for s in S):.4g}"
    print(line)
# fit: mode 4, full interval rows (P = ceil(N/b), Q = N): log S = c + alpha log N + beta log v (least squares on bin maxima)
for b in sorted(set(k[2] for k in groups if k[0] == 4)):
    pts = []
    for (mode, N, bb), g in groups.items():
        if mode != 4 or bb != b: continue
        bins = collections.defaultdict(float)
        for p in g:
            vv = abs(F(p[3])); s = F(p[8])
            if s <= 0: continue
            k = int(6 * math.log(vv) / math.log(N))  # sixths of the log-range
            bins[k] = max(bins[k], s)
        for k, s in bins.items():
            pts.append((math.log(N), (k + 0.5) / 6 * math.log(N), math.log(s)))
    if len(pts) < 4: continue
    # normal equations for y = c + a x1 + b x2
    n = len(pts); sx = [0]*3; M = [[0]*3 for _ in range(3)]; rhs = [0]*3
    for x1, x2, y in pts:
        xv = (1, x1, x2)
        for i in range(3):
            rhs[i] += xv[i]*y
            for j in range(3): M[i][j] += xv[i]*xv[j]
    # solve 3x3
    import copy
    A = copy.deepcopy(M); B = rhs[:]
    for i in range(3):
        piv = max(range(i, 3), key=lambda r: abs(A[r][i])); A[i], A[piv] = A[piv], A[i]; B[i], B[piv] = B[piv], B[i]
        for r2 in range(3):
            if r2 != i:
                f = A[r2][i]/A[i][i]
                for c in range(3): A[r2][c] -= f*A[i][c]
                B[r2] -= f*B[i]
    sol = [B[i]/A[i][i] for i in range(3)]
    print(f"fit b={b} on {n} bin maxima: log max|S| = {sol[0]:.3f} + {sol[1]:.3f} log N + {sol[2]:.3f} log v   (bound (4): 4/7=0.571, 2/7=0.286)")
