# brute-force: digits by exact big-integer arithmetic, compare with ends.c verbose output
import sys, subprocess, os
e=int(sys.argv[1]); m=3**e; b=m+1; E=(888*m+9999)//10000
mod=b**(E+2)
def lowdigits(num,den,n):  # b-adic digits of num/den, den prime to b
    v=num*pow(den,-1,mod)%mod
    out=[]
    for _ in range(n): out.append(v%b); v//=b
    return out
def highdigits(num,den,n): # digits 1..n after point of num/den (num<den)
    v=num*b**n//den
    out=[]
    for _ in range(n): out.append(v%b); v//=b
    return out[::-1]  # index 0 = digit 1
res={}
for x in range(1,m):
    v=0;y=x
    while y%3==0: y//=3; v+=1
    if v>1: continue
    for end in (0,1):
        if end==0 and v==1: continue
        if end==0:
            sq=lowdigits(x*x,m*m,E); cu=lowdigits(-x**3,m**3,E)
            sqset=set(sq[2:E]); cubes=cu[0:E]
        else:
            sq=highdigits(x*x,m*m,E); cu=highdigits(x**3,m**3,E)
            sqset=set(sq[1:E-3])  # digits 2..E-3
            cubes=cu[2:E-4]       # digits 3..E-4
        seen=set(); np=0; ok=0
        for z in cubes:
            np+=1
            if z in sqset: ok=1;break
            if z in seen: ok=2;break
            seen.add(z)
        res[(x,end)]=(np,ok)
out=subprocess.run(['./ends',str(e)],capture_output=True,text=True,env=dict(os.environ,VERB='1')).stdout
mis=0;n=0
for line in out.splitlines():
    if line.startswith('W '):
        _,x,end,np,ok=line.split(); n+=1
        if res[(int(x),int(end))]!=(int(np),int(ok)): mis+=1; 
        if mis and mis<5 and res[(int(x),int(end))]!=(int(np),int(ok)): print('MISMATCH',x,end,np,ok,res[(int(x),int(end))])
print('e',e,'windows compared',n,'of',len(res),'mismatches',mis, 'brute fails',sum(1 for k in res if res[k][1]==0))
