# Summary of rectw outputs: per (s, e, mode) the ratio best/b^(s+e/3) against b, and the witnesses' shape.
import re, sys
pat = re.compile(r'b=(\d+) s=(\d+) e=(\d+) mode=(\S+) U=\d+ B=\d+ nodes=\d+ \| best (\d+) = (\d+) x (\d+) ratio ([\d.]+) \| best with a non-\((C|C\*)\) pair (\d+) = (\d+) x (\d+) ratio ([\d.]+)')
rows = []
lines = []
for f in sys.argv[1:]:
    lines += open(f).read().split('\n')
cur = None
for i, ln in enumerate(lines):
    m = pat.match(ln)
    if m:
        g = m.groups()
        cur = dict(b=int(g[0]), s=int(g[1]), e=int(g[2]), mode=g[3], best=int(g[4]), nx=int(g[5]), ny=int(g[6]),
                   r=float(g[7]), crit=g[8], bc=int(g[9]), rc=float(g[12]), F=lines[i + 1].split(':', 1)[1].split(),
                   X=lines[i + 2].split(':', 1)[1].split(), Y=lines[i + 3].split(':', 1)[1].split())
        rows.append(cur)
keys = sorted(set((r['s'], r['e'], r['mode'], r['crit']) for r in rows))
for k in keys:
    R = sorted([r for r in rows if (r['s'], r['e'], r['mode'], r['crit']) == k], key=lambda r: r['b'])
    m = max(R, key=lambda r: r['r'])
    mc = max(R, key=lambda r: r['rc'])
    print('s=%d e=%d %s [%s]: %d bases %d..%d; max ratio %.4f at b=%d (%d x %d); max ratio with a non-%s pair %.4f at b=%d'
          % (k[0], k[1], k[2], k[3], len(R), R[0]['b'], R[-1]['b'], m['r'], m['b'], m['nx'], m['ny'], k[3], mc['rc'], mc['b']))
    # growth: max ratio over b-windows
    step = max(1, len(R) // 8)
    print('   windows:', ' '.join('[%d-%d]:%.3f' % (R[i]['b'], R[min(i + step, len(R)) - 1]['b'], max(r['r'] for r in R[i:i + step])) for i in range(0, len(R), step)))
if len(sys.argv) > 1 and '-v' in sys.argv[0]:
    pass
