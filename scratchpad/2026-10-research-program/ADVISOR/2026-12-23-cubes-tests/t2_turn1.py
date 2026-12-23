# t2: the outside model's turn-1 prediction (section 7), reimplemented in the standard library, plus identity (5).
# Lambda = (1/|I|) sum_z |sum_{n in I, H(n)=z} V(n)|, V = e((-a2 A(n+r) - a3 A(n+u) + a4 A(n+r+u))/b^low),
# A(m) = floor(m^3/b^mu) mod b^low, H(m) = floor(m^3/b^(mu+low)) mod b^high, mu = L-1, r = 1, u = b^mu, high = 2L-mu-low.
# Prediction: below 0.15 at b=7, L=6 for the four triples; > 0.3 repeatable would count against the idea; at fixed b,
# growing L should show decay comparable to the conditional random benchmark (sqrt(pi)/2 * sum sqrt(counts)/|I|).
import sys, cmath, math, random
def run(b, L, low, triples):
    mu = L - 1; r = 1; u = b**mu
    high = 2*L - mu - low
    lm, hm = b**low, b**high
    ns = range(b**(L-1), b**L - u - r)
    N = len(ns)
    def A(m): return (m*m*m // b**mu) % lm
    def H(m): return (m*m*m // b**(mu+low)) % hm
    z = [H(n) for n in ns]; x2 = [A(n+r) for n in ns]; x3 = [A(n+u) for n in ns]; x4 = [A(n+r+u) for n in ns]
    counts = [0]*hm
    for zz in z: counts[zz] += 1
    bench = math.sqrt(math.pi)/2*sum(math.sqrt(c) for c in counts)/N
    w = [cmath.exp(2j*math.pi*k/lm) for k in range(lm)]
    out = []
    for (a2, a3, a4) in triples:
        if (-a2-a3+a4) % lm == 0: continue
        sums = [0j]*hm
        for i in range(N):
            sums[z[i]] += w[(-a2*x2[i]-a3*x3[i]+a4*x4[i]) % lm]
        lam = sum(abs(s) for s in sums)/N
        l2 = math.sqrt(hm*sum(abs(s)**2 for s in sums))/N
        out.append(((a2, a3, a4), round(lam, 4), round(l2, 4)))
    print(f"b={b} L={L} low={low} high={high} |I|={N} benchmark={bench:.4f} results={out}", flush=True)
# identity (5): phase on the diagonal H1=i-e,H2=i,H3=j-e,H4=j equals -iY(n)+jY(n+u)+eZ(n) (exact integers, Q=1)
rng = random.Random(3); bad = 0
for _ in range(3000):
    n, r, u, i, j, e = [rng.randint(-60, 60) for _ in range(6)]
    X = lambda m: m**3
    lhs = (i-e)*X(n) - i*X(n+r) - (j-e)*X(n+u) + j*X(n+r+u)
    Y = lambda m: (m+r)**3 - m**3
    rhs = -i*Y(n) + j*Y(n+u) + e*((n+u)**3 - n**3)
    bad += lhs != rhs
print("identity (5) failures:", bad)
rng = random.Random(11)
fixed = [(1,2,4),(1,4,2),(2,5,11),(5,11,19)]
which = sys.argv[1]
if which == 'a':
    run(7, 6, 4, fixed + [tuple(rng.randrange(1, 7**4) for _ in range(3)) for _ in range(6)])
elif which == 'b':
    for L in (5, 6, 7):
        run(5, L, 4, fixed + [tuple(rng.randrange(1, 5**4) for _ in range(3)) for _ in range(4)])
elif which == 'c':
    run(5, 8, 4, fixed + [tuple(rng.randrange(1, 5**4) for _ in range(3)) for _ in range(2)])
elif which == 'd':
    run(11, 5, 4, fixed + [tuple(rng.randrange(1, 11**4) for _ in range(3)) for _ in range(2)])
