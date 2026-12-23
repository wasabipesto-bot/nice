# N4 by the tau-bound: class sum <= smax_q*tau + sum_PRIM (C - tau)_+  (q >= 3); which q need exact enumeration?
import json, sys, collections
sys.path.insert(0, '..')
import gen69 as G
rs=[json.loads(l) for l in open(sys.argv[1])]
cd=G.class_data()
smax={}; members={}
for (q, ent, groups) in cd:
    cnt=collections.Counter(v for v,_ in ent); smax[q]=max(cnt.values())
    members[q]=sum(len(g) for g in groups)
tot_ex=[]; 
for k,r in enumerate(rs):
    C=[e['C'] for e in r['dirs']]; th=r['th']
    cands=sorted(set(C))
    # F at candidate taus (use a geometric set of 24 thresholds)
    mx=max(C); taus=[0]+[mx>>s for s in range(0,40)]
    F={t: sum(max(0,c-t) for c in C) for t in taus}
    ex=0; nq=0
    for (q, ent, groups), Hq in zip(cd, r['H']):
        if q==2: ex+=members[q]; nq+=1; continue
        best=min(smax[q]*t+F[t] for t in taus)
        if best> Hq: ex+=members[q]; nq+=1
    tot_ex.append((ex,nq))
print('exact members per row: max', max(e for e,_ in tot_ex), 'mean', sum(e for e,_ in tot_ex)/len(tot_ex), 'max q exact', max(n for _,n in tot_ex))
print(sorted(tot_ex)[-10:])
