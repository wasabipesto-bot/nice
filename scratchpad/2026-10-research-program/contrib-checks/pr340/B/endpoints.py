# pr340 referee B: exact endpoint counts on the contributed grid list (N values and xi = k/200 as the notes
# describe their 1,200 grids), by my own enumeration. Seconds only.
from fractions import Fraction as F
from math import ceil, floor

left = right = grids = 0
for N in [F(5), F(11, 2), F(20), F(101, 3), F(200), F(1024)]:
    for k in range(200):
        xi = F(k, 200)
        js = [j for j in range(-2, int(N) + 3) if F(1, 2) <= (j + xi) / N < F(199, 200)]
        grids += 1
        left += any((j + xi) / N == F(1, 2) for j in js)
        right += any((j + xi) / N == F(199, 200) for j in range(-2, int(N) + 3))
print("grids", grids, "left endpoint attained", left, "right endpoint on the grid (excluded)", right)
