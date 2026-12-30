"""Exact check that Scales.hp (RK/N^2 <= 1/4) follows from hs (16 (R/N) w K <= 1) and hnw (Nw >= 2):
RK/N^2 = (R/N)Kw / (Nw) <= (1/16)/2 = 1/32. Random exact rationals at the edge of hs and hnw."""
from fractions import Fraction as F
import random
r = random.Random(7); worst = F(0)
for _ in range(20000):
    m = r.randint(1, 200); w = F(1, 4*m)
    N = F(2, 1)/w + F(r.randint(0, 10**6), r.randint(1, 10**4))
    K = F(r.randint(1, 10**5), r.randint(1, 100))
    R = N/(16*K*w) * F(r.randint(1, 1000), 1000)
    assert 16*R/N*w*K <= 1 and N*w >= 2
    worst = max(worst, R*K/N**2)
print("max RK/N^2 over 20000 exact cases:", worst, float(worst), "<= 1/32:", worst <= F(1, 32))
