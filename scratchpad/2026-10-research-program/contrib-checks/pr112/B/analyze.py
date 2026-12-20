# Referee B, PR 112: analysis of enum_<b>.txt (own code). Exact counts -> exact ratios printed as floats.
import sys, math
from fractions import Fraction as F

def main_term(b, sizes):
    # b!/b^b * prod m^m/m!  (exact)
    v = F(math.factorial(b), b ** b)
    for m in sizes:
        v *= F(m ** m, math.factorial(m))
    return v

def stats(hist, b, m):
    # hist: dict t -> count; interval size m
    N = sum(hist.values())
    p = m / b
    s2 = b * p * (1 - p)
    s = math.sqrt(s2)
    sup = 0.0
    for t in range(b + 1):
        pr = hist.get(t, 0) / N
        g = math.exp(-((t - b * p) ** 2) / (2 * s2)) / math.sqrt(2 * math.pi)
        sup = max(sup, abs(s * pr - g))
    mean = sum(t * c for t, c in hist.items()) / N
    var = sum((t - mean) ** 2 * c for t, c in hist.items()) / N
    return N, sup, mean - b * p, var / s2

for fn in sys.argv[1:]:
    hdr = None
    H, P3, NC = {}, {}, {}
    for line in open(fn):
        w = line.split()
        if w[0] == "B":
            hdr = w
        elif w[0] == "H":
            r, k, t, c = map(int, w[1:])
            H.setdefault((r, k), {})[t] = c
        elif w[0] == "P3":
            P3[int(w[1])] = int(w[2])
        elif w[0] == "N":
            NC[int(w[1])] = int(w[2])
    b = int(hdr[1])
    ivs = [tuple(map(int, s.strip("[)").split(","))) for s in hdr[9:14]]
    parts = list(map(int, hdr[15:18]))
    Q = b - 1
    tgt = (b * (b - 1) // 2) % Q
    R = [r for r in range(Q) if (r * r * (r + 1)) % Q == tgt]
    classes = [r for r in range(Q) if NC.get(r, 0) > 0]
    print("=== b", b, "|I_b|", sum(NC.values()), "classes", len(classes), "sieve classes", R,
          "min class size", min(NC[r] for r in classes))
    unions = {"all": classes, "sieve": [r for r in R if r in classes]}
    for k, (lo, hi) in enumerate(ivs):
        m = hi - lo
        if k == 3 and b % 2 == 0:
            continue
        mt = float(main_term(b, [m, b - m]))
        line = []
        for name, cl in unions.items():
            if not cl:
                continue
            agg = {}
            for r in cl:
                for t, c in H.get((r, k), {}).items():
                    agg[t] = agg.get(t, 0) + c
            N, sup, dmean, vr = stats(agg, b, m)
            ratio = agg.get(m, 0) / N / mt
            extra = ""
            if m in (b // 2, (b + 1) // 2):
                extra = " P(C=floor(b/2))*sqrt(pi b/2)=%.4f" % (agg.get(b // 2, 0) / N * math.sqrt(math.pi * b / 2))
            line.append("%s: sup|sP-phi|=%.4f meanshift=%+.3f var/s2=%.3f P(C=m)/main=%.4f%s" %
                        (name, sup, dmean, vr, ratio, extra))
        # per class extremes
        sups, rats = [], []
        for r in classes:
            hh = H.get((r, k), {})
            N, sup, _, _ = stats(hh, b, m)
            sups.append(sup)
            rats.append(hh.get(m, 0) / N / mt)
        print("  I=[%d,%d) m=%d | %s | per-class sup max %.4f, P(C=m)/main min %.4f max %.4f" %
              (lo, hi, m, " ; ".join(line), max(sups), min(rats), max(rats)))
    mt3 = float(main_term(b, parts))
    tot = sum(P3[r] for r in classes) / sum(NC[r] for r in classes)
    pc = [P3[r] / NC[r] / mt3 for r in classes]
    print("  3 parts", parts, "P/main all=%.4f  per-class min %.4f max %.4f" % (tot / mt3, min(pc), max(pc)))
