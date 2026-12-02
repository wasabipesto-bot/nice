"""Part B2: joint digit frequencies at pairs and triples of positions in a toy good set, exhaustively over
x in an interval of X = b^T values, n = x*b^s + a with a greedy (Def. 2.3).

Toy good set (the proof's shape with delta, lambda scaled away): squares t in [s+2, 2s+2T-2], cubes
t in [s+2, 3s+3T-2]; X = b^T plays b^{T0}.  For each pair/triple J and each digit vector c we compare
the count with X*b^{-j}; we report the largest relative deviation and the largest z-score
(binomial sd), and where they sit.  Falsifying outcome: systematic deviations (|z| >= 6, or cells with
count 0 when X*b^-j >= 20) at positions well inside the toy good set; deviations confined to the edges
(t near s, or near the top digit) are what the proof's discarding of edge positions anticipates."""
import os, sys, itertools, math, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *


def run(b, s, T, triples_sample=400, seed=3):
    rng = random.Random(seed)
    a, _ = greedy_a(b, s, first=True)
    X = b**T
    x0 = b**T + 3
    ns = [x * b**s + a for x in range(x0, x0 + X)]
    t_lo = s + 2
    G = [(2, t) for t in range(t_lo, 2 * s + 2 * T - 1)] + [(3, t) for t in range(t_lo, 3 * s + 3 * T - 1)]
    D = {}
    for (e, t) in G:
        D[(e, t)] = [digit(n**e, t, b) for n in ns]
    rows = []
    def test(J):
        j = len(J)
        p = b ** (-j)
        cnt = {}
        cols = [D[q] for q in J]
        for i in range(X):
            k = tuple(c[i] for c in cols)
            cnt[k] = cnt.get(k, 0) + 1
        exp = X * p
        sd = math.sqrt(X * p * (1 - p))
        cells = b**j
        zeros = cells - len(cnt)
        vals = list(cnt.values()) + [0] * zeros
        maxdev = max(abs(v - exp) for v in vals)
        return dict(J=J, rel=maxdev / exp, z=maxdev / sd, zeros=zeros, exp=exp)
    pairs = list(itertools.combinations(G, 2))
    for J in pairs:
        rows.append(test(J))
    trip = list(itertools.combinations(G, 3))
    rng.shuffle(trip)
    for J in trip[:triples_sample]:
        rows.append(test(J))
    return a, X, G, rows


if __name__ == '__main__':
    for (b, s, T) in [(6, 2, 5), (10, 2, 4), (12, 2, 4), (7, 2, 5), (15, 2, 3), (30, 1, 3)]:
        a, X, G, rows = run(b, s, T)
        for j in (2, 3):
            R = [r for r in rows if len(r['J']) == j]
            if not R:
                continue
            exp = R[0]['exp']
            # expected max |z| over b^j cells for truly multinomial counts ~ sqrt(2 ln(b^j))
            zref = math.sqrt(2 * math.log(b**j))
            worst = max(R, key=lambda r: r['z'])
            nbad = sum(1 for r in R if r['z'] >= 6)
            nzero = sum(1 for r in R if r['zeros'] > 0 and r['exp'] >= 20)
            # where are the bad ones? record min distance of any position to the toy edges
            def edge(r):
                d = []
                for (e, t) in r['J']:
                    top = 2 * s + 2 * T - 2 if e == 2 else 3 * s + 3 * T - 2
                    d.append(min(t - (s + 2), top - t))
                return min(d)
            bad_edges = sorted(edge(r) for r in R if r['z'] >= 6)
            medz = sorted(r['z'] for r in R)[len(R) // 2]
            print(f"b={b} s={s} T={T} a={a} X={X} |G|={len(G)} j={j} configs={len(R)} X*b^-j={exp:.1f} "
                  f"median max|z|={medz:.2f} (multinomial ref ~{zref:.2f}) worst z={worst['z']:.2f} rel={worst['rel']:.3f} at {worst['J']} "
                  f"#(z>=6)={nbad} #(empty cells, exp>=20)={nzero} edge-distances of z>=6 configs: {bad_edges[:20]}{'...' if len(bad_edges) > 20 else ''}")
            # interior-only statistics: all positions at distance >= 2 from the edges
            Ri = [r for r in R if edge(r) >= 2]
            if Ri:
                wi = max(Ri, key=lambda r: r['z'])
                print(f"     interior (edge distance >= 2): configs={len(Ri)} worst z={wi['z']:.2f} rel={wi['rel']:.3f} at {wi['J']} "
                      f"#(z>=6)={sum(1 for r in Ri if r['z'] >= 6)}")
            sys.stdout.flush()
