# Closeness of the best factors (opt2 dumps) to the relation-(R) twist e(a d/(b-1)), per free position:
# |mean_d f_j(d) conj(e(a d/(b-1)))| (1 = exactly the twist up to a constant phase). usage: twistfit.py dump a k-flat-positions...
import sys, cmath, math
fn, a = sys.argv[1], int(sys.argv[2]); flat = set(int(x) for x in sys.argv[3:])
f = open(fn); b, L, L2, L3, M = map(int, f.readline().split())
g = [[0j]*b for _ in range(b)]
for line in f:
    j, d, re, im = line.split(); g[int(j)][int(d)] = complex(float(re), float(im))
out = []
for j in range(b):
    if j in flat: continue
    m = sum(g[j][d]*cmath.exp(-2j*math.pi*a*d/(b-1)) for d in range(b))/b
    out.append((j, abs(m)))
print(fn, "a=%d" % a, " ".join("%d:%.3f" % t for t in out))
