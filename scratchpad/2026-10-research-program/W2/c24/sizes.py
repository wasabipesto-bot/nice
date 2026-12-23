"""C24 size check (exact integers).

For every admissible b in [6, B_MAX] (b % 5 != 1, b % 4 != 3), L = (b + 3) // 5:
 1. I_b = {n : len(n^2) + len(n^3) = b} is the integer interval [ceil(b^x1), ceil(b^x2)) with
    (x1, x2) = (L-1, L-2/3), (L-2/3, L-1/2), (L-1/2, L-1/3), (L-1/3, L) for b = 5L-3, 5L-2, 5L-1, 5L
    (checked at both ends, using that len(n^2) + len(n^3) is nondecreasing in n);
 2. the digit-sum class n^2 (n + 1) = b(b-1)/2 (mod b-1) contains r0 = 0 (b even) or (b-3)/2 (b = 1 mod 4);
 3. |I_b| >= b^(L-1) and |A_b| >= b^(L-2), A_b counted exactly by residues; first b from which both hold for good.
Run: nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I sizes.py'
"""

B_MAX = 400


def ln(b, m, pw):
    """number of base-b digits of m >= 1, pw = list of powers of b"""
    j = 0
    while pw[j] <= m:
        j += 1
    return j


def iroot6_ceil(a):
    """smallest n with n^6 >= a"""
    lo, hi = 0, 1
    while hi ** 6 < a:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** 6 >= a:
            hi = mid
        else:
            lo = mid + 1
    return lo


def main():
    fails = []
    last_bad_I = last_bad_A = None
    for b in range(6, B_MAX + 1):
        if b % 5 == 1 or b % 4 == 3:
            continue
        L = (b + 3) // 5
        sixths = {5 * L - 3: (6 * L - 6, 6 * L - 4), 5 * L - 2: (6 * L - 4, 6 * L - 3),
                  5 * L - 1: (6 * L - 3, 6 * L - 2), 5 * L: (6 * L - 2, 6 * L)}[b]
        lo, hi = iroot6_ceil(b ** sixths[0]), iroot6_ceil(b ** sixths[1])
        pw = [b ** j for j in range(3 * L + 3)]
        s = lambda n: ln(b, n * n, pw) + ln(b, n ** 3, pw)
        ok = s(lo) == b and s(hi - 1) == b and s(lo - 1) < b and s(hi) > b
        M = b - 1
        target = (b * (b - 1) // 2) % M
        r0 = 0 if b % 2 == 0 else (b - 3) // 2
        ok2 = (r0 * r0 * (r0 + 1) - target) % M == 0
        R = [r for r in range(M) if (r * r * (r + 1) - target) % M == 0]
        cntI = hi - lo
        cntA = sum((hi - 1 - r) // M - (lo - 1 - r) // M for r in R)
        if not (ok and ok2):
            fails.append(b)
        if cntI < b ** (L - 1):
            last_bad_I = b
        if cntA < b ** (L - 2):
            last_bad_A = b
        if b in (8, 32, 64, 128, 256) or b % 50 == 0:
            print(f"b={b} L={L} |I_b|/b^(L-1)={cntI / b ** (L - 1):.4f} |A_b|*(b-1)/|I_b|={cntA * M / cntI:.4f} "
                  f"#class={len(R)} interval_ok={ok} witness_ok={ok2}")
    print("failures of 1 or 2:", fails)
    print("last admissible b <= B_MAX with |I_b| < b^(L-1):", last_bad_I)
    print("last admissible b <= B_MAX with |A_b| < b^(L-2):", last_bad_A)


main()
