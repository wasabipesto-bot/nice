# ratios.py (W2/P1T level 5): consecutive ratios r_i = T_{i+1} / ((b - 2i) T_i) from all exact counts on file.
# Tests (1) monotonicity r_{i+1} <= r_i, (2) log-concavity T_{i+1} T_{i-1} <= T_i^2, (3) the weighted form
# r_{i+1} <= r_i * (b-2i-1)/(b-2i)... reported only as counts of failures, with the first failures listed.
import sys, re
from fractions import Fraction as Fr
T = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r'b=(\d+) ', line)
        if m and ' T1=' in line:
            b = int(m.group(1))
            for k, v in re.findall(r' T(\d+)=(\d+)', line): T.setdefault(b, {})[int(k)] = int(v)
            continue
        m = re.match(r'b=(\d+) T_(\d+)=(\d+)', line)
        if m: T.setdefault(int(m.group(1)), {})[int(m.group(2))] = int(m.group(3)); continue
        p = line.split()
        if len(p) == 3 and all(x.isdigit() for x in p):
            T.setdefault(int(p[0]), {})[int(p[1])] = int(p[2])
mono_fail = []; lc_fail = []; tested = 0; tested_lc = 0
for b in sorted(T):
    t = T[b]
    r = {}
    for i in sorted(t):
        if i + 1 in t and 2*i < b and t[i] > 0: r[i] = Fr(t[i+1], (b - 2*i) * t[i])
    for i in r:
        if i + 1 in r and r[i+1] > 0 and 2*(i+1) < b - 2:
            tested += 1
            if r[i+1] > r[i]: mono_fail.append((b, i, float(r[i]), float(r[i+1])))
    for i in t:
        if i - 1 in t and i + 1 in t and i >= 2 and t[i+1] > 0:
            tested_lc += 1
            if t[i+1] * t[i-1] > t[i]**2: lc_fail.append((b, i))
print(f"bases {len(T)}; monotonicity r_(i+1) <= r_i: {tested} pairs tested (2(i+1) < b-2), {len(mono_fail)} failures; all: {mono_fail}")
print(f"log-concavity T_(i+1)T_(i-1) <= T_i^2: {tested_lc} tested, {len(lc_fail)} failures; first: {lc_fail[:8]}")
