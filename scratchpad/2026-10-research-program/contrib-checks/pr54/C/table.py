"""Referee C, PR 54, section 5: own recomputation of the interval certificates.
Written from PROOF.md section 5 (mathematics only). Exact integers and Fractions.
Usage: python3 table.py  -> writes table.tsv, summary to stdout."""
from fractions import Fraction as Fr
from math import gcd, floor
import sys

L48 = 48
R = 8 * L48 * L48          # 18432
W = Fr(888, 10000)         # normalised square arc length per unit g

def C2(k):
    return k * (k - 1) // 2

def shapes():
    out = []
    for e in (1, -1, 2, -2):
        qs = (1, 4) if abs(e) == 1 else (4, 8, 16, 32)
        for q in qs:
            for h in range(0, 3 * q // abs(e) + 1):
                if q > 1 and h % 2 == 0:
                    continue
                al = Fr(h * abs(e), 3 * q)
                x_sign_ok = not (al == 0 and e < 0) and not (al == 1 and e > 0)
                if x_sign_ok:
                    out.append((al, e, q, h))
    return out

def frac(x):
    return x - floor(x)

def case_data(al, e, lam, i):
    """Exact per-case quantities; also sanity checks against the digit x itself."""
    m = 9 * 2 ** i
    g = e * e
    gl = g * L48
    x = al * m + e
    assert x.denominator == 1 and 0 < x < m
    x = int(x)
    B_true, s_true = divmod(x * x, m)
    assert gcd(s_true, m) == g, (al, e, i)
    b0 = al * al * m + 2 * al * e
    B = floor(b0)
    r0 = b0 - B
    assert B == B_true and m * r0 + g == s_true
    off = lam * (B - g) - (1 if lam < 0 else 0)
    cut = r0 if lam < 0 else 1 - r0
    # check N_p == off + g p (mod gl) from the definition, a few p
    for p in (2, 3, 7, 50, 51, 1000):
        if lam < 0:
            Np = ((p + 1) * s_true - B - 1) % m
        else:
            Np = (B + (p - 1) * s_true) % m
        assert (Np - off - g * p) % gl == 0
        # and N_p/m = start + g p/m + O(10/m) mod 1
        st = frac(r0 * (p - lam) + lam * al * al)
        dlt = (Fr(Np, m) - st - Fr(g * p, m)) % 1
        dlt = min(dlt, 1 - dlt)
        assert dlt <= Fr(10, m), (al, e, lam, i, p)
    return m, g, gl, x, B, r0, off, cut

def zval(al, e, g, m, k0, kap):
    return (e ** 3 * C2(k0) + (al ** 3 * m * m + 3 * al * al * e * m + 3 * al * g) * k0
            + al ** 3 * m + 3 * al * al * e + e ** 3 * kap)

def certs(al, e, lam, i, kmax=512, kaps=None):
    """All certificates (kap,k0,a0,c0,shift,p0,lo,hi) with k0<kmax, length > 1/100."""
    m, g, gl, x, B, r0, off, cut = case_data(al, e, lam, i)
    if kaps is None:
        kaps = (Fr(0), Fr(lam, 16))
    res = []
    for kap in kaps:
        for k0 in range(kmax):
            z = zval(al, e, g, m, k0, kap)
            fz = floor(z)
            pz = z - fz
            for a0 in (0, 1):
                for c0 in (0, 1):
                    dd = fz + c0 - a0 - off
                    if dd % g:
                        continue
                    p0 = (dd // g) % L48
                    assert (off + g * p0 + a0 - fz - c0) % gl == 0
                    start = frac(r0 * (p0 - lam) + lam * al * al)
                    for sh in (0, 1):
                        lo = max(Fr(0), start - sh, cut if a0 else Fr(0), (1 - pz) if c0 else Fr(0))
                        hi = min(Fr(1), start - sh + W * g, Fr(1) if a0 else cut, Fr(1) if c0 else 1 - pz)
                        if hi - lo > Fr(1, 100):
                            res.append((kap, k0, a0, c0, sh, p0, lo, hi))
    return res

def main():
    sh = shapes()
    print("shapes", len(sh), "distinct", len(set((a, e) for a, e, q, h in sh)))
    rows = []
    n = 0; n_kap = 0; maxk = 0; minlen = Fr(1)
    worst = None
    with open("table.tsv", "w") as f:
        f.write("alpha\te\tq\th\tside\ti\tfirst_kappa\tfirst_k0\ta0\tc0\tshift\tp0\tlo\thi\tlen\t"
                "n_certs_kappa0_k0lt512\tbest_len_kappa0_k0lt16\n")
        for al, e, q, h in sh:
            for lam in (-1, 1):
                for i in range(58, 64):
                    c0list = certs(al, e, lam, i, 512, (Fr(0),))
                    if c0list:
                        first = c0list[0]
                    else:
                        alt = certs(al, e, lam, i, 512, (Fr(lam, 16),))
                        assert alt, ("NO CERT", al, e, lam, i)
                        first = alt[0]
                        n_kap += 1
                    kap, k0, a0, c0, s_, p0, lo, hi = first
                    n += 1
                    maxk = max(maxk, k0)
                    best16 = max([c[7] - c[6] for c in c0list if c[1] < 16], default=Fr(0))
                    if hi - lo < minlen:
                        minlen = hi - lo; worst = (al, e, lam, i)
                    f.write(f"{al}\t{e}\t{q}\t{h}\t{lam}\t{i}\t{kap}\t{k0}\t{a0}\t{c0}\t{s_}\t{p0}\t"
                            f"{float(lo):.6f}\t{float(hi):.6f}\t{float(hi-lo):.6f}\t{len(c0list)}\t{float(best16):.6f}\n")
    print("cases", n, "needing kappa=lambda/16 (no kappa=0 cert with k0<512):", n_kap,
          "max first k0", maxk, "min first-cert length", float(minlen), "at", worst)

if __name__ == "__main__":
    main()
