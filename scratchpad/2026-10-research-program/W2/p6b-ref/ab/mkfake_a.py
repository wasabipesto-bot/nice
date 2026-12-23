# Build Part A certificate lines in the stated format for a few classes (referee's own members), to exercise
# verify_a.py before the author's full run exists; also a tampered copy. usage: python3 -I mkfake_a.py OUT TAMPERED
import sys as _s, os as _o; _s.path.insert(0, _o.path.dirname(_o.path.abspath(__file__)))
import sys, random
from common import interval, hist, index5
rng = random.Random(99)
cls = [(822, 820, "9:60,12:60,15:80,18:102,21:72,24:60"), (825, 411, "9:72,12:72,15:72,18:72,21:72,24:72")]
lines = []
for b, r, alt in cls:
    m = b - 1; K, lo, hi = interval(b); bK = b ** K
    A0 = -(-lo // bK); A1 = hi // bK - 1
    mem, hs, imgs = [], [], []
    while True:
        A = rng.randint(A0, A1); Y = rng.randrange(b ** 20); Y -= (Y - (r - A)) % m
        n = A * bK + Y
        if not (lo <= n < hi): continue
        _, h = hist(n, b); mem.append((A, Y)); hs.append(h)
        if len(hs) > 1:
            v = {d: h.get(d, 0) - hs[0].get(d, 0) for d in set(h) | set(hs[0])}
            sd = sum(d * x for d, x in v.items())
            imgs.append([v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1),
                         sum(x for d, x in v.items() if d % 3 == 2), sd // m])
            if len(imgs) >= 5 and index5(imgs) == 3: break
    lines.append(f"CERT {b} {r} {K} tau=checked,alt={alt} | " + " ".join(f"{A}:{Y}" for A, Y in mem))
open(sys.argv[1], "w").write("\n".join(lines) + "\n")
t = lines[:]
t[0] = t[0].replace("9:60,", "")                # drop one recorded alternative: t = 9 must fail with the default H
t[1] = t[1].replace("tau=checked", "tau=proved")  # claims the proof below K = 264
open(sys.argv[2], "w").write("\n".join(t) + "\n")
print("written", len(lines))
