"""debug: compare engine gaps of the cube with actual digits of a real base-8 root (same setup as validate8)."""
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
eng = limiting_map(b, d, m, C, D, Hc, HL, xs, V, log=print, keep_gaps=True)
B = b ** V; R = (B - 1) * (1 + B ** m) // d
Cv = sum(C[i] * B ** i for i in range(m)) + sum(b ** xs[j] * sum(D[i][j] * B ** i for i in range(m)) for j in range(q))
n = R + Cv + (Hc + HL * b ** T) * B ** (m + 1)
s3 = format(n ** 3, 'o')[::-1]
info = eng[3]['info']
shown = 0
for (vu, vl, cls, F) in eng[3]['gaps']:
    lo, hi = vl + 60, vu - 60
    if hi - lo < 2 * P: continue
    lo2 = lo + ((-lo) % 1); seg = s3[lo:lo + ((hi - lo) // P) * P]
    cnt = [0] * b
    for ch in seg: cnt[int(ch)] += 1
    k = len(seg) // P
    if cls[0] == 'o':
        oc, ln = info[cls[1]]; pred = [c * len(seg) // ln for c in oc]
    elif cls[0] == 's':
        pred = [0] * b; pred[p if cls[1] < 0 else 0] = len(seg)
    else:
        pred = None
    if pred != cnt and shown < 12:
        shown += 1
        print(f"gap [{vl},{vu}] band {vl // V} off {vl % V}..{vu % V} cls {cls} F={F} measured {cnt} pred {pred}")
print("done")
print("F=0 cube gaps:")
for (vu, vl, cls, F) in eng[3]['gaps']:
    if cls[0] != 'z': continue
    seg = s3[vl + 60: vu - 60]
    cnt = [0] * b
    for ch in seg: cnt[int(ch)] += 1
    print(f" [{vl},{vu}] band {vl // V} off {vl % V}..{vu % V} len {vu - vl} measured {cnt}")
