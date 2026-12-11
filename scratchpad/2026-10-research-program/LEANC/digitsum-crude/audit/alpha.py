from math import log
G={2:(10,220),3:(46,1380),4:(218,8284),5:(1030,51500),6:(4786,277588)}
for d,(g,L) in G.items():
    worst=None
    for A in range(2,200):
        D=2*g*(L+2)*(L+A+5)          # a' = L = floor(log2 b) at b = 2^L
        margin=(A-1)*L*log(2) - (12*log(10)+2*log(D))   # log(b^(A-1)) - log(1e12 D^2)
        worst = margin if worst is None else min(worst,margin)
    # A=1, w=b
    D=2*g*(L+2)*(L+6); m1=L*log(2)-(12*log(10)+2*log(D))
    print(d, "min log-margin A>=2:", round(worst,1), " A=1,w=b:", round(m1,1))
