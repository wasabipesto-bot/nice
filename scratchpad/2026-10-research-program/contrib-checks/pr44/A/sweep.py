# Direct-sweep case of §5 (s' = 1 mod P, y = 2P+eps): same end for squares and cubes; own exact digits.
import sys, math
sys.argv=[sys.argv[0]]+['--none']
exec(open('large.py').read().split("if sys.argv[1]=='--validate':")[0])
for P in (2000003, 2000081, 2000029):
    m=8*P; b=m+1; L=-(-b//5); u=L//2; v=L-u
    for eps in (1,-1):
        y=2*P+eps
        for end in ('low','high'):
            other = 2 if y!=1 else 4
            a,c = (2*y, other) if end=='high' else (other, 2*y)
            D=Digits(P,a,c,u,v)
            W0 = v if end=='low' else u
            win = (.54,.59) if (end=='low' and eps==1) or (end=='high' and eps==-1) else (.10,.14)
            sq={}
            for p in range(math.ceil(win[0]*P), math.floor(win[1]*P)+1):
                sq.setdefault(D.sq(end,p),p)
            hits=0; tot=0; first=None
            for j in (3,4):
                for i in range(0, math.isqrt(P)+1):
                    k = (j+4*i) if end=='high' else -(j+4*i)
                    tot+=1
                    if D.cb(end,k) in sq:
                        hits+=1
                        if first is None: first=(k,sq[D.cb(end,k)])
            # control: the other window
            win2=(.10,.14) if win==(.54,.59) else (.54,.59)
            sq2=set(D.sq(end,p) for p in range(math.ceil(win2[0]*P), math.floor(win2[1]*P)+1))
            hits2=sum(1 for j in (3,4) for i in range(0,math.isqrt(P)+1) if D.cb(end,(j+4*i) if end=='high' else -(j+4*i)) in sq2)
            print(f"P={P} eps={eps:+d} end={end} window={win} cube indices tested={tot} collisions={hits} first(k,p)={first} | other window collisions={hits2}")
