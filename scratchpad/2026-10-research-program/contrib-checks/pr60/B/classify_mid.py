# referee B: classify the digits with an end >= m/50 found by ends.c (lines "MID"/"LONG") in scan_<m>.out files.
# usage: python3 -I classify_mid.py scan_*.out
import sys, re, math
from collections import Counter
for fn in sys.argv[1:]:
    m = int(re.search(r'scan_(\d+)', fn).group(1))
    if m < 5000: continue
    rows = []
    for line in open(fn):
        mm = re.match(r'(MID|LONG) x=(\d+) J=(\d+) K=(\d+)', line)
        if mm: rows.append((int(mm.group(2)), int(mm.group(3)), int(mm.group(4))))
    cls = Counter(); best = {}
    for x, J, K in rows:
        g = math.gcd(x * x, m); e = max(J, K) / m
        if x % 3 == 0 and math.gcd(x // 3, 6) == 1 and pow(x // 3, 3, m // 6) in (1, m // 6 - 1): c = 'special(3y,y^3=+-1 mod m/6)'
        else:
            c = None
            for l, rs in ((6, (2, -2)), (9, (1, -1)), (12, (1, -1))):
                for r in rs:
                    if (x - r) % (m // l) == 0: c = f'h*m/{l}{r:+d}'
            if c is None: c = f'other g={g}'
        cls[c] += 1; best[c] = max(best.get(c, 0), e)
    print(m, len(rows), {k: (v, round(best[k], 4)) for k, v in sorted(cls.items())})
