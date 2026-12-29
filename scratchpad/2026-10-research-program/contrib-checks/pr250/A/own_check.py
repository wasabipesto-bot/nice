"""Referee A, PR 250: exact checks at R = 1 written from the recorded definitions (not from check.py).

Model (R = 1, b = p): a frozen legal history of j pairs uses 2j distinct nonzero letters; S = the other
p - 1 - 2j nonzero letters (s of them). The continued draw takes T = 2(n+1) letters, each uniform among the
letters of S not yet drawn (one bin, no cap: 20T <= 3p and u >= 3/4 are checked). Coordinates of an atom:
(deadline d, used_at) with used_at = None (letter in S) or the history pair index where the letter was used.
Alive at depth l: for every coordinate, letter nonzero and not among the first min(l, d) pairs.
Exact: enumerate the placements of the atom's fresh letters among the T new positions (or absent),
weight (s - f)_(T - placed) / (s)_T.
"""
import itertools
import sys
from fractions import Fraction as Q

sys.setrecursionlimit(100)
MAXT = 8  # size limit: at most 8 new letters, at most 4 coordinates


def ff(x, k):
    out = 1
    for t in range(k):
        out *= x - t
    return out


def K_of(n):
    T = 2 * (n + 1)
    return (8 * (Q(3, 2) ** T - 1) * T + 4 + 6 * n * n + 2 * n + 1) * Q(4, 3) ** (2 * n + 1)


def C_of(n):
    return 3 * n * (K_of(n) + 1) + 4 * n * n * (9 ** (n + 1) + n + 1)


def atom_law(p, j, n, coords):
    """Return dict of exact probabilities for one atom (list of (deadline, used_at))."""
    T = 2 * (n + 1)
    assert T <= MAXT and len(coords) <= 4
    i = j + n
    s = p - 1 - 2 * j
    fresh = [q for q, (d, ua) in enumerate(coords) if ua is None]
    alive_j = all(ua is None or ua >= min(j, d) for (d, ua) in coords)
    res = dict(alive_j=alive_j, loss=Q(0), ai=Q(0), ai1=Q(0), two=Q(0), over=Q(0), low=Q(0), up=Q(0))
    if not alive_j:
        return res
    total = ff(s, T)
    opts = [None] + list(range(T))
    for pl in itertools.product(opts, repeat=len(fresh)):
        used = [x for x in pl if x is not None]
        if len(set(used)) != len(used):
            continue
        wgt = Q(ff(s - len(fresh), T - len(used)), total)
        pos = {fresh[t]: pl[t] for t in range(len(fresh))}  # coordinate -> new position or None

        def alive(l):
            for q, (d, ua) in enumerate(coords):
                lim = 2 * (min(l, d) - j)  # new positions < lim are checked
                if q in pos and pos[q] is not None and pos[q] < lim:
                    return False
            return True

        a_i, a_i1 = alive(i), alive(i + 1)
        live = [q for q, (d, ua) in enumerate(coords) if d > i]
        sq, cu = 2 * n, 2 * n + 1
        hit = any(q in pos and pos[q] in (sq, cu) for q in live)
        first_loss = a_i and hit
        assert first_loss == (a_i and not a_i1)
        two = sum(1 for q in live for sl in (sq, cu) if a_i and q in pos and pos[q] == sl)
        over = sum(1 for q in live for q2 in live if q in pos and q2 in pos and pos[q] == sq and pos[q2] == cu)
        # Lean events, per live coordinate and slot
        low = up = 0
        for q in live:
            for sl in (sq, cu):
                if not (q in pos and pos[q] == sl):
                    continue
                avoid_all = all(not (q2 in pos and pos[q2] is not None and pos[q2] < 2 * n) for q2 in range(len(coords)))
                avoid_one = not (pos[q] < 2 * n)
                lo, ev, hi = int(avoid_all), int(a_i), int(avoid_one)
                assert lo <= ev <= hi
                low += lo
                up += hi
        assert first_loss <= two <= first_loss + over
        res['loss'] += wgt * first_loss
        res['ai'] += wgt * a_i
        res['ai1'] += wgt * a_i1
        res['two'] += wgt * two
        res['over'] += wgt * over
        res['low'] += wgt * low
        res['up'] += wgt * up
    return res


def lam(p, l):
    return 1 - Q(2 * l, p)


def run_case(p, j, n, atoms, weighted, label, mutate=None):
    """atoms: list of (weight, coords); coords share deadlines (same arity). Returns list of failures."""
    fails = []
    i = j + n
    T = 2 * (n + 1)
    b = p
    u = lam(p, j)
    s = p - 1 - 2 * j
    dues = [d for (d, _) in atoms[0][1]]
    a = len(dues)
    A = sum(1 for d in dues if d > i)
    D = max(abs(Q(s, p) - u), abs(Q(ff(s, n), p ** n) - u ** n))
    assert Q(3, 4) <= u <= 1 and 20 * T <= 3 * p and 2 * (i + 1) <= b and D <= Q(1, 10)
    K = K_of(n)
    laws = [(w, atom_law(p, j, n, c)) for (w, c) in atoms]
    Hj = sum(w for (w, L) in laws if L['alive_j'])
    loss = sum(w * L['loss'] for (w, L) in laws)
    assert loss == sum(w * (L['ai'] - L['ai1']) for (w, L) in laws)
    Acount = A
    lead_u = u
    factor = 2
    if mutate == 'factor1':
        factor = 1
    if mutate == 'A_all':
        Acount = a
    if mutate == 'ge_i':
        Acount = sum(1 for d in dues if d >= i)
    if mutate == 'no_u':
        lead_u = 1
    if mutate == 'fresh_expired':
        Hj = sum(w for (w, L), (_, c) in zip(laws, atoms) if L['alive_j'] and all(ua is None for (_, ua) in c))
    M = Q(factor * Acount) / (b * lead_u)
    E = 2 * Acount * K * (D + Q(1, p)) / (b * u) + 4 * Acount ** 2 * 9 ** (n + 1) / Q(b * b)
    if mutate == 'noA2':
        E = 2 * Acount * K * (D + Q(1, p)) / (b * u)
    ok_loss = abs(loss - M * Hj) <= E
    if not ok_loss:
        fails.append('expected_loss')
    # single hits and per-atom error (unmutated, informational)
    # centred
    wsum = sum(w for (w, _) in atoms)

    def centre(l):
        if weighted:
            out = wsum
            for d in dues:
                out *= lam(p, min(l, d))
            return out
        return lam(p, l) ** a

    dev = Hj - centre(j) if mutate != 'fresh_expired' else sum(w for (w, L) in laws if L['alive_j']) - centre(j)
    EZ = (centre(i) - centre(i + 1)) - loss
    amp = wsum if weighted else 1
    Aact = A if weighted else a
    B0 = 4 * amp * Aact * (a - 1) * (n + 1) / Q(b * b)
    Mtrue = Q(2 * A) / (b * u)
    aligned = weighted or all(d > i for d in dues)
    restore_ok = -E - B0 <= EZ + Mtrue * dev <= E
    DD = max(D, abs(dev))
    uni = None
    if DD <= Q(1, 10):
        uni = abs(EZ) <= C_of(n) * (DD + Q(1, p)) / b
    return dict(label=label, A=A, a=a, Hj=Hj, loss=loss, lead=Mtrue * Hj, E=E, ok_loss=ok_loss,
                aligned=aligned, restore_ok=restore_ok, uni=uni, EZ=EZ, bound=C_of(n) * (DD + Q(1, p)) / b,
                slack=(E - abs(loss - M * Hj)))


def main():
    out = []
    p = 10 ** 7 + 19
    for n in (1, 2, 3):
        i_of = lambda j: j + n
        for j in (2, p // 8 - n - 2):
            i = i_of(j)
            cases = {
                'active1': [(Q(1, 2), [(i + 1, None)])],
                'active2': [(Q(1, 2), [(i + 1, None), (i + 5, None)])],
                'mid_inside': [(Q(1, 2), [(j + 1, None), (i + 1, None)])],
                'deadline_eq_i': [(Q(1, 2), [(i, None), (i + 1, None)])],
                'expired_used': [(Q(1, 2), [(1, j - 1), (i + 1, None)])],
                'expired_fresh': [(Q(1, 2), [(1, None), (i + 1, None)])],
                'dead_at_j': [(Q(1, 2), [(i + 1, 0), (i + 1, None)])],
                'A_zero': [(Q(1, 2), [(i, None), (j, None)])],
                'two_atoms': [(Q(1, 2), [(i + 1, None), (j + 1, None)]), (Q(1, 4), [(i + 1, None), (j + 1, None)])],
            }
            if n >= 2:
                cases['three'] = [(Q(3, 4), [(j + 1, None), (i + 1, None), (i + 2, None)])]
            for name, atoms in cases.items():
                for weighted in (True, False):
                    r = run_case(p, j, n, atoms, weighted, name)
                    row = f"n={n} j={j} {name:14s} w={int(weighted)} A={r['A']} a={r['a']} loss_ok={r['ok_loss']} " \
                          f"restore_ok={r['restore_ok']} aligned={r['aligned']} uniform_ok={r['uni']} " \
                          f"loss/lead={float(r['loss']/r['lead']) if r['lead'] else 'lead0'} loss={float(r['loss']):.4e}"
                    pass
                    if r['aligned']:
                        assert r['ok_loss'] and r['restore_ok'] and r['uni'] is not False, row
                    else:  # ordinary centre with a deadline <= i: outside `aligned` (mutant of the hypothesis)
                        assert r['ok_loss'], row
                        row = "   mutant not-aligned " + row
                    out.append(row)
                for mut in ('factor1', 'A_all', 'ge_i', 'no_u', 'fresh_expired', 'noA2'):
                    r = run_case(p, j, n, atoms, True, name, mutate=mut)
                    out.append(f"   mutant {mut:13s} n={n} j={j} {name:14s} expected_loss holds={r['ok_loss']}")
    # cases with initial deviation exactly 0, so that uniform_drift's |dev| <= D is met with D of the bins/words
    for n in (1, 2, 3):
        for j in (2, p // 8 - n - 2):
            i = j + n
            lj = lam(p, j)
            # ordinary centre, all deadlines > i, one atom with weight lam_j^a
            for a_ in (1, 2, 3):
                coords = [(i + 1 + t, None) for t in range(a_)]
                r = run_case(p, j, n, [(lj ** a_, coords)], False, f'ord_dev0_a{a_}')
                assert r['aligned'] and r['ok_loss'] and r['restore_ok'] and r['uni'], r
                out.append(f"n={n} j={j} ord_dev0_a{a_} uniform_ok={r['uni']} |EZ|/bound={float(abs(r['EZ'])/r['bound']):.3e}")
            # ordinary centre with a deadline inside the block (not aligned): the mutant of the hypothesis
            coords = [(j + 1, None), (i + 1, None)]
            r = run_case(p, j, n, [(lj ** 2, coords)], False, 'ord_dev0_notaligned')
            out.append(f"   mutant not-aligned-dev0 n={n} j={j} restore_ok={r['restore_ok']} uniform_ok={r['uni']} "
                       f"|EZ|/bound={float(abs(r['EZ'])/r['bound']):.3e}")
            # weighted centre: a live atom and a dead atom, weights making dev = 0
            coords1 = [(j + 1, None), (i + 1, None)]
            coords2 = [(j + 1, 0), (i + 1, None)]
            Pi = lam(p, min(j, j + 1)) * lam(p, min(j, i + 1))
            w1 = Q(1, 2)
            w2 = w1 * (1 - Pi) / Pi
            r = run_case(p, j, n, [(w1, coords1), (w2, coords2)], True, 'wt_dev0')
            assert r['ok_loss'] and r['restore_ok'] and r['uni'], r
            out.append(f"n={n} j={j} wt_dev0 uniform_ok={r['uni']} |EZ|/bound={float(abs(r['EZ'])/r['bound']):.3e}")
    # sizes at n = 800
    n = 800
    K, C = K_of(n), C_of(n)
    for nm, v in (('K_800', K), ('C_800', C)):
        ip = v.numerator // v.denominator
        out.append(f"{nm}: {len(str(ip))} digits before the point; leading digits {str(ip)[:6]}")
    nine = 9 ** 801
    out.append(f"9^801: {len(str(nine))} digits; 4n^2 9^801 digits {len(str(4 * n * n * nine))}; "
               f"3n(K+1) digits {len(str((3 * n * (K + 1)).numerator // (3 * n * (K + 1)).denominator))}")
    print("\n".join(out))


if __name__ == '__main__':
    main()
