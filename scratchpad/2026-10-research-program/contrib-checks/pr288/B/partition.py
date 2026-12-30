"""Referee B, PR 288: the dyadic partition against direct enumeration, written from the definitions
(record: 0 < max(|u|,|v|) <= L; Lean as printed: box K = [-(K-1), K-1]^2, band K = box(2K) minus box K,
frequencies L = box(L+1) filtered by 0 < height, piece S j = S filtered by band(2^j), depth as printed,
clipped K L = band K filtered by height <= L). Mutants at the end of each L. Pure stdlib."""
import sys

LMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 300
assert LMAX <= 400  # size limit


def log2floor(n):  # Nat.log 2 n, by repeated halving (Nat.log 2 0 = 0)
    k = 0
    while n >= 2:
        n //= 2
        k += 1
    return k


def depth(L):
    return 0 if L == 0 else log2floor(L) + 1


def in_box(K, u, v):
    return -(K - 1) <= u <= K - 1 and -(K - 1) <= v <= K - 1


def in_band(K, u, v):
    return in_box(2 * K, u, v) and not in_box(K, u, v)


def in_band_closed(K, u, v):  # mutant: [K, 2K] closed above
    return in_box(2 * K + 1, u, v) and not in_box(K, u, v)


stats = dict(points=0, L=0)
bad = []
mut = {"origin": [], "strict": [], "depth-1": [], "closed": []}
for L in range(LMAX + 1):
    n = depth(L)
    # depth facts: 2^(n-1) <= L < 2^n (L>0); band_sum exact; band_sum_le
    if L > 0:
        assert 2 ** (n - 1) <= L < 2 ** n
    assert sum(2 ** j for j in range(n)) == 2 ** n - 1 <= 2 * L
    E = L + 3  # enumerate a box beyond the cutoff, to test exclusion too
    cnt_freq = 0
    cnt_piece = [0] * (n + 2)
    cnt_clip_diff = 0
    orig_cov = strict_miss = d1_miss = closed_double = 0
    for u in range(-E, E + 1):
        for v in range(-E, E + 1):
            stats["points"] += 1
            rec = 0 < max(abs(u), abs(v)) <= L  # the record's set
            lean = in_box(L + 1, u, v) and max(abs(u), abs(v)) > 0
            if rec != lean:
                bad.append(("set", L, u, v))
            if lean:
                cnt_freq += 1
            band = [in_band(2 ** j, u, v) for j in range(n + 2)]
            hits = [j for j in range(n + 2) if lean and band[j]]
            for j in hits:
                cnt_piece[j] += 1
            if lean and len(hits) != 1:
                bad.append(("cover/disjoint", L, u, v, hits))
            if hits and hits[0] >= n:
                bad.append(("beyond depth", L, u, v, hits))
            # piece_full: piece (frequencies L) j == clipped (2^j) L, every j < n + 2
            for j in range(n + 2):
                if (lean and band[j]) != (band[j] and max(abs(u), abs(v)) <= L):
                    cnt_clip_diff += 1
            # mutants
            if (u, v) == (0, 0) and L >= 0:
                # origin included: it lies in no band j >= 0 -> cover fails
                if not any(band):
                    orig_cov += 1
            if rec and not (max(abs(u), abs(v)) < L):
                strict_miss += 1  # record's frequency lost by 'height < L'
            if lean and L > 0 and not any(band[:max(n - 1, 0)]):
                d1_miss += 1  # lost if depth lacks the '+1'
            if lean and sum(in_band_closed(2 ** j, u, v) for j in range(n)) > 1:
                closed_double += 1
    # exact counts
    if cnt_freq != (2 * L + 1) ** 2 - 1:
        bad.append(("count", L, cnt_freq))
    for j in range(n):
        K = 2 ** j
        top = min(L, 2 * K - 1)
        if cnt_piece[j] != (2 * top + 1) ** 2 - (2 * K - 1) ** 2:
            bad.append(("piece count", L, j, cnt_piece[j]))
        if j < n - 1 and cnt_piece[j] != 12 * K * K - 4 * K:
            bad.append(("full band count", L, j))
    if L > 0 and L == 2 ** (n - 1) and cnt_piece[n - 1] != 8 * L:
        bad.append(("power-of-two top band", L, cnt_piece[n - 1]))
    if cnt_clip_diff:
        bad.append(("piece_full", L, cnt_clip_diff))
    mut["origin"].append(orig_cov)
    mut["strict"].append(strict_miss)
    mut["depth-1"].append(d1_miss)
    mut["closed"].append(closed_double)
    stats["L"] += 1
    if L <= 9 or L in (15, 16, 17, 31, 32, 33, 63, 64, 65, 127, 128, 129, 255, 256, 257) or L == LMAX:
        print(f"L={L} depth={n} #freq={cnt_freq} pieces={cnt_piece[:n]} beyond={cnt_piece[n:]} "
              f"top=[{2**(n-1) if n else '-'},{L}] mutants: origin-uncovered={orig_cov} "
              f"strict-lost={strict_miss} depth-1-lost={d1_miss} closed-double={closed_double}")

print("L checked: 0..%d (%d values), lattice points visited %d" % (LMAX, stats["L"], stats["points"]))
print("failures of the stated partition:", len(bad), bad[:10])
for k, a in mut.items():
    fails = [L for L, x in enumerate(a) if x > 0]
    print(f"mutant {k}: fails at {len(fails)} of {len(a)} L; first {fails[:8]}; holds at {[L for L, x in enumerate(a) if x == 0][:12]}")
print("DONE")
