"""Re-derive, with own exact code, the summary numbers the contributed check.py claims for its case grid
(1,320 cases, 27,896 samples, 440 unequal-count cases, 264 single-interval cases, 336 distance-w occurrences).
The case grid is read from the notes/check.py description; no contributed code is run or copied."""
from fractions import Fraction as F
from math import floor, ceil
modes = [(8, 0), (0, 9), (8, 1), (8, -12), (15, -4), (9, -12), (12, -4), (9, -6), (15, -8), (9, -4), (11, -6)]
cases = samples = uneq = single = distw = 0
for m in (1, 2, 5, 8, 24):
    w = F(1, 4 * m)
    for xi in (F(0), F(-5, 7), F(1000)):
        for beta in (F(1, 64), F(1, 32)):
            for sg in (-1, 1):
                for (u, v) in modes:
                    u, v = sg * u, sg * v
                    for N in (F(8 * m), 13 * m + F(4, 7)):
                        I = [j for j in range(floor(N / 2 - xi) - 2, ceil(3 * N / 4 - xi) + 3) if F(1, 2) <= (j + xi) / N < F(3, 4)]
                        xs = [F(1, 2) + i * w for i in range(m)]
                        cnt = [sum(1 for j in I if x <= (j + xi) / N < x + w) for x in xs]
                        cases += 1; samples += len(I); uneq += len(set(cnt)) > 1; single += m == 1
                        if v and F(1, 4) <= F(-u, 3 * v) <= 1:
                            c = F(-u, 3 * v)
                            distw += sum(1 for x in xs if c == x - w or c == x + 2 * w)
print(dict(cases=cases, samples=samples, unequal=uneq, single=single, distance_w=distw))
