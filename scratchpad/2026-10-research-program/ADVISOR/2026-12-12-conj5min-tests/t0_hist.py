"""t0_hist.py b L  -> histogram of digit-count vectors N(n) of (n^2, n^3) over all roots with L digits,
split by total length w = l(n^2)+l(n^3) and residue t = n^2+n^3 mod (b-1). Writes hist_b{b}_L{L}.txt:
lines 'w t count v0 v1 ... v_{b-1}'. Exact enumeration, stdlib only."""
import sys, collections
b, L = int(sys.argv[1]), int(sys.argv[2])
C = 6 if b <= 6 else 5
B = b ** C
R = 1 << 9  # packing radix (counts < 512)
tab = []
for x in range(B):
    p = 0
    for _ in range(C):
        x, d = divmod(x, b)
        p += R ** d
    tab.append(p)

def packed(N):
    s = 0; chunks = 0; r = 0
    while N:
        N, r = divmod(N, B)
        s += tab[r]; chunks += 1
    return s, chunks, (chunks - 1) * C + ndig(r)

def ndig(N):
    l = 0
    while N:
        N //= b; l += 1
    return l

H = collections.defaultdict(collections.Counter)
lo, hi = b ** (L - 1), b ** L
for n in range(lo, hi):
    n2 = n * n; n3 = n2 * n
    p2, c2, l2 = packed(n2); p3, c3, l3 = packed(n3)
    pad = (c2 * C - l2) + (c3 * C - l3)
    key = p2 + p3 - pad
    H[(l2 + l3, (n2 + n3) % (b - 1))][key] += 1
with open(f"hist_b{b}_L{L}.txt", "w") as f:
    for (w, t), cnt in sorted(H.items()):
        for key, c in cnt.items():
            v = [(key >> (9 * d)) & (R - 1) for d in range(b)]
            assert sum(v) == w
            f.write(f"{w} {t} {c} " + " ".join(map(str, v)) + "\n")
print("done", b, L, sum(sum(c.values()) for c in H.values()))
