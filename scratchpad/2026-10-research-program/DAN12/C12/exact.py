#!/usr/bin/env python3
"""Exact check of CAND lines from halfblock: reads stdin / files, prints every nice root and a count.
n = [a]*u [c]*v in base b; nice iff the digits of n^2 and n^3 together are each of 0..b-1 exactly once."""
import sys, fileinput

def digits(x, b):
    d = []
    while x:
        x, r = divmod(x, b)
        d.append(r)
    return d

def is_nice(n, b):
    d = digits(n * n, b) + digits(n ** 3, b)
    return len(d) == b and len(set(d)) == b

def quick_reject(n, b, L, k=64):
    """Sound early rejection: a repeated value among the low k and high k digits of n^2 and n^3 (or a wrong total
    length) proves n not nice.  Requires 2k <= 2L-1 so that the low and high blocks of n^2 do not overlap."""
    n2, n3 = n * n, n ** 3
    l2 = len(digits_top_count(n2, b)); l3 = len(digits_top_count(n3, b))
    if l2 + l3 != b:
        return True
    if 2 * k > l2:
        return False
    lo2 = digits(n2 % b ** k, b); lo2 += [0] * (k - len(lo2))
    lo3 = digits(n3 % b ** k, b); lo3 += [0] * (k - len(lo3))
    hi2 = digits(n2 // b ** (l2 - k), b); hi3 = digits(n3 // b ** (l3 - k), b)
    allv = lo2 + lo3 + hi2 + hi3
    return len(set(allv)) != len(allv)

def digits_top_count(x, b):
    """number of base-b digits of x, returned as a range for len()"""
    e = max(0, int(x.bit_length() / __import__('math').log2(b)) - 2)
    while b ** e <= x:
        e += 1
    return range(e)

def build(b, a, c, u, v):
    m = b - 1
    return a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m

if __name__ == '__main__':
    checked = 0
    for line in fileinput.input():
        if not line.startswith('CAND'):
            continue
        _, b, a, c, u, v = line.split()
        b, a, c, u, v = map(int, (b, a, c, u, v))
        checked += 1
        n = build(b, a, c, u, v)
        L = u + v
        if quick_reject(n, b, L):
            continue
        if is_nice(n, b):
            print(f"NICE b={b} a={a} c={c} u={u} v={v} n={n}", flush=True)
    print(f"checked {checked} CAND lines", flush=True)
