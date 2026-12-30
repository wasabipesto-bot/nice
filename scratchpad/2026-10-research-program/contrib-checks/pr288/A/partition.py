# Referee A, PR 288: the dyadic partition of the punctured max-norm square, by direct enumeration.
# Own definitions from the record and from the Lean statements as read; integers only (exact).
import sys

def depth(L):            # 0 at 0, else 1 + floor(log2 L), computed by doubling (not bit_length)
    if L == 0:
        return 0
    d, p = 0, 1
    while p <= L:
        p *= 2
        d += 1
    return d             # smallest d with 2^d > L

def fl2(h):              # floor(log2 h) for h >= 1, by doubling
    j = 0
    while 2 ** (j + 1) <= h:
        j += 1
    return j

def run(L):
    sq = [(u, v) for u in range(-L - 2, L + 3) for v in range(-L - 2, L + 3)]
    H = lambda p: max(abs(p[0]), abs(p[1]))
    freq = [p for p in sq if 0 < H(p) <= L]                      # frequencies L, from mem_frequencies
    punct = [p for p in sq if abs(p[0]) <= L and abs(p[1]) <= L and p != (0, 0)]  # record's set in (2)
    assert sorted(freq) == sorted(punct) and len(freq) == (2 * L + 1) ** 2 - 1
    d = depth(L)
    assert (L == 0 and d == 0) or (2 ** (d - 1) <= L < 2 ** d)
    for p in freq:                                               # position + exactly one band
        j = fl2(H(p))
        assert j < d and 2 ** j <= H(p) < 2 ** (j + 1)
        hits = [k for k in range(d) if 2 ** k <= H(p) < 2 ** (k + 1)]
        assert hits == [j]
    covered = sum(sum(1 for p in freq if 2 ** k <= H(p) < 2 ** (k + 1)) for k in range(d))
    assert covered == len(freq)                                  # cover + disjoint (counts)
    for k in range(d + 3):                                       # piece_full = clipped, any j
        piece = {p for p in freq if 2 ** k <= H(p) < 2 ** (k + 1)}
        clip = {p for p in sq if 2 ** k <= H(p) < 2 ** (k + 1) and H(p) <= L}
        assert piece == clip
        if k >= d:
            assert not piece
    top = {p for p in freq if 2 ** (d - 1) <= H(p)} if d else set()
    # band_sum, band_sum_le
    g = sum(2 ** k for k in range(d))
    assert g == 2 ** d - 1 and g <= 2 * L
    return d, g, len(top), (2 * L - g)

Ls = sorted(set(range(0, 41)) | {63, 64, 65, 127, 128, 129})
for L in Ls:
    d, g, t, room = run(L)
    if L in (0, 1, 2, 3, 4, 5, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 65, 127, 128, 129):
        print(f"L={L:4d} depth={d:2d} sum2^j={g:4d} 2L-sum={room:4d} top-band pairs={t}")
# geometric sum for every L up to 2^20, integers only: 2^depth - 1 <= 2L, equality never; = 2L-1 iff L power of 2
eq = 0
for L in range(0, 2 ** 20 + 1):
    d = L.bit_length()
    g = 2 ** d - 1
    assert g <= 2 * L
    if L > 0:
        assert g <= 2 * L - 1
        assert (g == 2 * L - 1) == (L & (L - 1) == 0)
        eq += (g == 2 * L - 1)
print("enumerated L:", len(Ls), "values (0..40, 63, 64, 65, 127, 128, 129); geometric sum checked for L = 0..2^20;",
      "2^depth-1 = 2L-1 exactly at the", eq, "powers of two; never = 2L except L = 0")
