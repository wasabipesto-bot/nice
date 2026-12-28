# Referee B, PR 223: integer checks of the range hypotheses (exact integers only).
import resource

def cap_memory(gb=1.0):
    lim = int(gb * 2**30)
    try:
        soft, hard = resource.getrlimit(resource.RLIMIT_AS)
        resource.setrlimit(resource.RLIMIT_AS, (lim, hard))
        print("memory cap set: RLIMIT_AS soft")
        return
    except Exception as e:
        print("RLIMIT_AS not settable here:", type(e).__name__, "- using an in-process watchdog on peak RSS")
    import threading, os, time, sys as _s
    def watch():
        while True:
            rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
            if _s.platform == "darwin":
                rss_b = rss
            else:
                rss_b = rss * 1024
            if rss_b > lim:
                print("MEMORY BOUND EXCEEDED, exiting", flush=True)
                os._exit(3)
            time.sleep(0.5)
    threading.Thread(target=watch, daemon=True).start()

def d_of(i, m):
    return ((i // 2) - m) // 5

def chain_ok(i, N, l, budget):
    m = i // N
    if not (1 <= l and l < m):
        return False
    k = m - l
    r = i - m
    if not (m <= r and k >= 3 and i <= (k - 3) * 2 * N):
        return False
    return budget(i, m, k)

def short(i, m, k):   # R^2 <= p^15 : (pR)^(2m) p^(2k) <= p^(17m+2k) <= p^(2d)
    return 17 * m + 2 * k <= 2 * d_of(i, m)

def wide(A):
    return lambda i, m, k: (A + 1) * m + k <= d_of(i, m)

def first_from(N, h, budget, lo, hi):
    # smallest i0 in [lo,hi] such that the chain holds for all l in 1..h at every i in [i0,hi]
    good_from = None
    for i in range(hi, lo - 1, -1):
        if all(chain_ok(i, N, l, budget) for l in (1, h)):  # monotone in l: k = m - l, worst at l = h
            good_from = i
        else:
            break
    return good_from

def main():
    cap_memory()
    for name, N, h, budget, cut in (("rate400", 100, 801, short, 160900), ("rate4000", 1000, 1130, wide(9), 2267000)):
        lo, hi = cut - 3 * N, cut + 20 * N
        g = first_from(N, h, budget, lo, hi)
        print(f"{name}: chain (k>=3, i<=2N(k-3), budget) holds for l=1 and l={h} at every i in [{g}, {hi}]; stated cutoff {cut}")
        # every l, a window past the cutoff
        bad = [(i, l) for i in range(cut, cut + 3 * N) for l in range(1, h + 1) if not chain_ok(i, N, l, budget)]
        print(f"  all l in 1..{h}, i in [{cut},{cut+3*N}): failures {len(bad)}")
        # monotonicity: worst l is h; failure just below the cutoff
        print(f"  at i={cut-1}, l={h}: chain holds? {chain_ok(cut-1, N, h, budget)}")
        # the budget alone, for every i with m=i//N >= 1 up to a large bound (it is not the binding condition)
        nb = sum(1 for i in range(N, 4 * 10 ** 6, 7) for k in (0, i // N - 1) if i // N >= 1 and k < i // N and not budget(i, i // N, k))
        print(f"  budget alone fails at {nb} sampled (i,k) with k<m, i<4e6 (step 7)")
    # rateA: hypotheses m = i // (100(A+1)), 1 <= l, 2l+7 <= m ; derived: k>=3, i <= 2N(k-3), wide_budget
    bad = 0; tot = 0
    for A in range(0, 41):
        N = 100 * (A + 1)
        for m in range(9, 700):
            for l in (1, (m - 7) // 2):
                if l < 1 or 2 * l + 7 > m:
                    continue
                for i in (N * m, N * m + 1, N * (m + 1) - 1):
                    tot += 1
                    k = m - l
                    if not (k >= 3 and i <= 2 * N * (k - 3) and wide(A)(i, m, k) and m <= i - m):
                        bad += 1
    print(f"rateA: derived conditions fail in {bad} of {tot} extreme cases (A<=40, m<700)")
    # C4.44 use: h = n+1, n = (A+1)^3+(A+1)(A+2)+A+10; R4 threshold i >= 200(A+1)(h+4) => m0 >= 2h+7 ?
    bad = 0
    for A in range(0, 200):
        n = (A + 1) ** 3 + (A + 1) * (A + 2) + A + 10
        h = n + 1
        i = 200 * (A + 1) * (h + 4)
        m0 = i // (100 * (A + 1))
        if m0 < 2 * h + 7:
            bad += 1
        if A in (7, 9):
            print(f"  C4.44 at A={A}: n={n}, h={h}, i>={i}: m0={m0} >= 2h+7={2*h+7}")
    print(f"C4.44: m0 >= 2h+7 at R4's threshold i = 200(A+1)(h+4) fails for {bad} of 200 values of A")
    # the smallest i at which rateA applies with l = h, per A (m0 >= 2h+7):
    for A in (7, 9, 20):
        n = (A + 1) ** 3 + (A + 1) * (A + 2) + A + 10; h = n + 1
        print(f"  rateA with l = h at A={A} needs i >= {100*(A+1)*(2*h+7)}")
    # wide_error's integer step: (A+1)m + q + 2 <= d, q = ceil(i/20), given 0<m, 100(A+1)m <= i
    bad = 0; tot = 0
    for A in range(0, 31):
        for m in range(1, 301):
            base = 100 * (A + 1) * m
            for i in range(base, base + 300):
                tot += 1
                q = (i + 19) // 20
                if not ((A + 1) * m + q + 2 <= d_of(i, m) and m <= i - m):
                    bad += 1
    print(f"wide_error step (A+1)m+q+2 <= d: failures {bad} of {tot}")
    # word_error internal shape: K = H - d >= m, 4d <= K - m, K + d = H, given d >= 1
    bad = 0
    for i in range(2, 2000):
        for m in range(1, i // 2 + 1):
            H = i // 2; d = (H - m) // 5
            if d < 1:
                continue
            K = H - d; L = i - H
            if not (m <= K <= H <= L and 4 * d <= K - m and K > 0):
                bad += 1
    print("word_error split conditions failures (i<2000):", bad)
    print("constants: 89 <= 5^3:", 89 <= 125, " 22 <= 5^2:", 22 <= 25, " 6Y^2<=6Y on [0,1] gives (1+2Y)^2+(1+2Y)Y <= 1+11Y")
    # O's own depth: d = ceil(p^(2/5)) >= 160900 needs p >= 160900^(5/2)
    import math
    print("O's depth d=ceil(p^(2/5)) reaches 160900 from p >= about", f"{160900**2.5:.3e}", "; 2267000 from", f"{2267000**2.5:.3e}")

if __name__ == "__main__":
    main()
