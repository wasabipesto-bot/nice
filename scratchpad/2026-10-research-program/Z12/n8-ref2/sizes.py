# N8-REFEREE-2: the size paragraph of §3 and the depth arithmetic, recomputed independently.
# kappa_i = 4^n (3^n/n!)^(1/2), n = n(i) = min(floor(i/6) - ceil(i/100) - 1, N), N = floor(log2(b)/2).
# Also: j(i) = i - n(i) >= 974; k >= ceil(i/100)+1; E1 exponents; the start lemma's depth condition.
import math

def log2kappa(n, c=3.0):
    return 2 * n + 0.5 * (n * math.log2(c) - math.lgamma(n + 1) / math.log(2))

def nfree(i):
    return i // 6 - (-(-i // 100)) - 1

def run(N, c=3.0, verbose=False):
    # uncapped part: i from 1153 while nfree(i) < N; capped part afterwards (closed form)
    tot = 0.0
    i = 1153
    minj = None
    first = None
    while nfree(i) < N:
        n = nfree(i)
        assert 1 <= n <= i // 6
        k = i // 6 - n
        assert k >= -(-i // 100) + 1
        j = i - n
        minj = j if minj is None else min(minj, j)
        lk = log2kappa(n, c)
        if first is None:
            first = (i, n, j, lk)
        tot += 2.0 ** lk
        i += 1
    icap = i
    return tot, minj, first, icap

print("# uncapped kappa sum (constant 3), per N (cap)")
for N in (4096, 5000, 8192):
    tot, minj, first, icap = run(N)
    lk = log2kappa(N)
    # capped: at most b/8 steps with b < 2^(2N+2): at most 2^(2N-1) steps
    capped = lk + (2 * N - 1)
    print(f"N={N}: sum_uncapped={tot:.4e}  min j={minj}  first (i,n,j,log2kappa)=({first[0]},{first[1]},{first[2]},{first[3]:.2f})"
          f"  cap from i={icap}  log2 kappa(N)={lk:.1f}  log2(capped total)<={capped:.1f}")

# i = 1152 itself (the referee's remark)
print("n(1152) =", nfree(1152), " log2 kappa =", round(log2kappa(nfree(1152)), 2))
# first i where kappa < 1
i = 12
while log2kappa(max(nfree(i), 1)) >= 0 or nfree(i) < 1:
    i += 1
print("first i with kappa_i < 1:", i, "n =", nfree(i))

# the constant: which residue constant c keeps the sum below 1e-12 .. and where it breaks
for c in (2.0, 2.5, 3.0, 3.5, 4.0, 5.0):
    tot, _, _, _ = run(4096, c)
    print(f"c={c}: uncapped sum = {tot:.3e}")

# E1 exponents at b = 2^8192 exactly (l >= 2^8191): log2 of 16^i*32*l^(-(k+1)/4) and 16^i*64*b^(-m/32)
def e1(i, n):
    m = i // 6
    k = m - n
    a = 4 * i + 5 - 8191 * (k + 1) / 4
    bb = 4 * i + 6 - 8192 * m / 32
    return a, bb
worst = max(max(e1(i, nfree(i))) for i in range(1153, 30000))
worst2 = max(max(e1(i - 1, nfree(i) - 1)) for i in range(1153, 30000))
print("max over 1153<=i<30000 of log2 E1 terms at (i,n(i)):", round(worst, 1), " at (i-1,n(i)-1):", round(worst2, 1))

# the start lemma (large component, q = l): 8*(1000*(2T+10)^2+1) <= 2^(s/30)
for T in (974, 1152):
    v = 8 * (1000 * (2 * T + 10) ** 2 + 1)
    print(f"T={T}: 8*(1000*(2T+10)^2+1) = {v} ; log2 = {math.log2(v):.3f} ; needs s/30 >= {math.ceil(math.log2(v))}")
print("s = 8192: s//30 =", 8192 // 30, "; s = 1080: s//30 =", 1080 // 30)
# the older prime-power start: 1000*(2T+10)^2 <= 2^(s/3)
print("prime-power start at T=1152: 1000*2314^2 =", 1000 * 2314 ** 2, "< 2^40 =", 2 ** 40)
# consumer arithmetic
print("budget: h1 + (11/10)(1/20) + 1/100 <= 1/10  =>  h1 <= ", 1 / 10 - 11 / 200 - 1 / 100)
