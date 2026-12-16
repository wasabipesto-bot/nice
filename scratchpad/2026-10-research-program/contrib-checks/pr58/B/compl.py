import sys, re; sys.path.insert(0,'.')
from gen import member
for i in range(4, 20):
    m = 3 << i
    for line in open('run_%d.out' % i):
        if line.startswith('LONG'):
            w = line.split(); x = int(w[2])
            print(i, line.strip(), 'row/gcd', x % 12, 'IN' if member(x, m) else 'NOT', member(x, m), 'six' if member(x, m, True) else '')
