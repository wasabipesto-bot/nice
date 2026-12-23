# H: is sqrt(Z)/T <= sqrt(Z0)/T0 for all m >= M (Z = m//d, T = ((ceil(m/10)) - 5)//2)?  exact integer test Z*T0^2 <= Z0*T^2
M=16000000
T0=M//20-3
for d in [3,4,7,8,9,27]:
    Z0=M//d
    worst=None; bad=0
    for m in range(M, M+2000000):
        Z=m//d; T=((m+9)//10-5)//2
        lhs=Z*T0*T0; rhs=Z0*T*T
        if lhs>rhs:
            bad+=1
            r=lhs/rhs-1
            if worst is None or r>worst[0]: worst=(r,m)
    print(d,Z0,M/d-Z0,'violations',bad,'worst',worst)
