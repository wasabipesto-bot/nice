import sys, random, runpy
sys.argv=['x']
# reuse test_model from tests.py by exec of its definitions only (own file)
src=open('tests.py').read().split('tot=[0,0,0]; nw=0')[0]
g={}; exec(src,g)
test_model=g['test_model']; random.seed(7)
tot=[0,0,0]; nw=0
for b in [97,128,211,307]:
    m=b-1; L=-(-b//5)
    for trial in range(12):
        k=random.randint(1,3)
        cuts=sorted(random.sample(range(1,L),k-1))
        bounds=[0]+cuts+[L]
        vals=[random.randrange(1,m) for _ in range(len(bounds)-1)]
        word=[]
        for (x,y),v in zip(zip(bounds,bounds[1:]),vals): word+=[v]*(y-x)
        u=random.randint(0,3)
        for q in random.sample(range(L),u): word[q]=random.randrange(b)
        if word[0]==0: word[0]=1
        runs=[]; s=0
        for i in range(1,L+1):
            if i==L or word[i]!=word[s]: runs.append((s,i)); s=i
        runs.sort(key=lambda r:r[0]-r[1]); sel=sorted(runs[:k])
        st=test_model(b,word,sel); tot=[x+y for x,y in zip(tot,st)]; nw+=1
print("T1b digit model, b in {97,128,211,307}: words",nw,"nonzero-phase matched",tot[0],"zero-phase in {0,m}",tot[1])
