# Turn-3 Lemmas 1-3 at given k: (i) gap digits = floor(b*W(r)/p^m) away from windows (count mismatches against the
# real digits); (ii) pre-carry y values of the three cube strings jointly injective up to O(1); (iii) square
# strings disjoint intervals.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t1_positive_lib import make_root
from c6lib import digits
k=int(sys.argv[1]); dh=dd=4
b=1<<k; p=b-1; L=(b+3)//5; E=L-3
n=make_root(k,dh,dd)
# recover H,t: n = H b^E + R_E + t with t < b^E
bE=b**E; RE=(bE-1)//p
H,rest=divmod(n-RE,bE); t=rest
alpha=1+p*H; beta=-1+p*t
sq=digits(n*n,k); cu=digits(n**3,k)
def gap_digits(W,m,start_pos,arr,count):
    M=p**m; mism=0; ys=[]
    for r in range(count):
        w=W%M
        pred=(b*w)//M
        pos=start_pos-r
        if 0<=pos<len(arr) and arr[pos]!=pred: mism+=1
        ys.append(w//(p*p) if m==3 else None)
        W=w*b
    return mism,ys
inv=lambda x,M: pow(x,-1,M)
M3=p**3; M2=p*p
# positions: top gap of power m starts just below the top site m*E (high end) -> digit position m*E - 1 - r ; middle gaps
# below site (m-1)E etc. We just test each gap from (site - 1) downward for E-3 positions with W at that high end.
res=[]
W_sq_top=pow(alpha,2,M2); W_sq_bot=(-pow(beta,2,M2)*pow(b,-E,M2))%M2
W_cu=[pow(alpha,3,M3),(pow(alpha,3,M3)*pow(b,E,M3)+3*alpha*alpha*beta)%M3,(-pow(beta,3,M3)*pow(b,-E,M3))%M3]
# the turn-3 table indexes r from the high end of each gap; the digit at position site-1-r uses residue W*b^r with the
# fraction of the part below. Align by searching the offset that minimises mismatches.
def best_align(W,m,arr,site_guess,count):
    best=None
    for off in range(-6,7):
        mm,ys=gap_digits(W,m,site_guess+off,arr,count)
        if best is None or mm<best[0]: best=(mm,off,ys)
    return best
c=E-30
out={}
for name,W,m,arr,site in (("sq_top",W_sq_top,2,sq,2*E),("sq_bot",W_sq_bot,2,sq,E),
                          ("cu_top",W_cu[0],3,cu,3*E),("cu_mid",W_cu[1],3,cu,2*E),("cu_bot",W_cu[2],3,cu,E)):
    mm,off,ys=best_align(W,m,arr,site,c)
    out[name]=ys; print(name,"positions",c,"mismatches",mm,"offset",off)
ally=[]
for nm in ("cu_top","cu_mid","cu_bot"): ally+=out[nm]
print("cube pre-carry values",len(ally),"distinct",len(set(ally)),"repeats",len(ally)-len(set(ally)))
for nm in ("cu_top","cu_mid","cu_bot"): print(nm,"internal repeats",len(out[nm])-len(set(out[nm])))
