#!/bin/sh
# check2 job B (eventeo): Computation X re-done
cd ~/research/xii10check/mine || exit 1
date -u
cc -O2 -o myfac myfac.c || exit 1
./myfac > fac.out
tail -1 fac.out
python3 -I - <<'P'
a=set(); 
for l in open('exc.out'):
    f=l.split()
    if f[0]=='X': a.add((int(f[1]),int(f[2]),int(f[3]),int(f[4]),int(f[5])))
b=set()
for l in open('fac.out'):
    f=l.split()
    if f[0]=='F': b.add((int(f[1]),int(f[2]),int(f[3]),int(f[4]),int(f[5])))
print('exc.out triples',len(a),'mine',len(b),'equal',a==b,'primes',len({x[4] for x in a}),len({x[4] for x in b}), 'max', max(x[4] for x in b))
open('myprimes.txt','w').write('\n'.join(str(p) for p in sorted({x[4] for x in b}))+'\n')
P
date -u
python3 -I mylists.py exc myprimes.txt > myexc_digits.in
python3 -I - <<'P'
def rd(fn):
    d={}
    for l in open(fn):
        f=l.split(); d[int(f[0])]=sorted(map(int,f[2:]))
    return d
a=rd('exc_digits.in'); b=rd('myexc_digits.in')
print('bases', len(a), len(b), 'digits', sum(map(len,a.values())), sum(map(len,b.values())), 'equal', a==b)
P
date -u
./probe run w < exc_digits.in > exc.w
grep -v '^W' exc.w | cmp - exc_probe.S.out && echo "S lines identical to exc_probe.S.out"
python3 -I mycheck.py wit exc.w
date -u
