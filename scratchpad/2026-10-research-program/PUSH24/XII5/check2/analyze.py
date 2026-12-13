import sys, glob
from collections import defaultdict
rows = []
for fn in sys.argv[1:]:
    for line in open(fn):
        if line.startswith('L '):
            p = line.split()
            m, x, e, ln, g, d, mgp, t, e0, q, tt = int(p[1]), int(p[2]), p[3], int(p[4]), int(p[5]), int(p[6]), int(p[7]), int(p[8]), int(p[9]), int(p[10]), int(p[11])
            rows.append((m, x, e, ln, g, d, mgp, t, e0, q, tt))
print("rows", len(rows), "m range", min(r[0] for r in rows), max(r[0] for r in rows))
# author comparison
auth = set()
ms = set(r[0] for r in rows)
lo, hi = min(ms), max(ms)
for line in open('/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/enum_101_30001.out'):
    p = line.split()
    if len(p) == 5 and p[0] == 'E' and lo <= int(p[1]) - 1 <= hi and (int(p[1]) - 1) in ms_all if False else None:
        pass
mine = set((r[0] + 1, r[1], r[2], r[3]) for r in rows)
for line in open('/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/enum_101_30001.out'):
    p = line.split()
    if len(p) == 5 and p[0] == 'E':
        b = int(p[1])
        if lo <= b - 1 <= hi:
            auth.add((b, int(p[2]), p[3], int(p[4])))
# restrict to bases I actually ran (contiguous ranges assumed when list mode)
auth = set(a for a in auth if a[0] - 1 in ms or True)
print("author rows in my m-span:", len(auth), " mine:", len(mine), " only-author:", len(auth - mine), " only-mine:", len(mine - auth))
for H in (87, 56, 40, 13, 9, 4):
    bad = [r for r in rows if r[7] > H]
    print(f"r=1 form fails at |tau''|<={H}: {len(bad)} digits; largest m {max((r[0] for r in bad), default=None)}")
for cat, f in (("prime m", lambda r: r[4] == 1 and r[6] == 1), ("m/g prime, g>1", lambda r: r[4] > 1 and r[6] == 1), ("m/g composite", lambda r: r[6] == 0)):
    sub = [r for r in rows if f(r)]
    print(cat, ": long digits", len(sub), " largest m", max((r[0] for r in sub), default=None))
    for H in (87, 13):
        bad = [r for r in sub if r[7] > H]
        print("   fails r=1 at", H, ":", len(bad), " largest m", max((r[0] for r in bad), default=None), bad[-3:])
# max needed |tau''| by m window
win = defaultdict(int)
for r in rows:
    w = 1000 * (r[0] // 1000)
    win[w] = max(win[w], r[7])
print("max min|tau''| per 1000-window:", dict(sorted(win.items())))
cls = defaultdict(int)
for r in rows:
    if r[0] >= 3000:
        cls[(r[4], r[9], r[10])] += 1
print("classes m>=3000 (g,q,tau''):", sorted(cls.items(), key=lambda kv: -kv[1])[:20])
print("max end/m:", max((r[3] / r[0], r[0], r[1], r[2]) for r in rows), " max end/m for m>=3000:", max(((r[3] / r[0], r[0], r[1], r[2]) for r in rows if r[0] >= 3000), default=None))
