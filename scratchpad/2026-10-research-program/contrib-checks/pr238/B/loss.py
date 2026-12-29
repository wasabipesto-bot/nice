"""Referee B, PR 238: the actual test across one step, from the RECORDED definitions.

Record: C4.44 Notation: H_d = mass on tuples with letter q in S_min(d, d_q); S_e = nonzero letters not among the
first e pairs; C4.47 path order: pairs listed square then cube, so depth e has used path[0 : 2e] and the step
i -> i+1 adds path[2i] (square) and path[2i+1] (cube).  Tests: per-coordinate deadlines shared by all atoms
(C4.48 Family.Test), atoms may repeat, may contain 0 or repeated letters, weights >= 0 with sum <= 1.
Checked: H_i - H_(i+1) = L_i (L_i = mass of atoms alive at i with some coordinate of deadline >= i+1 equal to a new
letter); H_i depends only on path[0:2i]; delta_i + Z = delta_(i+1) with Z = (u_i - u_(i+1)) - L_i for both centres;
the sandwich linear - L - Z in [0, budget].  Mutants: double hit counted twice; deadline = i active in the hit;
new centre used for the old test.
"""
import sys
from fractions import Fraction as Q
from itertools import product
from math import prod

MAXEVAL = 40_000_000     # size limit on (path, family, atom) evaluations


def lam(b, d):
    return Q(b - 2 * d, b)


def centre(b, due, weighted, w, d):
    if weighted:
        return w * prod((lam(b, min(d, t)) for t in due), start=Q(1))
    return lam(b, d) ** len(due)


class Ctr(dict):
    def inc(self, key, n=1):
        self[key] = self.get(key, 0) + n


C = Ctr()
FIRST = {}
EVAL = [0]


def alive(tup, due, path, d):
    return all(z != 0 and z not in path[:2 * min(d, t)] for z, t in zip(tup, due))


def one(b, i, path, due, atoms, centres_too=True):
    EVAL[0] += len(atoms)
    if EVAL[0] > MAXEVAL:
        raise SystemExit("size limit reached")
    new = (path[2 * i], path[2 * i + 1])
    Hi = sum((m for tup, m in atoms if alive(tup, due, path, i)), Q(0))
    Hn = sum((m for tup, m in atoms if alive(tup, due, path, i + 1)), Q(0))
    L = Q(0); L2 = Q(0); L1 = Q(0)
    for tup, m in atoms:
        if not alive(tup, due, path, i):
            continue
        hits = sum(1 for z, t in zip(tup, due) if t >= i + 1 and z in new)
        hits_m1 = sum(1 for z, t in zip(tup, due) if t >= i and z in new)
        if hits:
            L += m
            L2 += m * hits
        if hits > 1:
            C.inc('double_hit_atoms')
        if hits_m1:
            L1 += m
    C.inc('loss_cases')
    if Hi - Hn != L:
        C.inc('LOSS_FAIL'); FIRST.setdefault('LOSS_FAIL', (b, i, path, due))
    C.inc('positive_loss', L > 0)
    if L2 != Hi - Hn:
        C.inc('mut_double_twice_fails'); FIRST.setdefault('double_twice', (b, i, path, due, atoms[:3]))
    if L1 != Hi - Hn:
        C.inc('mut_dead_i_hit_fails'); FIRST.setdefault('dead_i_hit', (b, i, path, due))
    # H_i depends only on the shared letters path[0:2i]
    alt = path[:2 * i] + (0, 0) + path[2 * i + 2:]
    if sum((m for tup, m in atoms if alive(tup, due, alt, i)), Q(0)) != Hi:
        C.inc('SHARED_FAIL')
    if not centres_too:
        return
    w = sum((m for _, m in atoms), Q(0))
    for weighted in (False, True):
        ui, un = centre(b, due, weighted, w, i), centre(b, due, weighted, w, i + 1)
        Z = (ui - un) - L
        di, dn = Hi - ui, Hn - un
        C.inc('signed_cases', 2)          # both signs: sigma t delta, identity is sign-independent
        if di + Z != dn:
            C.inc('CHANGE_FAIL')
        if (Hi - un) + Z != dn:
            C.inc('mut_new_centre_old_test_fails', 2)
        a = sum(t >= i + 1 for t in due) if weighted else len(due)
        W = w if weighted else Q(1)
        k = len(due)
        for j in range(i + 1):
            lin = Q(2 * a) * centre(b, due, weighted, w, j) / (b * lam(b, j))
            bud = W * Q(4 * a * max(k - 1, 0) * (i + 1 - j), b * b)
            x = lin - L - Z
            C.inc('sandwich_cases')
            if not (0 <= x <= bud):
                C.inc('SANDWICH_FAIL'); FIRST.setdefault('SANDWICH_FAIL', (b, i, j, path, due, weighted))


def contrib_ranges():
    """The contributor's signed() ranges, evaluated with my definitions (counts only)."""
    b, i = 6, 2
    for k in range(3):
        atoms = ((tuple(range(1, k + 1)), Q(1, 3)), (tuple(range(k, 0, -1)), Q(1, 6)))
        for due in product(range(i + 3), repeat=k):
            for old in ((4, 5, 4, 5), (3, 4, 1, 5), (1, 2, 3, 4)):
                for sq, cu in product(range(b), repeat=2):
                    one(b, i, old + (sq, cu), due, atoms)


def full(b, imax, kmax):
    letters = range(b)
    for i in range(imax + 1):
        if 2 * (i + 1) > b:
            break
        paths = list(product(letters, repeat=2 * (i + 1)))
        for k in range(kmax + 1):
            tuples = list(product(letters, repeat=k))
            # family: every k-tuple (repeats, zeros) once, plus the first tuple repeated; weights sum to 1
            atoms = [(t, Q(1, len(tuples) + 1)) for t in tuples] + [(tuples[0], Q(1, len(tuples) + 1))]
            for due in product(range(i + 3), repeat=k):
                for path in paths:
                    one(b, i, path, due, atoms)


if __name__ == "__main__":
    if sys.argv[1] == "contrib":
        contrib_ranges()
    else:
        full(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
    print(sys.argv[1:], dict(sorted(C.items())))
    for key in sorted(FIRST):
        print("first", key, FIRST[key])
