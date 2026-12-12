"""debug: where do cube first differences (offset 0 moved by P) fail to be multiples of 7?"""
import sys, os, itertools, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reductionB_engine import limiting_map
b = 8; p = 7; d = 7; P = 49; q = 8; m = 6
random.seed(1)
def greedy_B3(k):
    S = [0]
    while len(S) < k:
        c = S[-1] + 1
        while True:
            T = S + [c]; sm = [sum(x) for x in itertools.combinations_with_replacement(T, 3)]
            if len(set(sm)) == len(sm): break
            c += 1
        S.append(c)
    return S
g = greedy_B3(q); X0 = 4 * g[-1] + 4 + random.randrange(0, 50)
while True:
    offs = [X0 + 4 * gj for gj in g]
    sums = sorted(sum(c) for r in (1, 2, 3) for c in itertools.combinations_with_replacement(offs, r))
    if min(y - x for x, y in zip(sums, sums[1:])) >= 4: break
    X0 += 1
xs = [(X0 + 4 * gj) * P for gj in g]; Vm = 3 * (X0 + 4 * g[-1]) + 20; V = Vm * P
C = [100 * p + 3 * i + 1 for i in range(m)]
D = [[-100 * p + (i * i + 5 * j * i + j) % 13 for j in range(q)] for i in range(m)]
Hc, HL, T = 3, 49 * 1000, 30
B = b ** V; R = (B - 1) * (1 + B ** m) // d
def root(xv):
    Cv = sum(C[i] * B ** i for i in range(m)) + sum(b ** xv[j] * sum(D[i][j] * B ** i for i in range(m)) for j in range(q))
    return R + Cv + (Hc + HL * b ** T) * B ** (m + 1)
j0 = int(sys.argv[1]) if len(sys.argv) > 1 else 0
x2 = list(xs); x2[j0] += P
sA = format(root(xs) ** 3, 'o')[::-1]; sB = format(root(x2) ** 3, 'o')[::-1]
engA = limiting_map(b, d, m, C, D, Hc, HL, xs, V, log=lambda s: None, keep_gaps=True)
engB = limiting_map(b, d, m, C, D, Hc, HL, x2, V, log=lambda s: None, keep_gaps=True)
gA, gB = engA[3]['gaps'], engB[3]['gaps']
print(len(gA), len(gB))
def counts(s, lo, hi):
    c = [0] * b
    for ch in s[lo:hi]: c[int(ch)] += 1
    return c
info = engA[3]['info']
for (ua, la, cla, Fa), (ub, lb, clb, Fb) in zip(gA, gB):
    ca = counts(sA, la, ua); cb = counts(sB, lb, ub)
    df = [y - x for x, y in zip(ca, cb)]
    dl = (ub - lb) - (ua - la)
    if cla[0] == 'o':
        oc, ln = info[cla[1]]; pred = [c * dl // ln for c in oc]
    else:
        pred = [0] * b; pred[p if cla[1] < 0 else 0] = dl
    if df != pred:
        print(f"gap A[{la},{ua}] band {la // V} off {la % V}..{ua % V} cls {cla} vs {clb} dlen {dl}: measured {df} pred {pred}")
# inspect band 0 gap at offset 130144
for (ua, la, cla, Fa), (ub, lb, clb, Fb) in zip(gA, gB):
    if la == 130144:
        a = sA[la:ua]; bb = sB[lb:ub]
        diffs = [i for i in range(len(a)) if a[i] != bb[i]]
        print("first/last differing offsets from gap bottom:", diffs[:5], diffs[-5:], len(diffs))
        i0 = diffs[0]
        print("A:", a[max(0, i0 - 20):i0 + 80][::-1])
        print("B:", bb[max(0, i0 - 20):i0 + 80][::-1])
        # which sites (all forms of n^3 incl. S^3) lie in this gap? list 3-sums of offsets in units P
        xsP = [x // P for x in xs]; x2P = [x // P for x in x2]
        for r in (1, 2, 3):
            for c in itertools.combinations_with_replacement(range(q), r):
                sa = sum(xsP[k] for k in c); sb = sum(x2P[k] for k in c)
                if la // P <= sa <= ua // P or lb // P <= sb <= ub // P:
                    print("  form", c, "A at", sa * P - la, "B at", sb * P - lb, "(relative to gap bottom)")
