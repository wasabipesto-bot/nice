# §2.1 (odd end multiplier Q): for every admissible S, one of the two pairs must give a repeated cube digit. Own code.
import sys, math
sys.argv=[sys.argv[0]]+['--none']
exec(open('large.py').read().split("if sys.argv[1]=='--validate':")[0])
for P in (2000003, 2000081):
    m=8*P; b=m+1; L=-(-b//5); u=L//2; v=L-u
    done=0
    for Q in (1,3,5,7,9):
        for t in (1,-1,3,-3,5,-5,7,-7,9,-9,11,-11,13,-13,15,-15,17,-17):
            r=(t*pow(Q,-1,m))%m
            if r%2==0: continue
            yP=pow(r%P,(2*P-1)//3,P)
            y8=[z for z in range(8) if pow(z,3,8)==r%8][0]
            y=(yP*8*pow(8,-1,P)+y8*P*pow(P,-1,8))%m
            if not (0<y<4*P): continue
            Y=y**3; assert (Q*Y-t)%m==0; h=(Q*Y-t)//m
            if math.gcd(h,Q)!=1: continue
            for end in ('low','high'):
                a,c=(2*y,2) if end=='high' else (2,2*y)
                D=Digits(P,a,c,u,v); W0 = v if end=='low' else u
                lo,hi=(-W0,-1) if end=='low' else (2,W0-5)
                S0=(1-2*h*pow(t,-1,P))%P
                ns=bad=0
                Smin=2*lo+200; Smax=2*hi-200
                S=Smin+((S0-Smin)%P)
                while S<=Smax:
                    e=1 if S%2 else 2; e2=e+16
                    kp,km=(S+Q*e)//2,(S-Q*e)//2; kp2,km2=(S+Q*e2)//2,(S-Q*e2)//2
                    c1=D.cb(end,kp)==D.cb(end,km); c2=D.cb(end,kp2)==D.cb(end,km2)
                    ns+=1; bad+= (not c1 and not c2)
                    S+=P
                print(f"P={P} Q={Q} t={t:+d} y={y} end={end} admissible S={ns} S with neither pair colliding={bad}")
                done+=1
        if done>=24: break
