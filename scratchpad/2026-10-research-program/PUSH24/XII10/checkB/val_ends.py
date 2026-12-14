#!/usr/bin/env python3
"""referee B: validate ends.c on a small base from big-integer definitions.
Low end: digit j of the b-adic number A/B (gcd(B, b) = 1) = ((A * B^-1) mod b^(j+1)) // b^j.
High end: digit j after the point of A/B (0 < A < B) = (A * b^j // B) mod b."""
import sys, subprocess
M = int(sys.argv[1]); m = 9 * M; b = m + 1; L = (b + 4) // 5
out = subprocess.run(['./ends', str(M), 'v'], capture_output=True, text=True).stdout.split('\n')
rows = [l.split() for l in out if l.startswith('D ')]
P = b ** (L + 1)
def J(x):
    s = (x * x * pow(m * m, -1, P)) % P; c = (-x ** 3 * pow(m ** 3, -1, P)) % P
    seen = set()
    for j in range(L):
        d2 = s % b; s //= b; d3 = c % b; c //= b
        if d2 == d3 or d2 in seen or d3 in seen: return j
        seen.add(d2); seen.add(d3)
    return L
def K(x):
    def digs(A, B): return [(A * b ** j // B) % b for j in range(0, L + 2)]
    s2 = digs(x * x, m * m); s3 = digs(x ** 3, m ** 3)
    z2 = 1 if s2[1] == 0 else 0
    z3 = 0
    if s3[1] == 0: z3 = 1 if s3[2] else 2
    for u in range(1, L):
        S = [s2[j] for j in range(z2 + 1, u - 2)] + [s3[j] for j in range(z3 + 1, u - 3)]
        if len(set(S)) < len(S): return u - 1
    return L - 1
bad = 0
for _, x, j, k in rows:
    x, j, k = int(x), int(j), int(k)
    if (J(x), K(x)) != (j, k): bad += 1; print('MISMATCH', x, j, k, J(x), K(x))
print('M=%d digits=%d mismatches=%d' % (M, len(rows), bad))
