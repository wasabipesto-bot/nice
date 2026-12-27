# N11 checks (own program). Complete 2-adic sums over odd n, and the conditional law given n mod 2^w.
import cmath, math, sys
def e(x): return cmath.exp(2j*math.pi*x)
part = sys.argv[1]

if part == "complete":
    # S(u,v;K) = sum_{n odd mod 2^K} e((u n^2 + v n^3)/2^K); classify by (v2(u), v2(v)); max |S|/2^(K-1) over odd parts
    for K in range(2, 9):
        M = 2**K; half = M//2
        sq = [n*n % M for n in range(M)]; cu = [n**3 % M for n in range(M)]
        res = {}
        for u in range(M):
            for v in range(M):
                if u % 2 == 0 and v % 2 == 0: continue   # primitive phases only
                s = sum(e((u*sq[n] + v*cu[n]) / M) for n in range(1, M, 2))
                vu = (u & -u).bit_length()-1 if u else K
                vv = (v & -v).bit_length()-1 if v else K
                key = (min(vu, 3), min(vv, 3))
                res[key] = max(res.get(key, 0.0), abs(s)/half)
        print(f"K={K:2d} " + " ".join(f"v2(u),v2(v)={k[0]}{'+' if k[0]==3 else ''},{k[1]}{'+' if k[1]==3 else ''}:{x:.4f}" for k, x in sorted(res.items())))

if part == "witness":
    # mask-by-mask word e(-(n^2 + 2 n^3)/2^F) averaged over odd n: does a mixed witness survive the odd restriction?
    for F in range(3, 21):
        M = 2**F
        s = sum(e(-((n*n + 2*n**3) % M) / M) for n in range(1, M, 2))
        s2 = sum(e(-(n*n % M) / M) for n in range(1, M, 2))
        print(f"F={F:2d} |avg_odd e(-(n^2+2n^3)/2^F)| = {abs(s)/(M//2):.6f}  2^(-F/2)={2**(-F/2):.6f}  |avg_odd e(-n^2/2^F)| = {abs(s2)/(M//2):.2e}")

if part == "cond":
    # given n mod 2^w (n odd), law of (n^2 - n0^2)/2^w mod 2^f and (n^3 - n0^3)/2^w mod 2^f, n = n0 + 2^w t, t uniform
    for w in [3, 5]:
        for f in [1, 2, 3, 6]:
            M = 2**f; worst_sq = 0; worst_cu = 0; worst_mix = 0
            for n0 in range(1, 2**w, 2):
                ts = range(2**(f+2))
                a2 = [((n0 + 2**w*t)**2 - n0*n0)//2**w % M for t in ts]
                a3 = [((n0 + 2**w*t)**3 - n0**3)//2**w % M for t in ts]
                for c in range(1, M, 2):
                    worst_sq = max(worst_sq, abs(sum(e(c*x/M) for x in a2))/len(ts))
                    worst_cu = max(worst_cu, abs(sum(e(c*x/M) for x in a3))/len(ts))
                    # mixed diagonal: square at level f, cube at level f-1 (coefficient 2c' over 2^f)
                    for c3 in range(1, max(2, M//2), 2):
                        worst_mix = max(worst_mix, abs(sum(e((c*x + 2*c3*y)/M) for x, y in zip(a2, a3)))/len(ts))
            print(f"w={w} f={f}: max over n0, odd c |E e(c*sq/2^f)| = {worst_sq:.4f}; cube {worst_cu:.4f}; mixed (f, f-1) {worst_mix:.4f}")
