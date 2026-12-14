# compare check2 outputs with the author's rd/ S lines; aggregate maxima per category
import json, sys, re
auth = json.load(open('author_rd.json'))
tot = dict(bases=0, match=0, mismatch=[], long=[], incomplete=[])
mx = {}
for f in sys.argv[1:]:
    lines = open(f).read().split('\n')
    if 'CK-END' not in lines: tot['incomplete'].append(f)
    for ln in lines:
        if ln.startswith('LONG'): tot['long'].append(ln)
        if not ln.startswith('B '): continue
        kv = dict(re.findall(r'(\w+)=(\S+)', ln.split(' RES:')[0]))
        b = kv['b']; tot['bases'] += 1
        m = int(b) - 1
        if b in auth:
            n, chk = auth[b]
            if n == int(kv['nres']) and chk == kv['chk']: tot['match'] += 1
            else: tot['mismatch'].append((b, n, chk, kv['nres'], kv['chk']))
        for cat, body in re.findall(r' (RES|ODD|NEAR|RAND|JM):(\S+)', ln):
            n = int(re.search(r'n=(\d+)', body).group(1))
            J = int(re.search(r',J=(\d+)', body).group(1)); K = int(re.search(r',K=(\d+)', body).group(1))
            c = mx.setdefault(cat, [0, 0.0, '', 0])
            c[3] += n
            for e, s in ((J, 'J'), (K, 'K')):
                if e / m > c[1]: c[1] = e / m; c[2] = '%s b=%s %s=%d' % (cat, b, s, e)
            if cat == 'JM': c[0] = max(c[0], J, K)
print('bases', tot['bases'], 'in author run', tot['match'] + len(tot['mismatch']), 'match', tot['match'], 'mismatch', tot['mismatch'][:5])
print('incomplete files', tot['incomplete'], 'LONG lines', len(tot['long']), tot['long'][:10])
for cat, (jm, r, w, n) in mx.items(): print(cat, 'digits', n, 'largest end/m %.5f' % r, w, ('largest jM end %d' % jm) if cat == 'JM' else '')
