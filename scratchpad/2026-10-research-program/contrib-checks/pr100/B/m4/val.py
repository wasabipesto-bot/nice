import sys, random, subprocess
random.seed(7)
E={}
bases=set()
for line in open("elines_1001_1e6.txt"):
    f=line.split(); b,x,w,v=int(f[1]),int(f[2]),f[3],int(f[4])
    E[(b,x,w)]=v; bases.add(b)
# full scans: bases chosen among all b<=40000 with 5 not dividing b-1
cand=[b for b in range(1002,40001) if (b-1)%5]
full=sorted(random.sample(cand,40))+[1005,1294,1757,1865,1965]
inp=[]
for b in full:
    for x in range(1,b-1): inp.append("%d %d"%(b-1,x))
keys=random.sample(sorted(E),3000)
for (b,x,w) in keys: inp.append("%d %d"%(b-1,x))
out=subprocess.run(["./ends"],input="\n".join(inp)+"\n",capture_output=True,text=True).stdout.split("\n")
R={}
for l in out:
    f=l.split()
    if len(f)==4: R[(int(f[0])+1,int(f[1]))]=(int(f[2]),int(f[3]))
bad=0
for b in full:
    m=b-1; h=-(-m//10)
    mine={(b,x,w):v for x in range(1,b-1) for w,v in zip("JK",R[(b,x)]) if v>=h}
    theirs={k:v for k,v in E.items() if k[0]==b}
    if mine!=theirs: bad+=1; print("FULL MISMATCH",b,len(mine),len(theirs))
print("full bases",len(full),"mismatching",bad, "long ends found", sum(1 for b in full for x in range(1,b-1) for v in R[(b,x)] if v>=-(-(b-1)//10)))
bad2=0
for (b,x,w) in keys:
    v=R[(b,x)][0 if w=="J" else 1]
    if v!=E[(b,x,w)]: bad2+=1; print("VAL MISMATCH",b,x,w,v,E[(b,x,w)])
print("sampled lines",len(keys),"mismatching",bad2)
