#!/usr/bin/env python3
"""XII-10 KT-B: the digit list.  python3 -I ktB_gen.py [std | M1,M2,...]  ->  lines "M x" (stdout) and
"C M q0 tau x" (file ktB.classes, appended by the caller via stderr)."""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib9 as L9

def std_list():
    pts = [100000 + i * (1777000 - 100000) // 199 for i in range(200)] + [20000 + i * 80000 // 20 for i in range(20)]
    out = []
    for p in pts:
        M = p + 1
        while not L9.isprime(M): M += 1
        out.append(M)
    return sorted(set(out))

arg = sys.argv[1] if len(sys.argv) > 1 else 'std'
Ms = std_list() if arg == 'std' else [int(s) for s in arg.split(',')]
_, t1 = L9.table1(1777778 if (len(sys.argv) > 2 and sys.argv[2] == 'V') else 10 ** 6)
cls = [(q, t) for q, t, s in t1 if q % 2 == 0]
for M in Ms:
    for q, t in cls:
        for sg in (1, -1):
            for x in L9.class1_digits(M, q, sg * t):
                sys.stdout.write('%d %d\n' % (M, x))
                sys.stderr.write('C %d %d %d %d\n' % (M, q, sg * t, x))
