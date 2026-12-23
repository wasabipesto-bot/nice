"""Write the base-b digits of A and W = B - A, where I_b = [A, B) = {n : len(n^2) + len(n^3) = b} (Lemma 1.1).
Usage: python3 bounds.py b outfile"""
import sys
b = int(sys.argv[1]); out = sys.argv[2]

def ln(x):
    k = 0
    while x:
        x //= b; k += 1
    return k

def flen(n): return ln(n * n) + ln(n * n * n)

L = (b + 3) // 5
P = b ** (L - 1)

def first(target):
    lo, hi = P, P * b
    while lo < hi:
        m = (lo + hi) // 2
        if flen(m) >= target: hi = m
        else: lo = m + 1
    return lo

A = first(b); B = first(b + 1)
assert flen(A) == b and flen(B - 1) == b and B > A

def digs(x):
    d = []
    while x:
        d.append(x % b); x //= b
    return d[::-1]

with open(out, "w") as f:
    f.write(" ".join(map(str, digs(A))) + "\n" + " ".join(map(str, digs(B - A))) + "\n")
print(b, L, len(digs(A)), "W/A =", (B - A) / A)
