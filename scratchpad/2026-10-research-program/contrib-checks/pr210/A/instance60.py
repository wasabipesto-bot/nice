# Referee A, PR 210: one small instance of every hypothesis of rectangle at b = 60 (y fixed as in the control).
import resource
resource.setrlimit(resource.RLIMIT_AS, (500 * 2**20, 500 * 2**20))
from control import digits, low_digits, window, passes, common_top
P, Q, s = 3, 20, 6
b, B = 60, 60**6
y = 8 * Q**s
E = set(low_digits(b, y**2, s) + low_digits(b, y**3, s)); W = set(window(b, 0, y))
m = P**(2*s); r = (-y) % (b - 1)
X = []; good = []
u = -(-B // 2 // m)
while u * m < B:
    x = u * m; u += 1
    if not (B <= 2*x and x % (b - 1) == r): continue
    H = digits(b, (x*B)**2)[::-1][:s] + digits(b, (x*B)**3)[::-1][:s]
    if len(set(H)) == 2*s and not set(H) & E:
        X.append(x)
        if not set(H) & W: good.append(x)
print("rows in X", len(X), "rows with H missing W(y) (L)", len(good))
print("all pairs of X x {y} with D missing W pass:",
      all(passes(b, x, y) for x in X if not (set(common_top(b,(x*B)**2,(x*B+B-1)**2,s)+common_top(b,(x*B)**3,(x*B+B-1)**3,s)) & W)))
