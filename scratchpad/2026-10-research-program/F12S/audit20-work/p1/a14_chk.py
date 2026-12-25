# Auditor's mirror of the round-14 checker R14K (and the R13K functions it uses), tested against brute force.
# Usage: python3 a14_chk.py PART   with PART in A (chkCT vs brute force), B (endsOK soundness at small i),
# C (the frozen tables at their exponents), D (coverage counts), R (run-module ranges; needs runs/ path)
import sys, math, random, re, os
from math import gcd

W64 = 1 << 64
# ---------------- R13K, verbatim in Python ----------------
def labC(m, x, k):  return (m + 1) * ((x * x * x) * (m * m * (k * (k - 1) // 2) + m * k + 1) % (m ** 3)) // (m ** 3)
def labCn(m, x, n): return (m + 1) * ((x * x * x) * (max(m * m * (n * (n + 1) // 2) - m * n, 0) + 1) % (m ** 3)) // (m ** 3)
def labS(m, x, a):  return (m + 1) * ((x * x) * (1 + m * a) % (m * m)) // (m * m)
def labSn(m, x, a): return (m + 1) * ((x * x) * max(m * a - 1, 0) % (m * m)) // (m * m)
def nstep(v, z): return (z * max(W64 + 2 - (v * z) % W64, 0)) % W64
def liftInv(v, M, p2, fuel, a):
    for _ in range(fuel):
        if (v * a) % M == 1: return a
        a = a + p2
    return a
def invM(v, M):
    p2 = gcd(M, W64)
    z = v
    for _ in range(5): z = nstep(v, z)
    return liftInv(v, M, p2, 9, z % p2)
def lcg(s): return (s * 6364136223846793005 + 1442695040888963407) % W64
def findHi(m, x, E, B, s, g, M, iv, fuel, seed):
    for _ in range(fuel):
        seed2 = lcg(seed)
        k = 2 + seed2 % max(E - 6, 0) if E - 6 > 0 else 2
        z = labC(m, x, k)
        zz = z if z + s < m else max(z - 1, 0)
        a = (((max(zz + m - B, 0)) % m) // g * iv) % M
        if 1 <= a and a + 4 <= E and labS(m, x, a) == z: return True
        seed = seed2
    return False
def findLo(m, x, E, B, s, g, M, iv, fuel, seed):
    for _ in range(fuel):
        seed2 = lcg(seed)
        n = 1 + seed2 % E
        z = labCn(m, x, n)
        zz = z if z < s else max(z - 1, 0)
        a = (((zz + B + 1) % m) // g * iv) % M
        if 3 <= a and a + 2 <= E and labSn(m, x, a) == z: return True
        seed = seed2
    return False
def excOK(m, x, E, side, tab):
    for (x2, sd, p, q) in tab:
        if x2 == x and sd == side and p < q:
            if side == 1:
                if 2 <= p and q + 5 <= E and labC(m, x, p) == labC(m, x, q): return True
            else:
                if 1 <= p and q <= E and labCn(m, x, p) == labCn(m, x, q): return True
    return False
def twoPart(fuel, c):
    f = 1
    for _ in range(fuel):
        if c % 2 == 0: f *= 2; c //= 2
        else: return f
    return f
def rootAux(c, a, fuel, pw, r):
    for _ in range(fuel):
        if (c * r * r * r) % (2 * pw) == a % (2 * pw): pw = 2 * pw
        else: r = r + pw; pw = 2 * pw
    return r
# ---------------- R14K ----------------
def E14(m):  return (84 * m + 999) // 1000
def E14p(m): return (116 * m + 999) // 1000
def load_tables(path):
    src = open(path).read()
    exc = {}
    for mm in re.finditer(r"cond \(Nat\.beq i (\d+)\) \[(.*?)\] \(", src):
        exc[int(mm.group(1))] = [tuple(int(v) for v in t.split(",")) for t in re.findall(r"\(([\d, ]+)\)", mm.group(2))]
    def lst(name):
        body = re.search(r"def " + name + r" : List .*?:=\s*\[(.*?)\]", src, re.S).group(1)
        return [tuple(int(v) for v in t.split(",")) for t in re.findall(r"\(([\d, ]+)\)", body)]
    return exc, lst("exs"), lst("ret")
EXC, EXS, RET = {}, [], []
def sqOK(i, m, x, E, side, tab):
    for (i2, x2, sd, p, a) in tab:
        if i2 == i and x2 == x and sd == side:
            if side == 1:
                if 2 <= p and p + 5 <= E and 1 <= a and a + 4 <= E and labS(m, x, a) == labC(m, x, p): return True
            else:
                if 1 <= p and p <= E and 3 <= a and a + 2 <= E and labSn(m, x, a) == labCn(m, x, p): return True
    return False
def endsOK(i, m, x, detail=False):
    s = (x * x) % m; g = gcd(s, m); iv = invM(s // g, m // g); B = (x * x) // m
    E, Ep = E14(m), E14p(m)
    hi = [findHi(m, x, E, B, s, g, m // g, iv, 1024, x), excOK(m, x, E, 1, EXC.get(i, [])),
          sqOK(i, m, x, E, 1, EXS), sqOK(i, m, x, Ep, 1, RET)]
    lo = [findLo(m, x, E, B, s, g, m // g, iv, 1024, x + 1), excOK(m, x, E, 0, EXC.get(i, [])),
          sqOK(i, m, x, E, 0, EXS), sqOK(i, m, x, Ep, 0, RET)]
    return (hi, lo) if detail else (any(hi) and any(lo))
def lifts_record(i, m, h, c, T, P, r, fuel, out):
    for j in range(fuel):
        y = r + j * P
        if h * y < m and (c * y * y * y) % m == T and (h == 3 or y % 3 != 0):
            out.add(y)
    return True
def chkCT_rec(i, h, c, T, out):
    """the mirror of chkCT with endsOK replaced by recording y; returns the Bool chkCT would return if every
    recorded digit passed endsOK, and the early-exit flag"""
    f = twoPart(16, c)
    if T % f != 0 or (T // f) % 2 == 0 or T % gcd(3, c) != 0:
        return True, "early"
    P = 2 ** i // f
    r = rootAux(c // f, T // f, max(i - 1, 0), 2, 1) % P
    if not ((c // f) * r * r * r % P == (T // f) % P and r % 2 == 1):
        return False, "rootfail"
    lifts_record(i, 3 * 2 ** i, h, c, T, P, r, (3 * f) // h + 1, out)
    return True, "lifts"

# ---------------- independent cube roots for coverage ----------------
def cube_root_odd(a, n):   # the odd y mod 2^n with y^3 = a (a odd), by Hensel lifting (own code, not rootAux)
    if n <= 1: return 1
    y = 1
    for k in range(1, n):   # y^3 = a mod 2^k  ->  mod 2^(k+1)
        if (y ** 3 - a) % (1 << (k + 1)) != 0: y += 1 << k
    # Hensel above for odd cubes: works since d/dy y^3 = 3y^2 odd
    assert (y ** 3 - a) % (1 << n) == 0
    return y % (1 << n)
def solutions(i, h, c, t):  # every odd y with h*y < m, c*y^3 = t (mod m), (h == 3 or 3 does not divide y); own derivation
    m = 3 * 2 ** i
    v = (c & -c).bit_length() - 1
    tt = t % m
    if tt % (1 << v) != 0 or ((tt >> v) % 2 == 0): return []
    if (c % 3 == 0) and tt % 3 != 0: return []
    n = i - v
    a = ((tt >> v) * pow(c >> v, -1, 1 << n)) % (1 << n)
    r = cube_root_odd(a, n)
    res = []
    y = r
    while h * y < m:
        if (c * y ** 3 - t) % m == 0 and (h == 3 or y % 3 != 0): res.append(y)
        y += 1 << n
    return res

def part_A():
    rnd = random.Random(14)
    pairs = [(1, c) for c in (1, 2, 4, 5)] + [(2, j // gcd(j, 3)) for j in range(1, 48)] + \
            [(3, 9 * j) for j in range(1, 6)] + [(3, 18)] + [(1, 2 ** 15), (2, 3 * 2 ** 14), (5, 7), (1, 65535), (4, 12), (6, 2 ** 15 + 2 ** 14)]
    pairs = sorted(set(pairs))
    for i in (17, 18):
        m = 3 * 2 ** i
        tot = early_bad = miss = extra = rootfail = 0
        for (h, c) in pairs:
            img = {}
            for y in range(1, (m - 1) // h + 1, 2):
                if h * y < m and (h == 3 or y % 3 != 0):
                    img.setdefault(c * y ** 3 % m, set()).add(y)
            Ts = list(img)
            full = (i == 17 and (h, c) in [(1, 1), (1, 5), (2, 1), (2, 16), (3, 18), (3, 45), (1, 2 ** 15), (2, 3 * 2 ** 14)])
            if not full: Ts = rnd.sample(Ts, min(len(Ts), 1500))
            Ts += [rnd.randrange(m) for _ in range(300)] + list(range(0, 40)) + list(range(m - 40, m))
            for T in Ts:
                out = set()
                ok, how = chkCT_rec(i, h, c, T, out)
                tot += 1
                want = img.get(T, set())
                if how == "rootfail": rootfail += 1; continue
                if how == "early" and want: early_bad += 1
                if not want <= out: miss += 1
                if out - want: extra += 1
        print("A i=%d: %d pairs (h,c), %d calls; early exit with solutions: %d; solutions missed by the lifts: %d; "
              "recorded non-solutions: %d; root checks failed: %d" % (i, len(pairs), tot, early_bad, miss, extra, rootfail))

def highOK_len(m, x, u):
    b = m + 1
    def digs(p, q, lo, hi):
        out = []; rem = p
        for j in range(1, hi):
            rem *= b; dgt = rem // q; rem %= q
            if j >= lo: out.append(dgt)
        return out
    def lead0(p, q): return 0 if q <= b * p else (1 if q <= b * b * p else 2)
    l = digs(x * x, (b - 1) ** 2, lead0(x * x, (b - 1) ** 2) + 1, u - 2) + digs(x ** 3, (b - 1) ** 3, lead0(x ** 3, (b - 1) ** 3) + 1, u - 3)
    return len(l) == len(set(l))
def lowOK_len(m, x, v, inv2, inv3, bv):
    b = m + 1
    y = (x * x * inv2) % bv; z = (-(x ** 3) * inv3) % bv
    l = []
    for w in (y, z):
        for _ in range(v):
            w, d = divmod(w, b); l.append(d)
    return len(l) == len(set(l))
def part_B(i_list):
    for i in i_list:
        m = 3 * 2 ** i; b = m + 1; E = E14(m)
        assert E <= (b + 4) // 5 - 1 and E >= 8
        bv = b ** E; inv2 = pow((b - 1) ** 2, -1, bv); inv3 = pow((b - 1) ** 3, -1, bv)
        npass = bad = nhigh = nlow = 0
        for x in range(1, m):
            ok = endsOK(i, m, x)
            H = highOK_len(m, x, E); L = lowOK_len(m, x, E, inv2, inv3, bv)
            nhigh += H; nlow += L
            if ok:
                npass += 1
                if H or L: bad += 1; print("  UNSOUND i=%d x=%d high=%s low=%s" % (i, x, H, L))
        print("B i=%d m=%d E=%d: digits passing endsOK %d of %d; of these with an end >= E: %d "
              "(digits with a high end >= E: %d, low: %d)" % (i, m, E, npass, m - 1, bad, nhigh, nlow))

def part_C():
    bad = 0
    for i in range(23, 58):
        m = 3 * 2 ** i; E, Ep = E14(m), E14p(m)
        ex = EXC.get(i, [])
        if not (len(ex) == 2 and all(e[0] == m - 2 for e in ex) and sorted(e[1] for e in ex) == [0, 1]): bad += 1; print("C exc shape", i)
        for (x, sd, p, q) in ex:
            if not excOK(m, x, E, sd, [(x, sd, p, q)]): bad += 1; print("C exc entry fails", i, x, sd)
    for (i, x, sd, p, a) in EXS:
        m = 3 * 2 ** i
        if not sqOK(i, m, x, E14(m), sd, [(i, x, sd, p, a)]): bad += 1; print("C exs fails", i, x)
    within_E = 0
    for (i, x, sd, p, a) in RET:
        m = 3 * 2 ** i
        if not sqOK(i, m, x, E14p(m), sd, [(i, x, sd, p, a)]): bad += 1; print("C ret fails", i, x)
        if sqOK(i, m, x, E14(m), sd, [(i, x, sd, p, a)]): within_E += 1
        if x % 3 != 0 or (x // 3) % 2 == 0: print("  note: ret digit not of the form 3y, y odd:", i, x)
    hi = {}; lo = {}
    for (i, x, sd, p, a) in RET: (hi if sd == 1 else lo).setdefault(i, set()).add(x)
    prod = {i: (hi[i], lo[i]) for i in hi if i in lo}
    print("C: exc %d entries, exs %d, ret %d; failing entries %d; ret entries already inside the window E: %d" %
          (sum(len(v) for v in EXC.values()), len(EXS), len(RET), bad, within_E))
    print("C: exponents with both retained sets nonempty:", {i: (sorted(a), sorted(b)) for i, (a, b) in prod.items()})
    print("C: S2b (every retained high digit equals every retained low digit of its exponent):",
          all(len(a | b) == 1 for (a, b) in prod.values()))

def nec_digits(i, with6, scale6=None):
    S = set()
    for j in range(1, 6):
        c = j // gcd(j, 3)
        for t in range(-83, 84): S.update(solutions(i, 1, c, t))
    for j in range(1, 48):
        c = j // gcd(j, 3)
        for t in range(-83, 84): S.update(2 * y for y in solutions(i, 2, c, t))
    for j in range(1, 6):
        for t in range(-31, 32): S.update(3 * y for y in solutions(i, 3, 9 * j, t))
    n5 = len(S)
    if with6:
        bound = 444000 if scale6 is None else scale6
        for t in range(-bound + 1, bound):
            if t % 4 == 2: S.update(3 * y for y in solutions(i, 3, 18, t))
    return S, n5
def part_D():
    # (1) my generator against brute force at i = 17 (first alternative) and with a scaled (6) bound
    for i in (17,):
        m = 3 * 2 ** i
        S, n5 = nec_digits(i, True, scale6=3000)
        Bf = set()
        for y in range(1, m, 2):
            for (h, cs, bd) in ((1, [j // gcd(j, 3) for j in range(1, 6)], 83), (2, [j // gcd(j, 3) for j in range(1, 48)], 83), (3, [9 * j for j in range(1, 6)], 31)):
                if h * y >= m or (h != 3 and y % 3 == 0): continue
                for c in cs:
                    r = c * y ** 3 % m
                    if r <= bd or r >= m - bd: Bf.add(h * y); break
            if 3 * y < m:
                r = 18 * y ** 3 % m
                tt = r if r < m // 2 else r - m
                if abs(tt) < 3000 and tt % 4 == 2: Bf.add(3 * y)
        print("D brute force at i=17 (bound of (6) scaled to 3000): generator %d digits, brute force %d, equal: %s" % (len(S), len(Bf), S == Bf))
    for i in (23, 24, 25, 26, 40, 57):
        S, n5 = nec_digits(i, i <= 24)
        print("D i=%d: digits of Nec14 (first alternative %d), all %d" % (i, n5, len(S)))
        if i == 25:
            S2, _ = nec_digits(i, False)
            print("   x = m-2 in the list:", (3 * 2 ** i - 2) in S)
    total_calls = 33 * (5 * 167 + 47 * 167 + 5 * 63) + 2 * (5 * 167 + 47 * 167 + 5 * 63 + 74000)
    print("D: chkCT calls (5*167 + 47*167 + 5*63 per exponent, + 74000 at i = 23, 24):", total_calls)

def part_R(runs):
    cov = {}
    for fn in sorted(os.listdir(runs)):
        if not fn.startswith("R14Run"): continue
        src = open(os.path.join(runs, fn)).read()
        assert re.search(r"^import R14Chk\s*$", src, re.M) and len(re.findall(r"^import ", src, re.M)) == 1, fn
        for (i, h, fuel, j0) in re.findall(r"R14K\.chkJ (\d+) (\d+) (\d+) (\d+) = true := by decide \+kernel", src):
            cov.setdefault((int(i), "J" + h), []).extend(range(int(j0), int(j0) + int(fuel)))
        for (i, fuel, u0) in re.findall(r"R14K\.chkU (\d+) (\d+) (\d+) = true := by decide \+kernel", src):
            cov.setdefault((int(i), "U"), []).extend(range(int(u0), int(u0) + int(fuel)))
        assert "sorry" not in src and "axiom" not in src, fn
    ok = True
    for i in range(23, 58):
        for key, want in (("J1", range(1, 6)), ("J2", range(1, 48)), ("J3", range(1, 6))):
            if sorted(cov.get((i, key), [])) != list(want): ok = False; print("R gap", i, key)
        if i <= 24 and sorted(cov.get((i, "U"), [])) != list(range(74000)): ok = False; print("R gap U", i)
        if i > 24 and (i, "U") in cov: print("R extra U", i)
    n = sum(1 for fn in os.listdir(runs) if fn.startswith("R14Run"))
    print("R: %d run modules; each imports only R14Chk; ranges exactly 1..5, 1..47, 1..5 per exponent and u = 0..73999 at 23, 24: %s" % (n, ok))

if __name__ == "__main__":
    here = os.path.dirname(os.path.abspath(__file__))
    EXC, EXS, RET = load_tables(sys.argv[-1] if sys.argv[-1].endswith(".lean") else os.path.join(here, "R14Chk.lean"))
    part = sys.argv[1]
    if part == "A": part_A()
    elif part == "B": part_B([int(v) for v in sys.argv[2:] if v.isdigit()] or [8, 9, 10])
    elif part == "C": part_C()
    elif part == "D": part_D()
    elif part == "R": part_R(sys.argv[2])

def part_B2(i_list):
    """positional check: the labels the checker compares are digits of the lists in HighOK/LowOK at u = v = E
    (cube labels at distinct positions are distinct list entries), for every digit x"""
    for i in i_list:
        m = 3 * 2 ** i; b = m + 1; E = E14(m)
        bv = b ** E; inv2 = pow((b - 1) ** 2, -1, bv); inv3 = pow((b - 1) ** 3, -1, bv)
        offs = {}
        bad = 0
        for x in range(1, m):
            # high: digit j (j >= 1) of x^2/m^2 and of x^3/m^3
            def digs(p, q, n):
                out = [None]; rem = p
                for j in range(1, n):
                    rem *= b; out.append(rem // q); rem %= q
                return out
            def lead0(p, q): return 0 if q <= b * p else (1 if q <= b * b * p else 2)
            sq = digs(x * x, m * m, E); cu = digs(x ** 3, m ** 3, E)
            ls, lc = lead0(x * x, m * m), lead0(x ** 3, m ** 3)
            # HighOK lists: squares j in [ls+1, E-2), cubes j in [lc+1, E-3)
            for a in range(1, E - 3):
                j = a + 1          # hypothesis: address a is digit a+1 of x^2/m^2
                if not (ls + 1 <= j < E - 2 and sq[j] == labS(m, x, a)): bad += 1; offs[("S", x)] = a; break
            for p in range(2, E - 4):
                j = p + 1          # hypothesis: cube position p is digit p+1 of x^3/m^3
                if not (lc + 1 <= j < E - 3 and cu[j] == labC(m, x, p)): bad += 1; offs[("C", x)] = p; break
            y = (x * x * inv2) % bv; z = (-(x ** 3) * inv3) % bv
            yd = []; zd = []
            for _ in range(E):
                y, d = divmod(y, b); yd.append(d)
                z, d = divmod(z, b); zd.append(d)
            for a in range(3, E - 1):
                j = a - 1          # hypothesis: low address a is digit a-1 of y
                if not (0 <= j < E and yd[j] == labSn(m, x, a)): bad += 1; offs[("Sn", x)] = a; break
            for n in range(1, E + 1):
                j = n - 1          # hypothesis: low cube position -n is digit n-1 of z
                if not (0 <= j < E and zd[j] == labCn(m, x, n)): bad += 1; offs[("Cn", x)] = n; break
        print("B2 i=%d m=%d E=%d: digits x with a label not at its list position: %d %s" % (i, m, E, bad, list(offs.items())[:8]))
if __name__ == "__main__" and sys.argv[1] == "B2":
    part_B2([int(v) for v in sys.argv[2:] if v.isdigit()])
