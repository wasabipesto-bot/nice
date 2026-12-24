# Analysis of tlpe output: eta_{j,n} = sum gl / sum gu - 1 (per kind and both kinds together), and the q-adic
# remainder rho_{j,n} = T_{j+n} / (b^n * sum_v gl) - 1 (the part of the n-level quotient not explained by Gamma).
import sys
for fn in sys.argv[1:]:
    T={};L={}
    for line in open(fn):
        p=line.split()
        if p[0]=='#': b=int(p[2].split('=')[1])
        elif p[0]=='T': T[int(p[1])]=int(p[2])+int(p[3])
        elif p[0]=='L': L[(int(p[1]),int(p[2]),p[3])]=(int(p[4]),float(p[5]),float(p[6]))
    print("== b=%d"%b)
    for (j,n,kind) in sorted(L):
        if kind!='unit': continue
        cu,glu,guu=L[(j,n,'unit')]; ce,gle,gue=L[(j,n,'even')]
        eta_u=glu/guu-1 if guu else 0; eta_e=gle/gue-1 if gue else 0
        eta=(glu+gle)/(guu+gue)-1
        rho=T[j+n]/(b**n*(glu+gle))-1 if (j+n) in T else float('nan')
        print("j=%2d n=%d  eta unit %+.5f even %+.5f all %+.5f | q-adic remainder rho %+.5f"%(j,n,eta_u,eta_e,eta,rho))
