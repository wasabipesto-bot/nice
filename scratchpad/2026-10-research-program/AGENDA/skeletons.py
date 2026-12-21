# skeletons.py: the table of LINE-A-STEP1.md section 6.
# For a skeleton u = sum_j eps_j X^{sigma_j} (eps_0 = 1, sum eps_j = 0, |eps_j| <= 3, 2 to 4 breakpoints) it lists
#   the square segments: P2 (prefix sums of u^2), length, the vector (g(nu - sigma_j))_j of the anchor formula
#   the cube segments:   P3 = eps . pi, length, pi = (P2(nu - sigma_j))_j   (row slope = varrho . pi,
#                        block slope = Lambda . pi, phase = const + omega . pi)
# and says whether the square is dense: every P2 in {+-1 (three lanes), +-3 (one lane)}.
# Breakpoints are taken on an integer grid; different orderings of the pair and triple sums give different tables.
import itertools, sys

def prefix(L):
    out = []; s = 0
    for x in L:
        s += x; out.append(s)
    return out

def pmul(A, B):
    out = [0] * (len(A) + len(B) - 1)
    for i, a in enumerate(A):
        if a:
            for j, b in enumerate(B): out[i + j] += a * b
    return out

def table(eps, sig):
    deg = sig[-1]
    u = [0] * (deg + 1)
    for e, s in zip(eps, sig): u[s] += e
    g = prefix(u)
    u2 = pmul(u, u); u3 = pmul(u2, u)
    P2 = prefix(u2); P3 = prefix(u3)
    def P2at(x): return P2[x] if 0 <= x < len(P2) else 0
    def gat(x): return g[x] if 0 <= x <= deg else 0
    sq = []
    cuts = sorted(set(a + b for a in sig for b in sig))
    for lo, hi in zip(cuts, cuts[1:]):
        sq.append((P2[lo], hi - lo, tuple(gat(lo - s) for s in sig)))
    cu = []
    cuts = sorted(set(a + b + c for a in sig for b in sig for c in sig))
    for lo, hi in zip(cuts, cuts[1:]):
        cu.append((P3[lo], hi - lo, tuple(P2at(lo - s) for s in sig)))
    return dict(g=[g[s] for s in sig[:-1]], Sg=sum(g), sq=sq, cu=cu)

def dense_square(T):
    return all(abs(x[0]) in (1, 3) for x in T['sq'])

if __name__ == "__main__":
    GRID = int(sys.argv[1]) if len(sys.argv) > 1 else 14
    seen = {}
    total = 0
    for Jn in (2, 3, 4):
        for mid in itertools.product(range(-3, 4), repeat=Jn - 2):
            if any(x == 0 for x in mid): continue
            last = -1 - sum(mid)
            if last == 0 or abs(last) > 3: continue
            eps = (1,) + mid + (last,)
            for sig in itertools.combinations(range(1, GRID + 1), Jn - 1):
                sg = (0,) + sig
                T = table(eps, sg)
                total += 1
                if not dense_square(T): continue
                # signature: the patterns without the lengths
                key = (eps, tuple(x[0] for x in T['sq']), tuple(x[0] for x in T['cu']))
                if key not in seen: seen[key] = (sg, T)
    print("skeletons tried (coefficients x breakpoint positions on a grid of %d): %d" % (GRID, total))
    print("dense-square patterns found: %d" % len(seen))
    for (eps, sqp, cup), (sg, T) in sorted(seen.items(), key=lambda kv: (len(kv[0][0]), kv[0])):
        print()
        print("u coefficients %s at breakpoints (example) %s ; run digits g = %s ; Sg/deg = %.3f" % (
            eps, sg, T['g'], T['Sg'] / sg[-1]))
        print("  square segments (P2, length, g-vector): " + " ".join("(%d,%d,%s)" % (a, l, ",".join(map(str, v))) for a, l, v in T['sq']))
        print("  cube segments (P3, length, pi): " + " ".join("(%d,%d,%s)" % (a, l, ",".join(map(str, v))) for a, l, v in T['cu']))
        print("  counts: %d square families, %d cube families; free: %d row slopes, %d block slopes (one congruence), %d phases" % (
            len(T['sq']), len(T['cu']), len(eps), len(eps), len(eps)))
