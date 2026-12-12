"""X5: Definition 6.1 built literally (radix-16 codes, guards Z_nu = Z0 4^(nu-1), G, T = G theta, w from (S2) bound
of Def 6.1), every setting of n_s switches, count formula (Lemma 1.2) on the full site lists of n^2, n^3:
  - Lemma 6.3: separation of all patterns, designed pairs at distance h + 3 eta;
  - Lemma 6.5: n^2, n^3 site expansions after merging exactly the n_s designed pairs (and nothing else);
  - Lemma 6.6: N(eta) - N(all separated) = sum of d_c over aligned switches; lengths unchanged.
usage: x5_switch.py b q types(comma) [Pmode]"""
import sys, os, time, itertools, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from cb import *
from x2_root import build


def high_part(I, jmax, Atop, types, eta, real_proof_w=True):
    b, p, d, P = I["b"], I["p"], I["d"], I["P"]
    L0 = d * d * ((p * p * pow(d * d, -1, b * b)) % (b * b) or b * b)
    X = L0 ** 3
    h = P
    while b ** h <= 6 * X:
        h += P
    a = {c: -(-c * b ** h // (6 * X)) for c in range(1, p + 1)}
    r = {c: 6 * X * a[c] - c * b ** h for c in a}
    A0 = Fr(4, d) + sum(abs(x) for x in I["C"]) + sum(abs(x) for row in I["Dm"] for x in row[1:]) + I["Hc"]
    Amax = max(b ** (jmax + 1), L0 * b ** h)
    Acal = 8 * (1 + A0) ** 3 * Amax ** 3 * b ** (h + 3 * P)
    w = P
    while b ** w <= 2 * d ** 3 * Acal:
        w += P
    ns = len(types)
    Z0 = w + 2 * h + 3 * P
    Z = [None] + [Z0 * 4 ** (nu - 1) for nu in range(1, ns + 1)]
    Zmax = Z0 * 4 ** (max(ns, 1) - 1)
    G = P * (-(-(w + 4 * h + 3 * Zmax + 3 * P) // P))
    E = {nu: (16 ** (3 * nu - 2), 16 ** (3 * nu - 1), 16 ** (3 * nu)) for nu in range(1, ns + 1)}
    theta = 16 ** (3 * ns + 1)
    T = G * theta
    lab = {}
    Hp = {}

    def add(e, c):
        Hp[e] = Hp.get(e, 0) + c
    add(T, Atop)
    lab["T"] = (T, Atop)
    for nu in range(1, ns + 1):
        E1, E2, E3 = E[nu]
        s = G * (E1 + E2 + E3); u = G * 3 * E1; v = G * 3 * E2; ww = G * 3 * E3 - h
        assert u + v + ww == 3 * s - h
        c = types[nu - 1]
        add(u, L0); add(v, L0); add(ww, L0 * a[c]); add(s - Z[nu], L0); add(s + eta[nu - 1], L0)
        lab[nu] = dict(s=s, u=u, v=v, w=ww, Z=Z[nu])
    Theta = 3 * T + 2 * w
    return dict(Hp=Hp, w=w, h=h, Z=Z, G=G, T=T, Theta=Theta, L0=L0, X=X, a=a, r=r, lab=lab)


def pattern_check(HP, ns, eta, P):
    """Lemma 6.3 on the actual multiset positions: all patterns of <= 3 terms of H+ (as exponent multisets)."""
    terms = sorted(HP["Hp"].keys())
    pos = {}
    for k in range(0, 4):
        for E in itertools.combinations_with_replacement(terms, k):
            pos.setdefault(sum(E), []).append(E)
    s = sorted(pos)
    w, h = HP["w"], HP["h"]
    designed = 0
    for x, y in zip(s, s[1:]):
        if y - x < w + h:
            designed += 1
            assert y - x in (h, h + 3 * P), ("Lemma 6.3 close pair not designed", y - x)
    dup = [x for x in s if len(pos[x]) > 1]
    assert not dup, "two multisets at the same position"
    assert designed == ns, (designed, ns)
    return len(s)


def run(b, q, types, Pmode="ord", seed=1, jmax=3):
    t0 = time.time()
    I0 = build(b, q, 1, Pmode, seed=seed, real=False)
    p, d, P = I0["p"], I0["d"], I0["P"]
    Atop = d * d * (-(-b ** 3 // (d * d)))
    assert Atop < b ** (jmax + 1)
    ns = len(types)
    HP = high_part(I0, jmax, Atop, types, [P] * ns)
    w, T, Theta = HP["w"], HP["T"], HP["Theta"]
    # Theta-separated offsets in an exact generic chamber: unit = Theta rounded up to a multiple of P
    unit = P * (-(-Theta // P))
    xs, Vu = generic_offsets(q, unit)
    V = Vu * unit
    res = {}
    for bits in itertools.product([P, 0], repeat=ns):
        HPb = high_part(I0, jmax, Atop, types, list(bits))
        assert (HPb["w"], HPb["T"], HPb["G"]) == (HP["w"], HP["T"], HP["G"])
        npat = pattern_check(HPb, ns, list(bits), P)
        n, n0 = root_poly(b, I0["m"], I0["C"], I0["Dm"], I0["Hc"], HPb["Hp"], V, xs)
        n2 = pmul(n, n); n3 = pmul(n2, n)
        s2 = sorted(n2.items()); s3 = sorted(n3.items())
        s2m, k2 = merge_designed(s2, w, b)
        s3m, k3 = merge_designed(s3, w, b)
        assert k2 == 0 and k3 == ns, (k2, k3)
        N2, L2 = Formula(b, d * d, P, w).count(s2m)
        N3, L3 = Formula(b, d ** 3, P, w).count(s3m)
        res[bits] = ([x + y for x, y in zip(N2, N3)], L2, L3, len(s2m) + len(s3m))
    ref = res[tuple([P] * ns)]
    for bits, (N, L2, L3, nsites) in res.items():
        pred = list(ref[0])
        for nu, e in enumerate(bits):
            if e == 0:
                pred = [x + y for x, y in zip(pred, dvec(b, types[nu]))]
        assert N == pred, (bits, N, pred)
        assert (L2, L3) == (ref[1], ref[2])
    print(f"X5 PASS b={b} p={p} d={d} P={P} q={q} m={I0['m']} types={types}: w={w} h={HP['h']} Z0={HP['Z'][1]} G={HP['G']} "
          f"T={T:.3e} V={V:.3e}; {2**ns} settings, {npat} patterns, {ref[3]} sites; N(eta)-N(sep) = sum d_c, lengths fixed "
          f"({time.time()-t0:.0f}s)", flush=True)


if __name__ == "__main__":
    b = int(sys.argv[1]); q = int(sys.argv[2]); types = [int(x) for x in sys.argv[3].split(",")]
    run(b, q, types, sys.argv[4] if len(sys.argv) > 4 else "ord")
