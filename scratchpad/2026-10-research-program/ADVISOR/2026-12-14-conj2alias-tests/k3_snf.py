#!/usr/bin/env python3
"""k3_snf.py b s [b s ...]: the advisor's rectangle-defect lattice (turn 1, section 6), on the full pair graph and on
the two-end survivor graph E. For each pair (x, y) (n = x b^s + y, every valid n, rows x whose whole block is in range)
C(x, y) in Z^b is the digit histogram of n^2 and n^3. On a graph of pairs, fix a spanning forest, give each node a
potential phi with C = phi(x) + phi(y) on forest edges; the defects C - phi(x) - phi(y) of the other edges generate
Lambda (a homomorphism psi: Z^b -> G makes psi(C) = alpha(x) + beta(y) iff psi kills Lambda). Coordinate sums are zero,
so coordinate 0 is dropped; the program reports the rank of Lambda in Z^(b-1), its index (product of HNF pivots) and
Smith invariants. Advisor's prediction: full rank b - 1, invariants all 1 at even b, 1^(b-2) and 2 at odd b, on both
graphs. Standard library only."""
import sys

def digits(m, b):
    d = []
    while m: d.append(m % b); m //= b
    return d

def nice_range(b):
    f = lambda n: len(digits(n * n, b)) + len(digits(n ** 3, b))
    l, h = 1, b ** 10
    while l < h:
        m = (l + h) // 2
        if f(m) >= b: h = m
        else: l = m + 1
    lo = l; l, h = lo, b ** 10
    while l < h:
        m = (l + h) // 2
        if f(m) > b: h = m
        else: l = m + 1
    return lo, l

def egcd(a, b):
    if b == 0: return (a, 1, 0) if a >= 0 else (-a, -1, 0)
    g, x, y = egcd(b, a % b)
    return g, y, x - (a // b) * y

class HNF:
    def __init__(self, d): self.d = d; self.rows = {}  # pivot column -> row (list), pivot > 0
    def insert(self, v):
        v = list(v)
        for c in range(self.d):
            if v[c] == 0: continue
            r = self.rows.get(c)
            if r is None:
                if v[c] < 0: v = [-t for t in v]
                self.rows[c] = v; self._reduce(); return True
            g, a, bb = egcd(r[c], v[c])
            p, q = r[c] // g, v[c] // g
            newr = [a * r[i] + bb * v[i] for i in range(self.d)]
            v = [p * v[i] - q * r[i] for i in range(self.d)]
            self.rows[c] = newr
        self._reduce(); return False
    def _reduce(self):
        cols = sorted(self.rows)
        for c in cols:
            pr = self.rows[c]; pv = pr[c]
            for c2 in cols:
                if c2 >= c: break
                r2 = self.rows[c2]
                if r2[c] % pv or True:
                    k = r2[c] // pv
                    if k: self.rows[c2] = [r2[i] - k * pr[i] for i in range(self.d)]
    def index(self):
        if len(self.rows) < self.d: return None
        out = 1
        for c in self.rows: out *= self.rows[c][c]
        return out

def smith(rows):
    A = [list(r) for r in rows]; m = len(A); n = len(A[0]) if m else 0; inv = []
    t = 0
    while t < min(m, n):
        nz = [(abs(A[i][j]), i, j) for i in range(t, m) for j in range(t, n) if A[i][j]]
        if not nz: break
        _, i, j = min(nz)
        A[t], A[i] = A[i], A[t]
        for r in A: r[t], r[j] = r[j], r[t]
        done = False
        while not done:
            done = True
            for i in range(t + 1, m):
                q = A[i][t] // A[t][t]
                if q: A[i] = [A[i][k] - q * A[t][k] for k in range(n)]
                if A[i][t]: done = False
            for j in range(t + 1, n):
                q = A[t][j] // A[t][t]
                if q:
                    for r in A: r[j] -= q * r[t]
                if A[t][j]: done = False
            if not done:
                nz = [(abs(A[i][j]), i, j) for i in range(t, m) for j in range(t, n) if A[i][j] and (i == t or j == t)]
                _, i, j = min(nz)
                A[t], A[i] = A[i], A[t]
                for r in A: r[t], r[j] = r[j], r[t]
                continue
            bad = [(i, j) for i in range(t + 1, m) for j in range(t + 1, n) if A[i][j] % A[t][t]]
            if bad:
                i, _ = bad[0]; A[t] = [A[t][k] + A[i][k] for k in range(n)]; done = False
        inv.append(abs(A[t][t])); t += 1
    return inv

def run(b, s):
    lo, hi = nice_range(b); B = b ** s
    xs = [x for x in range(lo // B, hi // B + 1) if x * B >= lo and x * B + B - 1 < hi]
    l2 = len(digits(lo * lo, b)); l3 = len(digits(lo ** 3, b))
    for graph in ('full', 'E'):
        parent = {}
        def find(a):
            while parent[a] != a:
                parent[a] = parent[parent[a]]; a = parent[a]
            return a
        adj = {}; edges = []
        for x in xs:
            a = digits((x * B) ** 2, b); z = digits((x * B + B - 1) ** 2, b)
            k2 = 0
            while k2 < l2 - s and a[l2 - 1 - k2] == z[l2 - 1 - k2]: k2 += 1
            a = digits((x * B) ** 3, b); z = digits((x * B + B - 1) ** 3, b)
            k3 = 0
            while k3 < l3 - s and a[l3 - 1 - k3] == z[l3 - 1 - k3]: k3 += 1
            for y in range(B):
                n = x * B + y; d2 = digits(n * n, b); d3 = digits(n ** 3, b)
                if graph == 'E':
                    low = d2[:s] + d3[:s]; high = d2[l2 - k2:] + d3[l3 - k3:]
                    ml, mh = set(low), set(high)
                    if not (len(ml) == len(low) and len(mh) == len(high) and not (ml & mh)): continue
                C = [0] * b
                for d in d2 + d3: C[d] += 1
                edges.append((('x', x), ('y', y), C))
        # spanning forest by union-find, potentials by BFS over forest edges
        for u, v, _ in edges: parent.setdefault(u, u); parent.setdefault(v, v)
        forest = {}; rest = []
        for u, v, C in edges:
            ru, rv = find(u), find(v)
            if ru != rv:
                parent[ru] = rv; forest.setdefault(u, []).append((v, C)); forest.setdefault(v, []).append((u, C))
            else: rest.append((u, v, C))
        phi = {}
        for node in forest:
            if node in phi: continue
            phi[node] = [0] * b; stack = [node]
            while stack:
                a = stack.pop()
                for nb, C in forest[a]:
                    if nb not in phi:
                        phi[nb] = [C[i] - phi[a][i] for i in range(b)]; stack.append(nb)
        H = HNF(b - 1); used = 0
        target = 2 if b % 2 else 1
        for u, v, C in rest:
            dvec = [C[i] - phi[u][i] - phi[v][i] for i in range(b)]
            assert sum(dvec) == 0
            if H.index() == 1: break
            if H.index() == target:  # odd b at index 2: only check that every remaining defect keeps the parity
                if sum(i * dvec[i] for i in range(b)) % 2: H.insert(dvec[1:])
                used += 1; continue
            H.insert(dvec[1:]); used += 1
        par = all(sum(i * (C[i] - phi[u][i] - phi[v][i]) for i in range(b)) % 2 == 0 for u, v, C in rest)
        idx = H.index()
        inv = smith([H.rows[c] for c in sorted(H.rows)]) if H.rows else []
        nontriv = [t for t in inv if t != 1]
        print(f"b={b} s={s} graph={graph} pairs={len(edges)} cycles_available={len(rest)} cycles_used={used} "
              f"rank={len(H.rows)} of {b - 1} index={idx} invariants!=1: {nontriv} all_defects_parity_even={par}", flush=True)

args = [int(a) for a in sys.argv[1:]]
for i in range(0, len(args), 2): run(args[i], args[i + 1])
