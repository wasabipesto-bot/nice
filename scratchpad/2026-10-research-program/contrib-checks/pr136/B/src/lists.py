"""PR 136 referee B: my digit lists for m = 7*2^i, 22 <= i <= 43, from the six field statements (FIRST.md),
checked against the class conditions directly, compared with the digits certified in Ledger.lean.
Usage: python3 lists.py Ledger.lean  -> writes ends_input.txt, dump_input.txt; prints the comparison."""
import re
import sys
from math import gcd

ET = [(3,1,9),(4,1,8),(4,1,16),(4,2,16),(7,1,49),(8,1,64),(9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)]
RT = [(3,1,18),(4,1,24),(9,4,27)]


def classes(m, x):
    """the triples (g, Q, |tau|) of ElevenT ++ ResidT that x satisfies: Q x^3 = g m A + tau, gcd(A, Q) = 1"""
    g = gcd(m, x * x)
    out = []
    for (gg, Q, t) in ET + RT:
        if gg != g:
            continue
        for tau in (t, -t):
            num = Q * x ** 3 - tau
            if num % (g * m) == 0 and gcd(num // (g * m), Q) == 1:
                out.append((g, Q, tau))
    return out


def mine(i):
    m = 7 << i
    xs = {}
    for s in (1, -1):
        # g = 4: x = 2w, w odd, 7 does not divide w
        #   (4,1,8):  x^3 = 4mA + 8s       <=> w^3 = s (mod 7*2^(i-1))
        #   (4,2,16): 2x^3 = 4mA + 16s, A odd <=> w^3 - s = 7*2^(i-2)*A, A odd
        # w^3 = s (mod 2^(i-2)) forces w = s (mod 2^(i-2)) (cubing is a bijection on odd residues)
        for k in range(0, 16):
            w = s + k * (1 << (i - 2))
            x = 2 * w
            if 0 < x < m and w % 7 and (w ** 3 - s) % 7 == 0:
                xs[x] = "g4"
        # g = 7: x = 7w, 7 w^3 = s (mod 2^i)
        M = 1 << i
        w = pow(s * pow(7, -1, M) % M, pow(3, -1, 1 << (i - 2)), M)
        assert (7 * w ** 3 - s) % M == 0 and w % 2 == 1
        xs[7 * w] = "g7"
    # each must satisfy a class (and only g = 4, 7 classes)
    for x in xs:
        assert classes(m, x), (i, x)
    return xs


def ledger(path):
    txt = open(path).read()
    out = {}
    for mt in re.finditer(r"theorem valid(\d+)([PN]) : Valid \d+ \((-?1)\) := by\n  refine ⟨(\d+), \((-?\d+), (-?\d+), (-?\d+), (-?\d+)\), \[\n(.*?)\], \?_⟩", txt, re.S):
        i = int(mt.group(1)); s = int(mt.group(3)); w = int(mt.group(4))
        cw = tuple(int(mt.group(g)) for g in range(5, 9))
        rows = re.findall(r"\((-?\d+), (-?\d+), (-?\d+), (-?\d+)\)", mt.group(9))
        assert len(rows) == 15
        d = out.setdefault(i, {})
        d[w] = ("w", s, cw)
        for j, r in enumerate(rows):
            r = tuple(map(int, r))
            if r != (0, 0, 0, 0):
                d[j * (1 << (i - 1)) + 2 * s] = ("lift%d" % j, s, r)
    return out


L = ledger(sys.argv[1])
tot_l = tot_m = 0
extra = []
with open("ends_input.txt", "w") as fe, open("dump_input.txt", "w") as fd:
    for i in range(22, 44):
        mi = mine(i)
        li = L.get(i, {})
        tot_l += len(li); tot_m += len(mi)
        only_mine = sorted(set(mi) - set(li)); only_led = sorted(set(li) - set(mi))
        print(f"i={i} mine={len(mi)} certified={len(li)} only_mine={only_mine} only_certified={only_led}")
        extra += [(i, x) for x in only_mine]
        for x in sorted(set(mi) | set(li)):
            c = li.get(x, (None, None, ()))[2]
            fe.write(f"{i} {x} " + " ".join(map(str, c)) + "\n")
            fd.write(f"{i} {x} 400\n")
        for x in sorted(mi):
            print("   ", x, mi[x], classes(7 << i, x))
print("total mine", tot_m, "certified", tot_l, "mine not certified", extra)
