"""Write seed roots n0 (hex) and their move multiplier M = d^2 for the C6S annealer.
Seeds: rational family n0 = (a*b^m + r)/d (C6C.3 rows, witness_d_a_r) and the k = 9 repdigit 6(b^103-1)/511 - 182."""
import sys

ROWS = {  # k: (d, a, r, m) from DAN12/C6C/variant-1214/out/k*_F.json
    9: (17, 28, 4821, 102), 10: (23, 1236, -13378, 204), 11: (37, 1364, 26476, 409),
    13: (71, 1274, -110970, 1638), 14: (83, 42268, -102931, 3276), 15: (167, 9988, -364404, 6553),
}
out = sys.argv[1]
for k, (d, a, r, m) in ROWS.items():
    b = 1 << k
    N = a * b**m + r
    assert N % d == 0
    with open(f"{out}/seed_k{k}_F.txt", "w") as f:
        f.write(f"{N // d:x} {d*d}\n")
b = 512
n = 6 * (b**103 - 1) // 511 - 182
with open(f"{out}/seed_k9_E.txt", "w") as f:
    f.write(f"{n:x} {511*511}\n")
