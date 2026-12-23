# slopes.py [C]: the joint parity statistics behind the "bad diagonal" share, as a function of the slope lambda = 3s.
# For a prime q and lambda in 1..q-1: f(lambda) = #{y in [0,q) : y odd and (lambda*y mod q) odd} / q   (w = 0 proxy of the
# (1,1)-member share; the exact share also involves wrap-around carries). Prints the largest |f - 1/4| and, for the
# lambdas with |f - 1/4| > 0.05, the smallest "height" max(|a|,|c|) of a representation lambda = a/c mod q.
import sys
q = int(sys.argv[1])
def height(l):
    best = None
    for c in range(1, 60):
        a = (l * c) % q
        if a > q // 2: a -= q
        h = max(abs(a), c)
        if best is None or h < best: best = h
    return best
dev = []
for l in range(1, q):
    cnt = sum(1 for y in range(1, q, 2) if (l * y % q) % 2 == 1)
    f = cnt / q
    dev.append((abs(f - 0.25), l, f))
dev.sort(reverse=True)
print(f"q={q}: lambdas with |f-1/4| > 0.05: {sum(1 for d in dev if d[0] > 0.05)} of {q-1}; > 0.02: {sum(1 for d in dev if d[0] > 0.02)}")
for d, l, f in dev[:12]:
    print(f"  lambda={l} f={f:.4f} height={height(l)}")
print("  median |f-1/4| =", f"{dev[len(dev)//2][0]:.5f}")
