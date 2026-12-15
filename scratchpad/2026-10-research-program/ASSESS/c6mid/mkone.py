# write a spec for one parameter set of the block family: mkone.py k m s V v u g a c out.spec ; prints the row
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from recipe import row
k, m, s, V, v, u, g, a, c = map(int, sys.argv[1:10])
r = row(k, m, s, V, v, u, g, a, c)
b = 1 << k; p = b - 1; L = (b + 3) // 5; E = s * m
t = [(L - 3, r['f'] * p * p), (E, r['A']), (0, r['C'])] + [(E - i * m, (r['B'] + (i - 1) * r['Dl']) % r['M']) for i in range(1, s)]
with open(sys.argv[10], 'w') as f:
    f.write('%d %d %d %d %d\n' % (k, L, E, m, len(t)))
    for pos, val in t:
        f.write('%d %d\n' % (pos, val))
print('row k m s f A B Delta M C:', k, m, s, r['f'], r['A'], r['B'], r['Dl'], r['M'], r['C'])
