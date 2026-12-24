"""Referee tl2q-ref: number of steps of S3's recursion d -> d - floor(floor(d/6)/2), last step landing at T."""
import math
worst = []
for T in (12, 20, 50, 300):
    w = (0, None)
    for d0 in range(T + 1, 5001):
        d, n = d0, 0
        while d > T:
            m = d // 6
            nd = d - m // 2
            if nd < T or m // 2 == 0:
                nd = T
            d, n = nd, n + 1
        bound = 13 * math.log(d0 / T) + 2
        if n - bound > w[0]:
            w = (n - bound, (d0, n, round(bound, 2)))
    print("T", T, "worst excess over 13 ln(d/T)+2:", w)
