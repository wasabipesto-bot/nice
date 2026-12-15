import sys
sys.path.insert(0, '.')
from wtest import ends_def
bad = n = 0
for m in (int(a) for a in sys.argv[1:]):
    for line in open(f'val_{m}.txt'):
        if line.startswith("m="): continue
        x, J, K = map(int, line.split())
        if m > 400 and x % 7: continue
        n += 1
        J2, K2 = ends_def(x, m)[:2]
        if (J, K) != (J2, K2): bad += 1; print('MISMATCH', m, x, J, K, J2, K2)
print('validated', n, 'digits, mismatches', bad)
