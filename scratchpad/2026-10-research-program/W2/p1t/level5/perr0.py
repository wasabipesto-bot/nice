# perr0.py (W2/P1T level 5): number of grandparents (nodes of Y_4: depth 4, r = 0 mod 4) per residue r0 mod b, b = 2q;
# prints the minimum and maximum over even r0 and the counts at the special r0 and at 3s = -1.
import sys
def letters(r, b, d): return [(r*r // b**j) % b for j in range(d)] + [(r**3 // b**j) % b for j in range(d)]
def run(b, D=4):
    q = b // 2
    nodes = [r for r in range(b) if (r*r) % b != (r**3) % b]
    for d in range(1, D):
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
    inv3 = pow(3, -1, q)
    sp = [r0 for r0 in cnt if (3 * (r0 // 2) - 1) % q == 0]
    m1 = [r0 for r0 in cnt if (3 * (r0 // 2) + 1) % q == 0]
    print(f"b={b}: even r0 with Y_4 nodes: {len(cnt)}; min {min(cnt.values())} max {max(cnt.values())}; special {[cnt[r] for r in sp]}; 3s=-1 {[cnt[r] for r in m1]}")
for b in map(int, sys.argv[1:]): run(b)
