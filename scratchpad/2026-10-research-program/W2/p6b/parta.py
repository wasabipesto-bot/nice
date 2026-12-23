#!/usr/bin/env python3
"""Part A (W2/P6-TEMPLATES.md section 7b): repaired method 2 for 810 <= b <= 3201.

Layout ("layout B"): for a label t the pair (R, R') of the table below, members
    n = A b^K + u b^H + R(b^g),   u = (r - A - R(1)) mod (b - 1),  A = ceil(b^theta0)
with (g, H) = (4, 52) for the families F1, F2, F0' (degree <= 4) and (3, 66) for the eight small pairs (degree <= 7).
  F1  t = 1 (mod 3), t >= 4 :  1 + x + L x^3   vs 1 + x + L x^4,    L = (t - 1)/3
  F2  t = 2 (mod 3), t >= 11:  1 + 2x + L x^3  vs 1 + 2x + L x^4,   L = (t - 8)/3
  F0' t = 0 (mod 3), t >= 30:  1 + 3x + L x^3  vs 1 + 3x + L x^4,   L = (t - 27)/3
  small t in {6, 9, ..., 27}: SMALL below (coefficient strings a_0 a_1 ...).
Proved (report section 7b): for K >= 264 every difference h(n_R) - h(n_R') is the predicted vector v_t.
Checked here per class when K < 264 (or with --tau): the actual difference v satisfies sum v = 0, sum d v_d = 0,
psi(v) = 0, max label of v is t and v_t = 1.
Phi part: members A*b^K + Y as in cert.py (A uniform in [A0, A1], Y < b^20), until the Phi-images span M, at most
LIMIT members.
Output: CERT b r K tau=<proved|checked[,alt=t:H,...]> | A:Y ...  (alt: labels t whose members use H instead of
the default; ALT_H lists the alternatives tried, in order)   or   NOCERT b r K <reason>
Usage: parta.py run BLO BHI SEED LIMIT OUT [--tau]      parta.py test SEED NCLASSES b1 b2 ...   (always checks tau)"""
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import construct as C  # noqa: E402
from gap import interval  # noqa: E402
from hybrid import lattice_det5  # noqa: E402

SMALL = {6: ("11011", "101101"), 9: ("110102", "1101002"), 12: ("110202", "1102002"),
         15: ("100112", "1000112"), 18: ("100122", "1002012"), 21: ("1011012", "11011002"),
         24: ("100212", "1000212"), 27: ("12012", "102102")}
KPROVED = 264


def poly(sx):
    return {i: int(c) for i, c in enumerate(sx) if c != "0"}


def pair(t):
    """(R, R', g, H)"""
    if t in SMALL:
        a, c = SMALL[t]
        return poly(a), poly(c), 3, 66
    if t % 3 == 1 and t >= 4:
        L, c1 = (t - 1) // 3, 1
    elif t % 3 == 2 and t >= 11:
        L, c1 = (t - 8) // 3, 2
    elif t % 3 == 0 and t >= 30:
        L, c1 = (t - 27) // 3, 3
    else:
        return None
    return {0: 1, 1: c1, 3: L}, {0: 1, 1: c1, 4: L}, 4, 52


def predicted(t):
    R, Rp, _, _ = pair(t)
    k = C.vsub(C.Counter(C.poly_pow_coeffs(R, 3)), C.Counter(C.poly_pow_coeffs(Rp, 3)))
    return C.vadd(*[C.vscale({c: 1, 0: -1}, x) for c, x in k.items()])


def tau_ok(v, t):
    if not v or sum(v.values()) != 0 or sum(d * x for d, x in v.items()) != 0:
        return False
    if max(v) != t or v[t] != 1:
        return False
    psi = (v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1),
           sum(x for d, x in v.items() if d % 3 == 2))
    return psi == (0, 0, 0, 0)


ALT_H = {3: [60, 54, 48, 42, 36, 30, 72, 80] + list(range(84, 160, 3)) + list(range(29, 20, -1)),
         4: [48, 44, 40, 36, 60, 70] + list(range(74, 160, 4))}


def tau_check(b, m, K, A, r):
    """returns (number of labels checked, list of failing t, number equal to the prediction, alternatives used)
    For each t the default H is tried first, then the alternatives ALT_H[g] in order; the first H whose actual
    difference passes tau_ok is used, and recorded in `alt` when it is not the default."""
    bad, eq, n, alt = [], 0, 0, []
    for t in [4, 6, 7] + list(range(9, m + 1)):
        R, Rp, g, H0 = pair(t)
        u = (r - A - sum(R.values())) % m
        n += 1
        for H in [H0] + ALT_H[g]:
            n1 = C.member(b, A, K, R, g, [(u, H)])
            n2 = C.member(b, A, K, Rp, g, [(u, H)])
            assert n1 % m == r % m and n2 % m == r % m
            v = C.vsub(C.hist(n1, b), C.hist(n2, b))
            if tau_ok(v, t):
                if H != H0:
                    alt.append((t, H))
                if v == predicted(t):
                    eq += 1
                break
        else:
            bad.append(t)
    return n, bad, eq, alt


def phi_members(b, m, K, A0, A1, lo, hi, r, rng, limit):
    mem, hs, imgs, d = [], [], [], 0
    while len(mem) < limit and d != 3:
        A = rng.randint(A0, A1)
        Y = rng.randrange(b ** 20)
        Y -= (Y - (r - A)) % m
        if Y < 0:
            Y += m
        n = A * b ** K + Y
        assert n % m == r % m and lo <= n < hi
        h = C.hist(n, b)
        mem.append((A, Y))
        hs.append(h)
        if len(hs) > 1:
            imgs.append(C.Phi(C.vsub(h, hs[0]), b))
            if len(imgs) >= 5:
                d = lattice_det5(imgs)
    return mem, d == 3


def base_setup(b):
    m, K, A0, roots = C.base_data(b)
    lo, hi = interval(b)
    A1 = hi // b ** K - 1
    assert A0 * b ** K >= lo and A1 >= A0
    return m, K, A0, A1, lo, hi, roots


def main():
    mode = sys.argv[1]
    if mode == "test":
        seed, ncl = int(sys.argv[2]), int(sys.argv[3])
        rng = random.Random(seed)
        tot = passed = 0
        for b in map(int, sys.argv[4:]):
            m, K, A0, A1, lo, hi, roots = base_setup(b)
            cls = roots if len(roots) <= ncl else sorted(rng.sample(roots, ncl))
            for r in cls:
                n, bad, eq, alt = tau_check(b, m, K, A0, r)
                tot += 1
                passed += (not bad)
                print(f"TEST b={b} K={K} r={r} labels={n} failing={len(bad)} first={bad[:6]} equal_prediction={eq} "
                      f"alt={alt}", flush=True)
        print(f"SUMMARY classes={tot} passed={passed}")
        return
    blo, bhi, seed, limit, out = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), sys.argv[6]
    force_tau = "--tau" in sys.argv
    rng = random.Random(seed)
    t0 = time.time()
    nb = nc = ncert = 0
    nocert = []
    with open(out, "w") as f:
        for b in range(blo, bhi + 1):
            if b % 5 == 1 or b % 4 == 3:
                continue
            m, K, A0, A1, lo, hi, roots = base_setup(b)
            nb += 1
            for r in roots:
                nc += 1
                mode_t = "proved"
                if K < KPROVED or force_tau:
                    n, bad, eq, alt = tau_check(b, m, K, A0, r)
                    mode_t = "checked" + ("" if not alt else ",alt=" + ",".join(f"{t}:{H}" for t, H in alt))
                    if bad:
                        nocert.append((b, r))
                        f.write(f"NOCERT {b} {r} {K} tau_fail {len(bad)} first {bad[:10]}\n")
                        continue
                mem, ok = phi_members(b, m, K, A0, A1, lo, hi, r, rng, limit)
                if ok:
                    ncert += 1
                    f.write(f"CERT {b} {r} {K} tau={mode_t} | " + " ".join(f"{a}:{y}" for a, y in mem) + "\n")
                else:
                    nocert.append((b, r))
                    f.write(f"NOCERT {b} {r} {K} phi_limit {len(mem)}\n")
            f.flush()
    with open(out + ".summary", "w") as g:
        g.write(f"range {blo}-{bhi} seed {seed} draw_limit {limit} KPROVED {KPROVED} force_tau {force_tau}\n")
        g.write(f"bases {nb} classes {nc} certified {ncert} not_certified {len(nocert)}\n")
        g.write("not_certified_list " + " ".join(f"{b}:{r}" for b, r in nocert) + "\n")
        g.write(f"wall_s {time.time() - t0:.1f}\n")


if __name__ == "__main__":
    main()
