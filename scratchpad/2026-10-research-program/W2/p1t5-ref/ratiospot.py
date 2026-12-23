# ratiospot.py (referee): spot-check of Conjecture M's evidence. Reads T_k from the first report's tk files and from the
# referee's tree5 outputs; counts consecutive-ratio pairs (r_i, r_{i+1}), 2(i+1) < b - 2, separately for i = 1 and i >= 2,
# and lists every failure r_{i+1} > r_i (exact Fractions).
import re, sys
from fractions import Fraction as Fr
T = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r'b=(\d+) ', line)
        if not m: continue
        b = int(m.group(1))
        for k, v in re.findall(r' T(\d+)=(\d+)', line.split('|')[0] if 'tk' in fn else line):
            T.setdefault(b, {})[int(k)] = int(v)
cnt = {1: 0, 2: 0}; fails = []
for b, t in sorted(T.items()):
    r = {i: Fr(t[i+1], (b - 2*i) * t[i]) for i in t if i + 1 in t and 2*i < b and t[i] > 0}
    for i in r:
        if i + 1 in r and r[i+1] > 0 and 2*(i+1) < b - 2:
            cnt[1 if i == 1 else 2] += 1
            if r[i+1] > r[i]: fails.append((b, i))
print(f"bases {len(T)}; pairs at i = 1: {cnt[1]}; pairs at i >= 2: {cnt[2]}; failures {len(fails)}: {fails}")
print("i>=2 pairs by i:", {i: sum(1 for b, t in T.items() for j in [i] if j in t and j+1 in t and j+2 in t and 2*(j+1) < b-2 and t[j] > 0 and t[j+1] > 0 and t[j+2] > 0) for i in range(2, 6)})
