"""X2 exact check of the two-ended digit structure.

Claim (low view): n = y + b^s * e + b^(p+1)*rest, y < b^s, e < b^k, k = p+1-s, k <= s. Then for r = 2, 3
    n^r mod b^(p+1) = ( y^r mod b^(p+1) + b^s * ( r*e*(y^(r-1) mod b^k) mod b^k ) ) mod b^(p+1)
so output digits s..p of n^r are digits of (A_r(y) + t_r) mod b^k with t_r = r*e*c_r(y) mod b^k, where
A_r(y) = floor((y^r mod b^(p+1)) / b^s): every two-ended digit in the band is a function of y and ONE residue t_r.
Also checks that t_3 = lambda(y) * t_2 mod b^k when 2*y is a unit mod b^k (lambda = 3*y^2/(2*y) = 3y/2),
and that e -> u*e mod b^k (u a unit) maps residue classes mod b^i onto residue classes mod b^i (trie automorphism).
Exhaustive over every n in the nice range for each base, every s, every k <= s with s+k <= L.
"""
import sys
from math import gcd


def nice_range(b):
    def ln(v):
        c = 0
        while v:
            v //= b; c += 1
        return c
    # n^5 ~ b^b; scan around
    lo = int(round(b ** ((b - 3) / 5.0)))
    while ln(lo * lo) + ln(lo ** 3) >= b:
        lo //= 2
    while ln(lo * lo) + ln(lo ** 3) < b:
        lo += 1
    hi = lo
    step = max(1, lo // 1000)
    while ln((hi + step) ** 2) + ln((hi + step) ** 3) <= b:
        hi += step
    while ln((hi + 1) ** 2) + ln((hi + 1) ** 3) <= b:
        hi += 1
    if ln(lo * lo) + ln(lo ** 3) != b:
        return None
    return lo, hi


def main(bases):
    for b in bases:
        r = nice_range(b)
        if r is None:
            print(f"b={b}: no range"); continue
        lo, hi = r
        L = 0; v = hi
        while v:
            v //= b; L += 1
        checks = 0; bad = 0; lam_checks = 0; lam_bad = 0
        for n in range(lo, hi + 1):
            for s in range(1, L):
                for k in range(1, s + 1):
                    if s + k > L:
                        break
                    p = s + k - 1
                    M = b ** (p + 1); Bs = b ** s; Bk = b ** k
                    y = n % Bs; e = (n // Bs) % Bk
                    for rr in (2, 3):
                        c = pow(y, rr - 1, Bk)
                        t = (rr * e * c) % Bk
                        lhs = pow(n, rr, M)
                        rhs = (pow(y, rr, M) + Bs * t) % M
                        checks += 1
                        if lhs != rhs:
                            bad += 1
                    if gcd(2 * y, b) == 1:
                        t2 = (2 * e * y) % Bk; t3 = (3 * e * y * y) % Bk
                        lam = (3 * y * y * pow(2 * y, -1, Bk)) % Bk
                        lam_checks += 1
                        if (lam * t2) % Bk != t3:
                            lam_bad += 1
        # trie automorphism: for a unit u, e mod b^i determines u*e mod b^i
        auto_bad = 0
        for k in (1, 2):
            Bk = b ** k
            for u in range(1, Bk):
                if gcd(u, b) != 1:
                    continue
                for i in range(1, k + 1):
                    Bi = b ** i
                    seen = {}
                    for e in range(Bk):
                        key = e % Bi; val = (u * e % Bk) % Bi
                        if seen.setdefault(key, val) != val:
                            auto_bad += 1
        print(f"b={b} range=[{lo},{hi}] L={L} n={hi-lo+1}: formula checks {checks} mismatches {bad}; "
              f"t3=lambda*t2 checks {lam_checks} mismatches {lam_bad}; trie-automorphism violations {auto_bad}")
        sys.stdout.flush()


if __name__ == "__main__":
    main([int(a) for a in sys.argv[1:]] or [10, 11, 12, 13, 14, 15])
