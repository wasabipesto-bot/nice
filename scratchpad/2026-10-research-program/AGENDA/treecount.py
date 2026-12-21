# treecount.py: exact size of the low digit tree for prime b (a check of the inequality posed in the agenda).
# T_k = #{r mod b^k : the low k digits of r^2 and of r^3 are 2k distinct values}.
# Upper bound to check: T_k <= (b-2) * prod_{i=1}^{k-1} (b-2i).  Model: b^k * prod_{j<2k} (1 - j/b).
import sys
def run(b, kmax):
    level = [(0, 0)]  # (r, usedmask) for r mod b^i, all 2i digits distinct
    out = []
    for i in range(min(kmax, b//2)):
        nxt = []
        bi = b**i
        for r, used in level:
            for t in range(b):
                rr = r + t*bi
                d2 = (rr*rr // bi) % b
                d3 = (rr*rr*rr // bi) % b
                if d2 == d3: continue
                m = (1 << d2) | (1 << d3)
                if used & m: continue
                nxt.append((rr, used | m))
        level = nxt
        k = i + 1
        ub = (b-2)
        for j in range(1, k): ub *= (b - 2*j)
        model = float(b**k)
        for j in range(2*k): model *= (1 - j/b)
        out.append((k, len(level), ub, model))
        if len(level) > 400000: break
    return out
for b in [int(x) for x in sys.argv[1:]]:
    for k, T, ub, model in run(b, 6):
        print(f"b={b} k={k} T={T} upper={ub} ok={T<=ub} T/model={T/model:.4f} T/upper={T/ub:.4f}")
