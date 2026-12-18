"""Referee B, PR 82: for every digit that the brute force (ends.c) records with an end >= E = ceil(.09 m), say which
row it is in and whether the contribution's necessary rules (1) / (2) (strict N sets) contain it.
usage: python3 inlist.py file.out [file.out ...]"""
import sys, math
def mods(a, m):
    a %= m
    return min(a, m - a)
def tags(m, x):
    g = math.gcd(x * x, m)
    out = []
    if g == 1 and x % 2 and x % 7:
        Z = x ** 3
        for N in [n for n in range(1, 14) if n != 7]:
            if mods(N * Z, m) <= 164: out.append(f"(1)g1 N={N} t={mods(N*Z,m)}")
    elif g == 4 and x % 4 == 2 and x % 7:
        y = x // 2; Z = y ** 3
        for N in [n for n in range(1, 112) if n % 7 or n in (7, 14)]:
            if mods(N * Z, m) <= 164: out.append(f"(1)g4 N={N} t={mods(N*Z,m)}")
    elif g == 7 and x % 7 == 0 and x % 2:
        y = x // 7; Z = 49 * y ** 3
        for N in range(1, 14):
            if mods(N * Z, m) <= 46: out.append(f"(1)g7 N={N} t={mods(N*Z,m)}")
        if mods(2 * Z, m) < 1086500: out.append(f"(2)g7 t'={mods(2*Z,m)}")
    return g, out
for fn in sys.argv[1:]:
    m = E = None
    for ln in open(fn):
        if ln.startswith("# m="):
            f = dict(kv.split("=") for kv in ln[2:].split() if "=" in kv)
            m = int(f["m"]); E = int(f["E"])
        if ln.startswith("R "):
            p = ln.split(); x = int(p[1]); eh = int(p[3][3:]); el = int(p[4][3:])
            if eh >= E or el >= E:
                g, t = tags(m, x)
                print(fn.split("/")[-1], "m", m, "x", x, "g", g, "eh/m %.4f el/m %.4f" % (eh / m, el / m),
                      "reach", ("hi" if eh >= E else "") + ("lo" if el >= E else ""), "IN-LIST" if t else "NOT-IN-LIST", t[:2])
