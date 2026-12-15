# Writes root specs for c6mid.c: line 1 "k L E m nterms", then "pos value" lines (n = sum value*b^pos + (b^E-1)/p).
# For C6A (k = 27) also a formula file with the per-row digit parameters of C6A Lemmas 4.1/4.3, for two window
# choices: C6A's 9/6 (per third) and F6A's uniform 12/8 (rowsC / rowsS). Light (seconds), standard library only.
import sys, os
R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
sys.path.insert(0, os.path.join(R, 'C6A')); sys.path.insert(0, os.path.join(R, 'C6M'))
import c6a_lib as A6
import c6m_lib as M6
OUT = sys.argv[1] if len(sys.argv) > 1 else 'specs'
os.makedirs(OUT, exist_ok=True)


def write(name, k, L, E, m, terms):
    with open(os.path.join(OUT, name + '.spec'), 'w') as f:
        f.write('%d %d %d %d %d\n' % (k, L, E, m, len(terms)))
        for pos, v in terms:
            assert 0 <= v < 1 << 127 and 0 <= pos
            f.write('%d %d\n' % (pos, v))


# --- C6A canonical root at k = 27 (j = 8) ---
P = A6.setup(27, 8, a_num=16, c_num=28, den=360)
k, p, L, E, s, m = P['k'], P['p'], P['L'], P['E'], P['s'], P['m']
terms = [(L - 3, P['cstar'] * p * p)] + [(E - i * m, A6.Hcoef(P, i) + p * A6.Tcoef(P, i)) for i in range(s + 1)]
write('c6a27', k, L, E, m, terms)


def uniform_excl(w, offs):
    X = set(range(m - w, m))
    for off in offs:
        for d in range(w):
            X.add((m - 1 - off - d) % m)
    return X


rho, rho2 = P['o'] % m, (2 * P['o']) % m
for tag, w2, w3, uni in (('w96', 6, 9, False), ('w128', 8, 12, True)):
    with open(os.path.join(OUT, 'c6a27_%s.formula' % tag), 'w') as f:
        st = (m + 2 * P['Ds']) % p
        y10 = (A6.predicted_W2(P, s) // p) % p
        f.write('%d %d %d %d %d %d\n' % (s, m, E, (2 * P['h']) % p, st, y10))
        for a_ in range(3):
            u, v, w0, lam = A6.third_consts(P, a_)
            X = uniform_excl(w3, [rho, rho2]) if uni else A6.excluded_rows(P, 3, a_, w3)
            f.write('C %d %d\n' % (a_, lam))
            for r in range(m):
                X1 = (v + r * u) % p
                phi = r * v + (r * (r - 1) // 2) * u + (v + r * u) // p
                x = (w0 + phi) % p
                theta = p - X1 - (1 if u + X1 >= p else 0)
                f.write('%d %d %d\n' % (0 if r in X else 1, x, theta))
        for h_ in range(2):
            X = uniform_excl(w2, [rho]) if uni else A6.excluded_rows(P, 2, h_, w2)
            f.write('S %d\n' % h_)
            f.write(' '.join('0' if r in X else '1' for r in range(m)) + '\n')

# --- block-formula witnesses (contributed, PR 6), rows as checked in contrib-checks/pr6/rows.txt ---
for line in open(os.path.join(R, 'contrib-checks', 'pr6', 'rows.txt')):
    kk, mm, ss, f_, Aa, Bb, Dl, Mm, Cc, Dc = map(int, line.split())
    b = 1 << kk; pp = b - 1; LL = (b + 3) // 5; EE = ss * mm
    t = [(LL - 3, f_ * pp * pp), (EE, Aa), (0, Cc)]
    for i in range(1, ss):
        c = (Bb + (i - 1) * Dl) % Mm
        assert c < b ** mm
        t.append((EE - i * mm, c))
    write('blk%d' % kk, kk, LL, EE, mm, t)

# --- C6M roots at k = 17, 19: n = H b^E + (b^E - 1)/p + tau ---
for kk in (17, 19):
    Q = M6.params(kk)
    write('c6m%d' % kk, kk, Q['L'], Q['E'], 0, [(Q['E'], Q['H']), (0, Q['tau'])])
    assert M6.root(Q) == Q['H'] * (1 << kk * Q['E']) + ((1 << kk * Q['E']) - 1) // Q['p'] + Q['tau']
print('ok')
