"""a4: closure of the 'rest' bases by T0 (old) and the turn-1 tests T1 (neighbour), T2 (diamond), T3 (both), any."""
import sys, collections
for fn in sys.argv[1:]:
    rest = [l.split() for l in open(fn) if l.startswith('C ') and l.split()[2] in ('R>2/3', 'R13-23', 'R<1/3')]
    n = len(rest); g = lambda r, k: [t for t in r if t.startswith(k + '=')][0].endswith('1')
    old = [r for r in rest if g(r, 'T0')]; fail = [r for r in rest if not g(r, 'T0')]
    print(f"== {fn}: rest {n}, old closed {len(old)} ({100*len(old)/n:.1f} %), old failing {len(fail)}")
    for k in ('T1', 'T2', 'T3', 'any'):
        c = sum(1 for r in fail if g(r, k)); print(f"   {k}: closes {c} of the {len(fail)} failing ({100*c/len(fail):.2f} %); rest closed {100*(len(old)+c)/n:.1f} %")
    lost = sum(1 for r in old if not g(r, 'any')); print('   old-closed lost by new (must be 0):', lost)
    byc = collections.Counter(r[2] for r in fail if g(r, 'any')); print('   newly closed by class of m:', dict(byc))
