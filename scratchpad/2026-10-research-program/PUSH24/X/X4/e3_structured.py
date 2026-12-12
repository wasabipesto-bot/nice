"""X4 / E3: the 'cheap' frequency families and what they certify (b = 12, square event, s = 1, j = 1).

(a) Subgroup K_k = {A : b^(w-k) | A} (frequencies that see only the low k digits of n^2). Claim [P]:
    sum_{A in K_k} ghat(A) S(A) = sum_x P(g(m) = 1 | m = n_x^2 mod b^k) = (#x passing positions < k) * prod_{t>=k} |allowed_t|/b,
    i.e. the low-digit tree node at depth k with the uniform model above it. Checked exactly for k = 0..w.
(b) Low frequencies |A| <= N/b^k (centred), the family that resolves leading digits: the share of
    T = sum |ghat S| they carry, and the certificate bound Re(sum over the family) + sum over the rest of |ghat S|.
(c) Share of T carried by frequencies whose ghat vanishes (F5-type zeros) -- none by definition -- and the share
    of frequencies with ghat = 0 (how much the vanishing saves).
usage: python3 -I e3_structured.py b r lead
"""
import sys, cmath, math

def digits(x, b):
    out = []
    while x:
        out.append(x % b); x //= b
    return out

b, r0, lead0 = (int(a) for a in sys.argv[1:4]); s, j = 1, 1
lo = 1
while len(digits(lo*lo, b)) + len(digits(lo**3, b)) < b: lo += 1
hi = lo
while len(digits(hi*hi, b)) + len(digits(hi**3, b)) == b: hi += 1
Ln = len(digits(lo, b)); w = len(digits(lo*lo, b)); N = b**w; TP = 2*math.pi
pts = [n for n in range(lo, hi) if n % b == r0 and n // b**(Ln-1) == lead0]
d2 = [digits(n*n, b) for n in pts]; d3 = [digits(n**3, b) for n in pts]
c2 = [t for t in range(w) if all(d[t] == d2[0][t] for d in d2)]
c3 = [t for t in range(len(d3[0])) if all(d[t] == d3[0][t] for d in d3)]
U = [d2[0][t] for t in c2] + [d3[0][t] for t in c3]
assert len(set(U)) == len(U)
C = sorted(set(range(b)) - set(U))
allowed = [list(range(b)) if t in c2 else C for t in range(w)]
pw = [n*n for n in pts]; X = len(pts)
cnt = sum(1 for d in d2 if all(d[t] in allowed[t] for t in range(w)))
print(f"# b={b} subtree r={r0} lead={lead0}: X={X}, certified square positions {c2}, |C|={len(C)}, count(E)={cnt}, N={N}")
phit = []
for t in range(w):
    M = b**(w-t)
    phit.append((M, [sum(cmath.exp(-1j*TP*d*a/M) for d in allowed[t])/b for a in range(M)]))
tau = {}
zeros = 0
for A in range(N):
    g = 1+0j
    for M, tab in phit: g *= tab[A % M]
    if abs(g) < 1e-15: zeros += 1; continue
    tau[A] = g*sum(cmath.exp(1j*TP*((A*m) % N)/N) for m in pw)
T = sum(abs(v) for v in tau.values())
print(f"# T = {T:.3f}; frequencies with ghat = 0: {zeros} of {N} ({zeros/N:.3f})")
print("# (a) subgroup K_k: k | sum over K_k (real) | tree prediction | #K_k | certificate Re(K_k)+tail")
for k in range(w+1):
    K = [A for A in tau if A % b**(w-k) == 0]
    part = sum(tau[A] for A in K)
    passing = sum(1 for m in pw if all(digits(m, b)[t] in allowed[t] for t in range(k)))
    pred = passing
    for t in range(k, w): pred *= len(allowed[t])/b
    cert = part.real + (T - sum(abs(tau[A]) for A in K))
    print(f"  {k} | {part.real:10.5f} (im {part.imag:+.1e}) | {pred:10.5f} | {len(K):7d} | {cert:10.3f}")
print("# (b) low frequencies |A| <= N/b^k: k | #family | share of T | certificate")
for k in range(w, -1, -1):
    lim = N // b**k
    K = [A for A in tau if min(A, N-A) <= lim]
    part = sum(tau[A] for A in K)
    sh = sum(abs(tau[A]) for A in K)
    print(f"  {k} | {len(K):7d} | {sh/T:6.3f} | {part.real + T - sh:10.3f}")
