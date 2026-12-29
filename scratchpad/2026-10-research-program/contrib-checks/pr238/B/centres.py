"""Referee B, PR 238: the deterministic centre step, from the RECORDED definitions.

Record (C4.44 Notation and 3.2; C4.36 5): lambda_d = 1 - 2d/b; weighted target u_d = w prod_q lambda_min(d, d_q);
ordinary centre (C4.36 5, C4.48 flag false) lambda_d^k.  Record index: at the step i' - 1 -> i' only coordinates
with deadline >= i' move.  Here (notes' index) the step is i -> i+1, so the record's rule says: active iff d_q >= i+1.
a = k for the ordinary centre (C4.36 has no deadlines).  Exact rationals only.

Mode "grid": the same parameter ranges as the contributed check (to compare counts), plus my own mutants.
Mode "wide": b up to BMAX, deadlines from a representative set, for sharpness and mutant minimal cases.
"""
import sys
from fractions import Fraction as Q
from itertools import product
from math import prod

MAXCASES = 3_000_000          # size limit: stop with an error beyond this many (case, j) evaluations


def lam(b, d):
    return Q(b - 2 * d, b)


def u_rec(b, due, weighted, w, d, ord_respects=False):
    if not weighted:
        if ord_respects:                      # mutant M3: ordinary centre made to respect deadlines
            return prod((lam(b, min(d, t)) for t in due), start=Q(1))
        return lam(b, d) ** len(due)
    return w * prod((lam(b, min(d, t)) for t in due), start=Q(1))


def run(cases_iter, label):
    st = dict(cases=0, ij_cases=0, inactive=0, pos_err=0, ratio_fail=0, first_fail=0, block_fail=0,
              lower_fail=0, upper_fail=0)
    mut = dict(M1_dead_i_active=0, M2_a_eq_k=0, M3_ord_resp_vs_C448=0, M3_ord_resp_all_late=0,
               M4_half_const=0, M5_lower_reversed=0)
    mut_first = {}
    best = (Q(0), None)            # sharpness: max error/bound over cases with bound > 0
    for (b, i, k, due, weighted, w) in cases_iter:
        st['cases'] += 1
        W = w if weighted else Q(1)
        a = sum(t >= i + 1 for t in due) if weighted else k      # record's rule, shifted
        u = [u_rec(b, due, weighted, w, d) for d in range(i + 2)]
        r = lam(b, i + 1) / lam(b, i)
        if u[i + 1] != u[i] * r ** a:
            st['ratio_fail'] += 1
        loss = u[i] - u[i + 1]
        if not (0 <= loss <= W * Q(2 * a, b)):
            st['first_fail'] += 1
        # M1: a deadline equal to i counted as active (weighted only; ordinary has a = k anyway)
        if weighted:
            a1 = sum(t >= i for t in due)
            if u[i + 1] != u[i] * r ** a1:
                mut['M1_dead_i_active'] += 1
                mut['M1_times_(i+1)'] = mut.get('M1_times_(i+1)', 0) + (i + 1)
                mut_first.setdefault('M1', (b, i, k, due, str(w)))
            if u[i + 1] != u[i] * r ** k:
                mut['M2_a_eq_k'] += 1
                mut_first.setdefault('M2', (b, i, k, due, str(w)))
        else:
            # M3: ordinary centre respecting deadlines, compared with the C4.48 centre at depth i and i+1
            m3 = [u_rec(b, due, False, w, d, ord_respects=True) for d in (i, i + 1)]
            if m3 != [u[i], u[i + 1]]:
                mut['M3_ord_resp_vs_C448'] += 1
                mut_first.setdefault('M3', (b, i, k, due))
                if all(t >= i + 1 for t in due):
                    mut['M3_ord_resp_all_late'] += 1
        for j in range(i + 1):
            st['ij_cases'] += 1
            if st['ij_cases'] > MAXCASES:
                raise SystemExit("size limit reached")
            st['inactive'] += (a == 0)
            if not (0 <= u[j] - u[i] <= W * Q(2 * k * (i - j), b)):
                st['block_fail'] += 1
            lin = Q(2 * a) * u[j] / (b * lam(b, j))
            err = lin - loss
            bound = W * Q(4 * a * (k - 1) * (i + 1 - j), b * b) if k >= 1 else Q(0)
            # k = 0: the Lean budget has (k - 1) = -1 times a = 0, i.e. 0
            if err > 0:
                st['pos_err'] += 1
                mut['M5_lower_reversed'] += 1        # the reversed lower side err <= 0 fails here
                mut_first.setdefault('M5', (b, i, j, k, due, weighted, str(w)))
            if err < 0:
                st['lower_fail'] += 1
            if err > bound:
                st['upper_fail'] += 1
            if err > bound / 2:
                mut['M4_half_const'] += 1
                mut_first.setdefault('M4', (b, i, j, k, due, weighted, str(w)))
            if bound > 0 and err / bound > best[0]:
                best = (err / bound, (b, i, j, k, due, weighted, str(w)))
    print(label)
    print("  stats", st)
    print("  mutants (failures)", mut)
    for key in sorted(mut_first):
        print("  first failing case", key, mut_first[key])
    print("  sharpest err/bound", str(best[0]), float(best[0]), best[1])


def grid():
    for b in (6, 10, 13):
        for i in range(b // 2):
            for k in range(4):
                for due in product(range(i + 3), repeat=k):
                    for weighted, w in ((False, Q(1, 3)), (True, Q(0)), (True, Q(2, 3)), (True, Q(1))):
                        yield (b, i, k, due, weighted, w)


def wide(bmax):
    for b in range(2, bmax + 1):
        for i in range(0, b // 2):
            if 2 * (i + 1) > b:
                continue
            reps = sorted({0, i // 2, i, i + 1, i + 2, 10 ** 6})
            for k in range(5):
                for due in product(reps, repeat=k):
                    for weighted, w in ((False, Q(1)), (True, Q(0)), (True, Q(1, 3)), (True, Q(1))):
                        yield (b, i, k, due, weighted, w)


def sharp():
    # ordinary centre (= weighted with all deadlines late, W = 1): err/bound for large b, j = 0 and j = i
    for b in (100, 1000, 10000):
        for i in (1, 5, b // 10, b // 4, b // 2 - 1):
            for k in (2, 3, 4):
                for j in (0, i):
                    u = [lam(b, d) ** k for d in (j, i, i + 1)]
                    err = Q(2 * k) * u[0] / (b * lam(b, j)) - (u[1] - u[2])
                    bound = Q(4 * k * (k - 1) * (i + 1 - j), b * b)
                    print("  b=%d i=%d j=%d k=%d err/bound=%.6f" % (b, i, j, k, float(err / bound)))


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "sharp":
        sharp()
    elif mode == "grid":
        run(grid(), "GRID (contributor's ranges, my definitions)")
    else:
        run(wide(int(sys.argv[2])), "WIDE b <= " + sys.argv[2])
