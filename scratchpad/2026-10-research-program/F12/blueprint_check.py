#!/usr/bin/env python3
"""blueprint_check.py: exact and numerical tests of every statement and constant of
F12/BLUEPRINT-F12.md (conjecture 12 for prime b - 1, b >= 2^24).  Python 3 standard library only.

Run (on eventeo, never on ivory):
    nice -n 10 python3 -I blueprint_check.py [section letters] > blueprint_check.out
Sections follow the Lean modules of the scratch package (F12/scratch-12-snapshot/F12/*.lean); the
name in brackets is the Lean theorem tested, with exactly its hypotheses.
  A Digits   B Forms   C Bridge   D Trig   E Expsum   F Split   G Cert (real collision-free windows)
  H Endgame (constants at the extreme parameters, arithmetic, full-scale kernels)
  I core_hi / core_lo at full scale (first prime b - 1 with b >= 2^24)
Each line gives the number of instances and of failures; the last line is the total of failures.
"""
import sys, math, cmath, random
from fractions import Fraction as Fr

random.seed(20261214)
FAIL = 0
def report(name, n, bad, extra=""):
    global FAIL
    FAIL += bad
    print(f"[{name}] instances {n}, failures {bad} {extra}", flush=True)

# ---------------------------------------------------------------------------------------------
# definitions, exactly as in F12/Defs.lean
# ---------------------------------------------------------------------------------------------
def dig(b, N, i): return N // b ** i % b                     # Niceness.dig
def digits(b, N):                                            # Nat.digits (b >= 2)
    out = []
    while N > 0:
        out.append(N % b); N //= b
    return out
def length(b, N): return len(digits(b, N))                   # Niceness.len
def tworun(b, a, c, u, v):                                   # ofDigits (replicate v c ++ replicate u a)
    return sum(c * b ** t for t in range(v)) + sum(a * b ** (v + t) for t in range(u))
def TT(b): return (b - 50) // 20 if b >= 50 else 0
def sqHi(b, x, k):
    m = b - 1; return b * ((x * x * (1 + k * m)) % (m * m)) // (m * m)
def sqLo(b, x, i):
    m = b - 1; return b * ((x * x * (i * m + (b - 2))) % (m * m)) // (m * m)
def cubeNum(m, x, k): return x ** 3 * (m * m * (k * (k - 1) // 2) + m * k + 1)
def cubeDig(b, x, k):
    m = b - 1; return b * (cubeNum(m, x, k) % m ** 3) // m ** 3
def ct(b, h): return ((2 * b - h) + math.sin(math.pi * h / b) / math.sin(math.pi / b)) / (4 * b * b)
def Psi(b, theta):
    return ct(b, 0) + 2 * sum(ct(b, h) * math.cos(2 * math.pi * h * theta) for h in range(1, 2 * b - 1))
def Psi_closed_form(b, theta):
    x = math.cos(2 * math.pi * theta); y = math.cos(math.pi / b)
    return (1 - math.cos(4 * math.pi * b * theta)) * (1 - y) / (4 * b * b * (1 - x) * (x - y))
def ee(t): return cmath.exp(2j * math.pi * t)
def eeq(num, den): return ee((num % den) / den)              # ee(num/den) with exact reduction
def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
def distInt(q): return abs(q - round(q))                     # for Fractions: exact
def median_split(T, a, b_):
    """the construction of the blueprint: theta = least value with T <= 2 #{j < T : b_j <= theta}"""
    theta = 0
    while not T <= 2 * sum(1 for j in range(T) if b_[j] <= theta): theta += 1
    Jm = [j for j in range(T) if b_[j] <= theta]; Jp = [j for j in range(T) if b_[j] >= theta]
    Ip = [i for i in range(T) if a[i] >= theta]; Im = [i for i in range(T) if a[i] < theta]
    if 2 * len(Ip) >= T: return Ip, Jm, 0
    return Im, Jp, 1

SECT = sys.argv[1] if len(sys.argv) > 1 else "ABCDEFGHI"

# =============================================================================================
if "A" in SECT:
    print("--- A. Digits")
    # [dig_of_approx] 2 <= b, 0 < Q, not Q | b Z, Q N < Z b^(i+1) + b^i, Z b^(i+1) < Q N + b^i
    #    ==> dig b N i = b * (Z % Q) / Q
    n = bad = 0; cn = cbad = 0
    for _ in range(60000):
        b = random.randint(2, 30); Q = random.randint(1, 400); i = random.randint(0, 6); Z = random.randint(0, 5000)
        lo = max((Z * b ** (i + 1) - b ** i) // Q + 1, 0); hi = (Z * b ** (i + 1) + b ** i - 1) // Q
        if hi < lo: continue
        Ns = range(lo, hi + 1) if hi - lo < 12 else [lo, lo + 1, hi - 1, hi] + [random.randint(lo, hi) for _ in range(6)]
        for N in Ns:
            if not (Q * N < Z * b ** (i + 1) + b ** i and Z * b ** (i + 1) < Q * N + b ** i): continue
            ok = dig(b, N, i) == b * (Z % Q) // Q
            if (b * Z) % Q != 0:
                n += 1; bad += (not ok)
            else:
                cn += 1; cbad += (not ok)
    report("dig_of_approx", n, bad, f"(control: without 'not Q | bZ' it fails in {cbad} of {cn})")
    n = bad = 0
    for m in range(1, 60):
        for k in range(0, 80):
            n += 1
            if ((m + 1) ** k - (1 + k * m)) % (m * m) != 0: bad += 1                                   # pow_b_mod_sq
            if ((m + 1) ** k - (1 + k * m + math.comb(k, 2) * m * m)) % m ** 3 != 0: bad += 1          # pow_b_mod_cube
            if ((k * m + (m - 1)) * (m + 1) ** (k + 1) + 1) % (m * m) != 0: bad += 1                   # inv_pow_sq
            kk = -k - 1
            if ((m * m * (kk * (kk - 1) // 2) + m * kk + 1) * (m + 1) ** (k + 1) - 1) % m ** 3 != 0: bad += 1   # inv_pow_cube
            if 2 * (kk * (kk - 1) // 2) != kk * (kk - 1) or 2 * (k * (k - 1) // 2) != k * (k - 1): bad += 1     # two_mul_choose_int
    report("pow_b_mod_sq, pow_b_mod_cube, inv_pow_sq, inv_pow_cube, two_mul_choose_int", n, bad)
    # two-run numbers (a = c and c = 0 included; u >= 1)
    n = bad = 0
    def tr(b, a, c, u, v):
        global n, bad
        N = tworun(b, a, c, u, v); L = u + v; n += 1
        if digits(b, N) != [c] * v + [a] * u: return            # the hypothesis hd (fails only when a = 0)
        if (b - 1) * N != a * b ** L - (a - c) * b ** v - c: bad += 1                 # tworun_val
        if not (b ** (L - 1) <= N < b ** L): bad += 1                                 # tworun_bounds (u >= 1)
        if v >= 1 and N % b != c: bad += 1                                            # tworun_mod
        if v >= 2 and N % b ** 2 != c * (b + 1): bad += 1                             # tworun_mod_sq
    for b in range(2, 14):
        for a in range(0, b):
            for c in range(0, b):
                for u in range(1, 7):
                    for v in range(0, 7): tr(b, a, c, u, v)
    report("tworun_val, tworun_bounds, tworun_mod, tworun_mod_sq", n, bad)
    n = bad = 0
    for _ in range(40000):
        b = random.randint(2, 40); L = random.randint(0, 9)
        N = random.randint(0, b ** L - 1) if L > 0 else 0
        n += 1
        if not length(b, N * N) <= 2 * L: bad += 1                                    # len_sq_le
        if not length(b, N ** 3) <= 3 * L: bad += 1                                   # len_cu_le
        if L >= 1:
            N = random.randint(b ** (L - 1), b ** (L + 1))
            if not 2 * L - 1 <= length(b, N * N): bad += 1                            # len_sq_ge
            if not 3 * L - 2 <= length(b, N ** 3): bad += 1                           # len_cu_ge
        N = random.randint(0, 10 ** 6); i = random.randint(0, 30)
        if dig(b, N, i) != 0 and not i < length(b, N): bad += 1                       # lt_len_of_dig_ne_zero
    report("len_sq_le, len_cu_le, len_sq_ge, len_cu_ge, lt_len_of_dig_ne_zero", n, bad)
    # niceness: on the nice numbers of small bases (definition), and on pandigital words in general
    n = bad = 0
    for b in range(2, 45):
        for N in range(1, min(b ** 4, 40000)):
            w = digits(b, N * N) + digits(b, N ** 3)
            if sorted(w) != list(range(b)): continue
            n += 1; l2, l3 = length(b, N * N), length(b, N ** 3)
            if l2 + l3 != b: bad += 1                                                 # nice_len
            if any(dig(b, N * N, i) == dig(b, N ** 3, j) for i in range(l2) for j in range(l3)): bad += 1   # nice_cross
            if any(dig(b, N * N, i) == dig(b, N * N, j) for i in range(l2) for j in range(i)): bad += 1     # nice_sq_inj
            if any(dig(b, N ** 3, i) == dig(b, N ** 3, j) for i in range(l3) for j in range(i)): bad += 1   # nice_cu_inj
            L = length(b, N)
            if not b <= 5 * L: bad += 1                                               # nice_five
    report("nice_len, nice_cross, nice_sq_inj, nice_cu_inj, nice_five (nice n < min(b^4, 40000), b < 45)", n, bad)

# =============================================================================================
if "B" in SECT:
    print("--- B. Forms")
    n = bad = 0; cn = cbad = 0
    for b in range(3, 90):
        m = b - 1
        for x in range(0, m):
            s = x * x % m; q = x * x // m
            for k in range(0, 2 * m + 3):
                ok = True
                if not (sqHi(b, x, k) < b and sqLo(b, x, k) < b and cubeDig(b, x, k) < b and cubeDig(b, x, -k) < b): ok = False   # *_lt
                if (sqHi(b, x, k) + s) % b != (q + (k + 1) * s) % m: ok = False                                # sqHi_form
                if sqLo(b, x, k) != ((k * s + (b - 2 - q)) % m + s + 1) % b: ok = False                        # sqLo_form
                if (sqHi(b, x, k) - (-s + ((q + s) + k * s) % m)) % b != 0: ok = False                         # sqHi_ap
                if (sqLo(b, x, k + 1) - ((s + 1) + ((s + (b - 2 - q)) + k * s) % m)) % b != 0: ok = False      # sqLo_ap
                if s > 0:
                    n += 1; bad += (not ok)
                else:
                    cn += 1; cbad += (not ok)
    report("sqHi_lt, sqLo_lt, cubeDig_lt, sqHi_form, sqLo_form, sqHi_ap, sqLo_ap (b < 90, x < m, 0 < x^2 % m)", n, bad,
           f"(control: with x^2 % m = 0 they fail in {cbad} of {cn})")
    # the same forms at the size of the theorem and at random larger bases (random x with x^2 % m != 0, random positions)
    n = bad = 0
    for _ in range(60000):
        b = random.choice([2 ** 24, 2 ** 24 + 44, 16777260, random.randint(90, 10 ** 6), random.randint(10 ** 6, 10 ** 12)])
        m = b - 1; x = random.choice([1, 2, 3, m - 1, m - 2, random.randint(1, m - 1)]); s_ = x * x % m; q = x * x // m
        if s_ == 0: continue
        k = random.choice([0, 1, 2, 3, random.randint(0, 2 * m), random.randint(0, 10 ** 15)])
        n += 1
        if not (sqHi(b, x, k) < b and sqLo(b, x, k) < b): bad += 1
        if (sqHi(b, x, k) + s_) % b != (q + (k + 1) * s_) % m: bad += 1
        if sqLo(b, x, k) != ((k * s_ + (b - 2 - q)) % m + s_ + 1) % b: bad += 1
        if (sqHi(b, x, k) - (-s_ + ((q + s_) + k * s_) % m)) % b != 0: bad += 1
        if (sqLo(b, x, k + 1) - ((s_ + 1) + ((s_ + (b - 2 - q)) + k * s_) % m)) % b != 0: bad += 1
    report("sqHi_form, sqLo_form, sqHi_ap, sqLo_ap at b = 2^24, 2^24 + 44, 16777260 and random b up to 10^12", n, bad)
    n = bad = 0
    for b in range(2, 34):
        m = b - 1
        for x in range(0, m + 2):
            for k in range(-25, 26):
                n += 1
                Nk = cubeNum(m, x, k); fr = Fr(Nk, m ** 3) - (Nk // m ** 3)
                if math.floor(b * fr) != cubeDig(b, x, k): bad += 1                                            # cubeDig_eq_floor
                ph = x ** 3 * (k * (k - 1) / 2) / m + x ** 3 / m ** 2 * k + x ** 3 / m ** 3
                if abs(ph - Nk / m ** 3) > 1e-9 * (1 + abs(ph)): bad += 1                                      # phase_eq
                if is_prime(m) and x % m != 0 and (b * Nk) % m ** 3 == 0: bad += 1                             # phase_not_int
    report("cubeDig_eq_floor, phase_eq (b < 34), phase_not_int (prime m, m does not divide x)", n, bad)

# =============================================================================================
if "C" in SECT:
    print("--- C. Bridge")
    n = bad = 0; out = {"sq_hi": 0, "cu_hi": 0, "sq_lo": 0, "cu_lo": 0}; outbad = dict(out)
    def test(b, a, c, u, v):
        global n, bad
        m = b - 1; L = u + v; N = tworun(b, a, c, u, v)
        N2, N3 = N * N, N ** 3
        if 1 <= a and a + 2 <= b:
            for k in range(0, u + 2):
                if 2 * L - 1 - k >= 0:
                    ok = dig(b, N2, 2 * L - 1 - k) == sqHi(b, a, k)
                    if k + 4 <= u: n += 1; bad += (not ok)                 # sq_hi
                    else: out["sq_hi"] += 1; outbad["sq_hi"] += (not ok)
                if 3 * L - 1 - k >= 0:
                    ok = dig(b, N3, 3 * L - 1 - k) == cubeDig(b, a, k)
                    if k + 5 <= u: n += 1; bad += (not ok)                 # cu_hi
                    else: out["cu_hi"] += 1; outbad["cu_hi"] += (not ok)
        if 1 <= c and c + 2 <= b:
            for i in range(0, v):
                ok = dig(b, N2, i) == sqLo(b, c, i)
                if i >= 2: n += 1; bad += (not ok)                         # sq_lo
                else: out["sq_lo"] += 1; outbad["sq_lo"] += (not ok)
                ok = dig(b, N3, i) == cubeDig(b, c, -i - 1)
                if i >= 3: n += 1; bad += (not ok)                         # cu_lo
                else: out["cu_lo"] += 1; outbad["cu_lo"] += (not ok)
    for b in range(3, 21):                       # every a (>= 1), c (a = c included), runs up to 8 + 8
        for a in range(1, b):
            for c in range(0, b):
                for u in range(1, 9):
                    for v in range(1, 9): test(b, a, c, u, v)
    for _ in range(3000):
        b = random.randint(21, 3000); a = random.randint(1, b - 1); c = random.randint(0, b - 1)
        test(b, a, c, random.randint(1, 40), random.randint(1, 40))
    for b in (2 ** 24, 2 ** 24 + 3, 16777260):  # the size of the theorem, short runs
        for _ in range(60):
            a = random.choice([1, 2, b - 3, b - 2, random.randint(1, b - 2)])
            c = random.choice([0, 1, 2, b - 3, b - 2, random.randint(1, b - 2)])
            test(b, a, c, random.randint(1, 14), random.randint(1, 14))
    report("sq_hi (k+4<=u), cu_hi (k+5<=u), sq_lo (2<=i<v), cu_lo (3<=i<v)", n, bad,
           "(control, outside these ranges the formulas fail in: " + ", ".join(f"{k} {outbad[k]} of {out[k]}" for k in out) + ")")
    # special digits; the hypothesis hd (Nat.digits b n = replicate v c ++ replicate u a) is checked on the number,
    # so that each statement is tested with exactly its hypotheses (u = 0 or v = 0 included where the statement allows it)
    n = bad = 0
    def hd(b, N, a, c, u, v): return digits(b, N) == [c] * v + [a] * u
    for b in list(range(2, 40)) + [2 ** 24, 2 ** 24 + 3]:
        m = b - 1; small = b < 40
        if b >= 6:
            n += 4
            if sqHi(b, 1, 1) != 1: bad += 1                                # sqHi_one
            if cubeDig(b, 1, 2) != 1: bad += 1                             # cubeDig_one
            if sqHi(b, b - 2, 4) != 2: bad += 1                            # sqHi_top1
            if cubeDig(b, b - 2, 2) != 2: bad += 1                         # cubeDig_top1
        rng = range(0, 7) if small else (0, 1, 2, 3, 9)
        for u in rng:
            for v in rng:
                L = u + v
                for a in (range(0, b) if small else (1, 2, m - 1, m)):
                    for c in (0, 1):                                       # lo_unit: 2 <= b, c <= 1, 1 <= v
                        N = tworun(b, a, c, u, v)
                        if v >= 1 and c < b and hd(b, N, a, c, u, v):
                            n += 1
                            if dig(b, N * N, 0) != dig(b, N ** 3, 0): bad += 1
                    N = tworun(b, a, b - 1, u, v)                          # lo_top: 3 <= b, 2 <= v
                    if b >= 3 and v >= 2 and hd(b, N, a, b - 1, u, v):
                        n += 1
                        if not (dig(b, N ** 3, 0) == b - 1 and dig(b, N ** 3, 1) == b - 1): bad += 1
                    N = tworun(b, a, b - 2, u, v)                          # lo_top1: 6 <= b, 2 <= v
                    if b >= 6 and v >= 2 and hd(b, N, a, b - 2, u, v):
                        n += 1
                        if not (dig(b, N * N, 0) == 4 and dig(b, N * N, 1) == 4): bad += 1
                for c in (range(0, b) if small else (0, 1, 2, m - 1, m)):
                    N = tworun(b, b - 1, c, u, v)                          # hi_top: 3 <= b, 2 <= u, c < b
                    if b >= 3 and u >= 2 and hd(b, N, b - 1, c, u, v):
                        n += 1
                        if not (dig(b, N * N, 2 * L - 1) == b - 1 and dig(b, N ** 3, 3 * L - 1) == b - 1): bad += 1
    report("lo_unit, lo_top, lo_top1, hi_top, sqHi_one, cubeDig_one, sqHi_top1, cubeDig_top1", n, bad)
    # the statement conj12_prime itself where it can be reached by brute force: every b <= 40 with b - 1 prime:
    # which two-run numbers are nice (so the bridge's case analysis loses nothing at small size; the theorem is for b >= 2^24)
    n = 0; nice = []
    for b in range(3, 41):
        if not is_prime(b - 1): continue
        for L in range(max(2, (b + 4) // 5 - 1), (b + 4) // 5 + 2):
            for u in range(1, L):
                v = L - u
                for a in range(1, b):
                    for c in range(0, b):
                        if a == c: continue
                        N = tworun(b, a, c, u, v); n += 1
                        if sorted(digits(b, N * N) + digits(b, N ** 3)) == list(range(b)): nice.append((b, N))
    print(f"   (two-run numbers of the possible lengths in bases b <= 40 with b-1 prime: {n} tested, nice: {nice})")

# =============================================================================================
if "D" in SECT:
    print("--- D. Trig")
    n = bad = 0; worst = 0.0
    for b in (2, 3, 4, 5, 7, 12, 30, 61, 200):
        for h in range(0, 2 * b + 1):
            n += 1
            if ct(b, h) < -1e-15: bad += 1                                                             # ct_nonneg
        n += 6
        if abs(ct(b, 0) - 1 / (2 * b)) > 1e-15: bad += 1                                               # ct_zero
        if abs(ct(b, b - 1) - (b + 2) / (4 * b * b)) > 1e-15: bad += 1                                 # ct_res
        if ct(b, 2 * b - 2) > 3 / b ** 4: bad += 1                                                     # ct_top
        if abs(ct(b, 2 * b - 2) - (1 - math.cos(math.pi / b)) / (2 * b * b)) > 1e-15: bad += 1
        if abs(ct(b, 2 * b - 1)) > 1e-15: bad += 1
        if abs(Psi(b, 0.0) - 1) > 1e-12: bad += 1                                                      # Psi_zero
        for _ in range(400):
            t = random.uniform(-2, 2); n += 1
            x = math.cos(2 * math.pi * t); y = math.cos(math.pi / b)
            lhs = 4 * b * b * Psi(b, t) * (1 - x) * (x - y); rhs = (1 - math.cos(4 * math.pi * b * t)) * (1 - y)
            worst = max(worst, abs(lhs - rhs) / (b * b))
            if abs(lhs - rhs) > 1e-10 * b * b: bad += 1                                                # Psi_closed
            if x < y and Psi(b, t) > 1e-13: bad += 1                                                   # Psi_nonpos
    report("ct_nonneg, ct_zero, ct_res, ct_top, Psi_zero, Psi_closed, Psi_nonpos", n, bad, f"(max identity error / b^2: {worst:.1e})")
    n = bad = 0
    for _ in range(4000):
        N = random.randint(0, 40); x = random.uniform(-7, 7); y = random.uniform(-7, 7); n += 1
        fe = (N + 2 * sum((N - h) * math.cos(h * x) for h in range(1, N))) * (1 - math.cos(x))
        if abs(fe - (1 - math.cos(N * x))) > 1e-8: bad += 1                                            # fejer_tel
        if N >= 1:
            se = 2 * sum(math.sin(h * y) * math.cos(h * x) for h in range(1, N)) * (math.cos(x) - math.cos(y))
            if abs(se - (math.sin((N - 1) * y) * math.cos(N * x) - math.sin(N * y) * math.cos((N - 1) * x) + math.sin(y))) > 1e-8: bad += 1   # conj_tel
        t = random.randint(0, 60); al = random.uniform(0, math.pi)
        if abs(math.sin(t * al)) > t * math.sin(al) + 1e-12: bad += 1                                  # abs_sin_nat_mul_le
    report("fejer_tel, conj_tel, abs_sin_nat_mul_le", n, bad)
    n = bad = 0
    for _ in range(200000):
        b = random.randint(2, 40); y = random.randint(0, b - 1); phi = random.uniform(-5, 5)
        t = random.uniform(math.pi / b, 2 * math.pi - math.pi / b)
        if math.pi / b < t < 2 * math.pi - math.pi / b:
            n += 1
            if not math.cos(t) < math.cos(math.pi / b): bad += 1                                       # cos_lt_of_mem
        fr = phi - math.floor(phi)
        if math.floor(b * fr) == y or abs(b * phi - round(b * phi)) < 1e-9: continue
        n += 1
        if not math.cos(2 * math.pi * (phi - (y + 0.5) / b)) < math.cos(math.pi / b): bad += 1         # cos_lt_of_digit_ne
    for b in range(2, 80):
        for d in range(-3 * b, 3 * b + 1):
            if d % b == 0: continue
            n += 1
            if not math.cos(2 * math.pi * (d / b)) < math.cos(math.pi / b): bad += 1                   # cos_lt_of_not_dvd
    report("cos_lt_of_mem, cos_lt_of_digit_ne, cos_lt_of_not_dvd", n, bad)
    # exact rational phases on the boundary of a cell (why 'hint' is needed in cos_lt_of_digit_ne)
    cn = cbad = 0
    for b in range(2, 30):
        for y in range(b):
            for num in range(0, b):               # phi = num / b: b*phi is an integer
                if num == y: continue
                cn += 1
                d = Fr(num, b) - Fr(2 * y + 1, 2 * b); d -= round(d)
                if abs(d) == Fr(1, 2 * b): cbad += 1
    print(f"   (control: with b*phi an integer the strict inequality fails (equality) in {cbad} of {cn})")
    # the written proof's polynomial (XII5 Lemma 3 periodised; coefficients F(h/b)/b, |h| < 2b): same sign property
    n = bad = 0
    def Fw(t):
        t = abs(t); return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0
    for b in (2, 3, 5, 12, 40):
        for _ in range(300):
            t = random.random(); n += 1
            val = sum(Fw(h / b) / b * math.cos(2 * math.pi * h * t) for h in range(-2 * b + 1, 2 * b))
            if math.cos(2 * math.pi * t) < math.cos(math.pi / b) - 1e-12 and val > 1e-12: bad += 1
            ph = math.pi * t; al = math.pi / (2 * b)
            den = 4 * b * math.sin(ph) ** 2 * (math.sin(al) ** 2 - math.sin(ph) ** 2)
            if abs(den) > 1e-6:
                cf = math.sin(2 * b * ph) ** 2 * (math.sin(al) ** 2 / b + math.sin(ph) ** 2 * (math.sin(2 * al) / math.pi - 1 / b)) / den
                if abs(cf - val) > 1e-7: bad += 1
    report("(written minorant of XII5 Lemma 3, periodised: sign and the closed form of the remark in blueprint 5.1)", n, bad)

# =============================================================================================
def gphase(m, c, u, beta, gamma): return ((c * (u * (u - 1) // 2)) % m) / m + beta * u + gamma
if "E" in SECT:
    print("--- E. Expsum")
    n = bad = 0
    for _ in range(3000):
        t = random.uniform(-4, 4); T = random.randint(0, 60); z = random.uniform(-3, 3); n += 1
        if abs(abs(ee(t) - 1) - 2 * abs(math.sin(math.pi * t))) > 1e-9: bad += 1                       # norm_ee_sub_one
        if abs(math.sin(math.pi * z)) < 1e-6: continue
        if abs(abs(sum(ee(k * z) for k in range(T))) - abs(math.sin(math.pi * T * z)) / abs(math.sin(math.pi * z))) > 1e-7: bad += 1   # norm_sum_ee_range
    for m in range(1, 40):
        for nn in range(-2 * m, 2 * m + 1):
            S = sum(eeq(nn * k, m) for k in range(m)); n += 1
            if abs(S - (m if nn % m == 0 else 0)) > 1e-9: bad += 1                                     # sum_ee_full_period
    report("norm_ee_sub_one, norm_sum_ee_range, sum_ee_full_period", n, bad)
    n = bad = 0; worst = 0.0; cn = cbad = 0
    for m in (1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 15, 21, 23, 30, 37, 49, 53, 60, 101):
        for _ in range(60):
            T = random.randint(0, m); c = random.randint(-3 * m, 3 * m)
            hyp = all((c * d) % m != 0 for d in range(1, T))      # hc: m does not divide c d for 0 < |d| < T
            beta = random.uniform(-1, 1); gamma = random.uniform(-1, 1); k0 = random.randint(-50, 50)
            # the Lean phase uses the real number c * (u (u-1) / 2) / m: no reduction of c u(u-1)/2 mod m is needed
            S = sum(ee(c * (u * (u - 1) / 2) / m + beta * u + gamma) for k1 in range(T) for k2 in range(T) for u in [k0 + k1 - k2])
            ok = abs(S) <= T * math.sqrt(m) * (1 + 1e-9) + 1e-9
            if hyp:
                n += 1; bad += (not ok)
                if T > 0: worst = max(worst, abs(S) / (T * math.sqrt(m)))
            else:
                cn += 1; cbad += (not ok)
    report("gauss_fejer (any m >= 1; T <= m; m does not divide c d for 0 < |d| < T)", n, bad,
           f"(max ratio {worst:.4f}; control: without the hypothesis it fails in {cbad} of {cn})")
    n = bad = 0; worst = 0.0
    for b in (3, 4, 6, 8, 12, 14, 18, 20, 24, 30, 32, 38, 42):
        m = b - 1
        for _ in range(25):
            T = random.randint(0, m); x = random.randint(0, 3 * m); k0 = random.randint(-30, 30); h = random.randint(0, 5 * m)
            Us = sum(eeq(h * cubeNum(m, x, k0 + k1 - k2), m ** 3) for k1 in range(T) for k2 in range(T))
            n += 1
            if abs(Us) > T * T + 1e-9: bad += 1                                                        # Us_le
            if x % m != 0 and h % m != 0:
                if T > 0: worst = max(worst, abs(Us) / (T * math.sqrt(m)))
                if abs(Us) > T * math.sqrt(m) * (1 + 1e-9) + 1e-9: bad += 1                            # Us_gauss
            Ur = sum(eeq(m * cubeNum(m, x, k0 + k1 - k2), m ** 3) for k1 in range(T) for k2 in range(T))
            D = abs(sum(eeq(k * x ** 3, m) for k in range(T))) ** 2
            if abs(abs(Ur) - D) > 1e-7: bad += 1                                                       # Us_res
    for b in (2, 5, 9, 10, 16):                    # Us_res needs no primality (b >= 2)
        m = b - 1
        for _ in range(20):
            T = random.randint(0, 2 * m + 2); x = random.randint(0, 3 * m); k0 = random.randint(-30, 30)
            Ur = sum(eeq(m * cubeNum(m, x, k0 + k1 - k2), m ** 3) for k1 in range(T) for k2 in range(T))
            D = abs(sum(eeq(k * x ** 3, m) for k in range(T))) ** 2; n += 1
            if abs(abs(Ur) - D) > 1e-7: bad += 1
    report("Us_gauss, Us_res, Us_le", n, bad, f"(max Gauss ratio {worst:.4f})")

# =============================================================================================
if "F" in SECT:
    print("--- F. Split")
    n = bad = 0
    for _ in range(20000):
        T = random.randint(0, 30); top = random.choice([0, 1, 2, 5, 50, 1000])
        a = [random.randint(0, top) for _ in range(T)]; b_ = [random.randint(0, top) for _ in range(T)]
        I, J, eps = median_split(T, a, b_); n += 1
        ok = 2 * len(I) >= T and 2 * len(J) >= T
        for i in I:
            for j in J:
                if eps == 0 and not b_[j] <= a[i]: ok = False
                if eps == 1 and not a[i] < b_[j]: ok = False
        bad += (not ok)
    report("median_split (construction of the blueprint; no distinctness)", n, bad)
    n = bad = 0; worst = 0.0
    for i in range(20001):
        w = ee(i / 20001); n += 1; r = 99 / 280 + w.real / 2 + 5 / 28 * (w * w).real
        if w.real > r + 1e-12 or r < -1e-12: bad += 1                                                  # majorant_unit
    for _ in range(4000):
        T = random.randint(0, 40); kind = random.random()
        if kind < 0.3: th = [random.random() for _ in range(T)]
        elif kind < 0.6:
            st = random.random(); th = [i * st for i in range(T)]
        else:
            cl = [random.random() for _ in range(random.randint(1, 4))]; th = [random.choice(cl) for _ in range(T)]
        w = [ee(t) for t in th]
        bound = 99 / 280 * T + abs(sum(w)) / 2 + 5 / 28 * abs(sum(z * z for z in w))
        best = 0.0
        for d in range(48):
            u = ee(d / 48); best = max(best, abs(sum(z for z in w if (z * u.conjugate()).real > 0)))
        for _ in range(5):
            best = max(best, abs(sum(w[i] for i in range(T) if random.random() < 0.5)))
        n += 1
        if bound > 0: worst = max(worst, best / bound)
        if best > bound + 1e-9: bad += 1                                                               # half_sample
    report("majorant_unit, half_sample (beta = 7/10)", n, bad, f"(max ratio {worst:.4f})")
    n = bad = 0
    for _ in range(20000):
        m = random.randint(1, 500); z = random.randint(-5000, 5000); R = random.randint(0, m + 3)
        if any((z - r) % m == 0 for r in range(-R, R + 1)): continue
        n += 1
        if distInt(Fr(z, m)) < Fr(R + 1, m): bad += 1                                                  # distInt_ge
    for _ in range(5000):
        m = random.choice([2, 3, 7, 10, 11, 13, 100, 101, 257, 1009, 65537]); T = random.randint(0, min(3 * m, 300))
        s = random.randint(0, 2 * m); l = random.randint(0, 3 * m); h = random.randint(0, 4)
        S = abs(sum(ee(h * ((l + i * s) % m) / (m + 1)) for i in range(T)))
        G = abs(sum(eeq(h * l + h * s * i, m) for i in range(T)))
        n += 1
        if S > G + 2 * math.pi * h * T / (m + 1) + 1e-9: bad += 1                                      # ap_sum
        R = random.randint(0, 6)
        if not any((h * s - r) % m == 0 for r in range(-R, R + 1)):
            if S > m / (2 * (R + 1)) + 2 * math.pi * h * T / (m + 1) + 1e-9: bad += 1                  # ap_sum_small
    report("distInt_ge, ap_sum, ap_sum_small", n, bad)

# =============================================================================================
if "G" in SECT:
    print("--- G. Cert")
    # random data for mass and Vs_norm
    n = bad = 0; worst = 0.0
    for _ in range(300):
        b = random.randint(2, 40); nI = random.randint(0, min(b, 12)); nJ = random.randint(0, 12)
        al = random.sample(range(b), nI); be = [random.randint(0, 3 * b) for _ in range(nJ)]; A = random.randint(-50, 50)
        mass = sum(ct(b, h) * abs(sum(ee(-h * a / b) for a in al)) ** 2 for h in range(1, 2 * b - 1))
        n += 1
        if nI: worst = max(worst, mass / (nI / 2))
        if mass > nI / 2 + 1e-9: bad += 1                                                              # mass
        Y = [[(A + a - c2) % b + b * random.randint(0, 2) for c2 in be] for a in al]
        for h in (0, 1, 2, b - 1, random.randint(0, 3 * b)):
            V = sum(ee(-h * Y[i][j] / b) for i in range(nI) for j in range(nJ))
            if abs(abs(V) - abs(sum(ee(-h * a / b) for a in al)) * abs(sum(ee(-h * c2 / b) for c2 in be))) > 1e-7: bad += 1   # Vs_norm
    report("mass, Vs_norm (random data)", n, bad, f"(max mass ratio {worst:.4f})")
    # psi_expand is an identity: random data at small b (b = 2 included), no hypothesis on the digits
    n = bad = 0
    for _ in range(150):
        b = random.randint(2, 9); m = b - 1; T = random.randint(0, 4); x = random.randint(0, 2 * b); k0 = random.randint(-9, 9)
        I = random.sample(range(6), random.randint(0, 3)); J = random.sample(range(6), random.randint(0, 3))
        Y = [[random.randint(0, 3 * b) for _ in range(6)] for _ in range(6)]
        direct = sum(Psi(b, cubeNum(m, x, k0 + k1 - k2) / m ** 3 - (Y[i][j] + 0.5) / b) for i in I for j in J for k1 in range(T) for k2 in range(T))
        tot = ct(b, 0) * len(I) * len(J) * T * T
        for h in range(1, 2 * b - 1):
            Vs = sum(ee(-h * Y[i][j] / b) for i in I for j in J)
            Us = sum(eeq(h * cubeNum(m, x, k0 + k1 - k2), m ** 3) for k1 in range(T) for k2 in range(T))
            tot += 2 * ct(b, h) * (ee(-h / (2 * b)) * Vs * Us).real
        n += 1
        if abs(tot - direct) > 1e-8 * max(1.0, abs(direct)): bad += 1
    report("psi_expand (random data, 2 <= b <= 9)", n, bad)
    # real collision-free windows at small prime m, both ends; every step of the certificate
    def ends(b, x, low, Tcap):
        m = b - 1; s = x * x % m; q = x * x // m
        if not low:
            Y = lambda p: sqHi(b, x, p); A = -s; l0 = q + s; k0f = lambda T: T + 1
        else:
            Y = lambda p: sqLo(b, x, p + 1); A = s + 1; l0 = s + (b - 2 - q); k0f = lambda T: -T - 3
        best = 0
        for T in range(1, Tcap + 1):
            k0 = k0f(T)
            if {Y(p) for p in range(1, 2 * T)} & {cubeDig(b, x, k0 + kap) for kap in range(-T + 1, T)}: break
            best = T
        return best, Y, A, l0, k0f
    n = bad = 0; nends = 0; stats = []; worst_g = worst_mass = worst_c = 0.0; maxsum = -1e9
    primes = [p for p in range(59, 400) if is_prime(p)] + [433, 521, 601, 701, 809, 907, 997]
    for m in primes:
        b = m + 1; cands = []
        for x in range(2, m - 1):
            for low in (False, True):
                T, Y, A, l0, k0f = ends(b, x, low, 40)
                if T >= max(4, m // 45): cands.append((T, x, low))
        cands.sort(reverse=True)
        for (Tm, x, low) in cands[:2]:
            _, Y, A, l0, k0f = ends(b, x, low, 40)
            T = min(Tm, 14)                      # windows are nested: every smaller T is collision-free too
            k0 = k0f(T); s = x * x % m; X = x ** 3
            nends += 1; stats.append((b, x, "low" if low else "high", Tm))
            a = [(l0 + T * s + i * s) % m for i in range(T)]; bb = [(0 + j * s) % m for j in range(T)]
            I, J, eps = median_split(T, a, bb); nI, nJ = len(I), len(J)
            Ap = A + eps * m
            n += 1
            # the hypotheses of cert as core supplies them: hY, injectivity (ap_inj), ap_rect_ge / ap_rect_lt
            if any((Y(T + i - j) - (Ap + a[i] - bb[j])) % b != 0 or not Y(T + i - j) < b for i in I for j in J): bad += 1
            if len(set(a)) != T or len(set(bb)) != T: bad += 1
            for i in I:
                for j in J:
                    lhs = (l0 + (T + i - j) * s) % m
                    if bb[j] <= a[i] and lhs != a[i] - bb[j]: bad += 1
                    if a[i] < bb[j] and lhs != a[i] - bb[j] + m: bad += 1
            kaps = [k1 - k2 for k1 in range(T) for k2 in range(T)]
            # psi_expand: the direct sum of Psi over the quadruples is <= 0 and equals the frequency expansion
            direct = 0.0
            cells = {}
            for kap in kaps: cells[kap] = cells.get(kap, 0) + 1
            for i in I:
                for j in J:
                    yv = Y(T + i - j)
                    for kap, mult in cells.items():
                        f = (cubeNum(m, x, k0 + kap) % m ** 3) / m ** 3
                        direct += mult * Psi_closed_form(b, f - (yv + 0.5) / b)
            maxsum = max(maxsum, direct)
            n += 1
            if direct > 1e-9: bad += 1
            tot = ct(b, 0) * nI * nJ * T * T; massP = massQ = 0.0; gmax = 0.0; absum = 0.0; pq = 0.0
            for h in range(1, 2 * b - 1):
                Us = sum(mult * eeq(h * cubeNum(m, x, k0 + kap), m ** 3) for kap, mult in cells.items())
                Ps = sum(ee(-h * a[i] / b) for i in I); Qs = sum(ee(-h * bb[j] / b) for j in J)
                Vs = sum(ee(-h * Y(T + i - j) / b) for i in I for j in J)
                if abs(abs(Vs) - abs(Ps) * abs(Qs)) > 1e-7: bad += 1                                   # Vs_norm
                tot += 2 * ct(b, h) * (ee(-h / (2 * b)) * Vs * Us).real
                absum += 2 * ct(b, h) * abs(Vs) * abs(Us); pq += ct(b, h) * abs(Ps) * abs(Qs)
                massP += ct(b, h) * abs(Ps) ** 2; massQ += ct(b, h) * abs(Qs) ** 2
                if h % m != 0: gmax = max(gmax, abs(Us) / (T * math.sqrt(m)))
                if h == m: Um = Us
            n += 3
            if abs(tot - direct) > 1e-6 * max(1.0, abs(direct)): bad += 1                              # psi_expand
            worst_g = max(worst_g, gmax)
            if gmax > 1 + 1e-9: bad += 1                                                               # Us_gauss
            worst_mass = max(worst_mass, massP / (nI / 2), massQ / (nJ / 2))
            if massP > nI / 2 + 1e-9 or massQ > nJ / 2 + 1e-9: bad += 1                                # mass
            D = abs(sum(eeq(k * X, m) for k in range(T))) ** 2
            if abs(abs(Um) - D) > 1e-6: bad += 1                                                       # Us_res
            # the two halves of the proof of cert: the h = 0 term is at most the sum of the moduli of the others
            # (this is the content of the certificate: it is not implied by trivial bounds), and that sum is at
            # most the right side of cert; also the mass in the form used: sum ct |Ps||Qs| <= (nI + nJ)/4
            n += 3
            if ct(b, 0) * nI * nJ * T * T > absum + 1e-9: bad += 1
            if pq > (nI + nJ) / 4 + 1e-9: bad += 1
            lhs = nI * nJ * T * T / (2 * b)
            rhs = (T * math.sqrt(m) * (nI + nJ) / 2
                   + 2 * ((b + 2) / (4 * b * b)) * abs(sum(ee(a[i] / b) for i in I)) * abs(sum(ee(bb[j] / b) for j in J)) * D
                   + 2 * ct(b, 2 * b - 2) * (nI * nJ * T * T))
            if absum > rhs + 1e-9: bad += 1
            n += 1
            if lhs > rhs + 1e-9: bad += 1
            worst_c = max(worst_c, ct(b, 0) * nI * nJ * T * T / absum)
    report("cert and its steps on real collision-free windows (prime m < 1000, both ends)", n, bad,
           f"({nends} windows; max Gauss ratio {worst_g:.4f}; max mass ratio {worst_mass:.4f}; largest averaged minorant sum {maxsum:.3e}; "
           f"max (h = 0 term)/(sum of moduli of the other terms) {worst_c:.4f})")
    stats.sort(key=lambda t: -t[3] / t[0])
    print("   longest collision-free windows found (b, x, end, T): " + ", ".join(str(t) for t in stats[:8]))

# =============================================================================================
if "H" in SECT:
    print("--- H. Endgame")
    PI_LO, PI_HI = Fr(31415, 10000), Fr(31416, 10000)       # Real.pi_gt_d4, Real.pi_lt_d4
    n = bad = 0
    def chk(name, cond, margin):
        global n, bad
        n += 1; bad += (not cond)
        print(f"   {name}: {'ok' if cond else 'FAIL'} (margin {float(margin):.6f})")
    for b in (2 ** 24, 2 ** 24 + 1, 2 ** 24 + 19, 2 ** 25, 10 ** 8, 10 ** 12, 10 ** 30):
        m = b - 1; T = TT(b)
        print(f"  b = {b}: T = {T}")
        chk("TT_bounds 20T+50 <= b <= 20T+69 (so 1 <= T <= m)", 20 * T + 50 <= b <= 20 * T + 69 and 1 <= T <= m, Fr(1))
        # rho_bound: 4 b sqrt(m) <= (393/1000) T^2  <==>  (4b)^2 m <= (393/1000)^2 T^4
        chk("rho_bound 4 b sqrt(m) <= 0.393 T^2", (4 * b) ** 2 * m <= Fr(393, 1000) ** 2 * T ** 4,
            Fr(393, 1000) - Fr(4 * b * (math.isqrt(m) + 1), T * T))
        # cert_kappa: from cert, with (nI + nJ) T <= 4 nI nJ:  (1 - 0.393 - 4 b ct(2b-2)) / (1 + 2/b) >= 0.606,
        # using ct_top: 4 b ct(2b-2) <= 12 / b^3
        k0 = (1 - Fr(393, 1000) - Fr(12, b ** 3)) / (1 + Fr(2, b))
        chk("cert_kappa (1 - 0.393 - 12/b^3)/(1 + 2/b) >= 0.606", k0 >= Fr(606, 1000), k0 - Fr(606, 1000))
        # dirichlet_big, |tau| >= 9: T sin(9 pi/m) >= 1.3 (sin x > x - x^3/6), and 1/1.3^2 <= 0.6
        low9 = T * (9 * PI_LO / m - (9 * PI_HI / m) ** 3 / 6)
        chk("dirichlet_big (|tau| >= 9): T sin(9pi/m) >= 1.3, 1/1.3^2 <= 6/10", low9 >= Fr(13, 10) and 1 / Fr(13, 10) ** 2 <= Fr(6, 10), low9 - Fr(13, 10))
        # dirichlet_big, |tau| = 8: 8T/m <= 2/5; sin(2pi/5) = cos(pi/10) <= 1 - x^2/2 + 5x^4/96 <= 0.96; T sin(8pi/m) >= 1.25
        cosub = 1 - (PI_LO / 10) ** 2 / 2 + 5 * (PI_HI / 10) ** 4 / 96
        low8 = T * (8 * PI_LO / m - (8 * PI_HI / m) ** 3 / 6)
        chk("dirichlet_big (|tau| = 8): 8T/m <= 2/5, cos(pi/10) <= 0.96, T sin(8pi/m) >= 1.25, (0.96/1.25)^2 <= 6/10",
            Fr(8 * T, m) <= Fr(2, 5) and cosub <= Fr(96, 100) and low8 >= Fr(125, 100) and (Fr(96, 100) / Fr(125, 100)) ** 2 <= Fr(6, 10),
            min(Fr(96, 100) - cosub, low8 - Fr(125, 100)))
        # half_ap_bound: 99/140 + (19/14) m/(502 T) + (24/7) pi / b <= 77/100
        val = Fr(99, 140) + Fr(19, 14) * Fr(m, 502 * T) + Fr(24, 7) * PI_HI / b
        chk("half_ap_bound 99/140 + (19/14) m/(502 T) + (24/7) pi/b <= 0.77", val <= Fr(77, 100), Fr(77, 100) - val)
        chk("core: 6/10 < 606/1000 and (77/100)^2 < 606/1000", Fr(6, 10) < Fr(606, 1000) and Fr(77, 100) ** 2 < Fr(606, 1000), Fr(606, 1000) - Fr(77, 100) ** 2)
        chk("endgame_arith 250^3 + 8*49 < m", 250 ** 3 + 8 * 49 < m, Fr(m - 250 ** 3 - 392))
    # rho_bound for every b >= 2^24 by the chain of the blueprint: r = sqrt(m) >= 4095, 20 T >= r^2 - 68, b = r^2 + 1:
    #   1600 (r^2 + 1) r <= 0.393 (r^2 - 68)^2
    g = lambda r: Fr(393, 1000) * (r * r - 68) ** 2 - 1600 * (r * r + 1) * r
    ok = all(g(Fr(r)) > 0 for r in list(range(4095, 6000)) + [10 ** k for k in range(4, 30)])
    #   g(r) >= r^2 [ r (0.393 r - 1600) - 54 ] - 1600 r  and each bracket is positive and increasing for r >= 4095
    ok2 = Fr(393, 1000) * 4095 - 1600 >= 9 and 4095 * 9 - 54 >= 1600
    chk("rho_bound chain for all b >= 2^24 (r >= 4095)", ok and ok2, g(Fr(4095)) / Fr(4095) ** 4)
    b = 2 ** 24; m = b - 1; T = TT(b)
    kap = (1 - 4 * b * math.sqrt(m) / T ** 2 - 4 * b * ct(b, 2 * b - 2)) / (1 + 2 / b)
    D8 = (math.sin(8 * math.pi * T / m) / (T * math.sin(8 * math.pi / m))) ** 2
    D9 = (1 / (T * math.sin(9 * math.pi / m))) ** 2
    P = 99 / 140 + (19 / 14) * m / (502 * T) + 24 / 7 * math.pi / b
    print(f"   true values at b = 2^24: 4b sqrt(m)/T^2 = {4*b*math.sqrt(m)/T**2:.5f}; certificate constant {kap:.5f} (0.606 used); "
          f"kernel at tau = 8: {D8:.5f}, bound for |tau| >= 9: {D9:.5f} (0.6 used); half-sample bound {P:.5f} (0.77 used)")
    report("numerical lemmas at the extreme parameters (rational arithmetic, 3.1415 < pi < 3.1416)", n, bad)
    # dirichlet_big at full scale: every residue 8 <= |tau| <= 3000 and random ones, three bases
    n = bad = 0; worst = 0.0
    for b in (2 ** 24, 2 ** 24 + 19, 3 * 2 ** 24):
        m = b - 1; T = TT(b)
        for tau in list(range(8, 3001)) + [random.randint(3001, m // 2) for _ in range(3000)] + [m // 2, m // 2 - 1, m // 3]:
            D = (math.sin(math.pi * T * tau / m) / (T * math.sin(math.pi * tau / m))) ** 2
            n += 1; worst = max(worst, D)
            if D > 0.6: bad += 1
    report("dirichlet_big at full scale (kernel/T^2 <= 0.6 for every residue 8 <= |tau| <= m/2 tested)", n, bad, f"(max {worst:.5f})")
    # endgame_arith, exhaustively over its hypotheses at the first primes m >= 2^24 - 1 (and at a prime near 2^25)
    n = bad = 0; hyp = 0
    for m0 in (2 ** 24 - 1, 2 ** 25):
        m = m0
        while not is_prime(m): m += 1
        inv2 = pow(2, -1, m)
        for h in (1, 2):
            for sig in range(-250, 251):
                s = sig % m if h == 1 else (sig * inv2) % m           # the s with h s = sig (mod m)
                s3 = pow(s, 3, m)
                for tau in range(-7, 8):
                    n += 1
                    if tau % m == 0: continue                         # hX: m does not divide X
                    if (s3 - tau * tau) % m != 0: continue            # hsX with X = tau (mod m)
                    hyp += 1
                    if (s - 1) % m != 0: bad += 1
    report("endgame_arith (every sigma, tau, h at two primes of the range)", n, bad, f"({hyp} satisfy the hypotheses)")
    n = bad = 0
    for m in (2, 3, 5, 7, 11, 13, 17, 19, 23, 101, 997):
        for x in range(0, m):
            n += 1; s = x * x % m
            if 2 <= x and x + 2 <= m and (s - 1) % m == 0: bad += 1                                    # sq_ne_one
            if 1 <= x and not 0 < s: bad += 1                                                          # sq_mod_pos
            if x % m != 0 and ((s ** 3 - (x ** 3) ** 2) % m != 0 or (x ** 3) % m == 0): bad += 1       # res_facts
        for _ in range(200):
            s = random.randint(1, 3 * m); T = random.randint(0, m); l = random.randint(0, 3 * m)
            if s % m == 0: continue
            n += 1
            if len({(l + i * s) % m for i in range(T)}) != T: bad += 1                                 # ap_inj
            T = random.randint(1, 2 * m); l0 = random.randint(0, 3 * m); i = random.randint(0, 2 * m); j = random.randint(0, T - 1)
            lhs = (l0 + (T + i - j) * s) % m; ai = (l0 + T * s + i * s) % m; bj = (0 + j * s) % m
            if bj <= ai and lhs != ai - bj: bad += 1                                                   # ap_rect_ge
            if ai < bj and lhs != ai - bj + m: bad += 1                                                # ap_rect_lt
    report("sq_ne_one, sq_mod_pos, res_facts, ap_inj, ap_rect_ge, ap_rect_lt", n, bad)
    # half_ap_bound at full scale: the best subset of size >= T/2 for 8 directions, several steps s
    b = 2 ** 24
    while not is_prime(b - 1): b += 1
    m = b - 1; T = TT(b); n = bad = 0; worst = 0.0
    def cres(z): z %= m; return min(z, m - z)
    for s in (251, 252, 1000, 123457, m - 251):
        if cres(s) <= 250 or cres(2 * s) <= 250: continue
        l = random.randint(0, m - 1)
        w = [ee(((l + i * s) % m) / b) for i in range(T)]
        half = (T + 1) // 2
        for d in range(8):
            u = ee(d / 8 + 0.03)
            proj = sorted(((z * u.conjugate()).real, idx) for idx, z in enumerate(w))
            top = proj[-half:]
            val = abs(sum(w[idx] for _, idx in top)) / half
            pos = [idx for r, idx in proj if r > 0]
            if 2 * len(pos) >= T: val = max(val, abs(sum(w[idx] for idx in pos)) / len(pos))
            n += 1; worst = max(worst, val)
            if val > 0.77: bad += 1
    report("half_ap_bound at full scale (first prime b - 1 >= 2^24 - 1; best half-samples in 8 directions)", n, bad, f"(max ratio {worst:.4f})")

# =============================================================================================
if "I" in SECT:
    print("--- I. core_hi, core_lo at full scale")
    b = 2 ** 24
    while not is_prime(b - 1): b += 1
    m = b - 1; T = TT(b)
    print(f"  first b >= 2^24 with b - 1 prime: b = {b}, T = {T}")
    xs = [2, 3, 4, 5, m - 2, m - 3, m - 4, 4096, 65536, m // 2, m // 3] + [random.randint(2, m - 2) for _ in range(6)]
    if m % 3 == 2:
        e = (2 * m - 1) // 3
        for tau in (2, 8, -8, 27, -27, 5, -3, 12): xs.append(pow(tau % m, e, m))
    n = bad = 0; maxpos = 0
    for x in xs:
        if not (2 <= x and x + 3 <= b): continue
        s = x * x % m; q = x * x // m; X = x ** 3; m3 = m ** 3
        for low in (False, True):
            sqpos = {}
            if not low:                       # sqHi b x p, 1 <= p < 2T, through sqHi_form (tested in B)
                for p in range(1, 2 * T):
                    yv = ((q + (p + 1) * s) % m - s) % b
                    if yv not in sqpos: sqpos[yv] = p
                ks = range(2, 2 * T + 1)      # cube k in [2, 2T]
            else:                             # sqLo b x i, 2 <= i <= 2T, through sqLo_form
                for i in range(2, 2 * T + 1):
                    yv = ((i * s + (b - 2 - q)) % m + s + 1) % b
                    if yv not in sqpos: sqpos[yv] = i
                ks = range(-4, -2 * T - 3, -1)   # cube k = -i' - 1, 3 <= i' <= 2T + 1
            found = None
            for k in ks:
                d = b * ((X * (m * m * (k * (k - 1) // 2) + m * k + 1)) % m3) // m3
                if d in sqpos:
                    found = (k, sqpos[d], d); break
            n += 1
            if found is None: bad += 1
            else:
                k, p, d = found; maxpos = max(maxpos, abs(k), p)
                yy = sqHi(b, x, p) if not low else sqLo(b, x, p)
                if yy != d or cubeDig(b, x, k) != d: bad += 1
    report("core_hi, core_lo: a common digit in the two windows (selected digits x, both ends)", n, bad, f"(largest index used {maxpos})")

print(f"TOTAL FAILURES {FAIL}")
