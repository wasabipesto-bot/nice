# pr340 referee B: #wide, rounding, samples, count / rowsNeeded, threshold; exact rationals (own code).
from fractions import Fraction as F
from math import floor, ceil

LIM = 4000
assert LIM <= 20000


def wide_formula(N, xi):
    return max(0, ceil(199 * N / 200 - xi) - ceil(N / 2 - xi))


def wide_brute(N, xi):
    lo = floor(N / 2 - xi) - 2
    hi = ceil(N) + 2
    return [j for j in range(lo, hi) if F(1, 2) <= (j + xi) / N < F(199, 200)]


st = dict(grids=0, mism=0, round_fail=0, quarter_fail_ge5=0, left=0, right=0, neg=0)
Ns = [F(k, 7) for k in range(35, 35 + 7 * 60)] + [F(5), F(1000), F(12345, 7), F(200), F(400)]
for N in Ns:
    xis = [F(m, 61) for m in range(61)]
    # exact endpoints: xi with N/2 - xi integral, and with 199N/200 - xi integral
    for x in (N / 2 - floor(N / 2), 199 * N / 200 - floor(199 * N / 200)):
        if 0 <= x < 1:
            xis.append(x)
    for xi in xis:
        br = wide_brute(N, xi)
        fo = wide_formula(N, xi)
        st['grids'] += 1
        if len(br) != fo or (br and br != list(range(br[0], br[0] + fo))):
            st['mism'] += 1
        if br and (br[0] + xi) / N == F(1, 2):
            st['left'] += 1
        if (ceil(199 * N / 200 - xi) + xi) / N == F(199, 200):
            st['right'] += 1   # the excluded right endpoint is a grid point
        if br and br[0] < 0:
            st['neg'] += 1
        if not abs(fo - F(99, 200) * N) < 1:
            st['round_fail'] += 1
        if N >= 5 and fo < N / 4:
            st['quarter_fail_ge5'] += 1
print(st)

# below 5: where does #wide >= N/4 fail? scan N = k/1000 on [3, 5], xi = m/200 plus endpoint xi
fails = []
for k in range(3000, 5001):
    N = F(k, 1000)
    xis = [F(m, 200) for m in range(200)] + [N / 2 - floor(N / 2), 199 * N / 200 - floor(199 * N / 200)]
    for xi in xis:
        if wide_formula(N, xi) < N / 4:
            fails.append((N, xi, wide_formula(N, xi)))
            break
print("N in [3,5] with some xi giving #wide < N/4:", len(fails), "largest N:", max(f[0] for f in fails) if fails else None,
      "smallest N > 4:", min((f for f in fails if f[0] > 4), default=None))
print("mutant N>=4: at N=4.02, xi=0: #wide =", wide_formula(F(402, 100), F(0)), "N/4 =", F(402, 100) / 4)
print("N=4 exactly, all xi=m/1000: min #wide =", min(wide_formula(F(4), F(m, 1000)) for m in range(1000)))
print("200/49 =", float(F(200, 49)))

# count chain: #good >= (delta/2) 4^-s #wide  ==>  #good >= floor(delta N/(8 4^s)); mutants with 1 and 4 in place of 8
cc = dict(cases=0, fail8=0, fail1=0, fail4=0, fail7=0)
ex = {}
for N in [F(5), F(11, 2), F(40), F(1000), F(4099), F(65536), F(10 ** 6)]:
    for xi in (F(0), F(1, 3), F(999, 1000)):
        w = wide_formula(N, xi)
        for s in (1, 2, 3, 5):
            for delta in (F(1, 7), F(1, 2), F(1), F(3, 2)):
                gmin = ceil(delta / 2 * w / F(4) ** s)   # least integer #good allowed by share_s >= (delta/2) p_s, p_s = 4^-s
                cc['cases'] += 1
                for name, c in (('fail8', 8), ('fail1', 1), ('fail4', 4), ('fail7', 7)):
                    if gmin < floor(delta * N / (c * F(4) ** s)):
                        cc[name] += 1
                        ex.setdefault(name, (N, xi, s, delta, gmin, floor(delta * N / (c * F(4) ** s))))
print(cc, ex)

# threshold: ceil((4MC/delta)^(1/25)) via exact integer root, C bracket
CL, CU = F(997174410595471937, 10 ** 15), F(997174410595471938, 10 ** 15)


def iroot_ceil(x, k):     # least integer B >= 0 with B^k >= x (x rational > 0)
    B = max(0, int(float(x) ** (1.0 / k)) - 2)
    while F(B) ** k < x:
        B += 1
    return B


for M, delta in ((F(1), F(1)), (F(1), F(1, 64)), (F(10 ** 6), F(1, 10 ** 6)), (F(1), F(1, 10 ** 60))):
    x = 4 * M * CU / delta
    B = iroot_ceil(x, 25)
    ok = 2 * M * CU / F(B) ** 25 <= delta / 2
    okm1 = B >= 2 and 2 * M * CL / F(B - 1) ** 25 <= delta / 2
    print("threshold M=%s delta=%s: B=%d, 2MC/B^25<=delta/2: %s, at B-1: %s" % (M, delta, B, ok, okm1))
# mutant exponent 1/26: a case where ceil(x^(1/26)) = B but B^25 < x
x = F(2) ** 25 + 1
print("mutant 1/26: x=2^25+1, ceil root26 =", iroot_ceil(x, 26), "; 2^25 >= x:", F(2) ** 25 >= x)
# mutant 1/24: ceil(x^(1/24)) >= ceil(x^(1/25)) for x >= 1; for x < 1 both <= 1 < 2 <= b: room
bad = [k for k in range(1, 3000) if iroot_ceil(F(k, 7), 24) < iroot_ceil(F(k, 7), 25) and max(2, iroot_ceil(F(k, 7), 24)) ** 25 < F(k, 7)]
print("mutant 1/24 failures on x = k/7 < 3000/7:", len(bad))
