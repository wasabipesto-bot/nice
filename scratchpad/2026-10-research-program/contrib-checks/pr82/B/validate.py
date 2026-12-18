"""Referee B, PR 82: validate ends.c labels and end lengths against digits computed from the definitions
(long division for the high ends, b-adic inversion for the low ends), big integers only.
usage: python3 validate.py ./ends  m1 m2 ...  """
import sys, subprocess, random
from math import gcd

def defs(m, x, n):
    b = m + 1
    X = x ** 3
    # high: digit j after the point of (x/m)^2 and (x/m)^3: floor(b^j * v) mod b
    sq_hi = {p: (x * x * b ** p // m ** 2) % b for p in range(2, 2 + n)}
    cu_hi = {k: (X * b ** (k + 1) // m ** 3) % b for k in range(2, 2 + n)}   # C(k) = digit k+1
    # low: b-adic digits of x^2/m^2 and of -x^3/m^3
    N = n + 6
    B = b ** N
    v2 = (x * x * pow(m * m, -1, B)) % B
    v3 = (-X * pow(m ** 3, -1, B)) % B
    sq_lo = {p: (v2 // b ** p) % b for p in range(2, 2 + n)}
    cu_lo = {-(j + 1): (v3 // b ** j) % b for j in range(0, n)}              # C(-j-1) = digit j
    return sq_hi, cu_hi, sq_lo, cu_lo

def end_naive(m, x, hi, cap, labels):
    sq, cu = labels
    # direct from the definition at every l (sets rebuilt, no incremental logic)
    for l in range(1, cap + 1):
        S = [sq[p] for p in range(2, l - 2)]
        C = [cu[k] for k in range(2, l - 4)] if hi else [cu[k] for k in range(-l, 0)]
        allv = S + C
        if len(set(allv)) != len(allv):
            return l - 1
    return cap

def main():
    exe = sys.argv[1]
    bad = 0; tested = 0
    for ms in sys.argv[2:]:
        m = int(ms)
        xs = list(range(1, m)) if m < 200 else random.Random(m).sample(range(1, m), 150)
        for x in xs:
            n = 40
            out = subprocess.run([exe, str(m), "dump", str(x), str(n)], capture_output=True, text=True).stdout.split("\n")
            got = {ln.split()[0]: list(map(int, ln.split()[1:])) for ln in out if ln}
            sh, ch, sl, cl = defs(m, x, n)
            exp = {"CH": [ch[k] for k in range(2, 2 + n)], "CL": [cl[-k] for k in range(1, n + 1)],
                   "SH": [sh[p] for p in range(2, 2 + n)], "SL": [sl[p] for p in range(2, 2 + n)]}
            for key in exp:
                tested += 1
                if exp[key] != got[key]:
                    bad += 1
                    print("MISMATCH", m, x, key, exp[key][:6], got[key][:6])
    print("label vectors tested", tested, "mismatches", bad)
    # end lengths: whole-range run of ends.c vs naive from definitions, small m
    for ms in sys.argv[2:]:
        m = int(ms)
        if m > 3000:
            continue
        cap = m  # ends.c uses cap=max(capf*m, Lp); pass capf=1
        out = subprocess.run([exe, str(m), "1.0", "0", "0", "1", str(m)], capture_output=True, text=True).stdout
        rec = {}
        for ln in out.split("\n"):
            if ln.startswith("R "):
                f = ln.split(); rec[int(f[1])] = (int(f[3][3:]), int(f[4][3:]))
        nb = 0
        n = cap + 8
        for x in range(1, m):
            sh, ch, sl, cl = defs(m, x, n)
            eh = end_naive(m, x, True, cap, (sh, ch)); el = end_naive(m, x, False, cap, (sl, cl))
            if rec.get(x) != (eh, el):
                nb += 1
                if nb < 5: print("END MISMATCH", m, x, rec.get(x), (eh, el))
        print("m", m, "all-x end lengths compared, mismatches", nb)

main()
