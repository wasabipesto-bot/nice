"""Tabulate X6b slice lines: python3 -I table.py out_main.txt [...]"""
import re
import sys
import statistics as st

rows = []
for f in sys.argv[1:]:
    for l in open(f):
        if not l.startswith('SLICE'):
            continue
        d = {k: v for k, v in re.findall(r'(\w+)=([\d.]+)', l.split('|')[0])}
        v = {}
        for m in re.finditer(r'\| (\S+(?:\(\d+(?:, \d+)?\))?): plain=(\d+) kept=(\d+) piece=(\d+)', l):
            v[m.group(1)] = tuple(int(m.group(i)) for i in (2, 3, 4))
        d['v'] = v
        d['ok'] = 'match_counts=true' in l
        rows.append(d)

names = list(rows[0]['v'])
print(f"slices: {len(rows)}, all match the code's counts: {all(r['ok'] for r in rows)}")
print()
print("| pip | tops | flat | (i) kept today | Key+dead | (ii) Dig1 | best: KHD(4,1) | KHD(5,1) piece | (i)/(ii) | (i)/KHD41 | (i)/KHD51p | deadfrac n | dead digits/top | bnd/top | trans/top |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|")
for r in rows:
    v = r['v']
    k0 = v['Key'][0]
    tops = int(r['tops'])
    print(f"| {r['pip']} | {tops} | {int(r['flat'])/1e6:.1f}M | {k0/1e6:.2f}M | {v['Key'][1]/1e6:.2f}M | {v['Dig(1)'][1]/1e6:.2f}M | "
          f"{v['KHD(4, 1)'][1]/1e6:.2f}M | {v['KHD(5, 1)'][2]/1e6:.2f}M | {k0/v['Dig(1)'][1]:.3f} | {k0/v['KHD(4, 1)'][1]:.3f} | "
          f"{k0/v['KHD(5, 1)'][2]:.3f} | {float(r['deadfrac_n']):.4f} | {float(r['dead3_per_top']):.2f} | {int(r['bnd'])/tops:.2f} | {int(r['trans'])/tops:.2f} |")
print()
print("Totals over all slices, ratio = (i) Key plain kept / variant (min–max over slices):")
print()
print("| order | plain kept (common skip only) | ratio | kept, digit-res excision | ratio (min–max) | kept, piece-res excision | ratio (min–max) |")
print("|---|---|---|---|---|---|---|")
T0 = sum(r['v']['Key'][0] for r in rows)
for n in names:
    tp = sum(r['v'][n][0] for r in rows)
    tk = sum(r['v'][n][1] for r in rows)
    tq = sum(r['v'][n][2] for r in rows)
    rk = [r['v']['Key'][0] / r['v'][n][1] for r in rows]
    rq = [r['v']['Key'][0] / r['v'][n][2] for r in rows]
    print(f"| {n} | {tp/1e9:.4f}G | {T0/tp:.3f} | {tk/1e9:.4f}G | {T0/tk:.3f} ({min(rk):.3f}–{max(rk):.3f}) | {tq/1e9:.4f}G | {T0/tq:.3f} ({min(rq):.3f}–{max(rq):.3f}) |")
tops = sum(int(r['tops']) for r in rows)
print()
print(f"tops {tops}; kept today per top {T0/tops:.1f}; boundaries per top {sum(int(r['bnd']) for r in rows)/tops:.2f}; "
      f"dead/live transitions per top {sum(int(r['trans']) for r in rows)/tops:.2f}; pieces per top {sum(int(r['pieces']) for r in rows)/tops:.2f}")
print(f"flat {sum(int(r['flat']) for r in rows)/1e9:.3f}G; today's kept/flat {T0/sum(int(r['flat']) for r in rows):.4f}")
