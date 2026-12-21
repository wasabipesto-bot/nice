"""PR 138 referee A: my own witness finder for the finite predicate `Lumen.Mixed.Good i j`.

Written from the definitions in the package (Lumen/Wall.lean `digit`, Lumen/Pairs.lean `cu`,
Lumen/SevenCheck.lean `hit`), not from the contributed generate.py. It searches only cube-cube repeats
cu(l*k) = cu(l*(k+g)) with g = m/H, H a divisor of m, k in the residue class mod H that makes the raw
difference a fixed small jump (2H | X(2k+g-l) + lA, 2X = mA + 2d^3), and checks every hit exactly with
the label definition. Lean re-checks every certificate by `decide +kernel`, so this search has no logical
weight; it fails loudly if a digit has no certificate.

Usage: python3 -I myledger.py OUT.lean   (writes the Lean file, prints counts to stdout)
"""
import random
from math import gcd
import sys
from collections import Counter


def label(m, X, k):
    # Lumen.Wall.digit m X k = ((m+1)*X*(m^2*k*(k-1)+2*m*k+2) / (2*m^3)) % (m+1), floor division
    return ((m + 1) * X * (m * m * k * (k - 1) + 2 * m * k + 2) // (2 * m ** 3)) % (m + 1)


def divisors_23(m, lo, hi):
    out = []
    a = 1
    while a <= hi:
        b = a
        while b <= hi:
            if m % b == 0 and b >= lo:
                out.append(b)
            b *= 3
        a *= 2
    return sorted(out)


def pair(m, x, d, l, stats):
    """Return (p, q) with p < q, cu(l p) = cu(l q), within the window of `hit`."""
    X = x ** 3
    v = d ** 3
    assert (2 * X - 2 * v) % m == 0
    A = (2 * X - 2 * v) // m
    kmin = 2 if l == 1 else 1
    # first: small gaps at small positions (labels of a small digit grow slowly there)
    for k in range(kmin, kmin + 40):
        for g in (1, 2, 3, 4):
            q = k + g
            if label(m, X, l * k) == label(m, X, l * q):
                stats['small'] += 1
                return k, q
    for H in divisors_23(m, max(11, 2 * abs(v) // 3), m):
        g = m // H
        # residues z mod H with X(2z+g-l) + lA = 0 mod 2H, i.e. 2X z = -(X(g-l)+lA) mod 2H
        M = 2 * H
        a, b = (2 * X) % M, (-(X * (g - l) + l * A)) % M
        e = gcd(a, M)
        if b % e:
            continue
        P = M // e
        z0 = (b // e) * pow(a // e, -1, P) % P if P > 1 else 0
        zs = sorted(set((z0 + t * P) % H for t in range(e)))
        for z in zs:
            k0 = z
            while k0 < kmin:
                k0 += H
            # window: k + g <= m/10 - 5 (high), k + g <= m/10 (low)
            nmax = ((m // 10 - 5 - g) - k0) // H
            if nmax < 0:
                continue
            rng = random.Random(m * 7 + x * 3 + l)
            ns = list(range(min(nmax + 1, 8))) + [rng.randint(0, nmax) for _ in range(200)]
            for tries, n in enumerate(ns):
                k = k0 + n * H
                q = k + g
                if l == 1 and 10 * (q + 5) > m:
                    continue
                if l == -1 and 10 * q > m:
                    continue
                if label(m, X, l * k) == label(m, X, l * q):
                    stats['H%d' % H] += 1
                    stats['n<8' if tries < 8 else 'random'] += 1
                    return k, q
    return None


def cert(m, x, d, stats):
    hp = pair(m, x, d, 1, stats)
    lp = pair(m, x, d, -1, stats)
    if hp is None or lp is None:
        raise ValueError(('no certificate', m, x, d, hp, lp))
    p, q = hp
    k, k2 = lp
    a, kk, c, j = -p, q, -k2, -k
    # re-check the `hit` conditions exactly as in Lumen.Seven.highHit / lowHit (second disjuncts)
    X = x ** 3
    assert 2 <= -a < kk and 10 * (kk + 5) <= m and label(m, X, -a) == label(m, X, kk)
    assert -m <= 10 * c and c < j <= -1 and label(m, X, c) == label(m, X, j)
    return (a, kk, c, j)


def offsets(i):
    return [2, -2, 3, -3, 4, -4] if i == 3 else [2, -2, 3, -3]


def main(out):
    stats = Counter()
    lines = ["import MixedCheck",
             "/- PR 138 referee A: certificates found by contrib-checks/pr138/A/myledger.py (not the contributed generator). -/",
             "namespace Lumen.Mixed",
             "set_option maxHeartbeats 4000000",
             "set_option maxRecDepth 8192", ""]
    rows = {}
    nbases = nreq = ndig = ndigreq = 0
    for i in range(3, 60):
        js = [j for j in range(3, 40) if 16000000 < 2 ** i * 3 ** j < 10 ** 16]
        if not js:
            continue
        assert js == list(range(js[0], js[-1] + 1))
        rows[i] = js
        for j in js:
            m = 2 ** i * 3 ** j
            nbases += 1
            req = (i <= 10 or m < 10 ** 9)
            nreq += req
            lines.append(f"theorem g{i}_{j} : Good {i} {j} := by")
            lines.append("  refine give (fun d =>")
            for d in offsets(i):
                L = []
                for r in range(7):
                    x = m // 6 * r + d
                    if 0 < x < m:
                        ndig += 1
                        ndigreq += req
                        L.append(cert(m, x, d, stats))
                    else:
                        L.append((0, 0, 0, 0))
                body = ", ".join(f"({a}, {b}, {c}, {e})" for a, b, c, e in L)
                lines.append(f"    if d = {d} then [{body}] else")
            lines.append("    []) ?_")
            lines.append("  decide +kernel")
            lines.append("")
    for i, js in rows.items():
        lo, hi = js[0], js[-1]
        # hypotheses of `span`: lo = 3 or 2^i 3^(lo-1) <= 16e6; 10^16 <= 2^i 3^(hi+1)
        assert lo == 3 or 2 ** i * 3 ** (lo - 1) <= 16000000
        assert 10 ** 16 <= 2 ** i * 3 ** (hi + 1)
        lines.append(f"theorem r{i} (j : ℕ) (hj : 3 ≤ j)")
        lines.append(f"    (hl : 16000000 < 2^{i}*3^j) (hu : 2^{i}*3^j < 10^16) : Good {i} j := by")
        lines.append(f"  obtain ⟨ha, hb⟩ := span (lo := {lo}) (hi := {hi}) hj (by decide) (by decide) hl hu")
        lines.append("  interval_cases j")
        for j in js:
            lines.append(f"  · exact g{i}_{j}")
        lines.append("")
    imax = max(rows)
    lines.append("theorem finite (i j : ℕ) (hi : 3 ≤ i) (hj : 3 ≤ j)")
    lines.append("    (hl : 16000000 < 2^i*3^j) (hu : 2^i*3^j < 10^16) : Good i j := by")
    lines.append(f"  have hb : i ≤ {imax} := by")
    lines.append("    by_contra! hn")
    lines.append("    have := Nat.mul_le_mul (Nat.pow_le_pow_right (by decide : 0 < 2) hn)")
    lines.append("      (Nat.pow_le_pow_right (by decide : 0 < 3) hj)")
    lines.append("    omega")
    lines.append("  interval_cases i")
    for i in range(3, imax + 1):
        if i in rows:
            lines.append(f"  · exact r{i} j hj hl hu")
        else:
            lines.append("  · omega")
    lines.append("")
    lines.append("#print axioms finite")
    lines.append("end Lumen.Mixed")
    with open(out, "w") as f:
        f.write("\n".join(lines) + "\n")
    print("rows i:", min(rows), "..", max(rows), "bases", nbases, "required", nreq,
          "digits", ndig, "digits required", ndigreq)
    print(dict(sorted(stats.items())))


if __name__ == "__main__":
    main(sys.argv[1])
