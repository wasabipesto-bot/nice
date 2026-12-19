import sys
sys.argv=["x","1","1","x"]
src=open("gen.py").read().split("if __name__")[0]
exec(src)
for name,T in (("out",targets_outside()),("in",targets_inside())):
    found=set()
    for l in open("g_%s.txt"%name):
        f=l.split(); found.add((int(f[2]),int(f[3]),int(f[4]),abs(int(f[5]))))
    tq=set((g,d,Q,t) for g,d,Q,t,_ in T)
    miss=sorted(tq-found)
    print(name,"targets",len(tq),"with digits",len(tq&found),"without",len(miss))
    print("  without:",miss)
