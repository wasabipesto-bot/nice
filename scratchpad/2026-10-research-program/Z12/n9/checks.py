# N9 checks. Own program; reads nothing outside this folder. Exact integers where it decides; floats for sizes.
import cmath, math, random, sys
from fractions import Fraction

def e(x): return cmath.exp(2j*math.pi*x)

part = sys.argv[1]

if part == "gauss":
    # C1a: |sum_{x mod 2^F} e(-x^2/2^F)| = 2^((F+1)/2) for F >= 2 (and 0 for F = 1).
    for F in range(1, 21):
        M = 2**F
        # exact: count x^2 mod M classes, then sum
        cnt = {}
        for x in range(M):
            r = x*x % M; cnt[r] = cnt.get(r, 0) + 1
        s = sum(c*e(-Fraction(r, M)) for r, c in cnt.items())
        print(f"F={F:2d} |G|={abs(s):.6f} 2^((F+1)/2)={2**((F+1)/2):.6f}")
    # C1b: toy of Prop N9.1's actual side: band = interval cap {n : n^2+n^3 = b(b-1)/2 mod b-1}, average of e(-n^2/2^F)
    for b, G in [(10, 2), (14, 2), (22, 3)]:
        F = G + 2
        lo, hi = b**3, b**3 + 200000
        R = b*(b-1)//2 % (b-1)
        ns = [n for n in range(lo, hi) if (n*n + n**3 - R) % (b-1) == 0]
        avg = sum(e(-Fraction(n*n % 2**F, 2**F)) for n in ns)/len(ns)
        print(f"b={b} G={G} F={F}: |avg e(-n^2/2^F)| = {abs(avg):.6f}, predicted 2^(-(F-1)/2) = {2**(-(F-1)/2):.6f}, #n={len(ns)}")
    # C1c: toy of the projection side: middle character e(-y*l^G/4) on y < V, spectrum = u/q, q <= H, gcd(q,b)=1.
    for b, G, M, H in [(10, 2, 6, 15), (14, 2, 5, 13), (22, 3, 4, 9)]:
        l = b//2; V = b**M; x = Fraction(l**G % 4, 4)
        Th = sorted({Fraction(u, q) for q in range(1, H+1) if math.gcd(q, b) == 1 for u in range(q)})
        worst = 0.0
        for th in Th:
            z = x + th
            # (1/V) sum_{y<V} e(-z y), closed form
            zf = float(z % 1)
            val = abs(math.sin(math.pi*V*zf)/math.sin(math.pi*zf))/V
            worst = max(worst, val)
        bound = 2*H/V
        print(f"b={b} G={G} V=b^{M} H={H}: |Theta|={len(Th)} max_theta |F^(theta)| = {worst:.3e} <= 2H/V = {bound:.3e}: {worst <= bound}")

if part == "bias":
    # C2: consumer-class test: core-bottom parity mask (-1)^d at position G of n^2, arbitrary masks on T (low positions of n^2
    # just below G), common chi = 1 elsewhere. Model side is ~0 (frequency 1/2 on the core is not in the coprime spectrum).
    # Actual side = max over bounded masks on T of |E_n (-1)^{d_G(n^2)} prod_T f_t| = sum over values v_T of |E[(-1)^{d_G} 1[d_T=v_T]]|.
    # n uniform mod b^G (Lemma N8.1: n mod b^G fixes d_G(n^2) mod 2; d_t(n^2), t<G, also depend on n mod b^G only).
    for b, Gmax in [(6, 6), (10, 5), (14, 4), (22, 4)]:
        for G in range(1, Gmax+1):
            M = b**G
            if M > 300000: break
            out = []
            for t in range(0, min(G, 3)+1):
                T = list(range(G-t, G))
                acc = {}
                for n in range(M):
                    sq = n*n
                    sgn = 1 - 2*((sq//M) & 1)
                    key = tuple((sq//b**i) % b for i in T)
                    acc[key] = acc.get(key, 0) + sgn
                val = sum(abs(v) for v in acc.values())/M
                out.append(f"|T|={t}: {val:.5f}")
            print(f"b={b} G={G}: " + "  ".join(out) + f"   b^(-G/2)={b**(-G/2):.5f}")

if part == "spread":
    # C3: full-word coefficient at a 2-adic frequency c/2^f with a common phased mask chi(d)=e(beta d) at every position
    # except t adversarial positions (atom set to 1). Atom at position i: |(1/b) sum_{d<b} e((beta - c b^i/2^f) d)|.
    # Positions 0..P-1 (P = word length in the toy). Report max over c (exhaustive odd c when 2^f <= 2^14, else a sample),
    # max over beta on a grid of 64b points plus beta=0, of log_b of the coefficient, with the t smallest atoms raised to 1.
    def atom(b, z):
        z = z % 1.0
        if min(z, 1-z) < 1e-15: return 1.0
        return abs(math.sin(math.pi*b*z)/(b*math.sin(math.pi*z)))
    random.seed(1)
    for b in [10, 14, 22, 202]:
        for f, P in [(10, 10), (24, 14)]:
            cs = range(1, 2**f, 2) if f <= 10 else [random.randrange(1, 2**f, 2) for _ in range(150)]
            betas = [k/64 for k in range(64)]
            for t in [0, 2]:
                worst = -1e9; arg = None
                for c in cs:
                    xs = [Fraction(c*b**i % 2**f, 2**f) for i in range(P)]
                    xf = [float(x) for x in xs]
                    # beta candidates: grid + the x_i themselves (an atom equals 1 there)
                    for beta in betas + xf:
                        a = sorted(atom(b, beta - x) for x in xf)
                        a = a[t:]  # adversary lifts the t smallest atoms to 1
                        lg = sum(math.log(max(v, 1e-300)) for v in a)/math.log(b)
                        if lg > worst: worst, arg = lg, (c, round(beta, 4))
                print(f"b={b} f={f} P={P} t={t}: max log_b|coef| = {worst:.2f} (positions counted {P-t}) at c,beta={arg}")
