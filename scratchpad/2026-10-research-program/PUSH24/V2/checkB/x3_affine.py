"""X3: exact affineness in (V, x) on real integers (second differences 0, a mixed move = sum of slopes), and what
happens at chamber walls (x_q -> 2x_1, two sums colliding, 3x_q -> V)."""
import sys, os, time, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from cb import *
from x2_root import build


def realN(I):
    nv = pval(I["n"], I["b"])
    c2, l2 = counts(nv * nv, I["b"]); c3, l3 = counts(nv * nv * nv, I["b"])
    return [x + y for x, y in zip(c2, c3)], l2 + l3


def formN(I):
    b, d, P, w = I["b"], I["d"], I["P"], I["w"]
    n = I["n"]; n2 = pmul(n, n); n3 = pmul(n2, n)
    N2, L2 = Formula(b, d * d, P, w).count(sorted(n2.items()))
    N3, L3 = Formula(b, d ** 3, P, w).count(sorted(n3.items()))
    return [x + y for x, y in zip(N2, N3)], L2 + L3


def sub(u, v):
    return [x - y for x, y in zip(u, v)]


t0 = time.time()
mode = sys.argv[1] if len(sys.argv) > 1 else "affine"
if mode == "affine":
    b, q, M0 = 8, 3, 1
    base = build(b, q, M0, "full", seed=4)
    P, xs, V = base["P"], base["xs"], base["V"] + 30 * base["P"]   # slack for V - 3 x_q >= Theta under the moves
    Th = 3 * base["T"] + 2 * base["w"]

    def sepok(xs_, V_):
        s = sorted(set(sum(c) for r in range(4) for c in itertools.combinations_with_replacement(xs_, r)))
        return min(y - x for x, y in zip(s, s[1:])) >= Th and V_ - 3 * max(xs_) >= Th
    kw = dict(seed=4, xs_override=None)

    def at(xs_, V_):
        assert sepok(xs_, V_), "test point outside the chamber"
        return build(b, q, M0, "full", seed=4, xs_override=xs_, V_override=V_)
    pts = {}
    pts["0"] = realN(at(xs, V))
    for j in range(q):
        for s in (1, 2):
            x2 = list(xs); x2[j] += s * P
            pts[f"x{j+1}+{s}P"] = realN(at(x2, V))
    for s in (1, 2):
        pts[f"V+{s}P"] = realN(at(xs, V + s * P))
    x2 = list(xs); x2[0] += 3 * P; x2[1] -= 2 * P; x2[2] += 4 * P
    pts["mix"] = realN(at(x2, V + 5 * P))
    N0 = pts["0"][0]
    ok = True
    slopes = {}
    for key in [f"x{j+1}" for j in range(q)] + ["V"]:
        d1 = sub(pts[f"{key}+1P"][0], N0); d2 = sub(pts[f"{key}+2P"][0], pts[f"{key}+1P"][0])
        slopes[key] = d1
        print(f"  {key}: first difference {d1}; second difference {sub(d2, d1)}")
        ok &= d1 == d2
    pred = [N0[c] + 3 * slopes["x1"][c] - 2 * slopes["x2"][c] + 4 * slopes["x3"][c] + 5 * slopes["V"][c] for c in range(b)]
    print(f"  mixed move (x1+3P, x2-2P, x3+4P, V+5P): real {pts['mix'][0]} predicted {pred} -> {'OK' if pred == pts['mix'][0] else 'FAIL'}")
    ok &= pred == pts["mix"][0]
    print(f"X3a {'PASS' if ok else 'FAIL'}: base 8, q=3, m=12, P=d^3=343, real integers (n ~ {(base['m']+1)*V} digits), {len(pts)} roots  ({time.time()-t0:.0f}s)")
else:
    # walls, small instance, real integers only (the count formula is not applicable on/near a wall)
    b, q, M0 = 8, 2, 1
    I0 = build(b, q, M0, "ord", seed=11)
    P, w, T = I0["P"], I0["w"], I0["T"]
    Th = 3 * T + 2 * w
    x1 = 40 * Th
    V = 3 * (2 * x1 + 12 * Th) + 4 * Th
    V -= V % P
    print(f"walls: b=8 q=2 m={I0['m']} P={P} w={w} T={T} Theta={Th} x1={x1} V={V}")
    rows = []
    for k in range(-12, 13):
        x2 = 2 * x1 + k * P
        I = build(b, q, M0, "ord", seed=11, xs_override=[x1, x2], V_override=V)
        N, L = realN(I)
        rows.append((k, N))
    print("  wall x_2 = 2 x_1 (sums x_2 and x_1+x_1 meet at k=0); Theta/P =", Th // P)
    for (k0, N0), (k1, N1), (k2, N2) in zip(rows, rows[1:], rows[2:]):
        sd = sub(sub(N2, N1), sub(N1, N0))
        print(f"   k={k1:+3d}: first diff {sub(N2, N1)}  second diff {sd}")
    # third wall: 3 x_q close to V
    rows = []
    xA, xB = 40 * Th, 52 * Th
    for k in range(-8, 9):
        V2 = 3 * xB + k * P
        I = build(b, q, M0, "ord", seed=11, xs_override=[xA, xB], V_override=V2)
        N, L = realN(I)
        rows.append((k, N))
    print("  wall V = 3 x_q (site x_q+x_q+x_q of column a meets site 0 of column a+1 at k=0)")
    for (k0, N0), (k1, N1), (k2, N2) in zip(rows, rows[1:], rows[2:]):
        print(f"   k={k1:+3d}: first diff {sub(N2, N1)}  second diff {sub(sub(N2, N1), sub(N1, N0))}")
    print(f"({time.time()-t0:.0f}s)")
