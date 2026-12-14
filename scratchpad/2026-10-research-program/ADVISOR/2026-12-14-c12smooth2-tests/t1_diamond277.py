"""t1: diamond score max_A A*B_max(A)/2 (pass iff > 1) and rectangle score max_J (J+1) min_{j<=J} R_j (pass iff > 1)
at m = 277*32491 (only admissible divisor a = 277, odd parity, u = 1) and, for comparison, m = 101*65537."""
from fractions import Fraction as Fr
def run(b, a, M, r, u):
    m = b - 1; L = (b + 4) // 5; h = (L + 1) // 2; N = h - 6; D = a
    R = [None]
    j = 1
    while a * j + 3 * M <= N:
        S = (N - a * j) // M; H = (S - 1) ** 2 // 4
        R.append(Fr(m, b) * min(Fr(1, 4 * D), Fr(H * u, 2 * D * r))); j += 1
    jmax = len(R) - 1
    rect = max((J + 1) * min(R[1:J + 1]) for J in range(1, jmax + 1))
    best = (0, 0)
    for A in range(2, jmax + 2, 1 if jmax < 4000 else 3):
        s = min(Fr(A * A, 2) * R[j] / (A - j) for j in range(1, A))
        if s > best[0]: best = (s, A)
    print(f"b={b} a={a} M={M} jmax={jmax}: rectangle score {float(rect):.4f}, diamond score {float(best[0]):.4f} at A={best[1]} (pass iff > 1)")
run(9000008, 277, 32491, 277, 1)
run(6619238, 101, 65537, 101, 1)
