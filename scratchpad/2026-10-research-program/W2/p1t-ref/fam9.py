"""Referee: reproduce the failures of Proposition 9's sufficient condition (W2/P1-CONJECTURE-T.md section 5)
by direct arithmetic (digits of x^2, x^3 read off big integers; no Lemma 8, no tau formula).
For b = 2q: families F(p) = even depth-3 nodes with parent p (an even depth-2 node). For each family:
o_F (odd letters of members), special flag (3s = 1 mod q, r0 = 2s), n11 (members with Pi2 = Pi3 = 1), n_other;
crude condition of Prop 9 (b); for families where it fails, the exact sum of losses vs 6|F|, and whether
the two members t, t+q (same tau) have equal loss.  usage: python3 -I fam9.py b [b ...]"""
import sys

def digs(x, b, n):
    out = []
    for _ in range(n):
        out.append(x % b); x //= b
    return out

def letters(r, b, i):
    M = b ** i
    return digs(r * r % M, b, i) + digs(r ** 3 % M, b, i)

def isnode(r, b, i):
    L = letters(r, b, i)
    return len(set(L)) == 2 * i

def pi(r, b, i):
    """parities of digit i of r^2 and r^3"""
    return ((r * r) // b ** i % b) & 1, ((r ** 3) // b ** i % b) & 1

def loss(r, b, i):
    U = set(letters(r, b, i))
    M = b ** (i + 1)
    ch = 0
    for t in range(b):
        x = r + t * b ** i
        d2 = x * x % M // b ** i
        d3 = x ** 3 % M // b ** i
        if d2 != d3 and d2 not in U and d3 not in U:
            ch += 1
    return b - ch

for b in map(int, sys.argv[1:]):
    q = b // 2
    nfam = nfail = 0
    for p in range(0, b * b, 2):
        if not isnode(p, b, 2):
            continue
        mem = [p + t * b * b for t in range(b) if isnode(p + t * b * b, b, 3)]
        if not mem:
            continue
        nfam += 1
        oF = {sum(d & 1 for d in letters(r, b, 3)) for r in mem}
        assert len(oF) == 1
        oF = oF.pop()
        s = (p % b) // 2
        special = (3 * s - 1) % q == 0
        par = [pi(r, b, 3) for r in mem]
        n11 = sum(1 for x in par if x == (1, 1))
        nother = len(mem) - n11
        if oF >= 2:
            continue
        if not special:
            ok = n11 <= nother
        elif oF == 1:
            ok = 2 * n11 <= 4 * nother
        else:
            ok = 6 * n11 <= 4 * nother
        if ok:
            continue
        nfail += 1
        Ls = {r: loss(r, b, 3) for r in mem}
        tot = sum(Ls.values())
        # same-tau pairs: t and t+q
        pairs = [(r, r + q * b * b) for r in mem if (r - p) // (b * b) < q and (r + q * b * b) in Ls]
        diff = sum(1 for (x, y) in pairs if Ls[x] != Ls[y])
        print(f"b={b} parent p={p} r0={p % b} special={special} o_F={oF} members={len(mem)} n11={n11} n_other={nother} "
              f"sumL={tot} 6|F|={6 * len(mem)} family_good={tot >= 6 * len(mem)} same-tau pairs={len(pairs)} with different L={diff} "
              f"min L={min(Ls.values())}")
    print(f"b={b}: families={nfam}, crude condition fails in {nfail}")
