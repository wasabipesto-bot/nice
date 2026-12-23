# Referee test of N4 (W2/P14-COVERAGE.md §3): with A = Z = 1 and F = indicator of the image of
# n -> (S, C, H) over [0, N), E(F - Pi F) >= 1 - N/B^2.
# M10 words: S = floor(n^2/P) mod T^2, C = floor(n^3/P) mod BT, H = floor(B n^3/N^2) mod BT;
# Pi F averages uniformly over the two g-digit ends, retaining S, C mod T and floor(H/B).
from collections import defaultdict
def run(b, L, t, g):
    N, T, B = b**L, b**t, b**g
    P = N // T
    img = set(); guard_count = defaultdict(int); words = []
    for n in range(N):
        S = (n*n // P) % (T*T)
        C = (n**3 // P) % (B*T)
        H = (B * n**3 // (N*N)) % (B*T)
        w = (S, C, H); img.add(w); words.append(w)
    # guard gamma = (S, C mod T, floor(H/B)); ends = (floor(C/T), H mod B), B*B possibilities
    per_guard = defaultdict(int)
    for (S, C, H) in img:
        per_guard[(S, C % T, H // B)] += 1
    EF = 1.0
    EPiF = sum(per_guard[(S, C % T, H // B)] for (S, C, H) in words) / (N * B * B)
    return EF - EPiF, 1 - N / B**2
for (b, L, t, g) in [(5, 4, 1, 1), (5, 4, 1, 2), (5, 4, 1, 3), (3, 7, 1, 3), (3, 7, 1, 4), (3, 7, 1, 5), (7, 4, 1, 3)]:
    lhs, bound = run(b, L, t, g)
    print(f"b={b} L={L} t={t} g={g}: E(F-PiF)={lhs:.6f}  claimed lower bound 1-N/B^2={bound:.6f}  ok={lhs >= bound - 1e-12}")
