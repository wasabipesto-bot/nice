# Reading B: Lemmas W and Q against true J, K and against sampled cube-digit windows. Run on eventeo.
# usage: rb_w.py LIBDIR bmin bmax [extra_M ...]
import sys, math, random
sys.path.insert(0, sys.argv[1])
from rb_lib import *

random.seed(7)


def rows(M, p):
    """(label, sigma, D) for every applicable row of Lemma W (D <= sqrt(M)/8)."""
    lim = math.sqrt(M) / 8
    out = [("D=1", M, 1)]
    for D in range(2, int(lim) + 1):
        if M % D:
            continue
        if D % 2:
            out.append(("odd D=%d" % D, M // D, D))
        elif (M // D) % 2 == 0:
            if p % 2:
                out.append(("even D=%d M/D even" % D, M // D, D))
        else:
            out.append(("even D=%d M/D odd" % D, 2 * M // D, D))
    if M % 4 == 2 and p % 2 == 0 and 2 <= lim:
        out.append(("union{1,2}", M // 2, 2))
    return out


def qbound(M):
    best = None
    for s, e in factor(M).items():
        if s >= 13 and e >= 2:
            v = Fr(4 * M, s)
            best = v if best is None else min(best, v)
    return best


def true_J(c, m, L):
    b = m + 1
    n = L - 1
    sq = low_digits_pos(c * c, m * m, b, n)
    cu = low_digits_neg(c ** 3, m ** 3, b, n)
    seen = set()
    for v in range(1, n + 1):
        for d in (sq[v - 1], cu[v - 1]):
            if d in seen:
                return v - 1
            seen.add(d)
    return n


def true_K(a, m, L):
    b = m + 1
    n = L + 2
    sq = high_digits(a * a, m * m, b, n)
    cu = high_digits(a ** 3, m ** 3, b, n)
    z2 = next(i for i, d in enumerate(sq) if d)
    z3 = next(i for i, d in enumerate(cu) if d)
    K = 7
    for u in range(8, L):
        ds = sq[z2:u - 3] + cu[z3:u - 4]  # digits number z+1 .. u-3 (1-indexed) = indices z .. u-4
        if len(set(ds)) != len(ds):
            break
        K = u
    return K, z3


worst = {}
nb = nd = 0
def run_base(b, full=True):
    global nb, nd
    m = b - 1
    M = m // 4
    L = -(-b // 5)
    fam = [(x, t, p) for (x, r, t, p) in family(m) if abs(t) == 1]
    qb = qbound(M)
    nb += 1
    for (x, t, p) in fam:
        rs = rows(M, p)
        bW = min(Fr(sig, 2) + math.sqrt(M) + 4 * D + 1 for (_, sig, D) in rs)
        bJ = bW if qb is None else min(bW, qb)
        # sampled windows: three stretches of 3M positions
        lw = 0
        for off in ([0, -3 * M] + [random.randrange(-10 ** 9, 10 ** 9)]):
            seq = [Dk(x, m, k) for k in range(off, off + 3 * M)]
            lw = max(lw, longest_distinct_window(seq))
        assert lw <= bJ, ("window", b, x, lw, float(bJ))
        r = lw / float(bJ)
        if full:
            J = true_J(x, m, L)
            K, z3 = true_K(x, m, L)
            assert z3 <= 2
            assert J <= bJ and K <= bJ + 6, ("JK", b, x, J, K, float(bJ))
            r = max(r, J / float(bJ), K / float(bJ + 6))
        key = "Q" if (qb is not None and qb < bW) else min(rs, key=lambda R: Fr(R[1], 2) + 4 * R[2])[0].split()[0]
        if r > worst.get(key, (0,))[0]:
            worst[key] = (r, b, x, lw, float(bJ))
        nd += 1


bmin, bmax = int(sys.argv[2]), int(sys.argv[3])
for b in range(bmin, bmax + 1):
    if (b - 1) % 4 == 0 and (b - 1) // 4 >= 400:
        run_base(b)
for Ms in sys.argv[4:]:
    run_base(4 * int(Ms) + 1, full=False)
print("bases", nb, "digits", nd, "all bounds hold")
for k, v in sorted(worst.items()):
    print("tightest", k, "ratio %.4f b=%d x=%d window=%d bound=%.2f" % v)
