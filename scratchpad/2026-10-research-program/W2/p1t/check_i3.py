# check_i3.py (W2/P1T): for b = 2q and level i = 3, every even depth-3 survivor r (r0 even):
# compute the loss L = b - #children, the parity classes P2, P3 of the new square / cube digit, and u_odd =
# number of odd letters; assert Lemma 6's consequence: L < 6 only if P2 = P3 = odd and u_odd <= 1.
# Also checks, for every even node at levels 1..3, that L = 2*|S u K u C| (the tau-reduction of Lemma 2).
import sys
def digits(x, b, k):
    return [(x // b**j) % b for j in range(k)]
def run(b):
    q = b // 2
    bad = 0; ndef = 0; nodes = 0
    for i in (1, 2, 3):
        M = b**(i + 1)
        for r in range(b**i):
            if r % 2: continue
            U = digits(r*r % b**i, b, i) + digits(r**3 % b**i, b, i)
            if len(set(U)) != 2*i: continue
            ch = 0; P2 = P3 = None; lost_tau = set()
            for t in range(b):
                rr = r + t * b**i
                d2 = (rr*rr % M) // b**i; d3 = (rr**3 % M) // b**i
                P2, P3 = d2 % 2, d3 % 2
                if d2 == d3 or d2 in U or d3 in U: lost_tau.add(t % q)
                else: ch += 1
            L = b - ch
            if L != 2 * len(lost_tau): bad += 1
            if i == 3:
                nodes += 1
                uodd = sum(1 for x in U if x % 2)
                if L < 6:
                    ndef += 1
                    if not (P2 == 1 and P3 == 1 and uodd <= 1): bad += 1; print("VIOLATION", b, r, L, P2, P3, uodd)
    print(f"b={b} even depth-3 survivors={nodes} deficit nodes={ndef} violations={bad}")
for b in map(int, sys.argv[1:]): run(b)
