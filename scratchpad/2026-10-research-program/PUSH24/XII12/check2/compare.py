"""compare.py -- check2: my verifier lines vs the author's blocks.ver; totals; coverage of [101, 654,400,000)."""
import glob, os
mine = {}; myF = []
for fn in glob.glob('out/v_*.txt'):
    L = open(fn).read().splitlines()
    rc = [l for l in L if l.startswith('rc ')]
    B = [l for l in L if l.startswith('B ')]
    assert len(B) == 1 and B[0].endswith(' OK') and rc == ['rc 0 ' + fn[6:-4]], (fn, B, rc)
    f = B[0].split(); mine[int(f[1])] = (int(f[2]), int(f[4]), int(f[6]), int(f[8]), int(f[10]), int(f[12]), int(f[14]))
    myF += [l for l in L if l.startswith('F ')]
auth = {}
for l in open(os.path.expanduser('~/research/xii12/blocks.ver')):
    if l.startswith('V '):
        f = l.split(); auth[int(f[1])] = (int(f[2]), int(f[4]), int(f[6]), int(f[8]), int(f[10]))
authF = sorted(l.strip() for l in open(os.path.expanduser('~/research/xii12/blocks.ver')) if l.startswith('F '))
ks = sorted(mine); cov = 101
for k in ks:
    assert k == cov, ('gap', cov, k); cov = mine[k][0]
print('coverage [101, %d), blocks %d' % (cov, len(ks)))
diff = [k for k in ks if (mine[k][0], mine[k][1], mine[k][4], mine[k][5], mine[k][6]) != auth.get(k)]
print('blocks differing from blocks.ver:', diff)
P = sum(v[1] for v in mine.values()); D = sum(v[4] for v in mine.values()); E = sum(v[5] for v in mine.values()); Fn = sum(v[6] for v in mine.values())
print('primes', P, 'digits', D, 'ends_ok', E, 'fails', Fn, '2*digits', 2 * D, 'ends_ok+fails', E + Fn)
print('primes < 1e8 (blocks 101..1e8):', sum(mine[k][1] for k in ks if k < 10**8), '(pi(1e8) - 25 = 5761430)')
print('fail lines identical to the author\'s:', sorted(myF) == authF, len(myF), 'max M', max(int(l.split()[1]) for l in myF))
print('sumM total mod 2^64', sum(v[2] for v in mine.values()) % 2**64)
