# Toy-size test of the mechanism of Lemma ME (W3/P4-TBA.md, section 3).
# On a level-0 fibre n = H*b^m + x*b^s + a (x < b^(m-s)), compare the joint law of
# "mark" digits at the very top (levels e*m, sharp indicators, not the smooth majorants
# of the lemma) with "pattern" digits g levels below, against (law of the marks) x uniform.
# Output: total-variation distance per gap g, for every leading digit H and several a.
# The lemma predicts: small as soon as g exceeds a fixed gap, for EVERY H (no exceptional
# top digit), up to the boundary effect of sharp indicators (about b^-g) and sampling noise.
import sys, math
from collections import Counter

def dig(v, t, b):
    return (v // b ** t) % b

def run(b, m, s, H, a, gaps):
    X = b ** (m - s)
    n0 = H * b ** m + a
    t2, t3 = 2 * m, 3 * m
    c_a = {g: Counter() for g in gaps}   # mark (2,2m), pattern (3,3m-g)
    c_b = {g: Counter() for g in gaps}   # mark (3,3m), pattern (2,2m-g)
    c_c = {g: Counter() for g in gaps}   # marks (2,2m),(3,3m), pattern (2,2m-g),(3,3m-g)
    bs = b ** s
    for x in range(X):
        n = n0 + x * bs
        sq = n * n
        cu = sq * n
        m2 = dig(sq, t2, b)
        m3 = dig(cu, t3, b)
        for g in gaps:
            p2 = dig(sq, t2 - g, b)
            p3 = dig(cu, t3 - g, b)
            c_a[g][(m2, p3)] += 1
            c_b[g][(m3, p2)] += 1
            c_c[g][(m2, m3, p2, p3)] += 1
    out = []
    for g in gaps:
        row = []
        for cnt, nm, npat in ((c_a[g], 1, 1), (c_b[g], 1, 1), (c_c[g], 2, 2)):
            marg = Counter()
            for k, v in cnt.items():
                marg[k[:nm]] += v
            tv = 0.0
            cells = b ** npat
            seen = 0.0
            for k, v in cnt.items():
                exp = marg[k[:nm]] / cells
                tv += abs(v - exp)
                seen += exp
            # cells never seen contribute their expectation
            tv += (X - seen)
            row.append(tv / (2 * X))
        out.append(row)
    return X, out

def main():
    b = int(sys.argv[1]); m = int(sys.argv[2]); s = int(sys.argv[3])
    Hs = [int(v) for v in sys.argv[4].split(',')]
    As = [int(v) for v in sys.argv[5].split(',')]
    gaps = list(range(1, 8))
    print(f"b={b} m={m} s={s} X=b^{m-s}={b**(m-s)}  gaps g=1..7")
    print("columns per gap: TV[mark (2,2m) x pattern (3,3m-g)], TV[mark (3,3m) x pattern (2,2m-g)], "
          "TV[marks (2,2m),(3,3m) x patterns (2,2m-g),(3,3m-g)]")
    X = b ** (m - s)
    print(f"noise floor (rough): pair {0.4*math.sqrt(b*b/X):.4f}, quadruple {0.4*math.sqrt(b**4/X):.4f}")
    for H in Hs:
        for a in As:
            X, out = run(b, m, s, H, a, gaps)
            print(f"H={H} a={a}")
            for g, row in zip(gaps, out):
                print(f"  g={g}: " + "  ".join(f"{v:.4f}" for v in row))

main()
