# Tiny analogues of KNice5.MinorArcBound b k (TheoremR.lean), read literally (pure Python):
#   ∃ m, (b-1) | m ∧ 2kb < m ∧ m^-(b-1) Σ_{a ∈ grid, Minor a} |χ(a)| < (b-1)|A| / (4 (kb)^(b-1))
# grid: a ∈ {0..m-1}^(b-1) × {0};  χ(a) = Σ_{n∈A} e(Σ_c a_c N_c(n)/m);  N_c(n) = count of c in digits(n²)++digits(n³)
# A = {n : len(n²)+len(n³) = kb, n²+n³ ≡ k·(b(b−1)/2) mod (b−1)}
# Minor a: ∀ J < b-1, Σ_c ‖a_c/m − J c/(b−1)‖² > 1/16  (‖x‖ = |x − round x|; c ranges over 0..b-1).
# Also checks inversionR: #{n ∈ A : n k-nice} = m^-(b-1) Re Σ_grid e(-k Σ a_c/m) χ(a).
import itertools, cmath, math

def digits(b, x):
    d = []
    while x: d.append(x % b); x //= b
    return d

def dist(x): return abs(x - round(x))

def run(b, k, m):
    w, r, d = k * b, k * (b * (b - 1) // 2), b - 1
    A, n = [], 0
    while True:
        l2, l3 = len(digits(b, n * n)), len(digits(b, n ** 3))
        if l2 + l3 > w and n > 0: break
        if l2 + l3 == w and (n * n + n ** 3 - r) % d == 0: A.append(n)
        n += 1
    if not A: return None
    vecs, nice = {}, 0
    for n in A:
        wd = digits(b, n * n) + digits(b, n ** 3)
        N = tuple(wd.count(c) for c in range(b))
        vecs[N] = vecs.get(N, 0) + 1
        nice += all(x == k for x in N)
    tw = 2 * math.pi / m
    lhs_sum, Fsum, nminor, maxm = 0.0, 0j, 0, 0.0
    for a in itertools.product(range(m), repeat=d):
        chi = sum(mu * cmath.exp(1j * tw * sum(a[c] * N[c] for c in range(d))) for N, mu in vecs.items())
        Fsum += cmath.exp(-1j * tw * k * sum(a)) * chi
        th = [x / m for x in a] + [0.0]
        if all(sum(dist(th[c] - J * c / d) ** 2 for c in range(b)) > 1 / 16 for J in range(d)):
            nminor += 1; lhs_sum += abs(chi); maxm = max(maxm, abs(chi))
    G = m ** d
    return dict(A=len(A), V=len(vecs), nice=nice, inv=(Fsum / G).real, frac=nminor / G,
                lhs=lhs_sum / G, rhs=d * len(A) / (4 * float(w) ** d), maxm=maxm / len(A))

print("b k m |A| #distinct-N #knice inversion minor-frac LHS RHS LHS/RHS max|chi|/|A|(minor)")
for b, ks in [(3, range(1, 9)), (4, range(1, 6)), (5, range(1, 4)), (6, range(1, 3))]:
    for k in ks:
        m0 = (2 * k * b) // (b - 1) * (b - 1) + (b - 1)       # least multiple of b-1 above 2kb
        for m in (m0, m0 + (b - 1)):
            if m ** (b - 1) > 300_000: continue
            res = run(b, k, m)
            if res is None:
                print(b, k, m, "A empty (MinorArcBound false: right side 0)"); continue
            print(b, k, m, res['A'], res['V'], res['nice'], f"{res['inv']:.6f}", f"{res['frac']:.3f}",
                  f"{res['lhs']:.4g}", f"{res['rhs']:.4g}", f"{res['lhs']/res['rhs']:.4g}", f"{res['maxm']:.3f}",
                  flush=True)
            assert abs(res['inv'] - res['nice']) < 1e-6, "inversion identity fails"
