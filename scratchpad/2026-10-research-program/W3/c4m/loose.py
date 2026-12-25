# Loose end of brief C4M: the 326 x 2 (W*) rectangle at pinned b = 26, recomputed from the pinned definitions.
# Pinned: L = floor((b+3)/5), s = floor(L/2), e = L - 2s, B = b^s, U = b^(L-s), valid x in [U/b, U), y < B,
# window(x, y) = floor(n^3 / b^L) mod B (digits L .. L+s-1 of n^3), n = xB + y.
# (C*) at y: n^3 mod b^(L+s) the same for all x in X.  A carry: some y in Y where (C*) fails.
import sys
b = int(sys.argv[1]) if len(sys.argv) > 1 else 26
Y = [int(t) for t in sys.argv[2].split(',')] if len(sys.argv) > 2 else [0, 338]
x_in = int(sys.argv[3]) if len(sys.argv) > 3 else 697
L = (b + 3) // 5; s = L // 2; e = L - 2 * s
B = b ** s; U = b ** (L - s); N = B * U; BL = b ** L; PW = b ** (L + s)
print(f"b={b} L={L} s={s} e={e} B={B} U={U} N={N}")
def win(x, y): return ((x * B + y) ** 3 // BL) % B
def cube(x, y): return ((x * B + y) ** 3) % PW
xs = range(U // b, U)
key = {x: tuple(win(x, y) for y in Y) for x in xs}
X = [x for x in xs if key[x] == key[x_in]]
print(f"class of x={x_in} under windows at Y={Y}: |X| = {len(X)}; first: {X[:12]}; windows {key[x_in]}")
# closure: every y < B on which the window is constant on X
clos = [y for y in range(B) if len({win(x, y) for x in X}) == 1]
print(f"closure (all y < B with constant window on X): {clos}")
for y in Y:
    cubes = {}
    for x in X: cubes.setdefault(cube(x, y), []).append(x)
    T = {x: ((x * B + y) ** 3 - y ** 3) // B for x in X}
    t0 = T[X[0]]
    deltas = [((T[x] - t0 + N // 2) % N) - N // 2 for x in X]
    isC = all(cube(x, y) == (y ** 3) % PW for x in X)
    print(f"y={y}: number of distinct cubes mod b^(L+s) on X = {len(cubes)} (1 means no carry at y); (C) at y: {isC}; "
          f"max |T(x,y)-T(x0,y) mod N|/U = {max(abs(d) for d in deltas)/U:.4f}")
# (C*)-classes of X w.r.t. all of Y
cls = {}
for x in X: cls.setdefault(tuple(cube(x, y) for y in Y), []).append(x)
print(f"(C*)-classes of X w.r.t. Y: m = {len(cls)}, sizes (sorted, top 10) {sorted(map(len, cls.values()), reverse=True)[:10]}")
r = len(X) * len(Y)
print(f"|X||Y| = {r}; / b^(s+e/3) = {r / b ** (s + e / 3):.5f}; / b^((s+e)/2) = {r / b ** ((s + e) / 2):.4f}")
