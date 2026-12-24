"""Cross-check of count_small.c by the pinned definitions (pinned.py), small bases.
Usage: python3 -I count_check.py b_from b_to   (prints lines in the format of count_small)"""
import sys
sys.path.insert(0, sys.path[0] if sys.path and sys.path[0] else '.')
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P

for b in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
    L = P.root_len(b); s = L // 2; e = L - 2 * s
    B, U = b ** s, b ** (L - s)
    nA = Q = Z = 0
    Zlow = [0] * (s + 1); Ztop = [0] * (s + 1)
    aliveX = sum(1 for x in range(U // b, U) if len(set(P.D_list(b, x))) == len(P.D_list(b, x)))
    aliveY = sum(1 for y in range(B) if len(set(P.E_list(b, y))) == len(P.E_list(b, y)))
    for x in range(U // b, U):
        for y in range(B):
            n = x * B + y
            if not P.in_A(b, n):
                continue
            nA += 1
            F = P.forced_digits(b, x, y)
            if len(set(F)) != len(F):
                continue
            Q += 1
            w = P.join_window(b, x, y)
            j = 0
            while j < s and w[j] not in F:
                j += 1; Zlow[j] += 1
            j = 0
            while j < s and w[s - 1 - j] not in F:
                j += 1; Ztop[j] += 1
            z = P.join_passes(b, x, y)
            assert z == (Zlow[s] > Z) or (not z and Zlow[s] == Z)
            Z += z
    assert Z == Zlow[s] == Ztop[s]
    print("b=%d L=%d s=%d e=%d X=%d Y=%d aliveX=%d aliveY=%d nA=%d Q=%d Zlow=%s Ztop=%s Z=%d" % (
        b, L, s, e, U - U // b, B, aliveX, aliveY, nA, Q,
        ",".join(map(str, Zlow[1:])), ",".join(map(str, Ztop[1:])), Z), flush=True)
