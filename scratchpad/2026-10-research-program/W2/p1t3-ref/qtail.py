# qtail.py: eventual (quasi-)polynomiality test for T_2(2q), T_3(2q): per residue class of q mod M, fit degree d
# through the LAST d+1 primes of the class (largest q) and test the next d+1 smaller ones; reports for each case the
# number of classes where the tail fit predicts at least one smaller prime correctly. Data: first report's tk outputs.
import re, sys
from fractions import Fraction
T = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r'b=(\d+) ', line)
        if not m: continue
        b = int(m.group(1))
        if b % 2 or b < 10: continue
        q = b // 2
        if any(q % d == 0 for d in range(2, int(q**0.5) + 1)): continue
        T[q] = {int(k): int(v) for k, v in re.findall(r' T(\d+)=(\d+)', line.split('|')[0])}
def lag(xs, ys, x):
    s = Fraction(0)
    for i, (xi, yi) in enumerate(zip(xs, ys)):
        p = Fraction(yi)
        for j, xj in enumerate(xs):
            if j != i: p *= Fraction(x - xj, xi - xj)
        s += p
    return s
for k, ds in ((2, (2, 3, 4)), (3, (3, 4, 5))):
    for d in ds:
        for M in (1, 3, 4, 8, 12, 24):
            tested = hits = 0
            for c in range(M):
                qs = sorted(q for q in T if q % M == c and k in T[q])
                if len(qs) < d + 2: continue
                xs = qs[-(d+1):]; ys = [T[q][k] for q in xs]
                for q in qs[-(2*d+2):-(d+1)]:
                    tested += 1; hits += lag(xs, ys, q) == T[q][k]
            print(f"T_{k}(2q) degree {d} period {M}: tail fits tested on {tested} smaller primes, {hits} correct; max q {max(T)}")
