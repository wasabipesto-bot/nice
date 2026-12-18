"""Referee A, PR 90: list the decisive (12) steps of the grid at M = 10^9 with (val/mu)^2 > 0.98."""
import ledger as Lg
from ledger import Ctx, solve, BOX, STEP
C = Ctx(10 ** 9)
res = {}
for g in (3, 4, 7, 8, 9):
    q0, t0 = BOX[g]
    for q in range(1, q0 + 1):
        for t in range(STEP[g], t0 + 1, STEP[g]):
            if (g, q, t) != (4, 2, 2):
                res[(g, q, t)] = solve(C, g, q, t)[0]
dec = [x for x in Lg.LINEQ if x[0] < 1]
thin = sorted([x for x in dec if x[0] > 0.98], key=lambda z: -z[0])
print("decisive (12) steps:", len(dec), " with (val/mu)^2 > 0.98:", len(thin))
for x in thin:
    print(f"  {x[0]:.6f} triple {x[4]} result {res[x[4]]} top dir ({x[5]},{x[6]}) mu {x[7]*1e6:.3f}ppm test {[str(v) for v in x[3]]}")
# per row: the largest decisive ratio
for g in (3, 4, 7, 8, 9):
    d = [x for x in dec if x[1] == g]
    if d:
        print(f"row g={g}: largest decisive (val/mu)^2 = {max(x[0] for x in d):.6f}")
