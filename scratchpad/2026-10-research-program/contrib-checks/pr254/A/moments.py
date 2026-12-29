# Referee A, PR 254: the factorial-moment (Markov) bounds quoted in NOTES §6, own code, exact integers.
# P[X >= h] <= E[(X)_t]/(h)_t = (n)_t (k)_t / ((N)_t (h)_t) for X hypergeometric(N, n, k).
from math import perm, log10
p, Q = 10**6, 10
t, N, n = p // 1000, 8 * p, 802 * p // 1000
for r, h in ((64, 56 * p // 1000), (950, 768 * p // 1000)):
    k = r * N // 1000
    num = perm(n, t) * perm(k, t); den = perm(h, t) * perm(N, t)
    ok = num * 200**t < den * 199**t
    lg = lambda x: (x.bit_length() - 1000) * 0.30102999566398120 + log10(x >> (x.bit_length() - 1000))
    print(f"r={r} h={h}: log10 moment ratio = {lg(num) - lg(den):.4f}, log10 (199/200)^t = {t*log10(199/200):.4f}, below: {ok}")
print("2Q(199/200)^t < 0.14:", 2 * Q * 199**t * 100 < 14 * 200**t)
