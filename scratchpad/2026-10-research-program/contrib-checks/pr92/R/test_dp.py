"""Compare rowdp against subset enumeration on small random instances."""
import sys, random, subprocess, itertools
random.seed(7)
ROWDP = sys.argv[1]
J = 7
fails = 0
for trial in range(300):
    xs = [random.randint(0, 50) for _ in range(J)]
    jmin = random.randint(1, J + 1)
    d = random.randint(1, 8); e = random.randint(1, 15)
    out = subprocess.run([ROWDP], input="%d\n%s\n%d %d %d\n" % (J, " ".join(map(str, xs)), jmin, d, e),
                         capture_output=True, text=True).stdout.split()
    pos = [j for j in range(-J, J + 1) if jmin <= abs(j) <= J]
    best = 0
    for n in range(1, len(pos) + 1):
        for sub in itertools.combinations(pos, n):
            if any(b - a_ < d for a_, b in zip(sub, sub[1:])):
                continue
            if any(sub[k + 2] - sub[k] < e for k in range(len(sub) - 2)):
                continue
            # all triples (not only consecutive) checked explicitly:
            if any(z - p < e for p, q, z in itertools.combinations(sub, 3)):
                continue
            best = max(best, sum(xs[abs(j) - 1] for j in sub))
    if int(out[0]) != best:
        fails += 1
        print("FAIL", xs, jmin, d, e, out, best)
print("trials 300 fails", fails)
