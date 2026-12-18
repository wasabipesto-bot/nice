"""Replay witnesses 'W m x low type a b' with big-integer digit definitions (independent of cert.c's limb code).
type 0: cube position a, square position b; 1, 3: cube positions a, b; 2: square positions a, b.
cube digit at k (high k >= 0: digit k+1 of (x/m)^3; low k <= -1: digit -k-1 of b-adic -x^3/m^3)
  = floor(b * (x^3 * b^k mod m^3) / m^3)   (b^k for k < 0 is the inverse power mod m^3)  [XII2 Lemma N(i)]
square digit at p: high: floor(b * (x^2 b^(p-1) mod m^2) / m^2) (digit p of (x/m)^2, definition);
  low: digit p of b-adic x^2/m^2 = floor(b * (-x^2 b^(-p-1) mod m^2)/m^2) for p >= 2 [XII5 Lemma 1(a) proof].
Usage: python3 replay.py file [file ...]; checks window bounds with E = ceil(.0888 m)."""
import sys
from collections import Counter


def cube(m, x, k):
    b = m + 1
    M3 = m**3
    return b * (x**3 * pow(b, k, M3) % M3) // M3


def square(m, x, p, low):
    b = m + 1
    M2 = m * m
    if low:
        return b * ((-x * x * pow(b, -p - 1, M2)) % M2) // M2
    return b * (x * x * pow(b, p - 1, M2) % M2) // M2


def main():
    cnt = Counter()
    bad = 0
    for fn in sys.argv[1:]:
        for line in open(fn):
            if not line.startswith('W '):
                continue
            _, m, x, low, t, a, bb = line.split()
            m, x, low, t, a, bb = map(int, (m, x, low, t, a, bb))
            E = (888 * m + 9999) // 10000
            clo, chi = (-E, -1) if low else (2, E - 5)
            slo, shi = (2, E - 1) if low else (2, E - 3)
            ok = 0 < x < m
            if t == 0:
                ok = ok and clo <= a <= chi and slo <= bb <= shi and cube(m, x, a) == square(m, x, bb, low)
            elif t in (1, 3):
                ok = ok and a != bb and clo <= a <= chi and clo <= bb <= chi and cube(m, x, a) == cube(m, x, bb)
            else:
                ok = ok and a != bb and slo <= a <= shi and slo <= bb <= shi and square(m, x, a, low) == square(m, x, bb, low)
            cnt[t] += 1
            if not ok:
                bad += 1
                print('BAD', line.strip())
    print('replayed by type (0 sq-cube, 1 cube-cube sampled, 2 sq-sq, 3 cube-cube centre):', dict(cnt), 'bad', bad)


if __name__ == '__main__':
    main()
