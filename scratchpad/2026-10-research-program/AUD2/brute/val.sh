#!/bin/bash
# val.sh <name> <offset> <len>: brute.c against bf.py (Python integers, definitions only) on the window
# [lo + offset, lo + offset + len) of interval <name>: the same A and low-digit counts and the same four sets.
set -e
cd "$(dirname "$0")"
read -r name b lo hi < <(grep "^$1 " intervals.txt)
wlo=$(python3 -c "print($lo+$2)"); whi=$(python3 -c "print($lo+$2+$3)")
p=val/$name.$2
nice -n 19 ./brute $b $wlo $whi 10 12 10 10 $p.cfix > /dev/null
python3 -c "
import sys
w=$b**4; t=open('runs/$name.tab').read().split('\n'); off=($wlo//w)-($lo//w)
open('$p.tab','w').write('\n'.join(t[off:]))"
nice -n 19 ./brute $b $wlo $whi 10 12 0 0 $p.cexa $p.tab > /dev/null
nice -n 19 python3 bf.py window $b $wlo $whi runs/$name.tab $p $lo > $p.py.log
python3 - <<PY
def ld(f):
    r={}
    for l in open(f):
        if l[0]!='#': n,x=l.split(); r[int(n)]=x=='1'
    tr=[l for l in open(f) if l[0]=='#'][0].split()
    return r,tr
fx,tf=ld('$p.cfix'); ex,te=ld('$p.cexa')
py={k:set(int(x) for x in open('$p.'+k)) for k in ('B10','B12','Bs','Ps')}
c={'B10':set(fx),'B12':{n for n,v in fx.items() if v},'Bs':set(ex),'Ps':{n for n,v in ex.items() if v}}
pl=open('$p.py.log').read().split()
ok = all(c[k]==py[k] for k in c) and tf[2]==pl[1] and tf[4]==pl[3]
print('$name window +$2 len $3:', 'C', tf[1:5], {k:len(v) for k,v in c.items()}, '| py', pl, '| AGREE' if ok else '| DISAGREE')
PY
