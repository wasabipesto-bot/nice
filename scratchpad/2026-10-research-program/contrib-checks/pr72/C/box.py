from fractions import Fraction as F
def iscube(n):
    r = round(n ** (1/3)); return any((r+d)**3 == n for d in (-1,0,1))
kept = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
div = {3:3,4:2,7:7,8:8,9:3}
proj = {3:lambda Q,t: t>=9, 4:lambda Q,t: Q>=3 and t>=6, 9:lambda Q,t: Q>=3 and t>=9, 7:lambda Q,t: False, 8:lambda Q,t: False}
tot=0; cubes=[]
for g in (3,4,7,8,9):
    c=0
    for Q in range(1,8):
        for t in range(1,14):
            if t % div[g]: continue
            q = F(t*t, Q*Q*g); cb = iscube(q.numerator) and iscube(q.denominator)
            if cb: cubes.append((g,Q,t, 'kept' if (g,Q,t) in kept else ('proj' if proj[g](Q,t) else 'ZERO-MODE!')))
            if (g,Q,t) in kept or proj[g](Q,t): continue
            c+=1
    print(g,c); tot+=c
print(tot, cubes)
