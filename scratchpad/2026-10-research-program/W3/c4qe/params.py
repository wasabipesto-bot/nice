"""C4QE: exact parameters by base (L, s, e, digits of x and y) and the freedom bound of Proposition T:
log_b |F_x| + log_b |F_y| <= s + e/3 + log_b(4 * 3^(2/3)) (if both sides have at least two entries)."""
import math
print("| b | L | s | e | digits of x (s+e) | digits of y (s) | entries to keep good (|D| <= 2s, |E| = 2s) | freedom bound s + e/3 + log_b(4*3^(2/3)) |")
print("|---|---|---|---|---|---|---|---|")
for b in (30, 60, 100, 128, 150, 200, 256, 300, 400):
    L = (b + 3) // 5; s = L // 2; e = L - 2 * s
    fb = s + e / 3 + math.log(4 * 3 ** (2 / 3)) / math.log(b)
    print(f"| {b} | {L} | {s} | {e} | {s + e} | {s} | {4 * s} | {fb:.2f} |")
