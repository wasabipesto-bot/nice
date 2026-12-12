"""X2: the root of Definitions 3.0 + 4.2 built literally (strings from Lemma 4.1, lifts, H_c from a residue,
H+ = A_top b^T), as a real integer. Checks on real digits:
  (a) N(n), lengths: real == count formula (Lemma 1.2) for n^2 and n^3;
  (b) lengths = jM + jT + l(A_top^j) (Lemma 6.5 d); n mod p (Lemma 8.2);
  (c) Lemma 4.3 (square residue of every state = the string);
  (d) Lemma 3.6 signs at every bulk square column;
  (e) Cor 3.7(a): every digit of n^2 in every bulk-column gap (>= w above the site below) = predicted digit;
  (f) Lemma 3.5(b) + Cor 3.7(b): every bulk cube gap: upper fraction xi/d^2 with xi in K_k'(delta); for prime p the
      digit counts of the gap = (len/P) p^2 (1 - e_{p-a}); for composite p: counts = (len/P) pi(xi/d^2).
usage: x2_root.py b q M0 [Pmode] [seed]   (Pmode = 'full' -> P = d^3, 'ord' -> P = ord_{d^3}(b) * k)"""
import sys, os, time, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from cb import *


def build(b, q, M0, Pmode="full", seed=1, lifts=None, r_res=None, Atop=None, extra_unit=1, Vextra=0, xs_override=None,
          V_override=None, real=True, verbose=True, strings=None):
    rng = random.Random(seed)
    p, d, Pfull, ups = params(b)
    P = Pfull if Pmode == "full" else order(b, d ** 3)
    m = 2 * (p - 1) * M0
    if strings is None:
        strings = []
        margs = []
        for l in range(q + 1):
            lam = [rng.randint(1, 9) for _ in range(p)]
            s = sum(lam)
            v = [Fr(x, s) * Fr(p - 2, 2 * (p - 1)) + Fr(1, 2 * (p - 1)) for x in lam]
            margs.append(v)
            strings.append(lemma41_string(p, v, M0)[0])
    if lifts is None:
        lifts = [0] * m
    C, Dm, cst = macro_coeffs(b, strings, lifts)
    S = sum(C) + sum(sum(Dm[i][1:]) for i in range(m))
    if r_res is None:
        r_res = rng.randrange(p)
    Hc = (r_res - S) % p
    if Atop is None:
        A = d * d * ((b ** 3 + d * d - 1) // (d * d))
        Atop = A
    # w from (S2) on the coefficients of n^2, n^3 (independent of the positions in a generic chamber)
    xs0, Vu0 = generic_offsets(q, 1)
    T0 = 10 ** 6 * P
    u0 = 10 * T0
    nt, _ = root_poly(b, m, C, Dm, Hc, {T0: Atop}, Vu0 * u0, [x * u0 for x in xs0])
    n2t = pmul(nt, nt); n3t = pmul(n2t, nt)
    amax = max(max(abs(c) for c in n2t.values()), max(abs(c) for c in n3t.values()))
    w = P
    while b ** w <= 2 * d ** 3 * amax:
        w += P
    T = w
    Theta = 3 * T + 2 * w
    unit = Theta * extra_unit
    if xs_override is not None:
        xs, V = xs_override, V_override
    else:
        xs, Vu = generic_offsets(q, unit)
        V = Vu * unit + Vextra
    assert all(x % P == 0 for x in xs) and V % P == 0
    n, n0 = root_poly(b, m, C, Dm, Hc, {T: Atop}, V, xs)
    M = (m + 1) * V
    info = dict(b=b, p=p, d=d, P=P, q=q, m=m, w=w, T=T, V=V, xs=xs, C=C, Dm=Dm, Hc=Hc, Atop=Atop, strings=strings,
                lifts=lifts, cst=cst, r=r_res, M=M, n=n, n0=n0)
    return info


def cstate(I, i, y):
    m, q, xs, C, Dm = I["m"], I["q"], I["xs"], I["C"], I["Dm"]
    if not (0 <= i <= m - 1):
        raise ValueError
    v = C[i]
    for j in range(1, q + 1):
        if xs[j - 1] < y:
            v += Dm[i][j]
        elif i >= 1:
            v += Dm[i - 1][j]
    return v


def state_index(I, y):
    return sum(1 for x in I["xs"] if x < y)


def check(I, real=True, verbose=True):
    b, p, d, P, m, q, w, V, xs, T = (I[k] for k in "b p d P m q w V xs T".split())
    M = I["M"]
    t0 = time.time()
    n = I["n"]
    n2 = pmul(n, n); n3 = pmul(n2, n)
    res = {}
    F2 = Formula(b, d ** 2, P, w); F3 = Formula(b, d ** 3, P, w)
    s2 = sorted(n2.items()); s3 = sorted(n3.items())
    N2f, L2f = F2.count(s2); N3f, L3f = F3.count(s3)
    res["formula"] = (N2f, L2f, N3f, L3f)
    A = I["Atop"]
    assert L2f == 2 * M + 2 * T + len(digits(A * A, b)), "length n^2"
    assert L3f == 3 * M + 3 * T + len(digits(A ** 3, b)), "length n^3"
    # Lemma 4.3
    for i in range(m):
        for l in range(q + 1):
            y = (xs[l - 1] + 1) if l >= 1 else 1
            cy = cstate(I, i, y)
            assert ((2 * p // d) * cy) % p == I["strings"][l][i], "Lemma 4.3"
            assert (cy - I["cst"][l][i]) % p == 0
    # Lemma 3.6 signs, square bulk columns, from n0^2 and n^2 - n0^2
    n02 = pmul(I["n0"], I["n0"])
    bulk2 = [i for i in range(2, m)] + [m + i for i in range(2, m - 1)]
    offs = sorted(set([0] + xs + [x1 + x2 for k, x1 in enumerate(xs) for x2 in xs[k:]]))
    for a in bulk2:
        for o in offs:
            c = n02.get(a * V + o, 0)
            exp_sign = 1 if (o == 0 or o not in xs) else -1
            assert c * exp_sign > 0, ("Lemma 3.6 sign", a, o, c)
    diff = padd(n2, {e: -c for e, c in n02.items()})
    for e, c in diff.items():
        a, y = divmod(e, V)
        if a in bulk2:
            mu = max(o for o in offs if o <= y)
            assert c * n02[a * V + mu] > 0, ("Lemma 3.6 high part sign", a, y)
    res["t_formula"] = time.time() - t0
    if not real:
        return res
    # real integers
    t1 = time.time()
    nv = pval(n, b)
    assert nv % p == (sum(I["C"]) + sum(sum(I["Dm"][i][1:]) for i in range(m)) + I["Hc"]) % p == I["r"] % p, "Lemma 8.2"
    sq = nv * nv; cu = sq * nv
    S2 = digits(sq, b); S3 = digits(cu, b)
    N2r = [S2.count(bytes([c])) for c in range(b)]; N3r = [S3.count(bytes([c])) for c in range(b)]
    assert (N2r, len(S2)) == (N2f, L2f), ("square real != formula", N2r, N2f)
    assert (N3r, len(S3)) == (N3f, L3f), ("cube real != formula", N3r, N3f)
    res["real"] = (N2r, len(S2), N3r, len(S3))
    res["ndigits_n"] = len(digits(nv, b)) if b in (8, 10, 16) else None
    # Cor 3.7 (a): positions of n^2
    L2 = len(S2)

    def seg(S, L, lo, hi):  # digits at positions lo..hi-1 (as bytes, msd first)
        return S[L - hi: L - lo]
    ngap2 = nzero2 = 0
    for k in range(len(s2) - 1):
        e, A_ = s2[k]
        e2 = s2[k + 1][0]
        a, y = divmod(e, V)
        if a not in bulk2:
            continue
        i = a if a < m else a - m
        assert (e2 - 1) // V == a
        ymid = y + w
        cy = cstate(I, i, ymid)
        res_ = ((2 * p // d) * cy) % p
        if res_ != 0:
            dig = res_
        else:
            nzero2 += 1
            dig = p if xs[0] < ymid < 2 * xs[0] else 0
        sgm = seg(S2, L2, e + w, e2)
        assert sgm == bytes([dig]) * len(sgm), ("Cor 3.7a", a, y, dig)
        ngap2 += 1
    # Cor 3.7 (b) / Lemma 3.5 (b): cube
    L3 = len(S3)
    Fr3 = F3.upper_fracs(s3)
    bulk3 = [(beta, i) for beta in range(3) for i in range(3, m)]
    bulk3a = {beta * m + i: (beta, i) for beta, i in bulk3}
    kp = [1, 2, 1]
    ngap3 = nzd3 = 0
    for k in range(len(s3) - 1):
        e, A_ = s3[k]
        e2 = s3[k + 1][0]
        a, y = divmod(e, V)
        if a not in bulk3a:
            continue
        beta, i = bulk3a[a]
        ymid = y + w
        delta = cstate(I, i - 1, ymid) - cstate(I, i, ymid)
        Fn = Fr3[k]
        assert Fn % d == 0, "upper fraction not in d^-2 Z"
        xi = Fn // d
        g = gcd(3 * kp[beta], d * d // p)
        assert (xi - 3 * kp[beta] * delta) % (g * p) == 0, ("Lemma 3.5b coset", a, y)
        L = e2 - e - w
        assert L % P == 0
        sgm = seg(S3, L3, e + w, e2)
        cnt = [sgm.count(bytes([c])) for c in range(b)]
        if delta % p == 0:
            nzd3 += 1
            continue
        if all(p % t for t in range(2, p)) and p >= 5 and P == p ** 3:
            aa = (3 * kp[beta] * delta) % p
            exp = [(L // P) * p * p * (0 if c == p - aa else 1) for c in range(b)]
        else:
            pv = F3.pi(Fn, 1)
            exp = [(L // P) * x for x in pv]
        assert cnt == exp, ("Cor 3.7b", a, y, cnt, exp)
        ngap3 += 1
    res["gaps"] = (ngap2, nzero2, ngap3, nzd3)
    res["t_real"] = time.time() - t1
    return res


if __name__ == "__main__":
    b = int(sys.argv[1]); q = int(sys.argv[2]); M0 = int(sys.argv[3])
    Pmode = sys.argv[4] if len(sys.argv) > 4 else "full"
    seed = int(sys.argv[5]) if len(sys.argv) > 5 else 1
    lifts = None
    p, d, _, _ = params(b)
    if any(p % t == 0 for t in range(2, p)):
        rng = random.Random(seed + 100)
        lifts = [rng.randrange(4 * p) for _ in range(2 * (p - 1) * M0)]
    I = build(b, q, M0, Pmode, seed, lifts=lifts)
    print(f"b={b} p={p} d={I['d']} P={I['P']} q={q} m={I['m']} w={I['w']} T={I['T']} V={I['V']} M={I['M']} "
          f"H_c={I['Hc']} r={I['r']} lifts={'yes' if lifts else 'no'}", flush=True)
    R = check(I)
    N2, L2, N3, L3 = R["real"]
    print(f"  PASS real==formula: N(n^2)={N2} l={L2}; N(n^3)={N3} l={L3}")
    print(f"  PASS lengths (6.5d), residue (8.2), Lemma 4.3, Lemma 3.6 signs; Cor 3.7a on {R['gaps'][0]} square bulk gaps "
          f"({R['gaps'][1]} with residue 0); Lemma 3.5b coset + Cor 3.7b counts on {R['gaps'][2]} cube bulk gaps "
          f"({R['gaps'][3]} with p | delta skipped); t_formula={R['t_formula']:.1f}s t_real={R['t_real']:.1f}s")
