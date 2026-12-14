"""merge.py -- XII-12: merge the witness-run blocks and certify completeness (run on eventeo in ~/research/xii12).
Checks: the 66 expected blocks [101, 1e7), [k 1e7, (k+1) 1e7) (k = 1..64), [6.5e8, 6.544e8) are all present, their
wver lines end in OK, the generator and verifier counts agree, the prime count of every block equals an independent
bytearray sieve (third implementation), and every failing digit-end has M < 5,077.  Writes blocks.ver (all verifier
lines) and prints the totals."""
import glob, os, re, sys
HI = 654_400_000
exp = [(101, 10_000_000)] + [(k * 10**7, (k + 1) * 10**7) for k in range(1, 65)] + [(650_000_000, HI)]
# independent sieve
lim = HI
sv = bytearray([1]) * lim; sv[0] = sv[1] = 0
p = 2
while p * p < lim:
    if sv[p]: sv[p * p::p] = bytes(len(range(p * p, lim, p)))
    p += 1
ok = True; tot = dict(primes=0, digits=0, ends=0, fails=0); fails = []; lines = []
for lo, hi in exp:
    fn = f'out/w_{lo}.ver'
    if not os.path.exists(fn): print('MISSING', lo, hi); ok = False; continue
    txt = open(fn).read().splitlines()
    v = [l for l in txt if l.startswith('V ')]
    if len(v) != 1 or not v[0].endswith(' OK'): print('NOT OK', lo, v); ok = False; continue
    f = v[0].split()
    if (int(f[1]), int(f[2])) != (lo, hi): print('RANGE', lo, f[1:3]); ok = False
    np_, nd, ne, nf = int(f[4]), int(f[6]), int(f[8]), int(f[10])
    ns = sv[max(lo, 5):hi].count(1)
    if ns != np_: print('PRIME COUNT', lo, hi, ns, np_); ok = False
    gm = re.search(r'primes (\d+) .* digits (\d+) fails (\d+)', open(f'out/w_{lo}.sum').read())
    if not gm or (int(gm[1]), int(gm[2]), int(gm[3])) != (np_, nd, nf):
        print('GEN/VER COUNTS', lo); ok = False
    tot['primes'] += np_; tot['digits'] += nd; tot['ends'] += ne; tot['fails'] += nf
    fails += [l for l in txt if l.startswith('F ')]
    lines += txt
open('blocks.ver', 'w').write('\n'.join(lines) + '\n')
fM = sorted(int(l.split()[1]) for l in fails)
print('totals', tot, 'expected ends', 2 * tot['digits'], 'ends_ok + fails =', tot['ends'] + tot['fails'])
if tot['ends'] + tot['fails'] != 2 * tot['digits']: ok = False
print('fails:', len(fails), 'largest failing M:', fM[-1] if fM else None)
if fM and fM[-1] >= 5077: ok = False
print('primes >= 5077 covered:', sv[5077:HI].count(1))
print('MERGE', 'OK' if ok else 'FAILED')
