import sys, collections
sys.path.insert(0,'.')
from digits import factor
def excepted(m,row):
    f=factor(m); odd={p:e for p,e in f.items() if p!=2}; v2=f.get(2,0)
    def isP(n): return len(factor(n))==1 and list(factor(n).values())[0]==1 if n>1 else False
    if row=='3,1,9': return (m%3==0 and isP(m//3)) or (sorted(odd.items())==[(3,1)])
    if row in ('4,1,8','4,2,16'): return (m%4==0 and isP(m//4)) or (m%8==0 and isP(m//8)) or not odd or sorted(odd.items())==[(3,1)]
    if row=='4,1,16': return m%4==0 and isP(m//4)
    if row=='7,1,49': return sorted(odd.items())==[(7,1)]
    return False

# input: out_* lines: tag k0 len maxrun startk trunc second ; tag = m|shape|g,Q,T|x
best = {}  # (m,shape,row) -> (ratio, maxrun, x, startk, nstretch, positions)
cnt = collections.Counter(); pos = collections.Counter(); starts = collections.Counter()
viol = []
for fn in sys.argv[1:]:
    for line in open(fn):
        t = line.split()
        if len(t) < 7: continue
        m, shape, row, x = t[0].split('|'); m = int(m)
        k0, ln, mr, sk = int(t[1]), int(t[2]), int(t[3]), int(t[4])
        Wn = -(-49 * m // 500)
        key = (m, shape, row)
        cnt[key] += 1; pos[key] += ln; starts[key] += max(0, ln - Wn + 1)
        if mr >= Wn: viol.append((m, shape, row, x, k0, ln, mr, sk, mr / m))
        if key not in best or mr > best[key][1]:
            best[key] = (mr / m, mr, x, sk)
print(f"{'m':>10} {'shape':24} {'row':10} {'stretches':>9} {'positions':>11} {'starts tested':>13}  max run/m   x  start")
for key in sorted(best, key=lambda k: (k[1].startswith('CTRL') is False, k[0])):
    r, mr, x, sk = best[key]
    flag = ('  EXC' if excepted(key[0],key[2]) else '') + ('  >= bar' if mr >= -(-49 * key[0] // 500) else '')
    print(f"{key[0]:>10} {key[1]:24} {key[2]:10} {cnt[key]:>9} {pos[key]:>11} {starts[key]:>13}  {r:.5f} {x} {sk}{flag}")
print("windows at/above bar:", len(viol))
nonctrl = [v for v in viol if not excepted(v[0],v[2])]
print("of which outside CTRL (excepted) shapes:", len(nonctrl))
for v in nonctrl[:50]: print("  VIOL", v)
