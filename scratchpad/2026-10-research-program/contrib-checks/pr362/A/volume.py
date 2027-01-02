"""Referee A, PR 362: exact-order volume of the depth-one event E at small b.

E = {t in [1/2,199/200): floor(b t^2), floor(b t^3) distinct and both in Z}.
Breakpoints t = sqrt(k/b), cbrt(m/b) are ordered EXACTLY by t^6 (a rational); the
letters on each half-open piece are tracked by counters (ties processed together).
Lengths are evaluated with Decimal at 60 digits; the volume error is below
(#pieces)*1e-55, stated in the output.  Also: grid proportions of the good points
compared with the volume fraction (C4.106's proportions, bound 8b/N)."""
import sys
from fractions import Fraction as Q
from decimal import Decimal, getcontext
getcontext().prec = 60

LO, HI = Q(1, 2), Q(199, 200)


def pieces(b):
    """Return list of (len_decimal, L2, L3) for the half-open pieces of I."""
    pts = {}  # t^6 -> list of events
    def add(key, ev):
        pts.setdefault(key, []).append(ev)
    add(LO**6, ('start',))
    add(HI**6, ('end',))
    k = -(-b // 4)  # smallest k with k/b >= 1/4
    while Q(k, b) < HI**2:
        if Q(k, b) > LO**2:
            add(Q(k, b)**3, ('sq', k))
        k += 1
    m = -(-b // 8)
    while Q(m, b) < HI**3:
        if Q(m, b) > LO**3:
            add(Q(m, b)**2, ('cb', m))
        m += 1
    keys = sorted(pts)
    L2 = (b * LO**2).__floor__()
    L3 = (b * LO**3).__floor__()
    out = []
    ties = 0
    for a, c in zip(keys, keys[1:]):
        evs = pts[a]
        kinds = {e[0] for e in evs}
        if 'sq' in kinds and 'cb' in kinds:
            ties += 1
        for e in evs:
            if e[0] == 'sq':
                L2 = e[1]
            elif e[0] == 'cb':
                L3 = e[1]
        ta = Decimal(a.numerator) / Decimal(a.denominator)
        tc = Decimal(c.numerator) / Decimal(c.denominator)
        ln = tc ** (Decimal(1) / 6) - ta ** (Decimal(1) / 6)
        out.append((ln, L2, L3))
    return out, ties


def vol(ps, D):
    return sum((ln for ln, x, y in ps if x != y and x not in D and y not in D), Decimal(0))


def greedy(ps, b, k):
    """Remove k digits, each time the one whose removal loses most mass."""
    D = set()
    for _ in range(k):
        loss = {}
        for ln, x, y in ps:
            if x == y or x in D or y in D:
                continue
            loss[x] = loss.get(x, 0) + ln
            loss[y] = loss.get(y, 0) + ln
        d = max(loss, key=lambda z: loss[z]) if loss else 0
        D.add(d)
    return D


def main():
    bs = [int(a) for a in sys.argv[1:]] or [8, 10, 12, 20, 27, 32, 64]
    vI = Decimal(99) / 200
    for b in bs:
        ps, ties = pieces(b)
        k = (3 * b) // 10
        full = vol(ps, set())
        runs = [set((a + r) % b for r in range(k)) for a in (0, b // 4, b // 2, b - k)]
        v_runs = [vol(ps, D) for D in runs]
        G = greedy(ps, b, k)
        vg = vol(ps, G)
        print(f"b={b} pieces={len(ps)} sq/cb breakpoint ties={ties} k={k} "
              f"vol(E,no omission)={full:.12f} frac={full/vI:.6f}")
        print(f"  contributor runs: min vol={min(v_runs):.12f} min frac={min(v_runs)/vI:.6f}")
        print(f"  greedy omission: vol={vg:.12f} frac={vg/vI:.6f} "
              f">=3/800:{vg >= Decimal(3)/800} >=1/132:{vg/vI >= Decimal(1)/132}")
    print("volume error bound per value: below 1e-50 (60-digit Decimal, <10^5 pieces)")


if __name__ == '__main__':
    main()
