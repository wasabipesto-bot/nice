# lemma4check.py (referee of P1T-EVEN): Lemma 4 (a), (b) at i = 6 against exact counts. For b = 2q: the number of nodes
# of Y_4 (depth 4, r = 0 mod 4) with each even residue r0; compare with LB(q) = (q-10)(2q-18)(2q-26) at every
# non-special r0, and with UB = b^3/2 at the residue 3s = -1.
import sys
def letters(r, b, d): return [(r*r // b**j) % b for j in range(d)] + [(r**3 // b**j) % b for j in range(d)]
def run(b):
    q = b // 2
    nodes = [r for r in range(0, b, 2) if (r*r) % b != (r**3) % b]
    for d in range(1, 4):
        new = []
        for r in nodes:
            U = letters(r, b, d)
            for t in range(b):
                R = r + t * b**d
                d2 = (R*R // b**d) % b; d3 = (R**3 // b**d) % b
                if d2 != d3 and d2 not in U and d3 not in U: new.append(R)
        nodes = new
    cnt = {}
    for r in nodes:
        if r % 4 == 0: cnt[r % b] = cnt.get(r % b, 0) + 1
    LB = (q - 10) * (2*q - 18) * (2*q - 26); UB = b**3 // 2
    spec = [r0 for r0 in cnt if (3*(r0 // 2) - 1) % q == 0]
    star = [r0 for r0 in cnt if (3*(r0 // 2) + 1) % q == 0]
    nonspec = [c for r0, c in cnt.items() if r0 not in spec]
    print(f"b={b} q={q}: even r0 with Y_4 nodes {len(cnt)}; min over non-special {min(nonspec)} vs LB {LB}: "
          f"{'ok' if min(nonspec) >= LB else 'VIOLATED'}; r0* count {[cnt[r] for r in star]} vs UB {UB}: "
          f"{'ok' if all(cnt[r] <= UB for r in star) else 'VIOLATED'}; max {max(cnt.values())}", flush=True)
for b in map(int, sys.argv[1:]): run(b)
