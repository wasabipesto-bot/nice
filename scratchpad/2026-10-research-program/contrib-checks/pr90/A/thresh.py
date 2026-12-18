"""Referee A, PR 90: tightest decisive lines of the grid at M = 10^9, and the M below which each row fails
(bisection on the assumed lower bound M of m; every evaluation is the same directed computation as ledger.py)."""
import sys
import ledger as Lg
from ledger import Ctx, directions, project, bridge, solve, sharpened, BOX, STEP


def clear():
    Lg._parts_cache.clear()


def front_ok(g, M):
    clear()
    C = Ctx(M)
    out = []
    try:
        cap, mu = directions(C, g, out)
        A1, lam, worst = project(C, g, cap, out)
        ok = worst[0] < 1
        if ok and g in (3, 4):
            n, okb = bridge(C, g, cap, A1, lam, out)
            ok = okb
        return ok
    except (AssertionError, ZeroDivisionError, ValueError):
        return False


def grid_ok(g, M):
    clear()
    C = Ctx(M)
    q0, t0 = BOX[g]
    try:
        for q in range(1, q0 + 1):
            for t in range(STEP[g], t0 + 1, STEP[g]):
                if (g, q, t) == (4, 2, 2):
                    continue
                res, cap = solve(C, g, q, t)
                if res == 'open':
                    if g == 4 and t == 6 and q in (1, 3):
                        continue          # §6, bisected separately
                    return False
        return True
    except (AssertionError, ZeroDivisionError, ValueError):
        return False


def six_ok(q, d, M):
    clear()
    C = Ctx(M)
    try:
        ok, ratio = sharpened(C, q, d, [])
        return ok
    except (AssertionError, ZeroDivisionError, ValueError):
        return False


def bisect(fn, lo=10 ** 7, hi=10 ** 9):
    if not fn(hi):
        return None
    if fn(lo):
        return f"passes already at {lo}"
    while hi > lo * 1.002:
        mid = (lo + hi) // 2
        if fn(mid):
            hi = mid
        else:
            lo = mid
    return f"fails at {lo:.4e}, passes at {hi:.4e}"


if __name__ == '__main__':
    what = sys.argv[1]
    if what == 'tight':
        C = Ctx(10 ** 9)
        for g in (3, 4, 7, 8, 9):
            q0, t0 = BOX[g]
            for q in range(1, q0 + 1):
                for t in range(STEP[g], t0 + 1, STEP[g]):
                    if (g, q, t) != (4, 2, 2):
                        solve(C, g, q, t)
        dec = sorted([x for x in Lg.LINEQ if x[0] < 1], key=lambda z: -z[0])[:5]
        print("tightest decisive (12) steps: (max (val/mu)^2 over allowed directions, g, B1, test)")
        for x in dec:
            print("  ", x[0], x[1], x[2], [str(v) for v in x[3]])
        el = sorted(Lg.ELIM, reverse=True)[:5]
        print("largest eliminated (11) left sides vs M = 10^9 (lhs, g, Q, t, L, N, r):")
        for x in el:
            print("  ", x)
        print("tightest projection:", sorted(Lg.TIGHT, reverse=True)[:3], flush=True)
    elif what == 'front':
        for g in (3, 4, 7, 8, 9):
            print(f"front g={g}: {bisect(lambda M: front_ok(g, M))}", flush=True)
    elif what == 'six':
        for q in (1, 3):
            for d in (4, 8):
                print(f"§6 Q={q} d={d}: {bisect(lambda M: six_ok(q, d, M))}", flush=True)
    elif what == 'grid':
        for g in (3, 4, 7, 8, 9):
            print(f"grid g={g}: {bisect(lambda M: grid_ok(g, M))}", flush=True)
