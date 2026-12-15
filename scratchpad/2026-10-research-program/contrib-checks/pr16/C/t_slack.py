#!/usr/bin/env python3
# Referee C, pr16: exact check of the scale tower and of the slack in 30K^3.
# H_j = 10^(4(z+1)*10^(4j)); need H_{n+1} <= m where n = number of entries (intervals j=0..n),
# i.e. 4(z+1)*10^(4(n+1)) <= 10^z  (sufficient, as log10 m >= 10^z). Integer comparison only.
from math import comb
def zmin(n):
    z = 4*(n+1)          # condition <=> 4(z+1) <= 10^(z-4(n+1)), small exponent
    while 4*(z+1) > 10**(z-4*(n+1)):
        z += 1
    return z
for K in [2,3,4,5,6,10,20]:
    k = K-1
    text = 5*K**3                      # the text's budget of entries
    mine = k + (comb(K+1,2)+1) + 3*(comb(K+2,3)+1)
    z30 = 30*K**3
    ok = z30 >= 4*(text+1) and 4*(z30+1) <= 10**(z30-4*(text+1))
    zt, zm = zmin(text), zmin(mine)
    print(f"K={K}: 30K^3={z30} ok={ok}; z needed with 5K^3 entries {zt} (={zt/K**3:.2f} K^3); "
          f"with my count {mine} entries {zm} (={zm/K**3:.2f} K^3)")
