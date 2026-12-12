"""X12: one switch on REAL integers (base 8), own reduced design: Definition 6.1's shape (labels s,u,v,w,T; guard
Z; collision u+v+w = 3s - h; L0, a_c, X of Definition 2.8), with small searched codes and G from the separation
condition of Lemma 6.3 (G >= w + 4h + 3Z + 3P) using the actual (S2) w. Real digits of n^2, n^3 in both settings;
N(aligned) - N(separated) == d_c; lengths equal; real == count formula."""
import sys, os, time, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from cb import *
from x2_root import build

t0 = time.time()
b, q, M0, ctype = 8, 1, 1, int(sys.argv[1]) if len(sys.argv) > 1 else 5
I = build(b, q, M0, "ord", seed=41)
p, d, P, m = I["p"], I["d"], I["P"], I["m"]
L0 = d * d * ((p * p * pow(d * d, -1, b * b)) % (b * b) or b * b)
X = L0 ** 3
h = P
while b ** h <= 6 * X:
    h += P
ac = -(-ctype * b ** h // (6 * X))


# small codes
def ok(cs, cu, cv, cw, cT):
    lab = {"s": cs, "u": cu, "v": cv, "w": cw, "T": cT}
    seen = {}
    for k in range(4):
        for E in itertools.combinations_with_replacement("suvwT", k):
            c = sum(lab[x] for x in E)
            if c in seen and {seen[c], E} != {("s", "s", "s"), ("u", "v", "w")}:
                return False
            seen[c] = E
    return cT > max(cs, cu, cv, cw) and cw > 0


best = None
for cT in range(4, 60):
    for cs in range(1, cT):
        for cu in range(1, 3 * cs):
            for cv in range(cu + 1, 3 * cs):
                cw = 3 * cs - cu - cv
                if cw <= 0 or len({cs, cu, cv, cw, cT}) < 5:
                    continue
                if ok(cs, cu, cv, cw, cT):
                    best = (cs, cu, cv, cw, cT)
                    break
            if best: break
        if best: break
    if best: break
cs, cu, cv, cw, cT = best


def high(eta, w):
    Z = w + 2 * h + 3 * P
    G = P * (-(-(w + 4 * h + 3 * Z + 3 * P) // P))
    s, u, v, ww, T = G * cs, G * cu, G * cv, G * cw - h, G * cT
    Hp = {}
    for e, c in [(T, I["Atop"]), (u, L0), (v, L0), (ww, L0 * ac), (s - Z, L0), (s + eta, L0)]:
        Hp[e] = Hp.get(e, 0) + c
    return Hp, T, G, Z


# w from the actual coefficients (S2), iterate since w enters the positions only
w = h + 4 * P   # must exceed the designed-pair distance h + 3P (Lemma 2.9: w > l(K_sep))
for _ in range(6):
    Hp, T, G, Z = high(P, w)
    n, _ = root_poly(b, m, I["C"], I["Dm"], I["Hc"], Hp, 10 ** 9 * P, [3 * 10 ** 8 * P])
    n3 = pmul(pmul(n, n), n)
    s3, _ = merge_designed(sorted(n3.items()), w, b)
    amax = max(abs(c) for _, c in s3)
    w2 = h + 4 * P
    while b ** w2 <= 2 * d ** 3 * amax:
        w2 += P
    if w2 == w:
        break
    w = w2
Hp, T, G, Z = high(P, w)
Theta = 3 * T + 2 * w
x1 = P * (-(-Theta // P)) * 2
V = 3 * x1 + 2 * x1
V += (-V) % P
print(f"b=8 type c={ctype}: codes s,u,v,w,T = {best}; w={w} h={h} Z={Z} G={G} T={T} Theta={Theta} x1={x1} V={V} m={m}", flush=True)
res = {}
for eta in (P, 0):
    Hp, T_, _, _ = high(eta, w)
    n, _ = root_poly(b, m, I["C"], I["Dm"], I["Hc"], Hp, V, [x1])
    n2 = pmul(n, n); n3 = pmul(n2, n)
    s2, k2 = merge_designed(sorted(n2.items()), w, b)
    s3, k3 = merge_designed(sorted(n3.items()), w, b)
    assert (k2, k3) == (0, 1)
    N2f, L2f = Formula(b, d * d, P, w).count(s2)
    N3f, L3f = Formula(b, d ** 3, P, w).count(s3)
    nv = pval(n, b)
    c2, l2 = counts(nv * nv, b); c3, l3 = counts(nv ** 3, b)
    assert (c2, l2, c3, l3) == (N2f, L2f, N3f, L3f), "real != formula"
    res[eta] = ([x + y for x, y in zip(c2, c3)], l2, l3, len(digits(nv, b)))
    print(f"  eta={eta}: real == formula; n has {res[eta][3]} digits, cube {l3}  ({time.time()-t0:.0f}s)", flush=True)
diff = [x - y for x, y in zip(res[0][0], res[P][0])]
assert res[0][1:3] == res[P][1:3]
print(f"X12 {'PASS' if diff == dvec(b, ctype) else 'FAIL'}: N(aligned) - N(separated) = {diff}; d_{ctype} = {dvec(b, ctype)}; lengths equal")
