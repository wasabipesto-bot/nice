"""Re-verification of published conjecture-6 witnesses: build every root from its published formula.

Written 2026-12-15 from the texts only (C6M/PROOF.md §1, C6A/PROOF.md §1, contrib/lumen/*/NOTES.md,
EXPERIMENTS.md C6A.1 for k = 6, 7, Checks.lean for k = 5); no program of the producers is imported or run.
Standard library only.  Usage: python3 -I roots.py OUTDIR label [label ...]   (label 'list' prints labels)
Writes OUTDIR/<label>.bin (n, little-endian bytes) and prints one JSON line per root.
"""
import hashlib, json, sys, time


def iroot(x, e):
    """floor(x ** (1/e)) for integers x >= 0."""
    if x < 2:
        return x
    lo, hi = 1, 1 << (x.bit_length() // e + 1)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid ** e <= x:
            lo = mid
        else:
            hi = mid - 1
    assert lo ** e <= x < (lo + 1) ** e
    return lo


def place_sum(terms, b):
    """Sum of c * b**e over (e, c) pairs, by a balanced tree (cost ~ size * log #terms)."""
    terms = sorted(terms)
    def rec(lo, hi):  # returns (value / b**base, base)
        if hi - lo == 1:
            e, c = terms[lo]
            return c, e
        mid = (lo + hi) // 2
        v1, e1 = rec(lo, mid)
        v2, e2 = rec(mid, hi)
        return v1 + (v2 << (b.bit_length() - 1) * (e2 - e1)), e1
    v, e = rec(0, len(terms))
    return v << (b.bit_length() - 1) * e


def repunit(b, E):
    return (b ** E - 1) // (b - 1)


# ---------- k = 5: Checks.lean `diverse_32` ----------
def root_k5():
    return 2162580180, {}


# ---------- k = 6, 7: EXPERIMENTS.md C6A.1 (family E of C6C/winners.out: n = P(b^L-1)/(b-1) + t) ----------
def root_E(k, P, t):
    b = 2 ** k
    L = (b + 3) // 5
    return P * repunit(b, L) + t, {"P": P, "t": t, "L": L}


# ---------- k = 9, 10: contrib/lumen/c6-perturb/NOTES.md formulas ----------
def root_k9(second=False):
    b = 512
    corr = (10 * b ** 58 + 2 * b ** 2 - 468) if second else (4 * b ** 59 - b ** 57 - 468)
    num = 6 * (b ** 103 - 1)
    assert num % 511 == 0
    return num // 511 - 182 + 511 ** 2 * corr, {}


def root_k10():
    b = 1024
    num = 1236 * b ** 204 - 13378
    assert num % 23 == 0
    corr = 973 * b ** 120 + 9 * b ** 175 - 5 * b ** 110 - 6 * b ** 119 - b ** 121 - 5 * b ** 108 - 5 * b ** 176
    return num // 23 + 23 ** 2 * corr, {}


# ---------- k = 11, 14, 15 (lower bounds): rows 2, 3, 4 of c6-perturb/check.py, transcribed by hand, read only ----
# NOTES.md: L = floor((b+3)/5), Q = A b^(L-1) + R, n0 = Q/d, n = n0 + d^2 * sum t_i b^i.
PERTURB = {
    11: (37, 1364, 26476, {163: -1, 209: -5, 355: 1629, 357: 3, 358: 15, 359: 3, 360: 6, 361: 6, 362: -2,
                           363: 4, 364: 5, 365: 2, 366: -17, 367: -3, 368: -5, 369: 9, 371: -5, 372: -1}),
    14: (16383, 7061504, -96234173, {1053: 1, 797: -1, 3271: -1, 3266: -1, 3265: -1, 3260: -1, 3255: 1,
                                     3250: 1, 3245: -1}),
    15: (167, 9988, -364404, {583: -1, 3421: 1, 3426: 1, 3427: 1, 3425: -1, 6548: -1, 6547: 1, 6543: -1,
                              6538: 1}),
    # rows 0 and 1, used only to cross-check the k = 9, 10 formulas above
    9: (511, 3072, -93008, {0: -468, 59: 4, 57: -1}),
    10: (23, 1236, -13378, {108: -5, 110: -5, 119: -6, 120: 973, 121: -1, 175: 9, 176: -5}),
}


def root_perturb(k):
    d, A, R, ch = PERTURB[k]
    b = 2 ** k
    L = (b + 3) // 5
    Q = A * b ** (L - 1) + R
    assert Q % d == 0
    return Q // d + d * d * sum(t * b ** i for i, t in ch.items()), {"d": d, "A": A, "R": R, "terms": len(ch)}


# ---------- k = 13, 17, 19: C6M/PROOF.md §1 ----------
def root_C6M(k):
    b = 2 ** k
    p = b - 1
    assert k % 2 == 1 and k >= 13
    caseA = (k % 4 == 1)
    L = (b + 3) // 5
    E = L - 3
    h = -((-7 * p) // 30) + 4          # ceil(7p/30) + 4
    d = p // 10 - 4
    M = E - 3 * h + 3 * d
    q, rq = divmod(p - (1 if caseA else 7), 30)
    assert rq == 0
    # the table of §1, as a transcription check
    if caseA:
        assert (L, E, h, d, M, b) == (6*q+1, 6*q-2, 7*q+5, 3*q-4, -6*q-29, 5*L-3)
    else:
        assert (L, E, h, d, M, b) == (6*q+2, 6*q-1, 7*q+6, 3*q-4, -6*q-31, 5*L-2)
    inv = lambda x: pow(x, p - 2, p)  # p prime for k = 13, 17, 19
    i2, i3, i4, i8, i9 = inv(2), inv(3), inv(4), inv(8), inv(9)
    A = (-3 * h * h * i2 + 3 * h * i2 - i8) % p
    B = (-3 * d * d * i2 - 3 * d * i2 - i8) % p
    C = (6 * h * d + 3 * h * E + E * (E - 1) // 2 + (M + 1) ** 2 * i4) % p
    J = ((C + B - 2 * A - 2) * i9) % p
    T = ((B - A - 1) * i3 - J) % p
    U = iroot(b, 5) if caseA else iroot(b * b, 5)
    H = h + p * J + p * p * U
    tau = d + p * T
    n = H * b ** E + repunit(b, E) + tau
    return n, {"q": q, "h": h, "d": d, "M": M, "J": J, "T": T, "U": U, "E": E}


# ---------- k = 18 ... 26: contrib/lumen/c6-witnesses/NOTES.md short certificate, rows of Replay.lean `certs` ----
LUMEN = {  # (m, s, f, A, B, Delta, M, C), claimed D in the last column of the source row
    18: (126, 396, 1782, 20878918117, 21860454252, 22443897231, 22906317483, 1589445764),
    21: (86, 4820, 18, 3467995752563, 884997022921, 486947976445, 4398042316801, 50955817537),
    22: (168, 4904, 9410, 591019352364, 1905578108520, 5850905884395, 5864059218603, 4444741919241),
    23: (235, 6835, 588, 62659206565529, 37468663874215, 54679758997952, 70368727400449, 39067297021047),
    25: (310, 20950, 32, 395437125706551, 1038077503117858, 875341588590803, 1125899839733761, 300155747196908),
    26: (138, 95145, 49667, 35860159681736, 241817504427739, 1501057828696815, 1501199831050923, 11784940825355),
}


def root_lumen(k):
    m, s, f, A, B, Dl, M, C = LUMEN[k]
    b = 2 ** k
    p = b - 1
    L = (b + 3) // 5
    E = s * m
    terms = [(L - 3, f * p * p), (E, A), (0, C)]
    terms += [(E - i * m, (B + (i - 1) * Dl) % M) for i in range(1, s)]
    n = repunit(b, E) + place_sum(terms, b)
    return n, {"E": E, "L": L}


# ---------- k = 27, 29, 30: C6A/PROOF.md §1, canonical member, (alpha, gamma') = (16, 28) ----------
def root_C6A(k, alpha=16, gamma_p=28):
    assert k >= 9 and k % 4
    b = 2 ** k
    p = b - 1
    L = (b + 3) // 5
    mu, gam = (5, 9) if k % 2 else (15, 3)
    Jset = [j for j in range(1, k) if (p - gam * 2 ** (k - j)) % 5 == 0 and p > gam * 2 ** (k - j)]
    canon = [j for j in Jset if b <= 216 * (mu * 2 ** j) ** 3 and 27 * (mu * 2 ** j) ** 3 < 512 * b]
    assert len(canon) == 1, canon
    j = canon[0]
    m = mu * 2 ** j
    F = (p - gam * 2 ** (k - j)) // 5
    s = F // m
    assert s >= 2
    E = s * m
    V = F - E
    assert 0 <= V < m
    if k % 2 == 0:
        J = 1
    else:
        J = [x for x in (1, 2) if (x * p - m) % 3 == 0][0]
    Ds, r = divmod(J * p - m, 3)
    assert r == 0
    dmin = max(6 * V - 66, -30)
    # least integer v0 with 12 v0 - p - s - 6V >= dmin
    v0 = -((-(dmin + p + s + 6 * V)) // 12)
    assert 12 * v0 - p - s - 6 * V >= dmin and 12 * (v0 - 1) - p - s - 6 * V < dmin
    if k % 2 == 0:
        v0 = -((-v0) // 3) * 3
    delta = 12 * v0 - p - s - 6 * V
    v2 = v0 - V
    if k % 2:
        i3 = pow(3, -1, p)
        h = (v0 * i3) % p
        z = (-(v2 + m) * i3) % p
    else:
        assert v0 % 3 == 0 and (p - v2 - m) % 3 == 0
        h = v0 // 3
        z = (p - v2 - m) // 3
        assert 0 <= h < p and 0 <= z < p
    k0, r0 = divmod(3 * h - v0, p)
    k2, r2 = divmod(v2 + m + 3 * z, p)
    assert r0 == 0 and r2 == 0
    beta = m * (m - 1) // 2
    a = (2 * alpha * p + 360) // 720      # nint(alpha p / 360) = floor(alpha p/360 + 1/2)
    c = (2 * gamma_p * p + 360) // 720
    if k % 2 == 0:
        while (a - k0) % 3:
            a += 1
        while (c - (1 - s - k2)) % 3:
            c += 1

    def div3(num):
        if k % 2:
            return (num * pow(3, -1, p)) % p
        r = num % p
        assert r % 3 == 0
        return r // 3

    T0 = div3(a - k0 - 3 * h * h)
    Ts = div3(1 - s - k2 - m * v2 - beta - c + 3 * z * z)
    base_num = -2 - m * v0 - beta - J - 6 * h * Ds
    Ti = [div3(base_num - 3 * (i - 1) * Ds * Ds) for i in range(1, s)]
    t = {1: 1, 2: 3, 3: 2}[k % 4]
    cstar = iroot(b ** t, 5)
    o = L - 3 - E
    assert o >= 0
    terms = [(L - 3, cstar * p * p), (E, h + p * T0), (0, z + p * Ts)]
    terms += [(E - i * m, Ds + p * Ti[i - 1]) for i in range(1, s)]
    n = repunit(b, E) + place_sum(terms, b)
    return n, {"j": j, "m": m, "F": F, "s": s, "E": E, "V": V, "J": J, "Dstar": Ds, "v0": v0, "delta": delta,
               "h": h, "z": z, "kappa0": k0, "kappa2": k2, "a": a, "c": c, "cstar": cstar, "o": o}


ROOTS = {
    "k05": (5, root_k5, "Checks.lean diverse_32"),
    "k06": (6, lambda: root_E(6, 13, 19), "C6C winners.out family E, P=13 t=19"),
    "k07": (7, lambda: root_E(7, 7, -100), "C6C winners.out family E, P=7 t=-100"),
    "k09a": (9, root_k9, "c6-perturb NOTES first k=9 formula"),
    "k09b": (9, lambda: root_k9(True), "c6-perturb NOTES second k=9 formula"),
    "k10": (10, root_k10, "c6-perturb NOTES k=10 formula"),
    "k11lb": (11, lambda: root_perturb(11), "c6-perturb check.py row 2 (lower bound)"),
    "k14lb": (14, lambda: root_perturb(14), "c6-perturb check.py row 3 (lower bound)"),
    "k15lb": (15, lambda: root_perturb(15), "c6-perturb check.py row 4 (lower bound)"),
    "k13": (13, lambda: root_C6M(13), "C6M PROOF §1"),
    "k17": (17, lambda: root_C6M(17), "C6M PROOF §1"),
    "k19": (19, lambda: root_C6M(19), "C6M PROOF §1"),
    "k27": (27, lambda: root_C6A(27), "C6A PROOF §1 canonical member"),
    "k29": (29, lambda: root_C6A(29), "C6A PROOF §1 canonical member"),
    "k30": (30, lambda: root_C6A(30), "C6A PROOF §1 canonical member"),
}
for _k in LUMEN:
    ROOTS["k%02d" % _k] = (_k, (lambda kk: (lambda: root_lumen(kk)))(_k), "c6-witnesses NOTES short certificate")


def describe(label, outdir):
    t0 = time.time()
    k, fn, src = ROOTS[label]
    n, params = fn()
    b = 2 ** k
    bound_exp = (b - 2) // 5 + 1
    bits = n.bit_length()
    hexs = format(n, "x")
    info = {
        "label": label, "k": k, "b": b, "source": src,
        "len_n": -(-bits // k), "n_bits": bits,
        "n_lt_bound": n.bit_length() <= k * bound_exp and n > 0,   # n < b^((b-2)/5+1) since b = 2^k
        "sha256_hex": hashlib.sha256(hexs.encode()).hexdigest(),
        "n_mod_1e9+7": n % 1000000007, "n_mod_1e9+9": n % 1000000009, "n_mod_2^61-1": n % (2 ** 61 - 1),
        "params": params,
    }
    if outdir:
        with open("%s/%s.bin" % (outdir, label), "wb") as fh:
            fh.write(n.to_bytes((bits + 7) // 8, "little"))
    info["build_s"] = round(time.time() - t0, 2)
    return n, info


if __name__ == "__main__":
    if sys.argv[1:] == ["list"]:
        print(" ".join(ROOTS))
        sys.exit()
    outdir = sys.argv[1]
    for lab in sys.argv[2:]:
        if lab == "xcheck":
            # the k = 9, 10 NOTES formulas against the (d, A, R, terms) rows of the same contribution
            print(json.dumps({"xcheck_k9": root_k9()[0] == root_perturb(9)[0],
                              "xcheck_k10": root_k10()[0] == root_perturb(10)[0]}), flush=True)
            continue
        _, info = describe(lab, outdir)
        print(json.dumps(info), flush=True)
