# N13 leg B3a (ours): exact threshold s for (T3) with S = b^floor((16u-3)/20), worst d = 192u, b = 2^s.
import math
L = math.log2(111)
worst = 0
for u in range(12, 2000):
    v = (16*u-3)//20
    need = (L + 4*192*u*math.log2(20)) / (v-6)
    worst = max(worst, need)
    if u < 16: print(u, v, math.ceil(need))
print("max over u in [12,2000):", math.ceil(worst))
# the proof's linear check: 3456u+7 <= 14000(v-6)
print(all(3456*u+7 <= 14000*((16*u-3)//20-6) for u in range(12, 100000)))
