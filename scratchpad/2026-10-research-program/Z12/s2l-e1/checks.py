"""S2L-E1 small checks: the rate arithmetic of Part 2 and the depth arithmetic of Part 4.
Pure arithmetic, no input files. Run: nice -n 19 timeout 20 python3 -I checks.py > checks.out"""
from decimal import Decimal as mpf, getcontext

getcontext().prec = 50
getcontext().Emin = -10**8
getcontext().Emax = 10**8


def log(x):
    return mpf(x).ln()


def sqrt(x):
    return mpf(x).sqrt()


class mp:
    @staticmethod
    def nstr(x, n):
        return f"{float(x):.{n}g}" if abs(mpf(x).adjusted()) < 300 else f"{mpf(x):.{n}E}"


LN2 = log(2)


def t_of(rho):  # tilt exponent (rho/2) log(2/rho) + rho
    return rho / 2 * log(2 / rho) + rho


def r_of(rho, eta, kappa=mpf(1) / 8):  # rate available from Theorem 20'
    return (mpf('0.6') * kappa * eta - rho / 2) * LN2


print("Part 2: choice rho = 1e-6*eta^2, kappa = 1/8")
for e in ['0.05', '0.01', '1e-3', '1e-6', '1e-12', '1e-100', '1e-10000', '1e-1000000']:
    eta = mpf(e)
    rho = mpf('1e-6') * eta ** 2
    t, r = t_of(rho), r_of(rho, eta)
    bound = sqrt(rho / 2) + rho
    rng = min(mpf('2e-6') * eta, eta / 512)
    print(f"eta={e:>10}  rho<=range:{rho <= rng}  t/eta={mp.nstr(t/eta,5)}  "
          f"sqrt-bound/eta={mp.nstr(bound/eta,5)}  r/eta={mp.nstr(r/eta,6)}  t<r:{t < r}  t/r={mp.nstr(t/r,4)}")

print("\nThe alternative choice rho = min(2e-6*eta, eta/512): where does t < r fail?")
for e in ['0.05', '1e-12', '1e-1000', '1e-20000', '1e-22000', '1e-23000', '1e-30000']:
    eta = mpf(e)
    rho = min(mpf('2e-6') * eta, eta / 512)
    t, r = t_of(rho), r_of(rho, eta)
    print(f"eta={e:>9}  t/r={mp.nstr(t/r,5)}  t<r:{t < r}")

print("\nu*log(1/u) <= sqrt(u) on (0,1]: min of sqrt(u)-u*log(1/u) on a grid")
m = min(sqrt(mpf(k) / 10**4) - (mpf(k) / 10**4) * log(mpf(10**4) / k) for k in range(1, 10**4 + 1))
print("min =", mp.nstr(m, 6), " (analytic: s(1+2 s ln s) >= s(1-2/e) >= 0, u = s^2)")

print("\nPart 4: depth condition 8*(1000*(2T+10)^2+1) <= 2^floor(s/30)")
for T in (974, 1000, 1100, 1152):
    v = 8 * (1000 * (2 * T + 10) ** 2 + 1)
    k = v.bit_length()  # least k with v <= 2^k (v not a power of 2)
    print(f"T={T}: value={v}  least k with value<=2^k: {k}  (2^35={2**35}, 2^36={2**36})")
print("s >= 1080 gives floor(s/30) >= 36:", 1080 // 30)


def n_of(i, N):  # N8: n(i) = min(floor(i/6) - ceil(i/100) - 1, N)
    return min(i // 6 - (-(-i // 100)) - 1, N)


for N in (4096, 60000):
    js = [i - n_of(i, N) for i in range(1153, 200001)]
    mono = all(js[k] <= js[k + 1] for k in range(len(js) - 1))
    print(f"N={N}: j(1153)={js[0]}, n(1153)={n_of(1153, N)}, j nondecreasing on 1153..200000: {mono}")

print("\nPart 4: TransferRate refutation at (u,k,r) = (12,191,960)")
u, k, r = 12, 191, 960
print("constraints:", 12 <= u, 80 * u <= r, r + 16 * u <= 192 * u, k + 1 == 16 * u)
print("forced S <= 2^(k+1) = 2^", k + 1, "; needed S >= 111*20^(4(r+k+1)) = 111*20^", 4 * (r + k + 1))
for l in (3, 5, 7, 11):  # brute-force count at tiny k, the same shape: #{x < b^(k+1) : b^(k+1) | 2*l^(k+1)*x}
    b = 2 * l
    for kk in (1, 2):
        B = b ** (kk + 1)
        cnt = sum(1 for x in range(B) if (2 * l ** (kk + 1) * x) % B == 0)
        print(f"  b={b} k={kk}: count={cnt} = 2*l^(k+1)={2*l**(kk+1)}; bound S<=2B/count={2*B//cnt} = 2^(k+1)={2**(kk+1)}")

print("\nPart 5: closing chain 16/25 - 5/25 = 11/25:", mpf(4) / 5 * mpf(4) / 5 - mpf(1) / 5 == mpf(11) / 25)
print("independent_bound budget with N8: 1e-10 + 0.055 + 0.01 =", 1e-10 + 0.055 + 0.01, "<= 0.1")
print("with 0.035: 0.035+0.055+0.01 =", round(0.035 + 0.055 + 0.01, 12), "; with 0.002:", round(0.002 + 0.055 + 0.01, 12))
print("exterior: 5*(1/100 + 1/10) =", 5 * (0.01 + 0.1), "<= 1")
