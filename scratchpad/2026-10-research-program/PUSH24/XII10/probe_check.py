#!/usr/bin/env python3
"""XII-10: checks of probe.c.

  python3 -I probe_check.py digits                 the 'digit' mode against big integers (random b, x, k)
  python3 -I probe_check.py wit FILE [maxdef]      every W line of FILE: positions inside the windows and the two
                                                   digits equal, by the modular forms of the definitions
                                                   (digit j of R/Q after the point = floor(b (R b^(j-1) mod Q)/Q);
                                                   digit j of the b-adic -R/Q = floor(b (R b^(-j-1) mod Q)/Q));
                                                   witnesses with all positions < maxdef (default 3000) are also
                                                   re-derived from the carry recurrences / long division of [C12].
"""
import sys, os, random, subprocess
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lib10 as L, lib9 as L9

def low_cube(b, x, j):
    m = b - 1; Q = m ** 3; R = x ** 3 % Q
    return b * (R * pow(b, -(j + 1), Q) % Q) // Q

def high_cube(b, x, j):
    m = b - 1; Q = m ** 3; R = x ** 3 % Q
    return b * (R * pow(b, j - 1, Q) % Q) // Q

def low_sq(b, x, p):
    """digit p >= 2 of the b-adic x^2/m^2 = 1 - (m^2 - x^2)/m^2: digit p of -(m^2 - x^2)/m^2 (no carry beyond digit 1)."""
    m = b - 1; Q = m * m; R = (Q - x * x) % Q
    return b * (R * pow(b, -(p + 1), Q) % Q) // Q

def high_sq(b, x, j):
    m = b - 1; Q = m * m; R = x * x % Q
    return b * (R * pow(b, j - 1, Q) % Q) // Q

def check_wit(fn, maxdef=3000):
    n = bad = ndef = 0
    seen_und = 0
    for line in open(fn):
        f = line.split()
        if not f: continue
        if f[0] == 'U': seen_und += 1; continue
        if f[0] != 'W': continue
        b, x, end, k, p, d = int(f[1]), int(f[2]), f[3], int(f[4]), int(f[5]), int(f[6])
        m = b - 1; C = L.Eend(m); n += 1
        ok = True
        if end == 'L':
            j = -k - 1
            ok &= (0 <= j <= C - 1) and (2 <= p <= C - 1)
            ok &= low_cube(b, x, j) == d and low_sq(b, x, p) == d
            ok &= L.cube_digit(b, x, k) == d and L.sq_low(b, x, p) == d
            if max(j, p) < maxdef:
                sq, cu = L9.low_digits(b, x, max(j, p) + 1)
                ok &= cu[j] == d and sq[p] == d; ndef += 1
        else:
            j = k + 1
            ok &= (3 <= j <= C - 4) and (2 <= p <= C - 3)
            ok &= high_cube(b, x, j) == d and high_sq(b, x, p) == d
            ok &= L.cube_digit(b, x, k) == d and L.sq_high(b, x, p) == d
            if max(j, p) < maxdef:
                sq, cu = L9.high_digits(b, x, max(j, p))
                ok &= cu[j - 1] == d and sq[p - 1] == d; ndef += 1
        if not ok:
            bad += 1
            if bad <= 10: print('BAD WITNESS', line.strip())
    print('%s: witnesses %d, wrong %d, also checked by the recurrences of [C12]: %d, undecided lines %d' % (fn, n, bad, ndef, seen_und))
    return bad

def check_digits():
    rng = random.Random(7)
    bad = tot = 0
    for _ in range(300):
        b = rng.choice([rng.randrange(200, 10 ** 4), rng.randrange(10 ** 6, 10 ** 8), rng.randrange(10 ** 9, 2 ** 39), 9 * rng.randrange(10 ** 5, 10 ** 10) + 1])
        m = b - 1
        x = rng.randrange(1, m)
        C = L.Eend(m)
        ks = [rng.randrange(-C, C + 1) for _ in range(12)] + [-1, 0, 1, 2, -C, C]
        out = subprocess.run([os.path.join(HERE, 'probe'), 'digit', str(b), str(x)] + [str(k) for k in ks], capture_output=True, text=True).stdout.split('\n')
        for k, ln in zip(ks, out):
            kk, d = ln.split(); tot += 1
            if int(d) != L.cube_digit(b, x, k): bad += 1
            # the form [N] itself against the modular definition
            if k >= 0 and L.cube_digit(b, x, k) != high_cube(b, x, k + 1): bad += 1
            if k < 0 and L.cube_digit(b, x, k) != low_cube(b, x, -k - 1): bad += 1
    print('digit mode: %d cube digits, %d wrong' % (tot, bad))
    return bad

if __name__ == '__main__':
    if sys.argv[1] == 'digits': sys.exit(1 if check_digits() else 0)
    if sys.argv[1] == 'wit': sys.exit(1 if check_wit(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 3000) else 0)
