# Lemma 2.9 form at p = 2 (N6 applies it there): max over u, v mod 2^t, not both even,
# of N / 2^t * 2^(t/2), N = #{x mod 2^t : 2^t | 2ux + 3vx^2}; compare with sqrt(12) = 3.464
import math
for t in range(1, 8):
    M = 2 ** t; best = 0; arg = None
    for u in range(M):
        for v in range(M):
            if u % 2 == 0 and v % 2 == 0:
                continue
            N = sum(1 for x in range(M) if (2 * u * x + 3 * v * x * x) % M == 0)
            r = N / M * 2 ** (t / 2)
            if r > best:
                best, arg = r, (u, v, N)
    print(t, round(best, 4), arg, "<= sqrt12:", best <= math.sqrt(12) + 1e-12, flush=True)
