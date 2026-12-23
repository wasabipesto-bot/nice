import sys; sys.argv=['x']
exec(open('phi.py').read().split('cache = {}')[0])
for cs,pa in (((51,22),0.04644),((42,30),0.05730)):
    p=F(53,cs[0])*F(53,cs[1]); print("b=53 c=%s Phi_mine=%.5f Phi_author=%.5f"%(cs,p,pa))
