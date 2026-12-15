# Referee B, PR 50: exact search for nice two-run words n=[a]^u[c]^v in b = 4*3^j+1 (own code).
# Prefilter (proved necessary): b = 1 mod m, so N = digit sum mod m; digits of n^2, n^3 are 0..m once each,
# so n^2 + n^3 = m(m+1)/2 (mod m). n mod m = a*u + c*v (mod m). Every surviving word is checked in full.
import sys
def digits(x, b):
    out = []
    while x:
        x, r = divmod(x, b); out.append(r)
    return out
for arg in sys.argv[1:]:
    j = arg
    b = int(arg[1:]) if arg[0] == 'b' else 4 * 3**int(arg) + 1; m = b - 1
    Ls = [L for L in range(1, b) if 5 * L - 3 <= b <= 5 * L]
    target = (m * (m + 1) // 2) % m
    cand = full = 0; nice = []
    for L in Ls:
        for u in range(1, L):
            vv = L - u
            for a in range(1, m + 1):
                for c in range(0, m + 1):
                    if c == a:
                        continue
                    r = (a * u + c * vv) % m
                    if (r * r + r * r * r) % m != target:
                        continue
                    cand += 1
                    n = a * (b**u - 1) // m * b**vv + c * (b**vv - 1) // m
                    d2 = digits(n * n, b); d3 = digits(n**3, b)
                    if len(d2) + len(d3) != b:
                        continue
                    full += 1
                    if len(set(d2 + d3)) == b:
                        nice.append((a, c, u, vv))
    print(f"j={j} b={b} L in {Ls} prefilter survivors {cand} right length {full} nice {nice}", flush=True)
