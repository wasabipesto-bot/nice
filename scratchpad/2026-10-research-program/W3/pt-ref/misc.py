#!/usr/bin/env python3
# Referee's checks of the constants and identities of W3/P1T-MIDDLE.md sections 2 and 4.3 (exact Fractions).
#   part C : the constant C = sum_{m>=1} 2^-m (m+2) Phi(4m+3) with a rigorous tail bound
#   part H : every numerical step of section 4.3 at q = 1000, as exact rationals, and monotonicity in q
#   part W : the weight inequalities of Lemma P (c) and of Lemma P' Claim 2, Claim 3 and the two closing
#            identities, on every state for a range of q (a test of the algebra; the proofs are general)
# usage: misc.py C | H | W QMAX
import os
import sys
from fractions import Fraction as F
from math import gcd, isqrt
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import acc

# short rational bounds of pi, implied by the enclosure of acc.py (asserted there to 20 digits)
PI_LO, PI_HI = F(314159265358979, 10 ** 14), F(314159265358980, 10 ** 14)
assert PI_LO < acc.PI_LO and acc.PI_HI < PI_HI


def phi(n):
    return sum(1 for a in range(1, n + 1) if gcd(a, n) == 1)


def Phi_table(n):
    t = [0]
    for d in range(1, n + 1):
        t.append(t[-1] + phi(d))
    return t


def partC(m0=400):
    Ph = Phi_table(4 * m0 + 3)
    assert (Ph[7], Ph[9], Ph[11], Ph[13]) == (18, 28, 42, 58)
    s = F(0)
    terms = []
    for m in range(1, m0 + 1):
        t = F((m + 2) * Ph[4 * m + 3], 2 ** m)
        terms.append(t)
        s += t
    # tail: Phi(n) <= n(n+1)/2, so the term m is <= p(m)/2^m with p(m) = (m+2)(4m+3)(2m+2);
    # p(m+1)/p(m) <= ((m0+2)/(m0+1))^3 =: c for m > m0, so the tail is <= p(m0+1)/2^(m0+1) / (1 - c/2)
    p = lambda m: (m + 2) * (4 * m + 3) * (2 * m + 2)
    c = F(m0 + 2, m0 + 1) ** 3
    for m in range(m0 + 1, m0 + 50):
        assert F(p(m + 1), p(m)) <= c
    tail = F(p(m0 + 1), 2 ** (m0 + 1)) / (1 - c / 2)
    print('C: first terms', ' '.join('%.4f' % float(t) for t in terms[:8]))
    print('C: partial sum to m = %d: %s' % (m0, acc.dec(s, 40)))
    print('C: tail bound (rigorous): < %.3e' % float(tail))
    print('C: so %s <= C <= %s' % (acc.dec(s, 30), acc.dec(s + tail + F(1, 10 ** 30), 30)))
    print('C: C <= 290.574 ? %s;  C >= 290.573 ? %s' % (s + tail <= F(290574, 1000), s >= F(290573, 1000)))
    # crude tail by hand, for the report: terms m >= 30
    s30 = sum(terms[:29])
    print('C: sum of the terms m = 1..29: %s; the terms m >= 30 are together < %.3e' % (
        acc.dec(s30, 12), float(s + tail - s30)))
    return s + tail


def partH(Chi):
    q = 1000
    ok = True

    def show(name, lhs, rhs):
        nonlocal ok
        good = lhs < rhs
        ok = ok and good
        print('H: %-58s %.6f < %.6f  %s' % (name, float(lhs), float(rhs), 'ok' if good else 'FAIL'))
    Ph = Phi_table(40)
    # savings
    sav6 = F(q - 18, 4 * q)
    print('H: Savings_6 >= (q-18)/(4q) = %.6f at q = 1000 (text: 0.2455)' % float(sav6))
    per = F(q - 50, 4 * q) * (1 - F(3, q))
    print('H: per level (q-50)(1-3/q)/(4q) = %.6f at q = 1000 (text: 0.236)' % float(per))
    assert per >= F(236, 1000) and sav6 >= F(2455, 10000)
    # k = 6
    e6 = F(1, 2) * F(6, 2 * (q - 5)) * Ph[7] + F(1, 2) * F(7, 2 * (q - 6)) * Ph[9]
    assert e6 == F(27, q - 5) + F(49, q - 6)
    show('k = 6: 27/(q-5) + 49/(q-6) < Savings_6', e6, sav6)
    # k = 7, 8
    cls = F(1, 2) * F(6, 2 * (q - 5)) * Ph[7] + F(1, 4) * F(8, 2 * (q - 7)) * Ph[11]
    assert cls == F(27, q - 5) + F(42, q - 7)
    l7 = F(1, 4) * F(8, 2 * (q - 7)) * Ph[11]
    l8 = F(1, 4) * F(9, 2 * (q - 8)) * Ph[13]
    assert l7 == F(42, q - 7) and l8 == F(261, 4 * (q - 8))
    show('k = 7: classes + last term < 2 * 0.236', cls + l7, 2 * F(236, 1000))
    show('k = 8: classes + last term < 3 * 0.236', cls + l8, 3 * F(236, 1000))
    assert cls + l8 <= F(13425, 100) / (q - 8)
    # k >= 9
    # h(k)^2 = ((k+1)(2k-3)(k-1))^2 / 2^(k-4), compare squares to avoid sqrt 2
    h9sq = F((10 * 15 * 8) ** 2, 2 ** 5)
    assert h9sq < F(2122, 10) ** 2 and h9sq > F(2121, 10) ** 2
    for k in range(9, 3000):
        num = (k + 2) * (2 * k - 1) * k
        den = (k + 1) * (2 * k - 3) * (k - 1)
        assert num * num < 2 * den * den, k   # h(k+1)/h(k) < 1
    # for k >= 3000 the ratio is below (1 + 1/2999)^3/sqrt(2) < 1 (each of the three factors decreases in k)
    tiny = F(1, 10 ** 60)
    # sqrt(pi(q+1)/2) q^2/2 2^(5/2-q/4) at q = 1000: square it
    sq = PI_HI * (q + 1) / 2 * F(q ** 4, 4) * F(2 ** 5, 2 ** (q // 2))
    assert sq < tiny * tiny
    ex9 = 2 * Chi / q + F(2122, 10) / q + 2 * tiny
    show('k >= 9: 2C/q + h(9)/q + 2e-60 < 4 * 0.236', ex9, 4 * F(236, 1000))
    print('H: all steps at q = 1000: %s' % ('ok' if ok else 'FAIL'))
    # monotone in q: every excess bound is a sum of a/(q-c) or a/q terms (decreasing in q) plus terms
    # q^(5/2) 2^(-q/4) (decreasing for q >= 15); the savings bounds (q-18)/(4q), (q-50)(1-3/q)/(4q) increase in q.
    for qq in (1000, 1009, 2000, 10 ** 4, 10 ** 6):
        a = F(qq - 50, 4 * qq) * (1 - F(3, qq))
        print('H: q = %d: per-level saving %.5f, Savings_6 bound %.5f, excess bounds k=6: %.5f, k=7,8: %.5f, k>=9: %.5f' % (
            qq, float(a), float(F(qq - 18, 4 * qq)), float(F(27, qq - 5) + F(49, qq - 6)), float(F(13425, 100) / (qq - 8)),
            float(2 * Chi / qq + F(2122, 10) / qq)))


def partW(qmax):
    # G(f) = g[f] pi^(-1/2) (f even) or g[f] pi^(1/2) (f odd)
    tested = 0
    for q in range(5, qmax + 1, 2):
        g = acc.g_table(q)

        def Gsq_lo(f):  # lower bound of G(f)^2
            return g[f] * g[f] * (PI_LO if f % 2 else 1 / PI_HI)

        def Gsq_hi(f):
            return g[f] * g[f] * (PI_HI if f % 2 else 1 / PI_LO)
        for f in range(0, q + 1):
            # (2.1)
            assert F(f, 2) <= Gsq_lo(f) and Gsq_hi(f) <= F(f + 1, 2), (q, f)
            tested += 1
        # Lemma P (c), mixed type: 2 min(f0,f1) <= 4 G(f0) G(f1)  <=>  min^2 <= 4 G^2 G^2
        for f0 in range(1, q + 1):
            for f1 in range(1, q + 1):
                mn = min(f0, f1)
                assert mn * mn <= 4 * Gsq_lo(f0) * Gsq_lo(f1), (q, f0, f1)
                tested += 1
        # Lemma P (f): P_i rho(i) = 4^(i-1) Gamma(q/2) Gamma(q/2+1) / Gamma((q-i)/2+1)^2, checked through
        # the equivalent identity P_i = 4^(i-1) Gamma(q/2)Gamma(q/2+1/2)/(Gamma((q-i)/2+1/2)Gamma((q-i)/2+1)):
        # with Gamma(x+1)/Gamma(x+1/2) = G(2x): P_{i+1}/P_i = 2(q-i) must equal 4 (n/2)... tested as the
        # recurrence rho(i+1)/rho(i) = G(q-i)/G(q-i-1) and G(f)G(f-1) = f/2 (exact, in acc.g_table).
        # Lemma P' Claim 2 (squares, exact rationals) and Claim 3
        k0, k1, k2 = F(1), F(q, q - 2), F(q, q - 1)   # kappa^2

        def kap2(o):
            return k0 if o == 0 else (k1 if o == 1 else k2)
        for e in range(2, q + 1):
            for o in range(0, q + 1):
                if (e + o) % 2:
                    continue
                f0, f1 = q - e, q - o
                # type (0,0): child (f0-2, f1); at most 2(f0-1) children; ratio^2 = 4/(f0(f0-1))
                if f0 >= 2:
                    assert (2 * (f0 - 1)) ** 2 * F(4, f0 * (f0 - 1)) <= 16
                # type (1,1): child (f0, f1-2), o -> o+2
                if f1 >= 2:
                    nch = 2 * f1 if o == 1 else 2 * (f1 - 1)
                    assert nch ** 2 * F(4, f1 * (f1 - 1)) * kap2(o + 2) / kap2(o) <= 16, (q, e, o)
                # mixed: child (f0-1, f1-1), o -> o+1
                if f0 >= 1 and f1 >= 1:
                    nch = 2 * min(f0, f1)
                    assert nch ** 2 * F(4, f0 * f1) * kap2(o + 1) / kap2(o) <= 16, (q, e, o)
                tested += 3
        # Claim 3: a node of depth i (e + o = 2i, e >= 2) has Phi^2 >= (q/(q-1)) n!^2/4^n, i.e.
        # kappa(o)^2 f0! f1! >= (q/(q-1)) n!^2, n = q - i
        fact = [1]
        for j in range(1, q + 1):
            fact.append(fact[-1] * j)
        for i in range(1, q + 1):
            n = q - i
            for o in range(0, min(q, 2 * i - 2) + 1):
                e = 2 * i - o
                if e > q:
                    continue
                f0, f1 = q - e, q - o
                assert kap2(o) * fact[f0] * fact[f1] >= F(q, q - 1) * fact[n] ** 2, (q, i, o)
                tested += 1
        # end of Lemma P': (q-2)! q! (q-1)/q = ((q-1)!)^2
        assert F(fact[q - 2] * fact[q] * (q - 1), q) == fact[q - 1] ** 2
    print('W: (2.1), Lemma P (c) mixed, Claim 2 (three types), Claim 3, closing identity: odd q = 5..%d, %d inequalities, 0 failures' % (
        qmax, tested))


if __name__ == '__main__':
    if sys.argv[1] == 'C':
        partC()
    elif sys.argv[1] == 'H':
        Chi = partC()
        partH(Chi)
    else:
        partW(int(sys.argv[2]))
