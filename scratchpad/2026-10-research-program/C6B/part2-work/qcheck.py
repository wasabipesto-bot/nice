# qcheck.py: the conditions (Q) of PROOF-PART2.md and the bounds of Lemma 8, exactly (Fractions), for the canonical
# member of every odd k in [k1, k2] (canonical j: the j of Part 1 Lemma 1 with b/216 <= m^3 < 512 b/27).
# Parameters recomputed here from the definitions of Part 1 section 1 (independent of br.py except as a cross-check).
import sys
from fractions import Fraction as Fr

def canon_j(k):
    b = 1 << k; p = b - 1
    js = [j for j in range(3, k) if (p - 6 * (1 << (k - j))) % 5 == 0 and p - 6 * (1 << (k - j)) > 0
          and 216 * (5 << j) ** 3 >= b and 27 * (5 << j) ** 3 < 512 * b]
    assert len(js) <= 1
    return js[0] if js else None

def params(k, j):
    b = 1 << k; p = b - 1; m = 5 << j
    F = (p - 6 * (1 << (k - j))) // 5; s = F // m; E = s * m; V = F - E
    e0 = s + 3 * V
    while e0 % 3 != 2: e0 += 1
    e2 = e0 - 3 * V
    L = (b + 3) // 5; o = L - 3 - E
    return dict(b=b, p=p, m=m, F=F, s=s, E=E, V=V, e0=e0, e2=e2, L=L, o=o)

def check(k, jforce=None):
    j = canon_j(k) if jforce is None else jforce
    if j is None: return None
    P = params(k, j); b, p, m, s, E, V, o = P['b'], P['p'], P['m'], P['s'], P['E'], P['V'], P['o']
    U = Fr(p, 180)
    C2 = lambda x: Fr(x * (x - 1), 2)
    kap0 = (m - 1) * (V + Fr(2, 3)) - Fr(V, 3) + C2(m - 1)
    kap2 = (m - 1) * (Fr(m, 2) - Fr(1, 3)) - Fr(V, 3)
    kap1 = (m - 1) * (V + Fr(4, 3)) - Fr(2 * V, 3) + (m - 1) * (m - 2)
    bm = Fr(b, m)
    Q = {}
    Q['Q0'] = 4 * s + 2 * m * m <= 30 * U and kap1 + Fr(10 * s, 3) < 36 * U
    Q['W0'] = s >= Fr(2 * o + 6, m) + 1
    Q['W1'] = Fr(11 * s, 9) + m + 2 <= U
    Q['W2'] = kap0 + 2 <= 2 * U
    Q['W3'] = Fr(8 * s, 9) + kap2 + m <= U
    Q['V1'] = Fr(68 * s, 9) + 3 * m + 1 <= 4 * U
    Q['V2'] = Fr(8 * s, 3) + kap2 + 1 <= 12 * U
    Q['V3'] = Fr(8 * s, 9) + kap0 + m + 1 <= 12 * U
    Q['V5'] = Fr(34 * s, 9) + 4 * bm <= 8 * U
    # sanity of the simplifications used in the text
    Q['kap0<=1.5m^2'] = kap0 <= Fr(3, 2) * m * m
    Q['kap2<=m^2/2'] = kap2 <= Fr(1, 2) * m * m
    Q['kap1<=2m^2'] = kap1 <= 2 * m * m
    Q['o<=6b/m+V-11/5'] = o <= 6 * bm + V - Fr(11, 5)
    Q['E=36U-6b/m-V'] = E == 36 * U - 6 * bm - V
    tau = Fr(30 * b, m * p) + Fr(5 * m, p)
    A1x = 4 * E - 54 * s - 2 * o - 3 * m - 3                                      # Lemma 8(a), exact form
    A1b = Fr(4 * b, 5) - 36 * bm - 54 * s - 9 * m + 6                               # its b-form
    A2b = Fr(9 * b, 10) - 30 * bm - Fr(326, 3) * s - (6 + Fr(9, 4) / (1 - tau)) * m * m - Fr(29, 2) * m + Fr(13, 5)
    def per23(x):  # x / b^(2/3) as a float, for huge b
        q = 2 * k // 3; return float(Fr(x) / (1 << q)) * 2.0 ** (q - 2 * k / 3.0)
    return dict(k=k, j=j, m=m, s=s, V=V, ok_A1=all(Q[x] for x in ['Q0', 'W0', 'W1', 'W2', 'W3']),
                ok_A2=all(Q[x] for x in ['Q0', 'V1', 'V2', 'V3', 'V5']), facts=all(Q[x] for x in Q if not x[0] in 'QWV'),
                Q=Q, A1=A1x, A1b=A1b, A2b=A2b,
                c1=per23(Fr(4 * b, 5) - min(A1x, A1b)), c2=per23(Fr(9 * b, 10) - A2b),
                A1_over_b=float(Fr(A1x, b)), A2_over_b=float(A2b / b), tau=float(tau), x=m / 2.0 ** (k / 3.0))

if __name__ == "__main__":
    k1, k2 = int(sys.argv[1]), int(sys.argv[2])
    worst1 = worst2 = 0
    for k in range(k1 | 1, k2 + 1, 2):
        r = check(k)
        if r is None: print(k, "no canonical member"); continue
        if k <= 61 or not (r['ok_A1'] and r['ok_A2'] and r['facts']):
            bad = [x for x, v in r['Q'].items() if not v]
            print("k=%d j=%d m=%d s=%d V=%d x=%.3f okA1=%s okA2=%s facts=%s fails=%s A1/b=%.5f A2/b=%.5f c1=%.1f c2=%.1f tau=%.4f"
                  % (k, r['j'], r['m'], r['s'], r['V'], r['x'], r['ok_A1'], r['ok_A2'], r['facts'], bad,
                     r['A1_over_b'], r['A2_over_b'], r['c1'], r['c2'], r['tau']))
        if k >= 31:
            worst1 = max(worst1, r['c1']); worst2 = max(worst2, r['c2'])
    print("max over 31 <= k <= %d of (4b/5 - A1 bound)/b^(2/3) = %.2f, of (9b/10 - A2 bound)/b^(2/3) = %.2f" % (k2, worst1, worst2))
