# apblock.py (brief C4M): data for the missing statement (M0-cc3) on the simplest blocks, e = 0: for every 3-term
# progression X' = {x, x+M, x+2M} of valid prefixes (M <= Mmax), Y = all y < B with equal windows on X', Yc = the
# columns with b^s not dividing 3 M y^2 (the carry columns, Lemma AB).  Reports max |Yc|/M over all X', and over those
# that are S0-blocks of X' x Y (gap M <= |Y|/6).   Usage: python3 apblock.py b s Mmax
import sys
b, s, Mmax = map(int, sys.argv[1:4])
B = b ** s; U = B; N = B * U; MM = B * N
best = (0, None); bestblk = (0, None); nblk = 0; nblkc = 0
for M in range(1, Mmax + 1):
    for x in range(U // b, U - 2 * M):
        Y = [y for y in range(B) if len({((xx * B + y) ** 3 % MM) // N for xx in (x, x + M, x + 2 * M)}) == 1]
        Yc = [y for y in Y if (3 * M * y * y) % B]
        r = len(Yc) / M
        if r > best[0]: best = (r, (x, M, len(Y), len(Yc)))
        if M <= len(Y) / 6:
            nblk += 1
            if Yc: nblkc += 1
            if r > bestblk[0]: bestblk = (r, (x, M, len(Y), len(Yc)))
print(f"b={b} s={s} e=0 M<={Mmax}: max |Yc|/M {best[0]:.3f} at (x, M, |Y|, |Yc|)={best[1]}; 3-APs that are blocks: {nblk}, "
      f"with a carry column: {nblkc}, max |Yc|/M among them {bestblk[0]:.3f} at {bestblk[1]}")
