"""Referee A, PR 364: thresholds of content, exact integers and rationals."""
from fractions import Fraction as Q

def gain(h):             # 1 - p_a/a at h = 1/a
    return Q(62, 100) - Q(4, 10)*h

def first_T(c):          # least natural T with 12/T < c
    T = 1
    while not Q(12, T) < c: T += 1
    return T

rows = [("12b/T < b (error alone below the count of units)", Q(1)),
        ("slow_units below its trivial bound W, best case a=1, W=b", gain(Q(1))),
        ("slow_units below its trivial bound W, a=2/3, W=b", gain(Q(3, 2))),
        ("forbidden below #D, #D=3b/10, a=1", Q(3, 10)*gain(Q(1))),
        ("forbidden below #D, #D=3b/10, a=2/3", Q(3, 10)*gain(Q(3, 2)))]
for name, c in rows:
    T = first_T(c)
    b0 = (32*T**4)**5
    # the absolute term 128/5 must also fit: (c - 12/T) b > 128/5
    slack = c - Q(12, T)
    ok = slack*b0 > Q(128, 5)
    print(f"{name}: T >= {T}, b >= (32T^4)^5 = {b0:.3e} ({len(str(b0))} digits); slack {float(slack):.3g}, 128/5 absorbed: {ok}")
print("smallest admissible b at T=1:", (32*1**4)**5, "; 16/B <= 1/100 needs B >= 1600")
