"""PUSH24/III: density of the low-end prescription tree.

T_k = {r mod b^k : the 2k digits digit_i(r^2), digit_i(r^3), i<k, are pairwise distinct}.  P_k = #T_k / b^k is the
proportion of roots n (any n, n mod b^k uniform) whose low k square and cube digits are 2k distinct letters.
Estimated for all k <= kmax at once by sequential importance sampling (choose a uniform admissible child at each
step; weight = prod(#admissible/b); unbiased for P_k), exact by enumeration for small k.
Compared with the uniform model prod_{i<2k}(1 - i/b) and with D4.10's worst-case floor prod_{1<=j<k}(1-(10j+5)/b)
(that floor is for the subtree r = -1 mod b, which has weight 1/b; we print the unconditional P_k).
Also prints min and mean number of admissible children at each depth among the sampled paths.
Run: nice -n 19 timeout 300 python3 -I tree_rate.py b kmax M seed [exact_k]
"""
import sys, random, math


def main():
    b, kmax, M, seed = map(int, sys.argv[1:5])
    exact_k = int(sys.argv[5]) if len(sys.argv) > 5 else 0
    rng = random.Random(seed)
    logw_sum = [0.0] * (kmax + 1)  # we average weights, so store sums of w (can underflow: use log-sum-exp)
    lw = [[] for _ in range(kmax + 1)]
    mins = [10 ** 9] * kmax; sums = [0] * kmax
    for _ in range(M):
        r = 0; used = set(); logw = 0.0
        for k in range(kmax):
            bk = b ** k
            good = []
            for d in range(b):
                x = r + d * bk
                u = (x * x // bk) % b
                if u in used: continue
                w = (x * x * x // bk) % b
                if w in used or w == u: continue
                good.append((x, u, w))
            g = len(good)
            mins[k] = min(mins[k], g); sums[k] += g
            if g == 0:
                logw = -math.inf
                for kk in range(k + 1, kmax + 1): lw[kk].append(-math.inf)
                break
            logw += math.log(g / b)
            lw[k + 1].append(logw)
            x, u, w = rng.choice(good)
            used.add(u); used.add(w); r = x
    print("b=%d kmax=%d M=%d seed=%d" % (b, kmax, M, seed))
    print(" k  ln P_k(SIS)   ln model    ln D4.10floor/b   ln P_k/b   model/b    meanchild  minchild  b-4k(model mean)  b-10k-5")
    for k in range(1, kmax + 1):
        arr = [v for v in lw[k] if v > -math.inf]
        if arr:
            mx = max(arr)
            est = mx + math.log(sum(math.exp(v - mx) for v in arr) / len(lw[k]))
        else:
            est = -math.inf
        model = sum(math.log(1 - i / b) for i in range(2 * k))
        fl = -math.log(b) + sum(math.log(max(1e-300, 1 - (10 * j + 5) / b)) for j in range(1, k))
        print("%3d  %10.4f  %10.4f  %12.4f   %9.5f  %9.5f  %9.2f  %6d  %9d  %9d" % (
            k, est, model, fl, est / b, model / b, sums[k - 1] / M, mins[k - 1], b - 4 * (k - 1) - 2, b - 10 * (k - 1) - 5))
    if exact_k:
        # exact count of T_k by enumeration
        level = [(0, frozenset())]
        for k in range(exact_k):
            bk = b ** k; nxt = []
            for r, used in level:
                for d in range(b):
                    x = r + d * bk
                    u = (x * x // bk) % b
                    if u in used: continue
                    w = (x * x * x // bk) % b
                    if w in used or w == u: continue
                    nxt.append((x, used | {u, w}))
            level = nxt
            print("exact k=%d: #T_k=%d  ln P_k=%.4f" % (k + 1, len(level), math.log(len(level)) - (k + 1) * math.log(b)))


main()
