# profile.py [C]: the table of §1 of P1T-HIGH-LEVELS.md from tkfull outputs (whole trees or per-root pieces, summed)
# and from earlier "T1=.. T7=.." lines. Columns fixed in advance: q, i, i/q, T_i, rho_i, margin mu_i = b(1 - rho_i),
# fraction of nodes failing the per-node bound, failing excess / total slack.
import sys, re
from fractions import Fraction as Fr
from collections import defaultdict
data = defaultdict(lambda: defaultdict(lambda: defaultdict(int)))   # b -> i -> field -> value
seen_full = set()
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r'b=(\d+) q=(\d+) Kmax=(\d+) r0star=(-?\d+)', line)
        if m: b = int(m.group(1)); seen_full.add(b); continue
        m = re.match(r'i=(\d+) T_i=(\d+) T_i\+1=(\d+)', line)
        if m:
            i = int(m.group(1)); d = data[b][i]
            d['T'] += int(m.group(2)); d['C'] += int(m.group(3))
            for k in ('nfail', 'excess_of_failing', 'fail_at_r0star'):
                mm = re.search(k + r'=(\d+)', line)
                if mm: d[k] += int(mm.group(1))
            continue
        m = re.match(r'b=(\d+) q=(\d+) (?:mode=\S+ K=\d+ )?T1=', line)
        if m:
            bb = int(m.group(1))
            if bb in seen_full: continue
            T = {int(k): int(v) for k, v in re.findall(r' T(\d+)=(\d+)', line)}
            for i in T:
                if i + 1 in T and bb not in seen_full:
                    data[bb][i]['T'] = T[i]; data[bb][i]['C'] = T[i + 1]; data[bb][i]['partial'] = 1
print("| q | i | i/q | T_i | rho_i | mu_i = b(1-rho_i) | 2i+1 | failing nodes / T_i | failing excess / slack | failing at r0* / failing |")
print("|---|---|---|---|---|---|---|---|---|---|")
for b in sorted(data):
    q = b // 2
    for i in sorted(data[b]):
        d = data[b][i]
        if 2 * i >= b or d['T'] == 0: continue
        rho = Fr(d['C'], (b - 2 * i) * d['T'])
        mu = b * (1 - rho)
        slack = (b - 2 * i) * d['T'] - d['C']
        if d.get('partial'):
            fl = ex = fs = '–'
        else:
            fl = f"{d['nfail'] / d['T']:.2e}"
            ex = f"{d['excess_of_failing'] / slack:.2e}" if slack else '–'
            fs = f"{d['fail_at_r0star']}/{d['nfail']}"
        print(f"| {q} | {i} | {i/q:.2f} | {d['T']} | {float(rho):.4f} | {float(mu):.3f} | {2*i+1} | {fl} | {ex} | {fs} |")
