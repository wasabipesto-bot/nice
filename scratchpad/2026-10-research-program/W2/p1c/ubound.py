# ubound.py (W2/P1C): the proved valuation bound U_k(b) >= T_k(b) of P1-COMPOSITE.md, Theorem 3, evaluated exactly
# (Fractions) or in floating point.
#   U_k(b) = b^k * sum_v mu(v) * P1(v) * Pi(v),   Pi(v) = prod_{i=s(v)}^{k-1} (1 - (2i - sigma(v))/b)
# v = (v_p)_{p | b}, v_p = min(ord_p n, a_p k); mu = law of v for n uniform mod b^k; P1(v) = Pr(E_1 | v).
# t_p(v) = least i >= 1 with a_p i >= 2 v + 1 + 2[p=2]; t(v) = max_p t_p(v_p), except t = 1, sigma = 0 for the unit
# class v = 0 when b is odd or 3 does not divide b (cube lemma).  sigma(v) = 1 iff b even, v_2 = 0, and v is not that
# cube-lemma unit class.  s(v) = t(v) if sigma = 0, max(t(v), 2) if sigma = 1.  Pi = 1 when s(v) >= k.
# Usage: python3 ubound.py check   (exact, compares with a table of counts given on stdin: lines "b k T")
#        python3 ubound.py scan B  (float: max over 3 <= b <= B, 2 <= k <= L(b) of U_k / (T_1 prod) and U_k / ((b-2) prod))
import sys
from fractions import Fraction


def factor(b):
    f, p = {}, 2
    while p * p <= b:
        while b % p == 0:
            f[p] = f.get(p, 0) + 1
            b //= p
        p += 1
    if b > 1:
        f[b] = f.get(b, 0) + 1
    return f


def T1(b):
    s = 1
    for p, a in factor(b).items():
        s *= p ** (a // 2) + 1
    return b - s


def prime_states(p, a, k, one):
    """list of (v, mass, t_p, d_p, is_unit) with the tail v >= V lumped (t_p = k meaning >= k, d_p = 1)."""
    d2 = 1 if p == 2 else 0
    V = max(1, -(-(a * (k - 1) - 2 * d2) // 2), -(-a // 2))
    V = min(V, a * k)  # the cap; for V = a k the lump is the single capped state
    st = []
    for v in range(0, V):
        mass = (one - one / p) / one * (one / p) ** v if v < a * k else (one / p) ** (a * k)
        t = max(1, -(-(2 * v + 1 + 2 * d2) // a))
        if v == 0:
            d = (one / p) ** a / (one - one / p)
        else:
            d = one if 2 * v >= a else 0 * one
        st.append((v, mass, min(t, k), d, v == 0))
    st.append((V, (one / p) ** V, k, one, False))  # lump v >= V: t_p >= k, 2v >= a, v >= 1
    # sanity of the lump: every v >= V has t_p >= k and 2v >= a and v >= 1
    assert V >= 1 and 2 * V >= a and max(1, -(-(2 * V + 1 + 2 * d2) // a)) >= k
    return st


def U(b, k, one=1.0):
    """U_k(b) / b^k."""
    f = factor(b)
    primes = sorted(f)
    even = 2 in f
    three = 3 in f
    # Pi(s, sigma) for s = 1..k
    def Pi(s, sig):
        r = one
        for i in range(s, k):
            r *= (one - Fraction(2 * i - sig, b) if one != 1.0 else 1.0 - (2 * i - sig) / b)
        return r
    PiT = {(s, sig): Pi(s, sig) for s in range(1, k + 1) for sig in (0, 1)}
    states = {p: prime_states(p, f[p], k, one) for p in primes}

    def group_sum(filt2, sig, weighted):
        # sum over v with v_2 restricted by filt2 (None: no 2 in b) of prod mass * (prod d if weighted) * Pi(s, sig)
        W = {}
        for p in primes:
            arr = [0 * one] * (k + 1)
            for (v, m, t, d, u) in states[p]:
                if p == 2 and not filt2(v):
                    continue
                arr[t] += m * (d if weighted else one)
            cum = [0 * one] * (k + 1)
            run = 0 * one
            for j in range(1, k + 1):
                run += arr[j]
                cum[j] = run
            W[p] = cum
        tot = 0 * one
        prev = 0 * one
        for j in range(1, k + 1):
            cur = one
            for p in primes:
                cur *= W[p][j]
            s = max(j, 2) if sig else j
            tot += (cur - prev) * PiT[(s, sig)]
            prev = cur
        return tot

    if not even:
        res = group_sum(None, 0, False) - group_sum(None, 0, True)
    else:
        res = group_sum(lambda v: v >= 1, 0, False) - group_sum(lambda v: v >= 1, 0, True)
        res += group_sum(lambda v: v == 0, 1, False) - group_sum(lambda v: v == 0, 1, True)
    # the all-unit class v = 0
    mass0, d0 = one, one
    for p in primes:
        st0 = states[p][0]
        mass0 *= st0[1]
        d0 *= st0[3]
    P10 = one - d0
    if even and not three:
        # it was counted above with sigma = 1, s = max(t, 2); replace by the cube lemma: sigma = 0, s = 1
        t0 = max(st[0][2] for st in states.values())
        res -= mass0 * P10 * PiT[(max(t0, 2), 1)]
        res += mass0 * P10 * PiT[(1, 0)]
    return res


def prodfrom1(b, k):
    r = 1
    for i in range(1, k):
        r *= (b - 2 * i)
    return r


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "check":
        bad = 0
        n = 0
        for line in sys.stdin:
            bb, kk, tt = map(int, line.split())
            if kk < 1 or 2 * kk > bb:
                continue
            if kk == 1:
                ok = (tt == T1(bb))
                print(bb, kk, tt, "T1-formula", T1(bb), "OK" if ok else "FAIL")
                bad += not ok
                n += 1
                continue
            u = U(bb, kk, Fraction(1)) * Fraction(bb) ** kk
            ok = u >= tt
            bad += not ok
            n += 1
            print(bb, kk, tt, "U=%.6g" % float(u), "U/T=%.6f" % float(u / tt) if tt else "T=0",
                  "U/(T1 prod)=%.6f" % float(u / (T1(bb) * prodfrom1(bb, kk))) if T1(bb) else "", "OK" if ok else "FAIL")
        print("checked", n, "failures", bad)
    elif mode == "scan":
        B = int(sys.argv[2])
        b0 = int(sys.argv[3]) if len(sys.argv) > 3 else 3
        worstB, worstA = (0, 0, 0), (0, 0, 0)
        for b in range(b0, B + 1):
            L = (b + 3) // 5
            t1 = T1(b)
            if t1 <= 0:
                continue
            fb = factor(b)
            for k in range(2, L + 1):
                u = U(b, k)  # / b^k
                denB = t1 / b
                denA = (b - 2) / b
                for i in range(1, k):
                    denB *= (1 - 2 * i / b)
                    denA *= (1 - 2 * i / b)
                qB, qA = u / denB, u / denA
                if qB > worstB[0]:
                    worstB = (qB, b, k)
                if qA > worstA[0]:
                    worstA = (qA, b, k)
            if b % 500 == 0 or b == B:
                print("b<=%d worst U/(T1 prod)=%.6f at b=%d k=%d; worst U/((b-2) prod)=%.6f at b=%d k=%d"
                      % (b, worstB[0], worstB[1], worstB[2], worstA[0], worstA[1], worstA[2]), flush=True)
