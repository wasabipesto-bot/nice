"""Referee B, PR 282: second run of the averaged statements near_off and near_cubic with their own budgets
(the first run's total cap starved them). Uses the 90-digit helpers of nv_b.py (path as argument)."""
import sys
src = open(sys.argv[1]).read().split("if __name__")[0]
sys.argv = ["x"]
exec(src)
rng.seed(2821)


def pairs_of(K):
    out = []
    for v in range(-2 * K + 1, 2 * K):
        if v == 0: continue
        for u in range(-2 * K + 1, 2 * K):
            if K <= max(abs(u), abs(v)) < 2 * K and F(1, 4) <= F(-u, 3 * v) <= 1: out.append((u, v))
    rng.shuffle(out)
    return out


T1 = Track("near_off |S_J| <= 4D/(Rw)"); T2 = Track("near_cubic |S_J| <= 57a/w")
pos = {"c in J": 0, "c < x": 0, "c >= x+w": 0, "c = x-w": 0, "c = x+2w": 0}
used = 0; TOTAL_CAP = 3_000_000
for K in (1, 2, 4, 8, 16, 27, 64, 125):
    Dp = round(K ** (1 / 3))
    Dp = F(Dp) if Dp ** 3 == K else F(ce(F(K ** (1 / 3)) * 100), 100)
    for (u, v) in pairs_of(K)[:12]:
        c = F(-u, 3 * v)
        for beta in (F(1, 7), F(1, 40), F(1, 300), F(1)):
            delta = min(beta, 1 / Dp); X = beta * u * u / (3 * v)
            if dist(X) <= 2 * delta: continue
            w = sqfloor(delta / (24 * beta * K), 10 ** 6)
            for mult in (1, 10, 100, 1000):
                N = F(max(2, ce(F(2) / w * mult))); R = beta * N
                xi = rq(-30, 30, 7)
                for x in near_xs(c, w):
                    try:
                        val, n = window_sum(R, N, xi, u, v, x, w)
                    except OverflowError:
                        continue
                    T1.n += 1; T1.samples += n
                    T1.add(val, 4 * dd(Dp) / dd(R * w), f"K={K} u={u} v={v} beta={beta} D={Dp} w={w} N={N} xi={xi} x=c+{(x-c)/w}w n={n}", n)
                    pos["c in J"] += x <= c < x + w; pos["c < x"] += c < x; pos["c >= x+w"] += c >= x + w
                    pos["c = x-w"] += c == x - w; pos["c = x+2w"] += c == x + 2 * w
used = 0; TOTAL_CAP = 4_000_000
for K in (1, 2, 4, 8, 16, 27, 64, 125):
    for (u, v) in pairs_of(K)[:6]:
        c = F(-u, 3 * v)
        for beta in (F(1, 7), F(1, 40), F(1)):
            for a in (F(1, 10), F(1, 30), F(1, 100)):
                Rc = 1 / (K * a ** 3); Nc = Rc / beta; wc = sqfloor(1 / (96 * beta * K), 10 ** 6)
                if Nc * wc < 2: continue
                for x in near_xs(c, wc)[::2]:
                    try:
                        val, n = window_sum(Rc, Nc, rq(-9, 9, 7), u, v, x, wc)
                    except OverflowError:
                        continue
                    T2.n += 1; T2.samples += n
                    T2.add(val, 57 * dd(a) / dd(wc), f"K={K} u={u} v={v} beta={beta} a={a} w={wc} N={Nc} x=c+{(x-c)/wc}w n={n} Na={float(Nc*a):.4g}", n)
T1.report(); T2.report()
print("[positions of c]", pos)
print("DONE")
