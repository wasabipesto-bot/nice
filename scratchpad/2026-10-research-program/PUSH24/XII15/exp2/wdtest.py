#!/usr/bin/env python3
"""XII-15 exp2: direct test of the general-divisor reflection wall [W-D] (XII15 PROOF.md section 13.4; XII14 Lemma W
with m/D in place of the prime P).

Statement tested, for a digit x (X = x^3), integers q >= 1, tau != 0, zeta with q X = m zeta + tau, and D | m:
  every integer centre c with tau (2c - 1) + 2 zeta == 0 (mod m/D) has
      D(c - qD) = D(c + qD)   or   D(c - 2qD) = D(c + 2qD),
  where D(k) = floor(b {F(k)/m}) is the cube digit at position k (high digit j >= 1 is D(j-1), low digit j >= 0 is
  D(-j-1)).  Hypotheses of [W-D]: q D >= 4 and 6 |tau| q D^2 <= m.  Recorded separately: centres where the hypotheses
  hold (H) and where one of them fails (noH: qD < 4, or 6|tau|qD^2 > m).

usage: wdtest.py MODE ...
  digits FILE QMAX NC      FILE lines "b x": every q <= QMAX, every D | m, up to NC centres per (q, D) in |c| <= L
  slow LO HI QMAX TMAX     print "b x q tau" for the digits with q x^3 == tau (mod m), q <= QMAX, 0 < |tau| <= TMAX
                           (bases from stdin)
"""
import sys, math, random

random.seed(1216)


def divisors(n):
    ds = [1]; m = n; p = 2; f = {}
    while p * p <= m:
        while m % p == 0: f[p] = f.get(p, 0) + 1; m //= p
        p += 1
    if m > 1: f[m] = f.get(m, 0) + 1
    for p, e in f.items():
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    return sorted(ds)


def Dk(b, X, k):
    m = b - 1; m3 = m ** 3
    N = X * ((k * (k - 1) // 2) * m * m + k * m + 1) % m3
    return b * N // m3


def selftest():
    bad = 0
    for b in (1001, 1006, 4097, 30031):
        m = b - 1
        for x in random.sample(range(1, m), 20):
            X = x ** 3
            r3 = X
            for j in range(1, 40):
                r3 *= b; dc = r3 // m ** 3; r3 %= m ** 3
                if dc != Dk(b, X, j - 1): bad += 1
            # low cube digits: -X/m^3 = X * sum C(j+2,2) b^j
            n = 40; bn = b ** n
            v = X * sum((j + 1) * (j + 2) // 2 * b ** j for j in range(n)) % bn
            for j in range(n - 2):
                if v % b != Dk(b, X, -j - 1): bad += 1
                v //= b
    return bad


def digits_mode(path, QMAX, NC):
    st = {'H': [0, 0], 'noH': [0, 0]}  # [centres tested, failures]
    fails = []
    minfail = [1e30, None]; maxok_noq = [0]
    bydiv = {}
    for ln in open(path):
        w = ln.split()
        if len(w) < 2: continue
        b, x = int(w[0]), int(w[1]); m = b - 1; L = -(-b // 5); X = x ** 3
        divs = divisors(m)
        for q in range(1, QMAX + 1):
            t = q * X % m
            if 2 * t > m: t -= m
            if t == 0: continue
            z = (q * X - t) // m
            for D in divs:
                if D == m: continue
                N = m // D
                h = math.gcd(2 * t, N)
                if (t - 2 * z) % h: continue
                sig = N // h
                a2 = (2 * t // h) % sig if sig > 1 else 0
                c0 = ((t - 2 * z) // h * pow(a2, -1, sig)) % sig if sig > 1 else 0
                hyp = q * D >= 4 and 6 * abs(t) * q * D * D <= m
                key = 'H' if hyp else 'noH'
                s = q * D
                lo, hi = -L + 2 * s, L - 2 * s
                if lo > hi: continue
                first = lo + ((c0 - lo) % sig)
                n = (hi - first) // sig + 1 if first <= hi else 0
                if n <= 0: continue
                idx = range(n) if n <= NC else sorted(random.sample(range(n), NC))
                for i in idx:
                    c = first + i * sig
                    ok = Dk(b, X, c - s) == Dk(b, X, c + s) or Dk(b, X, c - 2 * s) == Dk(b, X, c + 2 * s)
                    st[key][0] += 1
                    rr = 6 * abs(t) * q * D * D / m
                    rb = 'le1' if rr <= 1 else ('le1.5' if rr <= 1.5 else ('le2' if rr <= 2 else ('le4' if rr <= 4 else ('le16' if rr <= 16 else 'gt16'))))
                    dk = (key, 'q*D<4' if q * D < 4 else ('6tqD2>m' if not hyp else 'ok'), rb)
                    bd = bydiv.setdefault(dk, [0, 0]); bd[0] += 1
                    if not ok and q * D >= 4 and rr < minfail[0]: minfail[0] = rr; minfail[1] = (b, x, q, t, D, c)
                    if ok and q * D >= 4 and not hyp and rr > maxok_noq[0]: pass
                    if not ok:
                        st[key][1] += 1; bd[1] += 1
                        if key == 'H' or len(fails) < 30:
                            fails.append((b, x, q, t, D, c, sig, 6 * abs(t) * q * D * D / m))
    print("centres tested / failures:", st)
    print("smallest 6|tau|qD^2/m among failures with qD >= 4:", minfail)
    print("by hypothesis status (key, which, ratio 6|tau|qD^2/m bin): [centres, failures]")
    for k in sorted(bydiv): print("  ", k, bydiv[k], "rate %.3f" % (bydiv[k][1] / bydiv[k][0]))
    for f in fails[:60]:
        print("FAIL b=%d x=%d q=%d tau=%d D=%d c=%d sigma=%d 6|tau|qD^2/m=%.3f" % f)


def slow_mode(QMAX, TMAX):
    for ln in sys.stdin:
        if not ln.strip(): continue
        b = int(ln); m = b - 1
        for x in range(2, m - 1):
            X3 = x * x % m * x % m
            for q in range(1, QMAX + 1):
                t = q * X3 % m
                if 2 * t > m: t -= m
                if t != 0 and abs(t) <= TMAX:
                    print(b, x, q, t); break


if __name__ == '__main__':
    if sys.argv[1] == 'selftest': print("selftest mismatches:", selftest())
    elif sys.argv[1] == 'digits': digits_mode(sys.argv[2], int(sys.argv[3]), int(sys.argv[4]))
    elif sys.argv[1] == 'slow': slow_mode(int(sys.argv[2]), int(sys.argv[3]))
