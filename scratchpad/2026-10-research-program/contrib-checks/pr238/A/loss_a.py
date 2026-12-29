"""Referee A, PR 238: exact_loss / alive_step / actual_change / sandwich / mutants, written from the Lean
definitions in LastHits.lean (history = fresh(d, 2*min(i,t)), fresh = nonzero and not among d[0..n-1]).
All paths over a small alphabet (legal and illegal). Exact rationals. Size limit CAP."""
from fractions import Fraction as Q
from itertools import product
import sys

CAP = 20_000_000
calls = 0


def tick():
    global calls
    calls += 1
    if calls > CAP:
        sys.exit("size limit reached")


def density(b, d):
    return 1 - Q(2 * d, b)


def center(b, weighted, w, due, i):
    r = w if weighted else Q(1)
    for t in due:
        r *= density(b, min(i, t) if weighted else i)
    return r


def in_history(d, i, t, x):
    n = 2 * min(i, t)
    return x != 0 and all(d[u] != x for u in range(n))


def alive(atom, due, d, i):
    tup, _ = atom
    return all(in_history(d, i, t, z) for z, t in zip(tup, due))


def hits(atom, due, d, i):
    tup, _ = atom
    return sum(1 for z, t in zip(tup, due) if i < t and (d[2 * i] == z or d[2 * i + 1] == z))


def value(atoms, due, d, i):
    return sum((m for a in atoms for m in [a[1]] if alive(a, due, d, i)), Q(0))


def run():
    b = 6               # letters 0..5 (p*R = 6)
    st = dict(paths=0, loss_checks=0, double_hit_atoms=0, positive_loss=0, illegal_paths=0,
              mut_twice_fail=0, mut_newcentre_fail=0, mut_newcentre_cannot=0, sandwich=0)
    for i in (0, 1, 2):
        L = 2 * (i + 1)
        for k in (0, 1, 2, 3):
            if i == 2 and k >= 2:
                continue
            # atoms: a fixed list WITH repeats (same tuple twice), tuples with internal repeats and zeros
            letters = range(b)
            tuples = list(product(letters, repeat=k))
            atoms = [(tuples[0], Q(1, 7)), (tuples[0], Q(1, 7))]          # a repeated tuple
            atoms += [(tuples[len(tuples) // 2], Q(1, 5)), (tuples[-1], Q(1, 4))]
            if k >= 2:
                atoms += [((3,) * k, Q(1, 10)), ((1, 2) + (5,) * (k - 2), Q(1, 10))]
            assert sum(m for _, m in atoms) <= 1
            dues = list(product(sorted({0, i, i + 1, i + 2, 50} | set(range(i + 1))), repeat=k))
            for d in product(letters, repeat=L):
                legal = all(d[u] != 0 and d[u] not in d[:u] for u in range(L))
                for due in dues:
                    tick()
                    st['paths'] += 1
                    st['illegal_paths'] += (not legal)
                    # alive_step, atom by atom
                    for a in atoms:
                        lhs = alive(a, due, d, i + 1)
                        rhs = alive(a, due, d, i) and hits(a, due, d, i) == 0
                        assert lhs == rhs, ("alive_step", i, d, due, a)
                    lost = sum((a[1] for a in atoms if alive(a, due, d, i) and hits(a, due, d, i) > 0), Q(0))
                    lost_twice = sum((a[1] * hits(a, due, d, i) for a in atoms if alive(a, due, d, i)), Q(0))
                    st['double_hit_atoms'] += sum(1 for a in atoms if alive(a, due, d, i) and hits(a, due, d, i) > 1)
                    vi, vi1 = value(atoms, due, d, i), value(atoms, due, d, i + 1)
                    assert vi - vi1 == lost, ("exact_loss", i, d, due)
                    st['loss_checks'] += 1
                    st['positive_loss'] += lost > 0
                    if vi - vi1 != lost_twice:
                        st['mut_twice_fail'] += 1
                    w = sum(m for _, m in atoms)
                    for weighted in (False, True):
                        ci, ci1 = center(b, weighted, w, due, i), center(b, weighted, w, due, i + 1)
                        dev_i, dev_i1 = vi - ci, vi1 - ci1
                        change = (ci - ci1) - lost
                        assert dev_i + change == dev_i1, "actual_change"
                        # mutant: the new centre used for the old membership test
                        dev_i_m = vi - ci1
                        if dev_i_m + change != dev_i1:
                            st['mut_newcentre_fail'] += 1
                        else:
                            st['mut_newcentre_cannot'] += 1
                        if 2 * (i + 1) <= b:
                            for j in range(i + 1):
                                nact = sum(1 for t in due if (not weighted) or i < t)
                                lin = Q(2) * nact * center(b, weighted, w, due, j) / (b * density(b, j))
                                bud = 4 * (w if weighted else 1) * nact * (k - 1) * (i + 1 - j) / Q(b * b)
                                s = lin - lost - change
                                assert 0 <= s <= bud, "sandwich"
                                st['sandwich'] += 1
    return st


def dev_eq_check():
    """dev z i d depends only on d[0 .. 2i-1]: perturb the later letters."""
    b, i, n = 6, 1, 0
    atoms = [((1, 2), Q(1, 2)), ((3, 3), Q(1, 4))]
    for due in product(range(4), repeat=2):
        for d in product(range(b), repeat=4):
            tick()
            base = value(atoms, due, d, i)
            for e in product(range(b), repeat=2):
                assert value(atoms, due, d[:2] + e, i) == base
            n += 1
    return n


def same_set():
    """My own count over check.py's signed parameter set (b=6, i=2, two atoms, three old prefixes)."""
    b, i = 6, 2
    count = twice = losses = 0
    for k in range(3):
        atoms = [(tuple(range(1, k + 1)), Q(1, 3)), (tuple(range(k, 0, -1)), Q(1, 6))]
        for due in product(range(i + 3), repeat=k):
            for old in ((4, 5, 4, 5), (3, 4, 1, 5), (1, 2, 3, 4)):
                for sq, cu in product(range(b), repeat=2):
                    tick()
                    d = old + (sq, cu)
                    lost = sum((a[1] for a in atoms if alive(a, due, d, i) and hits(a, due, d, i) > 0), Q(0))
                    assert value(atoms, due, d, i) - value(atoms, due, d, i + 1) == lost
                    twice += sum(1 for a in atoms if alive(a, due, d, i) and hits(a, due, d, i) > 1)
                    losses += lost > 0
                    count += 2 * 2
    return dict(signed_cases=count, positive_loss_paths=losses, double_hit_atoms=twice)


if __name__ == "__main__":
    print("same-set", same_set())
    print("loss", run())
    print("dev_eq cases", dev_eq_check())
    print("evaluations", calls)
