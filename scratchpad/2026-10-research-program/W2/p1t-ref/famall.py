"""Referee: is every family F(p) (even depth-3 nodes whose parent is the even depth-2 node p) good,
i.e. sum of losses >= 6|F|? Also the whole R_3 (all even depth-3 nodes). Direct big-integer arithmetic.
usage: python3 -I famall.py b [b ...]"""
import sys


def run(b):
    b2, b3, b4 = b * b, b ** 3, b ** 4

    def lets(r, M, i):
        s, c = r * r % M, r ** 3 % M
        out = []
        for _ in range(i):
            out.append(s % b); out.append(c % b); s //= b; c //= b
        return out

    nfam = bad = 0
    totL = totN = 0
    worst = None
    for p in range(0, b2, 2):
        if len(set(lets(p, b2, 2))) != 4:
            continue
        fL = fN = 0
        for t in range(b):
            x = p + t * b2
            U = lets(x, b3, 3)
            if len(set(U)) != 6:
                continue
            U = set(U)
            ch = 0
            for u in range(b):
                y = x + u * b3
                d2 = y * y % b4 // b3
                d3 = y ** 3 % b4 // b3
                if d2 != d3 and d2 not in U and d3 not in U:
                    ch += 1
            fL += b - ch; fN += 1
        if fN == 0:
            continue
        nfam += 1
        totL += fL; totN += fN
        if fL < 6 * fN:
            bad += 1
            if worst is None or fL - 6 * fN < worst[1]:
                worst = (p, fL - 6 * fN, fN)
    print(f"b={b}: families={nfam} not-good={bad} worst={worst}  R_3: N={totN} sumL={totL} sumL-6N={totL - 6 * totN}")


for b in map(int, sys.argv[1:]):
    run(b)
