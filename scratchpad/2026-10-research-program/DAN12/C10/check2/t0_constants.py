# Independent re-evaluation of the §9 conditions (B2), (B3) and of the §7 bookkeeping, in exact/log arithmetic.
# Falsifier: (B2) or (B3) failing at some k >= 36369 (4 !| k), or holding at 36367/36365 (threshold misreported),
# or the §7 bookkeeping (p<=477, s<=702, Q_{b^3}<=b^238, V_{b^3}<=b^701) failing at k=720.
from math import log, log2, ceil, floor, pi, sqrt
import sys

D, K1 = 705, 238
LN2 = log(2)

def B2(k):
    G = 2 * k * LN2 + 4
    return 776 * log(G) / (k * LN2) <= 1 / 3

def B3_margin(k):
    # everything multiplied by sqrt(b), in log2 where needed; b = 2^k astronomically large
    G = 2 * k * LN2 + 4
    lg = log2(G)
    # main: sqrt(2b/(pi(b+1)))*(1-16D^2/(b-4D)) ; for k>=720 the corrections are < 2^-700
    main = sqrt(2 / pi)  # minus negligible 2^-(k-?) terms
    # E_small*sqrt(b) = 174 G^28 b^{-3/2}
    l_small = log2(174) + 28 * lg - 1.5 * k
    # E_big*sqrt(b) = 32 G^2358 * max(2pi b^-3, 2 rho^Nrho) * b^{1/2}
    L_low = (2 ** 0)  # placeholder
    # N_rho >= ((2b-7)/5 - 2D)/239 - 1 : log2 of N_rho ~ k+log2(2/5/239)
    lN = k + log2(2 / 5 / 239)  # N_rho ~ 2^lN  (k>=720 so exact enough)
    l_rho = 1 + (2 ** lN) * log2(0.96) if lN < 1000 else -float('inf')
    l_eta = max(log2(2 * pi) - 3 * k, l_rho)
    l_big = 5 + 2358 * lg + l_eta + 0.5 * k
    rhs = 0.79
    tot = main - 2 ** min(l_small, 50) - 2 ** min(l_big, 50)
    return tot - rhs, l_small, l_big

def bookkeeping(k):
    # exact integer comparisons in log2 with integer exponents
    ok = True
    # Q_{b^3} = 2^240 b^237 <= b^238  <=> 240 <= k
    ok &= 240 <= k
    # V_{b^3} = 2^719 b^700 <= b^701 <=> 719 <= k
    ok &= 719 <= k
    Q2 = 2 * (2 ** 240 * 2 ** (237 * k)) ** 2  # 2Q^2
    p = ceil_log(Q2, k)
    V = 2 ** 719 * 2 ** (700 * k)
    s = ceil_log(2 * V + 1, k)
    return ok, p, s

def ceil_log(x, k):
    # smallest p with b^p >= x, b=2^k, exact
    p = (x.bit_length() - 1) // k
    while (1 << (k * p)) < x:
        p += 1
    while p > 0 and (1 << (k * (p - 1))) >= x:
        p -= 1
    return p

if __name__ == '__main__':
    print('bookkeeping at k=720:', bookkeeping(720), ' k=721:', bookkeeping(721))
    first = None
    fails_after = []
    for k in range(720, 2_000_001):
        if k % 4 == 0:
            continue
        b2 = B2(k)
        m, ls, lb = B3_margin(k)
        good = b2 and m >= 0
        if good and first is None:
            first = k
        if first is not None and not good:
            fails_after.append(k)
    print('first k (4!|k, k>=720) with B2&B3:', first)
    print('failures after first:', fails_after[:10], len(fails_after))
    for k in [36361, 36362, 36363, 36365, 36366, 36367, 36369, 36370, 36371]:
        G = 2 * k * LN2 + 4
        print(k, 'k%4=', k % 4, 'kappa=%.7f' % (776 * log(G) / (k * LN2)), 'B2', B2(k), 'B3 margin %.4f log2Esmall*sqrtb %.0f log2Ebig*sqrtb %.0f' % B3_margin(k))
    # B3 alone: first k where it holds
    fb3 = next(k for k in range(720, 10 ** 6) if k % 4 and B3_margin(k)[0] >= 0)
    print('first k with B3 alone:', fb3)
    # monotonicity of the E_big*sqrt(b) term with eta=2pi b^-3: d/dk log2 = 2358*2/(G ln... ) - 2.5
    for k in [720, 1000, 1300, 1360, 1362, 1400]:
        G = 2 * k * LN2 + 4
        print('k', k, 'd/dk ln(G^2358 b^-5/2) =', 2358 * 2 * LN2 / G - 2.5 * LN2)
