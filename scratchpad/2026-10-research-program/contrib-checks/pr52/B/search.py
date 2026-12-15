# Referee B, PR 52: exact search for nice [a]^u[c]^v in b = 4*3^j+1, j small, pruned by my certified end bounds
# (v <= J(c), u <= K(a) for 1 <= a, c <= m-1; digits 0 and m are not pruned). Every remaining word is checked in full.
import sys
sys.path.insert(0, '.')
import ends, io, contextlib
def digits(x, b):
    out = []
    while x: x, r = divmod(x, b); out.append(r)
    return out
for j in map(int, sys.argv[1:]):
    m = 4 * 3 ** j; b = m + 1; L = -(-b // 5)
    with contextlib.redirect_stdout(io.StringIO()):
        Jl, Kh = ends.ends(j)
    Jl[m] = Kh[m] = L; Jl[0] = L
    checked = 0; nice = []
    for a in range(1, m + 1):
        for c in range(0, m + 1):
            if a == c or Kh[a] + Jl[c] < L: continue
            for u in range(max(1, L - Jl[c]), min(L - 1, Kh[a]) + 1):
                v = L - u
                n = (a * (b ** L - b ** v) + c * (b ** v - 1)) // m
                d = digits(n * n, b) + digits(n ** 3, b); checked += 1
                if len(d) == b and len(set(d)) == b: nice.append((a, c, u, v))
    print(f"j={j} b={b} L={L}: words checked in full {checked}, nice {nice}")
