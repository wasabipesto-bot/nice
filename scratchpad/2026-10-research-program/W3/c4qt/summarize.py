# Summary of rect.out (ivory, light): per-base ratios and the overall maxima; mutant checks of Theorem T'.
import re, sys
rows = []
pat = re.compile(r'b=(\d+) s=(\d+) e=(\d+) f=(\{[^}]*\}) tuples=(\d+) \| max\(both>=2\) (\d+) r=([\d.]+) (.*?) \| with \(L\) (\d+) r=([\d.]+) (.*?) \| Y nonzero (\d+) r=([\d.]+) (.*?) \| \(L\), Y nonzero (\d+) r=([\d.]+) (.*)$')
for line in open(sys.argv[1]):
    m = pat.match(line.strip())
    if not m:
        continue
    g = m.groups()
    rows.append(dict(b=int(g[0]), s=int(g[1]), e=int(g[2]), f=g[3], r2=float(g[6]), d2=g[7], rL=float(g[9]), dL=g[10],
                     prodL=int(g[8]), rNZ=float(g[12]), rLNZ=float(g[15]), dLNZ=g[16]))
print('bases parsed: %d (%d..%d)' % (len(rows), rows[0]['b'], rows[-1]['b']))
mx = max(rows, key=lambda r: r['r2'])
print('max ratio |X||Y|/b^(s+e/3), both sides >= 2: %.4f at b=%d %s' % (mx['r2'], mx['b'], mx['d2']))
mx = max(rows, key=lambda r: r['rNZ'])
print('max ratio, X nonempty, Y with a nonzero suffix: %.4f at b=%d' % (mx['rNZ'], mx['b']))
L2 = [r for r in rows if r['prodL'] > 0]
print('bases with an (L) rectangle with both sides >= 2: %d: %s' % (len(L2), [r['b'] for r in L2]))
mx = max(L2, key=lambda r: r['rL'])
print('max ratio among them: %.4f at b=%d %s' % (mx['rL'], mx['b'], mx['dL']))
print('bases where the (L) maximum EXCEEDS the overall maximum with both >= 2: %s' % [r['b'] for r in L2 if r['rL'] > r['r2'] + 1e-12])
print('bases where the (L) maximum EQUALS the overall maximum with both >= 2: %s' % [r['b'] for r in L2 if abs(r['rL'] - r['r2']) < 1e-12])
mx = max(rows, key=lambda r: r['rLNZ'])
print('max ratio of (L) rectangles with a nonzero suffix (any sizes): %.4f at b=%d %s' % (mx['rLNZ'], mx['b'], mx['dLNZ']))
print('mutant "constant 1/2": violated at %d bases (first %s)' % (sum(r['rNZ'] > 0.5 for r in rows), next((r['b'] for r in rows if r['rNZ'] > 0.5), None)))
mut = [r['b'] for r in rows if r['rNZ'] * r['b'] ** (r['e'] / 3) > 1]
print('mutant "exponent s, constant 1": violated at %d bases (first %s)' % (len(mut), mut[:5]))
print('ratio table (b: both>=2 / (L) both>=2 / nonzero-suffix / (L) nonzero-suffix), bases with a prime = 1 mod 3 and e = 1:')
for r in rows:
    if r['e'] == 1 and any(int(p) % 3 == 1 for p in re.findall(r'(\d+):', r['f'])):
        print('  b=%d s=%d %s: %.4f / %.4f / %.4f / %.4f' % (r['b'], r['s'], r['f'], r['r2'], r['rL'], r['rNZ'], r['rLNZ']))
