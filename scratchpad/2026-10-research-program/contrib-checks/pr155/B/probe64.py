#!/usr/bin/env python3
"""PR 155 referee B: the method's per-(y, a) progression cost at real parameters (b = 47, 64), and the shape of
real-like lists at base 64 (share of x with distinct tops, share of y with distinct bottoms, number of distinct
masks H within one residue class (v, a)). Standard library only."""
import sys, random, math, time, json
sys.path.insert(0, '.')
from wl import params, top_list, low, runs_on_traj

def step(c, m, T):
    for t in range(1, T + 1):
        r = c * t % m
        if r > m // 2: r -= m
        if abs(r) * T < m: return t, r
    raise AssertionError

def run_count(b, o, w, y, a):
    L, s, e, B, U = params(b)
    C, Q = b**(L + o), b**w; m = C * Q
    d = b**(-(-(e + o + w) // 2)); N = U // d
    T = math.isqrt(N * Q); T += (T * T < N * Q)
    n0 = a * B + y; c = 3 * n0 * n0 * B * d % m; A0 = n0**3 % m
    t, r = step(c, m, T)
    nr = 0
    for j in range(min(t, N)):
        k = (N - 1 - j) // t + 1
        for _ in runs_on_traj((A0 + c * j) % m, r, k, C): nr += 1
    return dict(b=b, o=o, w=w, d=d, N=N, Q=Q, T=T, t=t, r=r, runs=nr, bound=2 * t + N * Q / T,
                sqrtNQ=math.sqrt(N * Q))

out = open(sys.argv[1], 'a')
rnd = random.Random(155)
t0 = time.time()
for b, reps in ((47, 3), (64, 1)):
    L, s, e, B, U = params(b)
    w = s // 2
    for _ in range(reps):
        y = rnd.randrange(B); a = rnd.randrange(b**(-(-(e + w) // 2)))
        rec = run_count(b, 0, w, y, a); rec['secs'] = round(time.time() - t0, 1)
        out.write(json.dumps(rec) + '\n'); out.flush(); print(rec, flush=True)
# real-like lists at base 64
b = 64; L, s, e, B, U = params(b)
ys = [rnd.randrange(B) for _ in range(100000)]
fy = sum(1 for y in ys if len(set(low(b, y*y % B, s) + low(b, y**3 % B, s))) == 2 * s) / len(ys)
xs = [rnd.randrange(U // b, U) for _ in range(20000)]
fx = sum(1 for x in xs if len(set(top_list(b, x))) == len(top_list(b, x))) / len(xs)
d = b**(-(-(e + s // 2) // 2))
a = rnd.randrange(d); v = rnd.randrange(b - 1)
# members of the class x = a mod d, x = v mod (b-1), consecutive from a random start
step_ = d * (b - 1)
x0 = U // b + rnd.randrange(U - U // b - 300000 * step_)
x0 -= x0 % step_
base = next(z for z in range(x0, x0 + step_) if z % d == a and z % (b - 1) == v)
masks, kept = set(), 0
NC = 100000
for i in range(NC):
    x = base + i * step_
    tl = top_list(b, x)
    if len(set(tl)) != len(tl): continue
    kept += 1
    mm = 0
    for q in tl: mm |= 1 << q
    masks.add(mm)
rec = dict(b=64, share_y_bottom_distinct=fy, share_x_tops_distinct=fx, est_Y=fy * B,
           est_X=fx * (U - U // b), B95=B**0.95, class_members_tested=NC, class_kept=kept,
           distinct_masks_in_class=len(masks), secs=round(time.time() - t0, 1))
out.write(json.dumps(rec) + '\n'); print(rec, flush=True)
