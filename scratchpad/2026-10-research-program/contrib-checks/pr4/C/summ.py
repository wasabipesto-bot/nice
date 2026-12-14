#!/usr/bin/env python3
"""Referee C, PR4: summarise the outputs of modes.c.   usage: summ.py out_dir [out_dir ...]"""
import sys, os, re, glob

num = r'[-+0-9.eE]+'


def kv(line):
    d = {}
    for mt in re.finditer(r'([A-Za-z0-9_|/*^<>=.()\-]+?)=(' + num + r')', line):
        d[mt.group(1)] = mt.group(2)
    return d


def main():
    for od in sys.argv[1:]:
        tot = dict(words=0, quad=0, lin=0, modes=0, shiftchk=0, shiftviol=0, driftchk=0, driftviol=0,
                   prem=0, single_viol=0, three=0, three_viol=0, force=0, force_bad=0, bang=0)
        mx = dict(shift=0.0, drift=0.0, single=0.0, three=0.0, all3=0.0, all3_02=0.0, all3_005=0.0,
                  wl_distinct=0.0, wl_all=0.0, pars=0.0, dft=0.0, resid=0.0, multi=0)
        print(f"== {od}")
        rows = []
        for path in sorted(glob.glob(os.path.join(od, '*.out'))):
            name = os.path.basename(path)[:-4]
            tot['words'] += 1
            word = None
            cur = None
            for line in open(path):
                if line.startswith('WORD'):
                    word = line.strip()
                elif line.startswith('LIN'):
                    d = kv(line)
                    tot['lin'] += 1
                    r = float(d['W/L0^2'])
                    mx['wl_all'] = max(mx['wl_all'], r)
                    if d['distinct'] == '1':
                        mx['wl_distinct'] = max(mx['wl_distinct'], r)
                elif line.startswith('QUAD'):
                    d = kv(line)
                    tot['quad'] += 1
                    cur = dict(name=name, lo=d['lo'], N=int(d['N']), g=int(d['g']), q=int(d['q']), tau=int(d['tau']),
                               K=int(d['K']), W=float(d['W']), maxnz=float(d['maxnz']), gamma=float(d['gamma']),
                               modes=[])
                    rows.append(cur)
                elif line.startswith('  ALL3'):
                    mt = re.search(r'multi=(\d+) max_z2C/4K=(' + num + r') \(h=(\d+) \|C\|=(' + num + r')\) max\|C>=.02=(' + num + r') max\|C>=.005=(' + num + ')', line)
                    mx['multi'] = max(mx['multi'], int(mt.group(1)))
                    cur['all3'] = float(mt.group(2)); cur['all3_h'] = int(mt.group(3)); cur['all3_C'] = float(mt.group(4))
                    mx['all3'] = max(mx['all3'], float(mt.group(2)))
                    mx['all3_02'] = max(mx['all3_02'], float(mt.group(5)))
                    mx['all3_005'] = max(mx['all3_005'], float(mt.group(6)))
                elif line.startswith('  MODE'):
                    tot['modes'] += 1
                    d = kv(line)
                    mt = re.search(r'h=(\d+) \|C\|=(' + num + r') resid=(' + num + r') j\*=(-?\d+) share=(' + num + r') second=(' + num + r') rest/\|C\|=(' + num + r') r=(\d+) p=(-?\d+) d=(\d+) e0=(-?\d+) \|c\|=(' + num + r') 2\|c\|r/\|e0\|=(' + num + r') prem=(\d) nowrap=(\d) z=(' + num + r') z2C/4K=(' + num + ')', line)
                    g = mt.groups()
                    md = dict(h=int(g[0]), C=float(g[1]), resid=float(g[2]), j=int(g[3]), share=float(g[4]), second=float(g[5]),
                              rest=float(g[6]), r=int(g[7]), p=int(g[8]), d=int(g[9]), e0=int(g[10]), c=float(g[11]),
                              single=float(g[12]), prem=int(g[13]), nowrap=int(g[14]), z=float(g[15]), st3=float(g[16]))
                    cur['modes'].append(md)
                    mx['resid'] = max(mx['resid'], md['resid'])
                elif line.startswith('  SUM'):
                    mt = re.search(r'dftmaxerr=(' + num + r') shift: checked=(\d+) viol=(\d+) maxratio=(' + num + r') \| drift: checked=(\d+) viol=(\d+) maxratio=(' + num + r') \| single-bin premise holds for (\d+) modes, viol=(\d+) maxratio=(' + num + r') \| \(3\) with premises: (\d+) modes, viol=(\d+) max=(' + num + ')', line)
                    g = mt.groups()
                    mx['dft'] = max(mx['dft'], float(g[0]))
                    tot['shiftchk'] += int(g[1]); tot['shiftviol'] += int(g[2]); mx['shift'] = max(mx['shift'], float(g[3]))
                    tot['driftchk'] += int(g[4]); tot['driftviol'] += int(g[5]); mx['drift'] = max(mx['drift'], float(g[6]))
                    tot['prem'] += int(g[7]); tot['single_viol'] += int(g[8]); mx['single'] = max(mx['single'], float(g[9]))
                    tot['three'] += int(g[10]); tot['three_viol'] += int(g[11]); mx['three'] = max(mx['three'], float(g[12]))
                elif line.startswith('  FORCE'):
                    tot['force'] += 1
                    if 'VIOLATED' in line:
                        tot['force_bad'] += 1
                    mt = re.search(r'parseval_err=(' + num + ')', line)
                    mx['pars'] = max(mx['pars'], float(mt.group(1)))
                    mt = re.search(r'beta\*gamma=(' + num + r').*bg/W=(' + num + ')', line)
                    cur['bgW'] = float(mt.group(2))
                if '!!' in line:
                    tot['bang'] += 1
        print("totals:", tot)
        print("maxima:", {k: (round(v, 6) if isinstance(v, float) else v) for k, v in mx.items()})
        # structure table: for each quadratic block the modes that stand above the noise floor
        print("blocks: name lo N g (q,tau) K | W maxnz noise(median |C| of listed modes) | modes above 2.5x noise: h r p j* share z z^2|C|/4K |C|/(2|c|r/|e0|)")
        for b in rows:
            cs = sorted(m['C'] for m in b['modes'])
            if not cs:
                continue
            noise = cs[len(cs) // 4]  # lower quartile of the top modes: a proxy for the floor
            big = [m for m in b['modes'] if m['C'] >= 2.5 * noise]
            s = "; ".join(f"h={m['h']} r={m['r']} p={m['p']} j*={m['j']} sh={m['share']:.2f} z={m['z']:.3f} |C|={m['C']:.4f} st3={m['st3']:.5f} sb={m['C']/m['single']:.3f}" for m in big[:8])
            print(f"  {b['name']} lo={b['lo']} N={b['N']} g={b['g']} ({b['q']},{b['tau']}) K={b['K']} | W={b['W']:.1f} maxnz={b['maxnz']:.4f} floor~{noise:.4f} bg/W={b.get('bgW', 0):.5f} | {s if s else '-'}")
        # heights of the dominant bins among modes above the floor
        rs = {}
        for b in rows:
            cs = sorted(m['C'] for m in b['modes'])
            if not cs:
                continue
            noise = cs[len(cs) // 4]
            for m in b['modes']:
                if m['C'] >= 2.5 * noise:
                    rs.setdefault((m['r'], abs(m['j'])), 0)
                    rs[(m['r'], abs(m['j']))] += 1
        print("standing modes by (r, |j*|):", dict(sorted(rs.items())))


if __name__ == '__main__':
    main()
