# N7: does the top-digit pair of (n^2, n^3) at position r+k decorrelate from the low r-digit word?
# For n uniform in [0, b^(r+k+1)): max over low words w of |P(digit_{r+k}(n^2) even | w) - P(even overall)|.
# Exact integer counting. Small bases only.
import sys
def run(b, r, k):
    D = r + k
    N = b ** (D + 1)
    br = b ** r; bD = b ** D
    cnt = {}; tot = {}
    ev_all = 0
    for n in range(N):
        n2 = n * n; n3 = n2 * n
        w = (n2 % br, n3 % br)
        e = ((n2 // bD) % b) % 2 == 0
        tot[w] = tot.get(w, 0) + 1
        if e: cnt[w] = cnt.get(w, 0) + 1; ev_all += 1
    p0 = ev_all / N
    dev = max(abs(cnt.get(w, 0) / t - p0) for w, t in tot.items())
    return p0, dev
for b, r, ks in [(10, 1, [0, 1, 2, 3]), (14, 1, [0, 1, 2]), (16, 1, [0, 1, 2]), (12, 1, [0,1,2])]:
    for k in ks:
        p0, dev = run(b, r, k)
        print(f"b={b} r={r} k={k} P(even)={p0:.5f} max_w |P(even|w)-P(even)|={dev:.5f}")
