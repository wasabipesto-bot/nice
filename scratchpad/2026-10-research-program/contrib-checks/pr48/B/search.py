# Referee B, PR 48: exact search for nice two-run numbers in base b = 3^e + 1.
# n = [a]^u [c]^v, a != 0, a != c, u, v >= 1. Mode "all": every total length u+v in [2, L+1];
# mode "L": u + v = L = ceil(b/5) only. Both orientations = every split (u >= v and u < v).
# Filter chain (each a proved necessary condition, written out in CHECK-B.md):
#   (i) n^2 and n^3 together have exactly b digits;
#   (ii) digit sum: n^2 + n^3 == m(m+1)/2 == 0 (mod m);
#   (iii) the low K digits of n^2 and of n^3 are 2K distinct values;
#   then the full digit check.
import sys

def digits(N, b):
    out = []
    while N:
        N, r = divmod(N, b)
        out.append(r)
    return out

def ndig(N, b):
    k = 0
    while N:
        N //= b
        k += 1
    return k

def run(e, mode, K=12):
    m = 3 ** e; b = m + 1; L = -(-b // 5)
    lengths = range(2, L + 2) if mode == "all" else [L]
    found = []; cnt = [0, 0, 0, 0]
    for ell in lengths:
        bl = b ** ell
        # digit-count prefilter on the smallest/largest n of this length
        lo, hi = b ** (ell - 1), bl - 1
        if ndig(hi * hi, b) + ndig(hi ** 3, b) < b or ndig(lo * lo, b) + ndig(lo ** 3, b) > b:
            continue
        for u in range(1, ell):
            v = ell - u
            Ru = (b ** u - 1) // m; Rv = (b ** v - 1) // m; bv = b ** v
            bK = b ** min(K, v)
            for a in range(1, b):
                hi_part = a * Ru * bv
                for c in range(0, b):
                    if c == a:
                        continue
                    cnt[0] += 1
                    n = hi_part + c * Rv
                    n2 = n * n; n3 = n2 * n
                    if ndig(n2, b) + ndig(n3, b) != b:
                        continue
                    cnt[1] += 1
                    if (n2 + n3) % m:
                        continue
                    cnt[2] += 1
                    d2 = digits(n2 % b ** K, b) + [0] * K
                    d3 = digits(n3 % b ** K, b) + [0] * K
                    if len(set(d2[:K] + d3[:K])) < 2 * K:
                        continue
                    cnt[3] += 1
                    D = digits(n2, b) + digits(n3, b)
                    if len(D) == b and len(set(D)) == b:
                        found.append((a, u, c, v, n))
    return found, cnt

if __name__ == "__main__":
    for arg in sys.argv[1:]:
        e, mode = arg.split(":")
        e = int(e)
        K = min(12, max(1, (-(-(3 ** e + 1) // 5)) // 2))
        f, cnt = run(e, mode, K)
        print(f"e={e} b={3**e+1} mode={mode} K={K} words={cnt[0]} digitcount_ok={cnt[1]} digitsum_ok={cnt[2]} lowK_ok={cnt[3]} nice={f}", flush=True)
