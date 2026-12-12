"""Auditor's independent numeric checks for the edge package (run: nice -n 19 timeout 300 python3 -I checks.py)."""
import math

def ndig(b, x):
    c = 0
    while x:
        x //= b; c += 1
    return c

# 1. b = 1 mod 5 => I_b (his definition: n < b^((b-2)//5+1), len n^2 + len n^3 = b) is empty, small bases
print("== I_b sizes for small bases (his definition)")
for b in range(2, 17):
    rb = (b - 2) // 5 + 1
    I = [n for n in range(b ** rb) if ndig(b, n * n) + ndig(b, n ** 3) == b]
    print(b, b % 5, len(I))
# structural reason: n with L digits => len n^2 in {2L-1, 2L}, len n^3 in {3L-2, 3L-1, 3L}: sum in 5L-3..5L, never = 1 mod 5
print("sum residues mod 5:", sorted({(a + c) % 5 for L in range(1, 50) for a in (2*L-1, 2*L) for c in (3*L-2, 3*L-1, 3*L)}))

# 2. E1 non-vacuity at b = 2^100, j = rho = sigma = 1, s = 0, T = lam + kap
b = 2 ** 100; l = int(math.log2(b)); assert 2 ** l == b
for (j, rho, sigma) in [(1, 1, 1), (2, 2, 1), (10, 1, 2)]:
    lam = (161 * j + 53 * rho + sigma + 3) * (l + 1); kap = 26 * (3 * j + rho) + 1
    s = 0; T = s + lam + kap
    lo = s + 2 * lam; hi2 = 2 * (s + T) - kap - 2; hi3 = 3 * (s + T) - kap - 2
    print(f"E1 j={j} rho={rho} sigma={sigma}: lam={lam} kap={kap} T={T} e=2 positions [{lo},{hi2}] ({hi2-lo+1}) e=3 [{lo},{hi3}] ({hi3-lo+1}); #E <= b^(lam-sigma)")
    # with s = lam (E1_block / E3 require lam <= s)
    s = lam; T = s + lam + kap; m = s + T
    print(f"   s=lam: T={T}, m={m}, 2s+lam+kap={2*s+lam+kap} <= m: {2*s+lam+kap <= m}, e=2 positions [{s+2*lam},{2*m-kap-2}], 3m<=b: {3*m <= b}")

# 3. LLN numbers at b = 2^100 and 2^200
for e in (100, 200, 1000):
    b = 2 ** e; l = e
    for t in (2, 10):
        thr = t * math.sqrt(b) + 4000 * (l + 1) ** 2
        print(f"LLN b=2^{e} t={t}: threshold/b = {thr / b:.3e}, 3/t^2 = {3 / t**2}")
    eps_min = 8000 * (l + 1) ** 2 / b
    print(f"  almost_all_lower: eps >= {eps_min:.3e}; at eps=0.001 fraction bound 12/(eps^2 b) = {12 / (1e-6 * b):.3e}")

# 4. theta
print("1-1/e =", 1 - math.exp(-1), " 0.6405 - (1-1/e) =", 0.6405 - (1 - math.exp(-1)))
y, G = 0.19999, 0.79999
print("numericsT at the edge:", y + (1 - y) * (1 - math.exp(-G) - 1e-6))
# LLN params: KL, lamL, kapL at b = 2^100
l = 100; KL = 2 * (l + 1) + 6; lamL = (161 * KL + 53 * 2 + 1 + 3) * (l + 1); kapL = 26 * (3 * KL + 2) + 1
L = (2 ** 100 + 3) // 5
print("KL", KL, "lamL", lamL, "kapL", kapL, "3lamL+kapL+2 <= LL:", 3 * lamL + kapL + 2 <= L)
print("lamT at 2^100:", (161 * 10 + 53 + 2 + 3) * 101, "= 1668*101:", 1668 * 101)
