#!/usr/bin/env python3
"""Compare v2's digit strings (from wdig) with exact big integers.  usage: checkdig.py b a c v file verdict
Rebuilds the integers from the digit lists by divide and conquer, compares with n^2, n^3 computed from the definition
(n = a...a c...c, u = L - v copies of a, v copies of c), checks the top digit is non-zero (so the lengths are right),
and recomputes the nice verdict."""
import sys
from array import array


def val(d, b, lo, hi, pw):
    if hi - lo <= 64:
        x = 0
        for i in range(hi - 1, lo - 1, -1):
            x = x * b + d[i]
        return x
    mid = lo + (hi - lo) // 2
    k = mid - lo
    if k not in pw:
        pw[k] = b ** k
    return val(d, b, lo, mid, pw) + val(d, b, mid, hi, pw) * pw[k]


def main():
    b, a, c, v = map(int, sys.argv[1:5])
    fn, verdict = sys.argv[5], sys.argv[6]
    L = (b + 3) // 5
    u = L - v
    m = b - 1
    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
    raw = array("I")
    with open(fn, "rb") as f:
        raw.frombytes(f.read())
    l2, l3 = raw[0], raw[1]
    d2 = raw[2:2 + l2]
    d3 = raw[2 + l2:2 + l2 + l3]
    ok = len(d2) == l2 and len(d3) == l3 and l2 > 0 and l3 > 0 and d2[-1] != 0 and d3[-1] != 0
    ok = ok and max(d2) < b and max(d3) < b
    n2 = n * n
    ok2 = val(d2, b, 0, l2, {}) == n2
    ok3 = val(d3, b, 0, l3, {}) == n2 * n
    nice = l2 + l3 == b and len(set(d2) | set(d3)) == b
    vok = (verdict == "NICE") == nice
    print("checkdig b=%d a=%d c=%d v=%d L=%d len2=%d len3=%d digits_ok=%s n2_ok=%s n3_ok=%s verdict_ok=%s %s" % (
        b, a, c, v, L, l2, l3, ok, ok2, ok3, vok, "PASS" if ok and ok2 and ok3 and vok else "FAIL"))


main()
