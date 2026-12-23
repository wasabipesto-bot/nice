#!/usr/bin/env python3
"""Part B (W2/P6-TEMPLATES.md section 7c): general certificates for root classes, with the modular linear algebra in
C (detmod.c).  Certificate criterion: report BX.6 Lemma 3 -- members n_0..n_{k-1} of the class, rows
h(n_i) - h(n_0) (i >= 1) on the labels 1..m; if some m-subsets S_1, ..., S_s of the rows have nonzero integer
determinants whose gcd is m = b - 1, then Lambda_C = Lambda_triv, i.e. P6(b, C).

Members (reproducible without this program): let lo <= n < hi be I_b, n_min the least n >= lo with n = r mod m and
N = (hi - 1 - n_min) // m + 1 the class size.  If N <= 3m the members are all of the class, n_i = n_min + i m,
i = 0..N-1.  Otherwise k = c(m + 10) members, c the first of 1, 2, 4 for which the
certificate is found (members are prefix-consistent, so the certificate records k) n_i = n_min + m * (X_i mod N), where X_i is the big-endian integer of the
concatenation of SHA-256("P6B:b:r:i:j") (ASCII, decimal numbers) for j = 0, 1, ..., J - 1 with 256 J >= bitlen(N) + 128.
Subsets: chosen by detmod select (mod the prime 16777213) in two or more orders; each determinant is computed mod
24-bit primes and reconstructed by CRT with prod(primes) > 2 * (Hadamard bound + 1) -- an exact integer.
Output: CERT b r k s | excl_1 ; excl_2 ; ... | D_1 D_2 ...   (excl_j: the row indices 1..k-1 NOT in S_j; D_j decimal)
        NOCERT b r k reason
At most MAXSUB subsets per class (64 when the class is used whole).
Usage: partb.py BLO BHI OUT [MAXSUB]    (bases in increasing order)"""
import hashlib
import math
import os
import random
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import construct as C  # noqa: E402
from gap import interval  # noqa: E402

DETMOD = os.path.join(HERE, "detmod")
PSEL = 16777213


def primes24(count):
    out = []
    n = (1 << 24) - 1
    while len(out) < count:
        n -= 2
        if all(n % q for q in range(3, int(n ** 0.5) + 1, 2)):
            out.append(n)
    return out


PRIMES = primes24(400)


def members(b, r, mult=1):
    m = b - 1
    lo, hi = interval(b)
    nmin = lo + ((r - lo) % m)
    N = (hi - 1 - nmin) // m + 1
    if N <= 3 * m:
        return [nmin + i * m for i in range(N)], "all"
    k = mult * (m + 10)
    J = (N.bit_length() + 128 + 255) // 256
    out = []
    for i in range(k):
        X = int.from_bytes(b"".join(hashlib.sha256(f"P6B:{b}:{r}:{i}:{j}".encode()).digest() for j in range(J)), "big")
        out.append(nmin + m * (X % N))
    return out, "sha"


def run_c(args, text):
    res = subprocess.run([DETMOD] + args, input=text, capture_output=True, text=True, check=True)
    return res.stdout.split()


def select(rows, order):
    k, m = len(rows), len(rows[0])
    txt = f"{k} {m}\n" + "\n".join(" ".join(map(str, r)) for r in rows) + "\n" + " ".join(map(str, order)) + "\n"
    w = run_c(["select", str(PSEL)], txt)
    nb = int(w[0])
    return [int(x) for x in w[1:1 + nb]]


def det_exact(M):
    m = len(M)
    logb = sum(0.5 * math.log2(max(1, sum(x * x for x in row))) for row in M)
    need = logb + 3
    ps, bits = [], 0.0
    for p in PRIMES:
        ps.append(p)
        bits += math.log2(p)
        if bits > need + 2:
            break
    else:
        raise RuntimeError("not enough primes")
    txt = f"{m} {len(ps)}\n" + " ".join(map(str, ps)) + "\n" + "\n".join(" ".join(map(str, r)) for r in M) + "\n"
    res = list(map(int, run_c(["det"], txt)))
    x, P = 0, 1
    for a, p in zip(res, ps):
        t = ((a - x) * pow(P, -1, p)) % p
        x += P * t
        P *= p
    if x > P // 2:
        x -= P
    return x


def certify(b, r, maxsub, rng):
    for mult in (1, 2, 4):
        res, k, kind = certify_k(b, r, maxsub, rng, mult)
        if res is not None or kind == "all" or kind.startswith("rank"):
            return res, k, kind
    return res, k, kind


def certify_k(b, r, maxsub, rng, mult):
    m = b - 1
    mem, kind = members(b, r, mult)
    for n in mem:
        assert n % m == r % m
    hs = [C.hist(n, b) for n in mem]  # asserts membership in I_b
    rows = []
    for h in hs[1:]:
        v = C.vsub(h, hs[0])
        assert sum(d * x for d, x in v.items()) % m == 0
        rows.append([v.get(d, 0) for d in range(1, m + 1)])
    k1 = len(rows)
    dets, excls, g = [], [], 0
    orders = [list(range(k1))]
    if kind == "all":
        maxsub = max(maxsub, 64)  # small classes: subsets are cheap, gcd needs more of them
    for s in range(maxsub):
        if s >= len(orders):
            o = list(range(k1))
            rng.shuffle(o)
            orders.append(o)
        S = select(rows, orders[s])
        if len(S) < m:
            return None, len(mem), f"rank<{m}"
        D = det_exact([rows[i] for i in sorted(S)])
        assert D != 0
        dets.append(D)
        Sset = set(S)
        excls.append([i + 1 for i in range(k1) if i not in Sset])
        g = math.gcd(g, D)
        if g == m:
            return (excls, dets), len(mem), kind
        assert g % m == 0
    return None, len(mem), f"gcd {g // m}*m after {maxsub}"


def main():
    blo, bhi, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
    maxsub = int(sys.argv[4]) if len(sys.argv) > 4 else 8
    rng = random.Random(20261223)
    t0 = time.time()
    nb = nc = ncert = 0
    bad = []
    with open(out, "w") as f:
        for b in range(blo, bhi + 1):
            if b % 5 == 1 or b % 4 == 3:
                continue
            m, K, A0, roots = C.base_data(b)
            lo, hi = interval(b)
            if lo >= hi:
                continue
            nb += 1
            tb = time.time()
            for r in roots:
                nc += 1
                res, k, kind = certify(b, r, maxsub, rng)
                if res is None:
                    bad.append((b, r))
                    f.write(f"NOCERT {b} {r} {k} {kind}\n")
                else:
                    ncert += 1
                    excls, dets = res
                    f.write(f"CERT {b} {r} {k} {kind} {len(dets)} | " + " ; ".join(" ".join(map(str, e)) for e in excls)
                            + " | " + " ".join(map(str, dets)) + "\n")
            f.write(f"BASE {b} classes {len(roots)} seconds {time.time() - tb:.1f}\n")
            f.flush()
    with open(out + ".summary", "w") as g:
        g.write(f"range {blo}-{bhi} maxsub {maxsub}\nbases {nb} classes {nc} certified {ncert} not_certified {len(bad)}\n")
        g.write("not_certified_list " + " ".join(f"{b}:{r}" for b, r in bad) + "\n")
        g.write(f"wall_s {time.time() - t0:.1f}\n")


if __name__ == "__main__":
    main()
